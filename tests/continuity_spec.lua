-- Exercise login, logout and import with the speaker's original zone pack absent.
local function boot(zone, char)
  return Loader.Boot({
    packs = { "RPGDialogue_World", "RPGDialogue_Elwynn", "RPGDialogue_Westfall", "RPGDialogue_Durotar" },
    char = char,
    setup = function(s)
      s.zone, s.subzone, s.mapID = zone, "", nil
      s.units.player.level = 12
      if zone == "Durotar" then
        s.units.player.race, s.units.player.raceFile, s.units.player.faction = "Orc", "Orc", "Horde"
      end
    end,
  })
end

local function roundTrip(ns)
  local payload = assert(ns.Export.Check(ns.Export.Build()))
  ok(ns.Export.Apply(payload))
end

it("writes the initial arrival once, even when the zone is known before login", function()
  for _, zone in ipairs({ "Elwynn Forest", "Durotar" }) do
    local ns = boot(zone)
    ok(ns.char.deeds["zone:" .. zone])
    ok(ns.char.arrived[zone])
    local n = #ns.char.journal
    ok(n > 0)
    Mock.Fire("PLAYER_ENTERING_WORLD")
    Mock.Fire("ZONE_CHANGED_NEW_AREA")
    eq(#ns.char.journal, n)
  end
end)

it("shows and searches the actual answer in both journal pages after changing zones", function()
  local ns = boot("Elwynn Forest")
  Mock.state.units.npc = { guid = "Creature-0-1-0-1-197-AB", name = "Marshal McBride", level = 20, reaction = 5 }
  Mock.NewFrame("Frame", "GossipFrame"):Show()
  Mock.Fire("GOSSIP_SHOW")
  Mock.RunTimers()
  ns.Topics.Teach("kobolds")
  ns.Conversation.Ask("kobolds")
  local text = ns.Conversation.session.lastText
  ns.Conversation.Finish()
  local gid = ns.char.topics.kobolds.said[1].gid
  eq(ns.char.topics.kobolds.said[1].text, text)
  Mock.Fire("PLAYER_LOGOUT")
  ns = boot("Westfall", ns.char)
  eq(ns.Data.Line(gid), nil)
  roundTrip(ns)
  contains(ns.Journal.Text("heard", text), text)
  contains(ns.Journal.Text("people", text), text)
end)

it("bounds saved quotes without splitting a multi-byte character", function()
  local ns = Loader.Boot()
  local prefix = ("a"):rep(156)
  eq(ns.Memory.Quote("|cffffffff" .. prefix .. "’word|r", 160), prefix .. "...")
end)

it("keeps once-only lines and notices after trimming and importing away from home", function()
  local ns = boot("Elwynn Forest")
  local id = "dughan.lie_hogger"
  ns.char.claims.player.player_killed_hogger = { t = ns.Compat.Now() }
  local function eligible()
    local info = { key = "dughan", name = "Marshal Dughan", def = ns.Data.npcs.dughan }
    local ctx = ns.Context.New({ spoof = {} })
    local env = ns.Engine.NewEnv(info, ctx, ns.Memory.Begin("dughan", info))
    local candidate = { line = ns.Data.Line(id), base = 400, src = "own" }
    return ns.Engine.Pick("line", { candidate }, ctx, env) ~= nil
  end
  ok(eligible())
  ns.Memory.MarkSeen(id, ns.Data.Line(id))
  ns.Memory.MarkSeen("notice", { _slot = "notice" })
  ns.Memory.MarkSeen("ordinary", { _slot = "notice", repeatable = true })
  Mock.Fire("PLAYER_LOGOUT")
  ns = boot("Westfall", ns.char)
  eq(ns.Data.Line(id), nil)
  for i = 1, ns.SavedData.LIMITS.seen do
    ns.char.seen["filler" .. i] = { n = 1, t = ns.Compat.Now() + i }
  end
  Mock.Fire("PLAYER_LOGOUT")
  eq(ns.char.seen[id], nil)
  roundTrip(ns)
  ns = boot("Elwynn Forest", ns.char)
  eq(ns.char.onceSeen.notice, true)
  eq(ns.char.onceSeen.ordinary, nil)
  eq(eligible(), false)
end)

it("protects old saves without copying subsequent ordinary history into permanent memory", function()
  local ns = Loader.Boot({ char = { seen = { old = { n = 1, t = 12 } } } })
  eq(ns.char.onceSeen.old, true)
  ns.Memory.MarkSeen("new", {})
  ns = Loader.Boot({ char = ns.char })
  eq(ns.char.onceSeen.new, nil)
end)

it("keeps unread entries across a fold and counts a partially read summary as unread", function()
  local ns = Loader.Boot()
  local limit = ns.SavedData.LIMITS.journal
  for i = 1, limit + 20 do ns.char.journal[i] = { t = i } end
  ns.char.journalRead = limit
  ns.SavedData.Trim()
  eq(ns.Journal.Unread(), 20)
  ns.char.journalRead = 1
  ns.char.journal[limit + 1] = { t = limit + 21 }
  ns.SavedData.Trim()
  eq(ns.Journal.Unread(), limit)
end)
