-- Play both sides of the decisions through their real conversation rows.
local function boot(zone, char, horde)
  local ns = Loader.Boot({
    packs = { "RPGDialogue_World", "RPGDialogue_Elwynn", "RPGDialogue_Durotar" },
    char = char,
    setup = function(s)
      s.zone, s.subzone, s.mapID = zone, zone == "Durotar" and "Valley of Trials" or "Goldshire", nil
      s.units.player.level = horde and 4 or 10
      if horde then
        s.units.player.race, s.units.player.raceFile, s.units.player.faction = "Orc", "Orc", "Horde"
      end
    end,
  })
  ns.db.settings.instantText, ns.db.settings.sounds, ns.db.settings.ackChance = true, false, 0
  ns.db.settings.openMode = "full"
  return ns
end

local function meet(ns, key)
  if ns.Conversation.session then ns.Conversation.Finish() end
  Mock.state.now = Mock.state.now + 60
  local name = ns.Data.npcs[key].name
  Mock.state.units.npc = { guid = "Creature-0-1-0-1-9001-AB", name = name, level = 20, reaction = 5 }
  local frame = _G.GossipFrame or Mock.NewFrame("Frame", "GossipFrame")
  frame:Show()
  Mock.Fire("GOSSIP_SHOW")
  Mock.RunTimers()
  local s = ns.Conversation.session
  eq(s.info.key, key)
  eq(s.mode, "full")
  return s
end

local function click(ns, needle)
  for i, row in ipairs(ns.Conversation.session.choiceEntries) do
    if type(row.choice.text) == "string" and row.choice.text:find(needle, 1, true) then
      ok(ns.UI.Dialogue.Frame().buttons[i]:IsShown())
      ns.UI.Dialogue.Click(i)
      return
    end
  end
  error("missing reply " .. needle)
end

local function discuss(ns)
  meet(ns, "dughan")
  for _, node in ipairs({ "threats", "mines", "mines_gold", "mines_remy" }) do
    ok(Loader.ClickReply(ns, node), "missing node " .. node)
  end
  return Loader.ClickReply(ns, "remy_books")
end

local function evidence(ns)
  meet(ns, "remy")
  local t = ns.char.threads.elwynn_gold
  ok(t.beats.b1_dust)
  ns.char.conversations = ns.char.conversations + 3
  Mock.state.now = Mock.state.now + 1200
  meet(ns, "farley")
  ok(t.beats.b2_riders)
  return t
end

local function manhunt(ns)
  ns.db.capture.quests[888] = { title = "Manhunt" }
  Mock.state.questsDone[888] = true
  ns.char.conversations = ns.char.conversations + 4
  Mock.state.now = Mock.state.now + 1300
  meet(ns, "remy")
end

describe("The gold of Elwynn", function()
  it("requires another lead and lets the player wait before signing", function()
    local ns = boot("Elwynn Forest")
    meet(ns, "remy")
    eq(discuss(ns), false)
    local t = ns.char.threads.elwynn_gold
    ns.Effects.Apply(ns.Data.Line("remy.t_default").fx, {})
    ok(discuss(ns))
    click(ns, "time to think")
    eq(#t.choices, 0)
    ok(discuss(ns))
  end)

  it("remembers a signed report and keeps the ending through Manhunt", function()
    local ns = boot("Elwynn Forest")
    local t = evidence(ns)
    ok(discuss(ns))
    click(ns, "I'll sign")
    eq(t.state, "soured")
    eq(t.choices[1].id, "report_remy")
    contains(ns.Journal.Text("stories"), "I'll sign")
    contains(ns.Journal.Text("chronicle"), "I signed my name")
    local before = ns.char.npc.remy.affinity
    local s = meet(ns, "remy")
    eq(s.lastLine, "remy.h_books")
    eq(s.mem.affinity, before - 3)
    ns.Conversation.Ask("gold_dust")
    contains(s.lastText, "clean little pan")
    manhunt(ns)
    eq(t.state, "soured")
    eq(t.beats.b4_after, nil)
    eq(ns.char.npc.remy.affinity, before - 3)
    eq(discuss(ns), false)
  end)

  it("keeps Remy out of the book and leaves the Collector ending available", function()
    local ns = boot("Elwynn Forest")
    local t = evidence(ns)
    ok(discuss(ns))
    click(ns, "Leave Remy")
    eq(t.choices[1].id, "spare_remy")
    eq(meet(ns, "remy").lastLine, "remy.h_spared")
    eq(discuss(ns), false)
    manhunt(ns)
    eq(t.state, "resolved")
    ok(t.beats.b4_after)
    eq(discuss(ns), false)
  end)

  it("never reveals the Collector's schedule in an abandoned opening", function()
    local ns = boot("Elwynn Forest")
    meet(ns, "remy")
    ns.Threads.Fade(Mock.state.now + ns.Threads.FADE_SECONDS + 1)
    eq(ns.char.threads.elwynn_gold.state, "faded")
    ok(not ns.Journal.Text("stories"):find("schedule", 1, true))
  end)
end)

describe("Galgar's second pot", function()
  local id = "galgar_second_pot"
  for _, path in ipairs({ { "runner", "a runner", "that spoon" }, { "pairs", "two peons", "kept count" } }) do
    it("carries the " .. path[1] .. " answer home exactly once across a restore", function()
      local ns = boot("Durotar", nil, true)
      local s = meet(ns, "galgar")
      ok(not ns.Errands.ChoicesFor(s.info, s.ctx, s.env)[1])
      ns.db.capture.quests[777] = { title = "Galgar's Cactus Apple Surprise" }
      Mock.state.questsDone[777] = true
      ns.db.settings.openMode = "compact"
      meet(ns, "galgar")
      click(ns, "missing supper")
      contains(ns.Journal.Text("stories"), "Foreman Thazz'ril")
      eq(ns.Errands.Act(id, "complete", s.env), nil)
      eq(ns.Errands.Act(id, "answer", s.env, path[1]), nil)
      local foreman = meet(ns, "thazzril")
      eq(foreman.choiceEntries[1].answer, "runner")
      eq(foreman.choiceEntries[2].answer, "pairs")
      click(ns, path[2])
      eq(ns.char.errands[id].answer, path[1])
      eq(ns.Errands.Act(id, "answer", foreman.env, "runner"), nil)
      ns.Conversation.Finish()
      Mock.Fire("PLAYER_LOGOUT")
      ns = boot("Elwynn Forest", ns.char, true)
      eq(ns.Data.errands[id], nil)
      ok(ns.Export.Apply(assert(ns.Export.Check(ns.Export.Build()))))
      contains(ns.Journal.Text("stories"), "Ready to report back to Galgar")
      contains(ns.Journal.Text("stories"), "Durotar")
      contains(ns.Journal.Text("stories"), ns.char.errands[id].message)
      ns = boot("Durotar", ns.char, true)
      ns.db.settings.openMode = "compact"
      local giver = meet(ns, "galgar")
      local before = giver.mem.affinity
      local n = #ns.char.journal
      eq(giver.choiceEntries[1].action, "complete")
      ns.UI.Dialogue.Click(1)
      ok(ns.char.errands[id].done)
      eq(ns.Errands.Act(id, "complete", giver.env), nil)
      eq(ns.Errands.Act(id, "offer", giver.env), nil)
      eq(#ns.char.journal, n + 1)
      eq(giver.mem.affinity, before + 2)
      eq(ns.char.towns.valley_of_trials.value, 2)
      ok(not ns.Journal.Text("stories"):find("favor for Galgar", 1, true))
      contains(meet(ns, "thazzril").lastText, path[3])
    end)
  end
end)
