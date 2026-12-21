-- An innkeeper, three independent accounts, and a decision the player makes
-- explicitly. Only the interviews and ending survive the conversation.
local _, ns = ...
local M = {}
ns.Mysteries = M

-- The second return identifies the remaining lead once two people have spoken.
function M.Count(def, rec)
  local count, missing = 0, nil
  for _, w in ipairs(def.witnesses) do
    local a = rec.accounts[w.npc]
    if a and a.detail then count = count + 1 else missing = w end
  end
  return count, missing
end

function M.News(key)
  local list = ns.Data.mysteriesByNpc[key]
  if not list then return end
  for _, def in ipairs(list) do
    local rec = ns.char.mysteries[def.id]
    local ending = rec and def._endings[rec.ending]
    if ending and ending.npc == key then
      local line = ending.echo
      if not ns.char.onceSeen[line._gid] and not ns.char.seen[line._gid] then return line end
    end
  end
end

-- A player can only cite a witness after the second question. Once settled,
-- use the recorded version, so older journals keep their original exchange.
function M.Wording(e, rec)
  if e.heard then
    if rec.ending then return rec.cited and e.heard or e end
    local account = rec.accounts[e.npc]
    if account and account.detail then return e.heard end
  end
  return e
end

local function choices(def, key, ctx, env, out)
  local id = def.id
  local rec = ns.char.mysteries[id]
  local function add(action, text, answer, quiet)
    out[#out + 1] = { mystery = id, speaker = key, action = action, answer = answer,
      choice = { text = text }, quiet = quiet }
  end
  if not rec then
    if key ~= def.host or env.deferredMystery == id or not ns.Conditions.Eval(def.when, ctx, env) then return end
    if env.considering == id then
      add("start", def.accept)
      add("later", ns.L.ERRAND_LATER)
    else
      local flags = env.mem and env.mem.flags
      add("hear", def.ask, nil, flags and flags["heard:" .. id])
    end
  elseif rec.ending then
    local e = def._endings[rec.ending]
    if e and key == e.npc and not rec.followed and ns.char.onceSeen[e.echo._gid] then
      add("follow", e.echo.ask)
    end
  elseif key == def.host then
    local count, missing = M.Count(def, rec)
    if env.considering ~= id then
      if count >= 2 then add("weigh", def.weigh, nil, rec.considered == count) end
      if count >= 1 then add("recap", ns.L.MYSTERY_RECAP, nil, true) end
    elseif count >= 2 then
      for _, e in ipairs(def.endings) do
        if not e.all or count == #def.witnesses then add("settle", M.Wording(e, rec).text, e.id) end
      end
      if missing then add("lead", ns.L.MYSTERY_LEAD:format(missing.name), missing.npc) end
      add("wait", ns.L.MYSTERY_WAIT)
    end
  else
    local w, a = def._witnesses[key], rec.accounts[key]
    if not a then
      add("ask", w.ask)
    elseif not a.detail then
      add("probe", w.probe)
    elseif w.extra and not a.extra and ns.Conditions.Eval(w.extra.when, ctx, env) then
      -- A personal observation is optional. Everyone can hear the full case.
      add("extra", w.extra.ask, nil, true)
    end
  end
end

function M.ChoicesFor(key, ctx, env)
  local out = {}
  for _, def in ipairs(ns.Data.mysteriesByNpc[key] or {}) do choices(def, key, ctx, env, out) end
  return out
end

-- Rebuild from the current speaker and saved progress. An old button, a
-- double click or a changed profession cannot skip a step or pay out twice.
function M.Act(entry, env)
  local key = env.info and env.info.key
  if not key or key ~= entry.speaker then return end
  local id, action = entry.mystery, entry.action
  local valid
  for _, step in ipairs(M.ChoicesFor(key, env.ctx, env)) do
    if step.mystery == id and step.action == action and step.answer == entry.answer then
      if action == "settle" and (not entry.choice or entry.choice.text ~= step.choice.text) then return end
      valid = true
      break
    end
  end
  if not valid then return end
  local now = ns.Compat.Now()
  local def, rec = ns.Data.mysteries[id], ns.char.mysteries[id]
  env.considering = nil
  if action == "hear" then
    env.considering = id
    ns.Effects.Apply({ npcFlag = "heard:" .. id }, env)
    return def.opening
  elseif action == "later" then
    env.deferredMystery = id
    return def.later
  elseif action == "start" then
    ns.char.mysteries[id] = { started = now, accounts = {} }
    return def.leads
  elseif action == "recap" then
    local lines = {}
    for _, w in ipairs(def.witnesses) do
      local a = rec.accounts[w.npc]
      if a and a.detail then lines[#lines + 1] = w.recap end
    end
    return table.concat(lines, " ")
  elseif action == "weigh" then
    env.considering = id
    rec.considered = M.Count(def, rec)
    return def.question
  elseif action == "lead" then
    rec.lead = entry.answer
    return def._witnesses[entry.answer].hint
  elseif action == "wait" then
    return def.later
  elseif action == "settle" then
    local e = def._endings[entry.answer]
    local words = M.Wording(e, rec)
    rec.cited = words == e.heard or nil
    rec.ending, rec.done = e.id, now
    ns.Effects.Apply(e.fx, env)
    ns.Effects.Journal(e.journal, env.ctx, env)
    return words.reply
  elseif action == "follow" then
    rec.followed = now
    return def._endings[rec.ending].echo.reply
  end
  local w = def._witnesses[key]
  if action == "ask" then
    rec.accounts[key] = { asked = now }
    return w.first
  elseif action == "probe" then
    rec.accounts[key].detail = now
    if rec.lead == key then rec.lead = nil end
    return w.detail
  elseif action == "extra" then
    rec.accounts[key].extra = now
    return w.extra.reply
  end
end

function M.List()
  local list = {}
  for id, rec in pairs(ns.char.mysteries) do
    local def = ns.Data.mysteries[id]
    if def and type(rec) == "table" and type(rec.accounts) == "table" then
      list[#list + 1] = { def = def, rec = rec, ending = def._endings[rec.ending] }
    end
  end
  table.sort(list, function(a, b)
    local x, y = a.rec.done or a.rec.started, b.rec.done or b.rec.started
    if x == y then return a.def.id < b.def.id end
    return x > y
  end)
  return list
end
