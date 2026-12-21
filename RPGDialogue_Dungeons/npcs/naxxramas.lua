-- Naxxramas: Kel'Thuzad, archlich of the Scourge, who speaks from his necropolis long before
-- he fights; and Highlord Mograine, once the Ashbringer, now one of the Four Horsemen.
-- Voices: bibles/dg_kelthuzad.md, bibles/dg_mograine.md
local P = RPGDialogueAPI:Pack("rpgd.dungeons")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Archmage Tarsis Kir-Moldir
P:NPC {
  key = "road_archmage_tarsis_kir_moldir", id = TODO_NPC("Archmage Tarsis Kir-Moldir"), name = "Archmage Tarsis Kir-Moldir",
  role = "scholar", tier = "service",
  impression = {
    first = "The wounded Highborne still clutches his robes.",
    third = "{name} spoke with Archmage Tarsis Kir-Moldir.",
  },
  greetings = {
    { id = "g_first", text = "Keep your voice down." },
    { id = "g_back", when = { metBefore = true }, text = "I remember you. Come a little closer." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Keep your voice down. Kel'Thuzad has taken enough from me without hearing who comes to my aid." },
        { id = "h_return", when = { metBefore = true }, text = "I am still here. How long has it been since you last saw the sun?" },
      },
      again = { { id = "h_again", text = "There's time yet." }, { id = "h_more", text = "What would you know?" } },
      choices = {
        { text = "What did he take?", next = "detail" },
        { text = "Can you walk?", next = "place" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "The splinters of Atiesh. Forty pieces of a single staff, and every one a danger in his hands." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "I made it this far by leaning on the wall. I fear the wall has more strength left than I do." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I have no answer to give you." } } },
}
