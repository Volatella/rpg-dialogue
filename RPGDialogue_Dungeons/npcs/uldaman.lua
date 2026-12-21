-- Uldaman: the titan vault beneath the Badlands. Ironaya, the stone keeper who speaks before she
-- wakes to fight, and Archaedas, the ancient stone watcher of the Titans' disc chamber.
-- Voices: bibles/dg_ironaya.md, bibles/dg_archaedas.md
local P = RPGDialogueAPI:Pack("rpgd.dungeons")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Annora: a master enchanter hiding in a scorpid-infested chamber of Uldaman.
---------------------------------------------------------------------------
P:NPC {
  key = "dg_annora", id = 11073, name = "Annora", title = "Master Enchanter", role = "trainer", tier = "service",
  temper = { "reclusive", "sharp" }, values = { "craft", "solitude" },
  notices = { "craft" },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You found your way through the scorpids again. I'll admit I've started looking forward to your visits, which surprises me more than you." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back down my cave, are you? The scorpids have better manners than you, and I'd rather be talking to them." },
    { id = "g_default", text = "So you got past my scorpids. That's more than most manage, and I suppose it earns you a moment of my time." },
  },
  notice = {
    { id = "n_ench", cat = "craft", when = { profession = { "Enchanting" } },
      text = "An enchanter. I thought as much, since nobody else would bother coming this far to find me." },
  },
  start = "hello",
  nodes = {
    x6_hardest = {
      lines = {
        { id = "x6_hardest_l0", text = "A runed bracer for a Theramore captain who wanted it to stop arrows, which no enchantment can do, so I made it turn them, ever so slightly, which is far more difficult. It took me nine days, three arcane crystals and most of my patience." },
      },
      choices = {
        { text = "Did it work?", next = "x6_hardest2" },
        { text = "Turning instead of stopping. That's clever.", next = "x6_hardest2" },
      },
    },
    x6_hardest2 = {
      lines = {
        { id = "x6_hardest2_l0", text = "He wrote to say an arrow meant for his throat took his ear instead, and that he was grateful, if lopsided. I consider that a success, and so does he, though his wife apparently does not." },
      },
      choices = {
        { text = "An ear for a throat. Fair trade.", next = "BACK" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    x6_guardian = {
      lines = {
        { id = "x6_guardian_l0", text = "I've felt him, which is enough. There's a stone keeper in the deepest chamber that the League calls Archaedas, and when I lay my hand on the walls near his hall I can feel something vast and patient waiting to be woken, so I take my hand away again." },
      },
      choices = {
        { text = "Have the League tried to wake him?", next = "x6_guardian2" },
        { text = "Wise to leave him sleeping.", next = "BACK", reply = "Wise, yes, and nobody has ever accused the League of wisdom. They've tried everything short of knocking." },
      },
    },
    x6_guardian2 = {
      lines = {
        { id = "x6_guardian2_l0", text = "They've tried everything short of knocking, and I suspect they'll knock eventually. When they do, I'd very much like to be in the Badlands buying reagents, a long way from here." },
      },
      choices = {
        { text = "I'll warn you if I'm going to knock.", next = "BACK", reply = "Please do. I'll pack my tea first." },
        { text = "I had something else on my mind, Annora.", next = "BACK" },
      },
    },
    w8_eat = {
      lines = { { id = "w8_eat_a", text = "Whatever I carry in from Kargath or the dwarven camp at the dig, and dried fruit, and a great deal of tea. The League's cooks leave a pot out by the entrance some nights, and I pretend it's for the troggs and take it anyway." } },
      choices = {
        { text = "Do the League know you take it?", next = "w8_eat2" },
        { text = "You could just ask them for a meal.", next = "BACK", reply = "If I asked, they'd want conversation with it, and I've come a long way to avoid conversation." },
        { text = "I had something else on my mind, Annora.", next = "BACK" },
      },
    },
    w8_eat2 = {
      lines = { { id = "w8_eat2_a", text = "Of course they do, and they pretend not to, and that's the most civilised arrangement I've had with anyone in years. If I asked, they'd want conversation with it, and I've come a long way to avoid conversation." } },
      choices = {
        { text = "And yet here we are, talking.", next = "BACK", reply = "Yes, well, you got past the scorpids, so I'll allow it. Don't make a habit of it." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    hello = {
      lines = { { id = "h_default", key = true, text = "I'm Annora, and I teach the higher arts of enchanting to those who are clever and brave enough to find me. These ruins are quiet, the scorpids keep the curious away, and the titans' stone hums with old magic." } },
      again = {
        { id = "h_again", text = "Make it quick; I was in the middle of something." },
        { id = "xh_again2", text = "You're still here, which means you either want training or you've lost your way back to the gate." },
        { id = "xh_again3", when = { profession = { "Enchanting" } }, text = "Well, enchanter? Ask your question before the dust settles on it." },
      },
      choices = {
        { text = "I'd rather learn the art properly than buy shortcuts from charlatans.", next = "BACK", reply = "Good. The cheap enchanters in the cities cut corners, and their runes fade before the season's out.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "If a cheap rune sells, don't bother with the hard ones.", next = "BACK", reply = "You will never sell to me, because I can tell a cheap rune from across the room, and so can anyone worth enchanting for.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Uldaman seems a strange place to set up shop.", next = "hide" },
        { text = "The titans' stone hums?", next = "stone" },
        { text = "Teach me.", next = "BUSINESS", when = { profession = { "Enchanting" } } },
        { text = "How did you get past the scorpids yourself?", next = "xscorp" },
        { text = "The Explorers' League must bother you.", next = "xleague" },
        { text = "What do you make of the troggs down here?", next = "xtrogg" },
        { text = "I'm a mage. Could I learn enchanting from you?", next = "xmage", when = { class = "MAGE" } },
        { text = "These are my people's halls. You're a guest.", next = "xdwarf", when = { race = "Dwarf" } },
        { text = "What do you eat, down here in the ruins?", next = "w8_eat" },
        { text = "What's the hardest enchantment you've ever done?", next = "x6_hardest" },
        { text = "Have you seen the guardian in the deep chamber?", next = "x6_guardian" },
        { text = "I'll leave you be.", next = "END" },
      },
    },
    hide = {
      lines = { { id = "h2_default", text = "Free boots, that's what a city wants from me: everyone asking me to enchant theirs for nothing. Here the only interruptions are troggs and dwarves of the Explorers' League, and the scorpids handle both nicely." } },
      choices = {
        { text = "Knowledge should be shared, not hidden.", next = "BACK", reply = "I share it, with those who come looking. That's a test, not a wall.", fx = { align = { order = 1 } } },
        { text = "I'd hide too, if I were you.", next = "BACK", reply = "Hmph. You understand me better than most.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    stone = {
      lines = { { id = "s_default", text = "The titans built this place to hold something, and their magic still runs through every carved wall. An enchanter can feel it in her fingers, like the air before a storm." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    xscorp = {
      narr = "She flicks a fingernail against a scorpid husk on the shelf, and it rings like tin.",
      lines = { { id = "xsc_default", text = "I didn't get past them, I invited them in. A scorpid will leave you alone if you smell of arcane dust and nothing tastier, and I've smelt of nothing else for twenty years." } },
      choices = {
        { text = "Do you ever leave this place?", next = "xleave" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xleave = {
      lines = { { id = "xle_default", text = "When I need reagents the ruins can't give me, I walk out to the Badlands and back again. I don't linger, because every time I do someone recognises me and asks for a discount." } },
      choices = {
        { text = "A teacher ought to live among her students.", next = "BACK", reply = "My students are the ones who make the journey, and that's the only kind I want.", fx = { align = { order = 1 } } },
        { text = "Solitude suits real craft. You chose well.", next = "BACK", reply = "Finally, someone who doesn't lecture me about loneliness.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xleague = {
      lines = { { id = "xlg_default", text = "They tramp through with their lanterns and their pickaxes, arguing about discs and platinum and whatever the titans left behind. I leave them to it, so long as nobody chips my workbench for a sample." } },
      choices = {
        { text = "They say the titans made the dwarves here.", next = "xtitans" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xtitans = {
      lines = { { id = "xti_default", text = "That's their theory, and they're welcome to it. I only know that the stone here takes an enchantment better than any I've ever worked, and that whoever carved it understood magic better than any of us do now." } },
      choices = {
        { text = "Then the League is right to dig.", next = "BACK", reply = "Perhaps, though I'd rather they dug quietly.", fx = { align = { light = 1 } } },
        { text = "Some doors are better left sealed.", next = "BACK", reply = "A sensible thought, for once, and you won't hear many of those in Uldaman.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xtrogg = {
      lines = { { id = "xtr_default", text = "Ugly, stubborn and drawn to the deep places like moths to a lamp. The League thinks they're something the titans got wrong, and after watching them for a few years, I'm inclined to agree." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    xmage = {
      lines = { { id = "xma_default", text = "Plenty of magi try, and most of them treat it like spellcraft with extra steps. Enchanting is patience, a steady rod and a great deal of dust, so if you can bear to be slow, you might be good at it." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    xdwarf = {
      lines = { { id = "xdw_default", text = "Your people's, or the titans'? The League can't agree on that, and I've heard them shout about it till the bats fled. I'll be a polite guest, dwarf, as long as you're a quiet host." } },
      choices = { { text = "Fair enough. Something else.", next = "BACK" } },
    },
  },
  topics = {
    uldaman = { { id = "xtp_uld", text = "A vault of the titans, or so the dwarves say, and the best workshop I've ever had, though the neighbours bite." } },
    explorers_league = { { id = "xtp_league", text = "Loud, dusty and convinced they're on the edge of a great discovery, every single one of them." } },
    _none = { { id = "tp_none", text = "I came here to be left alone, so I don't keep up with gossip." } } },
}

-- Baelog
P:NPC {
  key = "dg_baelog", id = TODO_NPC("Baelog"), name = "Baelog",
  race = "Dwarf", gender = "male", bible = "bibles/uldaman.md", role = "questgiver", tier = "quest",
  communities = {}, temper = { "bold", "proud" }, values = { "family", "discovery" },
  notices = { "race", "class" },
  impression = {
    first = "He can find a hidden chamber before finding the exit.",
    third = "{name} met Baelog and his brothers at Dig Two in Uldaman.",
  },
  greetings = {
    { id = "g_default", text = "Hail there! Would ye mind standing beside Olaf a moment? I need a witness." },
    { id = "g_back", when = { metBefore = true }, text = "Did ye find a shorter road back to us this time?" },
  },
  notice = {
    { id = "n_race", cat = "race", when = { race = "Dwarf" }, text = "A fellow dwarf can settle this. A beard ends at the last hair, even if it's curled, aye?" },
    { id = "n_class", cat = "class", when = { class = "HUNTER" }, text = "A bow's a comfort in these long halls, hunter. Mine's kept more than one trogg at the far end." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "hello_default", text = "I'm Baelog. Olaf and Eric are my brothers, and if one of them tells ye we're lost, ask him who found the way to the Chamber of Khaz'mul." },
        { id = "hello_lost", when = { questActive = TODO_QUEST("The Lost Dwarves") }, tags = { "news" }, text = "Stormpike sent ye! Take a good look at Olaf's beard before he stretches it. I wagered we'd see help before it reached his knees." },
        { id = "hello_door", when = { questActive = TODO_QUEST("The Hidden Chamber") }, tags = { "news" }, text = "Read my journal here before ye go. Once you've seen the chamber, take word to Prospector Stormpike at the Explorers' League in Ironforge." },
      },
      again = {
        { id = "h_again1", text = "Pull up a corner of the table." },
        { id = "h_again2", text = "Go on, before Eric gets a word in." },
      },
      choices = {
        { text = "How do you open the chamber?", next = "door" },
        { text = "Who got you lost?", next = "lost" },
        { text = "Olaf looks worried about his beard.", next = "olaf" },
        { text = "I'd rather the League heard this from a dwarf.", next = "league", when = { race = "Dwarf" } },
        { text = "I'll leave you three to settle it.", next = "END" },
      },
    },
    door = {
      lines = { { id = "door_default", text = "The Gni'kiv Medallion is in the chest here. Revelosh has the Shaft of Tsol. Fit the two together and ye'll have the Staff of Prehistoria." } },
      choices = {
        { text = "What do I do with the staff?", next = "map" },
        { text = "I'll read the journal before I go.", next = "BACK" },
      },
    },
    map = {
      lines = { { id = "map_default", text = "Take it to the Map Chamber and look for the place it fits. Keep your company close when ye set it down. A door that size may have a keeper to match." } },
      choices = {
        { text = "I'll make sure everyone is ready.", next = "BACK" },
      },
    },
    lost = {
      lines = { { id = "lost_default", text = "Our contract was to clear a path for the League. We cleared a fine one. Then the troggs came up behind us and filled it in again." } },
      choices = {
        { text = "What do your brothers say?", next = "other" },
        { text = "I'll tell Stormpike you cleared it once.", next = "BACK" },
      },
    },
    other = {
      lines = { { id = "other_default", text = "Eric says we should have run. Olaf says we should have stayed put. If ye can do both at once, ye can lead the next expedition." } },
      choices = {
        { text = "I'll leave the command to you.", next = "BACK" },
      },
    },
    olaf = {
      lines = { { id = "olaf_default", text = "He's been trying to persuade me his knees start halfway up his thighs. Stand firm if he asks for a second opinion." } },
      choices = {
        { text = "I'll insist on a proper measure.", next = "BACK" },
      },
    },
    league = {
      lines = { { id = "league_default", text = "Then bring Stormpike a tale worth repeating. Every dwarf in Ironforge has heard about the troggs. I want them asking about the door." } },
      choices = {
        { text = "I'll have a good look at it.", next = "BACK" },
      },
    },
  },
  topics = {
    uldaman = { { id = "tp_uldaman", text = "A whole city of stone beneath our feet and the League sent three brothers to clear the road. I like their faith in us." } },
    _none = { { id = "tp__none", text = "If it isn't in my journal, try one of my brothers. Mind which one." } },
  },
}

-- Eric "The Swift"
P:NPC {
  key = "dg_eric", id = TODO_NPC("Eric \"The Swift\""), name = "Eric \"The Swift\"",
  race = "Dwarf", gender = "male", bible = "bibles/uldaman.md", role = "soldier", tier = "service",
  communities = {}, temper = { "restless", "cheerful" }, values = { "speed", "family" },
  notices = { "class", "healer" },
  impression = {
    first = "He measures a corridor in running strides.",
    third = "{name} met Eric the Swift, the quickest of the three brothers in Uldaman.",
  },
  greetings = {
    { id = "g_default", text = "Keep that stretch of floor clear, would ye? I may need a running start." },
    { id = "g_back", when = { metBefore = true }, text = "Thought I'd hear ye coming sooner than that!" },
  },
  notice = {
    { id = "n_class", cat = "class", when = { class = "ROGUE" }, text = "Ye took that corner without a sound. I'm quicker, but I'll grant ye the silence." },
    { id = "n_healer", cat = "healer", when = { class = "PRIEST" }, text = "If ye see me running toward ye with a bottle, priest, it's for you. A healer can take a knock too." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = { { id = "hello_default", text = "Baelog minds the door and Olaf minds Baelog. That leaves me free to find the way out, once those two agree on which direction I ought to start in." } },
      again = {
        { id = "h_again1", text = "I can stand still a wee bit longer." },
        { id = "h_again2", text = "Keep talking while I tighten this strap." },
      },
      choices = {
        { text = "That dent goes right across your helm.", next = "helm" },
        { text = "How fast can you cross this hall?", next = "run" },
        { text = "You carry healing potions for both of them?", next = "potions" },
        { text = "I'll leave you room to run.", next = "END" },
      },
    },
    helm = {
      lines = { { id = "helm_default", text = "A Stonevault trogg bent down to see what was coming at him. Neither of us had time to change course." } },
      choices = {
        { text = "Who got up first?", next = "result" },
        { text = "I'm glad you had it on.", next = "BACK" },
      },
    },
    result = {
      lines = { { id = "result_default", text = "Olaf says it was the trogg. He also says I owe him for the potion, which makes him a poor witness in my view." } },
      choices = {
        { text = "I'll hear Olaf's side of it.", next = "BACK" },
      },
    },
    run = {
      lines = { { id = "run_default", text = "I can reach the far wall before the echo of Baelog telling me to stop. He'll demonstrate if I so much as lean forward." } },
      choices = {
        { text = "I'll spare him the trouble.", next = "BACK" },
      },
    },
    potions = {
      lines = { { id = "potions_default", text = "Aye, and I keep them on opposite hips. Baelog will drink both if he can get at them, and Olaf can open neither with his shield up." } },
      choices = {
        { text = "It's good they have you.", next = "BACK" },
      },
    },
  },
  topics = {
    uldaman = { { id = "tp_uldaman", text = "Ye can run a long way down a straight passage here and still come out below where ye started. I've proved it twice." } },
    _none = { { id = "tp__none", text = "Ye've caught me flat-footed there. Try Baelog." } },
  },
}

-- Olaf
P:NPC {
  key = "dg_olaf", id = TODO_NPC("Olaf"), name = "Olaf",
  race = "Dwarf", gender = "male", bible = "bibles/uldaman.md", role = "soldier", tier = "service",
  communities = {}, temper = { "steady", "gentle" }, values = { "family", "duty" },
  notices = { "race", "class" },
  impression = {
    first = "He leaves room behind his shield for both brothers.",
    third = "{name} met Olaf, who shelters his brothers behind a broad shield in Uldaman.",
  },
  greetings = {
    { id = "g_default", text = "Ye can stand behind me if ye like. There's room if Eric breathes in." },
    { id = "g_back", when = { metBefore = true }, text = "I left a gap on the left for ye this time." },
  },
  notice = {
    { id = "n_race", cat = "race", when = { race = "Gnome" }, text = "A gnome fits nicely under the rim there. Ye can keep your hat on and all." },
    { id = "n_class", cat = "class", when = { class = "WARRIOR" }, text = "A warrior can see where the weight goes. Brace the bottom edge against a stone and ye can hold all day." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = { { id = "hello_default", text = "Baelog keeps asking me to put the shield down so he can measure my beard. He can wait. Last time I lowered it a trogg took a swing at his head." } },
      again = {
        { id = "h_again1", text = "I can hear ye fine through the wood." },
        { id = "h_again2", text = "Stay on this side while we talk." },
      },
      choices = {
        { text = "How close are you to winning that bet?", next = "beard" },
        { text = "Those scratches are on the inside of your shield.", next = "marks" },
        { text = "Which brother is harder to protect?", next = "brothers" },
        { text = "Hold fast, Olaf.", next = "END" },
      },
    },
    beard = {
      lines = { { id = "beard_default", text = "Depends whether ye measure with my knees bent. I do most of my work crouching, and a fair judge would take that into account." } },
      choices = {
        { text = "I'm staying out of this one.", next = "BACK" },
      },
    },
    marks = {
      lines = { { id = "marks_default", text = "One for each time Eric's charged off and come back. I started keeping count when Baelog said he'd be the death of us." } },
      choices = {
        { text = "How many marks are there?", next = "sum" },
        { text = "I can see he's keeping you busy.", next = "BACK" },
      },
    },
    sum = {
      lines = { { id = "sum_default", text = "Lost count at thirty, but he came back for every one of them. That's a good tally by my reckoning." } },
      choices = {
        { text = "I'd call it a good tally too.", next = "BACK" },
      },
    },
    brothers = {
      lines = { { id = "brothers_default", text = "Baelog, by a long way. Eric's quick enough to get back under cover. Baelog has to finish telling the trogg what he thinks of him first." } },
      choices = {
        { text = "I'll keep that in mind if we meet one.", next = "BACK" },
      },
    },
  },
  topics = {
    uldaman = { { id = "tp_uldaman", text = "I like the low ceilings here. When a trogg lifts a big club over his head, half the work's done for me." } },
    _none = { { id = "tp__none", text = "I missed that bit. I was watching the passage." } },
  },
}

-- Remains of a Paladin — Find the Gems
P:NPC {
  key = "road_remains_of_a_paladin", id = TODO_NPC("Remains of a Paladin"), name = "Remains of a Paladin",
  role = "corpse", tier = "quest",
  nonverbal = true,
  impression = {
    first = "A broken chain catches the torchlight.",
    third = "{name} paused beside Remains of a Paladin.",
  },
  greetings = {
    { id = "g_first", text = "*An armoured body lies among the stones of Uldaman.*" },
    { id = "g_back", when = { metBefore = true }, text = "*Nothing has disturbed the body since your last visit.*" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "*An armoured body lies among the stones of Uldaman. A journal has slipped beneath the edge of the breastplate.*" },
        { id = "h_return", when = { metBefore = true }, text = "*Dust has begun to settle over the broken links of the necklace.*" },
      },
      again = { { id = "h_again", text = "*The body lies still.*" }, { id = "h_more", text = "*Silence settles over the spot.*" } },
      choices = {
        { text = "I study the chain.", next = "detail" },
        { text = "I examine the journal.", next = "place" },
        { text = "I lower my head in silence.", next = "story" },
        { text = "I recall Talvash's description.", next = "closer", when = { questActive = TODO_QUEST("Back to Uldaman") } },
        { text = "I pay my respects and leave.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "*A setting hangs empty at the end of it. The little claws that held the stone are bent apart.*" } },
      choices = {
        { text = "I look for the missing stones.", next = "more" },
        { text = "I look again.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "*The writing runs close to the binding. Someone able to read the script might follow the paladin's last steps.*" } },
      choices = {
        { text = "I step back a little.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "*The sound of digging carries from another passage. For a moment the dust lies still.*" } },
      choices = {
        { text = "I take a closer look.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "*The dust beneath the chain holds no gems. The search will have to continue deeper in the halls.*" } },
      choices = {
        { text = "I turn my attention elsewhere.", next = "BACK" },
        { text = "I pay my respects and leave.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "*This may be the paladin Talvash spoke of. The journal could explain where the necklace came apart.*" } },
      choices = {
        { text = "I look again.", next = "BACK" },
        { text = "I pay my respects and leave.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "*The dead keep their counsel.*" } } },
}

-- Lore Keeper of Norgannon
P:NPC {
  key = "road_lore_keeper_of_norgannon", id = TODO_NPC("Lore Keeper of Norgannon"), name = "Lore Keeper of Norgannon",
  role = "scholar", tier = "service",
  impression = {
    first = "Stone lips move in exact time with the voice.",
    third = "{name} spoke with Lore Keeper of Norgannon.",
  },
  greetings = {
    { id = "g_first", text = "The record of the Earthen is available for examination." },
    { id = "g_back", when = { metBefore = true }, text = "I remember you. Come a little closer." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "The record of the Earthen is available for examination. State which part of their making interests you." },
        { id = "h_return", when = { metBefore = true }, narr = "Stone lips move in exact time with the voice.", text = "I remember you. Come a little closer." },
      },
      again = { { id = "h_again", text = "There's time yet." }, { id = "h_more", text = "What would you know?" } },
      choices = {
        { text = "Who made them?", next = "detail" },
        { text = "How did stone give way to flesh?", next = "place" },
        { text = "Why preserve the record?", next = "story" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "The creators shaped the Earthen for work in the deep places of this world. Their form was suited to that labour." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Changes appeared over the course of many generations. The record distinguishes several lines of descent from the earliest Earthen." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "Those who come after the makers may seek to understand their own beginnings. Your presence here bears that out." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I have no answer to give you." } } },
}
