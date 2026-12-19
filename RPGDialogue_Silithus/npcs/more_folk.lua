-- More of Silithus: the two faction runners at Cenarion Hold who send recruits to the war camps (Rifleman Torrig for
-- the Ironforge Brigade, Scout Bloodfist for the Orgrimmar Legion), and Ralo'shan the Eternal Watcher at Staghelm
-- Point. Voice: bibles/more_folk.md
local P = RPGDialogueAPI:Pack("rpgd.silithus")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Rifleman Torrig
---------------------------------------------------------------------------
P:NPC {
  key = "torrig", id = TODO_NPC("Rifleman Torrig"), name = "Rifleman Torrig",
  bible = "bibles/more_folk.md", role = "soldier", tier = "quest",
  communities = { "cenarion_hold", "ironforge_brigade" }, temper = { "dry", "gruff" }, values = { "duty", "loyal" },
  notices = { "race", "soldier" },
  impression = {
    first = "His encouragement is counting the good soldiers the desert has eaten.",
    third = "{name} met Rifleman Torrig, the dwarf who sends Alliance recruits from Cenarion Hold to the Ironforge Brigade's camp.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "There ye are, an' still in one piece! Ye've the makin's o' a proper soldier, an' I'm glad tae see ye back." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Still hangin' about? The marshal's camp hasnae moved, an' I'm in no mood tae chat." },
    { id = "g_default", when = { ["not"] = { questDone = TODO_QUEST("Report to Marshal Bluewall") } }, text = "Are ye Marshal Bluewall's new recruits? Of course ye are, so what are ye waiting for?" },
    { id = "g_back", when = { ["not"] = { questDone = TODO_QUEST("Report to Marshal Bluewall") }, metBefore = true }, text = "Still here? The marshal's camp hasn't moved, and it won't come to you." },
    { id = "g_active", when = { questActive = TODO_QUEST("Report to Marshal Bluewall") }, text = "Go on, then, down past the hives to the camp, and don't dry out on the way." },
    { id = "g_done", when = { questDone = TODO_QUEST("Report to Marshal Bluewall") }, text = "Ye made it to the marshal and back, did ye? Ye're tougher than ye look, and I mean that kindly." },
  },
  notice = {
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "A dwarf! Good, at least ye'll not complain about the heat, being used to a forge. Well, ye'll complain less, anyway." },
    { id = "n_soldier", cat = "soldier", when = { class = "WARRIOR", faction = "Alliance" },
      text = "Ye've a soldier's shoulders. The marshal will be glad of ye, and the sand will be glad of yer boots." },
  },
  start = "hello",
  nodes = {
    tg_rifle = {
      lines = {
        { id = "tg_rifle_d", narr = "He lifts the rifle and blows down the barrel out of long habit.", text = "Badly, like everything else here. The sand gets in the lock, and the powder cakes in the heat, and a dwarf who fires a fouled rifle at a silithid is a dwarf who learns to fight with the stock. I strip her down every night, whether she needs it or no, and she's never once thanked me for it." },
      },
      choices = {
        { text = "Has it ever failed you out there?", next = "tg_jam" },
        { text = "Does the Brigade keep a gunsmith in camp?", next = "tg_smith" },
        { text = "Clean it every night by the book. Discipline keeps you alive.", next = "tg_drill", fx = { align = { order = 1 } } },
        { text = "Clean it when it jams. Sleep's worth more in this heat.", next = "tg_sleep", fx = { align = { order = -1 } } },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    tg_jam = {
      lines = { { id = "tg_jam_d", text = "Once, out by Hive'Zora, with a silithid the size of a cart coming at me and nothing but a click when I pulled. I hit it with the butt until a lad from Stormwind put a sword through it, and I've stripped her every night since, and I bought that lad an ale every night for a month." } },
      choices = {
        { text = "The lad earned every one of those ales.", next = "BACK", reply = "Aye, and he drank 'em all, the greedy wee hero.", fx = { affinity = 1 } },
        { text = "Tell me about something else.", next = "BACK" },
      },
    },
    tg_smith = {
      lines = { { id = "tg_smith_d", text = "Janela keeps the blades, and she'll look at a rifle if ye bring her an ale, but she's an axe-dwarf at heart and holds a gun like it might bite her. So the riflemen mend their own, and we trade springs and screws round the fire like old wives trading recipes." } },
      choices = {
        { text = "Recipes with more gunpowder, I hope.", next = "BACK", reply = "Ha! Every one of 'em, and most with a pinch too much." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    tg_drill = {
      lines = { { id = "tg_drill_d", text = "My old sergeant in Ironforge drilled that very thing into me, and he'd be proud to hear ye say it. Strip, brush, oil and put her back together, in the same order every night, so yer hands can do it in the dark with a bug screaming at ye. Ye'd make a fine rifleman, I think." } },
      choices = {
        { text = "Coming from you, that's high praise.", next = "BACK", reply = "It is. Don't let it go to yer head; the sun's already in there.", fx = { affinity = 1 } },
        { text = "Let's speak of something else.", next = "BACK" },
      },
    },
    tg_sleep = {
      lines = { { id = "tg_sleep_d", text = "Ye've never heard a rifle click when it should have roared, have ye? Sleep's precious, I'll grant ye, and I'd trade a week's pay for a cool night of it, but I'd sooner be tired and alive. Clean yer weapon, recruit, and sleep when the war's done." } },
      choices = {
        { text = "Maybe a short nap in between.", next = "BACK", reply = "In the shade, aye, if Bloodfist leaves me any." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Rifleman Torrig, Ironforge Brigade. I stand here in the shade, such as it is, and send good soldiers out into the desert to die, and aren't ye excited to join them?" },
        { id = "h_done", tags = { "news" }, when = { questDone = TODO_QUEST("Report to Marshal Bluewall") },
          text = "The marshal says ye've been carrying silithyst for the Brigade. Good, because the Horde's been carrying it for a season longer than we have, and we need every pair of arms." },
        { id = "h_horde", when = { faction = "Horde" },
          text = "Horde. This is the Circle's ground, so I'll keep my rifle on my shoulder, but I'll not pretend I'm pleased to see ye." },
      },
      again = {
        { id = "h_again", text = "I've recruits to count, when they come." },
        { id = "h_again2", text = "Be quick about it; the shade's moving." },
      },
      choices = {
        { text = "Where do I find Marshal Bluewall?", next = "camp", when = { faction = "Alliance" } },
        { text = "Is it true the Brigade came for the crystals?", next = "why" },
        { text = "How do you keep the sand out of that rifle?", next = "tg_rifle" },
        { text = "How many recruits actually come back?", next = "back" },
        { text = "You make the desert sound like a grave.", next = "grave" },
        { text = "How do ye bear the heat, rifleman?", next = "heat" },
        { text = "What's the Brigade's camp like?", next = "brigade" },
        { text = "That orc across the yard does your job for the Horde.", next = "w9_orc" },
        { text = "I'll be off.", next = "END" },
      },
    },

    w9_orc = {
      lines = {
        { id = "w9_orc_d", text = "Scout Bloodfist, aye, and he does it well, which is the worst thing I can say about him. Every morning we take the same patch of shade from opposite ends, and every morning one of us has to move first when the sun comes round." },
        { id = "w9_orc_v1", when = { faction = "Horde" }, text = "Bloodfist's yer lot's man, aye, and I'll not pretend he's bad at it. We share the one patch o' shade from opposite ends, and every morning one of us has to give ground when the sun swings round, which is as close as we come to a war in here." },
      },
      choices = {
        { text = "Who usually moves first?", next = "w9_orc2" },
        { text = "You almost sound like you respect him.", next = "BACK", reply = "Respect's a strong word for an orc. Call it a grudging acquaintance." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    w9_orc2 = {
      lines = { { id = "w9_orc2_d", text = "He does, three days in four, and I've never asked why, because I suspect it's manners and I'd hate to owe an orc manners. The druids say the Hold is neutral ground, and I've come to think that means two old soldiers too stubborn to admit they're tired." } },
      choices = {
        { text = "Stand your ground, then. Give him nothing.", next = "BACK", fx = { align = { honor = -1 } }, reply = "Ha! That's the Brigade spirit, though me knees disagree with it." },
        { text = "Move first tomorrow. Return the courtesy.", next = "BACK", fx = { align = { honor = 1 } }, reply = "Hmph. Maybe I will, and maybe I'll watch his face when I do." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    camp = {
      lines = { { id = "ca_default", text = "Out near Hive'Zora, where the bugs are thickest and the marshal is crossest. Look for the Brigade's banners, and if ye find yerself walking into a great nest of bugs instead, ye've gone too far." } },
      choices = {
        { text = "I'll go now.", next = "END" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    why = {
      lines = { { id = "wh_default", text = "Silithyst, the crystals in the sand. The Horde started gathering it a good while before Ironforge noticed, and now we're running to catch up, and every crystal we bring in is one they don't." } },
      choices = {
        { text = "What's silithyst actually for?", next = "silithyst" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    silithyst = {
      big = true,
      lines = { { id = "si_default", text = "Ask the marshal, or better, ask someone clever, because I'm only a rifleman. All I know is the Horde wants it, and that's reason enough for Ironforge to want it more." } },
      choices = {
        { text = "If the Horde wants it, we take it first. Simple as that.", next = "BACK", reply = "Aye, take it first, an' the marshal will tell ye the same, only louder.", fx = { align = { order = 1 } } },
        { text = "Fighting over a thing nobody understands sounds daft.", next = "BACK", reply = "Daft it may be, but it's orders, and I'll leave the thinking to the generals. Ye might want to keep that opinion off Bluewall's ears.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    back = {
      lines = { { id = "ba_default", text = "Most of them, if I'm honest, though ye'd not know it from the way I talk. The sun gets more of them than the Horde does, and the bugs get more than both." } },
      choices = {
        { text = "Then why frighten them?", next = "frighten" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    frighten = {
      lines = { { id = "fr_default", text = "Call me a grim old fool; I'd rather that than bury a cheerful recruit who died of thirst on the road. A frightened recruit carries water, and a brave one doesn't." } },
      choices = {
        { text = "That's kinder than it sounds.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    grave = {
      lines = { { id = "gr_default", text = "Aye, well, it's buried a few kingdoms already, from what the Circle says. I'm a dwarf, so I'm fond of things underground, but I'd sooner they were ale cellars than whatever's under these dunes." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    heat = {
      lines = { { id = "ht_default", text = "Badly, and I'll thank ye not to tell the marshal. A dwarf's built for a cold mountain and a warm tunnel, not for standing in a furnace with a rifle that gets too hot to hold by noon. I wet my beard every hour and pretend it's Dun Morogh snow." } },
      choices = {
        { text = "Does it work?", next = "heat2" },
        { text = "Ironforge must miss its riflemen.", next = "BACK", reply = "Ironforge misses its beer more, I'd wager, and I'm no exception." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    heat2 = {
      lines = { { id = "ht2_default", text = "Not in the least, but it gives a dwarf something to do with his hands besides fanning himself like a noble lady. The Circle's druids walk about in this as if it were a spring morning, and I've half a mind to ask them their secret." } },
      choices = {
        { text = "I'm a dwarf. I'll wet my beard too.", next = "BACK", reply = "Ha! Then we'll be the two soggiest beards in Silithus, and proud of it.", when = { race = "Dwarf" } },
        { text = "Can we turn to something else, Torrig?", next = "BACK" },
      },
    },
    brigade = {
      lines = { { id = "bg_default", text = "Tents, sand, and the marshal shouting, mostly. Captain Blackanvil runs the soldiers on field duty, and Janela Stouthammer keeps the blades sharp, and the rest of us carry crystals and watch the Horde watching us from their own camp across the dunes." } },
      choices = {
        { text = "Do the two camps ever come to blows?", next = "brigade2" },
        { text = "It sounds a cheerless posting.", next = "BACK", reply = "Cheerless, aye, but it's dry, which is more than Dun Morogh can say." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    brigade2 = {
      lines = { { id = "bg2_default", text = "Out on the sands, aye, over a crystal now and then, and nobody writes it down. In the Hold, the Circle won't have it, so we glare at the orcs over our ale and they glare back over theirs. It's cheerless, but it's dry, which out here counts as a luxury." } },
      choices = { { text = "Dry is something. Something else.", next = "BACK" } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "Rifleman, Ironforge Brigade, and too long in the sun. That's all ye need to know." } },
    advice = { { id = "tp_ad", text = "Carry twice the water ye think ye need. Then a bit more." } },
    _none = { { id = "tp_none", text = "I've no idea, and it's too hot to guess, so ye'd best ask the marshal." } },
  },
}

---------------------------------------------------------------------------
-- Scout Bloodfist
---------------------------------------------------------------------------
P:NPC {
  key = "bloodfist", id = TODO_NPC("Scout Bloodfist"), name = "Scout Bloodfist",
  bible = "bibles/more_folk.md", role = "soldier", tier = "quest",
  communities = { "cenarion_hold", "orgrimmar_legion" }, temper = { "blunt", "fierce" }, values = { "duty", "proud" },
  notices = { "race", "soldier" },
  impression = {
    first = "He doesn't waste words, and he doesn't waste water either.",
    third = "{name} met Scout Bloodfist, the orc who sends Horde recruits from Cenarion Hold to the Orgrimmar Legion's camp.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return, and Kirika will be glad. Lok'tar, warrior; you carry well and you fight better." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You are still here. The general does not wait, grunt, and neither do I." },
    { id = "g_default", text = "You are here for the Legion? Good. General Kirika needs blades and backs, and you look like you have both." },
    { id = "g_back", when = { ["not"] = { questDone = TODO_QUEST("Report to General Kirika") }, metBefore = true }, text = "You are still at the Hold. The general does not wait, grunt." },
    { id = "g_active", when = { questActive = TODO_QUEST("Report to General Kirika") }, text = "South to the Legion's camp by Hive'Regal. Do not stop to look at the bugs; they will look back." },
    { id = "g_done", when = { questDone = TODO_QUEST("Report to General Kirika") }, text = "Kirika says you carry well and fight better. Lok'tar, warrior." },
  },
  notice = {
    { id = "n_orc", cat = "race", when = { race = "Orc" },
      text = "One of the clans! Good, the desert will not frighten you after the camps. Nothing out there is worse than that." },
    { id = "n_soldier", cat = "soldier", when = { class = "WARRIOR", faction = "Horde" },
      text = "You carry that axe like you've used it. Kirika will put you where the fighting is, so keep your axe sharp and your waterskin full." },
  },
  start = "hello",
  nodes = {
    bw_water = {
      lines = {
        { id = "bw_water_d", narr = "He taps the two waterskins at his hip.", text = "Cenarion Hold has a well, and the druids guard it like gold. Out on the sands there is nothing, so I carry two skins and drink from one, and the second is for the day the first runs dry. I have found dwarves on the dunes who did not carry a second." },
      },
      choices = {
        { text = "Are there springs out there that only scouts know?", next = "bw_spring" },
        { text = "How do you make one skin last?", next = "bw_ration" },
        { text = "Water for a dying soldier, whatever his banner.", next = "bw_give", fx = { align = { light = 1 } } },
        { text = "Your water is for the Horde, not for dwarves.", next = "bw_keep", fx = { align = { light = -1 } } },
        { text = "Let me ask about something else, scout.", next = "BACK" },
      },
    },
    bw_spring = {
      lines = { { id = "bw_spring_d", text = "One, under the rocks at the edge of the Crystal Vale, where the water comes up slow and bitter. I will not tell you more, because if every grunt knows, the bugs will learn it from the noise. A scout's secret is the only thing in Silithus that stays cool." } },
      choices = {
        { text = "Then I won't ask where.", next = "BACK", reply = "Good. You learn faster than most.", fx = { affinity = 1 } },
        { text = "I have another question.", next = "BACK" },
      },
    },
    bw_ration = {
      lines = { { id = "bw_ration_d", text = "You drink at dawn and at dusk, a mouthful each, and never in the sun, because the sun steals it back through your skin. Durotar taught me that before Silithus did, in the first dry year after we came across the sea." } },
      choices = {
        { text = "A mouthful at dawn and one at dusk. I'll remember.", next = "BACK", reply = "Remember it before you need it, not after." },
        { text = "Let's speak of something else.", next = "BACK" },
      },
    },
    bw_give = {
      lines = { { id = "bw_give_d", text = "So I did, once, for a dwarf with a split lip and a broken leg on the road to Hive'Zora. He took it, and he cursed me while he drank, and he lived. Torrig does not know it was me, and you will not tell him, because I do not want a dwarf's thanks." } },
      choices = {
        { text = "Your secret is safe with me.", next = "BACK", reply = "It had better be. Lok'tar.", fx = { affinity = 1 } },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    bw_keep = {
      lines = { { id = "bw_keep_d", text = "Some in the Legion say the same, and in a hard season I would not blame them. But a dead dwarf on the sand draws the bugs, and bugs that feed come back hungrier, so even a cold heart finds a reason to share a mouthful. Still, the Horde drinks first." } },
      choices = {
        { text = "The Horde drinks first. Agreed.", next = "BACK", reply = "We understand each other." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Scout Bloodfist, Orgrimmar Legion. I scout the sands for the general and send her what fighters come through the Hold, and lately the fighters are fewer than the sand." },
        { id = "h_done", tags = { "news" }, when = { questDone = TODO_QUEST("Report to General Kirika") },
          text = "You have been to the general and gathered for the Legion. Good, because the dwarves are finally waking up, and we need to keep our lead." },
        { id = "h_alliance", when = { faction = "Alliance" },
          text = "Alliance. This is the Circle's ground, and I will honour that, but do not mistake my patience for friendship." },
      },
      again = {
        { id = "h_again", text = "My ears are on you, and my eyes are on the dunes." },
        { id = "h_again2", text = "What more, grunt? Say it fast, because the dunes shift while we talk." },
      },
      choices = {
        { text = "Where is General Kirika's camp?", next = "camp", when = { faction = "Horde" } },
        { text = "What does the Legion want in this desert?", next = "why" },
        { text = "Where do you find water in this desert?", next = "bw_water" },
        { text = "What have you seen out on the sands?", next = "seen" },
        { text = "The Alliance is gathering too, now.", next = "rivals" },
        { text = "How do you scout in open sand with no cover?", next = "scout" },
        { text = "General Kirika. What kind of leader is she?", next = "kirika" },
        { text = "The dwarf across the yard watches you all day.", next = "w9_dwarf" },
        { text = "Lok'tar.", next = "END" },
      },
    },

    w9_dwarf = {
      lines = { { id = "w9_dwarf_d", text = "Torrig, the rifleman. He watches me and I watch him, and between us nothing at the Hold goes unwatched, which the druids should thank us for. He talks too much, as dwarves do, but he has never once pointed that rifle my way." } },
      choices = {
        { text = "Would you fight him, if the truce broke?", next = "w9_dwarf2" },
        { text = "You two are more alike than you'd admit.", next = "w9_dwarf2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    w9_dwarf2 = {
      lines = { { id = "w9_dwarf2_d", text = "If the truce broke, he would fight me, alike or not, and one of us would die in the shade we argue over every morning. I would rather the bugs kill us both on the same day, because then neither of us has to win." } },
      choices = {
        { text = "That's a grim kind of friendship.", next = "BACK", reply = "The only kind this desert allows." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    camp = {
      lines = { { id = "ca_default", text = "South, near Hive'Regal, where the sand turns red. Follow the road and look for our banners, and if the bugs start chasing you, run toward the banners, not away from them." } },
      choices = {
        { text = "I go now.", next = "END" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    why = {
      lines = { { id = "wh_default", text = "Silithyst, the crystals in the sand. Orgrimmar wants it gathered, and the Legion gathers it. I do not ask why the Warchief wants a thing; I ask where it is and how many enemies stand around it." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    seen = {
      lines = { { id = "se_default", text = "Bugs the size of kodo, cultists in robes who think the sand loves them, and dwarves who march too loudly. The hives are the worst, because they hum at night, and the hum gets into your bones." } },
      choices = {
        { text = "The cultists. Who are they?", next = "cult" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    cult = {
      lines = { { id = "cu_default", text = "Twilight's Hammer, the Circle calls them. They wear robes and talk of an end to the world, and they fight like fools. I kill them when they cross my path, and they cross it often." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    rivals = {
      big = true,
      lines = { { id = "ri_default", text = "Believe me, I have watched their camp grow by Hive'Zora, and I tell Kirika every new tent. They are late, but they are many, and dwarves do not stop once they start." } },
      choices = {
        { text = "Then we strike their gatherers before they catch up.", next = "BACK", reply = "Ha! Kirika will like you. But we strike in the open, where the Circle cannot say we broke their peace.", fx = { align = { honor = -1 } } },
        { text = "We beat them by gathering more, not by ambush.", next = "BACK", reply = "Honourable, and the Circle would agree. Gather fast, then, and let the dwarves eat our dust.", fx = { align = { honor = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    scout = {
      lines = { { id = "sc_default", text = "At night, low, and slow. The bugs hunt by the sound of footsteps in the sand, so I walk on the rocks when I can and lie still when I can't. A scout who runs in Silithus is a scout the hive finds by morning." } },
      choices = {
        { text = "What do you watch for, out there?", next = "scout2" },
        { text = "Lying still among silithid takes nerve.", next = "BACK", reply = "It takes stillness. Nerve is what gets a scout killed out there." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    scout2 = {
      lines = { { id = "sc2_default", text = "The cult's camps, which move, and the hives, which grow, and the dwarves, who march to the crystals like they own the sand. Last week I counted a new tent at the Twilight's camp to the north, and new robes going in and out of it." } },
      choices = {
        { text = "Does Kirika know?", next = "scout3" },
        { text = "Let me take this another way, Bloodfist.", next = "BACK" },
      },
    },
    scout3 = {
      lines = { { id = "sc3_default", text = "She knows, and so do the druids, because I told both. Kirika wants the silithyst first and the cult second, and the Circle wants it the other way round. I scout for both of them and let them argue about it over the map." } },
      choices = { { text = "Wise of you. Something else.", next = "BACK" } },
    },
    kirika = {
      lines = { { id = "kr_default", text = "Hard and fair. She does not waste words or grunts, and she remembers the name of every warrior she sends out who does not come back. The dwarves fear her, and that is how it should be." } },
      choices = {
        { text = "Do the grunts love her?", next = "kirika2" },
        { text = "Fear is a poor thing to build a peace on.", next = "BACK", reply = "This is not a peace, only a truce, and fear keeps a truce well enough." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    kirika2 = {
      lines = { { id = "kr2_default", text = "They follow her, which is better. Love is for a chieftain in Orgrimmar who sends you gifts. In Silithus you want a general who will stand in the sand next to you, and Kirika stands there every day, in the worst of the heat." } },
      choices = {
        { text = "I'm an orc. I'd follow a general like that.", next = "BACK", reply = "Go to her camp and prove it. Lok'tar, warrior.", when = { race = "Orc" } },
        { text = "I have another question for you, then.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I have scouted for the Horde since Thrall freed us from the camps, and that is all you need to know." } },
    advice = { { id = "tp_ad", text = "Move at dawn and dusk. The sun kills more fools than the bugs do." } },
    _none = { { id = "tp_none", text = "I do not know that. I know the sands, and who walks them." } },
  },
}

---------------------------------------------------------------------------
-- Ralo'shan the Eternal Watcher
---------------------------------------------------------------------------
P:NPC {
  key = "raloshan", id = TODO_NPC("Ralo'shan the Eternal Watcher"), name = "Ralo'shan the Eternal Watcher",
  bible = "bibles/more_folk.md", role = "soldier", tier = "quest",
  communities = { "silithus_wilds" }, temper = { "grave", "calm" }, values = { "duty", "wise" },
  notices = { "race", "priest" , "class" },
  impression = {
    first = "She has been slain a hundred times and always wakes here.",
    third = "{name} met Ralo'shan the Eternal Watcher, the night elf bound to Staghelm Point.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return to this place, friend, and an old watcher finds he is glad of your company. Sit, if you would." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Again you come. I have watched this place for nearly a thousand years, and I am watching you too." },
    { id = "g_default", text = "It was here, nearly a thousand years past, that the Qiraji began their march. I remember it, and I am still here." },
    { id = "g_back", when = { metBefore = true }, text = "You return to this place. Few do, unless they are bound to it, as I am." },
  },
  notice = {
    { id = "n_nelf", cat = "race", when = { race = "NightElf" },
      text = "Ishnu-alah, child of the kaldorei. You will know the name Staghelm, and perhaps the name of the young one who fell before the Wall." },
    { id = "n_priest", cat = "priest", when = { class = "PRIEST" },
      text = "You tend the dead and the dying, I think. Then perhaps you understand a little of what it is to be denied rest." },
    { id = "n_b1", cat = "class", when = { class = "DRUID" },
      text = "A druid. It was your order's elders who raised the Wall, and it was their grief I watched from this very sand." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "I am Ralo'shan, and I watch. Thousands died in this desert during the war, most of them here in the first days of the invasion, and I am one of the few who remain, chained to the past and the present both." },
        { id = "h_tauren", when = { race = "Tauren" },
          text = "A child of the Earth Mother. Your people did not walk this land when the swarm came, but the land remembers, and so do I." },
      },
      again = {
        { id = "h_again", text = "Time is all I have, mortal." },
        { id = "h_again2", text = "The sand listens, and so do I." },
        { id = "h_again_b1", text = "Once more, if you wish. I have answered the wind for a thousand years, and it asks less well than you." },
      },
      choices = {
        { text = "Chained? How do you know?", next = "chained" },
        { text = "Tell me of the war.", next = "war" },
        { text = "Why do you stay here?", next = "stay" },
        { text = "Are you more ghost than sentinel now, Ralo'shan?", next = "ghost" },
        { text = "These ruins were a kaldorei post once.", next = "post" },
        { text = "Tell me of Staghelm's son.", next = "valstann", when = { race = "NightElf" } },
        { text = "What did the druids call upon in that war?", next = "dragons", when = { class = "DRUID" } },
        { text = "Rest well, watcher.", next = "END" },
      },
    },
    chained = {
      lines = { { id = "ch_default", text = "I have been slain a hundred times, and I always wake here, alive. Some say I am cursed, and others say otherwise." } },
      choices = {
        { text = "What do the others say?", next = "blessed" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    blessed = {
      lines = { { id = "bl_default", text = "They say I am blessed, a herald kept here to see a new age arrive. I do not know which of them is right, and I have stopped asking." } },
      choices = {
        { text = "And what do you say?", next = "stir" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    stir = {
      big = true,
      lines = { { id = "st_default", text = "I say that ancient forces stir, forces unseen for thousands of years, and that the world feels it. Even the Dream is troubled, and its nightmares seep into waking hours. Whether I am cursed or blessed, I am here to watch it come." } },
      choices = {
        { text = "Then we stand against it, whatever it is.", next = "BACK", reply = "Brave words. Many spoke them here a thousand years ago, and some of them meant it. I hope you are among those.", fx = { align = { light = 1 } } },
        { text = "Some things are too old to fight. Better to survive them.", next = "BACK", reply = "Perhaps. I have survived a hundred deaths, and I cannot tell you it is better. It is only longer.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    war = {
      lines = { { id = "wa_default", text = "The swarm came out of the south like a sandstorm with teeth. The Sentinels held where they could, and the druids called upon powers no one has dared since, and at the end the Bronze Flight and its kin bound the swarm behind the Wall." } },
      choices = {
        { text = "And the Wall still holds?", next = "wall" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    wall = {
      lines = { { id = "wl_default", text = "It holds. The Circle watches it from the Hold, and I watch from here, and the sand watches us all. Do not go near it lightly, young one." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    stay = {
      lines = { { id = "sa_default", text = "I do not know why I must remain, only that I must. When I have tried to walk away, the desert brings me back, and so I have stopped trying." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    ghost = {
      lines = { { id = "gh_default", text = "Perhaps I am both. A ghost would not feel the sun, and I feel it every day, so I suppose I am still a sentinel, for all the good it does me." } },
      choices = {
        { text = "It does good. Someone must remember.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    post = {
      lines = {
        { id = "b_post_default", text = "Southwind Village stood where you see broken stone, and it was a living place, with lamps and children and a moonwell. The swarm took it in a night, and I have listened to the silence there ever since." },
      },
      choices = {
        { text = "Did anyone escape that night?", next = "post_escape" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    post_escape = {
      lines = {
        { id = "b_post_escape_default", text = "A few, who ran north while the Sentinels held the paths. I was among those who held, and so I can tell you who lived only by counting the ones I did not see fall." },
      },
      choices = {
        { text = "You bought their lives with your own.", next = "post_bought" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    post_bought = {
      lines = {
        { id = "b_post_bought_default", text = "So I believed as the sand closed over me. Then I woke, and the village was gone, and I have never learned whether the bargain was honoured or merely forgotten." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    valstann = {
      lines = {
        { id = "b_valstann_default", text = "Valstann Staghelm was brave and young, and he begged his father to let him hold Southwind. The Qiraji took him alive, and they brought him before our lines so that the Archdruid might watch what they did." },
      },
      choices = {
        { text = "I'm sorry. No father should see that.", next = "valstann_after" },
        { text = "That is why Staghelm is as he is.", next = "valstann_after" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    valstann_after = {
      lines = {
        { id = "b_valstann_after_default", text = "Fandral was a different elf after that day. He shattered the Scepter of the Shifting Sands in his rage and walked away from all who had fought beside him, and I do not think he has ever walked back." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    dragons = {
      lines = {
        { id = "b_dragons_default", text = "They called upon the dragons, child, when every other hope had failed. The bronze flight came, and then the others, and the sky burned for days above the gates of Ahn'Qiraj." },
      },
      choices = {
        { text = "And then the Wall was raised.", next = "dragons_wall" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    dragons_wall = {
      lines = {
        { id = "b_dragons_wall_default", text = "With roots and stone and the power of the Aspects' children, some of whom never came out from behind it. The Scarab Wall is a wound sewn shut, {class}, and it has never been a victory." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I was a sentinel when the swarm came. I am a sentinel still, though no one has relieved me in a thousand years." } },
    advice = { { id = "tp_ad", text = "Remember the dead of this place. They held so that you could live." } },
    ahn_qiraj = { { id = "tp_b_ahn_qiraj", text = "The city lies beyond the Wall, and what dwells in it has had a thousand years to mend. I feel it at night, like a pulse under the sand." } },
    southwind = { { id = "tp_b_southwind", text = "It was my post and my home. Now the silithid crawl over its stones, and the spirits of those who fell there know no more rest than I do." } },
    bronze_dragonflight = { { id = "tp_b_bronze_dragonflight", text = "Anachronos led them when the kaldorei begged for aid. I saw him once, against the sun, and I have not forgotten the size of his shadow." } },
    _none = { { id = "tp_none", text = "I have not watched that. I watch this place, and nothing else." } },
  },
}

---------------------------------------------------------------------------
-- Garon Hutchins (Cenarion Hold, general goods)
---------------------------------------------------------------------------
P:NPC {
  key = "garon", id = TODO_NPC("Garon Hutchins"), name = "Garon Hutchins", title = "General Goods",
  bible = "bibles/more_folk.md", role = "vendor", tier = "service",
  communities = { "cenarion_hold" }, temper = { "plain", "tired" }, values = { "practical", "kind" },
  notices = { "weary", "race", "purse" },
  impression = {
    first = "Garon Hutchins sells rope, waterskins and other plain necessities at Cenarion Hold, and looks as though he has not been properly cool in a year. He is glad of any trade and any conversation.",
    third = "{name} met Garon Hutchins, the general goods merchant of Cenarion Hold.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Come in, friend, come in. I've a clean waterskin set aside for you, one the sand hasn't got into yet." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Waterskins, rope, lamp oil. All of it has sand in it, and that's the end of what I've got to say." },
    { id = "g_default", text = "Come in out of the wind, friend. I've waterskins, rope and lamp oil, and all of it has sand in it, same as everything else here." },
    { id = "g_2", when = { metBefore = true }, text = "Back in one piece, I see. Folk who go out toward the hives don't always return, so I notice the ones who do." },
  },
  notice = {
    { id = "n_1", cat = "weary", when = { durability = { max = 0.35 } },
      text = "You've been out by the hives, by the look of that gear. Sit a minute and drink something, because the desert will still be there when you've finished." },
    { id = "n_2", cat = "race", when = { race = "Human" },
      text = "Another human, all the way out here! Where are you from, then? I don't hear a voice from home once in a month." },
    { id = "n_3", cat = "purse", when = { money = { max = 1500 } },
      text = "You're short of coin, I'd say, and I know that look. Buy the waterskin first and leave the rest, because the rest can wait." },
  },
  start = "hello",
  nodes = {
    x8_storm = {
      lines = {
        { id = "x8_storm_1", text = "Badly, friend, with the shutters nailed and a wet cloth over my face, waiting for it to blow itself out. A big storm comes up from the south without much warning, and afterwards I spend a day digging the sand out of every crate, sack and boot in the shop." },
      },
      choices = {
        { text = "Do the storms come often?", next = "x8_storm2" },
        { text = "Digging out the shop sounds like a full day's work.", next = "x8_storm2" },
        { text = "Stay sheltered, Garon. I'll ask something else.", next = "BACK" },
      },
    },
    x8_storm2 = {
      lines = {
        { id = "x8_storm2_1", text = "Every week or two in the hot season. The druids say the storms come off the walls of Ahn'Qiraj, which sounds like a story to me, but I'll admit I've never once seen one blow toward the walls, only away from them." },
      },
      choices = {
        { text = "I'll watch the southern sky.", next = "BACK", reply = "Do, and buy a cloth for your face before you go. I sell good ones." },
      },
    },
    x8_buy = {
      lines = {
        { id = "x8_buy_1", text = "The dwarves buy more, and the orcs pay faster, and I'll not say which I prefer, because I sell to both and I mean to keep doing it. The Circle asked for neutral merchants, and neutral means my rope ties a Horde pack as well as an Alliance one." },
        { id = "x8_buy_2", when = { faction = "Horde" }, text = "The dwarves buy more, friend, but your Legion pays faster and argues less, and I'll leave it at that. The Circle asked for neutral merchants, and neutral means my rope ties a Horde pack the same as an Alliance one." },
      },
      choices = {
        { text = "Doesn't that ever cause trouble?", next = "x8_buy2" },
        { text = "Neutral trade in a war zone takes a steady nerve.", next = "BACK", reply = "A steady nerve and a short memory, friend. I forget who bought what by supper." },
      },
    },
    x8_buy2 = {
      lines = {
        { id = "x8_buy2_1", text = "Once, when a dwarf and an orc reached for the last waterskin at the same moment. I sold them each half, cut down the middle, and they both stormed out without paying, so I lost a skin, but I kept the shop." },
      },
      choices = {
        { text = "A fair price for peace.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "hello_default", key = true, text = "Garon Hutchins, general goods. I'm no druid and no soldier, friend, only a shopkeeper who followed the work, and the work turned out to be at the far end of the world." },
        { id = "hello_2", when = { faction = "Horde" }, text = "The Circle says that I serve all comers, and I've no quarrel with that. Your coin's as good as anyone's, and the bugs don't care which banner you were born under." },
      },
      again = {
        { id = "hello_again1", text = "Trade's slow until the patrol comes in. Can I do something more for you?" },
        { id = "hello_again2", text = "Stay and talk, friend. I'm glad of the company." },
        { id = "hello_again3", text = "It keeps my mind off the heat, so talk away." },
      },
      choices = {
        { text = "Let me see your goods.", next = "BUSINESS" },
        { text = "What brings a shopkeeper to Silithus?", next = "why" },
        { text = "What do people forget to pack for the desert?", next = "forget" },
        { text = "You're profiting from a war, in the end.", next = "profit" },
        { text = "Do you miss the eastern kingdoms?", next = "home", when = { race = "Human" } },
        { text = "Does anything out here sell well back east?", next = "sell", when = { profession = { "Skinning", "Mining", "Herbalism" } } },
        { text = "The cultists must need rope and lamp oil too.", next = "w9_cult" },
        { text = "How do you weather the sandstorms out here?", next = "x8_storm" },
        { text = "Who buys more from you, the Brigade or the Legion?", next = "x8_buy" },
        { text = "Keep well, Garon.", next = "END" },
      },
    },

    w9_cult = {
      lines = { { id = "w9_cult_d", text = "One came in once, a pale man with good manners and a robe he'd tried to hide under a traveller's cloak. He wanted lamp oil, a great deal of it, and he paid in old Lordaeron silver, which nobody out here carries unless they've come a long way for bad reasons." } },
      choices = {
        { text = "Did you sell it to him?", next = "w9_cult2" },
        { text = "You didn't know the robes? Did you sell him the oil?", next = "w9_cult2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    w9_cult2 = {
      lines = { { id = "w9_cult2_d", text = "I did, friend, because I didn't know what he was until he'd gone, and then I told the Circle and they went quiet in a way I didn't care for. I've thought since about whether I'd sell to him again, and I still haven't settled it." } },
      choices = {
        { text = "A merchant sells to all. That's the Circle's rule too.", next = "BACK", fx = { align = { order = 1 } }, reply = "True enough, by day. It only sits badly at night." },
        { text = "Turn them away. Coin from cultists is poison.", next = "BACK", fx = { align = { order = -1 } }, reply = "Aye, I think you're right, though I'll have to learn to spot them first." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    why = {
      lines = {
        { id = "why_default", text = "The Circle put out word that it needed merchants who wouldn't take sides, and the pay was better than anything in Stormwind. I thought I'd stay a season, and that was a good while ago." },
      },
      choices = {
        { text = "What kept you?", next = "why_kept" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    why_kept = {
      lines = {
        { id = "why_kept_default", text = "The people, mostly. Calandrath at the inn feeds me whether I've paid or not, and old Vargus mends my cart wheels and won't take coin for it. It's hard to walk away from a place where folk treat you like that." },
      },
      choices = {
        { text = "It sounds like a real town.", next = "why_town" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    why_town = {
      lines = {
        { id = "why_town_default", text = "It's a fort with a few shops in it, friend, and I'd not call it more. Still, there are evenings when the wind drops and Mishta's haggling with Khur over spices, and you'd nearly forget what's under the sand." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    forget = {
      lines = {
        { id = "forget_default", text = "Water, and then more water, and after that something to cover the mouth. The sandstorms here will fill your lungs, and I've sold more scarves than I ever sold in a Stormwind winter." },
      },
      choices = {
        { text = "What about the hives themselves?", next = "forget_hives" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    forget_hives = {
      lines = {
        { id = "forget_hives_default", text = "Light, and plenty of it. Folk go down those tunnels with one torch and it gutters, and then they're in the dark with the bugs. I sell lamp oil by the flask, and I tell everyone to take two." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    profit = {
      big = true,
      lines = {
        { id = "profit_default", text = "I've thought about that on the long nights, and I won't pretend I haven't. I charge what the haulage costs me and a little over, and I've never raised a price on a day the wounded came in." },
      },
      choices = {
        { text = "That's honest trade. A war still needs rope.", next = "BACK", reply = "Thank you for that. I tell myself the same, and it's good to hear it from someone who's been out there.", fx = { align = { honor = 1 } } },
        { text = "Coin from soldiers' need is still blood money.", next = "BACK", reply = "Maybe it is. I'd ask you who would sell them the rope if I packed up and left, though.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    home = {
      lines = {
        { id = "home_default", text = "I miss rain, and bread that doesn't crunch. But I've no family left to go back to, and here there are folk who'd notice if I was gone. That counts for a good deal." },
      },
      choices = {
        { text = "It does. I'm glad you have them.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    sell = {
      lines = {
        { id = "sell_default", text = "Silithid chitin, if you can stand to carry it. The smiths back east pay well for a bundle, and Vargus will tell you which plates are worth the weight." },
      },
      choices = {
        { text = "I'll ask Vargus before I pack any.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_background", text = "I kept a shop in the Trade District once. It was a good little business, and I left it for a better wage and a worse climate." } },
    advice = { { id = "tp_advice", text = "Fill every waterskin you own before you leave the gate, and then buy one more." } },
    cenarion_circle = { { id = "tp_cenarion_circle", text = "They're fair employers, and they've never once asked which side I'm on. I've come to respect that a great deal." } },
    silithid = { { id = "tp_silithid", text = "I've only seen them dead, on the patrol carts, and that was close enough. The size of the claws put me off my supper." } },
    _none = { { id = "tp_none", text = "I wouldn't know, friend. I sell rope and listen to the wind." } },
  },
}

---------------------------------------------------------------------------
-- Shadow Priestess Shai (Orgrimmar Legion camp by Hive'Regal: The Orgrimmar Legion Needs Mojo!)
---------------------------------------------------------------------------
P:NPC {
  key = "shai", id = TODO_NPC("Shadow Priestess Shai"), name = "Shadow Priestess Shai",
  bible = "bibles/more_folk.md", role = "questgiver", tier = "quest",
  communities = { "orgrimmar_legion" }, temper = { "sly", "grave" }, values = { "spirits", "duty" },
  notices = { "class", "race" },
  impression = {
    first = "Shadow Priestess Shai tends the wounded and the dead of the Orgrimmar Legion's camp beside Hive'Regal. She speaks of the spirits of the desert as a soldier speaks of the enemy's numbers.",
    third = "{name} met Shadow Priestess Shai, the troll priestess of the Orgrimmar Legion's camp in Silithus.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ey, ya come back, mon, and ya shadow be smilin' too! Sit with Shai a while, de dead won't mind it." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ah, de stranger return, mon. De dead be restless when you near, and so be Shai, so say what ya need." },
    { id = "g_default", text = "Step soft, mon. De dead be thick in dis sand, and dey don't like bein' walked on." },
    { id = "g_2", when = { metBefore = true }, text = "Ya come back, and ya shadow came back with ya. Dat be more dan some can say out here." },
    { id = "g_3", when = { questActive = TODO_QUEST("The Orgrimmar Legion Needs Mojo!") }, text = "Ya brought de mojo? Good, good. De Legion be runnin' dry, and I can't be mendin' warriors with sand." },
  },
  notice = {
    { id = "n_1", cat = "class", when = { class = { "PRIEST", "SHAMAN" } },
      text = "Ya hear them too, don't you? The old dead of dis desert, whisperin' under the wind. Don't answer dem, mon, not ever." },
    { id = "n_2", cat = "race", when = { race = "Troll" },
      text = "A Darkspear, here at de end of de world! Sit by me, {g:brother|sister}. It be good to hear de islands in a voice again." },
    { id = "n_3", cat = "class", when = { class = "WARLOCK" },
      text = "Ya carry a dark ting on ya back, and it be lookin' at me. Keep it leashed, mon, because de spirits here be hungry enough already." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "hello_default", key = true, text = "I be Shai, shadow priestess of the Orgrimmar Legion. The warriors fight the bugs at Hive'Regal, and I see to dem after, the ones that can be mended and the ones that can only be sung home." },
        { id = "hello_2", when = { questActive = TODO_QUEST("The Orgrimmar Legion Needs Mojo!") }, text = "De mojo be for de wards and de healin' both, mon. Widout it I be just an old troll with a rattle, and de Legion deserve better dan dat." },
        { id = "hello_3", when = { faction = "Alliance" }, text = "Ya be in the wrong camp, mon, and the grunts know it. The Circle's truce holds here, so speak quick, and then go north to your dwarves." },
      },
      again = {
        { id = "hello_again1", text = "Someting more? De wounded can wait a breath." },
        { id = "hello_again2", text = "De spirits be quiet for now, mon." },
        { id = "hello_again3", text = "I be listenin' with both ears, and with de other ting." },
      },
      choices = {
        { text = "What does a shadow priestess do in a war camp?", next = "work" },
        { text = "Are there many dead buried in this sand, Shai?", next = "dead" },
        { text = "How does the Legion fare at Hive'Regal?", next = "legion" },
        { text = "What do the spirits whisper?", next = "whisper", when = { class = { "PRIEST", "SHAMAN", "WARLOCK" } } },
        { text = "What do the loa say of this place?", next = "loa", when = { race = "Troll" } },
        { text = "What does the Legion need?", next = "BUSINESS" },
        { text = "Do you ever tend the Alliance wounded?", next = "w9_ally" },
        { text = "Spirits guard you, Shai.", next = "END" },
      },
    },

    w9_ally = {
      lines = {
        { id = "w9_ally_d", text = "Once, mon, when a dwarf come stumblin' into de camp with a stinger through his leg and nobody else would touch him. De grunts grumbled for a week, but de Circle's truce says de Hold's ground be for everybody, and de spirits don't check banners when dey come to take somebody." },
        { id = "w9_ally_v1", when = { faction = "Alliance" }, text = "Once, mon, one of your own, a dwarf with a stinger through his leg who came limpin' into dis camp like he didn't know where he was. De grunts grumbled, but de spirits don't check banners, and neither did I dat night." },
      },
      choices = {
        { text = "What happened to the dwarf?", next = "w9_ally2" },
        { text = "The grunts were right to grumble.", next = "BACK", reply = "Mebbe, but de spirits don't check banners, and neither does dis priestess, mon." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    w9_ally2 = {
      lines = { { id = "w9_ally2_d", text = "He lived, and he went back to his rifles, and now and den I see him on de far dune, and he lifts a hand like a man who owes somebody. Dat be worth more dan de grumblin', and de loa be laughin' about it still." } },
      choices = {
        { text = "Mercy is never wasted.", next = "BACK", fx = { align = { light = 1 } }, reply = "That be what de old priests said, mon, and the old priests weren't always fools." },
        { text = "He'll still shoot at orcs tomorrow.", next = "BACK", fx = { align = { light = -1 } }, reply = "Mebbe so, mon. But maybe a little slower, and slow can be enough." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    work = {
      lines = {
        { id = "work_default", text = "I mend what can be mended, mon. And when a warrior be past mendin', I hold de spirit steady so it don't wander off into dis desert, because de desert keeps what it catches." },
      },
      choices = {
        { text = "What do you mean, it keeps them?", next = "work_keeps" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    work_keeps = {
      lines = {
        { id = "work_keeps_default", text = "Dere be elf ghosts out dere from a thousand years back, still fightin' de same battle. I won't have an orc of de Legion walkin' beside dem for de next thousand. So I sing each one home, every one." },
      },
      choices = {
        { text = "That's hard work, and good work.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    dead = {
      lines = {
        { id = "dead_default", text = "Dis whole land be a grave, mon. De elves and de bugs killed each other here in numbers ya can't count, and nobody had de time to bury anybody." },
      },
      choices = {
        { text = "Do they trouble the living?", next = "dead_trouble" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    dead_trouble = {
      lines = {
        { id = "dead_trouble_default", text = "Mostly dey just watch. But some nights de young grunts wake up shoutin' in a tongue dey don't know, and I got to burn de bitter herbs and sit up with dem till dawn." },
      },
      choices = {
        { text = "What tongue is it?", next = "dead_tongue" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    dead_tongue = {
      lines = {
        { id = "dead_tongue_default", text = "The elves' tongue, the old kind. I asked one of the Circle's druids what the words meant, and she went pale and said dey meant 'hold the line'. I didn't tell the grunts that." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    legion = {
      lines = {
        { id = "legion_default", text = "Dey hold, mon, and dat's all anybody can do against a hive. Krug Skullsplit at de Hold sends us fresh blades when he can, and de bugs send us fresh bugs every single night." },
      },
      choices = {
        { text = "Do the warriors believe they can win?", next = "legion_win" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    legion_win = {
      lines = {
        { id = "legion_win_default", text = "Dey be orcs, so dey believe it loud. Some say we should stop waitin' on de druids and burn de hive ourselves, and some say de Warchief sent us to stand with de Circle and not to run ahead of it." },
      },
      choices = {
        { text = "Stand with the Circle. A broken line helps no one.", next = "BACK", reply = "That be the Warchief's own word, mon, and I tink it be the wise one.", fx = { align = { order = 1 } } },
        { text = "Burn it now. Waiting only feeds the swarm.", next = "BACK", reply = "Ya sound like the young ones. Maybe dey be right, and maybe that's how the elves lost so many the first time.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    whisper = {
      lines = {
        { id = "whisper_default", text = "Names, mostly. Dey say dere own names, over and over, so someone will remember dem. And under dat dere be anodder voice, deep down, dat don't say any name at all, and dat one I don't listen to." },
      },
      choices = {
        { text = "What is that other voice?", next = "whisper_other" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    whisper_other = {
      lines = {
        { id = "whisper_other_default", text = "Somethin' old that sleeps under the sand to the south, mon, behind that great wall. De loa won't name it, and so I won't guess. I just keep the wards up and the fires lit." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    loa = {
      lines = {
        { id = "loa_default", text = "They say dis be no place for the livin', and they say we should hold it anyway. That's de loa for you, mon, they never give you the easy road." },
      },
      choices = {
        { text = "Then we hold it.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },
  topics = {
    knows = { { id = "tp_knows", text = "De dead, de wounded, and de mojo dat keeps one from becomin' the other, dat be my trade. Ask, mon, and I'll tell you what be safe to tell." } },
    background = { { id = "tp_background", text = "I be Darkspear. De Warchief's Legion marched to de desert, and dey needed someone who could talk to what don't breathe." } },
    silithid_hives = { { id = "tp_silithid_hives", text = "Hive'Regal be de one we watch. It hums at night, mon, like a big drum under de ground, and I don't like de rhythm." } },
    ahn_qiraj = { { id = "tp_ahn_qiraj", text = "Behind de wall? De spirits go very quiet when I ask about dat. I've learned to stop askin'." } },
    thrall = { { id = "tp_thrall", text = "He sent us to stand beside elves and dwarves and not to spit. Dat takes a strong chief, mon, stronger dan one who just says charge." } },
    _none = { { id = "tp_none", text = "De spirits don't speak on dat, and neither will I." } },
  },
}
