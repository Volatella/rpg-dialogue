-- Zaruk: an orc of the Twilight's Hammer living quietly in Hammerfall, waiting on "the Lady" Myzrael.
-- Voice: bibles/zaruk.md
local P = RPGDialogueAPI:Pack("rpgd.arathi")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "ar_zaruk", id = TODO_NPC("Zaruk"), name = "Zaruk",
  bible = "bibles/zaruk.md", role = "questgiver", tier = "quest",
  communities = { "hammerfall" }, temper = { "calm", "shrewd" }, values = { "devout", "cunning", "patient" },
  notices = { "class", "lore" },

  impression = {
    first = "He speaks of the Lady with a calm that chills me.",
    third = "{name} met Zaruk, a quiet orc of Hammerfall who serves the Twilight's Hammer and the buried princess Myzrael.",
  },

  greetings = {
    { id = "dp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, {class}. Sit, and I'll pour you something; Hammerfall is a lonelier place than it looks." },
    { id = "dp_cold", when = { metBefore = true, disposition = { max = 34 } }, text = "Back so soon? Say what you need and go, because I have no patience left for you today." },
    { id = "g_default", text = "Welcome, {class}. Sit, if you like; few in Hammerfall do." },
    { id = "g_back", when = { ["not"] = { questDone = TODO_QUEST("Summoning the Princess") }, metBefore = true }, text = "You return. The Lady said you might." },
    { id = "g_away", when = { ["not"] = { questDone = TODO_QUEST("Summoning the Princess") }, away = 14 }, text = "Gone {away}, and the stones beneath Arathi have not stopped whispering. Did you hear them, where you went?" },
    { id = "g_grown", when = { ["not"] = { questDone = TODO_QUEST("Summoning the Princess") }, metBefore = true, levelsSince = 8 }, text = "You have grown strong, {class}. Strength is what the Lady asks of her allies." },
    { id = "g_theldurin", when = { questActive = TODO_QUEST("Theldurin the Lost") }, text = "Theldurin hides in the Badlands with the scroll he stole from us. Find him." },
  },

  notice = {
    { id = "n_shaman", cat = "class", when = { class = "SHAMAN" },
      text = "The earth speaks to you, then, as it speaks to me, though I think it tells us very different things." },
    { id = "n_lock", cat = "class", when = { class = "WARLOCK" },
      text = "You smell of the Twisting Nether, warlock. You understand, I think, that power answers to those who are willing to call it by name." },
    { id = "n_lore", cat = "lore", when = { questDone = TODO_QUEST("Summoning the Princess") },
      text = "You smell of the shards, and of something broken there. I will not ask what you did, for I think I already know." },
  },

  start = "hello",
  nodes = {
    opn_elements = {
      lines = {
        { id = "opn_elements_q", text = "The question is better turned around, so I will turn it. Your shaman call the spirits of earth and fire friends and ask them politely for favours, and the warlocks before them called them tools. What do you believe they are?" },
      },
      choices = {
        { text = "Spirits to be respected and asked. Never commanded.", next = "opn_elements_r_respect", fx = { affinity = -1, align = { light = 1 }, opinion = { the_elements = "respect" } } },
        { text = "Power, plain and simple. Whoever's strong enough should take it.", next = "opn_elements_r_power", fx = { affinity = 2, align = { light = -1 }, opinion = { the_elements = "power" } } },
        { text = "Dangerous things best left alone.", next = "opn_elements_r_dangerous", fx = { trait = { careful = 1 }, opinion = { the_elements = "dangerous" } } },
        { text = "I speak with them every day. They aren't yours to chain.", next = "opn_elements_r_respect", when = { class = "SHAMAN" }, fx = { affinity = -2, opinion = { the_elements = "respect", twilights_hammer = "enemy" } } },
        { text = "I don't think about it much.", next = "BACK" },
      },
    },
    opn_elements_r = {
      lines = {
        { id = "opn_elements_r_default", text = "Then the world will think about it for you, and you may not like its conclusions." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    opn_elements_r_respect = {
      lines = {
        { id = "opn_elements_r_respect", text = "Polite. Yes, that is the word I hear from all of you, and the earth is very old, and very tired of politeness. We shall see who it answers when it wakes." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    opn_elements_r_power = {
      lines = {
        { id = "opn_elements_r_power", text = "You see what the rest of this camp is too loud to see. Come back when Drum Fel is not watching, and we will speak of strength in a quieter voice." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    opn_elements_r_dangerous = {
      lines = {
        { id = "opn_elements_r_dangerous", text = "Dangerous, yes, to those who stand in their way. A wise answer, and a frightened one, but frightened people live longer, for a while." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", when = { ["not"] = { questDone = TODO_QUEST("Summoning the Princess") } }, key = true,
          text = "I am Zaruk, and I keep a quiet corner of Hammerfall while others shout about Stromgarde. I serve a higher cause than this camp, and a Lady who sleeps beneath these hills, though Drum Fel has no need to hear that from either of us." },
        { id = "h_allies", tags = { "news" }, when = { questActive = TODO_QUEST("Myzrael's Allies") },
          text = "The Lady has informed me of your coming. If we are to bring her back to the surface, then we have much to discuss." },
        { id = "h_theldurin_done", tags = { "news" }, when = { questDone = TODO_QUEST("Theldurin the Lost") },
          text = "You found Theldurin, and he still breathes, I suppose. He was one of us once, until his mind cracked and he ran with the Lady's scroll in his teeth." },
        { id = "h_betrayed", when = { questDone = TODO_QUEST("Summoning the Princess") },
          text = "The shards have gone quiet, and I no longer hear her. Whatever you have done, do not speak of it to me, for I would rather keep my peace than take it from you by force." },
        { id = "h_dragonmaw", when = { questActive = TODO_QUEST("Dragonmaw Rumors") },
          text = "The Dragonmaw bind dragons with old magic, and old magic leaves marks on the world. Go to the deathstalker in the Wetlands hills, and see what she has found." },
        { id = "h_orc", when = { race = "Orc" },
          text = "An orc of the new Horde. Your Warchief speaks of spirits and honour, and some of us remember when the clans served stronger masters than that." },
        { id = "h_alliance", when = { faction = "Alliance" },
          text = "You should not be here, and I have nothing to say to you. Leave Hammerfall before someone louder than I notices." },
      },
      again = {
        { id = "h_again", text = "Softly, for the Lady's business is not shouted in an orc fort." },
        { id = "h_again2", text = "Speak, {class}. I am listening, and the stones are, too." },
      },
      choices = {
        { text = "Who is the Lady?", next = "lady" },
        { text = "What higher cause do you serve?", next = "hammer" },
        { text = "Who is Theldurin?", next = "theldurin", when = { any = { { questActive = TODO_QUEST("Theldurin the Lost") }, { questDone = TODO_QUEST("Theldurin the Lost") } } } },
        { text = "I doubt Drum Fel knows what you are.", next = "drum" },
        { text = "What does the earth tell you?", next = "shaman", when = { class = "SHAMAN" } },
        { text = "I'll leave you to your stones, Zaruk.", next = "END" },
      },
    },

    lady = {
      lines = {
        { id = "la_default", text = "Myzrael, a princess of the earth, chained deep beneath these highlands by the giants who fear her. She speaks through the crystal shards to those who will listen, and she rewards those who help her." },
      },
      choices = {
        { text = "The giants chained her? For what?", next = "lady_why" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    lady_why = {
      big = true,
      lines = {
        { id = "lw_default", text = "The lesser always chain the greater when they can, and she is greater than all of them. When she is free, she will confront her captors, and they will regret their wardship of her." },
      },
      choices = {
        { text = "Some prisons exist for a good reason, Zaruk.", next = "BACK", reply = "For the lesser, perhaps, who fear what they can't measure. I would not expect you to understand yet; few do.", fx = { align = { order = 1 } } },
        { text = "No power should stay chained. Set her free.", next = "BACK", reply = "You see it, then. When the chains break, she will remember who wished her free, and I will tell her your name.", fx = { align = { order = -1 } } },
        { text = "And what happens to us when she's free?", next = "lady_after" },
      },
    },
    lady_after = {
      lines = {
        { id = "la2_default", text = "Those who helped her will stand beside her, and those who did not will learn what the earth can do when it is angry. I know which side I prefer." },
      },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },

    hammer = {
      lines = {
        { id = "ha_default", text = "The Twilight's Hammer, though I would not shout the name in a Horde camp. We were a clan once, before the Horde forgot what it was, and now we are an order of those who see the end coming and mean to welcome it." },
      },
      choices = {
        { text = "Welcome the end? Why?", next = "hammer_end" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hammer_end = {
      big = true,
      lines = {
        { id = "he_default", text = "It is coming whether we welcome it or not. The old powers under the world are stirring. Better to kneel before them early than be crushed when they wake." },
      },
      choices = {
        { text = "I'd rather fight the end than kneel to it.", next = "BACK", reply = "Fight it, then, and see how long a blade lasts against the ending of the world. I will pray for you, in my way.", fx = { align = { light = 1 }, opinion = { twilights_hammer = "defy" } } },
        { text = "There's sense in choosing the winning side early.", next = "BACK", reply = "There is, and you are wiser than most who wear the Horde's colours. Kneel early, and you will be standing when the others are dust.", fx = { align = { light = -1 }, learn = { "twilights_hammer" }, opinion = { twilights_hammer = "sympathize" } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    theldurin = {
      lines = {
        { id = "th_default", text = "Theldurin the Lost, a dwarf, and once a member of our order. He lost his mind, scorned our teachings and fled with the Scroll of Myzrael, and rumour says he hides in the Badlands, gibbering." },
      },
      choices = {
        { text = "What's so important about the scroll?", next = "theldurin_scroll" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    theldurin_scroll = {
      lines = {
        { id = "ts_default", text = "Its magic can summon the Lady to the surface, once she has the strength to come. Without it, she waits in the dark, and so do we." },
      },
      choices = { { text = "Let me ask you about something else, Zaruk.", next = "BACK" } },
    },

    drum = {
      lines = {
        { id = "dr_default", text = "Drum Fel knows I am quiet and that I do my share, and he has a war to win against the humans. A commander with that much on his mind does not ask what an old orc prays to at night." },
        { id = "dr_warm", when = { disposition = { min = 65 } },
          text = "He suspects, I think, and his wife Korin Fel suspects more. But Hammerfall needs every blade it has, and so they let me be, and I let them be, and the Lady waits." },
      },
      choices = {
        { text = "Drum Fel should hear about this.", next = "BACK", reply = "Tell him, and he will laugh, because he does not believe in anything he cannot strike with an axe. Go, if you must.", fx = { align = { honor = 1 } } },
        { text = "Your prayers are your own business, Zaruk.", next = "BACK", reply = "You understand, then. Drum Fel's war is his, and mine is older.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    shaman = {
      lines = {
        { id = "sh_default", text = "That something vast is bound beneath us, and that it is angry. Your spirits call that a warning, I expect, and I call it a promise." },
      },
      choices = {
        { text = "What do you think the elements are, Zaruk?", next = "opn_elements" },
        { text = "The spirits are right. Leave it buried.", next = "BACK", reply = "Buried, she will only grow angrier, and the spirits know it. They are frightened, and frightened things say foolish things.", fx = { align = { order = 1 } } },
        { text = "Maybe the spirits fear what they can't control.", next = "BACK", reply = "You understand them better than they understand themselves. They whisper and huddle like old women at a well, and what sleeps below has never once been afraid of them.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },

  topics = {
    regard = {
      { id = "dp_rg", text = "You listen more than you speak, which is rare among the young of the Horde. I find I trust you, and I trust very few." },
    },
    grievance = {
      { id = "dp_gv", text = "You've shown me the face you wear when you think no one important is watching. I am more important than you think." },
    },
    knows = { { id = "tp_knows", text = "I listen to the stones and to the camp, and both say more than they mean to. Ask." } },
    background = { { id = "tp_bg", text = "I fought for the old Horde, and when it fell I found a truer master. That is all you need to know." } },
    advice = { { id = "tp_ad", text = "Listen to what lies beneath, {class}. The stones under Hammerfall have been trying to tell you something since the day you arrived." } },
    twilights_hammer = { { id = "tp_th", text = "The Twilight's Hammer is an order now, not a clan, and we see what is coming.", next = "hammer" } },
    forsaken = { { id = "tp_forsaken", text = "The dead who walk in Tarren Mill serve their own queen, and they do not understand the greater cause. The Lady will show them, in time." } },
    thrall = { { id = "tp_thrall", text = "The Warchief of the Horde is a small chief in a small world, and the Lady sees far beyond him. I serve the Horde here, for now, because it serves her." } },
    the_elements = { { id = "tp_the_elements", text = "The elements of this land are angry, and the Lady is the source of that anger. She will set them free, and the world will see true power." } },
    _none = { { id = "tp_none", text = "That does not concern the Lady, and so it does not concern me." } },
  },
}
