-- Ashenvale's Horde outposts, the folk we had missed. Zoram'gar Outpost: Je'neu Sancrea (Earthen Ring),
-- Marukai and Mitsuwa (Darkspear), Muglash (Vorsha the Lasher). Splintertree Post: Locke Okarr (Warsong
-- Supplies), Innkeeper Kaylisk, Vhulgra (wind riders) and Qeeju (stables). Classic only.
-- Voice: bibles/horde_outposts.md
local P = RPGDialogueAPI:Pack("rpgd.ashenvale")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Je'neu Sancrea
---------------------------------------------------------------------------
P:NPC {
  key = "jeneu", id = TODO_NPC("Je'neu Sancrea"), name = "Je'neu Sancrea", title = "The Earthen Ring",
  bible = "bibles/horde_outposts.md", role = "questgiver", tier = "quest",
  communities = { "zoramgar" }, temper = { "calm", "earnest" }, values = { "wise", "devout" },
  notices = { "class", "race" },

  impression = {
    first = "He listens to the sea the way others listen to gossip.",
    third = "{name} met Je'neu Sancrea, a troll shaman of the Earthen Ring at Zoram'gar Outpost who watches Blackfathom Deeps.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, you come back, mon, an' da water be calmer for it. Come, stand by me an' listen; da spirits be glad of you too." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You come back. Da water be uneasy around you today, mon, so say what you need an' let it settle." },
    { id = "g_hello", text = "Da water be uneasy today, mon. Come, stand by me and listen to it a while." },
    { id = "g_back", when = { metBefore = true }, text = "Walk in peace, friend. Da spirits remember you, mon, and dis troll does too." },
    { id = "g_mastok", when = { questDone = TODO_QUEST("Je'neu of the Earthen Ring") },
      text = "Mastok sent you all dis way from Splintertree? He be a hard orc, but he know when a thing need a shaman and not an axe." },
    { id = "g_alli", when = { faction = "Alliance" }, text = "You be far from your own people, stranger, and closer to mine than is wise. Speak, then go." },
  },

  notice = {
    { id = "n_sham", cat = "class", when = { class = "SHAMAN" },
      text = "Da elements walk with you, I can feel dem. Water most of all, I think, or maybe dat be only da sea talking." },
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "One of da Earth Mother's children. Your people listen to da land almost as well as da Ring does, and I don't say dat lightly." },
  },

  start = "hello",
  nodes = {
    dd_naga = {
      lines = {
        { id = "ddn_default", text = "Somethin' in Blackfathom Deeps be callin' dem, and de water spirits be cryin' about it. De naga be old, older than de Horde, and dey come from under de sea where no shaman go. So we watch, mon, and we kill dem when dey come too close." },
      },
      choices = {
        { text = "Then we should go into Blackfathom and end it.", next = "BACK", reply = "Brave talk, and maybe one day you do it. Go wit' friends, and listen to de water before you go too deep." },
        { text = "Let me take this another way, Je'neu.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_naga", tags = { "news" }, when = { questDone = TODO_QUEST("Naga at the Zoram Strand") }, text = "Marukai say you cut down many naga on de strand for her. De water spirits be quieter tonight, and I be thinkin' dat not a coincidence." },
        { id = "h_default", key = true,
          text = "I be Je'neu Sancrea, of da Earthen Ring. Something stir in Blackfathom Deeps, north along da strand, and da water spirits be crying out about it, so I come here to listen and to answer." },
        { id = "h_ruins", tags = { "news" }, when = { questActive = TODO_QUEST("Amongst the Ruins") },
          text = "The Twilight's Hammer be in the Moonshrine Ruins, deep in Blackfathom, bendin' the elements to their will. Find da fathom stone in the water there and bring me its core, and the Ring may yet undo what dey be doing." },
        { id = "h_aku", tags = { "news" }, when = { questActive = TODO_QUEST("The Essence of Aku'Mai") },
          text = "The sapphires grow on the cave walls near the entrance of the Deeps, and da naga be cutting them out. Bring me twenty before they get any more, mon, and we see why dey want them so bad." },
        { id = "h_sham", when = { class = "SHAMAN" },
          text = "Ah, you be walkin' wit' da spirits too! Den you already hear what I hear, da water talking too fast and too frightened. Da Ring could use you, if you ever want to walk dat road." },
      },
      again = {
        { id = "h_again", text = "Da sea, she be patient, so I be patient too." },
        { id = "h_again2", text = "I got time between da waves, mon." },
      },
      choices = {
        { text = "How did a Darkspear come to join the Earthen Ring?", next = "je_ring" },
        { text = "What keeps drawing the naga up the Zoram Strand?", next = "dd_naga", when = { questDone = TODO_QUEST("Naga at the Zoram Strand") } },
        { text = "What is the Earthen Ring?", next = "ring" },
        { text = "What's wrong in Blackfathom Deeps?", next = "deeps" },
        { text = "Who are the Twilight's Hammer?", next = "twilight" },
        { text = "What do the naga want with those sapphires?", next = "sapphires" },
        { text = "Why should the Horde care about elf ruins?", next = "xwhy", when = { faction = "Horde" } },
        { text = "The elves pray to their moon. Does anything answer?", next = "moon" },
        { text = "How did you come to the Earthen Ring?", next = "w_ring" },
        { text = "I'll go.", next = "END" },
      },
    },

    je_ring = {
      lines = {
        { id = "jer_default", narr = "He smiles and runs a hand through the shallow water at his feet.", text = "Slowly, mon. I grew up wit' da loa and da witch doctors on da Echo Isles. Den da orcs come, wit' Thrall and his shamans, an' I hear dem talk to da water like it be an old friend. I wanted dat. So I learn, an' I keep learnin'." },
      },
      choices = {
        { text = "Do you still honor the loa?", next = "je_ri_loa" },
        { text = "Was it hard, learning the orcs' way?", next = "je_ri_hard" },
        { text = "Your people's old ways should come first.", next = "je_ri_old", fx = { align = { order = 1 } } },
        { text = "Good. Take the best of every people's wisdom.", next = "je_ri_best", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    je_ri_loa = {
      lines = {
        { id = "jerl_default", text = "Every mornin', mon. Da loa an' da elements, dey not enemies. Da loa be old spirits wit' names. Da elements be older still, an' dey don't need names. I leave a little rum for both, an' nobody complain yet." },
      },
      choices = {
        { text = "Smart way to keep the peace.", next = "BACK", reply = "Peace be cheap when it only cost a little rum, mon.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    je_ri_hard = {
      lines = {
        { id = "jerh_default", text = "Da orcs, dey teach by shoutin'. Da water, she teach by drownin' you if you don't listen. I be wet for a whole year before she answer me. But when she did, mon, it be worth every soakin'." },
      },
      choices = {
        { text = "That's dedication.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    je_ri_old = {
      lines = {
        { id = "jero_default", text = "Vol'jin say da same, sometimes, an' he be right dat a troll should not forget who he be. But da Echo Isles teach me to listen to da spirits, an' da Ring teach me to listen better. Both be my way now." },
      },
      choices = {
        { text = "That's fair.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    je_ri_best = {
      lines = {
        { id = "jerb_default", narr = "He laughs, a deep, warm sound.", text = "Now you talk like da Ring, mon! Orc, tauren, troll, all of us listen to da same spirits wit' different ears. If you ever want to walk dis road, come find me by da water." },
      },
      choices = {
        { text = "I might, someday.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    ring = {
      lines = { { id = "ri_default", text = "We be shamans of many peoples, orc and troll and tauren, who keep da balance between da elements and da world. We don't fight for any warchief, only for da earth and sea and sky, and some in Orgrimmar think dat strange." } },
      choices = {
        { text = "Balance matters more than any banner.", next = "BACK", reply = "Ya, you hear it like the Ring hears it, mon. The elements don't know nothin' about banners, and they never will.", fx = { align = { order = 1 } } },
        { text = "A shaman should serve the Horde first.", next = "BACK", reply = "Da Horde be family, mon, and I'll not say different. But da earth was here before any warchief, and she'll be here after.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    deeps = {
      lines = { { id = "de_default", text = "It be a temple once, to da elf moon goddess, before da sea come in and drown it. Now naga swim in da halls, and cultists light candles in da shrines, and something old and hungry sleep at da bottom, and none of dem be good for da water." } },
      choices = {
        { text = "Something old and hungry?", next = "akumai" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    akumai = {
      lines = { { id = "ak_default", text = "Aku'mai, da cultists call it, and dey worship it like a god. I don't know what it be, only dat da water around it feel sick, like a fever in da sea." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },

    twilight = {
      lines = { { id = "tw_default", text = "Dey be cultists who want da elements to break free and swallow da world, which be da opposite of everything da Ring stand for. Dey find old, forgotten places full of power and dey dig in like ticks." } },
      choices = {
        { text = "Then we burn them out.", next = "tw_stance" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    tw_stance = {
      lines = { { id = "tws_default", text = "Burn dem, and da fire get loose too, mon. I want da fathom core first, so we know what dey done to da water, and den we decide." } },
      choices = {
        { text = "Understand first, then act. You're right.", next = "BACK", reply = "Ya, mon, that be the way. Know what's sick before you start cuttin'.", fx = { align = { light = 1 }, learn = { "twilights_hammer" } } },
        { text = "Every day you wait, they grow stronger.", next = "BACK", reply = "Dey do, mon, and I feel it every morning. But burn blind and we lose da coast with dem.", fx = { align = { light = -1 }, learn = { "twilights_hammer" } } },
      },
    },

    sapphires = {
      lines = { { id = "sa_default", text = "Dey hold elemental power, strong and raw, and in da wrong hands dey make a fine piece of arcane work. Naga don't cut stone for pretty, so somebody want dem for something, and I want to know who." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },

    moon = {
      lines = {
        { id = "mo_default", text = "Somet'ing answer, mon, I won't lie to you. I feel it on da strand at night when da tide come up silver, and it be no loa I know, but it be no demon either." },
        { id = "mo_troll", when = { race = "Troll" },
          text = "Somet'ing answer, cousin, and you feel it too if you stand on da strand when da tide come up silver. It be no loa our grandmothers named, but it be no demon either, and dat be more dan I say for some of what da elves call holy." },
        { id = "mo_nelf", when = { race = "NightElf" },
          text = "Your goddess answer, elf, I won't pretend she don't. I feel her on da strand when da tide come up silver, and she be no loa I know, but no demon either, which be more dan your Sentinels ever say of my spirits." },
      },
      choices = {
        { text = "Elune is just the elves' name for a loa.", next = "moon_loa" },
        { text = "Then why do the elves treat us as enemies?", next = "moon_enemies" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    moon_loa = {
      lines = {
        { id = "ml_default", text = "Could be, mon. And maybe a loa be just a troll's name for somet'ing older. My grandmother would slap me for sayin' it, but da spirits don't argue about names, mon, only people do." },
      },
      choices = {
        { text = "Then we've less to fight over than we think.", next = "BACK", reply = "Less over gods, ya, but still plenty over trees. One fight at a time, mon, and maybe dat one get easier.", fx = { align = { light = 1 }, opinion = { night_elves = "mixed" } } },
        { text = "Their goddess didn't stop their arrows. Names matter.", next = "BACK", reply = "Dey matter to da ones holdin' da bows, I grant you. Keep your shield up, then, and leave da gods to argue by demselves.", fx = { align = { light = -1 }, opinion = { night_elves = "distrust" } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    moon_enemies = {
      lines = {
        { id = "me_default", fx = { learn = { "elune" } },
          text = "Dey remember trolls from da old empires and orcs from Grom's axe, and dey forget nothin'. Yet dey left a temple to deir own goddess drowned in Blackfathom for ten thousand years, mon, and still dey call us da ones who don't respect sacred places. Funny, eh?" },
      },
      choices = {
        { text = "They abandoned their own temple. They've no right to lecture us.", next = "BACK", reply = "Dat be how I feel on a bad night, mon. Da naga and da cultists keep it now, and no Sentinel ever came to take it back.", fx = { align = { honor = -1 }, opinion = { night_elves = "arrogant" } } },
        { text = "The sea took that temple, not the elves. Be fair.", next = "BACK", reply = "Fair, mon, you catch me, because it was da sea dat took it. I still say dey should have come back for it, but I'll say it softer.", fx = { align = { honor = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xwhy = {
      lines = { { id = "xw_default", text = "Sick water don't ask whose ruin it be, mon. When da sea go bad at da elf stones, it be bad at Zoram'gar too. Da elves and us, we drink from da same coast, whether we like it or not." } },
      choices = {
        { text = "Then the elves should help clean it.", next = "BACK", reply = "They should, mon, and maybe one day they will. Da water don't care who start the cleanin'.", fx = { align = { honor = 1 } } },
        { text = "Let the elves rot. We fix what's ours.", next = "BACK", reply = "Ours be the whole coast, mon, whether we like it or no. Sick water swim to Zoram'gar too.", fx = { align = { honor = -1 } } },
      },
    },
    w_ring = {
      lines = {
        { id = "w_ring_default", text = "I be a boy on de Echo Isles when de spirits first speak to me, mon, and I t'ink dey be my grandmot'er's ghost. She laugh at me and take me to an old shaman who tell me no, dat be de water itself, and it want to be heard." },
      },
      choices = {
        { text = "Was the water happy to be heard?", next = "w_ring2" },
        { text = "Your grandmother sounds like a character.", next = "BACK", reply = "She was, mon. She talk to de water louder dan anybody, an' it answer her, most days." },
      },
    },
    w_ring2 = {
      lines = {
        { id = "w_ring2_default", text = "De water be many t'ings, but happy not be one of dem, not here. On de Isles it was warm and loud. Here it be cold and frightened, and somet'ing under Blackfathom keep it frightened. I listen anyway, because somebody must." },
        { id = "w_ring2_w1", when = { class = "SHAMAN" }, text = "You hear it too, I t'ink. When you go down to de strand tonight, put your hand in de surf and tell me if it be shakin'." },
      },
      choices = {
        { text = "The water needs a friend.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "Let's speak of something else, Je'neu.", next = "BACK" },
      },
    },
  },
}

---------------------------------------------------------------------------
-- Marukai
---------------------------------------------------------------------------
P:NPC {
  key = "marukai", id = TODO_NPC("Marukai"), name = "Marukai",
  bible = "bibles/horde_outposts.md", role = "questgiver", tier = "quest",
  communities = { "zoramgar" }, temper = { "gruff", "dry" }, values = { "practical", "loyal" },
  notices = { "class" },

  impression = {
    first = "She glares at the sea as if it owed her money.",
    third = "{name} met Marukai, a Darkspear troll at Zoram'gar Outpost who wants the naga of the Zoram Strand thinned out.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Look at you, mon, an' still got all your fingers! Da naga be gettin' fewer, an' I think you be part of de reason." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You come back, mon. If you come to fight, fight, an' if you come to stand around, go stand somewhere else." },
    { id = "g_hello", text = "You come to fight, or come to stand around? Plenty of both here, mon." },
    { id = "g_back", when = { metBefore = true }, text = "Back, and still got all your fingers. Da naga be slipping." },
    { id = "g_done", when = { questDone = TODO_QUEST("Naga at the Zoram Strand") },
      text = "Da strand be quieter since you went down dere. Quieter, not quiet, but I take quieter." },
  },

  notice = {
    { id = "n_shaman", cat = "class", when = { class = "SHAMAN" },
      text = "Spirit-talker like you, go and talk with Je'neu when you done here, because he been listening to dat water for weeks and he don't like what it say." },
    { id = "n_orc", cat = "class", when = { race = "Orc" },
      text = "An orc, come all dis way to da wet end of da forest. Karang be glad of you, mon, he been short of his own kind since da last boat." },
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "You got a bow, good. Naga be slippery in da water, so you shoot dem on da sand and save yourself da swim." },
  },

  start = "hello",
  nodes = {
    mq_charms = {
      lines = {
        { id = "mqt_default", narr = "She reaches up and taps a bundle of feathers and fishbones, setting it swaying.", text = "Ward charms, mon, de old way from de Echo Isles. Bone to keep de dead quiet, shell to keep de sea out of your dreams, and a feather so de loa know where to look for you. My grandmother tie de first ones for me before I leave, and I tie new ones every full moon." },
      },
      choices = {
        { text = "Do they work against the naga?", next = "mq_ch_naga" },
        { text = "Which loa do you ask for help?", next = "mq_ch_loa" },
        { text = "Leave the curses. Fight them with spears, not shadows.", next = "mq_ch_spear", fx = { align = { light = 1 } } },
        { text = "Hex the naga back. They'd do worse to you.", next = "mq_ch_hex", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else, Marukai.", next = "BACK" },
      },
    },
    mq_ch_naga = {
      lines = { { id = "mqchnaga_default", text = "Not against a spear in de belly, no. But since I hang de shell charm I stop dreamin' of drownin', and before dat I dream it every night we been on dis beach. So maybe dey work on de part of me de naga can't reach." } },
      choices = {
        { text = "That's worth something.", next = "BACK", reply = "It be worth plenty, mon. A troll who sleep can count heads in de mornin'.", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    mq_ch_loa = {
      lines = { { id = "mqchloa_default", text = "I don't be namin' dem out loud on a strange shore, mon, not with de sea listenin'. One be a loa of hunters and one be a loa of de deep, and dey both like rum, and I don't got any, so maybe dat be why de naga keep comin'." } },
      choices = {
        { text = "I'll bring rum next time.", next = "BACK", reply = "Den you be my favourite, and maybe de loa's favourite too. Don't drink it on de way.", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    mq_ch_spear = {
      lines = { { id = "mqchspear_default", text = "Maybe you be right, mon. A hex come back on de one who send it more often dan not, and I don't need de sea any angrier wit' me dan it already be. A spear be simple, and simple don't bite back." } },
      choices = {
        { text = "Simple is good on a beach like this.", next = "BACK", reply = "Simple keep you alive, mon. Clever get you drowned.", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    mq_ch_hex = {
      lines = { { id = "mqchhex_default", text = "Ha! You talk like my grandmother, mon. I got a naga scale in my pouch dat I been savin' for exactly dat. Je'neu say a hex in de water might foul it for everybody, and he be Earthen Ring, so I listen to him, most days." } },
      choices = {
        { text = "Most days is enough.", next = "BACK", reply = "Dat be what I tell him too. He don't laugh." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    watch = {
      lines = { { id = "wt_default", text = "Dat be my whole job, mon. I count the heads that come up at dusk and I count the ones that go back down at dawn, and when the two numbers don't match I go wake Karang. Last week they didn't match three nights runnin'." } },
      choices = {
        { text = "Where did the missing ones go?", next = "watch2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    watch2 = {
      lines = { { id = "wt2_default", text = "Up the strand toward the old elf ruins, where dey be diggin' in the sand for somethin'. Naga don't dig for fun, mon, so whatever be under there, they want it more than they want us, and that be the only reason we still got tents." } },
      choices = {
        { text = "Then strike while their backs are turned.", next = "BACK", reply = "Dat be what Karang say too, and why he send for fighters like you. Hit dem while dey be looking down.", fx = { align = { order = -1 } } },
        { text = "Watch longer. Learn what they're digging for.", next = "BACK", reply = "Patient, mon, like a good fisherman. I keep counting heads, den, and you keep your spear dry.", fx = { align = { order = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    city = {
      lines = { { id = "ci_default", text = "You got that right. The elves call it Zoram, and when the tide go out you see the tops of the towers standin' in the surf like broken teeth. The old folk on the Isles would say a place like dat keep its dead, and I not be goin' out there to find out." } },
      choices = {
        { text = "And the Deeps beyond it?", next = "city2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    city2 = {
      lines = { { id = "ci2_default", text = "Blackfathom, north along da cliff, where da water go down into da dark and don't come back up. Je'neu say something old be sleeping down dere and da naga and da hooded ones both be whispering to it. I say let it sleep, but nobody ask Marukai." } },
      choices = { { text = "I'll ask Je'neu about it. Something else.", next = "BACK", fx = { learn = { "blackfathom" } } } },
    },
    xsham = {
      lines = { { id = "xs_default", text = "Uneasy be a kind word for it, mon. Da water spirits here been turned around by something in da Deeps, and Je'neu Sancrea of da Earthen Ring sit up every night trying to talk dem calm. If you got da gift, he could use another voice." } },
      choices = { { text = "I'll lend him mine. Something else.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_dd_vorsha", tags = { "news" }, when = { questDone = TODO_QUEST("Vorsha the Lasher") }, text = "Muglash be tellin' everybody you stood beside him when Vorsha come up out of de water, and dat de hydra be dead now. De naga still crawl up de strand, but at least de sea not be eatin' our boats no more." },
        { id = "h_default", key = true,
          text = "I be Marukai, and I keep watch on da strand, and da strand keep coughing up naga, and I be tired of it. Every night dey crawl up a little closer, like dey testing us." },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("Naga at the Zoram Strand") },
          text = "Da Wrathtail, dey call demselves, and dey be all along da beach north of here. Kill as many as you can stand, and come back and tell me how it feel." },
        { id = "h_troll", when = { race = "Troll" },
          text = "Darkspear blood, good. You know da sea like I know da sea, and you know when something in it be wrong." },
      },
      again = {
        { id = "h_again3", text = "Naga don't come till dark, mon, so I got time to be asked things." },
        { id = "h_again", text = "Talk fast, da tide be turning." },
        { id = "h_again2", text = "Glarin' is all I got to do, mon, so talk." },
      },
      choices = {
        { text = "What are those charms hanging over your tent?", next = "mq_charms" },
        { text = "What do the naga want here?", next = "naga" },
        { text = "How does Zoram'gar hold out?", next = "outpost" },
        { text = "You and Mitsuwa are kin?", next = "mitsuwa" },
        { text = "Do you miss the Echo Isles?", next = "isles", when = { race = "Troll" } },
        { text = "You watch the water more than you watch me.", next = "watch" },
        { text = "That drowned city is no place for the living.", next = "city" },
        { text = "The spirits of this shore are uneasy.", next = "xsham", when = { class = "SHAMAN" } },
        { text = "Who's the best fighter in Zoram'gar?", next = "w_best" },
        { text = "I'll go down to the strand.", next = "END" },
      },
    },
    naga = {
      lines = { { id = "na_default", text = "Dey want da drowned city out dere, and everything in it, and maybe da Deeps too. Dey come up out of da water like it all belong to dem, and maybe once it did, but it don't now." } },
      choices = {
        { text = "Then we take the strand and hold it.", next = "naga_stance" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    naga_stance = {
      lines = { { id = "ns_default", text = "Hold it against naga in front and elves behind, with a handful of tents and one wind rider? You be brave or you be mad, mon, and out here dat be da same thing." } },
      choices = {
        { text = "The Horde holds what it takes. Always.", next = "BACK", reply = "Ha! Spoken like true Horde, mon, and maybe you be right. Mad and brave both, dat be the Horde.", fx = { align = { honor = 1 } } },
        { text = "Hold what pays. Leave the rest to the naga.", next = "BACK", reply = "Practical, mon, and I like practical. But somebody gotta hold dis beach, or da naga take it all.", fx = { align = { honor = -1 } } },
      },
    },
    outpost = {
      lines = { { id = "ou_default", text = "Stubborn, mostly. Karang, our commander, keep us in line, Je'neu da shaman keep da spirits happy, and da rest of us keep our backs to da cliff and our spears pointed at da water." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    mitsuwa = {
      lines = { { id = "mi_default", text = "Kin enough. We come over on da same boats, and he lost more family on da road here than I did, so I let him do da grieving and I do da glaring." } },
      choices = {
        { text = "That's a kind thing to do.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    isles = {
      lines = { { id = "is_default", text = "Every day, mon, every day. Da water here be cold and da trees be too tall and da elves be too quiet, and none of it smell like home." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    w_best = {
      lines = {
        { id = "w_best_default", text = "Karang, but don't tell him I say so, mon, or he be unbearable for a week. He hold dis strip of beach wit' twenty grunts and a stubborn streak as wide as de sea, and he never once ask for help from Orgrimmar." },
      },
      choices = {
        { text = "Has he thought of asking for help?", next = "w_best2" },
        { text = "Twenty grunts against the naga?", next = "sa_naga" },
      },
    },
    w_best2 = {
      lines = {
        { id = "w_best2_default", text = "Pride, mostly, and a little sense. Orgrimmar got Warsong camps to feed and Barrens roads to guard, and if Karang ask, dey send him somebody's leftovers. He'd rather keep de grunts he trust. I'd rather he asked, but I be just a troll counting heads." },
        { id = "w_best2_w1", when = { race = "Orc" }, text = "You be orc, so you know dat kind of pride. Maybe you talk to him, warrior to warrior. He won't listen to me." },
      },
      choices = {
        { text = "Pride keeps a post standing.", next = "BACK", fx = { align = { honor = 1 } }, reply = "Maybe, mon. Or maybe it keep standin' right up until de day it fall over." },
        { text = "Pride gets people killed.", next = "BACK", fx = { align = { honor = -1 } }, reply = "Dat's what I say, mon. Say it to Karang, and duck." },
        { text = "Can we turn to something else, Marukai?", next = "BACK" },
      },
    },
    sa_naga = {
      lines = { { id = "sa_naga_d", text = "Twenty, mon, and most nights it be enough, because de naga come up de beach slow and dey sing before dey strike. De grunts know de song now, and when it start, every one of dem be on de wall before de first naga leave de water." } },
      choices = { { text = "Let's hope the song stays quiet, then.", next = "BACK" } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "Da strand at Zoram'gar be my watch, mon. It not be exciting till it be too exciting." } },
    blackfathom = { { id = "tp_bfd", text = "Da Deeps be north along da cliff, and something old be sleeping in dem. Go with friends or don't go, mon." } },
    _none = { { id = "tp_none", text = "Don't know dat one, mon. Ask Karang, or ask da sea, and da sea be more likely to answer." } },
  },
}

---------------------------------------------------------------------------
-- Mitsuwa
---------------------------------------------------------------------------
P:NPC {
  key = "mitsuwa", id = TODO_NPC("Mitsuwa"), name = "Mitsuwa",
  bible = "bibles/horde_outposts.md", role = "questgiver", tier = "quest",
  communities = { "zoramgar" }, temper = { "grim", "calm" }, values = { "family", "devout" },
  notices = { "race" },

  impression = {
    first = "He speaks of his dead kin as if they'd only gone ahead.",
    third = "{name} met Mitsuwa, a Darkspear troll at Zoram'gar Outpost whose kin were killed by the Thistlefur.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You come back, mon, and da loa smile on it. Sit wit' me a while, an' we talk of dem dat went ahead." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You come back, mon. Da dead don't like loud feet, an' I don't much like yours, so say what you want quiet." },
    { id = "g_hello", text = "You walk soft for a stranger. Dat be good, mon, da dead don't like loud feet." },
    { id = "g_back", when = { metBefore = true }, text = "You come back. Da loa must like you, or dey would have kept you." },
    { id = "g_done", when = { questDone = TODO_QUEST("Troll Charm") },
      text = "Da charms be home now, all of dem. My brothers and sisters smile at me tonight, I think." },
  },

  notice = {
    { id = "n_priest", cat = "class", when = { class = { "PRIEST", "SHAMAN" } },
      text = "You be one who talk to what we can't see. Good, mon, because I got six names to say tonight and I would not mind another voice saying dem." },
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "A tauren. Your people know how to speak of da dead without shame, mon, and dat be a rare thing in a war camp." },
    { id = "n_troll", cat = "race", when = { race = "Troll" },
      text = "Darkspear. Den you know what dese charms be worth, and why I can't leave dem in a furbolg's den." },
  },

  start = "hello",
  nodes = {
    x5_ask = {
      lines = {
        { id = "x5_ask_default", text = "Den tell me, mon, you got anybody back home who be waitin' on you? Or you be like me, wit' all your kin gone ahead?" },
      },
      choices = {
        { text = "I have family waiting for me.", next = "x5_ask2" },
        { text = "No. My kin are gone too.", next = "x5_ask2" },
      },
    },
    x5_ask2 = {
      lines = {
        { id = "x5_ask2_default", text = "Den go home to dem when you can, or carry dem with you when you can't. Either way, you not be walkin' alone, and dat be all de loa ask." },
      },
      choices = {
        { text = "Thank you, Mitsuwa.", next = "BACK" },
        { text = "Dat helps, mon. I got more to ask.", next = "BACK" },
      },
    },
    x5_zoram = {
      lines = {
        { id = "x5_zoram_default", text = "Better dan you t'ink, worse dan Karang say. De naga come up de beach some nights and de elves come down from Astranaar some days, and we fish in between." },
      },
      choices = {
        { text = "Who's worse, the naga or the elves?", next = "x5_zoram2" },
      },
    },
    x5_zoram2 = {
      lines = {
        { id = "x5_zoram2_default", text = "De naga, mon, because de elves at least fight for somethin' I understand. De naga just want us gone, and dey don't say why." },
      },
      choices = {
        { text = "We'll hold the beach together.", next = "BACK", reply = "Dat be good to hear, mon.", fx = { align = { honor = 1 } } },
        { text = "Maybe the elves have a point.", next = "BACK", reply = "Point or no point, dey still shoot at us.", fx = { align = { honor = -1 } } },
        { text = "Tell me more about the post, then.", next = "BACK" },
      },
    },
    door = {
      lines = { { id = "dr_default", text = "Dat be a knot of sea-grass, mon, one strand for each of dem. It not be a proper charm, only a promise dat da proper ones be coming, so da spirits know where to wait." } },
      choices = {
        { text = "Does the camp let you grieve in peace?", next = "door2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    door2 = {
      lines = { { id = "dr2_default", text = "Better dan I expect. Karang give me da quiet watch and don't say why, Marukai stand between me and anybody who talk too loud, and Je'neu come by at dusk and sit without speaking. Dey be rough folk, but dey know what a death be." } },
      choices = {
        { text = "Take the time you need. The war will keep.", next = "BACK", reply = "It always do, mon, dat be da one thing you can trust about a war. I thank you.", fx = { align = { light = 1 } } },
        { text = "Grief won't hold this beach. Pick up your spear.", next = "BACK", reply = "I never put it down, mon. A troll can mourn and stand watch both, we had plenty of practice.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    sister = {
      lines = { { id = "si_default", text = "The old boat songs, the ones we sing rowin' out from the Isles before Zalazane take them from us. She had a voice that carry over water like a gull's, and the little ones follow her round da village just to hear it. I try to sing dem now and it come out wrong, but I try." } },
      choices = {
        { text = "Sing them anyway. She'd know the tune.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xpriest = {
      lines = { { id = "xp_default", text = "Your rites not be ours, mon, but da dead not be proud about such things. Say what you say for your own, and say dem by name, and I think my kin hear it kindly." } },
      choices = { { text = "Tell me their names. Something else after.", next = "BACK", reply = "I tell you at dusk, mon, when da names be said. Come back den.", fx = { affinity = 1 } } },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I be Mitsuwa. My kinfolk be traveling here with many sacred troll charms, and da Thistlefur furbolgs fall on dem in da woods and kill dem all, and take da charms back to deir caves." },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("Troll Charm") },
          text = "Da charms be in chests in Thistlefur Hold, da cave at da end of da furbolg village north of Astranaar. It be deep and full of angry fur, so go careful, and bring dem all back." },
        { id = "h_done", when = { questDone = TODO_QUEST("Troll Charm") },
          text = "I hang one charm over da door for each of dem dat fell. Da others I keep for da young ones who come after, so dey know who walk dis road first." },
      },
      again = {
        { id = "h_again3", text = "Sit, mon, and ask. Marukai do da glaring for both of us, so I got time." },
        { id = "h_again", text = "De charms be on my mind, mon, but I listen." },
        { id = "h_again2", text = "Talking of dem keep dem close, so talk on." },
      },
      choices = {
        { text = "Tell me about your kin.", next = "kin" },
        { text = "What are the troll charms?", next = "charms" },
        { text = "Who turned the furbolgs against them?", next = "furbolgs" },
        { text = "Do you want revenge?", next = "revenge" },
        { text = "You've hung something over the door already.", next = "door" },
        { text = "Your sister sang. Tell me what she sang.", next = "sister", when = { race = "Troll" } },
        { text = "I can speak the rites for them, if you wish.", next = "xpriest", when = { class = { "PRIEST", "SHAMAN" } } },
        { text = "What will you do with the charms, once they're back?", next = "w_charms" },
        { text = "Ask me anything, Mitsuwa.", next = "x5_ask" },
        { text = "How is Zoram'gar holding up?", next = "x5_zoram" },
        { text = "I'll bring the charms back.", next = "END", when = { ["not"] = { questDone = TODO_QUEST("Troll Charm") } } },
        { text = "Your kin's charms are home, Mitsuwa. Rest easy.", next = "END", when = { questDone = TODO_QUEST("Troll Charm") } },
      },
    },
    kin = {
      lines = { { id = "ki_default", text = "Cousins, mostly, and one sister who sing louder than anybody on da Isles. Dey come from Durotar to join me here, and I tell dem it be safe, which I think about every night." } },
      choices = {
        { text = "You couldn't have known.", next = "kin_known" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    kin_known = {
      lines = { { id = "kk_default", text = "Maybe not. But da loa don't ask what you know, mon, only what you do next, so I do next and I try not to think about before." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK", fx = { trait = { kind = 1 } } } },
    },
    charms = {
      lines = { { id = "ch_default", text = "Dey be carved bone and feather and old blood, made by our witch doctors for da spirits' favour. Dey be worth more to us than gold, and to a furbolg dey be shiny things to keep in a box." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    furbolgs = {
      lines = { { id = "fu_default", text = "Da Thistlefur gone mad, everybody say so, elf and orc both. Something in da forest sour dem, and now dey kill anything dat walk too near deir trees." } },
      choices = { { text = "I have another question for you.", next = "BACK", fx = { learn = { "furbolgs" } } } },
    },
    revenge = {
      lines = { { id = "re_default", text = "Some days, mon. Some days I want to go up dat valley with a torch and burn every den I find. Other days I think da furbolgs be sick, not wicked, and burning dem won't bring nobody back." } },
      choices = {
        { text = "Blood for blood. Your kin deserve it.", next = "BACK", reply = "Ya, mon, part of me want dat too. But blood don't bring nobody home, it only make more empty beds.", fx = { align = { light = -1 } } },
        { text = "Bring the charms home. Let the dead rest.", next = "BACK", reply = "Ya, mon, that be what my heart say on the quiet days. Bring them home, and the spirits will do the rest.", fx = { align = { light = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    w_charms = {
      lines = {
        { id = "w_charms_default", text = "Hang one over the door for each of my kin, mon, and burn the sea-grass knot on the beach at dusk while I sing the old boat song. The smoke carry them home to de loa, the witch doctors say, and then they not be wanderin' in dis cold forest no more." },
      },
      choices = {
        { text = "Will you sing it alone?", next = "w_charms2" },
        { text = "They'll rest easier then.", next = "BACK", reply = "Dat be de hope, mon. De loa don't mind a bad voice, only an empty beach." },
      },
    },
    w_charms2 = {
      lines = {
        { id = "w_charms2_default", text = "Wik'Tar say he come and sing too, and he got de worst voice on de whole strand. Kil'Hiwana say nothing, but I t'ink she come. Dat be enough. De loa don't mind a bad voice, only an empty beach." },
        { id = "w_charms2_w1", when = { race = "Troll" }, text = "You be Darkspear too. If you be on de strand dat night, come stand wit' us. You don't have to know de words." },
      },
      choices = {
        { text = "I'll stand with you.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "Let's speak of something else, Mitsuwa.", next = "BACK" },
      },
    },
  },
  topics = {
    darkspear = { { id = "tp_darkspear", text = "We be few, mon, and far from da Isles. Every one we lose be a song nobody sing no more." } },
    background = { { id = "tp_bg", text = "I keep da quiet watch at Zoram'gar, mon, and I wait for my kin's charms to come home." } },
    furbolgs = { { id = "tp_furbolgs", text = "Da Thistlefur be sick in da head, mon, and dey kill what come near. I hate dem and I pity dem, and I don't know which be heavier." } },
    _none = { { id = "tp_none", text = "De spirits not be tellin' me, mon. Ask Je'neu, who know many things, or Marukai, who think she do." } },
  },
}

---------------------------------------------------------------------------
-- Muglash
---------------------------------------------------------------------------
P:NPC {
  key = "muglash", id = TODO_NPC("Muglash"), name = "Muglash",
  bible = "bibles/horde_outposts.md", role = "questgiver", tier = "quest",
  communities = { "zoramgar" }, temper = { "fierce", "proud" }, values = { "brave", "vengeful" },
  notices = { "class", "race" },

  impression = {
    first = "He has one ambition left, and it is a hydra.",
    third = "{name} met Muglash at Zoram'gar Outpost, an orc set on killing the hydra Vorsha the Lasher.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You! Good, you're back, and I've been thinking about that hydra again. Come, let's talk about how she'll die." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You've come at a bad time; Vorsha's still breathing. Say what you need, because I've a hydra to think about." },
    { id = "g_hello", when = { ["not"] = { questDone = TODO_QUEST("Vorsha the Lasher") } }, text = "You! You look like you can swing a blade. Do you want to see a hydra die?" },
    { id = "g_back", when = { ["not"] = { questDone = TODO_QUEST("Vorsha the Lasher") }, metBefore = true }, text = "Back again, and Vorsha's still breathing. That bothers me more than you know." },
    { id = "g_done", when = { questDone = TODO_QUEST("Vorsha the Lasher") },
      text = "Vorsha is dead! I've told it to every orc on this beach, and some of them twice." },
  },

  notice = {
    { id = "n_war", cat = "class", when = { class = "WARRIOR" },
      text = "A warrior. Good, because the naga will come running when we light the brazier, and I'll need someone to hold them." },
    { id = "n_orc", cat = "race", when = { race = "Orc" },
      text = "One of the clans! You'll understand a blood debt, then, even if it's owed by a beast." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", when = { ["not"] = { questDone = TODO_QUEST("Vorsha the Lasher") } }, key = true,
          text = "I am Muglash. Vorsha the Lasher, the fiendish hydra that roams the seas, has taken too many of ours from these shores, and I mean to call her up and kill her, but I can't do it alone." },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("Vorsha the Lasher") },
          text = "The naga keep a brazier on the strand, and when it's lit, Vorsha comes. Guard my back while I get to it, then we fight her together, and if I fall, finish her and tell the runner at Zoram'gar." },
        { id = "h_done", when = { questDone = TODO_QUEST("Vorsha the Lasher") },
          text = "I've been dreaming of that fight for years, and it was better than the dream. I don't know what I'll do now, so maybe I'll go find another hydra." },
      },
      again = {
        { id = "h_again", text = "Make it fast, I'm itching to go." },
        { id = "h_again2", text = "Finish up, and then we go hunting." },
      },
      choices = {
        { text = "What do you know about the naga on this strand?", next = "mu_naga" },
        { text = "What did this hydra do to you?", next = "why" },
        { text = "How do you call up a hydra?", next = "brazier", when = { ["not"] = { questDone = TODO_QUEST("Vorsha the Lasher") } } },
        { text = "Wouldn't it be smarter to leave her be?", next = "leave", when = { ["not"] = { questDone = TODO_QUEST("Vorsha the Lasher") } } },
        { text = "What is Zoram'gar doing on this beach?", next = "outpost" },
        { text = "What will you do now she's dead?", next = "after", when = { questDone = TODO_QUEST("Vorsha the Lasher") } },
        { text = "A shaman could ask the waters where she sleeps.", next = "shaman", when = { ["not"] = { questDone = TODO_QUEST("Vorsha the Lasher") }, class = "SHAMAN" } },
        { text = "What was Gorlash like?", next = "w_gorlash" },
        { text = "I'll help you kill her.", next = "END", when = { ["not"] = { questDone = TODO_QUEST("Vorsha the Lasher") } } },
        { text = "Good hunting, Muglash. Find yourself another hydra.", next = "END", when = { questDone = TODO_QUEST("Vorsha the Lasher") } },
      },
    },
    mu_naga = {
      lines = {
        { id = "mun_default", narr = "He spits into the surf and grips his axe a little tighter.", text = "Snake-folk out of the sea, with too many arms and too much magic. They came up through the old ruins on the strand and dug in like ticks. They tend that brazier for Vorsha like priests tending a shrine, and they guard it the same way." },
      },
      choices = {
        { text = "Where did they come from?", next = "mu_na_where" },
        { text = "Do they serve the hydra?", next = "mu_na_serve" },
        { text = "Wipe them off the strand. Every one.", next = "mu_na_wipe", fx = { align = { honor = -1 } } },
        { text = "Kill the hydra first. Fight the naga only if they stand in the way.", next = "mu_na_focus", fx = { align = { honor = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    mu_na_where = {
      lines = {
        { id = "munw_default", text = "The night elves at Astranaar say they were elves once, long ago, before the sea took their city. I don't know if that's true. I know they bleed, and that's all a grunt needs to know about anything." },
      },
      choices = {
        { text = "Practical.", next = "BACK", reply = "Practical keeps you breathing on this beach, friend.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    mu_na_serve = {
      lines = {
        { id = "muns_default", text = "Serve her, worship her, feed her, I don't know which. When the brazier burns, she comes, and they cheer. That tells me enough. If I kill her, maybe they'll lose heart and crawl back into the sea." },
      },
      choices = {
        { text = "Here's hoping.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    mu_na_wipe = {
      lines = {
        { id = "munwi_default", narr = "He grins wide, tusks and all.", text = "Now that's talk I like! But there's more of them than there are of us, and they come back with the tide. One beast at a time. Vorsha first, then the rest." },
      },
      choices = {
        { text = "One beast at a time.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    mu_na_focus = {
      lines = {
        { id = "munf_default", text = "That's a warrior's head on your shoulders. Gorlash would have said the same. He always told me to hunt the beast, not the birds that peck around it." },
      },
      choices = {
        { text = "Wise man, Gorlash.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    why = {
      lines = { { id = "wh_default", text = "She took a boat from Zoram'gar the first season we were here, and my shield-brother was in it. I heard him shouting all the way down, and I swore on the beach that night that she'd die by my hand." } },
      choices = {
        { text = "A blood oath must be kept. I'll stand with you.", next = "BACK", reply = "Horde in your blood! I'm glad of you. We'll find her together, and the sea will give my brother back his name.", fx = { align = { honor = 1 } } },
        { text = "Oaths made in grief are foolish. Still, I'll help.", next = "BACK", reply = "Foolish, maybe, but an oath is an oath, and I'll keep it. Your help is welcome, whatever you think of it.", fx = { align = { honor = -1 } } },
        { text = "Tell me about your shield-brother.", next = "brother" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    brother = {
      lines = { { id = "bo_default", text = "Gorlash. We were in the same pen in the camps, and we broke out the same night, and we crossed the sea on the same ship with Thrall. He couldn't swim, and he laughed about it, and he said the sea would never get the chance to drown an orc as stubborn as him." } },
      choices = {
        { text = "The sea took him anyway.", next = "brother_sea" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    brother_sea = {
      lines = { { id = "bs_default", text = "No. Vorsha took him, and that's different, because you can't kill the sea, but you can kill a hydra. When she's dead, I'll go out on the water in a boat and tell him so, and then maybe I'll learn to swim, just to spite him." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK", fx = { trait = { kind = 1 } } } },
    },
    brazier = {
      lines = { { id = "br_default", text = "The naga worship her, or feed her, I'm not sure which, and they light a brazier on the sand when they want her to come. So we light it for them, and kill whatever naga object, and then she rises." } },
      choices = {
        { text = "That's a plan with a lot of fighting in it.", next = "brazier_fight" },
        { text = "Where do these naga come from?", next = "naga" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    brazier_fight = {
      lines = { { id = "bf_default", text = "It's what makes it a good plan! Bring a friend if you have one, because the naga don't come one at a time and neither do Vorsha's heads." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    naga = {
      lines = { { id = "na_default", text = "Out of the sea and up out of Blackfathom, where the old elf temple sank. The Darkspear here say they serve something down in the deep that's worse than any hydra, and I say one monster at a time." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK", fx = { learn = { "blackfathom" } } } },
    },
    leave = {
      lines = { { id = "le_default", text = "Smarter, maybe. But I didn't cross an ocean and fight demons and humans and elves to be smart, I came here to be free, and a free orc chooses his own enemies." } },
      choices = {
        { text = "Then choose her, and I'll follow.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    outpost = {
      lines = { { id = "ou_default", text = "Watching Blackfathom, and the naga, and the elves to the north, and giving the Horde a foothold on the water so the Warsong aren't the only orcs in Ashenvale. Je'neu of the Earthen Ring came to study the deeps, and the Darkspear came to fish, and I came for Vorsha." } },
      choices = {
        { text = "The Earthen Ring are here?", next = "outpost_ring" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    outpost_ring = {
      lines = { { id = "or_default", text = "Je'neu Sancrea, a shaman who talks to the water and listens to its answers. He says the sea here is sick with whatever sleeps in Blackfathom, and I believe him, because I've seen what swims up out of it." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    after = {
      lines = { { id = "af_default", text = "I took a boat out past the strand, the way I said I would, and I told Gorlash it was done. Then I sat there until the sun went down, and I came back to shore, and I still can't swim, so I suppose he wins that one." } },
      choices = { { text = "I have another question for you.", next = "BACK", fx = { affinity = 1 } } },
    },
    shaman = {
      lines = { { id = "sh_default", text = "Je'neu tried it, and the waters told him she sleeps deep and wakes hungry, which I already knew. The spirits don't like hydras any better than I do, shaman, so if they'll help you aim, let them." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    w_gorlash = {
      lines = {
        { id = "w_gorlash_default", text = "Louder than me and twice as stupid, and he'd have told you the same about me. In the camps he used to steal bread from the guards' table and split it with the whole pen, and he took three beatings for it and never once stopped." },
      },
      choices = {
        { text = "He sounds brave.", next = "w_gorlash2" },
        { text = "You miss him.", next = "w_gorlash2" },
      },
    },
    w_gorlash2 = {
      lines = {
        { id = "w_gorlash2_default", text = "Every day. He was the first through the gate the night Thrall broke us out, and he waited on the other side for me, because I was slow. I didn't wait for him when the boat went over. I couldn't, but I didn't. That's why I needed Vorsha dead." },
        { id = "w_gorlash2_w1", when = { race = "Orc" }, text = "You were in the camps too, maybe, or your father was. Then you know a brother like that is worth more than any blood oath." },
      },
      choices = {
        { text = "You honoured him. Let it rest.", next = "BACK", fx = { align = { honor = 1 } }, reply = "I'm trying. The sea's quieter now, at least. So am I." },
        { text = "You owe the dead nothing more.", next = "BACK", fx = { align = { honor = -1 } }, reply = "Maybe. But he'd have laughed at me for saying so." },
        { text = "I'd like to talk about something else, Muglash.", next = "BACK" },
      },
    },
  },
}

---------------------------------------------------------------------------
-- Locke Okarr
---------------------------------------------------------------------------
P:NPC {
  key = "locke", id = TODO_NPC("Locke Okarr"), name = "Locke Okarr",
  bible = "bibles/horde_outposts.md", role = "questgiver", tier = "quest",
  communities = { "splintertree" }, temper = { "gruff", "brisk" }, values = { "practical", "dutiful" },
  notices = { "class", "race" },

  impression = {
    first = "He takes every lost saw blade personally.",
    third = "{name} met Locke Okarr at Splintertree Post, an orc who needs the Warsong's lost supplies found.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "I'd wager you've brought me something useful. Good; you're one of the few out here who earns their keep." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. If you've no saw blade and no rope, then you've no reason to be standing here talking to me." },
    { id = "g_hello", text = "If you're not carrying a saw blade, you'd better be carrying a good reason to talk to me." },
    { id = "g_back", when = { metBefore = true }, text = "Back so soon? Tell me you found my rope." },
    { id = "g_done", when = { questDone = TODO_QUEST("Warsong Supplies") },
      text = "Blades, rope, oil and axes, all accounted for. The lumber camp can work again, and I can sleep." },
    { id = "g_alli", when = { faction = "Alliance" }, text = "An Alliance face in Splintertree? Either you're lost or you're brave, and I've no time for either." },
  },

  notice = {
    { id = "n_troll", cat = "race", when = { race = "Troll" },
      text = "A Darkspear. Your kin at Zoram'gar send to me for rope every month and never say what they do with it. Naga, I suppose." },
    { id = "n_war", cat = "class", when = { class = "WARRIOR" },
      text = "Good arms on you. You could carry a crate of axes without dropping it, which is more than my last runner managed." },
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "A tauren. Your people look at our lumber camp like we're cutting off our own fingers, and I've no stomach to argue it today." },
  },

  start = "hello",
  nodes = {
    x5_ask = {
      lines = {
        { id = "x5_ask_default", text = "Ha. Then tell me what you're good for. Can you carry a crate of blades through the elves' woods without dropping it, or are you only good for swinging an axe?" },
      },
      choices = {
        { text = "I can carry and fight both.", next = "x5_ask2" },
        { text = "I'm better with an axe.", next = "x5_ask2" },
      },
    },
    x5_ask2 = {
      lines = {
        { id = "x5_ask2_default", text = "Hah. I'll put you down in my head under useful, which is a short list. When the next wagon goes missing, I'll know who to send." },
      },
      choices = {
        { text = "I'll be ready.", next = "BACK" },
        { text = "Fine. I've another question for you.", next = "BACK" },
      },
    },
    x5_kurabin = {
      lines = {
        { id = "x5_kurabin_default", text = "Worried, always, and I'd not trust him an hour if he weren't. A commander who isn't worried in this forest isn't paying attention, and Kuray'bin pays attention to every grunt and every log." },
      },
      choices = {
        { text = "Does he ever rest?", next = "x5_kurabin2" },
      },
    },
    x5_kurabin2 = {
      lines = {
        { id = "x5_kurabin2_default", text = "Not that I've seen. He sleeps on a stool by the gate with his axe across his knees, and he wakes at every owl. The Warsong laugh at him, but they don't laugh when he's right." },
      },
      choices = {
        { text = "A good leader worries for his people.", next = "BACK" },
        { text = "Enough about him. What else is there?", next = "BACK" },
      },
    },
    mastok = {
      lines = { { id = "mk_default", text = "That's the way of it. Mastok Wrilehiss keeps the tally for Orgrimmar and I keep the wagons rolling, and between us we know where every plank in Splintertree came from. Kuray'bin gives the orders, but he asks the two of us first whether there's rope enough to carry them out." } },
      choices = {
        { text = "And the Lumber Camp answers to you as well?", next = "mastok2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    mastok2 = {
      lines = { { id = "mk2_default", text = "The camp answers to the Warsong, and the Warsong answer to nobody they can avoid. They want blades yesterday and oil the day before, and when a wagon's lost they send a rider to ask me why, as if I'd hidden it." } },
      choices = {
        { text = "Soldiers should respect the ones who supply them.", next = "BACK", reply = "They should, and one day one of them will. Until then I'll settle for my wagons arriving.", fx = { align = { order = 1 } } },
        { text = "Warriors do the bleeding. Let them shout.", next = "BACK", reply = "They do bleed, I'll give them that. But they'd bleed a deal faster with no axes, and they forget it.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    camps = {
      lines = { { id = "cp_default", text = "Five years behind a human fence, with nothing to do and nothing to count but the days. When Thrall broke the gates I swore I'd never sit idle again, and I haven't. Lists and wagons may not sound like much to a young warrior, but they are mine, and nobody handed them to me through a fence." } },
      choices = {
        { text = "That is as good a reason as any I've heard.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xwar = {
      lines = { { id = "xw_default", text = "You're worth three of my runners. The axe crate went off the road near the lake when the kodo bolted, and it's heavy enough that the elves couldn't be bothered to drag it far. Bring it back without dropping it and I'll say your name to Kuray'bin." } },
      choices = { { text = "I'll keep both hands on it. Something else.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Locke Okarr, and I keep the supplies coming to the Warsong lumber camps. Or I would, if the night elves didn't keep ambushing my wagons and scattering everything across the forest." },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("Warsong Supplies") },
          text = "Saw blades, logging rope, a barrel of oil and the axe shipment, all of it lying somewhere between here and the camps. Find it before the elves do, because they'll throw it in the river just to spite us." },
        { id = "h_orc", when = { race = "Orc" },
          text = "One of the clans! Then you know what wood means to us now, walls and fires and a roof that isn't a Lordaeron prison camp. Help me get the supplies back where they belong." },
      },
      again = {
        { id = "h_again3", text = "I'll answer while I count. I can do both, which is why they gave me the job." },
        { id = "h_again", text = "Make it quick, I've saw blades to count before dark." },
        { id = "h_again2", text = "Once you're done talking, go find my supplies." },
      },
      choices = {
        { text = "Why does the Horde need this forest?", next = "need" },
        { text = "How do the elves keep getting at you?", next = "elves" },
        { text = "What happens if the supplies don't arrive?", next = "lost" },
        { text = "The elves were here first. You're stealing their trees.", next = "xstealing" },
        { text = "Mastok counts the wagons, and you fill them?", next = "mastok" },
        { text = "You were in the camps yourself.", next = "camps", when = { race = "Orc" } },
        { text = "I've hauled worse loads than a crate of axes.", next = "xwar", when = { class = { "WARRIOR", "SHAMAN" }, faction = "Horde" } },
        { text = "What's the worst thing you've lost on the road?", next = "w_worst" },
        { text = "You count everything. Count me in.", next = "x5_ask" },
        { text = "What's Kuray'bin like as a commander?", next = "x5_kurabin" },
        { text = "I'll find your supplies.", next = "END" },
      },
    },
    need = {
      lines = { { id = "ne_default", text = "Durotar is dust and rock, and Orgrimmar needs walls and beams and fuel for every forge. The nearest timber worth cutting is here, and the elves would sooner see it rot than see an orc use it." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK", fx = { learn = { "warsong" } } } },
    },
    elves = {
      lines = { { id = "el_default", text = "They come out of the trees without a sound and they're gone before the shouting starts. You can't see a Sentinel until she wants you to, and by then you've usually got an arrow in you." } },
      choices = {
        { text = "Then strike back. Make them fear the camps.", next = "elves_stance" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    elves_stance = {
      lines = { { id = "es_default", text = "The Warsong want to burn half the forest to smoke them out, and Mastok, who counts our wagons, says that would bring every Sentinel in Kalimdor down on us. I just want my wagons to arrive." } },
      choices = {
        { text = "Burn them out. Fear keeps the wagons safe.", next = "BACK", reply = "Fear, maybe, and a forest full of angry elves after. I'll pass that along to the Warsong, if they ask.", fx = { align = { light = -1 } } },
        { text = "Mastok is right. Cut what we need, no more.", next = "BACK", reply = "That's my thinking too, and Mastok's. Just get the wagons through and we'll all be happier.", fx = { align = { light = 1 } } },
      },
    },
    lost = {
      lines = { { id = "lo_default", text = "Then the camp stops cutting, and the camp boss shouts at me, and I shout at the runners, and nobody gets their supper. It's not glory, but an army runs on rope and oil as much as on blood." } },
      choices = {
        { text = "Somebody has to keep the lists.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xstealing = {
      lines = { { id = "xs_default", text = "And they'll be here long after, the way they tell it, since they live forever. My people were penned up in camps for years, so forgive me if I don't cry over a few trees." } },
      choices = {
        { text = "Their land is theirs. We should have asked.", next = "BACK", reply = "Maybe we should have, and maybe they'd have said no. Either way, the Warchief needs timber.", fx = { align = { honor = 1 } } },
        { text = "Land belongs to those who can hold it.", next = "BACK", reply = "Aye, and that's how the Horde's lived since the camps. I'll not apologise for surviving.", fx = { align = { honor = -1 } } },
      },
    },
    w_worst = {
      lines = {
        { id = "w_worst_default", text = "A whole wagon of saw blades, horses and all, two months back near the Silverwind road. Found the wagon a week later with the blades bent double and stuck in the trees in a circle around it, like a warning. The horses were never found." },
      },
      choices = {
        { text = "The elves did that?", next = "w_worst2" },
        { text = "Bent double? That's not just thieves.", next = "w_worst2" },
      },
    },
    w_worst2 = {
      lines = {
        { id = "w_worst2_default", text = "Elves, or something they keep in those woods. Mastok says ancients, the walking trees, and I laughed until I saw the size of the footprints. I haven't sent a wagon by that road since, and I've told every runner why." },
        { id = "w_worst2_w1", when = { class = "SHAMAN" }, text = "You talk to the spirits. Ask them what walks near Silverwind at night, and tell me before I send my next wagon." },
      },
      choices = {
        { text = "Good to warn your runners.", next = "BACK", fx = { trait = { cautious = 1 } } },
        { text = "I'd like to talk about something else, Locke.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "My job's moving supplies from Splintertree out to the Warsong camps. If it's on a wagon, it's on my list." } },
    warsong = { { id = "tp_warsong", text = "The Warsong cut the timber and I keep them in saws to do it. They're hard to like and harder to do without." } },
    _none = { { id = "tp_none", text = "That's not on any list of mine. Ask Mastok, or ask Kaylisk at the inn, who hears more than both of us." } },
  },
}

---------------------------------------------------------------------------
-- Innkeeper Kaylisk
---------------------------------------------------------------------------
P:NPC {
  key = "kaylisk", id = TODO_NPC("Innkeeper Kaylisk"), name = "Innkeeper Kaylisk", title = "Innkeeper", gender = "female",
  bible = "bibles/horde_outposts.md", role = "innkeeper", tier = "service",
  communities = { "splintertree" }, temper = { "gruff", "warm" }, values = { "practical", "generous" },
  notices = { "weary", "hunger" },

  impression = {
    first = "She feeds anyone in Horde colours and asks questions afterwards.",
    third = "{name} met Innkeeper Kaylisk, who keeps the inn at Splintertree Post.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "There's my favourite. In, in! The stew's hot and I saved you the good bowl." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "In, if you must. Stew's hot. Don't make trouble." },
    { id = "g_hello", text = "In, in, before the elves see the door open. There's stew, and it's hot, and that's the best I can say for it." },
    { id = "g_back", when = { metBefore = true }, text = "Still walking, I see. Sit, eat, and don't tell me what you killed." },
    { id = "g_flirt", when = { flirt = true, chance = 0.4, ["not"] = { npcFlag = "kaylisk_flirt_no" } }, cooldown = "2d",
      text = "In, before the elves see the door. You look well fed for once, and it suits you, so sit where I can look at it." },
    { id = "g_flirt_yes", when = { flirt = true, npcFlagBefore = "kaylisk_flirt_yes" }, priority = 8, cooldown = "1d",
      text = "There you are. I kept the good bowl back, the one without the chip in it, and I don't do that for grunts." },
    { id = "g_flirt_no", when = { npcFlagBefore = "kaylisk_flirt_no" }, priority = 8, once = true,
      text = "Stew's hot, and that's all you'll get from me today. I don't ask twice and I don't sulk, so sit down and eat." },
  },

  notice = {
    { id = "n_weary", cat = "weary", when = { resting = true },
      text = "You look like you've been sleeping in trees. There's a proper bed upstairs, or near enough." },
  },

  start = "hello",
  nodes = {
    dd_torek = {
      lines = {
        { id = "ddt_default", text = "Loudly, and with more Sentinels in them every time. The way they tell it, you killed Duriel Moonfire with one hand and carried Torek home with the other. I don't believe half of it, but the half I believe is enough." },
      },
      choices = {
        { text = "We hit the elves where it hurt. Good.", next = "BACK", reply = "Good for the Horde, maybe, but every raid brings a reprisal, and they'll come for these walls next. I'd rather you were here when they do.", fx = { align = { light = -1 } } },
        { text = "I take no joy in killing elves for lumber.", next = "BACK", reply = "Then keep that to yourself in front of the Warsong. They'd not take it kindly, though I don't think you're wrong.", fx = { align = { light = 1 } } },
        { text = "Let's speak of something else, Kaylisk.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_torek", tags = { "news" }, when = { questDone = TODO_QUEST("Torek's Assault") }, text = "Torek's raiders came back from the Silverwing Outpost drunk on blood and boasting, and every one of them told me you fought beside them. Sit down, before they start the story again from the beginning." },
        { id = "h_dd_outrunners", when = { questDone = TODO_QUEST("Ashenvale Outrunners") }, text = "Kuray'bin says the elf runners don't slip past Splintertree like they used to, and he says it's your doing. Good, because one of them set my storehouse alight last spring." },
        { id = "h_dd_deaths", when = { deaths = { min = 10 } }, text = "You've the look of someone the spirit healer knows by name, {class}. This forest kills the careless, so eat something and sleep before you go back out." },
        { id = "h_default", key = true,
          text = "Kaylisk, and this is my inn, for as long as the walls stand. Food, drink and a bed, and I'll keep your hearthstone tied here if you want somewhere to come back to." },
        { id = "h_orc", when = { race = "Orc" },
          text = "Sit down, sit down. You've the Warsong look about you, half asleep and still angry, so eat first and be angry after." },
        { id = "h_tauren", when = { race = "Tauren" },
          text = "Mind your horns on the beam, friend, everyone does. Kaylisk, and this is my inn, and there's grain in the back for those who'd rather not eat whatever the hunters brought in today." },
        { id = "h_flirt", when = { flirt = true, chance = 0.4, ["not"] = { npcFlag = "kaylisk_flirt_no" } }, cooldown = "3d",
          text = "You've a good scar on you, and you wear it well. Sit down before I say something foolish, because I've been on my feet since dawn." },
        { id = "h_flirt_yes", when = { flirt = true, npcFlagBefore = "kaylisk_flirt_yes" }, priority = 6, cooldown = "1d",
          text = "Alive again, and walking on your own legs. Good, because I'd have had words with the elves if you weren't." },
      },
      again = {
        { id = "h_again", text = "The pot won't stir itself, and I have hungry grunts." },
        { id = "h_again2", text = "Before the next patrol comes in starving, is there more I can do for you?" },
      },
      choices = {
        { text = "A warm bowl keeps the raiders fighting.", next = "BACK", reply = "That it does. Torek's lads would be dead without my stew.", fx = { align = { order = 1 } } },
        { text = "The raiders should eat what they kill.", next = "BACK", reply = "They kill elves. I don't cook elves.", fx = { align = { order = -1 } } },
        { text = "Torek's raiders are telling stories about me?", next = "dd_torek", when = { questDone = TODO_QUEST("Torek's Assault") } },
        { text = "Let me see what you have.", next = "BUSINESS" },
        { text = "How do you keep an inn in a war?", next = "war" },
        { text = "What's in the stew?", next = "stew" },
        { text = "Who comes through Splintertree?", next = "guests" },
        { text = "Where were you before Splintertree?", next = "past" },
        { text = "I'm a cook myself. Need a hand?", next = "cook", when = { profession = "Cooking" } },
        { text = "Does anyone look after you, Kaylisk?", next = "flirt", when = { flirt = true, ["not"] = { npcFlag = "kaylisk_flirt_no" } } },
        { text = "Thanks, Kaylisk.", next = "END" },
      },
    },
    flirt = {
      lines = {
        { id = "fl_default", text = "Nobody's offered, and I'd have thrown the stew at them if they had. You, though, I might only throw the bowl at, which is as near to sweet as I get in a war." },
        { id = "fl_again", when = { npcFlagBefore = "kaylisk_flirt_yes" }, priority = 5,
          text = "You do, when you come through that door alive, and that's enough looking after for an orc. Don't let it go to your head; I said the same to the stew pot this morning." },
      },
      choices = {
        { text = "Then I'll keep coming back alive, Kaylisk.", next = "flirt_yes", fx = { affinity = 1, trait = { charming = 1 }, npcFlag = { set = { "kaylisk_flirt_yes" }, clear = { "kaylisk_flirt_no" } } } },
        { text = "Lok'tar, Kaylisk. I'd take your stew over any feast in Orgrimmar.", next = "flirt_yes", when = { race = "Orc" },
          reply = "Hah! An orc with a civil tongue in {g:his|her} head, and a flattering one. Mind it doesn't get you hit.",
          fx = { affinity = 1, trait = { charming = 1 }, npcFlag = { set = { "kaylisk_flirt_yes" }, clear = { "kaylisk_flirt_no" } } } },
        { text = "My people say a full pot means a warm heart, Kaylisk.", next = "flirt_yes", when = { race = "Tauren" },
          reply = "Then mine must be scalding, because I've never once let this pot go empty.",
          fx = { affinity = 1, trait = { charming = 1 }, npcFlag = { set = { "kaylisk_flirt_yes" }, clear = { "kaylisk_flirt_no" } } } },
        { text = "You cook like a Darkspear mother, Kaylisk. That is high praise.", next = "flirt_yes", when = { race = "Troll" },
          reply = "From a troll, I'll take it, though I've met your mothers and they frighten me.",
          fx = { affinity = 1, trait = { charming = 1 }, npcFlag = { set = { "kaylisk_flirt_yes" }, clear = { "kaylisk_flirt_no" } } } },
        { text = "Throw the bowl at someone else, Kaylisk. I'm only here to eat.", next = "BACK",
          reply = "Suit yourself. Eat, then, and I'll save my aim for the elves.",
          fx = { trait = { reserved = 1 }, npcFlag = { set = { "kaylisk_flirt_no" }, clear = { "kaylisk_flirt_yes" } } } },
        { text = "Keep your mind on the stew, innkeeper.", next = "BACK",
          reply = "My mind's always on the stew, and it slipped for a moment, but it won't again. Sit and eat.",
          fx = { trait = { stern = 1 }, npcFlag = { set = { "kaylisk_flirt_no" }, clear = { "kaylisk_flirt_yes" } } } },
      },
    },
    flirt_yes = {
      lines = { { id = "fy_default", text = "Good, because I'm sick of burying the ones who don't. Come back alive, eat what I give you, and maybe one night, when the shutters are closed and the elves are quiet, I'll sit down with you." } },
      choices = {
        { text = "I'll hold you to that, Kaylisk.", next = "BACK",
          reply = "Hold me to it, then. Now eat, before it goes cold and you blame my cooking." },
      },
    },
    war = {
      lines = { { id = "wa_default", text = "By keeping the shutters closed and the fire low, and by not asking where the meat came from. We've had arrows through the roof twice this season, and both times I patched it before supper." } },
      choices = {
        { text = "That's the spirit of the Horde.", next = "war_stance" },
        { text = "Who shot the arrows?", next = "war_arrows" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    war_stance = {
      lines = { { id = "ws_default", text = "Or the spirit of a stubborn orc who's too tired to move. The grunts here would fight anything, but they won't fight on an empty belly, so I do my part." } },
      choices = {
        { text = "Every grunt here owes you. I'll remember that.", next = "BACK", reply = "Kind of you, and I'll take it, though most of them just grunt. Eat up.", fx = { align = { honor = 1 } } },
        { text = "Feed the fighters, forget the rest. That's war.", next = "BACK", reply = "A grunt would say that, and you're not wrong. But I'd feed the elves too, if they'd ever come to the door.", fx = { align = { honor = -1 } } },
      },
    },
    war_arrows = {
      lines = { { id = "wr_default", text = "Sentinels, from the ridge to the west, at night, when the lamps are lit. I don't think they were aiming at me; I think they were aiming at the roof, to tell us they could. I kept one of the arrows over the bar, to tell them we're still here." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK", fx = { learn = { "sentinels" } } } },
    },
    stew = {
      lines = { { id = "st_default", text = "Whatever the hunters bring in, and whatever grows near the post that the shamans say won't kill you. Today it's mostly deer, and maybe some of a furbolg's lunch, so don't look too closely." } },
      choices = {
        { text = "What won't you put in the pot?", next = "stew_never" },
        { text = "Let me ask you about something else.", next = "BACK", fx = { trait = { witty = 1 } } },
      },
    },
    stew_never = {
      lines = { { id = "sn_default", text = "Anything from the furbolg camps, because the beasts there are sick, and anything a troll brings in smiling. Kuray'bin swears his last offering was boar, and maybe it was, but I've never seen a boar with that many legs." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    guests = {
      lines = { { id = "gu_default", text = "Lumber crews who've lost a saw, runners from Zoram'gar with sand in everything, the odd tauren from the Barrens looking sad at the stumps, and grunts on their way to the Warsong camps. They all eat the same stew, and they all complain the same way." } },
      choices = {
        { text = "The tauren don't like the logging?", next = "guests_tauren" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    guests_tauren = {
      big = true,
      lines = { { id = "gt_default", text = "Hate it, and they're polite about it, which is worse. One sat at that table for an hour last week and told me the forest was crying, and I told him the forest could cry all it liked, so long as my roof had beams. Maybe I was hard on him." } },
      choices = {
        { text = "He's right. We take too much from this forest.", next = "BACK", fx = { align = { light = 1 } } },
        { text = "The Horde needs the wood. Tears won't build walls.", next = "BACK", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK", fx = { learn = { "warsong" } } },
      },
    },
    past = {
      lines = { { id = "pa_default", text = "In the camps, like most of us my age, stirring gruel for the humans' guards and planning how I'd poison them. Thrall got us out before I tried it, and I've cooked for orcs ever since, which is a much better use of a ladle." } },
      choices = {
        { text = "Would you really have poisoned them?", next = "past_poison" },
        { text = "Let me take this in another direction.", next = "BACK", fx = { learn = { "internment" } } },
      },
    },
    past_poison = {
      lines = { { id = "pp_default", text = "I thought about it every night, and I never did it, because they'd have hanged every orc in the kitchen for it. That's the thing you learn in a camp: anger keeps you warm, but patience keeps you alive, and the trick is having both." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK", fx = { learn = { "thrall" } } } },
    },
    cook = {
      lines = { { id = "co_default", text = "Not with my pot, you won't, nobody touches my pot. But tell me what the hunters are bringing in further out, because I'm tired of deer, and the grunts are tired of me being tired of deer." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Who's eating, who's sleeping, and who's coming back from the lumber camps. Most of the time." } },
    internment = { { id = "tp_intern", text = "I cooked for the humans' guards there. I cook for orcs now. That's all the history I need." } },
    _none = { { id = "tp_none", text = "Don't know, and the stew doesn't either. Ask someone who's been out past the trees." } },
  },
}

---------------------------------------------------------------------------
-- Vhulgra (wind rider master)
---------------------------------------------------------------------------
P:NPC {
  key = "vhulgra", id = TODO_NPC("Vhulgra"), name = "Vhulgra", title = "Wind Rider Master",
  bible = "bibles/horde_outposts.md", role = "flightmaster", tier = "service",
  communities = { "splintertree" }, temper = { "blunt", "steady" }, values = { "practical", "loyal" },
  notices = { "race" },

  impression = {
    first = "She trusts her beasts more than she trusts most people.",
    third = "{name} met Vhulgra, the wind rider master at Splintertree Post.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "{name}! Good. My riders like you. Where to?" },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Need to get out? Pay and get on. Don't waste my time." },
    { id = "g_hello", text = "Need to get out, or need to get somewhere? Either way, my riders are ready." },
    { id = "g_back", when = { metBefore = true }, text = "Back on the ground, I see. Where to this time?" },
  },

  notice = {
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "A tauren. The riders like your people, you know; you're the only ones who don't shout at them on take-off." },
  },

  start = "hello",
  nodes = {
    x5_ask = {
      lines = {
        { id = "x5_ask_default", text = "All right. Where are you headed from here, the Barrens, Orgrimmar, or somewhere I'd have to look up on the map?" },
      },
      choices = {
        { text = "Orgrimmar. I've business there.", next = "x5_ask2" },
        { text = "The Barrens. Back to the Crossroads.", next = "x5_ask2" },
      },
    },
    x5_ask2 = {
      lines = {
        { id = "x5_ask2_default", text = "A steady bird for you, then, not a fast one, because the winds over the Barrens are rough and the steady ones don't panic. Thunder's too old for that run, but his daughter's ready." },
      },
      choices = {
        { text = "Thank you, Vhulgra.", next = "BACK" },
        { text = "Before I fly, one more thing.", next = "BACK" },
      },
    },
    x5_kaylisk = {
      lines = {
        { id = "x5_kaylisk_default", text = "Feeds them and spoils them, and they love her more than they love me. She brings them scraps from the inn and talks to them like children, and the old grey one follows her around the post." },
      },
      choices = {
        { text = "Doesn't that make them soft?", next = "x5_kaylisk2" },
      },
    },
    x5_kaylisk2 = {
      lines = {
        { id = "x5_kaylisk2_default", text = "It makes them loyal, which is better than tough. A bird that loves the post will fly back to it through anything, and that's what I need when I'm carrying the wounded." },
      },
      choices = {
        { text = "Love makes a strong bond.", next = "BACK", reply = "Strong as rope, though Kaylisk won't hear that from me.", fx = { align = { light = 1 } } },
        { text = "Discipline makes a better beast.", next = "BACK", reply = "Discipline makes a scared beast, and scared beasts drop riders.", fx = { align = { light = -1 } } },
        { text = "Back to the birds. Something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_fall", when = { deathCause = "falling" }, text = "You've fallen off something high and died for it, I can tell by the way you look at my wind riders. They don't drop riders who hold on, so hold on, and stop jumping off cliffs to save time." },
        { id = "h_default", key = true,
          text = "Vhulgra. I keep the wind riders at Splintertree, and they'll carry you anywhere the Horde has a roost. Mind the beak, though, because they bite strangers." },
        { id = "h_alliance", when = { faction = "Alliance" },
          text = "You're a long way past the treeline for one of the Alliance, and my riders don't carry your kind. Say what you came to say, and keep your hands where the birds can see them." },
      },
      again = {
        { id = "h_again", text = "Anything else before you fly? The wind riders grow impatient on the perch." },
        { id = "h_again2", text = "Thunder is getting restless on the perch." },
      },
      choices = {
        { text = "A wind rider deserves a careful rider.", next = "BACK", reply = "They do. Most don't hold on properly.", fx = { align = { light = 1 } } },
        { text = "A wind rider's just a beast with wings.", next = "BACK", reply = "Then it'll treat you like a sack of grain.", fx = { align = { light = -1 } } },
        { text = "Show me where I can fly.", next = "BUSINESS" },
        { text = "Is it safe to fly over Ashenvale?", next = "safe" },
        { text = "What are wind riders like to keep?", next = "riders" },
        { text = "You fly the wounded out?", next = "wounded" },
        { text = "Where did the Horde find wind riders?", next = "origin" },
        { text = "I've ridden wolves all my life. Birds are different.", next = "wolves", when = { race = "Orc" } },
        { text = "Do your wind riders have names?", next = "w_names" },
        { text = "Ask me where I want to fly.", next = "x5_ask" },
        { text = "Kaylisk feeds the wind riders too?", next = "x5_kaylisk" },
        { text = "Thanks.", next = "END" },
      },
    },
    safe = {
      lines = { { id = "sa_default", text = "Safer than walking, most days. The Sentinels' archers can't reach you that high, and the hippogryphs keep to their own side of the sky, though I've seen one or two of them get curious." } },
      choices = {
        { text = "And if they come too close?", next = "close" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    close = {
      lines = { { id = "cl_default", text = "My riders are hungrier than their birds, and they know it. I don't pick those fights, but I don't forbid them either." } },
      choices = {
        { text = "Good. The sky is ours to hold as well.", next = "BACK", reply = "Aye, and my riders have said so for months. I'll not hold them back.", fx = { align = { order = -1 } } },
        { text = "Better to keep the peace up there.", next = "BACK", reply = "I'd not argue it. But you try telling a hungry rider that.", fx = { align = { order = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    riders = {
      lines = { { id = "ri_default", text = "Proud, hungry and loyal once they've decided you're worth the trouble. They eat more than a grunt and complain less, so I'll take them over most of the post." } },
      choices = {
        { text = "How do they decide you're worth it?", next = "riders_trust" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    riders_trust = {
      lines = { { id = "rt_default", text = "You feed them by hand for a month and let them bite you once without hitting back. After that, they'll fly through a storm for you, and you'd better do the same for them, because they remember who left them out in the rain." } },
      choices = {
        { text = "Did one ever bite you badly?", next = "riders_bite" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    riders_bite = {
      lines = { { id = "rb_default", text = "The old grey one took two fingers' worth of my hand when I was new to them, and I've still got the scar. I didn't hit him, and he's carried me home from three fights since, so I'd call that a fair trade." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK", fx = { trait = { brave = 1 } } } },
    },
    wounded = {
      lines = { { id = "wo_default", text = "When the lumber camps are hit, the ones who can't walk come here, and I strap them to a rider and send them to Orgrimmar or the Crossroads. Not all of them land breathing, but more do than would on a wagon through Sentinel country." } },
      choices = {
        { text = "That's a heavy job.", next = "wounded_heavy" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    wounded_heavy = {
      lines = { { id = "wh_default", text = "It's the job that needs doing. Kaylisk feeds them, the shamans bind them, and I fly them, and between the three of us Splintertree loses fewer than it should. I don't count the ones we lose; Mastok does that, and he never sleeps." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    origin = {
      lines = { { id = "or_default", text = "The wild ones nest on the high cliffs of Kalimdor, and the tauren knew them long before we came, and they taught us to ask them politely instead of throwing a net. It took the orcs a while to learn the asking part." } },
      choices = { { text = "I had something else on my mind.", next = "BACK", fx = { learn = { "cairne" } } } },
    },
    wolves = {
      lines = { { id = "wl_default", text = "They are. A wolf runs with you, but a wind rider carries you, and it can drop you any time it likes. The first time up, every orc grips too hard and shouts, and the bird remembers it for a season." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    w_names = {
      lines = {
        { id = "w_names_default", text = "Their own names, not mine. The old grey one is Thunder, because that's what he sounds like when he's angry, and he's angry most mornings. The young female I call Ashes, because she was born the night the Warsong camp burned." },
      },
      choices = {
        { text = "The camp burned?", next = "w_names2" },
        { text = "Thunder and Ashes. Good names.", next = "BACK", reply = "They earned them. Thunder for the noise she makes landing, and Ashes because she hatched while the camp burned." },
      },
    },
    w_names2 = {
      lines = {
        { id = "w_names2_default", text = "Two winters back, when the Sentinels came in the night and fired the storehouses. I flew the wounded out until dawn, with Ashes still in her shell in the nest. She hatched in the smoke, and she's never been afraid of anything since." },
        { id = "w_names2_w1", when = { class = "HUNTER" }, text = "A hunter, then. You'll know how a beast's first day shapes it. Ashes was born to fly through fire, and she does." },
      },
      choices = {
        { text = "A brave beast for a brave keeper.", next = "BACK", fx = { trait = { brave = 1 } } },
        { text = "I had something else on my mind, Vhulgra.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "The riders, the roosts, and what the sky over Ashenvale looks like on a bad day." } },
    sentinels = { { id = "tp_sent", text = "Good archers, poor reach. My riders stay above their arrows and below the hippogryphs." } },
    _none = { { id = "tp_none", text = "Don't know. The riders might, but they won't tell you." } },
  },
}

---------------------------------------------------------------------------
-- Qeeju (stable master)
---------------------------------------------------------------------------
P:NPC {
  key = "qeeju", id = TODO_NPC("Qeeju"), name = "Qeeju", title = "Stable Master",
  bible = "bibles/horde_outposts.md", role = "stablemaster", tier = "service",
  communities = { "splintertree" }, temper = { "wry", "calm" }, values = { "practical", "patient" },
  notices = { "pet" },

  impression = {
    first = "The beasts in his pens are the calmest things in the post.",
    third = "{name} met Qeeju, the troll stable master at Splintertree Post.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Hey, friend. Da beasts be quiet for you. Come in, and leave your worries at de gate." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Easy, mon. Da beasts don't like you today, so keep your voice down." },
    { id = "g_hello", text = "Easy, mon. Leave the shoutin' at the gate, for da beasts don't like it." },
    { id = "g_back", when = { metBefore = true }, text = "You come back for your beast, mon, or you bringin' me another one?" },
  },

  notice = {
    { id = "n_pet", cat = "pet", when = { pet = { named = true } },
      text = "Dat {pet} of yours, it look at me like it know me already. Beasts talk to each other, you know, and I got a good name among dem." },
  },

  start = "hello",
  nodes = {
    qws_lumber = {
      lines = {
        { id = "qws_lumber_l", narr = "He scratches the boar's ear slowly and lets out a long breath through his tusks.", text = "Dey trouble everything, mon. Every tree da Warsong cut, a nest come down wit' it, and da beasts dat live here come runnin' past da post wit' dere eyes white. Some of da wolves in my pens came to me dat way, half-starved and scared of every axe." },
      },
      choices = {
        { text = "Which beasts suffer the most?", next = "qws_worst" },
        { text = "Do the Warsong peons ever visit your pens?", next = "qws_peons" },
        { text = "Cutting the forest wounds every creature living in it.", next = "qws_wound", fx = { align = { light = 1 } } },
        { text = "Beasts move on. The Horde needs the wood.", next = "qws_need", fx = { align = { light = -1 } } },
        { text = "Let me ask about something else, Qeeju.", next = "BACK" },
      },
    },
    qws_worst = {
      lines = { { id = "qws_worst_l", text = "Da birds, mon, because dey can't take dere eggs wit' dem. Then da bears, because a bear who lose her den get angry, and an angry bear walk right into da camp. Da peons call dat an attack. I call it a bear goin' home." } },
      choices = {
        { text = "That's a fair way to see it.", next = "BACK", reply = "Fair don't help da bear, but it help me sleep.", fx = { affinity = 1 } },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    qws_peons = {
      lines = { { id = "qws_peons_l", text = "Sometimes, at night, when dey too tired to sleep. Dey sit wit' da wolves and don't say nothin', and da wolves let dem. A peon who cut trees all day and a wolf who lost his forest, dey got more in common than either one be knowin'." } },
      choices = {
        { text = "That's a quiet kind of kindness.", next = "BACK", reply = "Da best kind, mon. Nobody be shoutin' about it.", fx = { affinity = 1 } },
        { text = "Something else, then.", next = "BACK" },
      },
    },
    qws_wound = {
      lines = { { id = "qws_wound_l", text = "You talk like da old witch doctors back home, and dey be right more often than da warlords. But I be a stable master, not a shaman, and I can't stop no axe. All I can do be catchin' what run out of da trees and givin' it somewhere to rest." } },
      choices = {
        { text = "That's more than most would do.", next = "BACK", reply = "Maybe. It still don't feel like much, mon.", fx = { affinity = 1 } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    qws_need = {
      lines = { { id = "qws_need_l", text = "Dat be what da Warsong say, and maybe dey right, because da Horde got to build somethin' in dis land. Still, da beasts don't move on so easy as you think, mon. Dey move into da next valley, and da next valley already full, so somebody go hungry." } },
      choices = {
        { text = "War costs everyone something.", next = "BACK", reply = "Dat it do, mon. Even da ones who never pick a side.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Qeeju, an' dese be my stables. I keep your beasts fed and quiet while you go do whatever you hunters do in dese trees, and I don't ask too many questions." },
        { id = "h_troll", when = { race = "Troll" },
          text = "Ah, a Darkspear, far from da Echo Isles like me! Qeeju, and dese be my stables, and you be welcome to sit wit' da beasts any time you miss da sound of da sea, because dey breathe slow like da tide." },
      },
      again = {
        { id = "h_again", text = "Dat boar be wantin' his song soon, mon, so quick now." },
        { id = "h_again2", text = "Da beasts don't mind us talkin'." },
      },
      choices = {
        { text = "Do the Warsong lumber camps trouble the forest's beasts?", next = "qws_lumber" },
        { text = "Quiet beasts are happy beasts.", next = "BACK", reply = "Dat be true, mon. You learn well.", fx = { align = { light = 1 } } },
        { text = "Beasts need discipline, not coddling.", next = "BACK", reply = "Den keep your own beast, mon, and see how long it stay.", fx = { align = { light = -1 } } },
        { text = "I'd like to use the stables.", next = "BUSINESS" },
        { text = "How do you keep them so calm?", next = "calm" },
        { text = "Any beasts here worth taming?", next = "tame" },
        { text = "What do you sing to them?", next = "song" },
        { text = "How did a Darkspear end up in Ashenvale?", next = "home" },
        { text = "My pet's been off its food lately.", next = "pet_sick", when = { class = "HUNTER" } },
        { text = "What does a hunter's beast need in elf country?", next = "hnt_elf", when = { class = "HUNTER", faction = "Horde" } },
        { text = "Which beast here is your favourite?", next = "w_fav" },
        { text = "Thanks.", next = "END" },
      },
    },
    calm = {
      lines = { { id = "ca_default", text = "I talk to dem, and I sing a little, and I never let a grunt kick one. Most beasts only want to know who be in charge, and dat it ain't somebody angry." } },
      choices = {
        { text = "A gentle hand is best with any beast.", next = "BACK", reply = "Ya, mon, you know it. Gentle and sure, and dey follow you anywhere.", fx = { align = { light = 1 } } },
        { text = "Some only learn from the whip.", next = "BACK", reply = "Den dey learn to hate you, mon, and a beast dat hate you bite when you sleep. Not in my stable.", fx = { align = { light = -1 } } },
        { text = "The grunts kick the beasts?", next = "grunts" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    grunts = {
      lines = { { id = "gr_default", text = "Only once each, mon. Da first time, I explain it nice. Da second time, I let da raptor explain it, and da raptor not so nice as Qeeju, so word get around fast in a post dis small." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK", fx = { trait = { witty = 1 } } } },
    },
    tame = {
      lines = { { id = "ta_default", text = "Da forest got fine wolves and bears, and da elves' nightsabers if you be brave or stupid. Dere be a big black cat dat walk da hills to da north, too, but nobody come back from looking for her with all deir parts." } },
      choices = {
        { text = "Tell me more about this black cat.", next = "cat" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    cat = {
      lines = { { id = "ct_default", text = "Big as a kodo calf and quiet as a shadow, and she walk da same path every night like she own it. Some hunters say she be a spirit, some say she just a cat, and Qeeju say whatever she be, she don't want a saddle." } },
      choices = {
        { text = "I'll be the one to tame her.", next = "cat_brag" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    cat_brag = {
      lines = { { id = "cb_default", text = "Ha! Dat be what da last three said, mon. If you do it, you bring her here first, and Qeeju give her da best corner and a whole deer, and we see who be taming who." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK", fx = { trait = { brave = 1 } } } },
    },
    song = {
      lines = { { id = "sg_default", text = "Old songs from the islands, about the tide and the raptors and da loa who watch the hunt. The beasts don't understand the words, but dey understand a slow voice, and a slow voice be hard to find in a war camp." } },
      choices = { { text = "I have another question for you.", next = "BACK", fx = { learn = { "echo_isles" } } } },
    },
    home = {
      lines = { { id = "ho_default", text = "Same as all of us, mon. Thrall gave da Darkspear a home in Durotar when we had none, and when da Warsong came to cut dese trees, somebody had to mind da wolves. Qeeju be good wit' beasts and bad wit' axes, so here I be." } },
      choices = {
        { text = "Do you miss the islands?", next = "home_miss" },
        { text = "I would rather hear about something else.", next = "BACK", fx = { learn = { "darkspear" } } },
      },
    },
    home_miss = {
      big = true,
      lines = { { id = "hm_default", text = "Every night. Zalazane still sit on da Echo Isles wit' his hexed slaves, and some say Vol'jin should take dem back now, and some say Durotar be home enough. Qeeju just want to hear da sea again before he old." } },
      choices = {
        { text = "Take the islands back. They're your people's home.", next = "BACK", fx = { align = { order = -1 }, learn = { "echo_isles" } } },
        { text = "Durotar's home now. Stand with the Horde there.", next = "BACK", fx = { align = { order = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    pet_sick = {
      lines = { { id = "ps_default", text = "Den you let it drink from da wrong stream, maybe, or it eat somet'ing from near da furbolg camps, where da water go bad. Give it clean meat and clean water for three days, and if it still sad, bring it to Qeeju and I sing to it." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK", fx = { learn = { "furbolgs" } } } },
    },
    hnt_elf = {
      lines = { { id = "hel_d", text = "Quiet, mon, more than anything. The elves' cats can hear a wolf pant from across the river, so teach yours to lie still in the brush, and feed it before you go out, because a hungry beast be a noisy beast." } },
      choices = { { text = "Fed and quiet. Thanks, Qeeju.", next = "BACK", fx = { trait = { cautious = 1 } } } },
    },
    w_fav = {
      lines = {
        { id = "w_fav_default", text = "De old boar in de corner pen, mon, de one wit' de broken tusk. His hunter go into Blackfathom Deeps a year ago and not come back. Nobody come for him, so I keep him, and he follow me around de post like a big ugly shadow." },
      },
      choices = {
        { text = "You never found his hunter?", next = "w_fav2" },
        { text = "He's lucky to have you.", next = "BACK", reply = "We be lucky to have each other, mon. He lean on me till I fall over, an' dat be our arrangement." },
      },
    },
    w_fav2 = {
      lines = {
        { id = "w_fav2_default", text = "Never. Somebody say she drown, somebody say de naga take her. De boar still look at de path every evening, waitin'. I sit wit' him and I sing de tide song, and he lean on me till I fall over. Dat be our arrangement." },
        { id = "w_fav2_w1", when = { class = "HUNTER" }, text = "You got a beast too. If you ever don't come back, mon, I promise yours get de same as him. Not that I want you not to come back." },
      },
      choices = {
        { text = "That's a kindness.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "I have another question for you, Qeeju.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Beasts, mon, and the songs that calm them. Not much else worth knowin'." } },
    echo_isles = { { id = "tp_echo", text = "Home, mon, and Zalazane sittin' on it like a vulture. One day we take it back." } },
    _none = { { id = "tp_none", text = "Qeeju don't know dat one, mon. Ask a beast; dey know more dan you t'ink." } },
  },
}
