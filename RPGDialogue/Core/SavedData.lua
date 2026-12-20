-- SavedVariables: defaults, schema version, migrations, repair, trimming.
-- Rule: never wipe anything silently. Damaged data is set aside in _quarantine and the
-- player is told.
local _, ns = ...

local U = ns.Util
local SD = {}
ns.SavedData = SD

SD.SCHEMA = 7

SD.ACCOUNT_DEFAULTS = {
  schema = SD.SCHEMA,
  settings = {
    enabled = true,
    dev = false,
    autoCapture = false,
    captureText = true,
    rightClickTalk = true,      -- right-clicking someone with no menu opens the box
    talkToDead = true,          -- the talk key on a corpse opens the box (pay respects; 0.105.2)
    openMode = "full",          -- talking to someone: "full" (the conversation box, every time)
                                --   | "compact" (short line; the box only when there's news) | "skip"
    otherAddons = "auto",       -- with Immersion/DialogueUI: "auto" | "takeover" | "stepback" | "off"
    trp3Name = true,            -- with Total RP 3 loaded: NPCs use your roleplay name
    trp3Title = true,           -- ...and your roleplay title
    ackChance = 0.35,           -- noticing-moment frequency
    barks = true,
    overheard = false,          -- nearby people sometimes talk to each other (0.116.0)
    letters = true,             -- people you've met sometimes write; letters wait at the mailbox
    flirting = true,            -- people of the opposite sex sometimes flirt with you (condition `flirt`)
    insanityFx = true,
    insanityIntensity = 0.5,
    journalVoice = "first",     -- "first" (diary) | "third" (chronicle)
    journalButton = true,       -- the clickable journal book on screen
    minimapButton = true,       -- the journal button on the minimap
    alignHints = false,
    tts = false,
    ttsQuests = true,           -- with tts: also read quest and gossip pages aloud
    tags = "available",         -- special option tags: "always" | "available" | "never"
    showLocked = false,
    newMarker = false,
    topicLinks = true,          -- topic words in NPC lines are highlighted links (Ask about)
    identityTags = true,        -- [Priest], [Human], [Kind] on replies there because of who you are
    showDisposition = true,     -- "Disposition: Warm" in the box, reasons on hover
    tone = "normal",            -- 0.85.0: the tone a new character starts in, "polite" | "normal" | "blunt"
    toneSelector = true,        -- the Polite / Normal / Blunt selector on the box's bottom bar
    approval = true,            -- "Marshal Dughan approves." under the answer
    checkResults = true,        -- "Persuade: success" under the answer
    gutFeelings = true,         -- "Something in his voice doesn't sit right." under a doubtful claim
    persuasion = true,          -- Admire / Taunt / Intimidate on the bottom bar (0.85.0)
    dispositionGates = true,    -- topics wait on disposition: Wary for most, Warm for secrets (0.85.0)
    fadeDefault = true,         -- fade Blizzard's window while ours covers it
    textSize = 13,              -- the game's quest font size
    lineSpacing = 3,
    largeBox = false,           -- a bigger conversation box with bigger text (0.82.0)
    echoReply = true,           -- "You: ..." above their answer (0.61.0)
    narration = true,           -- stage directions ("He sets down the hammer...") above lines (0.85.0)
    views = true,               -- say what you think after an "Ask about..." answer (0.82.0)
    look = "game",              -- "game" (the game's own quest window art) | "wood" | "dialogueui" (its parchment; set once when DialogueUI is loaded)
    pagesInBox = true,          -- the game's next gossip page and quest pages stay in the box
    fontBody = "friz",          -- see Theme.FONT_LIST ("lsm:<name>" for SharedMedia fonts)
    fontName = "auto",          -- "auto" (the window's own) | "same" (as the text) | a font
    autoAdvance = false,
    autoDelay = 4,
    reduceMotion = false,
    gameDivider = true,         -- a faint rule above the game's own options in the box
    gamepad = true,             -- gamepad buttons in our windows (client gamepad mode only)
    highContrast = false,
    sounds = true,
    scale = 1,
    packs = {},                 -- pack id -> false when turned off
    pos = {},                   -- window positions by name
    seenLoginHint = false,
  },
  capture = { npcs = {}, quests = {}, gossip = {}, questText = {} },
  kin = { chars = {}, met = {} },   -- 0.80.0: this account's characters and who each has met
  flagged = {},
  debug = {},
  _quarantine = {},
}

SD.CHAR_DEFAULTS = {
  schema = SD.SCHEMA,
  conversations = 0,
  npc = {},
  seen = {},
  onceSeen = {}, -- permanent IDs, independent of the recent history limit
  heard = {},
  quests = { turnedIn = {}, accepted = {} },
  align = { light = 0, order = 0, honor = 0, taint = 0 },
  traits = {},
  opinions = {},
  flags = {},
  claims = { player = {}, heard = {}, exposed = {}, doubted = {} },
  deeds = {},
  kills = { total = 0, byName = {} },
  threads = {},
  towns = {},
  origin = nil,
  topics = {},
  books = {},
  deaths = {},
  deathCount = 0,
  homeInn = nil,
  journal = {},
  insanity = { level = 0 },
  pacing = { sys = {}, ack = {}, ackNpc = {} },
  zones = {},
  drunk = 0,
  notes = "",
  originsApplied = {},
  places = {},
  errands = {},
  mysteries = {},   -- mystery id -> interview progress and the chosen ending
  letters = {},      -- letter id -> { sent, due, arrived, read, burned }
  lettersRandomAt = 0, -- when the last random letter was sent
  arrived = {},      -- zone -> when the diary's arrival entry was written
  overheard = {},   -- exchange id -> when heard; _by[npc key] = last exchange id (0.116.0)
  journalRead = nil, -- how many diary entries have been seen (the journal button's count)
  _quarantine = {},
}

-- Migrations: [targetSchema] = function(db) ... end. Run in order on load.
SD.MIGRATIONS = { account = {}, char = {} }

-- Schema 2: the conversation box opens every time by default (it used to open only on
-- first meetings and news, with a short line otherwise). Moves the old default over.
SD.MIGRATIONS.account[2] = function(db)
  if type(db.settings) == "table" and db.settings.openMode == "compact" then db.settings.openMode = "full" end
end

-- Schema 3: the "high-readability font" switch became a font choice.
SD.MIGRATIONS.account[3] = function(db)
  if type(db.settings) == "table" and db.settings.readableFont == true then
    db.settings.fontBody = "atkinson"
    db.settings.fontName = "same"
  end
  if type(db.settings) == "table" then db.settings.readableFont = nil end
end

-- Schema 4: the "game style" look. Names default to the window's own font (Friz Quadrata
-- in the game's title bar, Morpheus on wood), which is what Morpheus, the old default, was.
SD.MIGRATIONS.account[4] = function(db)
  if type(db.settings) == "table" and db.settings.fontName == "morpheus" then db.settings.fontName = "auto" end
end

-- Schema 5: RPG Dialogue works with DialogueUI ("auto": talk first, then DialogueUI's
-- window). "Step back" was the old default for every other dialogue addon.
SD.MIGRATIONS.account[5] = function(db)
  if type(db.settings) == "table" and db.settings.otherAddons == "stepback" then db.settings.otherAddons = "auto" end
  if type(db.settings) == "table" and db.settings.toldAboutOther == true then db.settings.toldAboutOther = nil end
end

-- Schema 6: the default text size is the game's quest font size, 13 (was 14).
SD.MIGRATIONS.account[6] = function(db)
  if type(db.settings) == "table" and db.settings.textSize == 14 then db.settings.textSize = 13 end
end

-- Schema 7 (0.86.0): the diary keeps events only. The note written about every person met
-- (it stays on the People page) and the word-for-word copy of each story beat (it stays on
-- the Stories page) are taken out of diaries written before.
SD.MIGRATIONS.char[7] = function(char)
  local journal, npcs = char.journal, char.npc
  if type(journal) ~= "table" then return end
  local drop = {}
  if type(npcs) == "table" then
    -- The note was the last entry of the first conversation with that person.
    local lastFor = {}
    for i, e in ipairs(journal) do
      local m = type(e) == "table" and e.key and npcs[e.key]
      local at = type(m) == "table" and tonumber(m.impressed)
      local t = type(e) == "table" and tonumber(e.t)
      if at and t and t <= at and t >= at - 7200 then lastFor[e.key] = i end
    end
    for _, i in pairs(lastFor) do drop[i] = true end
  end
  for i, e in ipairs(journal) do
    if type(e) == "table" and type(e.text) == "string" and e.text:find('^[^"]- told [^"]-: ".*"$') then drop[i] = true end
  end
  if not next(drop) then return end
  local kept = {}
  for i, e in ipairs(journal) do if not drop[i] then kept[#kept + 1] = e end end
  for i = #journal, 1, -1 do journal[i] = nil end
  for i, e in ipairs(kept) do journal[i] = e end
  if type(char.journalRead) == "number" then char.journalRead = math.min(char.journalRead, #journal) end
end

SD.LIMITS = { seen = 1500, journal = 2000, deaths = 500, debug = 300, flagged = 500 }

---------------------------------------------------------------------------
local function fillDefaults(db, defaults)
  for k, v in pairs(defaults) do
    if db[k] == nil then
      db[k] = U.DeepCopy(v)
    elseif type(v) == "table" and type(db[k]) == "table" and next(v) ~= nil and k ~= "_quarantine" then
      fillDefaults(db[k], v)
    end
  end
end

-- Moves any value whose type disagrees with the defaults into _quarantine.
-- Returns a list of the keys that were set aside.
function SD.Repair(db, defaults, path, issues, quarantine)
  issues = issues or {}
  quarantine = quarantine or db._quarantine
  for k, v in pairs(defaults) do
    local cur = db[k]
    if cur ~= nil and v ~= nil and type(cur) ~= type(v) and k ~= "_quarantine" then
      local where = path and (path .. "." .. tostring(k)) or tostring(k)
      quarantine[#quarantine + 1] = { path = where, value = cur }
      issues[#issues + 1] = where
      db[k] = nil
    elseif type(cur) == "table" and type(v) == "table" and next(v) ~= nil and k ~= "_quarantine" then
      SD.Repair(cur, v, path and (path .. "." .. tostring(k)) or tostring(k), issues, quarantine)
    end
  end
  return issues
end

-- These two Booty Bay conversations used to register twice. The later
-- definition now lives in a branch of the original, with distinct line IDs.
-- Handle old keys on both login and import, even within the same save schema.
local dockAliases = {
  stv_sea_wolf_mackinley = { key = "mackinley", node = "shaky" },
  stv_shaky_phillipe = { key = "shaky", node = "debt" },
}

local function restoreDockMemory(char, old, alias)
  local rec, key = char.npc[old], alias.key
  if type(rec) ~= "table" then return end
  local function newLine(id)
    if type(id) == "string" then return (id:gsub("^" .. old .. "%.", key .. ".dock_")) end
  end
  rec.lastLine = newLine(rec.lastLine)
  for _, field in ipairs({ "nodes", "stances" }) do
    local map = rec[field]
    if type(map) == "table" then
      map.dock, map.hello = map.hello, nil
      map["dock_" .. alias.node], map[alias.node] = map[alias.node], nil
    end
  end
  for _, lines in ipairs({ char.seen, char.heard, char.onceSeen }) do
    for _, id in ipairs(U.Keys(lines)) do
      local new = newLine(id)
      if new and new ~= id then lines[new], lines[id] = lines[id], nil end
    end
  end
  for _, entry in ipairs(char.journal) do
    if type(entry) == "table" and entry.key == old then entry.key = key end
  end
  local other = char.npc[key]
  if type(other) == "table" then
    -- Combine visits and flags. For conflicting details use the latest visit.
    if (tonumber(other.last) or 0) > (tonumber(rec.last) or 0) then rec, other = other, rec end
    rec.times = (tonumber(rec.times) or 0) + (tonumber(other.times) or 0)
    rec.affinity = U.Clamp((tonumber(rec.affinity) or 0) + (tonumber(other.affinity) or 0), -10, 10)
    if tonumber(other.first) and (not tonumber(rec.first) or tonumber(other.first) < tonumber(rec.first)) then
      rec.first = other.first
    end
    fillDefaults(rec, other)
  end
  char.npc[key], char.npc[old] = rec, nil
end

-- Prepares one SavedVariables table. Returns db, report { migratedFrom, issues, newer }.
-- If the data comes from a newer schema, it is returned untouched (report.newer) and the
-- caller runs this session on a temporary copy of the defaults instead.
function SD.Prepare(raw, defaults, migrations)
  local report = { issues = {} }
  local db = raw
  if db ~= nil and type(db) ~= "table" then
    report.issues[#report.issues + 1] = "(whole table)"
    db = { _quarantine = { { path = "(whole table)", value = raw } } }
  end
  db = db or {}
  local schema = tonumber(db.schema)
  if schema and schema > SD.SCHEMA then
    report.newer = schema
    return db, report
  end
  if type(db._quarantine) ~= "table" then db._quarantine = {} end

  if schema and schema < SD.SCHEMA then
    for target = schema + 1, SD.SCHEMA do
      local fn = migrations[target]
      if fn then fn(db) end
    end
    report.migratedFrom = schema
  end

  local legacySeen = defaults == SD.CHAR_DEFAULTS and db.onceSeen == nil
  SD.Repair(db, defaults, nil, report.issues)
  fillDefaults(db, defaults)
  -- Old saves have no once flag and most packs are absent at login. Seed from the
  -- bounded history just once. Only one-time lines ever consult this set.
  if legacySeen then
    for id in pairs(db.seen) do db.onceSeen[id] = true end
  end
  for old, alias in pairs(dockAliases) do
    if defaults == SD.CHAR_DEFAULTS then
      restoreDockMemory(db, old, alias)
    elseif defaults == SD.ACCOUNT_DEFAULTS and type(db.kin.met[old]) == "table" then
      local met = db.kin.met[alias.key] or {}
      for id, at in pairs(db.kin.met[old]) do
        if not met[id] or at > met[id] then met[id] = at end
      end
      db.kin.met[alias.key], db.kin.met[old] = met, nil
    end
  end
  db.schema = SD.SCHEMA
  return db, report
end

---------------------------------------------------------------------------
-- Trimming: keep growing tables small.
---------------------------------------------------------------------------
function SD.TrimSeen(seen, limit)
  local n = U.Count(seen)
  if n <= limit then return 0 end
  local list = {}
  for id, rec in pairs(seen) do
    list[#list + 1] = { id = id, t = type(rec) == "table" and rec.t or 0 }
  end
  table.sort(list, function(a, b) return a.t < b.t end)
  local remove = n - limit
  for i = 1, remove do seen[list[i].id] = nil end
  return remove
end

-- Folds the oldest journal entries into one summary entry instead of dropping them.
function SD.TrimJournal(journal, limit)
  if #journal <= limit then return 0 end
  local fold = #journal - limit + 1
  local first, last = journal[1], journal[fold]
  -- An earlier summary at the top counts the entries it already folded, not as one.
  local already = (type(first) == "table" and first.kind == "summary" and tonumber(first.folded)) or 1
  local summary = {
    t = first and first.t or 0, t2 = last and last.t or 0, folded = fold - 1 + already,
    kind = "summary",
  }
  local kept = { summary }
  for i = fold + 1, #journal do kept[#kept + 1] = journal[i] end
  U.Wipe(journal)
  for i = 1, #kept do journal[i] = kept[i] end
  return fold
end

local function trimList(list, limit)
  while #list > limit do table.remove(list, 1) end
end

function SD.Trim()
  local char, acct = ns.char, ns.db
  if char then
    SD.TrimSeen(char.seen, SD.LIMITS.seen)
    local folded = SD.TrimJournal(char.journal, SD.LIMITS.journal)
    if folded > 0 and type(char.journalRead) == "number" then
      -- The summary itself is unread if it includes an unread entry.
      char.journalRead = U.Clamp(char.journalRead - folded + 1, 0, #char.journal)
    end
    trimList(char.deaths, SD.LIMITS.deaths)
  end
  if acct then
    trimList(acct.debug, SD.LIMITS.debug)
    trimList(acct.flagged, SD.LIMITS.flagged)
  end
end

---------------------------------------------------------------------------
-- Load at ADDON_LOADED
---------------------------------------------------------------------------
-- Returns the table to use this session. Newer-schema data stays in the SavedVariable
-- untouched; this session runs on a throwaway copy of the defaults.
local function loadOne(svName, defaults, migrations)
  local C = ns.Compat
  local db, report = SD.Prepare(C.GetSV(svName), defaults, migrations)
  if report.newer then
    ns.readOnly = true
    return U.DeepCopy(defaults), report
  end
  C.SetSV(svName, db)
  return db, report
end

function SD.Load()
  local acct, r1 = loadOne("RPGDialogueDB", SD.ACCOUNT_DEFAULTS, SD.MIGRATIONS.account)
  local char, r2 = loadOne("RPGDialogueCharDB", SD.CHAR_DEFAULTS, SD.MIGRATIONS.char)
  ns.db, ns.char = acct, char
  SD.Trim()

  local L = ns.L
  for _, r in ipairs({ r1, r2 }) do
    if r.newer then ns.Print(L.SV_NEWER:format(r.newer)) end
    if r.migratedFrom then ns.Print(L.SV_MIGRATED:format(r.migratedFrom, SD.SCHEMA)) end
    if #r.issues > 0 then ns.Print(L.SV_REPAIRED:format(table.concat(r.issues, ", "))) end
  end
end

-- Close views holding the outgoing character's memory or editable notes before
-- switching databases. Both reset and import must respect the downgrade guard.
function SD.ReplaceCharacter(fresh, savePrevious)
  if ns.readOnly then return false, ns.L.SV_READ_ONLY end
  if ns.Conversation.session then ns.Conversation.Finish() end
  if ns.Journal.IsShown() then ns.Journal.Toggle() end
  local previous = ns.char
  local history = previous._quarantine
  if savePrevious then
    local backup = {}
    for k, v in pairs(previous) do
      if k ~= "_quarantine" then backup[k] = v end
    end
    history[#history + 1] = { path = "(before import)", value = backup, t = ns.Compat.Now() }
  end
  fresh._quarantine = history
  ns.Compat.SetSV("RPGDialogueCharDB", fresh)
  ns.char = fresh
  ns.Conversation.ClearMarkCache()
  return true
end

function SD.ResetCharacter()
  local fresh = U.DeepCopy(SD.CHAR_DEFAULTS)
  return SD.ReplaceCharacter(fresh, false)
end

ns.OnInit(SD.Load)
ns.On("PLAYER_LOGOUT", function() SD.Trim() end)
