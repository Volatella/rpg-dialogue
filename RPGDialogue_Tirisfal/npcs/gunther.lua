-- Gunther Arcanus, alone on the island of Gunther's Retreat. Voice: bibles/gunther.md
-- A Kirin Tor necromancer who broke free of the Lich King and thought he was the only one.
local P = RPGDialogueAPI:Pack("rpgd.tirisfal")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "gunther", id = TODO_NPC("Gunther Arcanus"), name = "Gunther Arcanus",
  bible = "bibles/gunther.md", role = "scholar", tier = "quest",
  communities = { "gunthers_retreat" }, temper = { "wary", "sharp" }, values = { "proud", "curious" },
  notices = { "arcane", "race" },
  impression = {
    first = "He is lonelier than he lets on.",
    third = "{name} met Gunther Arcanus, a free-willed necromancer of the old Kirin Tor, living alone on an island in Tirisfal.",
  },

  greetings = {
    { id = "dp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, you. Come in; you may even touch the books, carefully." },
    { id = "dp_cold", when = { metBefore = true, disposition = { max = 34 } }, text = "Stand where I can see you, and keep away from my books." },
    { id = "g_wary", text = "Stand where I can see you, and keep your hands away from my books." },
    { id = "g_back", when = { metBefore = true }, text = "Back in my tower? My servants let you through, which means I must have told them to, though I don't remember deciding it." },
    { id = "g_proof", when = { questActive = TODO_QUEST("Proving Allegiance") }, text = "The altar is off the southern shore. Light the candle, and we'll see whose servant you are." },
    { id = "g_free", when = { questDone = TODO_QUEST("Proving Allegiance") }, text = "Ah, the one who proved there are more of us. Come in, and mind the zombies; they're slow to change their opinions." },
    { id = "g_away", when = { away = 14 }, text = "It's been {away}, and I spent most of it wondering whether I'd dreamt you. That's what this island does to a mind." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You've grown stronger since you last stood on my shore. Whatever you've been studying, it agrees with you." },
  },

  notice = {
    { id = "n_mage", cat = "arcane", when = { class = "MAGE" },
      text = "You carry yourself like someone who was taught in a proper tower. Dalaran, or one of its pale imitations? No, don't tell me, I'd only be disappointed either way." },
    { id = "n_living", cat = "race", when = { race = { "Orc", "Troll", "Tauren" } },
      text = "You're breathing. Nobody breathing has rowed out to this island in years, and the last ones who did were carrying torches." },
  },

  start = "hello",
  nodes = {
    op_necromancy = {
      big = true,
      lines = {
        { id = "opnc_default", text = "Dalaran said so, and then Kel'Thuzad went and proved them right in the worst way imaginable. You've walked past my servants on the shore, though, so you tell me: is raising the dead a crime, or only a tool that fell into the wrong hands?" },
      },
      choices = {
        { text = "It's a crime. The dead should be allowed to rest.", next = "op_necromancy_r1", fx = { affinity = -1, align = { light = 1 }, opinion = { necromancy = "wrong" } } },
        { text = "A tool. Kel'Thuzad was the crime, not the craft.", next = "op_necromancy_r2", fx = { affinity = 1, align = { light = -1 }, trait = { practical = 1 }, opinion = { necromancy = "tool" } } },
        { text = "I was raised against my will. I'm not fond of the craft.", next = "op_necromancy_r3", fx = { trait = { stern = 1 }, opinion = { necromancy = "hate" } }, when = { race = "Scourge" } },
        { text = "Power is power. I'd not lecture anyone who digs up the dead.", next = "op_necromancy_r4", fx = { affinity = 1, opinion = { necromancy = "tool" } }, when = { class = "WARLOCK" } },
        { text = "I'll not judge it, Gunther.", next = "BACK" },
      },
    },
    op_necromancy_r1 = {
      lines = { { id = "opnc_r1", text = "Rest is a fine thing, I'm told, though I never got much of it myself. I'll take it under consideration, which is what I always told my tutors too." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    op_necromancy_r2 = {
      lines = { { id = "opnc_r2", text = "Thank you! I've waited years for someone to say that without a Kirin Tor hood on, and of course it's a stranger on my beach." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    op_necromancy_r3 = {
      lines = { { id = "opnc_r3", text = "Fair, and I'll not argue with a man about his own grave. My servants were raised by me and not by him, and I like to think that's a difference, though they can't tell me so." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    op_necromancy_r4 = {
      lines = { { id = "opnc_r4", text = "Says a warlock, and I mean that kindly. You and I both bargain with things Dalaran pretends aren't there, so we'd best not throw stones at each other's cellars." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "o_ktblame", tags = { "news" }, when = { opinion = { topic = "kirin_tor", stance = "blame" } }, text = "Bethor Iceshard writes that you blame Dalaran for Kel'Thuzad. So do I, on my better days, and on my worse ones I blame myself for not seeing it first." },
        { id = "h_default", key = true, text = "I am Gunther Arcanus, and this island is mine. If the Lich King sent you, you may tell him I'm not coming back, and I have a great many corpses to prove it." },
        { id = "h_book", tags = { "news" }, when = { questActive = TODO_QUEST("Return the Book") },
          text = "My book! So you're the thief who took it. But there's a new enchantment on the pages, and I know the hand that wove it... Bethor? Bethor is free?" },
        { id = "h_proven", tags = { "news" }, when = { questRecent = { TODO_QUEST("Proving Allegiance"), days = 3 } },
          text = "Lillith Nefara is gone, and you're the one who sent her. I really believed I was the only one of us who had broken free, and you've made a fool of me in the best possible way." },
        { id = "h_gem", when = { questActive = TODO_QUEST("The Prodigal Lich Returns") },
          text = "Take the gem to Bethor Iceshard in the Undercity, and tell him to speak into it when he can. I've had no one to talk to but zombies for years, and their conversation is very poor." },
        { id = "h_forsaken", when = { race = "Scourge", questBefore = TODO_QUEST("Return the Book") },
          text = "You walk like one of the dead and look at me like one of the living. Either you're a very clever puppet or something I didn't think existed, and I'm not yet sure which." },
        { id = "h_mage", when = { class = "MAGE", questDone = TODO_QUEST("Proving Allegiance") },
          text = "A free mage, at last. Sit, if you can find a chair that isn't holding up a stack of notes, and tell me what they teach in the towers now." },
      },
      again = {
        { id = "h_again", text = "Well? I've had years of silence, so I can certainly spare a moment more." },
        { id = "h_again2", text = "The zombies won't interrupt; I've taught them that much." },
      },
      choices = {
        { text = "How did you come to live out here alone?", next = "alone" },
        { text = "Did you have friends, before all this?", next = "bethor" },
        { text = "You have the look of a scholar.", next = "dalaran" },
        { text = "Who was Lillith Nefara?", next = "lillith", when = { questDone = TODO_QUEST("Proving Allegiance") } },
        { text = "I was Kirin Tor too, before I died.", next = "kirin", when = { class = "MAGE", race = "Scourge" } },
        { text = "Is it necromancy you study out here, Gunther?", next = "necro", when = { class = { "WARLOCK", "PRIEST" } } },
        { text = "The towers teach fire and frost, and little else.", next = "m_towers", when = { class = "MAGE" } },
        { text = "Teach me something the Kirin Tor never would.", next = "m_forbidden", when = { class = "MAGE", minLevel = 10 } },
        { text = "I'm a living mage, and I didn't bring a torch.", next = "m_living", when = { class = "MAGE", race = { "Orc", "Troll", "Tauren" } } },
        { text = "What do you want from me?", next = "BUSINESS" },
        { text = "I'll leave you to your island.", next = "END" },
      },
    },
    m_towers = {
      lines = { { id = "mt_default", text = "Fire and frost and the polite parts of the arcane, I expect, with a lecture on why the rest is wicked. Did your teachers ever once mention that the line between life and death is only a line, and that somebody drew it?" } },
      choices = {
        { text = "A line drawn for good reason. I'll respect it.", next = "BACK", reply = "You sound like Bethor, and he's the better man of us, so I'll not argue with you both.", fx = { align = { light = 1 } } },
        { text = "Lines can be redrawn. I'd like to learn how.", next = "BACK", reply = "Careful. That's very nearly the sentence I said in a cellar, forty years ago, and look at my island.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    m_forbidden = {
      big = true,
      lines = { { id = "mf_default", text = "Nothing you'd thank me for, I suspect. I could show you how a dead man's hand remembers a spell after the mind has gone, but any Kirin Tor tutor who saw it would burn this island to the waterline, and they'd be half right." } },
      choices = {
        { text = "Then keep it. Some lessons should die with you.", next = "BACK", reply = "A sensible choice. I'm rather relieved, if I'm honest, and a little disappointed.", fx = { align = { light = 1 } } },
        { text = "Show me. Knowledge is never wicked, only its use.", next = "BACK", reply = "Ha! Come back when you've buried a friend, and ask me again. If you still want it then, we'll talk.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    m_living = {
      lines = { { id = "ml_default", text = "You're the first breathing mage to set foot on this beach without a torch in years, and the Horde's alliance with the dead is still very new news to me. Tell me, does the Horde truly let the dead sit at its councils?" } },
      choices = {
        { text = "It does, though not everyone likes it.", next = "BACK", reply = "Then the world's grown stranger and kinder while I sulked on an island. I'd not have guessed either.", fx = { affinity = 1 } },
        { text = "It needs your mages. Liking doesn't enter into it.", next = "BACK", reply = "Need is honest, at least. Dalaran never needed anyone, and look where that got them." },
      },
    },

    alone = {
      lines = { { id = "al_default", text = "When I woke from the Lich King's grip, every other walking corpse I met still belonged to him. I assumed I was the only one, so I found an island, raised servants who would never betray me, and stopped expecting visitors." } },
      choices = {
        { text = "You never thought there might be others?", next = "alone_others" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    alone_others = {
      lines = { { id = "ao_default", text = "Hope is a dangerous habit for a man alone on an island, {class}. Anyone who rowed out here was either a living zealot with a torch or a Scourge agent with a smile, and I had no third column in my ledger." } },
      choices = {
        { text = "There's a whole city of us under Lordaeron now.", next = "alone_city" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    alone_city = {
      big = true,
      lines = { { id = "ac_default", text = "A city of free dead, under a queen who was a ranger. Bethor writes of it as though it were perfectly ordinary, and I'm still trying to decide whether it's the best news I've ever heard or the most frightening." } },
      choices = {
        { text = "It's both. Come and see it for yourself.", next = "BACK", reply = "Perhaps I shall, once I'm certain Bethor's letters aren't the cheerful ravings of a man who's been dead too long. Even so, you make it sound almost like an invitation, and I've not had one of those in years.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Stay on your island. Queens make poor masters.", next = "BACK", reply = "That's exactly the sort of thing I tell myself at night, and it sounds wiser coming from you than it does from me. All the same, an island makes a lonely kingdom.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    bethor = {
      lines = { { id = "be_default", text = "Bethor, Thule Ravenclaw and I were students together in Dalaran, and we bound our apprentice wands into one as a token of friendship. We were very young and very sure of ourselves, which is how most foolish things begin." } },
      choices = {
        { text = "And Thule?", next = "thule" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    thule = {
      lines = { { id = "th_default", text = "Thule went to the Scourge with his eyes open, before any plague touched him, and he's somewhere in Silverpine now doing their work. Bethor and I died and came back; Thule simply chose, and I find that much harder to forgive." } },
      choices = {
        { text = "Would you face him, if it came to it?", next = "thule_face" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    thule_face = {
      big = true,
      lines = { { id = "tf_default", text = "I'd like to say yes, and I'd like to mean it. But I remember him laughing at Bethor's terrible jokes, and I don't know what I'd do with a memory like that in the middle of a duel." } },
      choices = {
        { text = "Then let someone else do it. Old friends shouldn't.", next = "BACK", reply = "That's kind, and I suspect it's sensible, but I'd never forgive myself for leaving it to a stranger. If anyone puts him down, it ought to be someone who remembers him laughing.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "He chose the Scourge. Remember that, not the jokes.", next = "BACK", reply = "I'll try, but you're asking a mage to forget something, and we're dreadful at it. Still, you're right that the man who laughed isn't the one in that tower anymore.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    dalaran = {
      lines = { { id = "da_default", text = "I was a student of the Kirin Tor, and a better one than my tutors liked to admit. My field was the boundary between life and death, which Dalaran pretended was not a field at all." } },
      choices = {
        { text = "Necromancy is forbidden in Dalaran.", next = "necro" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    necro = {
      lines = { { id = "ne_default", text = "Forbidden, so I studied it in a cellar, by candlelight, like every other interesting thing in Dalaran. The irony is not lost on me that it's the forbidden work that's kept me alive, in a manner of speaking." } },
      choices = {
        { text = "And the servants on the shore?", next = "necro_servants" },
        { text = "Is it wrong, what you do with the dead?", next = "op_necromancy" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    necro_servants = {
      lines = { { id = "ns_default", text = "Farmhands and fishermen, mostly, who drowned or sickened in the plague years and had no one to bury them. They guard the island and ask for nothing, and I tell myself that's better than lying in the reeds." } },
      choices = {
        { text = "They deserve better than guard duty.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "The dead should be useful. I agree.", next = "BACK", fx = { trait = { stern = 1 } } },
      },
    },

    lillith = {
      lines = { { id = "ll_default", text = "A Scourge agent who kept that altar off my southern shore, and who whispered across the water to me on bad nights. She knew I was free, and she never stopped trying to make me doubt it." } },
      choices = {
        { text = "She won't whisper anymore.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    kirin = {
      lines = { { id = "ki_default", text = "You know the smell of the Violet Citadel's library, and the sound of a tutor sighing at your handwriting. I'd given up thinking I'd ever speak to anyone who remembered either." } },
      choices = {
        { text = "I remember the sighing best of all.", next = "BACK", fx = { affinity = 2, trait = { witty = 1 } } },
        { text = "Dalaran's gone, Gunther, and you should let it go.", next = "BACK", fx = { affinity = -1 } },
      },
    },
  },

  topics = {
    regard = {
      { id = "dp_rg", text = "You've a scholar's respect for knowledge. Rare, in the Forsaken." },
    },
    grievance = {
      { id = "dp_gv", text = "You've been careless with my books, and I do not forgive that." },
    },
    background = { { id = "tp_bg", text = "I was Kirin Tor once, a corpse briefly, and a free man since, if a man is what I am. That's the short version, and the long one is mostly cellars." } },
    advice = { { id = "tp_ad", text = "Never trust a friend who hasn't died. That's a joke, mostly, but it's served me well." } },
    scarlet_crusade = { { id = "tp_scarlet", text = "The last living men who rowed out here wore red and carried torches, and they called me an abomination before they'd even reached the beach. My servants sent them home, those who could still swim." } },
    scourge = { { id = "tp_scourge", text = "For years I thought every corpse that walked past my island belonged to the Lich King, and I hid from all of them. I learned too late that some of them had minds of their own, and a few were even good company." } },
    forsaken = { { id = "tp_forsaken", text = "The Forsaken are a curious people, and I count myself among them now, though they'd rather I didn't. I spent too long alone to trust a crowd." } },
    dalaran = { { id = "tp_dalaran", text = "I studied in Dalaran, in the old days, among the finest libraries in the world. The city is rising again, I'm told, but I doubt the Kirin Tor would care to see me at its gates." } },
    kirin_tor = { { id = "tp_kirin_tor", text = "The Kirin Tor taught me to read the stars and keep my books dry, and then they forgot I existed. I return the favor most days." } },
    kelthuzad = { { id = "tp_kelthuzad", text = "I knew of Kel'Thuzad when he was a magus of the Kirin Tor with odd ideas about death. Everyone thought him an eccentric, and I'll tell you that I thought the same, to my shame." } },
    _none = { { id = "tp_none", text = "I've been on this island too long to know about that. Ask someone in Brill, if Brill is still there." } },
  },
}
