-- Cenarion Hold's flight masters (0.72.0): Runk Windtamer (Horde wind riders) and Cloud Skydancer
-- (Alliance hippogryphs), who share a courtyard and a sky. Voice: bibles/hold_flight.md
local P = RPGDialogueAPI:Pack("rpgd.silithus")
local TODO_NPC = P.TODO_NPC

P:NPC {
  key = "runk", id = TODO_NPC("Runk Windtamer"), name = "Runk Windtamer", title = "Wind Rider Master",
  bible = "bibles/hold_flight.md", role = "flightmaster", tier = "service",
  communities = { "cenarion_hold" }, temper = { "calm", "dry" }, values = { "patient", "dutiful" },
  notices = { "race", "mount" },
  impression = {
    first = "He watches for sandstorms the way other tauren watch for rain.",
    third = "{name} met Runk Windtamer, the tauren wind rider master at Cenarion Hold.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Good winds to you, friend. I've the steadiest rider in Silithus saved for you, and that's no idle boast." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "The wind rider flies whoever pays. Don't take it to mean I'm happy to see you." },
    { id = "o_cc_distrust", when = { gossip = { topic = "cenarion_circle", stance = "distrust" } }, text = "Windcaller Proudhorn says you think the Circle asks everyone else to bleed. The wind riders bleed too, traveller, and they don't complain about it." },
    { id = "g_default", text = "The riders are rested and the sky is clear, for now, as the Earth Mother wills it. Where are you bound?" },
    { id = "g_back", when = { metBefore = true }, text = "Welcome back, little traveller. The riders know your smell by now, which is a kind of welcome." },
  },

  notice = {
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "One of the people. The riders settle better with a tauren on their backs; they say we sit still." },
    { id = "n_mount", cat = "mount", when = { mounted = true },
      text = "Get down off that beast before my riders take offence. They are jealous of anything with legs that goes where they go." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Runk Windtamer, and these are the Horde's wind riders in Silithus. They fly to Mojache and Gadgetzan and Un'Goro Crater, and they fly in spite of the sand, which is more than I would do; a tauren was made for grass under his hooves." },
        { id = "h_dd_fall", when = { deathCause = "falling" }, text = "You died from a fall, I think, because you stand back from the edge like a grunt who learned the hard way. Hold the straps and let my riders do the flying, and the ground will never catch you like that again." },
      },
      again = {
        { id = "h_again", text = "Something else? The riders grow restless, like a herd before a storm." },
        { id = "h_again2", text = "The sky can wait a moment." },
      },
      choices = {
        { text = "How do the wind riders bear the sand?", next = "sand" },
        { text = "You share the courtyard with the elves' hippogryphs?", next = "cloud" },
        { text = "I'd like to meet your riders.", next = "riders", when = { class = { "HUNTER", "DRUID", "SHAMAN" } } },
        { text = "I need a flight.", next = "BUSINESS" },
        { text = "Where do your riders fly most often?", next = "routes" },
        { text = "How does a tauren end up in the desert?", next = "tauren" },
        { text = "Have you ever lost a rider to a storm?", next = "w9_lost" },
        { text = "Farewell, Runk.", next = "END" },
      },
    },

    w9_lost = {
      lines = { { id = "w9_lost_d", text = "One, my second season here, a young rider named Grey-Wing who flew for Gadgetzan an hour before the wind turned. The storm came off the Scarab Wall like a stampede, and we found the saddle two days later, and nothing else." } },
      choices = {
        { text = "What do you do differently now?", next = "w9_lost2" },
        { text = "That wasn't your fault, Runk.", next = "BACK", reply = "Perhaps not, but the sky was mine to read, and I read it wrong." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    w9_lost2 = {
      lines = { { id = "w9_lost2_d", text = "I watch the south sky before every flight, and if the horizon turns the colour of old hide, nobody leaves the Hold, not even for gold. The riders have learned to trust my nose, and I have learned that a grounded flight is better than an empty saddle." } },
      choices = {
        { text = "A wise rule.", next = "BACK" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    sand = {
      lines = { { id = "s_default", text = "Badly. When a storm comes off the Scarab Wall I ground them all and cover their eyes, and they hate me for an hour, and then they forgive me." } },
      choices = {
        { text = "Do they really forgive you?", next = "sand_forgive" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    sand_forgive = {
      lines = { { id = "sf_default", text = "They forgive me because I bring meat. It is the same with most creatures, and most people." } },
      choices = { { text = "Wise words.", next = "BACK", fx = { trait = { witty = 1 } } } },
    },
    cloud = {
      lines = { { id = "c_default", text = "Cloud Skydancer and I keep to our own corners, and our beasts keep to theirs. The Circle says this is neutral ground, so we are neutral, and we nod to each other in the mornings." } },
      choices = {
        { text = "Is that peace, or just politeness?", next = "cloud_stance" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    cloud_stance = {
      big = true,
      lines = { { id = "cs_default", text = "Out here, I am not sure there is a difference. The bugs do not care whose banner we fly, and the sand gets into everyone's eyes the same." } },
      choices = {
        { text = "Then the nod is worth keeping. Keep it.", next = "BACK", reply = "I will keep it, then, for as long as he keeps his, and the winds may sort out the rest when this war is done.", fx = { align = { order = 1 } } },
        { text = "A nod won't stop an elf's arrow later.", next = "BACK", reply = "Perhaps not, but I have lived long enough to know that a hand raised first is the one that starts the war, so I will nod and watch.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    riders = {
      lines = { { id = "r_default", text = "Slowly, with your palm open, and do not look them in the eye until they look at you first. There, that one likes you, the grey; she does not like many." } },
      choices = { { text = "Hello, grey one.", next = "BACK", fx = { affinity = 1 } } },
    },
    routes = {
      lines = { { id = "rt_default", text = "Gadgetzan, for supplies and for wounded who need goblin healers, and Mojache in Feralas, for the tauren who come down to fight with the Circle. Un'Goro Crater when someone wishes to go and be eaten by a larger beast." } },
      choices = {
        { text = "Do the riders fly over the Scarab Wall?", next = "routes2" },
        { text = "Gadgetzan's healers are goblins? That's a risk.", next = "BACK", reply = "They charge a great deal, and they keep you alive. Most of the wounded take that bargain." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    routes2 = {
      lines = { { id = "rt2_default", text = "Never over the wall, for they will not go near it, and I do not ask them twice. A beast knows where the ground is wrong. As for goblin healers, they charge a great deal and they keep you alive, which is the bargain most of us make with goblins." } },
      choices = {
        { text = "Then I'll trust the riders' judgment.", next = "routes3" },
        { text = "I had something else on my mind, Runk.", next = "BACK" },
      },
    },
    routes3 = {
      lines = { { id = "rt3_default", text = "That is wise. My riders have flown from Thunder Bluff to the Crossroads to this sand, and they have never once flown into trouble that was not already waiting there. Hold the straps, and they will bring you home." } },
      choices = { { text = "Hold the straps. Something else.", next = "BACK" } },
    },
    tauren = {
      lines = { { id = "tn_default", text = "Slowly, and unwillingly, as most do. The Circle asked Thunder Bluff for riders, and Cairne asked who among us would go, and I was too slow to step back. Huum and Bor Wildmane came too, and we sit together in the evenings and speak of grass." } },
      choices = {
        { text = "Do you regret it?", next = "tauren2" },
        { text = "Speaking of grass sounds like homesickness.", next = "tauren2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    tauren2 = {
      lines = { { id = "tn2_default", text = "I do not hide it. But the Earth Mother is here too, under all this sand, and she is troubled by what sleeps beneath the wall. Someone of the people should stand beside her while she is troubled, and it may as well be a slow one." } },
      choices = {
        { text = "I'm tauren. The plains will wait for us both.", next = "tauren3", when = { race = "Tauren" } },
        { text = "I'd like to talk about something else, then.", next = "BACK" },
      },
    },
    tauren3 = {
      lines = { { id = "tn3_default", text = "They will, and the grass will be sweeter for the waiting. When you go home, walk out onto the plains below the Bluff at dawn, and tell An'she that Runk remembers. That is all I ask." } },
      choices = { { text = "I will. Something else.", next = "BACK" } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "A tauren who learned the wind riders' ways in Thunder Bluff and was sent south because nobody else wanted the sand." } },
    advice = { { id = "tp_ad", text = "Never fly into a storm you can see. The ones you can't see are bad enough." } },
    silithid_hives = { { id = "tp_silithid_hives", text = "My wind riders won't fly near the hives, because the bugs throw sand and the sand gets in their eyes. They're smart beasts, smarter than me sometimes." } },
    cairne = { { id = "tp_cairne", text = "Cairne rode a kodo, not a wind rider, and I've always thought it a waste of a good chief. Imagine him in the air!" } },
    thrall = { { id = "tp_thrall", text = "The Warchief flew a wind rider once, they say, and didn't care for it. I don't hold it against him." } },
    gadgetzan = { { id = "tp_gadgetzan", text = "The flight to Gadgetzan is long and hot, and the wind riders hate the goblins' landing pads. I hate the goblins' prices, so we're even." } },
    _none = { { id = "tp_none", text = "Riders and wind are my whole knowledge, and the winds were my teachers. Ask someone else about the rest." } },
  },
}

P:NPC {
  key = "cloud_skydancer", id = TODO_NPC("Cloud Skydancer"), name = "Cloud Skydancer", title = "Hippogryph Master",
  bible = "bibles/hold_flight.md", role = "flightmaster", tier = "service",
  communities = { "cenarion_hold" }, temper = { "cheerful", "restless" }, values = { "loyal", "kind" },
  notices = { "race", "weary" },
  impression = {
    first = "He sings to his hippogryphs when the sand blows.",
    third = "{name} met Cloud Skydancer, the night elf hippogryph master at Cenarion Hold.",
  },

  greetings = {
    { id = "g_disp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "Ishnu-alah, friend! I'd been hoping it'd be you. Where to? The birds are as glad as I am." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Ishnu-alah. Where to? Quickly, please, the birds are restless and so am I." },
    { id = "g_default", text = "Where to, friend? Ishnu-alah; the birds are eager, and so am I, frankly." },
    { id = "g_back", when = { metBefore = true }, text = "Back so soon! The birds remember you, they're fluffing up." },
  },

  notice = {
    { id = "n_nelf", cat = "race", when = { race = "NightElf" },
      text = "Ishnu-alah! It's good to see a kaldorei face; the birds miss home too, I think." },
    { id = "n_weary", cat = "weary", when = { resSick = true },
      text = "You look worn thin, friend. Sit a moment before you fly, or you'll slide right off at the first turn." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Cloud Skydancer, and these are my hippogryphs, the finest in Silithus, which isn't saying much, since they're the only ones. They fly to Feathermoon, Gadgetzan and Un'Goro Crater, and they'd fly to Elune's moon itself if I asked." },
      },
      again = {
        { id = "h_again", text = "The birds are getting impatient, and so is the sun." },
        { id = "h_again2", text = "I can preen and listen at the same time." },
      },
      choices = {
        { text = "Your birds don't look happy in this desert.", next = "desert" },
        { text = "What do you think of the wind riders?", next = "runk" },
        { text = "Do you sing to them?", next = "sing", when = { class = { "DRUID", "PRIEST" } } },
        { text = "I need a flight.", next = "BUSINESS" },
        { text = "Feathermoon is a long flight from here.", next = "feathermoon" },
        { text = "Which of your hippogryphs is the bravest?", next = "bravest" },
        { text = "Do the Twilight cultists ever shoot at your birds?", next = "w9_twi" },
        { text = "Farewell, Cloud.", next = "END" },
      },
    },

    w9_twi = {
      lines = {
        { id = "w9_twi_d", text = "They did, once, from the ridge above their camp to the northwest, and my poor Thistle came home with a crossbow bolt through her tail feathers. Now every flight swings wide of the Twilight camps, which costs us a little time and saves us a great deal of grief." },
        { id = "w9_twi_v1", when = { class = "HUNTER" }, text = "A hunter would ask that! They did, from the ridge above their camp, and Thistle came home with a bolt through her tail feathers. You'd have found the shooter in an hour, I imagine, but I only had a bucket of salve and a very cross bird." },
      },
      choices = {
        { text = "Is Thistle all right now?", next = "w9_twi2" },
        { text = "The Circle should drive them out.", next = "BACK", reply = "Perhaps, but the Circle says it is watching them, and watching is all I have seen." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    w9_twi2 = {
      lines = { { id = "w9_twi2_d", text = "She's perfectly well, and very vain about the new feathers, which came in darker than the old ones. As for the cultists, the Circle says they're watching them, and I say a lot of watching is going on in Silithus and not much flying straight." } },
      choices = {
        { text = "Give Thistle my regards.", next = "BACK", reply = "I will! She'll pretend not to care, but she'll preen all evening." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    desert = {
      lines = { { id = "d_default", text = "Not well, the poor dears. Sand gets in their feathers and they spend half the night preening, and so do I, with a brush, until my arms ache." } },
      choices = {
        { text = "Couldn't you send them home?", next = "desert_home" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    desert_home = {
      lines = { { id = "dh_default", text = "The birds go where they're needed, and so do I. The Circle needs couriers, and the soldiers need a way home when they're hurt." } },
      choices = { { text = "That's devotion.", next = "BACK", fx = { affinity = 1 } } },
    },
    runk = {
      lines = { { id = "r_default", text = "Runk's a quiet sort, and his beasts are uglier than mine, though I'd never say it to his face. We nod in the mornings, and once he lent me a bucket, which out here is practically a treaty." } },
      choices = {
        { text = "I'm not sure the Horde can be trusted.", next = "runk_stance" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    runk_stance = {
      big = true,
      lines = { { id = "rs_default", text = "Runk can be trusted with a bucket, and I'll start there. Whatever happens beyond the Hold's walls, here we're both just keepers of tired animals." } },
      choices = {
        { text = "Start with a bucket, then. Trust grows.", next = "BACK", reply = "So the old trees grew, one ring at a time, and I am content to let this trust grow slowly under the same sun.", fx = { align = { light = 1 } } },
        { text = "Don't turn your back on him, all the same.", next = "BACK", reply = "I hear you, and I will keep one eye on him as he keeps one eye on me, which I suppose is its own kind of courtesy.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    sing = {
      lines = { { id = "s_default", text = "When the storms come, yes, an old Ashenvale lullaby my mother sang. The birds settle, and the soldiers pretend they aren't listening." } },
      choices = { { text = "Sing it for me sometime.", next = "BACK", fx = { affinity = 1 } } },
    },
    feathermoon = {
      lines = { { id = "fm_default", text = "Over the Feralas forests and out across the water to the island, and the birds love it, because the air turns wet and green halfway there. I go along now and then to stretch my own wings, so to speak, and Shandris's Sentinels are always glad of news from the desert." } },
      choices = {
        { text = "What news do you bring them?", next = "feathermoon2" },
        { text = "A little green would do anyone good out here.", next = "BACK", reply = "It does me good, and the birds better. They come back from Feathermoon singing." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    feathermoon2 = {
      lines = { { id = "fm2_default", text = "I tell them the hives are restless, that the Circle is worried, and that the Hold still stands. They want to know about the wall most of all, and I tell them what I see from the sky, which is mostly sand and the shapes moving in it at dusk." } },
      choices = {
        { text = "Shapes moving at dusk?", next = "feathermoon3" },
        { text = "Let me take this another way, Cloud.", next = "BACK" },
      },
    },
    feathermoon3 = {
      lines = { { id = "fm3_default", text = "Silithid, I hope, and only silithid. The birds don't like flying near the wall at dusk, and I've learned to trust them. If it's ever something bigger, you'll hear me shouting from here to Darnassus." } },
      choices = { { text = "Let's hope not. Something else.", next = "BACK" } },
    },
    bravest = {
      lines = { { id = "bv_default", text = "Oh, that's easy, it's the little brown one with the torn ear, Silverwind I call her, though she's not silver at all. She carried a wounded Sentinel out of Hive'Ashi with a stinger in her flank and never once dropped lower than the treetops, if Silithus had any trees." } },
      choices = {
        { text = "Is she healed now?", next = "bravest2" },
        { text = "She sounds braver than most soldiers.", next = "BACK", reply = "Braver than me, certainly, and she knows it." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    bravest2 = {
      lines = { { id = "bv2_default", text = "Mostly. The druids drew the venom out, and she flies as well as ever, though she won't go near the hives now, and I don't ask her to. Even the bravest are allowed to remember where they were hurt." } },
      choices = {
        { text = "I'm a night elf. Elune bless her for that flight.", next = "BACK", reply = "She'd like that, friend. Give her a scratch under the beak on your way out.", when = { race = "NightElf" } },
        { text = "Let me ask you about something else, then.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "A keeper of hippogryphs from Ashenvale, sent south with the Circle and the sand. I'd go back tomorrow, but the birds would miss the work." } },
    advice = { { id = "tp_ad", text = "Lean into the turns, not away. Every new flier leans away, and regrets it at the first gust." } },
    silithid_hives = { { id = "tp_silithid_hives", text = "The hives look like scabs from the air, ugly and swollen, and the hippogryphs won't go near them. I don't blame them." } },
    teldrassil = { { id = "tp_teldrassil", text = "My birds came from Teldrassil, and I sing them the songs of the high branches when the sand blows. It keeps them calm, and me too." } },
    elune = { { id = "tp_elune", text = "Elune watches over the flyers, my grandmother said, and I've never fallen, so she must. I'd like to keep it that way." } },
    gadgetzan = { { id = "tp_gadgetzan", text = "The goblins in Gadgetzan feed my hippogryphs dried fish, and the birds come home sick. I bring my own grain now." } },
    _none = { { id = "tp_none", text = "I only know the sky and the birds, friend, and neither the sky nor the moon is talking today." } },
  },
}
