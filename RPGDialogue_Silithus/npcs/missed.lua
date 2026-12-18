-- Silithus folk an earlier pass missed: Arcanist Nozzlespring at the Ironforge Brigade's camp, Shadow Priestess
-- Shai at the Orgrimmar Legion's, and the Cenarion scouts Azenel (Hive'Zora) and Landion (Hive'Regal), who
-- report from inside the hives. Voice: bibles/missed.md
local P = RPGDialogueAPI:Pack("rpgd.silithus")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Arcanist Nozzlespring: Ironforge Brigade outpost outside Hive'Zora; takes the Brigade's explosives.
P:NPC {
  key = "arcanist_nozzlespring", id = TODO_NPC("Arcanist Nozzlespring"), name = "Arcanist Nozzlespring", gender = "male",
  bible = "bibles/missed.md", role = "questgiver", tier = "quest",
  communities = { "ironforge_brigade" }, temper = { "eager", "precise" }, values = { "curious", "craft" },
  notices = { "craft" },
  impression = {
    first = "Arcanist Nozzlespring is the Ironforge Brigade's gnome at the Hive'Zora camp, and he is in charge of everything that explodes. He described three ways to collapse a silithid tunnel before I had finished saying hello, and was plainly sorry there were only three.",
    third = "{name} met Arcanist Nozzlespring, who handles explosives for the Ironforge Brigade outside Hive'Zora.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You're back, and with the correct number of limbs! Splendid, because I've a new tunnel plotted and I'd value your help." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. Please step around the crates and not over them, and please be quick about it." },
    { id = "g_default", text = "Oh, splendid, a new arrival! Please step around the crates and not over them, since about forty percent of what's in this camp is explosive and I've rather lost track of which forty." },
    { id = "g_active", when = { questActive = TODO_QUEST("The Ironforge Brigade Needs Explosives!") }, text = "Is that my powder? Do say it's my powder, because I've a tunnel plotted out to the inch and nothing whatever to put in it." },
    { id = "g_back", when = { metBefore = true }, text = "You're back, and with the correct number of limbs, which in this desert I count as a successful outing." },
  },
  notice = {
    { id = "n_eng", cat = "craft", when = { profession = "Engineering" },
      text = "An engineer! Tell me quickly, do you favour a slow fuse or a clockwork trigger for confined blasting? Captain Blackanvil says it doesn't matter, and it matters enormously." },
    { id = "n_gnome", cat = "race", when = { race = "Gnome" },
      text = "A fellow gnome, out here in the sand! We must compare notes on grit in the gearwork, because I've lost two calibrators to it already and I'm on my last spare." },
  },
  start = "hello",
  nodes = {
    x8_nest = {
      lines = {
        { id = "x8_nest_1", text = "Nestor! Of course, we were three floors apart in Gnomeregan, back when there were floors. He's convinced the colossi are listening to the hives, and I'm convinced the colossi are a very large structural problem, and we've agreed to disagree over tea every few weeks." },
      },
      choices = {
        { text = "What would you do with a colossus?", next = "x8_nest2" },
        { text = "Two gnomes arguing over tea in a desert. Lovely.", next = "BACK", reply = "Lovely indeed, and the tea is terrible, which gives us something to agree on." },
        { text = "Give Nestor my regards. Something else.", next = "BACK" },
      },
    },
    x8_nest2 = {
      lines = {
        { id = "x8_nest2_1", text = "Measure it, first, so that Nestor doesn't sulk, and then calculate exactly how much powder it would take to topple it, purely as an academic exercise. The answer is more powder than exists in Kalimdor, which I find tremendously comforting." },
      },
      choices = {
        { text = "Comforting? Why?", next = "BACK", reply = "It means nobody else could topple it either, and I like knowing where the limits are." },
      },
    },
    x8_after = {
      lines = {
        { id = "x8_after_1", text = "Gnomeregan, naturally, or at least the parts of it that need to stop existing so that the rest can be cleaned. The High Tinker will need someone to clear the irradiated sections, and I've already drafted seventeen plans, eleven of them mildly survivable." },
        { id = "x8_after_2", when = { race = "Gnome" }, text = "Gnomeregan, naturally, and you'll want to be there for it, fellow gnome! The irradiated sections will need clearing, and I've drafted seventeen plans for the High Tinker, eleven of them mildly survivable, which is a very good ratio." },
      },
      choices = {
        { text = "Only eleven survivable?", next = "x8_after2" },
        { text = "Blowing up home to save it. That's very gnomish.", next = "BACK", reply = "Isn't it? It's the most gnomish thing I've ever planned, and I've planned a lot." },
      },
    },
    x8_after2 = {
      lines = {
        { id = "x8_after2_1", text = "Mildly survivable, which in demolition terms is practically a holiday. The others need refinement, by which I mean more distance between the engineer and the result, and I'm hoping the clockwork carrier can be persuaded to go uphill by then." },
      },
      choices = {
        { text = "I'll stand well back.", next = "BACK" },
      },
    },

    gt_arcane = {
      lines = { { id = "gt_arcane_l", text = "I tried that first, naturally! The trouble is that the silithid tunnels drink up stray magic like sand drinks water, so a blast that would level a tower here barely scorches the walls. Powder doesn't care what the hive thinks of it." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    gt_gnomer = {
      lines = { { id = "gt_gnomer_l", text = "By way of Ironforge, like the rest of us who got out. I'd rather not dwell on it, if you don't mind, because I left a perfectly good workshop down there with the radiation and the troggs." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Arcanist Nozzlespring, attached to the Ironforge Brigade for what the Captain calls demolitions and I call applied arcanodynamics. The silithid dig faster than we can kill them, so my task is to bring their tunnels down on top of them, which is far more efficient per bug." },
        { id = "h_horde", when = { faction = "Horde" }, text = "Arcanist Nozzlespring, Ironforge Brigade, and I'd be obliged if you kept to your own side of the hive. The Circle says we share an enemy out here, and I'm prepared to believe it from a sensible distance." },
      },
      again = {
        { id = "h_again", text = "Yes, what else? I can talk and measure powder, as long as I don't do it near a candle." },
        { id = "h_again2", text = "I'm listening with at least one ear." },
      },
      choices = {
        { text = "How do you collapse a hive tunnel?", next = "collapse" },
        { text = "What does the Brigade need from me?", next = "need" },
        { text = "What do you make of the silithid?", next = "silithid" },
        { text = "How do you get on with the dwarves?", next = "dwarves" },
        { text = "As a mage, I wonder whether arcane blasts would serve better.", next = "gt_arcane", when = { class = "MAGE" } },
        { text = "Did you come here from Gnomeregan?", next = "gt_gnomer", when = { race = "Gnome" } },
        { text = "What's the worst explosion you've caused?", next = "w9_boom" },
        { text = "Do you know Researcher Nestor at the Colossus?", next = "x8_nest" },
        { text = "What will you blow up when the war is over?", next = "x8_after" },
        { text = "Mind the candles, Arcanist.", next = "END" },
      },
    },

    w9_boom = {
      lines = {
        { id = "w9_boom_d", text = "Define \"worst.\" The largest was a test charge under a dune that moved the dune twenty yards east, and the loudest was in Ironforge, when I set off a sample in the Hall of Explorers and the dwarves applauded, thinking it was a demonstration." },
        { id = "w9_boom_v1", when = { race = "Gnome" }, text = "Oh, you'll appreciate this! The largest moved a whole dune twenty yards east, and the loudest went off in Ironforge's Hall of Explorers, where the dwarves applauded, thinking it was a demonstration, which I decided after the fact that it was." },
      },
      choices = {
        { text = "Did anyone get hurt?", next = "w9_boom2" },
        { text = "You moved a dune?", next = "sa_dune" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    sa_dune = {
      lines = {
        { id = "sa_dune_1", text = "About forty yards to the east, which is further than the Captain has moved anything all year. The scorpids were furious, but the scorpids are always furious." },
      },
      choices = {
        { text = "I'll keep clear of your workbench.", next = "BACK" },
      },
    },
    w9_boom2 = {
      lines = { { id = "w9_boom2_d", text = "Only my eyebrows and the dignity of a passing scorpid, both of which grew back. The Captain asked me to write a report, and I wrote fourteen pages, and he read the first line and asked if I could move the next dune somewhere useful." } },
      choices = {
        { text = "Can you?", next = "BACK", reply = "Given enough powder? Anywhere you like, more or less." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    collapse = {
      lines = { { id = "c_default", text = "The walls are a sort of resin over packed sand, you see, and they're wonderfully strong against digging and no good at all against a shock from inside. So one places a charge at a junction, retires briskly, and lets the weight of the dune do the remaining ninety percent of the work." } },
      choices = {
        { text = "And who places the charge?", next = "places" },
        { text = "May I ask you something else?", next = "BACK" },
      },
    },
    places = {
      lines = { { id = "p_default", text = "Ah, well, that is the unresolved part of the design. I've proposed a clockwork carrier, and the Captain has proposed whichever soldier annoyed him most recently, and so far his method has been cheaper." } },
      choices = {
        { text = "Has the clockwork carrier been tried?", next = "carrier" },
        { text = "May I ask you something else?", next = "BACK" },
      },
    },
    carrier = {
      lines = { { id = "ca_default", text = "Once, and it performed flawlessly until it met a slope, at which point it came back. I'd rather not go into the particulars, except to say that we moved the camp twenty yards afterwards and the prototype is filed under data." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    need = {
      lines = { { id = "n_default", text = "Powder, and a great deal of it, in the dense sort that doesn't spoil in the heat. The Captain signs the field duty papers and Janela counts everything else, but anything that goes bang comes to me, and I am always short." } },
      choices = { { text = "Let me ask you another question.", next = "BACK" } },
    },
    silithid = {
      lines = { { id = "s_default", text = "As a problem they're fascinating, and as neighbours they're appalling. They build without tools and breed without pause, and every one of them behaves as though something else were doing its thinking, which I find the most worrying part." } },
      choices = {
        { text = "What is doing their thinking?", next = "thinking" },
        { text = "Let me ask you another question.", next = "BACK" },
      },
    },
    thinking = {
      lines = { { id = "t_default", text = "The druids at Cenarion Hold say the Qiraji, behind that great wall in the south, and that the hives are only their kennels. I haven't the data to confirm it, but I've noticed the druids stop smiling when they say it." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    dwarves = {
      lines = { { id = "d_default", text = "Admirably, on the whole. They think I'm fussy and I think they're approximate, but a dwarf will carry a keg of powder a mile through sand without one complaint, provided there's another sort of keg at the end of it." } },
      choices = { { text = "Let me ask you another question.", next = "BACK" } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "Gnomeregan trained, Ironforge housed, and Silithus posted. I go where the interesting problems are, and where the Brigade sends me." } },
    silithid = { { id = "tp_sil", text = "Burrowing insects in hives of resin and sand. I am working on bringing the hives down, one junction at a time." } },
    _none = { { id = "tp_none", text = "I'm afraid that's outside my field, and my field is fairly specifically things that explode." } },
  },
}

-- Cenarion Scout Azenel: reporting from inside Hive'Zora.
P:NPC {
  key = "cenarion_scout_azenel", id = TODO_NPC("Cenarion Scout Azenel"), name = "Cenarion Scout Azenel", gender = "female",
  bible = "bibles/missed.md", role = "soldier", tier = "service",
  communities = { "silithus_wilds" }, temper = { "brisk", "watchful" }, values = { "dutiful", "brave" },
  notices = { "stealth" },
  impression = {
    first = "Cenarion Scout Azenel crouches inside Hive'Zora itself, where the walls hum and the air tastes of resin. She gave her report in a whisper and never took her eyes off the tunnel behind me.",
    third = "{name} met Cenarion Scout Azenel, a night elf scouting inside Hive'Zora for the Cenarion Circle.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "You. Good, I'd rather it was you than anyone else down here. Keep low and stay near me." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Keep your voice down, and keep your distance. I don't trust anyone easily in this hive, least of all you." },
    { id = "g_default", text = "Keep your voice down, {class}. The walls carry sound in here, and everything in this hive is listening." },
    { id = "g_report", when = { questActive = TODO_QUEST("Hive'Zora Scout Report") }, text = "The Hold sent you for my report? Good. Take it quickly, because I cannot stay in one tunnel for long." },
    { id = "g_back", when = { metBefore = true }, text = "Shh, it's you, and still alive. Speak softly, and be quick." },
  },
  notice = {
    { id = "n_rogue", cat = "stealth", when = { class = { "ROGUE", "DRUID" } },
      text = "You move quietly, which is the only reason we are both still breathing. Stay to the walls as I do, for the drones feel a footstep through the floor." },
  },
  start = "hello",
  nodes = {
    x8_eat = {
      lines = {
        { id = "x8_eat_1", text = "Dried fruit and hard bread, nothing that smells, and water I carried in from the Hold in a skin rubbed with resin. I have not had a warm meal in three weeks, and I dream of the fish stew in Auberdine more nights than I like to admit." },
      },
      choices = {
        { text = "Three weeks without a fire?", next = "x8_eat2" },
        { text = "Dreaming of fish stew in a bug's nest. That's very mortal.", next = "BACK", reply = "I am very mortal, in here more than anywhere, and the stew is the proof." },
        { text = "I'll let you rest. Let me ask something else.", next = "BACK" },
      },
    },
    x8_eat2 = {
      lines = {
        { id = "x8_eat2_1", text = "A fire would bring every drone in the hive. I warm my hands on the walls instead, for the resin holds the day's heat into the night, and I try not to think about what made the walls or why they are warm." },
      },
      choices = {
        { text = "Better not to think about it.", next = "BACK" },
      },
    },
    x8_report = {
      lines = {
        { id = "x8_report_1", text = "That Hive'Zora is growing, that it is pushing north, and that something walks in it that should not exist. And that the silithid are not mindless, for they move as one when that tall shape passes, and mindless things do not bow." },
        { id = "x8_report_2", when = { faction = "Alliance" }, text = "That Hive'Zora is growing and pushing north, and that something tall walks in it before which the drones bow. If your Brigade is planning an assault, tell Captain Blackanvil that the deepest chambers are not where they think they are." },
      },
      choices = {
        { text = "Will she believe you?", next = "x8_report2" },
        { text = "Bowing insects. That's a chilling detail.", next = "BACK", reply = "It chilled me too, and it is why I have not left this hive." },
      },
    },
    x8_report2 = {
      lines = {
        { id = "x8_report2_1", text = "She will, because she has read the same thing from Landion and from Jalia. Three scouts telling the same tale in three different hives is not a rumour, and Mar'alith knows the difference." },
      },
      choices = {
        { text = "Then the knots on your wrist matter.", next = "BACK" },
      },
    },

    hello = {
      lines = { { id = "h_default", text = "Scout Azenel, of the Cenarion Circle. Commander Mar'alith wants to know what Hive'Zora is breeding, and somebody had to come inside to count, so here I am among the eggs." } },
      again = {
        { id = "h_again", text = "More? Then whisper it, and keep one eye on the tunnel behind you." },
        { id = "h_again2", text = "Keep your voice soft." },
      },
      choices = {
        { text = "What have you seen in here?", next = "seen" },
        { text = "How do you stay hidden?", next = "hidden" },
        { text = "You should get out while you can.", next = "out" },
        { text = "Where are you from, scout?", next = "y_home" },
        { text = "What frightens you most in here?", next = "y_fear" },
        { text = "Has anyone else come this far?", next = "y_others" },
        { text = "How do you keep count of what you see?", next = "w9_count" },
        { text = "What do you eat, down here in the hive?", next = "x8_eat" },
        { text = "What will you tell Commander Mar'alith?", next = "x8_report" },
        { text = "Elune guard you, scout.", next = "END" },
      },
    },

    w9_count = {
      lines = { { id = "w9_count_d", text = "With knots, in a cord tied around my wrist, because ink smells and paper rustles and the silithid notice both. One knot for a drone, two for a warrior, and a knot with a bead for the things I have no name for yet." } },
      choices = {
        { text = "How many beads are there?", next = "w9_count2" },
        { text = "That's clever.", next = "BACK", reply = "It keeps me alive, which is the only cleverness that matters in here." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    w9_count2 = {
      lines = { { id = "w9_count2_d", text = "Seven, and there were none when I came here. Commander Mar'alith will want to know what each one means, and I will have to tell him that I only know they were tall, and quiet, and that the drones made way for them." } },
      choices = {
        { text = "Seven is enough to worry about.", next = "BACK", reply = "It is. Carry that to the Hold if you go, and say it plainly." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    seen = {
      lines = { { id = "s_default", text = "More brood chambers than there were a moon ago, and tunnels pushing north toward the Brigade's camp. The wasps are swarming thicker too, and the workers have begun dragging in crystal I have never seen them carry before." } },
      choices = {
        { text = "What do they want with crystal?", next = "crystal" },
        { text = "Another thing.", next = "BACK" },
      },
    },
    crystal = {
      lines = { { id = "c_default", text = "I do not know, and that is the part of my report I like least. The Twilight's Hammer raise the same crystals at their camps, and I do not believe the cultists and the hive came to it separately." } },
      choices = { { text = "Another thing.", next = "BACK" } },
    },
    hidden = {
      lines = { { id = "h_default2", text = "I rub the resin from their walls on my cloak, so that I smell of the hive, and I do not move while a patrol passes. It has served for six days, though I would not wager on a seventh." } },
      choices = { { text = "Another thing.", next = "BACK" } },
    },
    out = {
      lines = { { id = "o_default", text = "When my count is finished, and no sooner. The Hold is deciding where to spend lives it cannot spare, and a wrong number from me would cost more of them than my staying will." } },
      choices = { { text = "Then finish it and live. Another thing.", next = "BACK" } },
    },
    y_home = {
      lines = {
        { id = "y_home_d", text = "Auberdine, on the Darkshore coast, where the sea is cold and the trees grow right down to the sand. I joined the Circle to protect those woods, and they sent me to the one place in Kalimdor with no trees at all." },
        { id = "y_home_ne", when = { race = "NightElf" }, text = "Auberdine, sister, or brother, as you may know it yourself. Cold sea and trees to the shore. I joined the Circle for those woods, and they sent me here, where no tree has ever grown." },
      },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    y_fear = {
      lines = { { id = "y_fear_d", text = "The silence after a patrol passes. The hive is never truly quiet, so when it falls still, something larger is moving. I have felt that stillness twice, and both times I did not breathe until it ended." } },
      choices = {
        { text = "What did you see?", next = "y_saw" },
        { text = "Another thing.", next = "BACK" },
      },
    },
    y_saw = {
      lines = { { id = "y_saw_d", text = "A shape too tall for the tunnels, with drones bowing before it. I could have followed it and learned more, or stayed and kept my count true. I stayed. Was that wise or cowardly?" } },
      choices = {
        { text = "Wise. Your count is what the Hold needs.", next = "BACK", reply = "I tell myself the same, in the dark, between patrols. It helps to hear it said aloud.", fx = { align = { order = 1 } } },
        { text = "You should have followed it.", next = "BACK", reply = "Perhaps. Next time, if there is a next time.", fx = { align = { order = -1 } } },
      },
    },
    y_others = {
      lines = { { id = "y_others_d", text = "Landion is in Hive'Regal, and Jalia watches Hive'Ashi. We have not seen each other in a moon. I leave marks on the stones at the Hold so the others know I still live." } },
      choices = { { text = "Another thing.", next = "BACK" } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "A scout of the Circle. I have been inside this hive for six days, and I have counted every one of them." } },
    hive_zora = { { id = "y_tp_hz", text = "Hive'Zora hums like a struck bell. Do not linger near the brood chambers." } },
    cenarion_hold = { { id = "y_tp_ch", text = "Cenarion Hold is the last safe walls in Silithus. Tell Mar'alith I still count." } },
    _none = { { id = "tp_none", text = "Not here, and not now. Ask at Cenarion Hold." } },
  },
}

-- Cenarion Scout Landion: reporting from inside Hive'Regal.
P:NPC {
  key = "cenarion_scout_landion", id = TODO_NPC("Cenarion Scout Landion"), name = "Cenarion Scout Landion", gender = "male",
  bible = "bibles/missed.md", role = "soldier", tier = "service",
  communities = { "silithus_wilds" }, temper = { "brisk", "dry" }, values = { "dutiful", "careful" },
  notices = { "stealth" },
  impression = {
    first = "Cenarion Scout Landion hides in a wide chamber deep inside Hive'Regal, fading in and out of the shadows as the patrols pass. He was less surprised to be found than annoyed, since it meant his hiding place was worse than he had thought.",
    third = "{name} met Cenarion Scout Landion, a night elf scouting inside Hive'Regal for the Cenarion Circle.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "You found me, and for once I'm glad of it. Stand against the wall, friend, and we'll talk quietly." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "You found me, which annoys me. Stand against the wall, say your piece, and then move on." },
    { id = "g_default", text = "You found me, {class}, which means I chose this corner badly. Stand against the wall, and tell me your business in a whisper." },
    { id = "g_report", when = { questActive = TODO_QUEST("Hive'Regal Scout Report") }, text = "You have come from the Hold for my report. Take it and go by the way you came, for the other tunnels are worse." },
    { id = "g_back", when = { metBefore = true }, text = "We meet again out here. One of us must be very brave or very lost, and I know which I am." },
  },
  notice = {
    { id = "n_nelf", cat = "stealth", when = { race = "NightElf" },
      text = "Shadowmeld when the patrol comes round, as I do, and hold it until the floor stops trembling. They hunt by movement, and they are slow to notice what keeps still." },
  },
  start = "hello",
  nodes = {
    x8_meld = {
      lines = {
        { id = "x8_meld_1", text = "As long as I do not move, which in theory is forever and in practice is until my leg cramps. The longest I have held it was most of an afternoon, when a column of soldiers stopped to rest in this very chamber, and I counted every one of them." },
        { id = "x8_meld_2", when = { race = "NightElf" }, text = "As long as you can stay still, as you know, child of Elune, which in theory is forever and in practice is until your leg cramps. My longest was most of an afternoon, while a column of soldiers rested in this chamber." },
      },
      choices = {
        { text = "How many did you count?", next = "x8_meld2" },
        { text = "An afternoon without moving. That's discipline.", next = "BACK", reply = "Discipline, and a cramp I still remember on cold nights." },
        { text = "Hold it well. I'll ask about something else.", next = "BACK" },
      },
    },
    x8_meld2 = {
      lines = {
        { id = "x8_meld2_1", text = "Forty-one soldiers and three of the larger ones that walk on two legs. When they left, I wrote it all down and then lay on the floor for an hour, because my leg would not do what I asked of it." },
      },
      choices = {
        { text = "The Circle owes you a good meal.", next = "BACK", reply = "The Circle owes me many things. A meal would be a fine start." },
      },
    },
    x8_azen = {
      lines = {
        { id = "x8_azen_1", text = "Of course she does, she talks of nothing else when we meet, which is rarely. Azenel grew up on that coast, and I grew up in the forest, and every time we see each other we argue about which is better while the silithid march past overhead." },
      },
      choices = {
        { text = "Which is better, then?", next = "x8_azen2" },
        { text = "Arguing about home in a hive sounds like a comfort.", next = "BACK", reply = "The only comfort in here that does not smell of resin." },
      },
    },
    x8_azen2 = {
      lines = {
        { id = "x8_azen2_1", text = "The forest, obviously, though I would never tell her that she is wrong to her face, because she has a bow and excellent aim. When this is over, I have promised to eat her stew in Auberdine, and she has promised to sleep under the trees of Ashenvale with me watching for the Warsong." },
      },
      choices = {
        { text = "A fair trade between scouts.", next = "BACK" },
      },
    },

    hello = {
      lines = { { id = "h_default", text = "Scout Landion, of the Cenarion Circle. Hive'Regal is the largest of the three hives and the nearest to the Scarab Wall, and the Commander wished to know why, so I was sent to stand in the dark and find out." } },
      again = {
        { id = "h_again", text = "Something else? Quietly." },
        { id = "h_again2", text = "Between patrols, I have a moment." },
      },
      choices = {
        { text = "What makes Hive'Regal different?", next = "different" },
        { text = "Which way out is safest?", next = "way" },
        { text = "You sound as if you dislike this duty.", next = "duty" },
        { text = "Where did you range before this?", next = "y_before" },
        { text = "Will the Circle attack the hive?", next = "y_attack" },
        { text = "Do you have anyone waiting for you?", next = "y_wait" },
        { text = "How do you tell the time down here?", next = "w9_time" },
        { text = "How long can you hold a shadowmeld?", next = "x8_meld" },
        { text = "Azenel says she dreams of Auberdine's fish stew.", next = "x8_azen" },
        { text = "Stay hidden, scout.", next = "END" },
      },
    },

    w9_time = {
      lines = { { id = "w9_time_d", text = "By the patrols. A drone column passes this chamber every hour or so, and a larger one at what I think is dusk, so I count columns the way a sailor counts bells. I have lost track of the days twice, which is a strange thing for an elf who has seen centuries." } },
      choices = {
        { text = "What do you do between columns?", next = "w9_time2" },
        { text = "You've lost track of days?", next = "sa_days" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    sa_days = {
      lines = {
        { id = "sa_days_1", text = "Twice, and I only knew it because the moon was wrong when I finally climbed out to look. Down here there is no sun to argue with, so the hours go wherever they please." },
      },
      choices = {
        { text = "Then I'll leave you to your counting.", next = "BACK" },
      },
    },
    w9_time2 = {
      lines = { { id = "w9_time2_d", text = "Sleep, a little, in the shadow by the wall, and draw maps of the chambers I have seen. The maps are the only thing I will be proud of when I leave, and I mean to give them to the Circle and never look at them again." } },
      choices = {
        { text = "The Circle will be grateful.", next = "BACK", reply = "The Circle will file them. Gratitude is for the living." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    different = {
      lines = { { id = "d_default", text = "The others are nests, whereas this one is a barracks. The silithid here are larger and drilled like soldiers, and they do not forage, because something else is seeing that they are fed." } },
      choices = {
        { text = "What feeds them?", next = "feeds" },
        { text = "Let me ask you another question.", next = "BACK" },
      },
    },
    feeds = {
      lines = { { id = "f_default", text = "I have seen shapes in the deepest chamber that walk upright and are obeyed, and I did not go nearer to learn more. I shall tell the Commander that the Qiraji have overseers in this hive, and I expect him to like it as little as I do." } },
      choices = { { text = "Let me ask you another question.", next = "BACK" } },
    },
    way = {
      lines = { { id = "w_default", text = "The south-western mouth, where you most likely entered, and keep to the main passage. The round side caves are brood chambers, and anything that wanders into one of those is treated as food." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    duty = {
      lines = { { id = "du_default", text = "I am a ranger of the forest, and I am standing in a hole full of insects under a desert. I do it because the Circle asked and because it matters, but I shall not pretend to you that I enjoy the smell." } },
      choices = { { text = "Fair enough. Another question.", next = "BACK" } },
    },
    y_before = {
      lines = {
        { id = "y_before_d", text = "Ashenvale, along the Falfarren river, keeping the Warsong from the old groves. I knew every tree by its bark. Here I know every tunnel by its smell, which is not a skill I wanted." },
        { id = "y_before_ne", when = { race = "NightElf" }, text = "Ashenvale, by the Falfarren, as you might guess from my accent. I kept the Warsong from the groves. Here I know every tunnel by its smell. Not a skill I wanted." },
        { id = "y_before_orc", when = { race = "Orc" }, text = "You would not like the answer. Ashenvale, keeping your Warsong cousins from the groves. Here we share one enemy, so let us leave that between the trees." },
      },
      choices = { { text = "Let me ask you another question.", next = "BACK" } },
    },
    y_attack = {
      lines = { { id = "y_attack_d", text = "The Circle wants to watch and wait. The Brigade and the Legion want to burn the hives now, before whatever is breeding here wakes. I have seen inside, and I am no longer sure which side is wiser." } },
      choices = {
        { text = "Burn them now, while we can.", next = "y_burn" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    y_burn = {
      lines = { { id = "y_burn_d", text = "Strike too soon and you wake the whole swarm. Wait too long and the swarm wakes on its own. What would you advise the Circle, {class}?" } },
      choices = {
        { text = "Strike now. Waiting only feeds them.", next = "BACK", reply = "A soldier's answer. I will pass it on.", fx = { align = { order = -1 } } },
        { text = "Wait and watch, as the Circle says.", next = "BACK", reply = "A druid's answer. Patience has kept the wall standing.", fx = { align = { order = 1 } } },
      },
    },
    y_wait = {
      lines = { { id = "y_wait_d", text = "A sister in Astranaar who thinks I am still in Ashenvale. I write her letters about trees, and I have not told her where I really am. Let her worry about the Warsong instead." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "A scout of the Circle, and a forest ranger before that. I miss trees more than I can tell you." } },
    hive_regal = { { id = "y_tp_hr", text = "Hive'Regal is the barracks of the swarm. The others breed, and this one marches." } },
    ashenvale = { { id = "y_tp_ash", text = "Ashenvale is green and cool. Remind me of it when I am out of this hole." } },
    _none = { { id = "tp_none", text = "This is not the place for it. Ask me at the Hold, if I ever see it again." } },
  },
}
