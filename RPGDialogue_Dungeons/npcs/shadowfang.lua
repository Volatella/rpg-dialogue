-- Shadowfang Keep: Archmage Arugal, mad master of the keep and its worgen, and Commander
-- Springvale, the fallen paladin who still holds the courtyard for him.
-- (The prisoners Adamant and Ashcrombe live in RPGDialogue_Silverpine.)
-- Voices: bibles/dg_arugal.md, bibles/dg_springvale.md
local P = RPGDialogueAPI:Pack("rpgd.dungeons")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Deathstalker Vincent — Deathstalkers in Shadowfang
P:NPC {
  key = "road_deathstalker_vincent", id = TODO_NPC("Deathstalker Vincent"), name = "Deathstalker Vincent",
  role = "corpse", tier = "quest",
  nonverbal = true,
  impression = {
    first = "The Deathstalker's insignia is still visible.",
    third = "{name} paused beside Deathstalker Vincent.",
  },
  greetings = {
    { id = "g_first", text = "*Vincent lies crumpled on the stone of Shadowfang Keep.*" },
    { id = "g_back", when = { metBefore = true }, text = "*Nothing has disturbed the body since your last visit.*" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "*Vincent lies crumpled on the stone of Shadowfang Keep. His hand rests just short of his weapon.*" },
        { id = "h_return", when = { metBefore = true }, text = "*The stone beside Vincent is cold. Far above, a door slams shut.*" },
      },
      again = { { id = "h_again", text = "*The body lies still.*" }, { id = "h_more", text = "*Silence settles over the spot.*" } },
      choices = {
        { text = "I examine the insignia.", next = "detail" },
        { text = "I look for signs of Adamant.", next = "place" },
        { text = "I listen to the keep.", next = "story" },
        { text = "I commit the scene to memory.", next = "closer", when = { questActive = TODO_QUEST("Deathstalkers in Shadowfang") } },
        { text = "I pay my respects and leave.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "*The clasp is twisted but the mark of the Deathstalkers is clear beneath the grime.*" } },
      choices = {
        { text = "I look at the floor.", next = "more" },
        { text = "I look again.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "*Only one figure lies here. The other Deathstalker's fate remains uncertain.*" } },
      choices = {
        { text = "I step back a little.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "*A howl rises through the stonework and a second answers from somewhere higher in the keep.*" } },
      choices = {
        { text = "I take a closer look.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "*Scuff marks run towards the spot where Vincent fell. Several sets of claws have scored the stone.*" } },
      choices = {
        { text = "I turn my attention elsewhere.", next = "BACK" },
        { text = "I pay my respects and leave.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "*A report to the Forsaken can account for Vincent now. The keep has yielded at least one answer.*" } },
      choices = {
        { text = "I look again.", next = "BACK" },
        { text = "I pay my respects and leave.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "*The dead keep their counsel.*" } } },
}
