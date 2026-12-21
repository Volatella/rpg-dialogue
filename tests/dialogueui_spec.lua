-- Working with DialogueUI (Peterodox's addon that replaces the gossip and quest windows):
-- the box talks first over DialogueUI's waiting window, then hands over to it.

local function boot(opts)
  opts = opts or {}
  local dui
  local ns = Loader.Boot({
    packs = { "RPGDialogue_TestPack", "RPGDialogue_TestPack2" },
    db = opts.db,
    setup = function(state)
      state.units.player.level = 2
      if opts.addon ~= false then
        table.insert(state.addons, { name = opts.addon or "DialogueUI", meta = {}, loaded = true })
      end
      -- DialogueUI's window: a global frame, hidden until it handles an event.
      dui = Mock.NewFrame("Frame", "DUIQuestFrame")
      dui:Hide()
    end,
  })
  ns.db.settings.instantText = true
  ns.db.settings.sounds = false
  for _, n in ipairs({ "GossipFrame", "QuestFrame", "MerchantFrame" }) do if _G[n] then _G[n]:Hide() end end
  return ns, dui
end

local function talk(name)
  Mock.state.units.npc = { guid = "Creature-0-1-0-1-197-AB", name = name, level = 20, reaction = 5 }
  Mock.Fire("GOSSIP_SHOW")
  Mock.RunTimers()
end

local function called(name)
  for _, c in ipairs(Mock.calls) do if c[1] == name then return c[2] end end
end

local function press(ns, key)
  local keys = ns.UI.Dialogue.Frame().keys
  local propagate
  keys.SetPropagateKeyboardInput = function(_, v) propagate = v end
  keys:GetScript("OnKeyDown")(keys, key)
  return propagate
end

describe("With DialogueUI", function()
  it("talks first by default, over DialogueUI's window, which waits invisible underneath", function()
    local ns, dui = boot()
    eq(ns.db.settings.otherAddons, "auto")
    eq(ns.Integrations.Mode(), "normal")
    talk("Marshal McBride")
    eq(ns.UI.Dialogue.IsShown(), true, "our box")
    -- DialogueUI shows its window a moment later, and fades it in itself.
    dui:Show()
    eq(dui:GetAlpha(), 0, "taken under the box")
    dui:SetAlpha(0.4)
    eq(dui:GetAlpha(), 0, "its own fade-in can't bring it back while we talk")
    ok(ns.Conversation.OverOtherWindow())
  end)

  it("keeps its number keys away from DialogueUI while the box is up", function()
    local ns, dui = boot()
    talk("Marshal McBride")
    dui:Show()
    eq(press(ns, "9"), false, "a number we don't use doesn't reach DialogueUI")
    eq(press(ns, "F1"), true, "other keys pass")
    eq(ns.UI.Dialogue.IsShown(), true)
  end)

  it("hands over to DialogueUI's window on Get on with it", function()
    local ns, dui = boot()
    talk("Marshal McBride")
    dui:Show()
    ns.Conversation.Business()
    eq(ns.UI.Dialogue.IsShown(), false)
    eq(dui:GetAlpha(), 1, "DialogueUI's window is back")
    eq(dui:IsShown(), true, "never hidden (that would end the conversation)")
    dui:SetAlpha(0.5)
    eq(dui:GetAlpha(), 0.5, "no longer held")
    eq(ns.Conversation.OverOtherWindow(), false)
  end)

  it("hands over with a game option picked, and when DialogueUI was already up", function()
    local ns, dui = boot()
    ns.db.settings.pagesInBox = false
    Mock.state.gossipOptions = { { gossipOptionID = 77, name = "I want to browse your goods." } }
    dui:Show()
    dui:SetAlpha(1)
    talk("Marshal McBride")
    eq(dui:GetAlpha(), 0, "faded when the box opened over it")
    local f = ns.UI.Dialogue.Frame()
    local pick
    for i, b in ipairs(f.buttons) do
      if b:IsShown() and (b.label:GetText() or ""):find("browse your goods", 1, true) then pick = i end
    end
    ok(pick, "the option is listed")
    Mock.calls = {}
    ns.UI.Dialogue.Click(pick)
    eq(called("SelectOption"), 77)
    eq(dui:GetAlpha(), 1)
    eq(ns.UI.Dialogue.IsShown(), false)
  end)

  it("keeps its windows outside the game UI, above DialogueUI's window", function()
    local ns = boot()
    talk("Marshal McBride")
    local f = ns.UI.Dialogue.Frame()
    eq(f:GetParent(), nil, "DialogueUI can fade the game UI without hiding the box")
    eq(ns.UI.Theme.Strata(), "FULLSCREEN_DIALOG")
    eq(ns.UI.Theme.Strata("blocker"), "FULLSCREEN")
  end)

  it("ends with DialogueUI's window and recovers it after an error", function()
    local ns, dui = boot()
    talk("Marshal McBride")
    dui:Show()
    ns.Conversation.Recover()
    eq(dui:GetAlpha(), 1)
    dui:Hide()
    Mock.Fire("GOSSIP_CLOSED")
    Mock.RunTimers()
    ok(not ns.Conversation.session or ns.Conversation.session.ended, "the visit ended with its window")
  end)

  it("still steps back for Immersion, and moves the old default over", function()
    local ns = boot({ addon = "Immersion" })
    eq(ns.Integrations.Mode(), "stepback")
    local ns2 = boot({ db = { schema = 4, settings = { otherAddons = "stepback" } } })
    eq(ns2.db.settings.otherAddons, "auto")
    eq(ns2.Integrations.Mode(), "normal")
    local ns3 = boot({ addon = false })
    eq(ns3.UI.Theme.Strata(), "DIALOG", "without DialogueUI nothing changes")
  end)
end)

---------------------------------------------------------------------------
-- Inside DialogueUI's window (the default): a stand-in with the methods its window has.
---------------------------------------------------------------------------
local function fakeWindow(opts)
  opts = opts or {}
  local f = Mock.NewFrame("Frame", "DUIQuestFrame")
  f:Hide()
  local log = { native = 0, layouts = 0 }
  local keys = Mock.NewFrame("Frame", nil, f)
  keys.actions = {}
  keys.SetIndexedAction = function(self, i, b) self.actions[i] = b; return tostring(i) end
  f.log, f.keys, f.buttons = log, keys, {}
  f.GetChildren = function() return keys end
  f.handler = "HandleGossip"
  f.HandleGossip = function(self) log.native = log.native + 1; self.text = "native gossip"; return true end
  f.HandleQuestProgress = function(self) log.native = log.native + 1; self.text = "native quest page"; return true end
  f.ReleaseAllObjects = function(self) self.buttons = {}; log.layouts = log.layouts + 1 end
  f.UseQuestLayout = function() end
  f.FormatParagraph = function(self, y, text)
    self.text = text
    if opts.broken then return y end
    local fs = Mock.NewFrame("FontString", nil, self)
    return y + 20, fs, fs
  end
  f.AcquireOptionButton = function(self)
    local b = Mock.NewFrame("Button", nil, self)
    b.Icon = Mock.NewFrame("Texture", nil, b)
    b.SetGossip = function(btn, data, hotkey) btn.name = (hotkey and (hotkey .. ". ") or "") .. data.name end
    self.buttons[#self.buttons + 1] = b
    return b
  end
  f.AcquireExitButton = function(self)
    local b = Mock.NewFrame("Button", nil, self)
    b.SetButtonExitGossip = function() end
    return b
  end
  f.SetScrollRange = function() end
  f.SetConsumeGossipClose = function(self, v) self.consumeClose = v end
  f.MarkQuestIsFromGossip = function(self, v) self.fromGossip = v end
  return f
end

local function bootInside(opts)
  local dui
  local ns = Loader.Boot({
    packs = { "RPGDialogue_TestPack", "RPGDialogue_TestPack2" },
    setup = function(state)
      state.units.player.level = 2
      table.insert(state.addons, { name = "DialogueUI", meta = {}, loaded = true })
      dui = fakeWindow(opts)
    end,
  })
  ns.db.settings.instantText = true
  ns.db.settings.sounds = false
  for _, n in ipairs({ "GossipFrame", "QuestFrame", "MerchantFrame" }) do if _G[n] then _G[n]:Hide() end end
  return ns, dui
end

-- The game's event, then DialogueUI showing its window and laying out the page (ShowUI).
local function visit(dui, name)
  Mock.state.units.npc = { guid = "Creature-0-1-0-1-197-AB", name = name, level = 20, reaction = 5 }
  Mock.Fire("GOSSIP_SHOW")
  Mock.RunTimers()
  dui:HandleGossip()
  dui:Show()
end

local function names(dui)
  local out = {}
  for _, b in ipairs(dui.buttons) do out[#out + 1] = b.name end
  return table.concat(out, " | ")
end

describe("Inside DialogueUI's window (default)", function()
  it("keeps Grosk's story and services when returning from directions", function()
    local dui
    local ns = Loader.Boot({
      packs = { "RPGDialogue_World", "RPGDialogue_Durotar" },
      setup = function(s)
        s.zone, s.subzone, s.mapID = "Durotar", "Razor Hill", nil
        local p = s.units.player
        p.level, p.race, p.raceFile, p.faction = 8, "Orc", "Orc", "Horde"
        table.insert(s.addons, { name = "DialogueUI", meta = {}, loaded = true })
        dui = fakeWindow()
      end,
    })
    local def = ns.Data.mysteries.grosk_shields
    Mock.state.gossipOptions = { { gossipOptionID = 87, name = "Make this inn my home" } }
    visit(dui, def.name)
    contains(names(dui), def.ask)
    ns.Conversation.Ask("whereis")
    contains(names(dui), ns.L.WHERE_DONE)
    for _, b in ipairs(dui.buttons) do
      if b.name:find(ns.L.WHERE_DONE, 1, true) then b.onClickFunc(b); break end
    end
    contains(names(dui), def.ask)
    contains(names(dui), "Make this inn my home")
    eq(dui.log.native, 0)
  end)

  it("compares three interviews and settles a mystery above the inn's services", function()
    local dui
    local ns = Loader.Boot({
      packs = { "RPGDialogue_World", "RPGDialogue_Ironforge" },
      setup = function(s)
        s.zone, s.subzone, s.mapID, s.units.player.level = "Dun Morogh", "Kharanos", nil, 5
        table.insert(s.addons, { name = "DialogueUI", meta = {}, loaded = true })
        dui = fakeWindow()
      end,
    })
    local def = ns.Data.mysteries.belm_knock
    local record = { started = Mock.state.now, accounts = {} }
    for _, w in ipairs(def.witnesses) do record.accounts[w.npc] = { asked = 1, detail = 2 } end
    ns.char.mysteries[def.id] = record
    Mock.state.gossipOptions = { { gossipOptionID = 87, name = "Make this inn my home" } }
    local function pick(text)
      for _, b in ipairs(dui.buttons) do
        if b.name:find(text, 1, true) then b.onClickFunc(b); return end
      end
      error("missing " .. text)
    end
    visit(dui, def.name)
    eq(ns.Conversation.session.view, "dui")
    local hook = "You ducked when they raised their mugs, Belm."
    pick(hook)
    contains(dui.text, "first toast")
    pick(ns.L.BACK)
    contains(names(dui), hook)
    pick(ns.L.MYSTERY_RECAP)
    for _, w in ipairs(def.witnesses) do contains(dui.text, w.recap) end
    pick(def.weigh)
    for _, e in ipairs(def.endings) do contains(names(dui), e.heard.text) end
    pick(ns.L.MYSTERY_WAIT)
    eq(record.ending, nil)
    pick(def.weigh)
    pick(def.endings[3].heard.text)
    eq(record.ending, "thaw")
    contains(dui.text, def.endings[3].heard.reply)
    eq(dui.log.native, 0)
    pick("Make this inn my home")
    eq(called("SelectOption"), 87)
  end)

  it("lets you hear Farley out and decline without losing the inn's services", function()
    local dui
    local ns = Loader.Boot({
      packs = { "RPGDialogue_World", "RPGDialogue_Elwynn", "RPGDialogue_Westfall" },
      setup = function(s)
        s.zone, s.subzone, s.mapID, s.units.player.level = "Elwynn Forest", "Goldshire", nil, 8
        table.insert(s.addons, { name = "DialogueUI", meta = {}, loaded = true })
        dui = fakeWindow()
      end,
    })
    Mock.state.gossipOptions = { { gossipOptionID = 77, name = "Browse wares" } }
    local function pick(text)
      for _, b in ipairs(dui.buttons) do
        if b.name:find(text, 1, true) then b.onClickFunc(b); return end
      end
      error("missing " .. text)
    end
    visit(dui, "Innkeeper Farley")
    local def = ns.Data.errands.farley_bread
    pick(def.offerChoice)
    contains(dui.text, "Salma Saldean")
    contains(names(dui), def.acceptChoice)
    contains(names(dui), "Browse wares")
    pick(ns.L.ERRAND_LATER)
    contains(dui.text, def.later)
    eq(ns.char.errands[def.id], nil)
    ok(not names(dui):find(def.offerChoice, 1, true))
    eq(dui.log.native, 0)
    pick("Browse wares")
    eq(called("SelectOption"), 77)
  end)

  it("keeps both of Thazz'ril's answers in DialogueUI until one is picked", function()
    local dui
    local ns = Loader.Boot({
      packs = { "RPGDialogue_World", "RPGDialogue_Durotar" },
      setup = function(s)
        s.zone, s.subzone, s.mapID = "Durotar", "Valley of Trials", nil
        s.units.player.race, s.units.player.raceFile, s.units.player.faction = "Orc", "Orc", "Horde"
        table.insert(s.addons, { name = "DialogueUI", meta = {}, loaded = true })
        dui = fakeWindow()
      end,
    })
    ns.char.errands.galgar_second_pot = { taken = Mock.state.now }
    visit(dui, "Foreman Thazz'ril")
    eq(ns.Conversation.session.view, "dui")
    contains(names(dui), "Send a runner")
    contains(names(dui), "Send two peons")
    for _, b in ipairs(dui.buttons) do
      if b.name:find("Send two peons", 1, true) then b.onClickFunc(b); break end
    end
    eq(ns.char.errands.galgar_second_pot.answer, "pairs")
    contains(dui.text, "two bowls")
    ok(not names(dui):find("Send a runner", 1, true))
    eq(dui.log.native, 0)
  end)

  it("keeps every quest and the following service selectable on a long page", function()
    local ns, dui = bootInside()
    Mock.state.gossipAvailable = {}
    for i = 1, 12 do
      Mock.state.gossipAvailable[i] = { title = ("Offer %02d"):format(i), questID = 9000 + i }
    end
    Mock.state.gossipOptions = { { gossipOptionID = 77, name = "Browse wares" } }
    visit(dui, "Marshal McBride")
    local labels = names(dui)
    for i = 1, 12 do contains(labels, ("Offer %02d"):format(i)) end
    Mock.calls = {}
    for _, b in ipairs(dui.buttons) do
      if b.name:find("Browse wares", 1, true) then b.onClickFunc(b); break end
    end
    eq(called("SelectOption"), 77)
  end)

  it("draws the conversation in DialogueUI's window, not in a box of ours", function()
    local ns, dui = bootInside()
    ok(ns.Integrations.InsideDialogueUI())
    visit(dui, "Marshal McBride")
    eq(ns.Conversation.session.view, "dui")
    eq(ns.UI.Dialogue.IsShown(), false, "no box of ours")
    eq(dui:GetAlpha(), 1, "its window is the one you see")
    ok(dui.text ~= "native gossip" and dui.text ~= "", "the NPC's line in its window")
    contains(names(dui), "1. Reporting for duty", "our replies as its options, with its number keys")
    contains(names(dui), "Get on with it")
    ok(dui.keys.actions[1], "number key 1 picks our first reply")
    Mock.RunTimers()
    eq(ns.Conversation.session.view, "dui", "still there once its window showed")
  end)

  it("follows the conversation in its window, and Get on with it shows its own page", function()
    local ns, dui = bootInside()
    visit(dui, "Marshal McBride")
    local before = dui.text
    dui.buttons[1].onClickFunc(dui.buttons[1])
    ok(dui.text ~= before or ns.Conversation.session == nil, "the next line, in its window")
    if ns.Conversation.session then
      local last = dui.buttons[#dui.buttons]
      eq(last.name:match("Get on with it") ~= nil, true)
      local native = dui.log.native
      last.onClickFunc(last)
      eq(dui.log.native, native + 1, "its own gossip page again")
      eq(dui.text, "native gossip")
    end
  end)

  it("lets its own pages take over when a game option is picked", function()
    local ns, dui = bootInside()
    Mock.state.gossipOptions = { { gossipOptionID = 77, name = "I want to browse your goods." } }
    visit(dui, "Marshal McBride")
    local pick
    for i, b in ipairs(dui.buttons) do if b.name:find("browse your goods", 1, true) then pick = i end end
    ok(pick)
    Mock.calls = {}
    dui.buttons[pick].onClickFunc(dui.buttons[pick])
    eq(called("SelectOption"), 77)
    eq(ns.Conversation.session.mode, "business")
    dui:HandleGossip()
    eq(dui.text, "native gossip", "the next page is its own")
  end)

  it("moves to the box if its window can't take the page", function()
    local ns, dui = bootInside({ broken = true })
    visit(dui, "Marshal McBride")
    Mock.RunTimers()
    eq(ns.Conversation.session.view, nil)
    eq(ns.UI.Dialogue.IsShown(), true, "RPG Dialogue's box instead")
    eq(dui:GetAlpha(), 0, "its window waits underneath")
  end)

  it("uses the box when its window never shows", function()
    local ns, dui = bootInside()
    Mock.state.units.npc = { guid = "Creature-0-1-0-1-197-AB", name = "Marshal McBride", level = 20, reaction = 5 }
    Mock.Fire("GOSSIP_SHOW")
    Mock.RunTimers()
    eq(ns.UI.Dialogue.IsShown(), false)
    Mock.RunTimers()
    eq(ns.UI.Dialogue.IsShown(), true, "after a moment, the box")
    ok(dui, "its window stayed hidden")
  end)

  it("lists topics by kind, a page at a time, and stays on the list after an answer", function()
    local ns, dui = bootInside()
    ns.Data.topics.knows = { id = "knows", name = "What do you know?", category = "anyone", standard = true, order = 0 }
    for i = 1, 12 do
      local id = "t" .. i
      ns.Data.topics[id] = { id = id, name = "Topic " .. i, category = "people" }
      ns.char.topics[id] = { t = ns.Compat.Now() - 100 + i }
    end
    visit(dui, "Marshal McBride")
    local ask
    for i, b in ipairs(dui.buttons) do if b.name:find("Ask about... (12)", 1, true) then ask = i end end
    ok(ask, "Ask about with the count: " .. names(dui))
    dui.buttons[ask].onClickFunc(dui.buttons[ask])
    contains(names(dui), "What do you know?")
    contains(names(dui), "People (12)", "the rest folded into a row per kind")
    contains(names(dui), "Back")
    local cat
    for i, b in ipairs(dui.buttons) do if b.name:find("People (12)", 1, true) then cat = i end end
    dui.buttons[cat].onClickFunc(dui.buttons[cat])
    contains(names(dui), "More topics (page 2 of 2)")
    local more
    for i, b in ipairs(dui.buttons) do if b.name:find("More topics", 1, true) then more = i end end
    dui.buttons[more].onClickFunc(dui.buttons[more])
    contains(names(dui), "Previous topics")
    contains(names(dui), "Topic 1")
    dui.buttons[1].onClickFunc(dui.buttons[1])
    contains(names(dui), "Previous topics", "still on the list after the answer")
  end)

  it("keeps RPG Dialogue's box first when that's chosen", function()
    local ns, dui = bootInside()
    ns.db.settings.otherAddons = "takeover"
    visit(dui, "Marshal McBride")
    eq(ns.UI.Dialogue.IsShown(), true)
    eq(dui:GetAlpha(), 0)
  end)
end)

describe("Talk key with DialogueUI", function()
  it("opens DialogueUI's window itself, and closing it ends the visit", function()
    local ns, dui = bootInside()
    Mock.state.units.target = { guid = "Creature-0-1-0-1-9002-AB", name = "Deputy Willem", level = 10 }
    ns.Conversation.TalkToTarget()
    local s = ns.Conversation.session
    eq(s.kind, "talk")
    eq(s.view, "dui")
    eq(dui:IsShown(), true, "its window, opened by us")
    eq(ns.UI.Dialogue.IsShown(), false, "no box of ours")
    contains(names(dui), "Get on with it")
    dui:Hide()
    eq(ns.Conversation.session, nil, "Goodbye or Escape in its window ends the visit")
  end)

  it("closes the window it opened when the visit ends", function()
    local ns, dui = bootInside()
    Mock.state.units.target = { guid = "Creature-0-1-0-1-9002-AB", name = "Deputy Willem", level = 10 }
    ns.Conversation.TalkToTarget()
    ns.Conversation.Business()
    eq(ns.Conversation.session, nil)
    eq(dui:IsShown(), false, "nothing left open")
  end)

  it("uses the box when DialogueUI's window is busy", function()
    local ns, dui = bootInside()
    dui:Show()
    Mock.state.units.target = { guid = "Creature-0-1-0-1-9002-AB", name = "Deputy Willem", level = 10 }
    ns.Conversation.TalkToTarget()
    eq(ns.Conversation.session.view, nil)
    eq(ns.UI.Dialogue.IsShown(), true)
  end)
end)

describe("Quests from the conversation in DialogueUI", function()
  it("comes back to the conversation when the NPC's menu returns after the quest", function()
    local ns, dui = bootInside()
    Mock.state.gossipAvailable = { { title = "Kobold Camp Cleanup", questID = 9007 } }
    visit(dui, "Marshal McBride")
    local pick
    for i, b in ipairs(dui.buttons) do if (b.name or ""):find("Kobold Camp Cleanup", 1, true) then pick = i end end
    ok(pick, "the quest is among our rows: " .. names(dui))
    dui.buttons[pick].onClickFunc(dui.buttons[pick])
    eq(ns.Conversation.session.mode, "business", "DialogueUI's quest page takes over")
    -- Accepted in DialogueUI's window; the game sends the NPC's menu again.
    Mock.Fire("QUEST_FINISHED")
    Mock.state.gossipAvailable = {}
    Mock.Fire("GOSSIP_SHOW")
    Mock.RunTimers()
    local s = ns.Conversation.session
    ok(s, "the visit carries on")
    eq(s.mode, "full", "back in the conversation")
    dui:HandleGossip()
    contains(names(dui), "Get on with it", "our page again, not DialogueUI's plain menu")
  end)
end)

describe("Our windows in DialogueUI's style", function()
  it("switches once to DialogueUI's parchment, following its theme", function()
    local ns, dui = boot()
    eq(ns.db.settings.look, "dialogueui", "set once on login")
    eq(ns.UI.Theme.Look(), "dui")
    talk("Marshal McBride")
    local d = ns.UI.Dialogue.Frame().rpgdTex.dui
    ok(d and d.top:IsShown(), "its parchment behind our box")
    contains(d.top:GetTexture(), "Theme_Brown")
    eq(ns.UI.Theme.Palette().dark, nil)
    _G.DialogueUI_DB = { Theme = 2 }
    ok(ns.UI.Theme.Palette().dark, "its dark theme, dark ink")
    _G.DialogueUI_DB = nil
    ns.db.settings.look = "wood"
    eq(ns.UI.Theme.Look(), "wood", "and can be switched back")
  end)
end)

describe("Handing in from the conversation in DialogueUI", function()
  local function checkComment(pack, zone, subzone, npc, title, remark, answer, other)
    local dui
    Loader.Boot({
      packs = { "RPGDialogue_World", "RPGDialogue_" .. pack },
      setup = function(s)
        s.zone, s.subzone, s.mapID = zone, subzone, nil
        s.questLog[9007] = { title = title, ready = true }
        s.gossipActive = { { title = title, questID = 9007, isComplete = true } }
        table.insert(s.addons, { name = "DialogueUI", meta = {}, loaded = true })
        dui = fakeWindow()
      end,
    })
    local function pick(text)
      for _, b in ipairs(dui.buttons) do
        if b.name:find(text, 1, true) then b.onClickFunc(b); return end
      end
      error("missing " .. text)
    end
    visit(dui, npc)
    contains(names(dui), title)
    Mock.calls = {}
    contains(names(dui), other)
    pick(remark)
    contains(dui.text, answer)
    ok(not called("SelectActiveQuest"))
    ok(not names(dui):find(other, 1, true))
    pick(title)
    eq(called("SelectActiveQuest"), 9007)
  end

  it("keeps Milly's quest separate from the player's optional comment about the crates", function()
    checkComment("Elwynn", "Elwynn Forest", "Northshire Valley", "Milly Osworth", "Milly's Harvest",
      "grow something lighter", "row of peas", "Where do you want the crates?")
  end)

  it("keeps both reports visible with Faerleia's other exits and hands in after a reply", function()
    checkComment("Silverpine", "Silverpine Forest", "Pyrewood Village", "Deathstalker Faerleia", "Pyrewood Ambush",
      "leave before the village", "sight of the windows", "The Council is dead")
  end)

  it("picks the quest in the game when the hand-in row is clicked", function()
    local ns, dui = bootInside()
    Mock.state.gossipActive = { { title = "The Color of Blood", questID = 388, isComplete = true } }
    visit(dui, "Marshal McBride")
    local pick
    for i, b in ipairs(dui.buttons) do if (b.name or ""):find("The Color of Blood", 1, true) then pick = i end end
    ok(pick, "the hand-in row: " .. names(dui))
    Mock.calls = {}
    dui.buttons[pick].onClickFunc(dui.buttons[pick])
    ok(called("SelectActiveQuest"), "the game is asked to open the quest")
    eq(dui.consumeClose, true, "DialogueUI told the menu's close is expected, so its window stays for the quest")
  end)
end)

describe("DialogueUI edge cases", function()
  it("leaves the window open when another NPC's menu arrives during a talk-key visit", function()
    local ns, dui = bootInside()
    Mock.state.units.target = { guid = "Creature-0-1-0-1-9002-AB", name = "Deputy Willem", level = 10 }
    ns.Conversation.TalkToTarget()
    eq(dui:IsShown(), true)
    Mock.calls = {}
    visit(dui, "Marshal McBride")
    eq(dui:IsShown(), true, "not hidden under the new menu")
    eq(ns.Conversation.session.view, "dui")
    ok(not called("CloseGossip"), "their menu isn't closed")
    contains(names(dui), "Get on with it")
  end)

  it("ignores old rows once the page is gone", function()
    local ns, dui = bootInside()
    visit(dui, "Marshal McBride")
    local old = dui.buttons[1]
    ns.UI.DUIView.Release()
    local before = ns.Conversation.session.node
    old.onClickFunc(old)
    eq(ns.Conversation.session.node, before, "a stale row does nothing")
  end)
end)

describe("DialogueUI resetting its own scripts", function()
  it("still ends a talk-key visit when its window's OnHide script was replaced", function()
    local ns, dui = bootInside()
    Mock.state.units.target = { guid = "Creature-0-1-0-1-9002-AB", name = "Deputy Willem", level = 10 }
    ns.Conversation.TalkToTarget()
    eq(dui:IsShown(), true)
    -- What DialogueUI does on every show: its own OnHide, set afresh (hooks gone).
    dui:SetScript("OnHide", function() end)
    dui:Hide()
    eq(ns.Conversation.session, nil, "Goodbye or Escape still ends the visit")
  end)
end)

describe("What do you know? in DialogueUI", function()
  it("shows their lead-in, with the topics they named as rows first", function()
    local ns, dui = bootInside()
    for i = 1, 3 do
      ns.Data.topics["n" .. i] = { id = "n" .. i, name = "Named " .. i, category = "places" }
    end
    visit(dui, "Marshal McBride")
    ns.Engine.TopicsKnownBy = function() return { { id = "n1" }, { id = "n2" }, { id = "n3" } } end
    ns.Conversation.Ask("knows")
    ok(not (dui.text or ""):find("Named 1", 1, true), "no list of names in the text: " .. tostring(dui.text))
    ok(names(dui):find("^1%. Named"), "the named topics come first: " .. names(dui))
    contains(names(dui), "Named 3")
    contains(names(dui), "Back")
  end)
end)

describe("A quest-only NPC in DialogueUI (the game opens the quest page at once)", function()
  local function openQuestPage(dui)
    Mock.state.units.npc = { guid = "Creature-0-1-0-1-197-AB", name = "Marshal McBride", level = 20, reaction = 5 }
    Mock.state.questFrame = { questID = 9001, title = "A Threat Within", progress = "Is it done?", completable = true }
    dui.handler = "HandleQuestProgress"
    Mock.Fire("QUEST_PROGRESS")
    Mock.RunTimers()
    dui:HandleQuestProgress()
    dui:Show()
  end

  it("Hand in uncovers DialogueUI's own quest page", function()
    local ns, dui = bootInside()
    openQuestPage(dui)
    eq(ns.Conversation.session.view, "dui")
    local pick
    for i, b in ipairs(dui.buttons) do if (b.name or ""):find("A Threat Within", 1, true) then pick = i end end
    ok(pick, "the hand-in row: " .. names(dui))
    dui.buttons[pick].onClickFunc(dui.buttons[pick])
    eq(dui.text, "native quest page", "its quest page, not our conversation")
    eq(ns.Conversation.session.mode, "business")
  end)

  it("doesn't cover the quest page again when the game restarts the visit", function()
    local ns, dui = bootInside()
    openQuestPage(dui)
    ns.Conversation.Business()
    eq(dui.text, "native quest page")
    ns.Conversation.Finish()
    openQuestPage(dui)
    eq(ns.Conversation.session.mode, "none", "no new conversation over the page just handed over")
    eq(dui.text, "native quest page")
  end)
end)

describe("Right-clicking a quest-giver with nothing left to give", function()
  it("talks once no menu comes", function()
    local ns, dui = bootInside()
    local guid = "Creature-0-1-0-1-9002-AB"
    Mock.state.units.target = { guid = guid, name = "Deputy Willem", level = 10 }
    ns.db.capture.npcs[9002] = { name = "Deputy Willem", interacts = true, gossip = true }
    ns.Conversation.RightClicked(guid)
    eq(ns.Conversation.session, nil, "first a moment for the game's menu")
    Mock.RunTimers()
    local s = ns.Conversation.session
    ok(s, "no menu came: the conversation opens")
    eq(s.kind, "talk")
    eq(dui:IsShown(), true, "in DialogueUI's window")
  end)
end)

describe("Talking again right after handing over in DialogueUI", function()
  it("a menu NPC talks again on the next visit", function()
    local ns, dui = bootInside()
    visit(dui, "Marshal McBride")
    ns.Conversation.Business()
    ns.Conversation.Finish()
    dui:Hide()
    ns.db.settings.openMode = "full"
    visit(dui, "Marshal McBride")
    eq(ns.Conversation.session.mode, "full", "not held back by the hand-over just before")
  end)
end)
