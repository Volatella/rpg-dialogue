-- Smoke test for every shipped content file, independent of the simulation.
it("loads every shipped pack without a Lua error", function()
  local packs = Loader.ContentPacks()
  local ns = Loader.Boot()
  Loader.Load("RPGDialogue_World")
  for _, addon in ipairs(packs) do
    if addon ~= "RPGDialogue_World" then Loader.Load(addon) end
  end
  eq(ns.Util.Count(ns.Packs.byID), #packs)
  -- Reusing a line ID in a different node silently changes what the journal quotes.
  for _, npc in pairs(ns.Data.npcs) do
    for _, node in pairs(npc.nodes or {}) do
      for _, line in ipairs(node.lines or {}) do
        if line._gid then eq(ns.Data.Line(line._gid), line, line._gid) end
      end
    end
  end
end)
