-- Real zone packs and dialogue buttons, with a fresh character for each ending.
local towns = {
  { "belm_knock", "Ironforge", "Dun Morogh" },
  { "keldamyr_lamps", "Teldrassil", "Teldrassil" },
  { "heather_arrows", "Westfall", "Westfall" },
  { "brianna_fiddle", "Redridge", "Redridge Mountains" },
  { "grosk_shields", "Durotar", "Durotar", true },
  { "kauth_tracks", "Mulgore", "Mulgore", true },
  { "renee_register", "Tirisfal", "Tirisfal Glades", true },
  { "boorand_banner", "Barrens", "The Barrens", true },
  { "skindle_captain", "Stranglethorn", "Stranglethorn Vale" },
  { "fizzgrimble_water", "Tanaris", "Tanaris" },
}

local function boot(town, horde, char, away)
  local ns = Loader.Boot({
    packs = { "RPGDialogue_World", "RPGDialogue_" .. town[2] }, char = char,
    setup = function(s)
      s.zone, s.subzone, s.mapID = away or town[3], "", nil
      s.units.player.level = 40
      if horde then
        s.units.player.race, s.units.player.raceFile, s.units.player.faction = "Orc", "Orc", "Horde"
      end
    end,
  })
  ns.db.settings.instantText, ns.db.settings.sounds, ns.db.settings.ackChance = true, false, 0
  ns.db.settings.openMode = "full"
  return ns, assert(ns.Data.mysteries[town[1]])
end

local function meet(ns, key)
  if ns.Conversation.session then ns.Conversation.Finish() end
  Mock.state.now = Mock.state.now + 60
  local npc = assert(ns.Data.npcs[key], "missing " .. key)
  Mock.state.units.npc = { guid = "Creature-0-1-0-1-91001-AB", name = npc.name, level = 20, reaction = 5 }
  local frame = _G.GossipFrame or Mock.NewFrame("Frame", "GossipFrame")
  frame:Show()
  Mock.Fire("GOSSIP_SHOW")
  Mock.RunTimers()
  local s = ns.Conversation.session
  eq(s.info.key, key)
  return s
end

local function find(s, action, answer)
  for i, row in ipairs(s.choiceEntries or {}) do
    if row.mystery and row.action == action and row.answer == answer then return i, row end
  end
end

local function pick(ns, action, answer)
  local s = ns.Conversation.session
  local i, row = find(s, action, answer)
  ok(i and ns.UI.Dialogue.Frame().buttons[i]:IsShown(), "missing " .. action .. " at " .. s.info.key)
  ns.UI.Dialogue.Click(i)
  return s.lastText, row
end

local function start(ns, def)
  meet(ns, def.host)
  eq(pick(ns, "hear"), def.opening)
  eq(ns.char.mysteries[def.id], nil)
  eq(pick(ns, "start"), def.leads)
  return ns.char.mysteries[def.id]
end

local function interview(ns, w)
  local s = meet(ns, w.npc)
  eq(s.info.name, w.name)
  eq(pick(ns, "ask"), w.first)
  eq(pick(ns, "probe"), w.detail)
  ok(not find(s, "ask") and not find(s, "probe"))
end

describe("Inn mysteries", function()
  for index, town in ipairs(towns) do
    for branch = 1, 3 do
      it(town[1] .. " ending " .. branch .. " with the interviews in a different order", function()
        local ns, def = boot(town, town[4] or (index > 8 and branch == 2))
        if branch == 2 then ns.db.settings.openMode = "compact" end
        local rec = start(ns, def)
        local e = def.endings[branch]
        local first, second, last = def.witnesses[branch], def.witnesses[branch % 3 + 1], def.witnesses[(branch + 1) % 3 + 1]
        local page = ns.Journal.Text("stories", def.title)
        contains(page, def.name)
        contains(page, first.name)
        ok(not page:find(first.first, 1, true))
        interview(ns, first)
        ok(not find(meet(ns, def.host), "weigh"))
        interview(ns, second)
        local s = meet(ns, def.host)
        local recap = pick(ns, "recap")
        contains(recap, first.recap)
        contains(recap, second.recap)
        ok(not recap:find(last.recap, 1, true))
        eq(pick(ns, "weigh"), def.question)
        ok(find(s, "settle", def.endings[1].id))
        ok(find(s, "settle", def.endings[2].id))
        ok(not find(s, "settle", def.endings[3].id))
        ok(find(s, "lead", last.npc))
        local forged = { mystery = def.id, speaker = def.host, action = "settle", answer = def.endings[3].id }
        eq(ns.Mysteries.Act(forged, s.env), nil)
        if branch == 3 then
          eq(pick(ns, "lead", last.npc), last.hint)
          contains(ns.Journal.Text("stories", last.name), last.hint)
          ok(ns.Mysteries.ChoicesFor(def.host, s.ctx, s.env)[1].quiet)
          ok(not rec.done)
          ok(not find(s, "settle", e.id))
          interview(ns, last)
          eq(rec.lead, nil)
          contains(ns.Journal.Text("stories", last.detail), def.title)
          s = meet(ns, def.host)
          ok(not ns.Mysteries.ChoicesFor(def.host, s.ctx, s.env)[1].quiet)
          contains(pick(ns, "recap"), last.recap)
          pick(ns, "weigh")
          ok(not find(s, "lead", last.npc))
        end
        local before, affinity = #ns.char.journal, s.mem.affinity
        local words = rec.accounts[e.npc] and e.heard or e
        local reply, row = pick(ns, "settle", e.id)
        eq(row.choice.text, words.text)
        eq(reply, words.reply)
        eq(rec.ending, e.id)
        eq(ns.Mysteries.Act(row, s.env), nil)
        eq(#ns.char.journal, before + 1)
        eq(s.mem.affinity, affinity + 1)
        local townId, change = next(e.fx.standing)
        eq(ns.char.towns[townId].value, change)
        contains(ns.Journal.Text("chronicle"), e.journal.first)
        page = ns.Journal.Text("stories", words.text)
        contains(page, first.detail)
        contains(page, words.reply)
        ok(not page:find(e.echo.text, 1, true))
        if branch ~= 3 then ok(not page:find(last.detail, 1, true)) end
        eq(ns.Mysteries.News(e.npc), e.echo)
        eq(meet(ns, e.npc).lastText, e.echo.text)
        eq(ns.Mysteries.News(e.npc), nil)
        eq(pick(ns, "follow"), e.echo.reply)
        contains(ns.Journal.Text("stories", e.echo.reply), def.title)
        local repeatVisit = meet(ns, e.npc)
        ok(repeatVisit.lastText ~= e.echo.text and not find(repeatVisit, "follow"))
        ok(not find(meet(ns, def.host), "hear"))
      end)
    end
  end
end)

describe("Evidence and return visits", function()
  it("restores the story after directions and views only on the opening page", function()
    local ns, def = boot(towns[5], true)
    local C = ns.Conversation
    local s = meet(ns, def.host)
    local function directions()
      C.Ask("whereis")
      for i, entry in ipairs(s.choiceEntries) do
        if entry.whereDone then C.Choose(i); return end
      end
      error("missing return from directions")
    end
    directions()
    ok(find(s, "hear"))
    s.viewTopic = "advice"
    C.OfferChoices(s)
    ok(find(s, "hear"))
    C.ShowNode("voice_spoon")
    directions()
    ok(not find(s, "hear"))
    eq(s.node, "voice_spoon")
  end)

  it("only cites complete accounts and preserves the original dialogue of old saves", function()
    local ns, def = boot(towns[7], true)
    local rec = start(ns, def)
    local e = def.endings[1]
    interview(ns, def.witnesses[2])
    interview(ns, def.witnesses[3])
    meet(ns, e.npc)
    pick(ns, "ask")
    local s = meet(ns, def.host)
    pick(ns, "weigh")
    local _, old = find(s, "settle", e.id)
    eq(old.choice.text, e.text)
    rec.accounts[e.npc].detail = Mock.state.now
    eq(ns.Mysteries.Act(old, s.env), nil)
    eq(rec.ending, nil)
    rec.ending, rec.done = e.id, Mock.state.now
    local page = ns.Journal.Text("stories", def.title)
    contains(page, e.text)
    contains(page, e.reply)
    ok(not page:find(e.heard.reply, 1, true))
  end)

  it("requires a willing, eligible player and accepts the same request on a later visit", function()
    local ns, def = boot(towns[1])
    local player = Mock.state.units.player
    player.level = 4
    ok(not find(meet(ns, def.host), "hear"))
    player.level, player.faction = 5, "Horde"
    ok(not find(meet(ns, def.host), "hear"))
    player.faction = "Alliance"
    local s = meet(ns, def.host)
    pick(ns, "hear")
    local _, stale = find(s, "start")
    pick(ns, "later")
    ok(not find(s, "hear"))
    eq(ns.Mysteries.Act(stale, s.env), nil)
    eq(ns.char.mysteries[def.id], nil)
    eq(#ns.Mysteries.List(), 0)
    ok(start(ns, def))
  end)

  it("keeps a partial account across a logout and restores a settled case away from home", function()
    local town = towns[7]
    local ns, def = boot(town, true)
    local function reload(away)
      ns.Conversation.Finish()
      Mock.Fire("PLAYER_LOGOUT")
      ns, def = boot(town, true, ns.char, away)
      ok(ns.Export.Apply(assert(ns.Export.Check(ns.Export.Build()))))
    end
    start(ns, def)
    local a, b, c = unpack(def.witnesses)
    local s = meet(ns, a.npc)
    local _, stale = find(s, "ask")
    pick(ns, "ask")
    s = meet(ns, b.npc)
    eq(ns.Mysteries.Act(stale, s.env), nil)
    ok(find(s, "ask"))
    reload("Orgrimmar")
    eq(ns.Data.npcs[def.host], nil)
    local page = ns.Journal.Text("stories", a.name)
    contains(page, a.first)
    ok(not page:find(a.detail, 1, true))
    ok(not page:find(c.first, 1, true))
    reload()
    s = meet(ns, a.npc)
    ok(not find(s, "ask"))
    eq(pick(ns, "probe"), a.detail)
    meet(ns, def.host)
    eq(pick(ns, "recap"), a.recap)
    interview(ns, b)
    meet(ns, def.host)
    pick(ns, "weigh")
    local e = def.endings[1]
    pick(ns, "settle", e.id)
    reload("Orgrimmar")
    ns.db.settings.journalVoice = "third"
    contains(ns.Journal.Text("stories", e.heard.text), "They said,")
    contains(ns.Journal.Text("stories", e.heard.text), e.heard.reply)
    eq(ns.Mysteries.News(e.npc)._gid, e.echo._gid)
    reload()
    eq(meet(ns, e.npc).lastText, e.echo.text)
    reload()
    eq(ns.Mysteries.News(e.npc), nil)
    meet(ns, e.npc)
    eq(pick(ns, "follow"), e.echo.reply)
    reload("Orgrimmar")
    contains(ns.Journal.Text("stories", e.echo.reply), def.title)
  end)

  it("keeps optional insights separate from required clues, including across characters", function()
    local ns = boot(towns[1])
    local total = 0
    for _, town in ipairs(towns) do
      local def = ns.Data.mysteries[town[1]]
      local rec = { started = Mock.state.now, accounts = {} }
      ns.char.mysteries[def.id] = rec
      for _, w in ipairs(def.witnesses) do
        rec.accounts[w.npc] = { asked = 1, detail = 2 }
        local gate = w.extra.when
        local ctx = { class = "NONE", race = "Other", professions = {} }
        local env = { info = { key = w.npc }, ctx = ctx }
        eq(#ns.Mysteries.ChoicesFor(w.npc, ctx, env), 0)
        ctx.class, ctx.race = gate.class, gate.race
        if gate.profession then ctx.professions[gate.profession] = 1 end
        local row = ns.Mysteries.ChoicesFor(w.npc, ctx, env)[1]
        eq(row.choice.text, w.extra.ask)
        local count = ns.Mysteries.Count(def, rec)
        eq(ns.Mysteries.Act(row, env), w.extra.reply)
        eq(ns.Mysteries.Act(row, env), nil)
        eq(ns.Mysteries.Count(def, rec), count)
        contains(ns.Journal.Text("stories", w.extra.ask), w.extra.reply)
        total = total + 1
      end
    end
    eq(total, 30)
    local other = boot(towns[1])
    eq(#other.Mysteries.List(), 0)
  end)
end)
