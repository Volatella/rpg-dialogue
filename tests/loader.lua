-- Loads an addon folder the way the client would: read the TOC, run each Lua file
-- with (addonName, ns). XML files are skipped (Bindings.xml is loaded by the client).
local Loader = {}

local ROOT = (arg and arg[0] and arg[0]:match("^(.*)/tests/[^/]+$")) or "."
Loader.ROOT = ROOT

function Loader.TocFiles(addon, base)
  base = base or ROOT
  local path = base .. "/" .. addon .. "/" .. addon .. ".toc"
  local fh = assert(io.open(path, "r"), "missing TOC: " .. path)
  local files, meta = {}, {}
  for line in fh:lines() do
    line = line:gsub("\r", "")
    local k, v = line:match("^##%s*([%w%-_]+)%s*:%s*(.-)%s*$")
    if k then
      meta[k] = v
    elseif line:match("%S") and not line:match("^#") then
      files[#files + 1] = (line:gsub("\\", "/"):gsub("^%s+", ""):gsub("%s+$", ""))
    end
  end
  fh:close()
  return files, meta
end

-- Runs every Lua file in the addon's TOC. Returns the addon's private namespace.
function Loader.Load(addon, ns, base)
  ns = ns or {}
  base = base or ROOT
  local files = Loader.TocFiles(addon, base)
  for _, f in ipairs(files) do
    if f:match("%.lua$") then
      local chunk = assert(loadfile(base .. "/" .. addon .. "/" .. f))
      chunk(addon, ns)
    end
  end
  return ns
end

-- Discover shipped packs from their manifests, excluding the test fixtures.
function Loader.ContentPacks()
  local packs = {}
  local dirs = assert(io.popen('ls -1 "' .. ROOT .. '"'))
  for name in dirs:lines() do
    if name:match("^RPGDialogue_[%w_]+$") then
      local _, meta = Loader.TocFiles(name)
      if meta["X-RPGD-Pack"] then packs[#packs + 1] = name end
    end
  end
  dirs:close()
  assert(#packs > 0, "No content packs found")
  return packs
end

-- Registers a content pack addon with the mock client (so the core can discover and
-- load it on demand).
function Loader.RegisterPack(addon, base)
  if not base and addon:match("^RPGDialogue_Test") then base = ROOT .. "/tests/fixtures" end
  local _, meta = Loader.TocFiles(addon, base)
  local entry = { name = addon, meta = meta, lod = meta.LoadOnDemand == "1" }
  entry.load = function() Loader.Load(addon, nil, base) end
  table.insert(Mock.state.addons, entry)
  return entry
end

-- Fresh client + core addon, logged in. Returns ns.
function Loader.Boot(opts)
  opts = opts or {}
  Mock.Reset()
  _G.RPGDialogueDB, _G.RPGDialogueCharDB, _G.RPGDialogueAPI = opts.db, opts.char, nil
  for _, pack in ipairs(opts.packs or {}) do Loader.RegisterPack(pack) end
  if opts.setup then opts.setup(Mock.state) end
  local ns = Loader.Load("RPGDialogue")
  Mock.Fire("ADDON_LOADED", "RPGDialogue")
  Mock.Fire("PLAYER_LOGIN")
  Mock.Fire("PLAYER_ENTERING_WORLD", true, false)
  Mock.RunTimers()
  return ns
end

-- Follow an available action through the real buttons, including paged replies.
-- Reply order depends on the player and on which branches have been visited.
function Loader.ClickReply(ns, target)
  local s = assert(ns.Conversation.session)
  local visited = {}
  while not visited[s.replyPage or 1] do
    visited[s.replyPage or 1] = true
    local more
    for i, entry in ipairs(s.choiceEntries) do
      if entry.more then more = i end
      if not entry.locked and entry.choice and entry.choice.next == target then
        assert(ns.UI.Dialogue.Frame().buttons[i]:IsShown(), "hidden reply for " .. target)
        ns.UI.Dialogue.Click(i)
        return true
      end
    end
    if not more then break end
    ns.UI.Dialogue.Click(more)
  end
  return false
end

return Loader
