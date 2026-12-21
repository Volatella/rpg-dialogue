-- Zul'Gurub: the Gurubashi capital, where the Atal'ai have summoned Hakkar the Soulflayer.
-- Talkable here: Jin'do the Hexxer, who taunts intruders before the fight, and the voice of
-- Hakkar himself, which speaks to those who reach the altar.
-- Voices: bibles/dg_jindo.md, bibles/dg_hakkar.md
local P = RPGDialogueAPI:Pack("rpgd.dungeons")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Zanza the Restless — Presence of Might
P:NPC {
  key = "road_zanza_the_restless", id = TODO_NPC("Zanza the Restless"), name = "Zanza the Restless",
  role = "questgiver", tier = "quest",
  impression = {
    first = "The voice comes from beyond the altar.",
    third = "{name} spoke with Zanza the Restless.",
  },
  greetings = {
    { id = "g_first", text = "Come within hearing of Zanza." },
    { id = "g_back", when = { metBefore = true }, text = "I remember you. Come a little closer." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Come within hearing of Zanza. The Hakkari have left power in this place that can yet be turned against them." },
        { id = "h_return", when = { metBefore = true }, text = "Zanza hears a familiar foot upon the stone. What have you brought from the city?" },
      },
      again = { { id = "h_again", text = "There's time yet." }, { id = "h_more", text = "What would you know?" } },
      choices = {
        { text = "What should I bring you?", next = "detail" },
        { text = "What is a primal hakkari idol?", next = "place" },
        { text = "Do the Zandalari still honour you?", next = "story" },
        { text = "What blessing suits a priest?", next = "closer", when = { class = "PRIEST" } },
        { text = "I'll take my leave.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Tell me the path you follow and I will name the offering. A hunter and a priest carry different burdens into Zul'Gurub." } },
      choices = {
        { text = "Can a charm made for one path serve another?", next = "more" },
        { text = "There was something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "A little vessel for a great and dangerous devotion. Keep any you find until you know their use." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "On Yojamba Isle you will find my altar. Listen when a bijou breaks upon it." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "The mark must suit the bearer. A hand trained for a bow draws on a different strength than one raised in prayer." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "The Prophetic Aura is sought by those who tend the wounded. Even here a faithful voice may carry far." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I have no answer to give you." } } },
}
