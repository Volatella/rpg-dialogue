-- Kargath Expeditionary Force: the shaman, the marksman and the grunts who watch Blackrock Mountain for the Warchief. Voice: bibles/kargath_force.md
local P = RPGDialogueAPI:Pack("rpgd.badlands")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Thunderheart: tauren shaman of the Expeditionary Force; feels the elements disturbed under Blackrock.
P:NPC {
  key = "bl_thunderheart", id = TODO_NPC("Thunderheart"), name = "Thunderheart",
  bible = "bibles/kargath_force.md", role = "questgiver", tier = "quest",
  communities = { "kargath" }, temper = { "calm", "grim" }, values = { "wise", "dutiful", "nature" },
  prejudice = { class = "WARLOCK", amount = 12, why = "Tauren shaman who feels the fel as a wound in the earth; the orc shamans told him how it poisoned their world." },
  notices = { "race", "class" },

  impression = {
    first = "He feels the fire under Blackrock Mountain like a fever.",
    third = "{name} met Thunderheart, a tauren shaman of the Kargath Expeditionary Force who listens to the troubled elements of Blackrock.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "The spirits are easier when you are near, young one, and so am I. Sit with me, if you like, and listen to the mountain." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "The earth still flinches when you step, young one. Speak if you must, but I would rather you did not sit." },
    { id = "g_prejlock1", when = { prejudiced = true }, text = "The earth flinches where you step, young one, and so do I. Speak, but do not sit." },
    { id = "g_prejlock2", when = { prejudiced = true }, text = "The orcs' shamans told me how the fel poisoned their world. I will not let it poison mine, so keep your demon away from my fire." },
    { id = "g_prejlock_over", when = { prejudiced = "overcome" }, text = "The spirits have watched you a long while and found less to fear than I did. I will not fear you, then, but I will keep watching." },
    { id = "g_default", text = "Sit a moment, young one, if you have it to spare. The ground here is warm, and not with the sun." },
    { id = "g_back", when = { metBefore = true }, text = "You return, and the earth is no calmer for it, though I am glad to see you." },
    { id = "g_away", when = { away = 14 }, text = "{away} you have been gone, and the fire below has not slept a single night of it. Sit, and I will tell you what I have felt." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You have grown strong since we last spoke. The Earth Mother sees it, and so do I." },
    { id = "g_word_helped", when = { word = "helped" }, text = "Kargath speaks well of you. The orcs do not praise easily, so I listen when they do." },
  },

  notice = {
    { id = "n_shaman", cat = "class", when = { class = "SHAMAN" },
      text = "You hear them too, don't you? The fire under the mountain does not speak; it screams." },
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "One of the children of the Earth Mother, so far from the grass of Mulgore. These stones must feel harsh beneath your hooves, as they do beneath mine." },
    { id = "n_undead", cat = "race", when = { race = "Scourge" },
      text = "One of the Forsaken. The elements do not know what to make of you, and I confess I do not either, but you are welcome at my fire." },
  },

  start = "hello",
  nodes = {
    dd_tz_rock = {
      lines = {
        { id = "dd_tz_rock1", text = "Yes, and they will rise again, because the sickness under Blackrock keeps calling them up angry. Killing them is like cutting the grass in a burning field. Still, a shaman cannot calm a spirit that is tearing his arm off, so I am grateful for the quiet you bought." },
      },
      choices = {
        { text = "Then the sickness itself must be ended.", next = "BACK", reply = "Yes. When you are strong enough to go below the mountain, come and find me.", fx = { align = { order = 1 } } },
        { text = "If they come at me, I'll break them. That's all.", next = "BACK", reply = "That is a warrior's answer, and the earth will hear it. I hope it forgives you.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind, Thunderheart.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_prejlock", when = { class = "WARLOCK", prejudiced = true }, text = "The elements here are already sick with fire, and you bring a worse sickness with you. Say what you came to say, and then go." },
        { id = "h_prejlock_over", when = { class = "WARLOCK", prejudiced = "overcome" }, text = "The ground no longer shudders quite so much when you come. Sit, then, though not too near." },
        { id = "h_default", key = true,
          text = "I am Thunderheart, of the Kargath Expeditionary Force, and I listen to the elements beneath Blackrock Mountain. They are not well; something below has made them sick with anger, and the anger is spreading." },
        { id = "h_flame", tags = { "news" }, when = { questActive = TODO_QUEST("Disharmony of Flame") },
          text = "Go through the Chasm of Flame into the quarry, and find the foul spirit the Dark Irons have called up. It is called Pyron, and while it lives, the flame cannot rest." },
        { id = "h_flame_done", when = { questDone = TODO_QUEST("Disharmony of Flame"), ["not"] = { questDone = TODO_QUEST("Disharmony of Fire") } },
          text = "Pyron is dead, but his death only lifted a veil, and what I feel behind it is worse. The corruption runs deeper into Blackrock than I had feared." },
        { id = "h_fire", tags = { "news" }, when = { questActive = TODO_QUEST("Disharmony of Fire") },
          text = "Deeper in the mountain, in the Dark Irons' own city, a lord of fire sits bound to their will. Go carefully, for he is far stronger than Pyron was." },
        { id = "h_fire_done", when = { questDone = TODO_QUEST("Disharmony of Fire") },
          text = "The fire is quieter now, though it will never be quiet while the Firelord sleeps in the mountain's heart. You have given the elements a little peace, and that is no small thing." },
        { id = "h_tauren", when = { race = "Tauren" },
          text = "You know the songs of the Earth Mother, so you will understand me when I say the earth here has forgotten its own." },
        { id = "h_orc", when = { race = "Orc" },
          text = "The orcs once called on the elements and then forgot them, but the Warchief has called them home. I am glad to stand among those who remember." },
        { id = "dd_rock", when = { killed = { name = "Rock Elemental", min = 20 } },
          text = "You have broken many of the stone spirits that walk the Badlands. I do not blame you, for their anger is not theirs, but I feel each one go back into the earth, and it is a heavy feeling." },
      },
      again = {
        { id = "h_again", text = "Slowly; the fire does not hurry, and neither should we." },
        { id = "h_again2", text = "I have time, though the mountain may not." },
        { id = "h_again3", text = "I am listening, young one, and so is the ground." },
      },
      choices = {
        { text = "I've had to put down a lot of rock elementals.", next = "dd_tz_rock", when = { killed = { name = "Rock Elemental", min = 20 } } },
        { text = "What's wrong with the elements here?", next = "sick" },
        { text = "Who is Pyron?", next = "pyron" },
        { text = "A tauren seems far from home with the Expeditionary Force.", next = "why" },
        { text = "Tell me about the Firelord.", next = "firelord" },
        { text = "I hear the fire too, Thunderheart.", next = "xshaman", when = { class = "SHAMAN" } },
        { text = "What's become of the land around Kargath?", next = "land" },
        { text = "Earth Mother keep you.", next = "END" },
      },
    },

    sick = {
      lines = {
        { id = "sk_default", text = "The Dark Irons have bound spirits of fire and forced them into service, and a spirit in chains does not stay sane. Their rage spills out into the stone, and the stone carries it for leagues." },
      },
      choices = {
        { text = "Can the spirits be freed?", next = "sick_free" },
        { text = "Then the binders must be stopped.", next = "sick_binders" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    sick_free = {
      lines = {
        { id = "sf_default", text = "Some, perhaps, if the bindings are broken. Others are too far gone, and the kindest thing is to return them to the fire they came from, though it grieves me to say it." },
      },
      choices = {
        { text = "Mercy means freeing them, whatever the cost.", next = "BACK", reply = "A kind heart beats in you, and the spirits will feel it. It may cost you burns, my friend, so let me see to them after.", fx = { align = { light = 1 } } },
        { text = "A mad spirit must simply be destroyed.", next = "BACK", reply = "Destroyed, yes, when there is no other way, but never simply. Grieve for them as they go, as the Earth Mother grieves.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    sick_binders = {
      lines = {
        { id = "sb_default", text = "Yes, and that is why Kargath sends warriors as well as shamans. But a binder dies and another takes his place, so we must also mend what they have broken, or the land will never heal." },
      },
      choices = {
        { text = "Fight first. Healing can come later.", next = "BACK", reply = "Then fight, and I will come behind you with water and herbs. Only do not walk away before the mending, young one.", fx = { align = { order = -1 } } },
        { text = "Fighting without mending is wasted blood.", next = "BACK", reply = "You understand, and that gladdens my heart. The binders can be killed, but the land must be healed by patient hands.", fx = { align = { order = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    pyron = {
      big = true,
      lines = {
        { id = "py_default", text = "Overmaster Pyron, a foul spirit the Dark Irons summoned and set to guard the quarry beyond the Chasm of Flame. He is the nearest source of the sickness, and the first I would see ended." },
        { id = "py_done", when = { questDone = TODO_QUEST("Disharmony of Flame") },
          text = "Pyron is ended, and I thank you. But his death showed me a deeper wound, and the Dark Irons' own lord of fire sits at the heart of it." },
      },
      choices = {
        { text = "How strong is he?", next = "pyron_strong" },
        { text = "I'll face Pyron.", next = "END", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    pyron_strong = {
      lines = {
        { id = "ps_default", text = "Strong enough that I would not send you alone, and I would not go alone myself. Take a healer, and others to strike, and do not stand in his flame longer than you must." },
      },
      choices = {
        { text = "I'll gather companions before I go.", next = "BACK", fx = { trait = { cautious = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    why = {
      lines = {
        { id = "wy_default", text = "The Warchief asked for shamans who could hear what the mountain hides, and Cairne said my ears were the best he knew. I did not want to leave Mulgore. But the Horde helped give us back our lands, and a debt like that is paid in walking." },
      },
      choices = {
        { text = "The Horde is stronger for your coming.", next = "BACK", reply = "May it be so. I would rather sweat on this rock beside the orcs than sit in Thunder Bluff wishing I had come.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "The tauren owe the orcs nothing now.", next = "BACK", reply = "Owe? The tauren do not count debts like goblins, my friend. The orcs helped us when the centaur pressed, and we remember.", fx = { align = { honor = -1 } } },
        { text = "Do you miss Mulgore?", next = "why_home" },
      },
    },
    why_home = {
      lines = {
        { id = "wh_default", text = "Every morning, when I wake and there is no grass. I keep a little sweetroot in a pouch, and when the fire's screaming grows too loud, I smell it and remember the wind across the plains." },
      },
      choices = {
        { text = "Mulgore will be there when you return.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    firelord = {
      lines = {
        { id = "fl_default", text = "Ragnaros, the lord of all fire, called up by the Dark Irons long ago and never sent back. He sleeps beneath the mountain, if a thing like him sleeps, and every flame in Blackrock bends toward him." },
      },
      choices = {
        { text = "Can he be defeated?", next = "firelord_beat" },
        { text = "I would rather hear about something else.", next = "BACK", fx = { learn = { "blackrock_depths" } } },
      },
    },
    firelord_beat = {
      lines = {
        { id = "fb_default", text = "I do not know, and I am wary of anyone who says they do. For now I would be content to keep his servants from burning the world down a piece at a time." },
      },
      choices = {
        { text = "Then we'll start with his servants.", next = "BACK", fx = { learn = { "blackrock_depths" } } },
      },
    },

    land = {
      lines = {
        { id = "ld_default", text = "Dry and cracked and full of old anger, from Deathwing's dragons, from the ogres, from the dwarves who dug too deep. The Earth Mother does not forget a wound, and this land is covered in them." },
      },
      choices = {
        { text = "Can it be healed?", next = "land_heal" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    land_heal = {
      lines = {
        { id = "lh_default", text = "In time, if the fire is calmed and the stone is left to rest. Not in my lifetime, perhaps, but a tauren plants for his grandchildren." },
      },
      choices = {
        { text = "That's a patient way to live.", next = "BACK", fx = { affinity = 1, trait = { patient = 1 } } },
      },
    },

    xshaman = {
      lines = {
        { id = "xs_default", text = "You know why I sleep so poorly. Tell me, when you call on fire here, does it answer you willingly, or does it answer because it must?" },
      },
      choices = {
        { text = "It answers, but I ask gently, never command.", next = "BACK", reply = "Gently is the only true way, and you honour the spirits by it. May the winds always walk beside you.", fx = { align = { light = 1 }, affinity = 1 } },
        { text = "It answers because I am stronger than its anger.", next = "BACK", reply = "Stronger, yes, but for how long? The Dark Irons thought the same, young one, and look what their fire has made of this land.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "I know what the fire and stone tell me, and they speak of old fire under every ridge in this place." } },
    background = { { id = "tp_bg", text = "A shaman of Mulgore, sent east by the Warchief's request and Cairne's word." } },
    advice = { { id = "tp_ad", text = "Listen to the ground before you march over it. It will tell you who has been there first." } },
    blackrock_depths = { { id = "tp_brd", text = "Blackrock Depths is the Dark Irons' city beneath the mountain, where they bind fire and call it craft." } },
    dark_iron = { { id = "tp_di", text = "They called the Firelord and paid for it, and they are paying still." } },
    _none = { { id = "tp_none", text = "I do not know that, young one. The elements do not speak of everything." } },
  },
}

-- Galamav the Marksman: tauren hunter; sends the Horde into Blackrock after Gor'shak and the worg mother Halycon.
P:NPC {
  key = "bl_galamav", id = TODO_NPC("Galamav the Marksman"), name = "Galamav the Marksman",
  bible = "bibles/kargath_force.md", role = "questgiver", tier = "quest",
  communities = { "kargath" }, temper = { "steady", "dry" }, values = { "practical", "brave", "loyal" },
  notices = { "class", "pet", "race" },

  impression = {
    first = "He talks about worgs the way a farmer talks about wolves.",
    third = "{name} met Galamav the Marksman, a tauren hunter of the Kargath Expeditionary Force.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, my friend. The mountain's still quiet, but I don't mind it so much with you here. Stand by me a while." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Stand to the side, if you would. You're between me and the mountain, and I'd rather watch it than you." },
    { id = "g_default", text = "Stand to the side, if you would. You're between me and the mountain, and I like to keep an eye on it." },
    { id = "g_back", when = { metBefore = true }, text = "You're back. Good; the mountain's been quiet, and I don't trust it when it's quiet." },
    { id = "g_away", when = { away = 14 }, text = "{away} gone. I counted the days, the way I count everything that leaves Kargath, and I'm glad the count came back." },
  },

  notice = {
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "A hunter. Your beast walks well on the hot stone; you've trained it to keep its pads off the cinders." },
    { id = "n_pet", cat = "pet", when = { pet = { type = "Beast" } },
      text = "Keep {pet} close near the mountain. The worgs of Blackrock smell another beast from a long way off, and they don't share." },
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "A child of Mulgore. You'll want to keep your horns low on the ridge; the Dark Iron rifles carry farther than a spear's throw and twice as true." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Galamav, called the Marksman, of the Kargath Expeditionary Force. I watch Blackrock for the Warchief, and when I see something worth killing, I send someone like you to kill it." },
        { id = "h_gorshak", tags = { "news" }, when = { questActive = TODO_QUEST("Commander Gor'shak") },
          text = "Gor'shak is somewhere in the Dark Irons' detention block, if he's alive. Find him, and hear what he has to say before you decide whether to believe it." },
        { id = "h_gorshak_done", when = { questDone = TODO_QUEST("Commander Gor'shak") },
          text = "So Gor'shak lives, and says he let himself be taken to learn the Dark Irons' plans. He's a hard orc, and he may even be telling the truth." },
        { id = "h_pack", tags = { "news" }, when = { questActive = TODO_QUEST("The Pack Mistress") },
          text = "Halycon, the den mother of the Bloodaxe worgs, keeps her lair in the lower halls of the Spire. Mind her pups, and mind her mate Gizrul; he'll come when she calls." },
        { id = "h_pack_done", when = { questDone = TODO_QUEST("The Pack Mistress") },
          text = "You came back from Halycon's den with all your limbs and her mate's blood on you. I've known hunters who'd give a year of their lives for that kill." },
        { id = "h_hunter", when = { class = "HUNTER" },
          text = "A careful hunter, I'd guess, if you've walked this far. Let me know when you're ready for the mountain's beasts; they're worth the trouble." },
      },
      again = {
        { id = "h_again", text = "Keep it low; sound carries strangely off these rocks." },
        { id = "h_again2", text = "I'll keep watching the mountain while you talk, so don't take it amiss." },
        { id = "h_again3", text = "My eyes are on the ridge, but my ears are yours." },
      },
      choices = {
        { text = "What do you see from here?", next = "watch" },
        { text = "Who is Commander Gor'shak?", next = "gorshak" },
        { text = "Tell me about the worgs of Blackrock.", next = "worgs" },
        { text = "How did you earn the name Marksman?", next = "name" },
        { text = "What makes a good hunter, Galamav?", next = "xhunter", when = { class = "HUNTER" } },
        { text = "What do you make of Warlord Goretooth?", next = "goretooth" },
        { text = "What do you count, leaving Kargath?", next = "w9_count" },
        { text = "Good hunting, Galamav.", next = "END" },
      },
    },

    w9_count = {
      lines = { { id = "w9_count_d", text = "Everyone. Every patrol, every caravan, every grunt who walks out toward the mountain, and I count them again when they walk back. The gap between the two numbers is the most important thing I know, and I tell it to the Warlord every evening." } },
      choices = {
        { text = "What's the gap been lately?", next = "w9_count2" },
        { text = "That's a grim kind of tally.", next = "BACK", reply = "Grim, but I'd sooner keep it myself than trust another to get the names right. Every mark is someone who didn't come back up the path." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    w9_count2 = {
      lines = { { id = "w9_count2_d", text = "Smaller than it was in the spring, which I put down to people like you clearing the paths. Still, it's never been nothing, and the day it is, I'll put the bow down and take a long drink, and that day hasn't come." } },
      choices = {
        { text = "May it come soon.", next = "BACK", reply = "I'll hold you to that, if you come back to drink it with me." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    watch = {
      lines = {
        { id = "wt_default", text = "Dark Iron patrols on the high paths, smoke from the forges, orcs of the Blackrock clan coming and going from the Spire. Each one I count is one fewer surprise for Kargath." },
      },
      choices = {
        { text = "Blackrock orcs? Our own blood?", next = "watch_orcs" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    watch_orcs = {
      lines = {
        { id = "wo_default", text = "Not anymore. They kept the old ways, the demon's blood and the warlord's whip, and they serve a black dragon now; the Warchief has no use for them, and nor do I." },
      },
      choices = {
        { text = "They chose their side. Show them no mercy.", next = "BACK", reply = "They chose, and they will answer for it, though I take no joy in the hunting. My arrows will at least be quick.", fx = { align = { light = -1 }, learn = { "blackrock_spire" } } },
        { text = "Some of them might still be saved.", next = "BACK", reply = "Perhaps, and I would like to believe it. But the black dragon's whip has kept them a long time.", fx = { align = { light = 1 }, learn = { "blackrock_spire" } } },
        { text = "I have another question for you.", next = "BACK", fx = { learn = { "blackrock_spire" } } },
      },
    },

    gorshak = {
      big = true,
      lines = {
        { id = "gs_default", text = "An orc commander the Dark Irons captured, and we'd counted him dead. Word came that he's held in their prison, and the Horde doesn't leave its own in Dark Iron chains." },
        { id = "gs_done", when = { questDone = TODO_QUEST("Commander Gor'shak") },
          text = "A stubborn old orc who claims he was captured on purpose. I've met orcs who'd do that, and I've met orcs who'd lie about it after, and I can't yet tell which he is." },
      },
      choices = {
        { text = "Why would anyone let himself be captured?", next = "gorshak_why" },
        { text = "I'll find him.", next = "END", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    gorshak_why = {
      lines = {
        { id = "gw_default", text = "To learn what the Dark Irons are planning, he says, from the inside, where no scout could reach. It's either the bravest thing an orc has done this year, or the best story a captured one could tell." },
      },
      choices = {
        { text = "Take him at his word. He's earned it.", next = "BACK", reply = "Then we'll trust him, and keep one eye open. A brave orc is worth a little faith.", fx = { align = { honor = 1 } } },
        { text = "Trust nothing until his story's proven.", next = "BACK", reply = "Good. I'll watch his hands, and you watch his eyes, and between us we'll know soon enough.", fx = { align = { honor = -1 }, trait = { skeptical = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    worgs = {
      lines = {
        { id = "wg_default", text = "The Bloodaxe worgs, bred big and mean in the Spire to run beside the Blackrock orcs. Their den mother is called Halycon, and every worg in that mountain came out of her litters." },
      },
      choices = {
        { text = "Kill the mother, and the pack dies.", next = "worgs_mother" },
        { text = "Can they be tamed?", next = "worgs_tame" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    worgs_mother = {
      lines = {
        { id = "wm_default", text = "Not dies, but dwindles, which is enough. Her mate Gizrul guards her, and her pups are rabid little things that bite at your ankles while she goes for your throat." },
      },
      choices = {
        { text = "Then I'll take her down.", next = "BACK", fx = { affinity = 1, trait = { brave = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    worgs_tame = {
      lines = {
        { id = "wt2_default", text = "I've seen a hunter try, once, with a pup he'd stolen. It took his hand off at the wrist when it was grown, and he still talks about it like it was his child." },
      },
      choices = {
        { text = "Every beast can be tamed with patience.", next = "BACK", reply = "Patience, yes, and a very long arm. I have tamed many, but I will not try with a worg.", fx = { align = { order = 1 } } },
        { text = "Some beasts are meant to stay wild.", next = "BACK", reply = "Some are, and Halycon is one of them. Kill her if you must, but don't go reaching for her pups.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    name = {
      lines = {
        { id = "nm_default", text = "I don't miss, or not often enough for anyone to notice. An orc here gave me the name to mock me, right after I shot a buzzard off his supper from across the camp. I decided I liked it, and I kept it." },
      },
      choices = {
        { text = "Where did you learn to shoot?", next = "name_learn" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    name_learn = {
      lines = {
        { id = "nl_default", text = "From a goblin in Ratchet who sold me my first rifle and then charged me a copper a lesson. He was a bad teacher and a worse merchant, but the rifle was good." },
      },
      choices = {
        { text = "A good weapon makes up for a bad teacher.", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } },
      },
    },

    goretooth = {
      lines = {
        { id = "gt_default", text = "He's an orc who'd rather be fighting than watching, and the Warchief has set him to watch. He hates every hour of it and does it well regardless, and I respect him for that." },
      },
      choices = {
        { text = "A leader should bend to his orders.", next = "BACK", reply = "He does, and he bends better than I would. Respect him for it, as I do.", fx = { align = { order = 1 } } },
        { text = "A warlord wasted on watching. He should attack.", next = "BACK", reply = "He thinks so too, every night. But the Warchief knows what he does, and Goretooth obeys.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    xhunter = {
      lines = {
        { id = "xh_default", text = "Patience, and a good beast, and knowing when not to shoot. Too many young hunters think the kill is the hunt; the kill is only where it ends." },
      },
      choices = {
        { text = "The hunt is the waiting. You're right.", next = "BACK", reply = "The patience of the plains is in you, and it serves you well. May your aim stay true and your quarry be worthy.", fx = { align = { order = 1 }, trait = { patient = 1 } } },
        { text = "The kill is all that matters in the end.", next = "BACK", reply = "In the end, perhaps. But you'll go hungry a great many nights before then, young one, if you won't learn to wait.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "I know what moves on that mountain, and when. Ask." } },
    background = { { id = "tp_bg", text = "Mulgore raised me a hunter, and Kargath took me because I could see further than the orcs." } },
    advice = { { id = "tp_ad", text = "Count your enemy before you fight him, then count him again." } },
    blackrock_spire = { { id = "tp_brs", text = "Blackrock Spire is the top of the mountain, where the Blackrock orcs and their worgs live under a black dragon's wing." } },
    _none = { { id = "tp_none", text = "Not something I've seen from this ridge. Ask Warlord Goretooth; he hears more than I see." } },
  },
}

-- Razal'blade: Darkspear troll of the Expeditionary Force.
P:NPC {
  key = "bl_razalblade", id = TODO_NPC("Razal'blade"), name = "Razal'blade",
  bible = "bibles/kargath_force.md", role = "soldier", tier = "service",
  communities = { "kargath" }, temper = { "wry", "fierce" }, values = { "loyal", "cunning" },
  notices = { "race", "class" },

  impression = {
    first = "He thinks the Badlands are a joke the spirits played on him.",
    third = "{name} met Razal'blade, a Darkspear troll serving with the Kargath Expeditionary Force.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ey, it be my friend again! Come, sit wit' Razal'blade, mon, and tell me what the spirits threw at you dis time." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Look who de wind blow in, mon. De spirits keep sendin' you back to me, and I be thinkin' it's to test my patience." },
    { id = "g_default", text = "Ey, mon, you come lookin' for Razal'blade, or you just lost like the rest of us out here?" },
    { id = "g_back", when = { metBefore = true }, text = "You keep comin' round, eh? Kargath grows on you, mon, like a rash." },
  },

  notice = {
    { id = "n_shaman", cat = "class", when = { class = "SHAMAN" },
      text = "You hear the spirits, mon, so you tell me why they go so quiet near dat mountain. I been wonderin' a long time." },
    { id = "n_weary", cat = "weary", when = { durability = { max = 0.3 } },
      text = "You look like you been dragged behind a kodo, mon. Sit in the shade before the sun finish what somebody else started." },
    { id = "n_troll", cat = "race", when = { race = "Troll" },
      text = "A Darkspear! Tell me you smelled the sea on your way here, because I ain't smelled it in a year." },
    { id = "n_rogue", cat = "class", when = { class = "ROGUE" },
      text = "Soft feet and quick hands. You and me, we gonna get along, so long as you keep them hands outta my pack." },
  },

  start = "hello",
  nodes = {
    rz_food = {
      lines = {
        { id = "rz_food_d", narr = "He pats his belly as if to console it.", text = "Not fish, mon, an' dat be my whole sorrow. Back on de islands I eat fish every day of my life, an' here I eat buzzard an' coyote an' whatever Shul'kar boil in dat pot an' call stew. Some nights I catch a basilisk, an' dat be a feast, if you don't mind de taste of rock." },
      },
      choices = {
        { text = "How do you hunt a basilisk without looking at it?", next = "rz_bas" },
        { text = "Have you tried fishing anywhere around here?", next = "rz_fish" },
        { text = "Whatever you catch, you should share it round the camp.", next = "rz_share", fx = { align = { honor = 1 } } },
        { text = "A scout feeds himself first. Hungry scouts make mistakes.", next = "rz_self", fx = { align = { honor = -1 } } },
        { text = "I'd like to ask about something else.", next = "BACK" },
      },
    },
    rz_bas = {
      lines = { { id = "rz_bas_d", text = "You don't look, mon, you listen. De basilisk scrape his belly on de stone when he move, so I close my eyes an' follow de sound, an' den I put de spear where de sound stop. Thunderheart say I be crazy, but Thunderheart never had to eat coyote six nights runnin'." } },
      choices = {
        { text = "Eyes closed against a basilisk. That's bold.", next = "BACK", reply = "Bold, or hungry, mon. Out here dey be de same ting.", fx = { affinity = 1 } },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    rz_fish = {
      lines = { { id = "rz_fish_d", text = "Ha! I tried, mon, in a little muddy pool down in de canyon, wit' a line made from an old bowstring. I sat dere all day an' caught one tin cup an' a very angry turtle, so I take de turtle home an' call it a good day." } },
      choices = {
        { text = "And how was the turtle?", next = "BACK", reply = "Tough as Gargal's head, mon, an' twice as stubborn goin' down." },
        { text = "I have something else to ask you.", next = "BACK" },
      },
    },
    rz_share = {
      lines = { { id = "rz_share_d", text = "Dat be de old way, mon, an' de right one. On de islands, de one who catch de fish feed de village first an' eat last, an' nobody go hungry while a Darkspear got a full net. I share my basilisk wit' de grunts, dey share deir grog wit' me, an' dat be how Kargath stay alive." } },
      choices = {
        { text = "Then I'd be glad to share a meal with you.", next = "BACK", reply = "Bring somethin' dat ain't coyote, mon, an' you be welcome forever.", fx = { affinity = 1 } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    rz_self = {
      lines = { { id = "rz_self_d", text = "You talk like a Badlands troll already, mon, an' I don't say dat to be kind. Maybe you be right, 'cause a scout wit' an empty belly see things dat ain't dere. But I still give de grunts a piece, 'cause a camp dat don't share don't stand when de Dark Irons come." } },
      choices = {
        { text = "A little for them, then, and the rest for you.", next = "BACK", reply = "Dat be de Kargath way, mon. Small pieces, big smiles." },
        { text = "Let's speak of something else.", next = "BACK" },
      },
    },
    force = {
      lines = {
        { id = "fo_default", text = "Dat's Kargath, mon. Warlord Goretooth give the orders, Lexlort shout them again louder, an' the rest of us go where we pointed. Thunderheart read the land, Galamav shoot what I find, an' Gargal stand in front." },
      },
      choices = {
        { text = "A blade sold honestly is a blade that won't break on you.", next = "BACK", reply = "Dat be true, mon, and why Razal'blade sleeps easy, even out in dis dust.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Out here, cheat a man first before he cheats you.", next = "BACK", reply = "Ha! You learn de Badlands quick, mon, but I be countin' my fingers after we shake.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "And young Amakkar?", next = "force_amakkar" },
        { text = "Who looks after the camp itself?", next = "force_camp" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    force_amakkar = {
      lines = {
        { id = "fa_default", text = "The pup? He got fire in him, an' no sense yet to put around it. I tell the Warlord to let him carry water one more season, 'cause the mountain eat the eager ones first." },
      },
      choices = {
        { text = "He'll thank you for it one day.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    force_camp = {
      lines = {
        { id = "fc_default", text = "Shul'kar keep the inn an' the only cold drink for a hundred miles, an' Gorrik keep the wind riders fed. Sranda sell me my leathers, an' she don't haggle, which a troll find very hard to forgive." },
      },
      choices = {
        { text = "No haggling? That's hardly trade at all.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    night = {
      lines = {
        { id = "ni_default", text = "Plenty, mon. Dustbelcher ogres at their fires, coyotes an' buzzards after scraps, rock elementals dat walk when the ground shake, an' black whelps over Lethlor Ravine in the east. I go around all of dem." },
      },
      choices = {
        { text = "Dragons, this close to Kargath?", next = "night_dragons" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    night_dragons = {
      lines = {
        { id = "nd_default", text = "Close enough dat I see dem wheelin' on a clear night. There be an elf camped by the ravine who watch dem too, an' he don't say why. A troll know another watcher when he see one, so I leave him be." },
      },
      choices = {
        { text = "Wise. Watchers have their reasons.", next = "BACK" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xrogue = {
      lines = {
        { id = "xr_default", text = "Den you know the first rule, mon: the one who come back is the one who go slow. The Dark Irons keep hounds on the ridge road, so I go by the gullies, where the wind carry my scent away from dem." },
        { id = "xr_pet", when = { pet = { type = "Beast" } }, text = "Den you know the first rule, mon: the one who come back is the one who go slow. Keep {pet} downwind of the ridge road, 'cause the Dark Irons got hounds, an' hounds know a strange beast quick." },
      },
      choices = {
        { text = "By the gullies. I'll remember.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    home = {
      lines = {
        { id = "hm_default", text = "Dat's good to hear, {g:brother|sister}, real good. I dream of the salt wind some nights, an' wake up with dust in my teeth. You tell Vol'jin, if you see him, dat Razal'blade still be watchin' where he was sent." },
      },
      choices = {
        { text = "I'll carry the word.", next = "BACK", fx = { affinity = 2 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Razal'blade, of the Darkspear, an' now of this here Expeditionary Force, which is a big name for a few tents an' a lot of dust. The Warchief say watch the mountain, so we watch the mountain." },
        { id = "h_troll", when = { race = "Troll" },
          text = "A Darkspear here, so far from the islands! Sit, mon, an' tell me how Sen'jin Village be gettin' on." },
      },
      again = {
        { id = "h_again", text = "Ain't nothin' else to do but talk, mon." },
        { id = "h_again2", text = "Quick, before the Warlord find me somethin' to do." },
        { id = "h_again3", text = "Keep talkin', mon. The sun be up for hours yet, an' I don't walk till dark." },
      },
      choices = {
        { text = "What do you do here?", next = "job" },
        { text = "What does a Darkspear find to eat out here?", next = "rz_food" },
        { text = "How does a Darkspear end up in the Badlands?", next = "darkspear" },
        { text = "What do you think of the mountain?", next = "mountain" },
        { text = "How does the force here at Kargath run, Razal'blade?", next = "force" },
        { text = "What else walks the Badlands at night?", next = "night" },
        { text = "Night scouting is my trade as well.", next = "xrogue", when = { class = { "ROGUE", "HUNTER" } } },
        { text = "Sen'jin Village still stands, brother.", next = "home", when = { race = "Troll" } },
        { text = "See you around, Razal'blade.", next = "END" },
      },
    },
    job = {
      lines = {
        { id = "jb_default", text = "I go up the ridge at night, close as I dare, an' I see what the Dark Irons doin'. Mostly they doin' forge work an' shoutin', but sometimes they doin' somethin' worse, an' then Kargath want to know." },
      },
      choices = {
        { text = "Scouting at night takes courage.", next = "BACK", fx = { affinity = 1, trait = { brave = 1 } } },
        { text = "What's the worst you've seen?", next = "job_worst" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    job_worst = {
      lines = {
        { id = "jw_default", text = "A line of slaves goin' into the mountain, mon, an' none comin' out. I count them goin' in, an' I stop countin' after a while, 'cause the number don't help nobody." },
      },
      choices = {
        { text = "Someone should go in after them.", next = "BACK", reply = "Someone should, mon, an' I been thinkin' it every night. But one troll alone, he just be another number goin' in.", fx = { align = { honor = 1 } } },
        { text = "A scout's job is to count, not to grieve.", next = "BACK", reply = "Ya, it be, an' I do it. But the counting get heavy, mon, an' sometime I wish I could put it down.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    darkspear = {
      lines = {
        { id = "dk_default", text = "Same way as anyone, mon: Thrall ask, an' Vol'jin say go. Darkspear owe the Warchief our lives from the islands, an' a debt like that you pay where he send you." },
      },
      choices = {
        { text = "A debt honoured is a people honoured.", next = "BACK", reply = "It be, mon, an' Vol'jin say the same. The Darkspear remember who stood by us when the sea witch came.", fx = { align = { order = 1 } } },
        { text = "No debt should send you this far from home.", next = "BACK", reply = "Far from home, ya, but home be where the Warchief need us now. That be what the debt mean, mon.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    mountain = {
      lines = {
        { id = "mt_default", text = "Big an' hot an' angry, an' full of things that want us dead. The spirits don't like it neither; my mojo go cold every time I walk too close." },
      },
      choices = {
        { text = "Your mojo goes cold? What does that mean?", next = "mountain_mojo" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    mountain_mojo = {
      lines = {
        { id = "mm_default", text = "Mean the loa ain't watchin' there, mon, or they don't want to. A troll learn to listen when the loa go quiet, 'cause that's usually when somethin' bad comin'." },
      },
      choices = {
        { text = "I'll keep that in mind.", next = "BACK", fx = { trait = { cautious = 1 } } },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I be Darkspear from the islands, then Durotar, an' now here. Next stop, who knows, mon." } },
    advice = { { id = "tp_ad", text = "Don't walk the ridge in daylight, an' don't trust a quiet mountain." } },
    _none = { { id = "tp_none", text = "Don't know dat one, mon. Ask somebody who sleep better than me." } },
  },
}

-- Grunt Gargal: big orc grunt of the Expeditionary Force.
P:NPC {
  key = "bl_gargal", id = TODO_NPC("Grunt Gargal"), name = "Grunt Gargal",
  bible = "bibles/kargath_force.md", role = "soldier", tier = "service",
  communities = { "kargath" }, temper = { "gruff", "steady" }, values = { "loyal", "brave", "protective" },
  notices = { "class", "race" },

  impression = {
    first = "What little he says comes out like a wall coming down.",
    third = "{name} met Grunt Gargal, a towering orc grunt of the Kargath Expeditionary Force.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You. Good. Stand by me on the wall, {class}, and we will both see the morning." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. Stand somewhere else, because I do not want you at my back." },
    { id = "g_default", text = "Lok'tar. You stand behind me if anything comes over that ridge, understand?" },
    { id = "g_back", when = { metBefore = true }, text = "Lok'tar. You still stand, which is good." },
  },

  notice = {
    { id = "n_warrior", cat = "class", when = { class = "WARRIOR" },
      text = "So you fight up close. Let me see your shield arm; if it's not sore, you're not using it right." },
    { id = "n_small", cat = "race", when = { race = { "Troll", "Scourge" } },
      text = "You're thin. That's fine; you can stand behind me, and there's plenty of room back there." },
  },

  start = "hello",
  nodes = {
    gr_rations = {
      lines = {
        { id = "gr_rations_l", narr = "He thumps the empty pot hanging from his belt.", text = "Whatever the wagons bring from Orgrimmar, and whatever we can catch on the rocks, which is mostly buzzard and sometimes coyote. Nothing grows in the Badlands except trouble. When the wagons are late, we share what is left, and some grunts like that rule less than others." },
      },
      choices = {
        { text = "What does buzzard taste like?", next = "gr_ra_buzz" },
        { text = "Who decides how the food is shared?", next = "gr_ra_share" },
        { text = "Every grunt eats the same, from the Warlord down. That's honor.", next = "gr_ra_even", fx = { align = { honor = 1 } } },
        { text = "The strongest fighters should eat first. Hungry grunts fight poorly.", next = "gr_ra_strong", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    gr_ra_buzz = {
      lines = { { id = "gr_ra_buzz_l", text = "Like an old boot that has been angry its whole life. You chew it until your jaw hurts, and then you swallow it anyway, because the ridge does not care if you are hungry. Amakkar says it is good with salt, but Amakkar is a liar." } },
      choices = {
        { text = "I'll bring you something better next time.", next = "BACK", reply = "Bring boar. For boar, I will stand in front of you for a whole day.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    gr_ra_share = {
      lines = { { id = "gr_ra_share_l", text = "The Warlord does, and he eats from the same pot as the rest of us, which is why nobody argues with him. Last winter the wagons were nine days late, and he gave his own share to the wounded. He was thinner than me by the end, and I am not thin." } },
      choices = {
        { text = "That's a leader worth following.", next = "BACK", reply = "He is. That is why I stand here." },
        { text = "Let me take this another way.", next = "BACK" },
      },
    },
    gr_ra_even = {
      lines = { { id = "gr_ra_even_l", text = "Yes. A grunt who eats while his brother starves is no brother, and I would not want him at my side when the Dark Irons come. Hunger is lighter when everyone carries a piece of it." } },
      choices = {
        { text = "Well said, Gargal.", next = "BACK", reply = "I say little, so I try to make it count.", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    gr_ra_strong = {
      lines = { { id = "gr_ra_strong_l", text = "Then who eats last? The wounded, who cannot fight, or the shaman, who keeps them breathing? I knew grunts who thought like you in the old Horde, and they grew fat while the rest of us grew bitter. Eat with your brothers, or eat alone." } },
      choices = {
        { text = "Maybe I spoke too quickly.", next = "BACK", reply = "Maybe. Think on it the next time you are hungry." },
        { text = "There's something else I'd like to ask.", next = "BACK" },
      },
    },
    dd_gg_kos = {
      lines = {
        { id = "dd_gg_kos1", text = "Not much one at a time, maybe. But they come at night with blasting powder and fire, and they don't stop when they bleed, and I've put four friends in the dirt behind this wall. Don't get easy with them." },
      },
      choices = {
        { text = "A grunt who leaves his post shames the whole wall.", next = "BACK", reply = "Yes. I have stood here three winters, and I will stand three more.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "A smart grunt runs when the dragons come. Walls are for fools.", next = "BACK", reply = "Then run, and I will tell the Warlord where you went.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "You're right. I'll stay wary of them.", next = "BACK", reply = "Good. Wary grunts get old, and old grunts get to complain about young ones.", fx = { align = { order = 1 } } },
        { text = "Let them come. I'll meet them head on.", next = "BACK", reply = "Then stand next to me when they do, and we'll see how far head on gets you.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Gargal, grunt of Kargath. When the Dark Irons come, I stand in front, and they hit my shield instead of the ones behind me, and that's my whole job." },
        { id = "dd_kos", when = { questDone = TODO_QUEST("KILL ON SIGHT: Dark Iron Dwarves") },
          text = "The Warlord says you hunted Dark Irons off his poster. That's fewer of them hitting my shield, so I owe you, and I don't say that to many." },
      },
      again = {
        { id = "h_again", text = "I'm rooted here like the rock, and I'll stay that way till sundown. Ask it." },
        { id = "h_again2", text = "Speak. I'm listening, but my shield's facing the ridge." },
      },
      choices = {
        { text = "What do grunts eat out here in the Badlands?", next = "gr_rations" },
        { text = "The Dark Irons weren't much, Gargal.", next = "dd_gg_kos", when = { questDone = TODO_QUEST("KILL ON SIGHT: Dark Iron Dwarves") } },
        { text = "Tell me about your shield.", next = "shield" },
        { text = "What do you fight for, Gargal?", next = "fight" },
        { text = "Who are you protecting?", next = "protect" },
        { text = "What comes over that ridge?", next = "gg_ridge" },
        { text = "Who leads Kargath?", next = "gg_lead" },
        { text = "Do you ever sit down, Gargal?", next = "w9_sit" },
        { text = "Lok'tar, Gargal.", next = "END" },
      },
    },

    w9_sit = {
      lines = { { id = "w9_sit_d", text = "At night, when the next grunt takes the shield. Then I eat, and I sleep, and I dream about the ridge, so I suppose I never really get off it." } },
      choices = {
        { text = "What do you dream about?", next = "w9_sit2" },
        { text = "You need a proper rest.", next = "BACK", reply = "I sleep when I must. But I dream of the ridge, so it isn't much of a rest." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    w9_sit2 = {
      lines = { { id = "w9_sit2_d", text = "Dark Irons coming over the ridge, and me not there to meet them. When I wake, I come back out early, and the night grunt is always glad to see me, so maybe the dream is a good one after all." } },
      choices = {
        { text = "It means you care.", next = "BACK", reply = "Hm. Maybe. Don't tell the others." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    gg_ridge = {
      lines = {
        { id = "gg_ridge_1", text = "Dark Irons from the south, and the ogres from the hills, and once a dragon, though it did not land. I stood here with my shield up and watched it fly over, and it did not come back." },
      },
      choices = {
        { text = "A dragon? Here?", next = "gg_dragon" },
        { text = "I'd stand behind you for that.", next = "BACK", reply = "Good, there's room." },
      },
    },
    gg_dragon = {
      lines = {
        { id = "gg_dragon_1", text = "From the Lethlor Ravine in the east, where the scouts say dragons nest among old bones. I do not know what they want, and I do not need to know, so I keep my shield up." },
      },
      choices = {
        { text = "Shield up. Good advice.", next = "BACK" },
        { text = "Let me take this another way, Gargal.", next = "BACK" },
      },
    },
    gg_lead = {
      lines = {
        { id = "gg_lead_1", text = "Warlord Goretooth, and he is a hard orc, and a good one. He holds this ground for the Horde, and he sends us to fight the Dark Irons and the Blackrock both, and he never asks us to do what he would not do himself." },
      },
      choices = {
        { text = "You respect him.", next = "gg_respect" },
        { text = "I'm an orc. Goretooth has a fine name.", next = "gg_respect", when = { race = "Orc" } },
      },
    },
    gg_respect = {
      lines = {
        { id = "gg_respect_1", text = "A fine name and a finer orc, and I would die for him, though I hope he does not ask. The Blackrock orcs shame our blood in the mountain to the north, and Goretooth keeps us here to show them the true Horde has not forgotten." },
      },
      choices = {
        { text = "That's a good reason to stand firm.", next = "BACK" },
        { text = "I'd like to talk about something else, Gargal.", next = "BACK" },
      },
    },
    shield = {
      lines = {
        { id = "sh_default", text = "Dark Iron steel, taken off a Dark Iron who didn't need it anymore. It's ugly and it's heavy, and it's turned more blows than any shield in Kargath." },
      },
      choices = {
        { text = "Fitting, to use their steel against them.", next = "BACK", fx = { affinity = 1 } },
        { text = "How many blows has it turned?", next = "shield_count" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    shield_count = {
      lines = {
        { id = "sc_default", text = "I stopped counting after a hundred, when I ran out of scratches to count with. Now I count the dents, and there are fewer of those, because the dents are from the big ones." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK", fx = { trait = { witty = 1 } } },
      },
    },
    fight = {
      lines = {
        { id = "fg_default", text = "For the Warchief, and for the grunts on either side of me. I was a slave in the camps once; now I choose who I stand in front of." },
      },
      choices = {
        { text = "Fighting for comrades is the truest cause.", next = "BACK", reply = "It is. I've carried this shield since the camps, and I've never once raised it for myself. Lok'tar.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "Fight for yourself first. Comrades come and go.", next = "BACK", reply = "Come and go? Only if you let them die. I didn't survive the camps by looking after myself alone.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    protect = {
      lines = {
        { id = "pr_default", text = "Amakkar, mostly, who runs in too fast, and Thunderheart the shaman, who walks in too slow. I stand between them and the axe. I'm the biggest, and I've grown fond of both fools." },
      },
      choices = {
        { text = "Who's Amakkar?", next = "protect_amakkar" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    protect_amakkar = {
      lines = {
        { id = "pa_default", key = true, text = "An initiate, quick with a knife and quicker with his mouth. He'll be a good fighter if he lives, and he'll live if I'm in front of him." },
      },
      choices = {
        { text = "The young need someone to shield them.", next = "BACK", reply = "Amakkar needs it more than most. He'll learn, if I keep him alive long enough.", fx = { align = { order = 1 } } },
        { text = "Let him learn by bleeding. That's how orcs learn.", next = "BACK", reply = "He'll bleed plenty, don't worry. I just mean to make sure he's still alive afterward to remember the lesson.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I went from an internment camp to the Warchief's army to here. I've carried a shield the whole way." } },
    advice = { { id = "tp_ad", text = "Keep your shield up. Your arm gets tired before your enemy does, so train the arm." } },
    _none = { { id = "tp_none", text = "Not my concern. Ask someone who talks more than I do." } },
  },
}

-- Initiate Amakkar: young orc rogue of the Expeditionary Force.
P:NPC {
  key = "bl_amakkar", id = TODO_NPC("Initiate Amakkar"), name = "Initiate Amakkar",
  bible = "bibles/kargath_force.md", role = "soldier", tier = "service",
  communities = { "kargath" }, temper = { "eager", "sharp" }, values = { "ambitious", "cunning" },
  notices = { "class", "level" },

  impression = {
    first = "To him Blackrock Mountain is a door he means to kick down.",
    third = "{name} met Initiate Amakkar, a young and restless orc of the Kargath Expeditionary Force.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You came back! Goretooth still won't let me go up the mountain, but when he does, I'm going with you." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back already? I don't need you to tell me I'm too young for the mountain, so don't start." },
    { id = "g_default", text = "Another one come to look at the mountain? Look all you like; I'm the one who's going in it." },
    { id = "g_back", when = { metBefore = true }, text = "Hey! Did you go up the mountain yet? I'll go with you, if Warlord Goretooth ever lets me." },
  },

  notice = {
    { id = "n_warrior", cat = "class", when = { class = "WARRIOR" },
      text = "A warrior with real dents in the armour. I'd trade this whole watch fire for one of those dents, and I mean that." },
    { id = "n_young", cat = "level", when = { maxLevel = 34 },
      text = "You look about as green as I am, and they still let you walk the Badlands alone. I'll be telling Gargal about that." },
    { id = "n_rogue", cat = "class", when = { class = "ROGUE" },
      text = "Wait, you're a rogue, right? Show me how you hold your knife. No, really, I want to know." },
    { id = "n_vet", cat = "level", when = { minLevel = 55 },
      text = "You've been in the mountain already, haven't you? I can see it on your armour, all the scorch marks." },
  },

  start = "hello",
  nodes = {
    mountain = {
      lines = {
        { id = "mo_default", text = "Every night, from the ridge, with the smoke glowing red underneath like a forge with the door left open. The Dark Irons hold the deeps and the Blackrock orcs hold the spire above, and both of them are enemies of the Warchief." },
      },
      choices = {
        { text = "Earn your place in the mountain with honor, not tricks.", next = "BACK", reply = "I mean to, and they'll sing about it in Orgrimmar when I'm done.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Stab the Blackrock in the back. Glory is for the living.", next = "BACK", reply = "That's not how Grom fought, and it's not how I'll fight either.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Orcs holding the spire? Not Thrall's orcs.", next = "mountain_orcs" },
        { text = "It's an ugly thing to look at every night.", next = "mountain_ugly" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    mountain_orcs = {
      lines = {
        { id = "mor_default", text = "No, they follow Rend Blackhand, who calls himself Warchief and calls Thrall a pretender. Warlord Goretooth says that's why the Force is here at all, because an orc who denies the Warchief is worse than any dwarf." },
      },
      choices = {
        { text = "Orc against orc. That will be a bitter fight.", next = "BACK", fx = { learn = { "blackrock_orcs" } } },
        { text = "I have another question for you.", next = "BACK", fx = { learn = { "blackrock_orcs" } } },
      },
    },
    mountain_ugly = {
      lines = {
        { id = "mu_default", text = "I've stopped noticing, the way you stop noticing a splinter. Razal'blade says the spirits won't go near it, and I've never seen that troll scared of anything else." },
      },
      choices = {
        { text = "Then listen to him before you go running in.", next = "BACK", fx = { trait = { cautious = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    kargath = {
      lines = {
        { id = "kg_default", text = "Warlord Goretooth commands, and Lexlort answers to him and does the shouting. Then there's Thunderheart and Galamav and Razal'blade, who've all been inside, and Gargal, who has been inside twice and mentions it daily." },
      },
      choices = {
        { text = "And the two Forsaken with the Force?", next = "kargath_dead" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    kargath_dead = {
      lines = {
        { id = "kd_default", text = "The Shadowmage and the Hierophant. They keep to their own fire and talk about the mountain as if it were a book they mean to finish, and I carry their water too, though they never seem to drink it." },
      },
      choices = {
        { text = "The Horde takes its allies where it finds them.", next = "BACK" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    spar = {
      lines = {
        { id = "sp_default", text = "Here, now? Lexlort would have my hide for brawling on watch, and then he'd ask who won. Find me behind Greth's stable when the fires are banked, and bring the blunt side of whatever you carry." },
      },
      choices = {
        { text = "Behind the stable, then.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    elders = {
      lines = {
        { id = "el_default", text = "They say the old Horde ruled half the world from that spire, and then they go quiet and look at the fire. I know the demon blood was in it, so I don't ask twice, but I would still like to stand where they stood." },
      },
      choices = {
        { text = "Stand there for Thrall's Horde, and it will mean more.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Amakkar, initiate, though not for long, if I get my chance. Every orc in Kargath has been inside that mountain but me, and I'm sick of hearing about it." },
        { id = "h_rogue", when = { class = "ROGUE" },
          text = "Oh, please, rogue! Teach me something, anything, so I can show Gargal I'm more than a mouth." },
      },
      again = {
        { id = "h_again", text = "Make it quick; Gargal says I talk too much, and he's watching." },
        { id = "h_again2", text = "Nothing to do but sharpen this, and it's already sharp." },
        { id = "h_again3", text = "Still here? Good, because nobody else in this camp lets me finish a sentence." },
      },
      choices = {
        { text = "What's so good about getting inside?", next = "keen" },
        { text = "What's an initiate?", next = "initiate" },
        { text = "Gargal says he stands in front of you.", next = "gargal", when = { heardLine = "bl_gargal.pa_default" } },
        { text = "Patience, Amakkar. Your time will come.", next = "patience" },
        { text = "You can see Blackrock from here, at least.", next = "mountain" },
        { text = "Who gives the orders in Kargath?", next = "kargath" },
        { text = "A blade is only sharp if it's used. Spar with me.", next = "spar", when = { class = { "WARRIOR", "ROGUE" } } },
        { text = "What do the old orcs say of Blackrock, young one?", next = "elders", when = { race = "Orc" } },
        { text = "Good luck, Amakkar.", next = "END" },
      },
    },
    keen = {
      lines = {
        { id = "kn_default", text = "That's where the honour is! And the loot, and the stories. My father fought at Blackrock in the old war. I want a story of my own to tell him, one he hasn't already told me." },
      },
      choices = {
        { text = "Glory is worth chasing while you're young.", next = "BACK", reply = "It is! That's what I keep telling Gargal, and he keeps telling me to sit down. You understand, at least.", fx = { align = { order = -1 } } },
        { text = "Glory gets young orcs killed. Wait for orders.", next = "BACK", reply = "Wait for orders? I've been waiting for months! Fine, fine, I'll wait, but I won't like it.", fx = { align = { order = 1 } } },
        { text = "Your father fought at Blackrock?", next = "keen_father" },
      },
    },
    keen_father = {
      lines = {
        { id = "kf_default", text = "In the Horde of Doomhammer, when the mountain was ours. He doesn't talk about it much, which means it was either very good or very bad, and I mean to find out which." },
      },
      choices = {
        { text = "Some stories are best left untold.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    initiate = {
      lines = {
        { id = "in_default", text = "The one who carries the water and keeps the watch fires going, and gets told 'next time' every time. It means I'm in the Force, but nobody trusts me with anything sharp, except this." },
      },
      choices = {
        { text = "Everyone starts carrying water.", next = "BACK", reply = "Even Gargal? I can't picture it, but all right, I'll carry the water a bit longer. Not forever, though!", fx = { align = { honor = 1 } } },
        { text = "Don't wait to be trusted. Take your chance.", next = "BACK", reply = "I've been saying it, and nobody listens! Next time they go up the mountain, I'm going with them.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    gargal = {
      lines = {
        { id = "gg_default", text = "He said that? The big lump. He says I run in too fast, and I say he walks in too slow, and somehow we both come back. I'll never tell him I'm glad he's there, so don't you either." },
      },
      choices = {
        { text = "Your secret's safe with me.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    patience = {
      lines = {
        { id = "pt_default", text = "Everyone says that, and they all say it the same way, like they've been saving it up. I'll be patient when I'm old and grey, and not a day before." },
      },
      choices = {
        { text = "Then at least be careful.", next = "BACK", fx = { trait = { cautious = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },

  topics = {
    blackrock_orcs = { { id = "tp_br", text = "Rend Blackhand's orcs, up in the spire, who never bent the knee to Thrall. Goretooth wants them broken, and I want to be there when it happens." } },
    background = { { id = "tp_bg", text = "I was born in the camps, raised in Durotar and sent out here to fetch water. Glorious, isn't it?" } },
    advice = { { id = "tp_ad", text = "Keep your knife sharp. You never know when someone's going to finally let you use it." } },
    _none = { { id = "tp_none", text = "No idea. Ask Gargal; he doesn't know either, but he'll take longer to say so." } },
  },
}
