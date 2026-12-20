-- Regression tests for character restoration and zone dialogue.
local function event(name)
  Mock.Fire(name)
  Mock.RunTimers()
end

local function bootZone(pack, zone, subzone)
  return Loader.Boot({
    packs = { "RPGDialogue_World", "RPGDialogue_" .. pack },
    setup = function(state) state.zone, state.subzone = zone, subzone end,
  })
end

it("Moonglade registers Orokai", function()
  local ns = Loader.Boot({ packs = { "RPGDialogue_World" } })
  -- Direct loading preserves the original Lua exception and file location.
  Loader.Load("RPGDialogue_Moonglade")
  assert(ns.Data.FindNPC(216289, "Orokai"), "Orokai is missing")
end)

it("A known zone loads even when the map ID is unavailable", function()
  local ns = Loader.Boot({
    packs = { "RPGDialogue_World", "RPGDialogue_Elwynn" },
    setup = function(state) state.zone, state.mapID = "Elwynn Forest", nil end,
  })
  assert(ns.Data.npcs.mcbride, "No Marshal McBride in Elwynn Forest")
end)

it("The Booty Bay NPC used by the Tanaris dialogue is reachable", function()
  local ns = bootZone("Stranglethorn", "Stranglethorn Vale", "Booty Bay")
  local def = assert(ns.Data.FindNPC(nil, '"Sea Wolf" MacKinley'))
  -- The original Tanaris choice requires mackinley.h_default to have been heard.
  eq(def.key, "mackinley")
  ok(ns.Data.Line("mackinley.h_default").key)
  ok(def.nodes.dock and def.nodes.dock_shaky)
  local shaky = assert(ns.Data.FindNPC(nil, '"Shaky" Phillipe'))
  eq(shaky.key, "shaky")
  ok(shaky.nodes.dock and shaky.nodes.dock_debt)
end)

it("Returning to Redridge preserves the local Auctioneer Quickcoin", function()
  local ns = Loader.Boot({
    packs = { "RPGDialogue_World", "RPGDialogue_Redridge", "RPGDialogue_Barrens" },
  })
  local function visit(zone, subzone)
    Mock.state.zone, Mock.state.subzone = zone, subzone
    event("ZONE_CHANGED_NEW_AREA")
    Mock.state.units.npc = { name = "Auctioneer Quickcoin", guid = "Creature-0-1-0-1-999999-AB", reaction = 5 }
    return ns.Conversation.Identify("npc", ns.Context.New({ unit = "npc" })).key
  end
  local first = visit("Redridge Mountains", "Three Corners")
  eq(first, "quickcoin_threecorners")
  eq(visit("The Barrens", "The Crossroads"), "quickcoin_xroads")
  local second = visit("Redridge Mountains", "Three Corners")
  assert(first and first == second, tostring(first) .. " changed to " .. tostring(second))
end)

it("Import protects a newer character database during a downgrade", function()
  local current = Loader.Boot()
  local export = current.Export.Build()
  local checked = assert(current.Export.Check(export))
  local newer = { schema = current.SavedData.SCHEMA + 1, notes = "Newer story" }
  local ns = Loader.Boot({ char = newer })
  assert(ns.readOnly and RPGDialogueCharDB == newer, "Expected the downgrade guard at login")
  eq(ns.Export.Build(), nil)
  eq(ns.Export.Check(export), nil)
  eq(ns.Export.Apply(checked), false)
  eq(ns.SavedData.ResetCharacter(), false)
  eq(newer._quarantine, nil)
  assert(RPGDialogueCharDB == newer and RPGDialogueCharDB.notes == "Newer story",
    "The newer database was replaced by schema " .. tostring(RPGDialogueCharDB.schema))
end)

it("A backup restores queued letters, accepted errands and line history", function()
  local ns = bootZone("Elwynn", "Elwynn Forest", "Northshire Abbey")
  local now = ns.Compat.Now()
  assert(ns.Letters.Queue("topper_true_letter", now))
  assert(ns.Errands.Act("eagan_echo_wolves", "offer", { now = now }))
  ns.Memory.MarkSeen("mcbride.h_default", {})
  local payload = assert(ns.Export.Check(ns.Export.Build()))
  assert(ns.SavedData.ResetCharacter())
  assert(ns.Export.Apply(payload))
  local missing = {}
  if not ns.char.letters.topper_true_letter then missing[#missing + 1] = "letter" end
  if not ns.char.errands.eagan_echo_wolves then missing[#missing + 1] = "errand" end
  if not ns.char.seen["mcbride.h_default"] then missing[#missing + 1] = "line history" end
  assert(#missing == 0, "Lost " .. table.concat(missing, ", "))
end)

it("A backup made before origin selection clears a later origin", function()
  local ns = bootZone("Elwynn", "Elwynn Forest", "Northshire Abbey")
  assert(ns.char.origin == nil)
  local payload = assert(ns.Export.Check(ns.Export.Build()))
  assert(ns.Origins.Choose("human_minor_noble"))
  assert(ns.Export.Apply(payload))
  eq(ns.char.origin, nil)
  local backup = ns.char._quarantine[#ns.char._quarantine].value
  eq(backup.origin.id, "human_minor_noble")
  eq(backup._quarantine, nil)
  eq(RPGDialogueCharDB, ns.char)
end)

it("A replacement line cannot silently advance the Bloodsail story", function()
  local ns = bootZone("Stranglethorn", "Stranglethorn Vale", "Booty Bay")
  local player = Mock.state.units.player
  player.class, player.classFile, player.level = "Rogue", "ROGUE", 35
  Mock.state.stealthed = true
  Mock.state.units.npc = { name = "Ian Strom", guid = "Creature-0-1-0-1-99199-AB", level = 45, reaction = 5 }
  ns.db.settings.ackChance = 1
  local t = ns.Threads.State("bloodsail_eye")
  t.beats.b1_crazz, t.state = Mock.state.now - 86400, "stirring"
  Mock.NewFrame("Frame", "GossipFrame"):Show()
  event("GOSSIP_SHOW")
  local s = assert(ns.Conversation.session)
  local clue = assert(ns.Data.Line("thread:bloodsail_eye.b3_ianstrom")).text
  ok(not s.lastView.text:find(clue, 1, true))
  eq(t.beats.b3_ianstrom, nil)
  eq(ns.Memory.Seen("thread:bloodsail_eye.b3_ianstrom"), nil)
  ns.Conversation.Finish()
  Mock.state.stealthed = false
  ns.db.settings.ackChance = 0
  event("GOSSIP_SHOW")
  contains(ns.Conversation.session.lastView.text, clue)
  ok(t.beats.b3_ianstrom)
end)

it("Delayed quest item information leaves the restored dialogue intact", function()
  local ns = Loader.Boot({ packs = { "RPGDialogue_TestPack", "RPGDialogue_TestPack2" } })
  Mock.state.units.player.level = 2
  Mock.state.units.npc = { guid = "Creature-0-1-0-1-197-AB", name = "Marshal McBride", level = 20, reaction = 5 }
  local gf, qf = Mock.NewFrame("Frame", "GossipFrame"), Mock.NewFrame("Frame", "QuestFrame")
  qf:Hide()
  local function choose(predicate)
    for i, entry in ipairs(ns.Conversation.session.choiceEntries) do
      if predicate(entry) then return ns.Conversation.Choose(i) end
    end
    error("Missing quest row")
  end
  Mock.state.gossipAvailable = { { title = "Kobold Camp Cleanup", questID = 9007 } }
  event("GOSSIP_SHOW")
  choose(function(e) return e.game and e.game.kind == "gossipQuest" end)
  gf:Hide()
  qf:Show()
  Mock.state.questFrame = { questID = 9007, title = "Kobold Camp Cleanup", text = "Kobolds have been seen.",
    objectives = "Kill 10 Kobold Vermin.", rewards = { { "Militia Buckler", 135000, 1 } } }
  Mock.state.itemsLoading = { ["Militia Buckler"] = true }
  event("QUEST_DETAIL")
  choose(function(e) return e.action == "accept" end)
  qf:Hide()
  gf:Show()
  Mock.Fire("QUEST_FINISHED")
  Mock.state.gossipAvailable, Mock.state.questFrame = {}, {}
  event("GOSSIP_SHOW")
  local s = assert(ns.Conversation.session)
  local before = s.choiceEntries[1].choice.text
  assert(not s.page and not s.choiceEntries[1].action, "Expected a restored dialogue")
  Mock.state.itemsLoading = nil
  event("GET_ITEM_INFO_RECEIVED")
  local after = s.choiceEntries[1].choice.text
  assert(before == after, "First reply changed from '" .. before .. "' to '" .. after .. "'")
end)

it("Time-specific greetings are eligible at the intended hour", function()
  local ns = bootZone("Hillsbrad", "Hillsbrad Foothills", "Southshore")
  Loader.Load("RPGDialogue_Dalaran")
  local blocked = {}
  for _, example in ipairs({
    { "hb_burnside.g_day", 12 },
    { "hb_whitesteed.g_night", 23 },
    { "dal_arcane_sentry.g_night", 23 },
  }) do
    local line = assert(ns.Data.Line(example[1]), example[1])
    local ctx = ns.Context.New({ spoof = { hour = example[2] } })
    if not ns.Conditions.Eval(line.when, ctx, {}) then blocked[#blocked + 1] = example[1] end
  end
  assert(#blocked == 0, "Blocked greetings include " .. table.concat(blocked, ", "))
end)

for _, example in ipairs({
  { "Elwynn", "Elwynn Forest", "markus", "Markus" },
  { "Westfall", "Westfall", "odd_child", "Odd Child" },
}) do
  it("Talk opens a conversation with " .. example[4], function()
    local ns = bootZone(example[1], example[2], "")
    local def = assert(ns.Data.npcs[example[3]])
    local id = type(def.id) == "number" and def.id or 999999
    Mock.state.units.target = { name = def.name, guid = "Creature-0-1-0-1-" .. id .. "-AB",
      friendly = true, reaction = 5, level = 5 }
    ns.Conversation.TalkToTarget()
    assert(ns.UI.Dialogue.IsShown(), ns.db.debug[1] or "Conversation window did not open")
  end)
end

it("Legacy snapshots migrate before replacement and never inherit newer progress", function()
  local ns = Loader.Boot()
  ns.char.letters.recent = { sent = true }
  local payload = { schema = 6, data = {
    npc = { old = { impressed = 1000 } },
    journal = { { key = "old", t = 999 }, { t = 2000, text = "A new event" } },
    journalRead = 2,
  } }
  assert(ns.Export.Apply(payload))
  eq(#ns.char.journal, 1)
  eq(ns.char.journalRead, 1)
  eq(ns.char.journal[1].text, "A new event")
  eq(ns.char.letters.recent, nil)
  ok(ns.char._quarantine[1].value.letters.recent.sent)
  local current = ns.char
  eq(ns.Export.Apply({ schema = ns.SavedData.SCHEMA, data = { npc = {}, quests = { turnedIn = false } } }), false)
  eq(ns.char, current)
  eq(#current._quarantine, 1)
end)

it("Booty Bay keeps earlier and later visits under each original key", function()
  local old = "stv_sea_wolf_mackinley"
  local char = {
    npc = {
      mackinley = { first = 10, last = 20, times = 2, flags = { paid = true }, nodes = { shaky = true } },
      [old] = { first = 25, last = 30, times = 1, lastLine = old .. ".h_default",
        flags = { voyage = true }, nodes = { hello = true, shaky = true } },
      stv_shaky_phillipe = { first = 20, last = 20, times = 1, nodes = { debt = true } },
    },
    seen = { [old .. ".h_default"] = { n = 1, t = 30 } },
    journal = { { key = old, t = 28, text = "A debt" } },
  }
  local db = { kin = { met = { [old] = { alt = 30 }, mackinley = { alt = 20 } } } }
  local ns = Loader.Boot({ char = char, db = db })
  local m = ns.char.npc.mackinley
  eq(m.first, 10)
  eq(m.last, 30)
  eq(m.times, 3)
  ok(m.flags.paid and m.flags.voyage)
  ok(m.nodes.shaky and m.nodes.dock_shaky and m.nodes.dock)
  eq(m.lastLine, "mackinley.dock_h_default")
  ok(ns.Memory.Seen(m.lastLine))
  eq(ns.char.heard["mackinley.h_default"], nil)
  eq(ns.char.npc[old], nil)
  ok(ns.char.npc.shaky.nodes.dock_debt)
  eq(ns.char.journal[1].key, "mackinley")
  eq(ns.db.kin.met.mackinley.alt, 30)
  assert(ns.Export.Apply(assert(ns.Export.Check(ns.Export.Build()))))
  eq(ns.char.npc.mackinley.times, 3)
end)
