-- Scholomance: Darkmaster Gandling, headmaster of the Cult of the Damned's school of
-- necromancy, and Ras Frostwhisper, the lich who was once a man of Caer Darrow. Both speak
-- before they fight.
-- Voices: bibles/dg_gandling.md, bibles/dg_ras.md
local P = RPGDialogueAPI:Pack("rpgd.dungeons")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Vectus
P:NPC {
  key = "road_vectus", id = TODO_NPC("Vectus"), name = "Vectus",
  role = "scholar", tier = "service",
  impression = {
    first = "Chalk dust lies thick on a skeletal hand.",
    third = "{name} spoke with Vectus.",
  },
  greetings = {
    { id = "g_first", text = "If you insist on arriving halfway through my lecture, stand at the back where I can see you." },
    { id = "g_back", when = { metBefore = true }, text = "You venture here again, mortal?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "If you insist on arriving halfway through my lecture, stand at the back where I can see you." },
        { id = "h_return", when = { metBefore = true }, text = "A returning pupil ought to be able to tell me where we left off." },
      },
      again = { { id = "h_again", text = "Speak while you may." }, { id = "h_more", text = "I await your question." } },
      choices = {
        { text = "What is today's subject?", next = "detail" },
        { text = "Do you allow questions?", next = "place" },
        { text = "I've heard enough.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "The persistence of obedience after death. Several of my most promising students have agreed to demonstrate." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "I encourage them. The quickest way to discover a flaw in a student's thinking is to let him speak." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
        { text = "I've heard enough.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "That knowledge is denied you." } } },
}

-- Marduk Blackpool
P:NPC {
  key = "road_marduk_blackpool", id = TODO_NPC("Marduk Blackpool"), name = "Marduk Blackpool",
  role = "soldier", tier = "service",
  impression = {
    first = "The knight waits with a hand on his sword.",
    third = "{name} spoke with Marduk Blackpool.",
  },
  greetings = {
    { id = "g_first", text = "Vectus has the floor." },
    { id = "g_back", when = { metBefore = true }, text = "You venture here again, mortal?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Vectus has the floor. If the lesson grows too difficult to follow, I can provide a simpler one." },
        { id = "h_return", when = { metBefore = true }, text = "Come to see how many of the class survived the lesson?" },
      },
      again = { { id = "h_again", text = "Speak while you may." }, { id = "h_more", text = "I await your question." } },
      choices = {
        { text = "What would you teach?", next = "detail" },
        { text = "Are you here to guard the students?", next = "place" },
        { text = "I've heard enough.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "How little an oath to the Light weighs when the arm that swore it answers to another master." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "I am here to see what becomes of them when the lecture ends. The Scourge has uses for the slow ones too." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
        { text = "I've heard enough.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "That knowledge is denied you." } } },
}

-- Scholomance Student
P:NPC {
  key = "road_scholomance_student", id = TODO_NPC("Scholomance Student"), name = "Scholomance Student",
  role = "scholar", tier = "service",
  impression = {
    first = "Hasty notes cover both sides of the page.",
    third = "{name} spoke with Scholomance Student.",
  },
  greetings = {
    { id = "g_first", text = "Let me see your notes a moment." },
    { id = "g_back", when = { metBefore = true }, text = "I remember you. Come a little closer." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Let me see your notes a moment. I missed a word when the bones started moving." },
        { id = "h_return", when = { metBefore = true }, text = "Did you catch that last word? Half my page is smudged." },
      },
      again = { { id = "h_again", text = "There's time yet." }, { id = "h_more", text = "What would you know?" } },
      choices = {
        { text = "Which word?", next = "detail" },
        { text = "Does anyone leave this school?", next = "place" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "The one that makes them stop. I thought I'd better get that down before we practise." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "I've seen a few go out in robes and a great many go out in carts. Keep your voice down." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I have no answer to give you." } } },
}

-- Darkreaver's Fallen Charger — Judgment and Redemption
P:NPC {
  key = "road_darkreavers_fallen_charger", id = TODO_NPC("Darkreaver's Fallen Charger"), name = "Darkreaver's Fallen Charger",
  role = "beast", tier = "quest",
  nonverbal = true,
  impression = {
    first = "A ghostly charger stands with head bowed.",
    third = "{name} paused beside Darkreaver's Fallen Charger.",
  },
  greetings = {
    { id = "g_first", text = "*The fallen charger shivers in the cold of the ossuary.*" },
    { id = "g_back", when = { metBefore = true }, text = "*A familiar scent draws a second look.*" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "*The fallen charger shivers in the cold of the ossuary. The weight of an absent rider still seems to bend its back.*" },
        { id = "h_return", when = { metBefore = true }, text = "*The spectral charger's ears prick at your returning footsteps.*" },
      },
      again = { { id = "h_again", text = "*An ear twitches.*" }, { id = "h_more", text = "*The animal waits.*" } },
      choices = {
        { text = "I look for the reins.", next = "detail" },
        { text = "I speak softly to the horse.", next = "place" },
        { text = "I move between the charger and its old master.", next = "story" },
        { text = "I call on the Light for the charger's sake.", next = "closer", when = { class = "PALADIN" } },
        { text = "I give the animal some room.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "*Dark traces run from the bit towards the place where Darkreaver fell. One by one they fade.*" } },
      choices = {
        { text = "I wait for the last trace to fade.", next = "more" },
        { text = "I look again.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "*A long tremor runs down its neck and the spectral eyes turn towards you.*" } },
      choices = {
        { text = "I step back a little.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "*For the first time the horse raises its head high enough to look past you.*" } },
      choices = {
        { text = "I take a closer look.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "*The charger takes an uncertain step towards the light without waiting for a command.*" } },
      choices = {
        { text = "I turn my attention elsewhere.", next = "BACK" },
        { text = "I give the animal some room.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "*The cold recedes a little. A pale reflection shines in the charger's eyes, steady as a candle behind glass.*" } },
      choices = {
        { text = "I look again.", next = "BACK" },
        { text = "I give the animal some room.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "*Only the steady sound of breathing answers you.*" } } },
}
