-- Ragefire Chasm: the Burning Blade's lair under Orgrimmar. Taragaman the Hungerer, the demon who
-- feeds the cult, and Jergosh the Invoker, the warlock who keeps its rituals, both speak before blades are drawn.
-- Voices: bibles/dg_taragaman.md, bibles/dg_jergosh.md
local P = RPGDialogueAPI:Pack("rpgd.dungeons")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Maur Grimtotem — Returning the Lost Satchel
P:NPC {
  key = "road_maur_grimtotem", id = TODO_NPC("Maur Grimtotem"), name = "Maur Grimtotem",
  role = "corpse", tier = "quest",
  nonverbal = true,
  impression = {
    first = "A scorched satchel rests beneath one arm.",
    third = "{name} paused beside Maur Grimtotem.",
  },
  greetings = {
    { id = "g_first", text = "*A fallen tauren lies on the hot stone of Ragefire Chasm.*" },
    { id = "g_back", when = { metBefore = true }, text = "*Nothing has disturbed the body since your last visit.*" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "*A fallen tauren lies on the hot stone of Ragefire Chasm. One arm is folded over a leather satchel.*" },
        { id = "h_return", when = { metBefore = true }, text = "*The leather flap still protects the contents of the satchel from the heat.*" },
      },
      again = { { id = "h_again", text = "*The body lies still.*" }, { id = "h_more", text = "*Silence settles over the spot.*" } },
      choices = {
        { text = "I examine the satchel.", next = "detail" },
        { text = "I look for signs of a struggle.", next = "place" },
        { text = "I bow my head.", next = "story" },
        { text = "I recall Rahauro's request.", next = "closer", when = { questActive = TODO_QUEST("Searching for the Lost Satchel") } },
        { text = "I pay my respects and leave.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "*The leather bears the Grimtotem mark. Heat has curled the edges of the flap.*" } },
      choices = {
        { text = "I check the fastenings.", next = "more" },
        { text = "I take a closer look.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "*Small, broad footprints cross the ash around the body. They lead back towards the troggs.*" } },
      choices = {
        { text = "I turn my attention elsewhere.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "*Hot air lifts a strand of hair and lets it fall again. The cavern rumbles underfoot.*" } },
      choices = {
        { text = "I look again.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "*The strap is torn but the flap is still closed. Whatever the diplomat carried lies sheltered beneath it.*" } },
      choices = {
        { text = "I step back a little.", next = "BACK" },
        { text = "I pay my respects and leave.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "*The mark and the satchel agree with his account of Maur. Word must reach Thunder Bluff.*" } },
      choices = {
        { text = "I take a closer look.", next = "BACK" },
        { text = "I pay my respects and leave.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "*The dead keep their counsel.*" } } },
}
