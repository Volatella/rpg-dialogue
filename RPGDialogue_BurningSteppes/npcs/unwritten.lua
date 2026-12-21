-- Burning Steppes: folk a roster scan found with no conversation yet. Voice: bibles/burningsteppes.md
local P = RPGDialogueAPI:Pack("rpgd.burningsteppes")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Expeditionary Priest: Ironforge dwarf priests camped at Draco'dar in the far southwest of the Steppes.
P:NPC {
  key = "bs_expeditionary_priest", id = TODO_NPC("Expeditionary Priest"), name = "Expeditionary Priest",
  bible = "bibles/burningsteppes.md", role = "priest", tier = "service",
  communities = { "dracodar" }, temper = { "steady", "warm" }, values = { "faith", "duty" },
  notices = { "class" },
  impression = {
    first = "A dwarf priest of the Ironforge expedition camped at Draco'dar, as far from any road as a dwarf can get in the Burning Steppes. Soot sat in every line of the priest's face.",
    third = "{name} met an Ironforge expeditionary priest at Draco'dar in the Burning Steppes.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Light love ye, ye've found us a third time! I'll start believin' the Light sends ye on purpose, an' I'll thank it proper tonight." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ye've found Draco'dar again, more's the pity. The Light bids me bless ye, an' so I will, but I'll keep it short." },
    { id = "g_default", text = "Light's blessing on ye, traveller, an' how in the world did ye find us out here? Nobody comes to Draco'dar but dragons an' the odd lost gryphon." },
    { id = "g_back", when = { metBefore = true }, text = "Ye found us twice! Either ye've a fine sense o' direction or the Light's playin' a joke on the both of us." },
  },
  notice = {
    { id = "n_priest", cat = "class", when = { class = "PRIEST" },
      text = "A fellow servant o' the Light! Ye'll understand, then, why a priest walks wi' the diggers, for there's no place in the world that needs blessin' more than this." },
  },
  start = "hello",
  nodes = {
    x8_draco = {
      lines = {
        { id = "x8_draco_1", text = "Black dragonkin, more's the pity, an' their whelps an' their nesting caves, so we camp close enough tae watch an' far enough tae run. The League wants tae know what the black flight's breeding out here, an' somebody has tae count the eggs an' live tae report it." },
      },
      choices = {
        { text = "Counting dragon eggs sounds like a fine way to die.", next = "BACK", reply = "Aye, it might be, but somebody has tae count them. There's more every season." },
        { text = "What have you learned so far?", next = "x8_draco2" },
        { text = "Leave the dragons be. Ask ye something else.", next = "BACK" },
      },
    },
    x8_draco2 = {
      lines = {
        { id = "x8_draco2_1", text = "There's more of 'em every season, an' they're no' just wild beasts. Somebody organises them, the way a captain drills soldiers, an' the scholars back in Ironforge didnae like it one bit when I wrote that in my last letter." },
      },
      choices = {
        { text = "Someone in the mountain gives them orders, then.", next = "BACK", reply = "Seems so, an' I'll leave it tae braver dwarves than me tae find out who." },
      },
    },
    x8_burn = {
      lines = {
        { id = "x8_burn_1", text = "Cold water first, if we've any, then a salve o' silverleaf an' goose grease, then a prayer, an' I'll no' tell ye which does the most good, because I've never been sure. The fire here burns deeper than an ordinary forge burn, so it takes all three." },
        { id = "x8_burn_2", when = { class = "PRIEST" }, text = "Cold water, silverleaf salve, then the Light, an' ye'll have felt how it pulls against the fire in these wounds, being a priest yerself. The Steppes' fire burns deeper than a forge's, so I use all three an' trust none alone." },
      },
      choices = {
        { text = "The Light can't do it alone?", next = "x8_burn2" },
        { text = "Salve and prayer together. That's honest work.", next = "BACK", reply = "Honest an' tiring. My old teacher used tae say the Light helps them that wash their hands." },
      },
    },
    x8_burn2 = {
      lines = {
        { id = "x8_burn2_1", text = "The Light does what it does, but a man wi' a clean, cool burn mends faster than one wi' a dirty one, prayer or no. My old teacher in Ironforge used tae say the Light helps them that wash their hands, an' I've never once found her wrong." },
      },
      choices = {
        { text = "Wise words. I'll wash my hands.", next = "BACK", reply = "Do. The Light'll thank ye for it, an' so will I." },
      },
    },

    hello = {
      lines = { { id = "h_default", text = "We're the expedition's priests, sent from Ironforge to keep the diggers whole an' their spirits up. The Steppes burn day an' night, an' between the Blackrock orcs an' the black dragons, there's always someone in need o' mendin'." } },
      again = { { id = "h_again", text = "Aye, what else? Speak up over the diggers; they sing louder the deeper they go." } },
      choices = {
        { text = "The Light walks with the diggers, even this near the dragons.", next = "BACK", reply = "Aye, it does, an' I'd not be out here if I didnae believe it with my whole heart.", fx = { align = { light = 1 } } }, -- dp_stance
        { text = "No prayer will stop a dragon. Trust your axes instead.", next = "BACK", reply = "Axes are fine things, friend, but I've seen what's left of the lads who trusted only that.", fx = { align = { light = -1 } } }, -- dp_stance
        { text = "What is the expedition looking for here?", next = "dig" },
        { text = "How do you keep faith in a place like this?", next = "faith" },
        { text = "The Steppes look dead from the air.", next = "steppes" },
        { text = "Who leads the expedition?", next = "xlead" },
        { text = "Have the black dragons attacked you?", next = "xdragons" },
        { text = "What do you think of the Dark Irons?", next = "xdark" },
        { text = "I'm a dwarf too. How can I help?", next = "BACK", when = { race = "Dwarf" }, reply = "Bless ye, cousin. Bring water if ye can find it, an' a strong arm for the diggers. Every pair o' hands is worth a prayer out here." },
        { text = "Have you lost anyone out here?", next = "ylost" },
        { text = "Who do you pray for?", next = "ypray" },
        { text = "What do the diggers do of an evening?", next = "w9_eve" },
        { text = "What lies at Draco'dar, that you camp beside it?", next = "x8_draco" },
        { text = "How do you treat the burns the diggers get?", next = "x8_burn" },
        { text = "Light keep you.", next = "END" },
      },
    },

    w9_eve = {
      lines = { { id = "w9_eve_d", text = "Sing, mostly, an' badly, an' drink the one mug o' ale the expedition allows, which they make last longer than ye'd believe. Then they tell stories about the Dark Irons an' the dragons, each one worse than the last, till somebody's too frightened to sleep an' comes to me." } },
      choices = {
        { text = "What do you tell them?", next = "w9_eve2" },
        { text = "Do they ever manage to sleep?", next = "w9_eve2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    w9_eve2 = {
      lines = { { id = "w9_eve2_d", text = "I tell 'em the Light's watched over worse places than this, an' that they've a priest who stays up all night anyway, so they may as well sleep. Most of 'em do, eventually, an' I sit by the fire an' listen to the mountain rumble till dawn." } },
      choices = {
        { text = "They're lucky to have you.", next = "BACK", reply = "I'm lucky to have them, an' I tell the Light so every night." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    dig = {
      lines = { { id = "d_default", text = "Old things, an' answers about them, the way the Explorers' League is always after. There were dwarves in these lands before Thaurissan's folly set them burnin', an' we'd like to know what's left before the dragons take it all." } },
      choices = {
        { text = "Some ruins should stay buried.", next = "BACK", reply = "Mebbe some should, but I'd rather know what's under my feet than guess. Ignorance never saved a dwarf yet.", fx = { align = { order = 1 } } },
        { text = "Dig it all up. History belongs to Ironforge.", next = "BACK", reply = "Och, ye sound like the League, an' I'll not argue wi' ye. Just mind ye don't dig up a dragon.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    faith = {
      lines = { { id = "f_default", text = "Same as anywhere, one prayer at a time. When a lad comes in wi' burns from Blackrock Mountain an' walks out again on his own feet, I don't need a sermon to tell me the Light's still here." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    steppes = {
      lines = { { id = "s_default", text = "Dead an' burnin', aye, ever since the Dark Irons called up Ragnaros an' the mountain split open. Morgan's Vigil holds the east, an' we hold this wee corner, an' the rest belongs to the orcs an' the flame." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    xlead = {
      lines = {
        { id = "xxlead_0", text = "The League sends a leader, but out here it's the diggers who decide where to dig an' the priests who decide when to stop. We argue about it every night, cheerfully enough." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xdragons = {
      lines = {
        { id = "xxdragons_0", text = "Twice, from above, wi' fire. We lost a tent an' a good mule, an' two diggers were burned badly. I've seen dragon-fire wounds that wouldnae heal for weeks." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xdark = {
      lines = {
        { id = "xxdark_0", text = "They're dwarves, same as us, an' they chose fire over the mountain's heart. Some o' my brothers say they're beyond the Light. I'm not so sure. Are they?" },
      },
      choices = {
        { text = "No one is beyond the Light. Not even them.", next = "BACK", reply = "That's my heart's answer too. It's a hard one to keep, out here.", fx = { align = { light = 1 } } },
        { text = "They chose Ragnaros. Let them burn with him.", next = "BACK", reply = "Aye, many would agree. I'll pray for them anyway.", fx = { align = { light = -1 } } },
      },
    },
  
    ylost = {
      lines = {
        { id = "yexpedi_ylost_d", text = "Two, this season. A digger crushed in a tunnel collapse, an' a young priest who went out alone tae help a wounded scout. The scout lived. The priest didnae. I buried him by the camp, under a cairn o' black stone." },
      },
      choices = {
        { text = "Was it right for him to go alone?", next = "yright" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    yright = {
      lines = {
        { id = "yexpedi_yright_d", text = "The expedition leader says nae, that he broke the rule an' paid for it. I say he did what a priest should do, an' the rule was wrong. We've argued about it every night since. Neither of us is winnin'." },
      },
      choices = {
        { text = "The rule keeps priests alive. He broke it.", next = "BACK", reply = "Aye, the rule's the rule. Maybe I'm only grievin'.", fx = { align = { order = 1 } } },
        { text = "He did right. A priest goes where he's needed.", next = "BACK", reply = "Thank ye. I'll tell his mother that, when I write.", fx = { align = { order = -1 } } },
      },
    },
    ypray = {
      lines = {
        { id = "yexpedi_ypray_d", text = "For the diggers, for the dead, an' for the Dark Irons, though I'll nae say that last one too loud. Every soul under the Light, even the ones who turned from it. Especially those, maybe." },
        { id = "yexpedi_ypray_v0", when = { class = "PRIEST" }, text = "For the diggers, for the dead, an' for the Dark Irons, quietly. Ye're a priest yerself, so ye'll know. The ones who turned from the Light need it most." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    dracodar = { { id = "yexpedi_tp_dracodar", text = "Draco'dar's the most dangerous dig in the Steppes. We're here because the League says it's worth it." } },
    morgans_vigil = { { id = "yexpedi_tp_morgans_vigil", text = "Morgan's Vigil holds the east of the Steppes. Good folk, though they're more soldiers than scholars." } },

    dark_irons = { { id = "tp_xdark_irons", text = "Our kin, lost to fire. I pray for them, though they'd laugh at it." } },
    explorers_league = { { id = "tp_xexplorers_league", text = "Fine folk, if a bit too eager to dig where they shouldnae." } },
    background = { { id = "tp_bg", text = "Ironforge raised me an' the Light called me, an' the expedition sent me somewhere hot." } },
    _none = { { id = "tp_none", text = "Healin's my work, no' scholarship, friend. Ask the diggers, they never stop talkin'." } },
  },
}

-- Elder Dawnstrider: an ancestor spirit honoured during the Lunar Festival. She stands, improbably, at Flame Crest in the ash of the Burning Steppes.
P:NPC {
  key = "bs_elder_dawnstrider", id = 15585, name = "Elder Dawnstrider", gender = "female",
  role = "questgiver", tier = "quest",
  temper = { "serene", "patient" }, values = { "ancestors", "tradition" },
  notices = { "race", "travel" },
  impression = {
    first = "A tauren spirit, very far from the plains, standing in the ash.",
    third = "{name} paid respects to Elder Dawnstrider, an elder spirit honoured at the Lunar Festival.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return to the old walker in the ash, and my heart is lifted. The Earth Mother walks with you, child, as I always hoped." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You return to the ash, {class}. I will greet you as the festival asks, though the Earth Mother has shown me little of you." },
    { id = "g_default", text = "Even here, in all this smoke, the new year comes. Welcome, {class}, to an old walker's strange resting place." },
    { id = "g_festival", when = { holiday = "lunar" }, text = "The year turns, and the festival lanterns burn even in this ash. You walked through the Steppes to honor an old wanderer, {class}, and I will carry that with me on every road." },
    { id = "g_back", when = { metBefore = true }, text = "You return to the ash and the old walker. The Earth Mother is patient, and I have learned to be." },
    { id = "g_done", when = { questDone = TODO_QUEST("Dawnstrider the Elder") }, text = "My coin is yours already. Carry it out of this burnt land and somewhere green." },
  },
  notice = {
    { id = "n_race", cat = "race", when = { race = "Tauren" }, text = "A child of the plains, here among the dragons and the fire? You are braver than you are sensible." },
  },
  start = "hello",
  nodes = {
    x8_crest = {
      lines = {
        { id = "x8_crest_1", text = "The mountain, first, black and smoking, where the orcs who would not follow Thrall still beat their drums. Then the little camp here, where the Horde keeps watch on them, and beyond it the ash plains stretching to the Redridge peaks, which were once the colour of dawn." },
        { id = "x8_crest_2", when = { faction = "Horde" }, text = "The mountain, first, where the orcs who would not follow your Warchief still beat their drums. Then this little camp of yours, keeping watch on them, and beyond it ash to the Redridge peaks, which were once the colour of dawn." },
      },
      choices = {
        { text = "Does it grieve you, looking at it?", next = "x8_crest2" },
        { text = "The Horde watches its lost brothers. That's fitting.", next = "BACK", reply = "Fitting, yes, {class}. The Earth Mother remembers what the Blackrock were before the fire took them, and so should we." },
        { text = "I'll look for myself later. Let me ask another thing.", next = "BACK" },
      },
    },
    x8_crest2 = {
      lines = {
        { id = "x8_crest2_1", text = "It grieves me and it teaches me, as old roads do. A walker learns that no land stays the same, {class}, and the ones who love a place best are the ones who keep visiting it when it has nothing pretty left to show them." },
      },
      choices = {
        { text = "Then I'll keep visiting the places I love.", next = "BACK" },
      },
    },
    x8_road = {
      big = true,
      lines = {
        { id = "x8_road_1", text = "That is not for an elder to say, though I will tell you what I see: a walker who has come far through fire to honour the dead. Tell me, when you reach the end of a road, do you look back, or forward?" },
      },
      choices = {
        { text = "Back. The road behind teaches me where I am.", next = "BACK", reply = "The elders walked so, and the old ways will guide you.", fx = { align = { order = 1 } } },
        { text = "Forward. What's behind me is already done.", next = "BACK", reply = "As the young walk, and you will find roads that I never did.", fx = { align = { order = -1 } } },
        { text = "Which did you do?", next = "x8_road2" },
      },
    },
    x8_road2 = {
      lines = {
        { id = "x8_road2_1", text = "Both, and neither well, which is why my staff has so many notches. I looked back too long at Mulgore and forward too long at the next horizon, and the only time I stood still was the night I finally lay down." },
      },
      choices = {
        { text = "Perhaps standing still is its own road.", next = "BACK" },
      },
    },

    hello = {
      narr = "She looks out over the blackened Steppes, and the ash does not settle on her.",
      lines = { { id = "h_default", text = "I am Elder Dawnstrider, and in life I walked every road a tauren could find, from the Barrens to the far mountains. The Lunar Festival honours me, and it seems my wandering did not stop when my heart did." } },
      again = { { id = "h_again", text = "A walker always has time to talk, {class}." } },
      choices = {
        { text = "Who were you, in life?", next = "life" },
        { text = "What is the Lunar Festival, Elder?", next = "festival" },
        { text = "I have come to pay my respects.", next = "respects" },
        { text = "My people fought orcs here once, Elder.", next = "kin", when = { faction = "Alliance" } },
        { text = "What was the strangest road you walked?", next = "yroad" },
        { text = "Why see this place, of all places?", next = "ywhy" },
        { text = "What do you carry with you, walker?", next = "w9_staff" },
        { text = "What do you see from Flame Crest, Elder?", next = "x8_crest" },
        { text = "Where do you think my road leads, Elder?", next = "x8_road" },
        { text = "Rest well, Elder.", next = "END" },
      },
    },

    w9_staff = {
      lines = { { id = "w9_staff_d", text = "Only this staff, {class}, which has a notch cut for every road I walked in life, and there are a great many notches. My grandson carved the first one for me when I left Mulgore, and I carved the rest myself, slowly, as tauren do everything." } },
      choices = {
        { text = "Which notch is your favourite?", next = "w9_staff2" },
        { text = "That's a great many roads.", next = "BACK", reply = "A great many, and every one taught me something. My legs remember them all, even when I do not." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    w9_staff2 = {
      lines = { { id = "w9_staff2_d", text = "The small one near the top, for the road to Moonglade, where I first saw kaldorei and tauren dancing under the same moon. Every road teaches something, and that one taught me that the world is wider and kinder than a young walker believes." } },
      choices = {
        { text = "I'll remember that, Elder.", next = "BACK", reply = "Then my staff has done its work. Walk well, {class}." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    life = {
      lines = { { id = "l_default", text = "I walked at dawn and slept at dusk, and I saw more of this world than most of my people ever will. I saw these Steppes green, before the Dark Iron fire burned them, and I grieve for them still." } },
      choices = {
        { text = "And what holds you here now?", next = "holds" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    holds = {
      lines = { { id = "ho_default", text = "My wandering holds me, and those who remember my stories. Somewhere there is a young tauren who heard of me and decided to see the world; while that one walks, so do I." } },
      choices = {
        { text = "The old ways deserve honour. I'm glad they're kept.", next = "BACK", reply = "Good. Respect for the old ones is a road too, and it leads somewhere warm.", fx = { align = { order = 1 } } },
        { text = "The dead should rest. The living make their own way.", next = "BACK", reply = "Make your own way, then, but walk it at dawn. That is the best advice an old wanderer has.", fx = { align = { order = -1 } } },
      },
    },
    festival = {
      lines = { { id = "f_default", text = "The festival comes at the turning of the year under the full moon, when every people honours its elders. The living give us their respect, and we give them a little luck and the coin of our line." } },
      choices = {
        { text = "What draws the elders to Moonglade?", next = "moonglade" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    moonglade = {
      lines = { { id = "m_default", text = "Moonglade is where the festival burns brightest, and every elder feels it calling. I will go, in time, but I wanted to see one more strange land first." } },
      choices = { { text = "Then I'll look for you there. Something else.", next = "BACK" } },
    },
    respects = {
      lines = { { id = "r_default", text = "Then I thank you for coming all this way through the fire, and I give you the coin of my line. Walk well, and walk out of here soon." } },
      choices = {
        { text = "Your memory will be kept, Elder.", next = "END", fx = { affinity = 1 } },
        { text = "Something else first.", next = "BACK" },
      },
    },
    kin = {
      lines = { { id = "k_default", text = "Your grandfathers and mine stood on opposite sides of more than one war. Tonight there are only the honoured dead, and the living who remember them." } },
      choices = { { text = "I'll remember that. Something else.", next = "BACK" } },
    },
  
    yroad = {
      lines = {
        { id = "yelderd_yroad_d", text = "A road through the Searing Gorge, before it was searing, when the dwarves still mined it peacefully. I walked it with a dwarf trader who taught me a drinking song. I have forgotten the words, but I remember the tune." },
        { id = "yelderd_yroad_v0", when = { race = "Dwarf" }, text = "A road through the Searing Gorge, before it burned, with a dwarf trader of your people. He taught me a drinking song. Perhaps you know it. I remember only the tune." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    ywhy = {
      lines = {
        { id = "yelderd_ywhy_d", text = "I seek true places, child, not only beautiful ones. I saw this land green, long ago, and I wanted to see what fire had made of it. It is terrible, but there is a strange beauty in it too." },
      },
      choices = {
        { text = "Is there beauty in ruin?", next = "yruin" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    yruin = {
      lines = {
        { id = "yelderd_yruin_d", text = "The young shaman say no, that the land weeps and should not be gazed upon. The old walkers say every place deserves to be seen, even broken ones. What do you say?" },
      },
      choices = {
        { text = "Every place deserves to be seen and remembered.", next = "BACK", reply = "A walker at heart, child. I am glad to have met you.", fx = { align = { light = 1 } } },
        { text = "The young shaman are right. Let it weep alone.", next = "BACK", reply = "Perhaps. But a wound that no one sees is a wound that never heals.", fx = { align = { light = -1 } } },
      },
    },
  },
  topics = {
    steppes = { { id = "yelderd_tp_steppes", text = "The Burning Steppes were green once, with rivers. I remember them, and I mourn them." } },
    wandering = { { id = "yelderd_tp_wandering", text = "A wanderer's heart is never satisfied, even in death. That is a gift, and a curse." } },

    _none = { { id = "tp_none", text = "I never walked that road, {class}. Perhaps you will." } },
  },
}

-- Elder Rumblerock — Rumblerock the Elder
P:NPC {
  key = "road_elder_rumblerock", id = TODO_NPC("Elder Rumblerock"), name = "Elder Rumblerock",
  role = "elder", tier = "quest",
  impression = {
    first = "A low rumble accompanies each chuckle.",
    third = "{name} paid respects to Elder Rumblerock.",
  },
  greetings = {
    { id = "g_first", text = "A little ash on the tongue tells you the wind has turned." },
    { id = "g_back", when = { metBefore = true }, text = "Aye, I know that step. Come closer to the light." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "A little ash on the tongue tells you the wind has turned. On the Burning Steppes we used to taste our way home." },
        { id = "h_return", when = { metBefore = true }, text = "There's ash on your shoulders again. Turn and let the wind take it." },
      },
      again = { { id = "h_again", text = "An old stone has a tale or two left in it." }, { id = "h_more", text = "Ask away while the lanterns burn." } },
      choices = {
        { text = "Could you really find your way in all this smoke?", next = "detail" },
        { text = "How should I honour the elders?", next = "place" },
        { text = "How long may I stay?", next = "story" },
        { text = "May my companion share the blessing?", next = "closer", when = { class = "HUNTER" } },
        { text = "I'll remember you, Elder.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "I could follow the slope of the land with my boots. One foot higher than the other meant I was on the right path." } },
      choices = {
        { text = "Did you ever get lost?", next = "more" },
        { text = "There was something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Make the journey and greet each one in person. A coin is a little reminder of the road you shared." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "Long enough to warm another traveller with a welcome when I am gone. We elders must leave that part to you." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "Once I walked straight into a neighbour's supper. We both agreed I ought to get lost more often." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
        { text = "I'll remember you, Elder.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "All who walked beside you have earned a place at your side." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "I'll remember you, Elder.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "Even a long life leaves a few mysteries." } } },
}

-- Franklin the Friendly
P:NPC {
  key = "road_franklin_the_friendly", id = TODO_NPC("Franklin the Friendly"), name = "Franklin the Friendly",
  role = "citizen", tier = "service",
  impression = {
    first = "His smile never reaches his eyes.",
    third = "{name} spoke with Franklin the Friendly.",
  },
  greetings = {
    { id = "g_first", text = "A fine day for a solitary walk in the Burning Steppes." },
    { id = "g_back", when = { metBefore = true }, text = "It's good to see a familiar face." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "A fine day for a solitary walk in the Burning Steppes. You are travelling alone, I hope?" },
        { id = "h_return", when = { metBefore = true }, narr = "His smile never reaches his eyes.", text = "It's good to see a familiar face." },
      },
      again = { { id = "h_again", text = "What else did you want to ask?" }, { id = "h_more", text = "Go on, I'm listening." } },
      choices = {
        { text = "Does the company trouble you?", next = "detail" },
        { text = "Aren't you afraid out here?", next = "place" },
        { text = "I'll be going now.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "I do my best thinking when there is nobody about to interrupt. A hunter with a bow will understand that." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Of what, precisely? *Franklin's smile widens as a gust of hot wind lifts the ash between you.*" } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
        { text = "I'll be going now.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I couldn't tell you, I'm afraid." } } },
}
