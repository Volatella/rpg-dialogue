-- New decisions go through the normal reply list, memory and greeting picker.
local homes = {
  { "Elwynn", "Elwynn Forest", "mcbride milly dughan farley" },
  { "Ironforge", "Dun Morogh", "sten belm dm_ozzie dm_shelby" },
  { "Teldrassil", "Teldrassil", "ilthalaine dirania syral keldamyr" },
  { "Durotar", "Durotar", "kaltunk thazzril gadrin grosk", true },
  { "Mulgore", "Mulgore", "hawkwind baine ahab kauth", true },
  { "Tirisfal", "Tirisfal Glades", "mordo sarvis gretchen renee", true },
}

local function boot(home, char)
  local ns = Loader.Boot({
    packs = { "RPGDialogue_World", "RPGDialogue_" .. home[1] }, char = char,
    setup = function(s)
      s.zone, s.subzone, s.mapID = home[2], "", nil
      if home[4] then
        local p = s.units.player
        p.race, p.raceFile, p.faction = "Orc", "Orc", "Horde"
      end
    end,
  })
  local opt = ns.db.settings
  opt.sounds, opt.instantText, opt.ackChance, opt.narration = false, true, 0, false
  opt.openMode = "full"
  return ns
end

local function visit(ns, key)
  if ns.Conversation.session then ns.Conversation.Finish() end
  Mock.state.now = Mock.state.now + 60
  local def = assert(ns.Data.npcs[key], key)
  Mock.state.units.npc = { guid = "Creature-0-1-0-1-91001-AB", name = def.name, level = 15, reaction = 5 }
  local frame = _G.GossipFrame or Mock.NewFrame("Frame", "GossipFrame")
  frame:Show()
  Mock.Fire("GOSSIP_SHOW")
  Mock.RunTimers()
  local s = assert(ns.Conversation.session)
  eq(s.info.key, key)
  return s
end

local function row(s, field)
  for i, e in ipairs(s.choiceEntries) do if e[field] then return i end end
end

describe("In Your Own Words", function()
  -- These are optional comments to the quest giver. The game alone takes
  -- the items and completes the quest through its original hand-in row.
  for _, case in ipairs({
    { 1, "mcbride", "Kobold Camp Cleanup" },
    { 1, "milly", "Milly's Harvest" },
    { 2, "sten", "Dwarven Outfitters" },
    { 3, "dirania", "A Friend in Need" },
    { 4, "thazzril", "Lazy Peons" },
    { 5, "hawkwind", "Rite of Strength" },
    { 6, "gretchen", "The Chill of Death" },
    { 6, "sarvis", "The Mindless Ones" },
  }) do
    it(case[3] .. " leaves the hand-in available before and after one optional reply", function()
      local home, key, title = unpack(case)
      local ns = boot(homes[home])
      local quest = { title = title, ready = false }
      Mock.state.questLog[9007] = quest
      local function options(s)
        local reports, handIn = {}, nil
        for i, entry in ipairs(s.choiceEntries) do
          local fx = entry.choice.fx
          if fx and fx.npcFlag == key .. "_report" then reports[#reports + 1] = i end
          if entry.game and entry.game.questID == 9007 then handIn = i end
        end
        return reports, handIn
      end
      local s = visit(ns, key)
      eq(#options(s), 0)
      -- A personal answer is due, but the current job comes first.
      for _, line in ipairs(s.nodeDef.lines) do
        if line.when and line.when.npcFlagBefore and line.id:match("^voice_") then
          s.mem.flags[line.when.npcFlagBefore] = Mock.state.now
          break
        end
      end
      quest.ready = true
      Mock.state.gossipActive = { { title = title, questID = 9007, isComplete = true } }
      s = visit(ns, key)
      local reports, handIn = options(s)
      eq(#reports, 2)
      ok(ns.UI.Dialogue.Frame().buttons[handIn]:IsShown())
      ok(ns.Data.lines[s.lastLine].when.questReady)
      local choice = s.choiceEntries[reports[2]].choice
      ns.UI.Dialogue.Click(reports[2])
      eq(s.lastText, choice.reply)
      reports, handIn = options(s)
      eq(#reports, 0)
      ok(ns.UI.Dialogue.Frame().buttons[handIn]:IsShown())
      eq(ns.Compat.QuestState(9007), "ready")
      eq(#options(visit(ns, key)), 0)
    end)
  end

  for _, home in ipairs(homes) do
    it(home[2] .. " offers three public answers, a personal answer and a silent way back", function()
      local ns = boot(home)
      for key in home[3]:gmatch("%S+") do
        local s = visit(ns, key)
        local def = s.info.def
        local hook
        for _, choice in ipairs(def.nodes[def.start].choices) do
          if choice.next and choice.next:match("^voice_") then hook = choice; break end
        end
        ok(hook, key)
        ok(Loader.ClickReply(ns, hook.next), key)
        local node = s.nodeDef
        contains(s.lastText, node.lines[1].text)
        local back = assert(row(s, "back"))
        eq(ns.Conversation.LabelChoices(s)[back].text, ns.L.BACK)
        local n = #s.log
        ns.Conversation.Choose(back)
        for i = n + 1, #s.log do ok(s.log[i].who ~= "you") end
        ok(Loader.ClickReply(ns, hook.next), key)
        contains(s.lastText, node.lines[1].text)
        local gate = node.choices[4].when
        local ctx = { race = "Other", class = "OTHER", professions = {} }
        eq(#ns.Engine.Choices(node, ctx, s.env), 4)
        if gate.profession then ctx.professions[gate.profession] = 1 end
        ctx.class, ctx.race = gate.class, gate.race
        eq(#ns.Engine.Choices(node, ctx, s.env), 5)
        for i = 1, 4 do
          local choice = node.choices[i]
          local mem = { times = 0, flags = {}, affinity = 0 }
          local env = ns.Engine.NewEnv(s.info, s.ctx, mem)
          ns.Effects.Apply(choice.fx, env)
          ok(not ns.Conditions.Eval(hook.when, s.ctx, env))
          local count = 0
          for _, line in ipairs(def.nodes[def.start].lines) do
            if line.id:find("^" .. hook.next .. "_") then
              ok(not ns.Conditions.Eval(line.when, s.ctx, env))
              mem.last = env.now
              if ns.Conditions.Eval(line.when, s.ctx, env) then
                count = count + 1
                eq(line.when.npcFlagBefore, choice.fx.npcFlag.set[2])
                eq(line.once, true)
              end
              mem.last = nil
            end
          end
          eq(count, 1, key .. " answer " .. i)
        end
      end
    end)
  end

  it("leaves a casual memory for the next full conversation in compact mode", function()
    local ns = boot(homes[4])
    local s = visit(ns, "kaltunk")
    ok(Loader.ClickReply(ns, "voice_scar"))
    ns.UI.Dialogue.Click(2)
    ns.db.settings.openMode = "compact"
    s = visit(ns, "kaltunk")
    eq(s.mode, "compact")
    ok(not ns.char.onceSeen["kaltunk.voice_scar_claim"])
    ns.Conversation.OpenFull("talk")
    contains(s.lastText, "vulture accepts your surrender")
  end)

  it("remembers the player's joke after logout, then lets it rest", function()
    local ns = boot(homes[4])
    local s = visit(ns, "kaltunk")
    ok(Loader.ClickReply(ns, "voice_scar"))
    local joke = s.choiceEntries[2].choice
    local prev = ns.char.traits.witty or 0
    ns.UI.Dialogue.Click(2)
    eq(s.lastText, joke.reply)
    eq(ns.char.traits.witty, prev + 1)
    eq(s.log[#s.log - 1].text, joke.text)
    ok(not Loader.ClickReply(ns, "voice_scar"))
    ns.Conversation.Finish()
    Mock.Fire("PLAYER_LOGOUT")
    ns = boot(homes[4], ns.char)
    s = visit(ns, "kaltunk")
    contains(s.lastText, "vulture accepts your surrender")
    ok(not Loader.ClickReply(ns, "voice_scar"))
    s = visit(ns, "kaltunk")
    ok(not s.lastText:find("vulture accepts your surrender", 1, true))
  end)

  it("saves a second account for a player who heard the first one", function()
    local ns = boot(homes[2])
    local s = visit(ns, "sten")
    ok(Loader.ClickReply(ns, "troggs"))
    contains(s.lastText, "post late")
    s = visit(ns, "sten")
    ok(Loader.ClickReply(ns, "troggs"))
    contains(s.lastText, "mailbag")
    s = visit(ns, "sten")
    ok(Loader.ClickReply(ns, "troggs"))
    contains(s.lastText, "post late")
  end)

  it("keeps real speech, effects and nested hubs when shortening older menus", function()
    local ns = boot(homes[1])
    local s = visit(ns, "milly")
    local text = "Let me take this in another direction."
    local nodes = s.info.def.nodes
    nodes.inner = { hub = true, lines = { { text = "What is it?" } }, choices = { { text = "Tell me more.", next = "reply" } } }
    nodes.reply = { lines = { { text = "Of course." } }, choices = {
      { text = text, next = "BACK" },
      { text = text, next = "BACK", reply = "Very well.", fx = { affinity = 1 } },
      { text = "I'll come back for the grapes.", next = "BACK" },
      { text = text, next = "BACK", when = { minLevel = 1 } },
    } }
    ns.Conversation.ShowNode("inner")
    ns.Conversation.ShowNode("reply")
    local labels = ns.Conversation.LabelChoices(s)
    eq(labels[1].text, ns.L.BACK)
    eq(labels[2].text, text)
    eq(labels[3].text, nodes.reply.choices[3].text)
    eq(labels[4].text, text)
    ns.Conversation.Choose(1)
    eq(s.node, "inner")
    ns.Conversation.ShowNode("reply")
    local before = s.mem.affinity
    ns.Conversation.Choose(2)
    eq(s.mem.affinity, before + 1)
    eq(s.lastText, "Very well.")
    eq(s.log[#s.log - 1].text, text)
  end)

  it("matches the speaker and keeps both stances available after hearing their story", function()
    local ns = boot(homes[1])
    local s = visit(ns, "milly")
    for i = 0, 1 do
      s.mem.times = i
      local views = ns.Engine.ViewsFor(s.info, "background", s.ctx, s.env)
      eq(#views, 3)
      eq(views[1].id, "sorry")
      eq(views[2].id, i == 0 and "mine" or "respect")
      eq(views[3].id, "bored")
    end
    local dull = ns.Data.views.trade[3]
    for _, race in ipairs({ "Gnome", "Tauren", "Scourge" }) do
      s.ctx.npcRace = race
      eq(ns.Engine.PickViewReply(s.info, dull, s.ctx, s.env).line.id, race:lower())
    end
  end)
end)
