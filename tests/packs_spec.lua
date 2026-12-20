-- Smoke test for every shipped content file, independent of the simulation.
it("loads every shipped pack without a Lua error", function()
  local packs = Loader.ContentPacks()
  local ns = Loader.Boot()
  Loader.Load("RPGDialogue_World")
  for _, addon in ipairs(packs) do
    if addon ~= "RPGDialogue_World" then Loader.Load(addon) end
  end
  eq(ns.Util.Count(ns.Packs.byID), #packs)
end)
