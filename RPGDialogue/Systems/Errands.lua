-- Addon-side errands: an NPC asks for something the addon can verify (an item in your bags,
-- visiting a place, a kill count, carrying a message). Rewards are addon-only (affinity, standing, journal,
-- topics) and errands are never presented as real quests: no quest log, no markers.
local _, ns = ...

local C = ns.Compat
local L = ns.L
local Errands = {}
ns.Errands = Errands

local function rec(id)
  ns.char.errands = ns.char.errands or {}
  return ns.char.errands[id]
end

-- Store stable IDs, so a pack can reorder the answers after a character picks one.
local function answerFor(def, id)
  if id then
    for _, a in ipairs(def.answers or {}) do
      if a.id == id then return a end
    end
  end
end

-- Is the requirement met? Returns ok, progress text.
function Errands.Met(def)
  local need = def.need or {}
  if need.talk then
    local r = rec(def.id)
    local npc = ns.Data.npcs[need.talk]
    return answerFor(def, r and r.answer) ~= nil, npc and npc.name or need.talk
  end
  if need.visit then
    local t = ns.char.places and ns.char.places[need.visit]
    local r = rec(def.id)
    -- places[] keeps only the first visit; a visit after taking the errand is r.visited.
    if r and r.visited then return true, need.visit end
    local taken = r and r.taken or 0
    return t ~= nil and t >= taken, need.visit
  end
  if need.item then
    local id = type(need.item) == "number" and need.item or nil
    if not id then return false, "unknown item" end
    local have = C.ItemCount(id)
    return have >= (need.count or 1), have .. "/" .. (need.count or 1)
  end
  if need.kill then
    local id = type(need.kill) == "number" and need.kill or nil
    if not id then return false, "unknown creature" end
    local d = ns.char.deeds["kill:" .. id]
    local start = rec(def.id) and rec(def.id).kills or 0
    local have = (d and d.n or 0) - start
    return have >= (need.count or 1), have .. "/" .. (need.count or 1)
  end
  return false, "?"
end

-- Errand choices for an NPC right now: offers, messages and hand-ins.
function Errands.ChoicesFor(info, ctx, env)
  local out = {}
  if not info.key then return out end
  for id, def in pairs(ns.Data.errands) do
    local r = rec(id)
    if def.npc == info.key then
      if not r then
        if ns.Conditions.Eval(def.when, ctx, env) then
          out[#out + 1] = { text = def.offerChoice or L.ERRAND_ASK, errand = id, action = "offer" }
        end
      elseif not r.done and Errands.Met(def) then
        local a = answerFor(def, r.answer)
        out[#out + 1] = { text = (a and a.doneChoice) or def.doneChoice or L.ERRAND_DONE, errand = id, action = "complete" }
      end
    elseif r and not r.done and not r.answer and def.need and def.need.talk == info.key then
      for i, a in ipairs(def.answers or {}) do
        out[#out + 1] = { text = a.text, errand = id, action = "answer", answer = a.id, order = i }
      end
    end
  end
  table.sort(out, function(a, b)
    if a.errand == b.errand then return a.order < b.order end
    return a.errand < b.errand
  end)
  return out
end

-- Returns the NPC's text for the step.
function Errands.Act(id, action, env, answer)
  local def = ns.Data.errands[id]
  if not def then return nil end
  local r = rec(id)
  if r and r.done then return nil end
  local speaker = env.info and env.info.key
  local now = env.now or C.Now()
  if action == "answer" then
    local a = answerFor(def, answer)
    if not a or not r or r.answer or not speaker or not def.need or speaker ~= def.need.talk then return nil end
    r.answer = a.id
    r.message = ns.Memory.Quote(ns.Tokens.Render(a.doneChoice, env.ctx or {}, env), 256)
    return a.reply
  end
  if speaker and speaker ~= def.npc then return nil end
  if action == "offer" then
    if r then return nil end
    local kills = def.need and type(def.need.kill) == "number" and ns.char.deeds["kill:" .. def.need.kill]
    local npc = ns.Data.npcs[def.npc]
    ns.char.errands[id] = {
      taken = now, kills = kills and kills.n or 0,
      giver = (env.info and env.info.name) or (npc and npc.name),
      zone = env.ctx and env.ctx.zone,
      offer = ns.Memory.Quote(ns.Tokens.Render(def.offer, env.ctx or {}, env), 512),
    }
    return def.offer
  elseif action == "complete" then
    if not r or not Errands.Met(def) then return nil end
    local a = answerFor(def, r.answer)
    r.done = now
    r.offer, r.giver, r.message, r.zone = nil, nil, nil, nil
    if def.reward then ns.Effects.Apply(def.reward, env) end
    if a and a.reward then ns.Effects.Apply(a.reward, env) end
    ns.Effects.Journal((a and a.journal) or def.journal, env.ctx or {}, env)
    return (a and a.thanks) or def.thanks
  end
end

-- Only unfinished favors keep a copy of the request. The zone may be absent at login.
function Errands.Pending()
  local out = {}
  for id, r in pairs(ns.char.errands or {}) do
    if type(r) == "table" and not r.done then
      local def = ns.Data.errands[id]
      local npc = def and ns.Data.npcs[def.npc]
      local name = r.giver or (npc and npc.name)
      local text = r.offer or (def and def.offer)
      if name and text then
        out[#out + 1] = { name = name, text = text, zone = r.zone, taken = r.taken or 0, message = r.message,
          ready = (def and Errands.Met(def)) or (not def and (r.visited or r.answer)) }
      end
    end
  end
  table.sort(out, function(a, b) return a.taken > b.taken end)
  return out
end

function Errands.Describe()
  local out = {}
  for id, r in pairs(ns.char.errands or {}) do
    local def = ns.Data.errands[id]
    local progress = "?"
    if def then
      local _, p = Errands.Met(def)
      progress = p
    end
    out[#out + 1] = id .. ": " .. (r.done and "done" or ("taken, " .. tostring(progress)))
  end
  table.sort(out)
  return out
end


-- Being somewhere an open errand sends you (Trackers fires this on every subzone change).
ns.Listen("PLACE_VISITED", function(sub)
  if not ns.char or not ns.char.errands or not ns.Data or not ns.Data.errands then return end
  for id, r in pairs(ns.char.errands) do
    local def = ns.Data.errands[id]
    if type(r) == "table" and not r.done and not r.visited and def and def.need and def.need.visit == sub then
      r.visited = C.Now()
    end
  end
end)
