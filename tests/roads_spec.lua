-- Walk both paths using the conversation buttons and only the zones reached so far.
local routes = {
  -- Favor, home pack, home zone, destination zone, witness is back home.
  { "farley_bread", "Elwynn", "Elwynn Forest", "Westfall" },
  { "ragnar_rations", "Ironforge", "Dun Morogh", "Loch Modan" },
  { "denalan_browse", "Teldrassil", "Teldrassil", "Darkshore" },
  { "parker_count", "Redridge", "Redridge Mountains", "Duskwood" },
  { "takrin_rearguard", "Durotar", "Durotar", "The Barrens" },
  { "harken_shadow", "Mulgore", "Mulgore", "Thunder Bluff", true },
  { "sevren_register", "Tirisfal", "Tirisfal Glades", "Silverpine Forest" },
  { "gadrin_lesson", "Durotar", "Durotar", "Orgrimmar", true },
}

local function boot(route, zone, char, missing)
  local dest = route[4]:gsub("^The ", ""):gsub(" Forest$", ""):gsub(" ", "")
  local ns = Loader.Boot({
    packs = { "RPGDialogue_World", "RPGDialogue_" .. route[2], not missing and ("RPGDialogue_" .. dest) or nil },
    char = char,
    setup = function(s)
      s.zone, s.subzone, s.mapID = zone or route[3], "", nil
      s.units.player.level = 30
      if route[2] == "Durotar" or route[2] == "Mulgore" or route[2] == "Tirisfal" then
        s.units.player.race, s.units.player.raceFile, s.units.player.faction = "Orc", "Orc", "Horde"
      end
    end,
  })
  ns.db.settings.instantText, ns.db.settings.sounds, ns.db.settings.ackChance = true, false, 0
  ns.db.settings.openMode = "full"
  return ns, ns.Data.errands[route[1]]
end

local function travel(ns, zone)
  ns.Conversation.Finish()
  Mock.state.zone, Mock.state.subzone, Mock.state.mapID = zone, "", nil
  Mock.Fire("ZONE_CHANGED_NEW_AREA")
  Mock.RunTimers()
end

local function meet(ns, key)
  if ns.Conversation.session then ns.Conversation.Finish() end
  Mock.state.now = Mock.state.now + 60
  local npc = assert(ns.Data.npcs[key], "missing " .. key)
  Mock.state.units.npc = { guid = "Creature-0-1-0-1-99001-AB", name = npc.name, level = 20, reaction = 5 }
  local frame = _G.GossipFrame or Mock.NewFrame("Frame", "GossipFrame")
  frame:Show()
  Mock.Fire("GOSSIP_SHOW")
  Mock.RunTimers()
  local s = ns.Conversation.session
  eq(s.info.key, key)
  return s
end

local function click(ns, def, action, answer)
  local s = ns.Conversation.session
  for i, row in ipairs(s.choiceEntries) do
    if row.errand == def.id and row.action == action and row.answer == answer then
      ok(ns.UI.Dialogue.Frame().buttons[i]:IsShown())
      ns.UI.Dialogue.Click(i)
      return s.lastText
    end
  end
  error("missing " .. action .. " at " .. s.info.key, 2)
end

local function take(ns, def)
  local giver = meet(ns, def.npc)
  eq(ns.Errands.Act(def.id, "offer", giver.env), nil)
  eq(click(ns, def, "ask"), def.offer)
  eq(ns.char.errands[def.id], nil)
  eq(click(ns, def, "offer"), def.accepted)
  eq(ns.Errands.Act(def.id, "complete", giver.env), nil)
end

describe("The Roads Between Us", function()
  it("only starts for the right faction, level and available destination", function()
    local ns, def = boot(routes[1], nil, nil, true)
    local function offered()
      local s = meet(ns, def.npc)
      for _, e in ipairs(s.choiceEntries) do if e.errand == def.id then return true end end
      return false
    end
    eq(offered(), false)
    ns, def = boot(routes[1])
    ns.db.settings.packs["rpgd.westfall"] = false
    eq(offered(), false)
    ns.db.settings.packs["rpgd.westfall"] = true
    Mock.state.units.player.level = 7
    eq(offered(), false)
    Mock.state.units.player.level, Mock.state.units.player.faction = 8, "Horde"
    eq(offered(), false)
    Mock.state.units.player.faction = "Alliance"
    eq(offered(), true)
    eq(click(ns, def, "ask"), def.offer)
    eq(click(ns, def, "later"), def.later)
    eq(ns.char.errands[def.id], nil)
    eq(#ns.Errands.Pending(), 0)
    local s = meet(ns, def.npc)
    ok(ns.Errands.ChoicesFor(s.info, s.ctx, s.env)[1].quiet)
    take(ns, def)
  end)

  it("restores a message and its news on either side of a zone boundary", function()
    local route = routes[1]
    local ns, def = boot(route)
    take(ns, def)
    local function reload(zone)
      ns.Conversation.Finish()
      Mock.Fire("PLAYER_LOGOUT")
      ns, def = boot(route, zone, ns.char)
      ok(ns.Export.Apply(assert(ns.Export.Check(ns.Export.Build()))))
    end
    reload(route[4])
    eq(ns.Data.npcs[def.npc], nil)
    contains(ns.Journal.Text("stories", "goldshire"), def.need.destination)
    meet(ns, def.need.talk)
    click(ns, def, "answer", "road")
    reload(route[3])
    eq(ns.Data.npcs[def.need.talk], nil)
    contains(ns.Journal.Text("stories", "small loaves"), def.title)
    contains(ns.Journal.Text("stories", "Westfall"), def.answers[2].text)
    meet(ns, def.npc)
    click(ns, def, "complete")
    local id = def.answers[2].reward.letter
    local mail = ns.char.letters[id]
    ns.Letters.Deliver(mail.due - 1)
    eq(mail.arrived, nil)
    ns.Letters.Deliver(mail.due)
    ok(mail.arrived)
    ns.Letters.Reply(id, 2)
    reload(route[4])
    local text = ns.Letters.Def(id).replies[2].response
    eq(meet(ns, def.need.talk).lastText, text)
    eq(meet(ns, def.witness).lastText, def.answers[2].echo.text)
    reload(route[3])
    eq(ns.Letters.News(def.need.talk), nil)
    eq(ns.Errands.News(def.witness), nil)
    contains(ns.Journal.Text("stories", "Lewis"), text)
    ns.db.settings.journalVoice = "third"
    contains(ns.Journal.Text("stories", def.title), "They wrote,")
    contains(ns.Journal.Text("stories", def.title), "They said,")
    ns.Letters.Burn(id)
    ok(not ns.Journal.Text("stories"):find(ns.Letters.Def(id).subject, 1, true))
    contains(ns.Journal.Text("stories", "[%"), ns.L.J_NO_MATCH)
  end)

  it("leaves the third speaker and standing available with mail turned off", function()
    local ns, def = boot(routes[1])
    ns.db.settings.letters = false
    take(ns, def)
    travel(ns, "Westfall")
    meet(ns, "salma")
    click(ns, def, "answer", "kitchen")
    travel(ns, "Elwynn Forest")
    meet(ns, "farley")
    click(ns, def, "complete")
    eq(ns.char.letters[def.answers[1].reward.letter], nil)
    eq(ns.char.towns.westfall_farms.value, 2)
    ok(ns.Errands.News("lewis"))
  end)

  it("maps every eligible reply to its own spoken response by stable ID", function()
    local ns = boot(routes[1])
    local player, count = Mock.state.units.player, 0
    for _, route in ipairs(routes) do
      for _, a in ipairs(ns.Data.errands[route[1]].answers) do
        local id = a.reward.letter
        local letter = ns.Letters.Def(id)
        for _, option in ipairs(letter.replies) do
          local gate = option.when or {}
          player.classFile, player.raceFile = gate.class or "NONE", gate.race or "Other"
          ns.Compat.Professions = function()
            return gate.profession and { { name = gate.profession, skill = 1 } } or {}
          end
          ns.char.letters[id] = { arrived = Mock.state.now }
          local list = ns.Letters.Replies(id)
          eq(#list, option.when and 3 or 2)
          for i, r in ipairs(list) do
            if r.id == option.id then ns.Letters.Reply(id, i) end
          end
          eq(ns.char.letters[id].replyText, option.text)
          eq(ns.Letters.News(letter.npc).text, option.response)
          count = count + 1
        end
        ns.char.letters[id] = nil
      end
    end
    eq(count, 56)
  end)

  for _, route in ipairs(routes) do
    for side = 1, 2 do
      it(route[1] .. " path " .. side .. " carries one answer, letter and follow-up", function()
        local ns, def = boot(route)
        local id, dest = def.id, def.need.talk
        if side == 2 then ns.db.settings.openMode = "compact" end
        take(ns, def)
        eq(ns.Data.npcs[dest], nil)
        contains(ns.Journal.Text("stories", route[4]:upper()), def.title)
        contains(ns.Journal.Text("stories", def.title), def.need.destination)
        travel(ns, route[4])
        local recipient = meet(ns, dest)
        local a, other = def.answers[side], def.answers[3 - side]
        eq(recipient.choiceEntries[1].answer, def.answers[1].id)
        eq(recipient.choiceEntries[2].answer, def.answers[2].id)
        eq(click(ns, def, "answer", a.id), a.reply)
        eq(ns.Errands.Act(id, "answer", recipient.env, other.id), nil)
        eq(ns.Errands.News(def.witness), nil)
        contains(ns.Journal.Text("stories", a.doneChoice), def.home)
        travel(ns, route[3])
        local giver = meet(ns, def.npc)
        local affinity = giver.mem.affinity
        eq(click(ns, def, "complete"), a.thanks)
        eq(ns.Errands.Act(id, "complete", giver.env), nil)
        eq(giver.mem.affinity, affinity + 1)
        eq(#ns.Errands.Pending(), 0)
        local lid = a.reward.letter
        local rec, letter = ns.char.letters[lid], ns.Letters.Def(lid)
        eq(ns.char.letters[other.reward.letter], nil)
        eq(rec.due - rec.sent, 1800)
        eq(letter.npc, dest)
        local page = ns.Journal.Text("stories", a.text)
        contains(page, def.title)
        ok(not page:find(other.text, 1, true))
        ok(not page:find(a.echo.text, 1, true))
        contains(page, def.witnessPlace)
        ok(not page:find(letter.subject, 1, true))
        ns.Letters.Reply(lid, 1)
        eq(rec.reply, nil)
        eq(ns.Letters.Deliver(rec.due, lid), 1)
        contains(ns.Journal.Text("stories", letter.subject), def.title)
        local before = ns.char.npc[dest].affinity
        ns.Letters.Reply(lid, 1)
        ns.Letters.Reply(lid, 2)
        eq(ns.char.npc[dest].affinity, before + 1)
        eq(rec.replyText, letter.replies[1].text)
        contains(ns.Journal.Text("stories", rec.replyText), def.title)
        if not route[5] then travel(ns, route[4]) end
        local witness = meet(ns, def.witness)
        eq(witness.lastText, a.echo.text)
        eq(ns.Errands.News(def.witness), nil)
        eq(click(ns, def, "follow"), a.echo.reply)
        eq(ns.Errands.Act(id, "follow", witness.env), nil)
        contains(ns.Journal.Text("stories", def.witnessName), a.echo.reply)
        ok(meet(ns, def.witness).lastText ~= a.echo.text)
        if route[5] then travel(ns, route[4]) end
        local response = letter.replies[1].response
        ok(not ns.Journal.Text("stories"):find(response, 1, true))
        eq(meet(ns, dest).lastText, response)
        eq(ns.Letters.News(dest), nil)
        contains(ns.Journal.Text("stories", response), def.title)
        ok(meet(ns, dest).lastText ~= response)
      end)
    end
  end
end)
