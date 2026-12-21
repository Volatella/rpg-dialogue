-- A spoken BACK on a busy hub must not consume one of the pinned exits,
-- displace its companion choice or push the quest out of the window.
local zones = {
  { pack = "Westfall", zone = "Westfall", horde = false,
    { "verna", "Poor Old Blanchy" },
    { "furlbrow", "The Forgotten Heirloom" },
    { "saldean", "The Killing Fields" },
    { "salma", "Goretusk Liver Pie" },
    { "galiaan", "Red Leather Bandanas" },
    { "danuvin", "Patrolling Westfall" },
    { "grayson", "Keeper of the Flame" },
  },
  { pack = "LochModan", zone = "Loch Modan", horde = false,
    { "vidra", "Thelsamar Blood Sausages" },
    { "bingles", "Bingles' Missing Supplies" },
    { "lm_daryl", "A Hunter's Boast" },
    { "lm_fellhew", "Gathering Idols" },
    { "rugelfuss", "The Trogg Threat" },
  },
  { pack = "Darkshore", zone = "Darkshore", horde = false,
    { "gwennyth", "Washed Ashore" },
    { "cerellean", "For Love Eternal" },
    { "gershala", "Researching the Corruption" },
    { "gorbold", "Deep Ocean, Vast Sea" },
    { "gubber", "Fruit of the Sea" },
  },
  { pack = "Redridge", zone = "Redridge Mountains", horde = false,
    { "hilary", "Hilary's Necklace" },
    { "oslow", "The Lost Tools" },
    { "verner", "Underbelly Scales" },
  },
  { pack = "Barrens", zone = "The Barrens", horde = true,
    { "sergra", "Plainstrider Menace" },
    { "mankrik", "Lost in Battle" },
    { "thork", "Disrupt the Attacks" },
    { "helbrim", "Fungal Spores" },
    { "darsok", "Harpy Raiders" },
    { "gazrog", "Raptor Thieves" },
    { "regthar", "Centaur Bracers" },
    { "korran", "Egg Hunt" },
    { "grub", "Dig Rat Stew" },
    { "tatternack", "Weapons of Choice" },
    { "mangletooth", "Tribes at War" },
    { "gann", "Gann's Reclamation" },
    { "mebok", "Raptor Horns" },
    { "bigglefuzz", "Trouble at the Docks" },
  },
  { pack = "Silverpine", zone = "Silverpine Forest", horde = true,
    { "quinn", "Return to Quinn" },
    { "hadrec", "The Dead Fields" },
    { "renferrel", "Rot Hide Ichor" },
    { "dalar", "Prove Your Worth" },
    { "allister", "Maps and Runes" },
    { "faerleia", "Pyrewood Ambush" },
  },
}

local function boot(zone)
  local ns = Loader.Boot({
    packs = { "RPGDialogue_World", "RPGDialogue_" .. zone.pack },
    setup = function(s)
      s.zone, s.subzone, s.mapID = zone.zone, "", nil
      if zone.horde then
        local p = s.units.player
        p.race, p.raceFile, p.faction = "Orc", "Orc", "Horde"
      end
    end,
  })
  local opt = ns.db.settings
  opt.sounds, opt.instantText, opt.ackChance, opt.narration = false, true, 0, false
  return ns
end

local function visit(ns, key, title, ready)
  local conv = ns.Conversation
  if conv.session then conv.Finish() end
  local m = Mock.state
  m.now = m.now + 60
  local def = ns.Data.npcs[key]
  local id = type(def.id) == "number" and def.id or 91001
  m.units.npc = { guid = "Creature-0-1-0-1-" .. id .. "-AB", name = def.name, level = 20, reaction = 5 }
  m.questLog[9007] = title and { title = title, ready = ready }
  m.gossipActive = title and { { title = title, questID = 9007, isComplete = ready } } or {}
  local frame = _G.GossipFrame or Mock.NewFrame("Frame", "GossipFrame")
  frame:Show()
  Mock.Fire("GOSSIP_SHOW")
  Mock.RunTimers()
  local s = assert(conv.session)
  eq(s.info.key, key)
  return s
end

local function remarks(ns, s, expected, handIn)
  local rows, game = {}, nil
  for i, e in ipairs(s.choiceEntries) do
    local when = e.choice.when
    if e.choice.paged and when and (when.metBefore == false or when.questReady) then
      ok(not e.exit)
      ok(ns.UI.Dialogue.Frame().buttons[i]:IsShown(), "hidden reply")
      rows[#rows + 1] = i
    end
    if e.game and e.game.questID == 9007 then game = i end
  end
  eq(#rows, expected, s.info.key .. " on page one, " .. tostring(s.lastLine))
  if handIn then
    ok(game and ns.UI.Dialogue.Frame().buttons[game]:IsShown(), "missing hand-in")
    eq(ns.Compat.QuestState(9007), "ready")
  end
  return rows
end

local function choose(ns, s, row)
  local choice = s.choiceEntries[row].choice
  ns.UI.Dialogue.Click(row)
  eq(s.lastText, choice.reply)
  return choice
end

describe("There and Back", function()
  for _, zone in ipairs(zones) do
    local ns
    for index, case in ipairs(zone) do
      local key, title = unpack(case)
      it(title .. " keeps the pair together and the hand-in available", function()
        ns = ns or boot(zone)
        local s = visit(ns, key)
        local rows = remarks(ns, s, 2)
        local pick = index % 2 + 1
        local first = choose(ns, s, rows[pick])
        remarks(ns, s, 0)
        s = visit(ns, key, title, false)
        remarks(ns, s, 0)
        s = visit(ns, key, title, true)
        eq(ns.Data.lines[s.lastLine].when.npcFlagBefore, first.fx.npcFlag.set[2])
        choose(ns, s, remarks(ns, s, 2, true)[3 - pick])
        remarks(ns, s, 0, true)
        remarks(ns, visit(ns, key, title, true), 0, true)
      end)
    end
  end

  it("leaves the map joke out if the player skipped Verna's opening", function()
    local ns = boot(zones[1])
    visit(ns, "verna")
    local s = visit(ns, "verna", "Poor Old Blanchy", true)
    eq(s.lastLine, "verna.visit_ready")
    remarks(ns, s, 2, true)
  end)

  it("keeps the hunt for Olgra and the news of her death apart", function()
    local ns = boot(zones[5])
    local s = visit(ns, "mankrik", "Lost in Battle", false)
    local function available(text)
      for _, e in ipairs(ns.Engine.Choices(s.nodeDef, s.ctx, s.env, { max = 100 })) do
        if e.choice.text == text then return true end
      end
    end
    ok(available("Are you sure you want revenge more than answers?"))
    ok(not available("I found Olgra. She died south of here, near the road."))
    s = visit(ns, "mankrik", "Lost in Battle", true)
    ok(not available("Are you sure you want revenge more than answers?"))
    choose(ns, s, remarks(ns, s, 2, true)[2])
    contains(s.lastText, "I look for her")
    ok(not available("Are you sure you want revenge more than answers?"))
    remarks(ns, s, 0, true)
  end)

  it("lets Hilary meet the player at hand-in without assuming that they spoke before", function()
    local ns = boot(zones[4])
    local s = visit(ns, "hilary", "Hilary's Necklace", true)
    eq(s.lastLine, "hilary.visit_ready")
    choose(ns, s, remarks(ns, s, 2, true)[2])
    remarks(ns, s, 0, true)
  end)
end)
