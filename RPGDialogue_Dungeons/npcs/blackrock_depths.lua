-- Blackrock Depths: the Dark Iron city under the mountain. Lokhtos Darkbargainer trades for the
-- Thorium Brotherhood, Kharan Mighthammer and Marshal Windsor sit in the Detention Block with
-- Commander Gor'shak, and the ghost of Franclorn Forgewright mourns over his own tomb.
-- Voices: bibles/dg_lokhtos.md, bibles/dg_kharan.md, bibles/dg_windsor.md, bibles/dg_gorshak.md, bibles/dg_franclorn.md
local P = RPGDialogueAPI:Pack("rpgd.dungeons")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Lokhtos Darkbargainer: the Thorium Brotherhood's dealer in the Grim Guzzler.
---------------------------------------------------------------------------
P:NPC {
  key = "dg_lokhtos", id = TODO_NPC("Lokhtos Darkbargainer"), name = "Lokhtos Darkbargainer",
  title = "The Thorium Brotherhood", bible = "bibles/dg_lokhtos.md", role = "quartermaster", tier = "quest",
  temper = { "shrewd", "gruff" }, values = { "practical", "loyal" },
  notices = { "craft", "race" },
  impression = {
    first = "A Dark Iron who trades with outsiders and doesn't care who sees it.",
    third = "{name} did business with Lokhtos Darkbargainer, the Thorium Brotherhood's man in the Grim Guzzler.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "There ye are, friend o' the Brotherhood! Pull up a stool, an' I'll show ye a few things I keep for my best customers." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Hmph. You again. Keep yer voice down, an' tell me plainly what ye're buyin', for I've no time for idle talk." },
    { id = "dp_rep_tb_h", when = { rep = { faction = "Thorium Brotherhood", min = "Honored" } }, text = "Honoured by the Brotherhood, are you? Then perhaps we can do some real business, friend." },
    { id = "dp_rep_tb_e", when = { rep = { faction = "Thorium Brotherhood", min = "Exalted" } }, text = "Exalted among the Brotherhood! I've a few things in my pack that I don't show just anyone." },
    { id = "g_default", text = "Keep yer voice down, outsider. The Brotherhood does its trading here because the Emperor's guards are too busy drinking to notice." },
    { id = "g_contract", when = { questActive = TODO_QUEST("A Binding Contract") }, text = "Ye've a contract to bind, have ye? Bring me the thorium and the Brotherhood will hold to its word, as it always does." },
    { id = "g_back", when = { metBefore = true }, text = "Here again, with dark iron on yer hands, I hope. Talk's cheap down here, but ore isn't." },
  },

  notice = {
    { id = "n_smith", cat = "craft", when = { profession = { "Blacksmithing" } },
      text = "A smith, eh? Then ye'll want what's in my ledger, and ye'll know it's worth every core of fire it costs." },
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "A Bronzebeard in the Guzzler. Mind yer {g:beard|braids}, {g:lad|lass}, because half the room would trade {g:it|them} for a round." },
  },

  start = "hello",
  nodes = {
    w8_frg = {
      lines = { { id = "w8_frg_a", text = "The forges, aye, for there's no fire on this world hotter than the one under Shadowforge City. The Emperor, no, and the things that walk out of the Firelord's hall, never in this life." } },
      choices = {
        { text = "Could the Brotherhood build its own forge?", next = "w8_frg2" },
        { text = "Why risk coming down here to trade?", next = "w8_frg2" },
        { text = "I'm a blacksmith. What makes Dark Iron fire different?", next = "w8_frg2_g", when = { profession = "Blacksmithing" } },
        { text = "I'd like to talk about something else, Lokhtos.", next = "BACK" },
      },
    },
    w8_frg2 = {
      lines = {
        { id = "w8_frg2_a", text = "We have one, up in the Searing Gorge, an' it burns well enough for most work. But the dark iron wants the deep fire, an' so we come down here tae trade, an' every Brother who does it knows he might no' climb back up." },
      },
      choices = {
        { text = "I'll bring you what I find.", next = "BACK" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    w8_frg2_g = {
      lines = {
        { id = "w8_frg2_bs", when = { profession = "Blacksmithing" }, text = "It's fed from below, from the Firelord's own vein, an' it doesnae cool like a coal fire does. Bring me cores from his hall an' I'll show ye what a Brotherhood smith can do wi' that heat, if ye've the stomach tae learn it." },
      },
      choices = {
        { text = "I'll bring you what I find.", next = "BACK" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },


    lk_bar = {
      lines = { { id = "lkb_1", text = "Strange is the kindest word for it. Ye've Private Rocknot, who'd drink the barrels dry if Plugger let him, a goblin called Ribbly hidin' from his own family, and the Emperor's guards, who come in for the thunderbrew an' leave wi' no memory o' the evening." } },
      choices = {
        { text = "Why is Ribbly hiding from his family?", next = "lk_bar2" },
        { text = "Drunk guards make poor watchmen. Clever of you.", next = "BACK", reply = "Clever's the job, friend. Nobody hears a bargain bein' struck in a room where Rocknot's singin'." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    lk_bar2 = {
      lines = { { id = "lkb2_1", text = "Ask him yerself, if ye want an earful; it's a goblin matter, which means money an' a grudge. What matters tae me is the noise, because nobody hears a bargain bein' struck in a room where Rocknot's singin'." } },
      choices = {
        { text = "Then here's to Rocknot's singing.", next = "BACK", reply = "Aye, though ye'll no' say that once ye've heard it." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    lk_start = {
      lines = { { id = "lks_1", text = "Bring me the residue the Emperor's own folk leave behind, the black grit that clings tae every Dark Iron who works the forges here. Gather enough of it an' I'll put yer name in the ledger, an' that's the first step on a long stair." } },
      choices = {
        { text = "How does a bit of grit prove anything?", next = "lk_start2" },
        { text = "My clan won't forget what your Emperor did.", next = "lk_start2", when = { race = "Dwarf" } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    lk_start2 = {
      lines = { { id = "lks2_1", text = "By accident? Nobody fights the Emperor's folk by accident, an' that's the only way tae earn it. As for grudges, Bronzebeard, the Brotherhood remembers the War o' the Three Hammers as well as ye do; we only want the next three hundred years tae go better." } },
      choices = {
        { text = "Then the grit's a good place to start.", next = "BACK", reply = "It is. Mind ye bring it in a sack, not yer pockets; it stains." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Lokhtos Darkbargainer, of the Thorium Brotherhood. We're the Dark Irons who'd sooner work the forge than kneel to Thaurissan's ghost or the fire lord he woke." },
        { id = "h_dwarf", when = { race = "Dwarf" }, text = "Aye, I know what ye think of my kin, and ye've the right to think it. But the Brotherhood isn't the Emperor, and our hammers don't answer to him." },
      },
      again = {
        { id = "h_again", text = "Make it quick, the bouncers are watching." },
        { id = "h_again2", text = "Speak, though my ears aren't free forever." },
      },
      choices = {
        { text = "Does your Emperor know you trade with outsiders?", next = "lo_traitor" },
        { text = "Who are the Thorium Brotherhood?", next = "brotherhood" },
        { text = "You trade under the Emperor's nose.", next = "nose" },
        { text = "What does the Brotherhood want with fiery cores?", next = "cores" },
        { text = "Tell me about the plans you sell.", next = "plans", when = { profession = { "Blacksmithing" } } },
        { text = "What do you have for trade?", next = "BUSINESS" },
        { text = "The Guzzler has a strange crowd for a hideout.", next = "lk_bar" },
        { text = "How does an outsider start with the Brotherhood?", next = "lk_start" },
        { text = "Do you ever miss working the Emperor's forges?", next = "w8_frg" },
        { text = "I'll leave you to your bargains.", next = "END" },
      },
    },
    lo_traitor = {
      lines = {
        { id = "lot_default", narr = "He glances at the drunken guards by the door, then back at you, and smiles thinly.", text = "If he did, I'd be hangin' from a chain over the Molten Span by supper. The Brotherhood broke from Thaurissan's court long ago. We serve the forge, not the Firelord, an' certainly not an Emperor who kneels to him." },
      },
      choices = {
        { text = "So the Brotherhood are rebels?", next = "lo_tr_rebel" },
        { text = "Why stay in Blackrock, then?", next = "lo_tr_stay" },
        { text = "Turning on your own king is no honor.", next = "lo_tr_honor", fx = { align = { honor = 1 } } },
        { text = "A king who bows to a fire god deserves betrayal.", next = "lo_tr_deserve", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    lo_tr_rebel = {
      lines = {
        { id = "lotr_default", text = "Rebels is a big word for a handful o' smiths an' smugglers. We trade, we forge, we keep our heads down. One day the Firelord's grip will slip, an' when it does, the Dark Iron will need someone who still remembers what a dwarf's forge is for." },
      },
      choices = {
        { text = "I hope that day comes.", next = "BACK", reply = "Aye. Until then, buy somethin' an' keep yer voice down.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    lo_tr_stay = {
      lines = {
        { id = "lots_default", text = "Where else would a smith go? The best forges in the world are here, under the mountain, an' a smith goes where the fire is. Also, nowhere else would have us. The Bronzebeards would hang a Dark Iron on sight, Brotherhood or no." },
      },
      choices = {
        { text = "That's a hard place to be.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    lo_tr_honor = {
      lines = {
        { id = "loth_default", narr = "His jaw tightens.", text = "Honor? Thaurissan's honor is a slave's collar with gold on it. My honor is in the anvil, an' that I've never broken. Mind yer judgments, outsider, in a tavern full o' Dark Iron." },
      },
      choices = {
        { text = "My apologies.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    lo_tr_deserve = {
      lines = {
        { id = "lotd_default", text = "Quiet! Not so loud. But aye, there's more than one Dark Iron in this hall who'd raise a mug to that, if they weren't so frightened. Here, I'll knock a few copper off yer next purchase." },
      },
      choices = {
        { text = "Much obliged.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    brotherhood = {
      lines = { { id = "b_default", text = "Smiths, mostly, who walked out of the Emperor's forges when the fire lord's servants started giving the orders. Our brothers keep Thorium Point up on the Searing Gorge cliffs, and I keep the cellar door open for them down here." } },
      choices = {
        { text = "What turned you against your own people?", next = "turn" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    turn = {
      lines = { { id = "t_default", text = "Ask a Dark Iron who he serves and he'll name the Emperor, but my own people are slaves to Ragnaros and don't know it. Thaurissan called the Firelord up three hundred years ago and was burned to ash for it, and we've served the fire that ate him ever since." } },
      choices = {
        { text = "Then your people deserve to be freed.", next = "BACK", reply = "Freed, aye, though I'd settle for awake. If outsiders are what it takes to break the Firelord's grip, I'll sell to outsiders and sleep fine.", fx = { align = { light = 1 }, learn = { "thorium_brotherhood" } } },
        { text = "Your people chose the fire. Let them burn.", next = "BACK", reply = "Hard words, and ye're not wrong that we chose it once. But my grandsire didn't choose, and neither did the children born in this city since.", fx = { align = { light = -1 }, affinity = -1, learn = { "thorium_brotherhood" } } },
        { text = "I had something else on my mind.", next = "BACK", fx = { learn = { "thorium_brotherhood" } } },
      },
    },
    nose = {
      lines = { { id = "no_default", text = "Plugger Spazzring runs this bar, and Plugger cares about coin and thunderbrew, in that order. As long as the taps run, nobody asks why Lokhtos sits in the corner with a ledger." } },
      choices = {
        { text = "And if the Emperor learns of it?", next = "learns" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    learns = {
      lines = { { id = "le_default", text = "Then I'll be a cinder in the Grim Guzzler's fireplace by morning. Every Brother takes that bet, outsider, so don't go boasting about where ye bought yer plans." } },
      choices = {
        { text = "Your secret is safe with me.", next = "BACK", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    cores = {
      lines = { { id = "c_default", text = "Fiery cores and lava cores come out of the Firelord's own hall, from the creatures that serve him. Hand them to the Brotherhood and ye prove whose side ye're on, and that's worth more to us than any coin." } },
      choices = {
        { text = "So the Brotherhood buys loyalty.", next = "BACK", reply = "We buy proof, which is rarer. Loyalty is what ye call it after the proof's been piling up a while.", fx = { align = { order = 1 } } },
        { text = "I'll fight Ragnaros for my own reasons.", next = "BACK", reply = "Good, keep them. The Brotherhood doesn't care why ye swing, only that ye're swinging at the right thing.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    plans = {
      lines = { { id = "p_default", text = "Dark iron plate, fiery weapons, things no Bronzebeard forge has seen in three hundred years. The Brotherhood shares them only with smiths who've earned our trust, so earn it." } },
      choices = {
        { text = "I intend to.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },

  topics = {
    ragnaros = { { id = "tp_rag", text = "The Firelord sleeps below us in the Molten Core, and every Dark Iron in this city works for him whether they know it or not." } },
    _none = { { id = "tp_none", text = "I sell plans, not gossip. Ask someone with fewer guards watching him." } },
  },
}

---------------------------------------------------------------------------
-- Kharan Mighthammer: Bronzebeard prisoner in the Detention Block, who knows Dagran's fate.
---------------------------------------------------------------------------
P:NPC {
  key = "dg_kharan", id = TODO_NPC("Kharan Mighthammer"), name = "Kharan Mighthammer",
  bible = "bibles/dg_kharan.md", role = "questgiver", tier = "quest",
  temper = { "weary", "proud" }, values = { "loyal", "honest" },
  notices = { "race", "faction" },
  impression = {
    first = "A Bronzebeard worn thin by the cells, carrying a tale he dreads to tell.",
    third = "{name} found Kharan Mighthammer chained in the Detention Block of Blackrock Depths.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ye've come back for me, friend, an' that warms an old dwarf's heart. The stone keep ye, for ye've been a true friend." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you again. I'm weary, an' this cell's cold, so say what ye've come tae say." },
    { id = "dp_rep_tb_f", when = { rep = { faction = "Thorium Brotherhood", min = "Friendly" } }, text = "The Thorium Brotherhood speaks for you, I hear. They've no love for the Dark Irons in this city, and I've less love still." },
    { id = "g_default", text = "Another face that isn't a Dark Iron jailer. Thank the stone for small mercies, friend." },
    { id = "g_tale", when = { questActive = TODO_QUEST("Kharan's Tale") }, text = "Ye've come for the tale, then. Sit, if ye can find a dry patch, because it isn't a short one." },
    { id = "g_news", when = { questActive = TODO_QUEST("The Bearer of Bad News") }, text = "Ye're carrying my tale to Ironforge, aren't ye? Tell Magni gently, if there's any way to tell a king such a thing gently." },
  },

  notice = {
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "A Bronzebeard! I'd stand up and clasp yer arm, {g:lad|lass}, if these chains reached that far." },
    { id = "n_horde", cat = "faction", when = { faction = "Horde" },
      text = "Horde, are ye? Well, I've less quarrel with ye than with the ones who locked this door." },
  },

  start = "hello",
  nodes = {
    x6_magni = {
      lines = {
        { id = "x6_magni_l0", text = "In the High Seat, wi' nobody else in the room, an' his voice so quiet I had tae lean in tae hear it. He said, bring her home, Kharan, whatever she says tae ye, an' he gave me his own ring as a token so she'd know he'd sent me." },
      },
      choices = {
        { text = "Does Moira know you carry his ring?", next = "x6_magni2" },
        { text = "A father's grief. That's a heavy charge.", next = "BACK", reply = "Heavy enough tae bend a stronger back than mine. I showed Moira the ring, an' the Dark Irons took it off me with my boots." },
      },
    },
    x6_magni2 = {
      lines = {
        { id = "x6_magni2_l0", text = "I showed it her, in the throne room, an' she looked at it a long while an' said nothin', an' then the guards came. The Dark Irons took the ring off me with my boots, an' that's the part I cannae forgive myself for." },
      },
      choices = {
        { text = "Then we'll get it back.", next = "BACK", fx = { affinity = 1 } },
        { text = "The king won't blame you for that.", next = "BACK" },
      },
    },
    x6_guards = {
      lines = {
        { id = "x6_guards_l0", text = "They mutter that the Emperor's temper is worse every week, an' that the ambassador from the fire below makes demands o' him in the throne room as if Thaurissan were the servant. They're frightened, the lot o' them, an' frightened guards drink an' talk." },
      },
      choices = {
        { text = "The Dark Irons fear their own master?", next = "x6_guards2" },
        { text = "An ambassador from the fire. Ragnaros's servant?", next = "x6_guards2" },
      },
    },
    x6_guards2 = {
      lines = {
        { id = "x6_guards2_l0", text = "They fear what's under their master, an' they've good reason, for it's what burned their grandfathers. I've heard a guard weepin' in the dark after his shift, an' I'll tell ye honestly, I didnae enjoy it as much as I'd have expected." },
      },
      choices = {
        { text = "Even enemies can be pitied.", next = "BACK" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    w8_if = {
      lines = { { id = "w8_if_a", text = "The sound o' the Great Forge, mostly, the hammers goin' all day an' all night like the mountain's own heartbeat. An' the Stonefire Tavern, an' a lass who served me ale there an' never once let me pay the full price." } },
      choices = {
        { text = "She's probably still there.", next = "w8_if2" },
        { text = "The forge still rings, Kharan.", next = "w8_if2" },
        { text = "I drank at the Stonefire last month.", next = "w8_if2_g", when = { race = "Dwarf" } },
        { text = "I have another question for you, Kharan.", next = "BACK" },
      },
    },
    w8_if2 = {
      lines = {
        { id = "w8_if2_a", text = "If she is, tell her Kharan owes her the difference, an' he'll pay it in person one day. A dwarf can sit in a cell a long time on the thought o' one good mug, {g:lad|lass}, an' I've been sittin' on mine for a long while." },
      },
      choices = {
        { text = "You'll drink there again.", next = "BACK" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w8_if2_g = {
      lines = {
        { id = "w8_if2_dw", when = { race = "Dwarf" }, text = "Did ye now? Then ye've drunk my share an' I'll forgive ye for it, if ye get me back there tae drink yours. Tell me the forge still sounds the same, an' I'll believe ye." },
      },
      choices = {
        { text = "You'll drink there again.", next = "BACK" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_default", key = true, text = "Kharan Mighthammer, sent by King Magni himself to find his daughter. I found her, aye, and the Dark Irons found me, and I've been rotting here ever since." },
        { id = "h_done", tags = { "news" }, when = { questDone = TODO_QUEST("The Bearer of Bad News") }, text = "So the king knows now. I've dreaded that day longer than I've sat in this cell, and I'm glad it was ye who carried it and not some herald." },
      },
      again = {
        { id = "h_again", text = "There's nothing but time down here, so take yer pick." },
        { id = "h_again2", text = "The rats in here have heard all my stories, friend, so ye're a welcome change." },
      },
      choices = {
        { text = "What happened to Princess Moira?", next = "moira" },
        { text = "How did you end up in this cell?", next = "cell" },
        { text = "The Dark Irons keep a good prison.", next = "prison" },
        { text = "Ironforge still asks after you, Kharan.", next = "ironforge", when = { race = "Dwarf" } },
        { text = "A Bronzebeard talking to the Horde? No grudges?", next = "horde", when = { faction = "Horde" } },
        { text = "What do you need from me?", next = "BUSINESS" },
        { text = "What do you remember of Ironforge, sitting here?", next = "w8_if" },
        { text = "Tell me about King Magni. How did he send you?", next = "x6_magni" },
        { text = "What do the guards say when they think you're asleep?", next = "x6_guards" },
        { text = "Stay strong. I'll be back.", next = "END" },
      },
    },
    moira = {
      lines = { { id = "m_default", text = "Taken by Dagran Thaurissan, the Emperor himself, and the court calls it a kidnapping. But I saw her in the throne room, friend, and she wasn't in chains, and she called him husband." } },
      choices = {
        { text = "Bewitched, surely.", next = "bewitched" },
        { text = "Maybe she chose him.", next = "chose" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    bewitched = {
      lines = { { id = "bw_default", text = "Every night I tell myself so, and the king will tell himself the same. Thaurissan has sorcery enough, and the fire lord's priests have more, so it may well be true." } },
      choices = {
        { text = "Then she must be rescued, whatever she says.", next = "BACK", reply = "There speaks the king's heart, and mine too. I only pray the rescue doesn't break what's left of her.", fx = { align = { order = 1 } } },
        { text = "If she's free in her mind, let her choose.", next = "BACK", reply = "Ye'd say that in a tavern, but say it to a father and see where it gets ye. Still, I've wondered it myself in the dark.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    chose = {
      lines = { { id = "ch_default", text = "Bite yer tongue in front of a Bronzebeard. Though I'll own she had a proud stubborn streak, and a princess with nothing to do but be married off might listen to a crowned Emperor's sweet words." } },
      choices = {
        { text = "That would break Magni's heart.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    cell = {
      lines = { { id = "c_default", text = "I got too close to the throne room, and a squad of the Emperor's guard got closer to me. They've kept me alive because a king's messenger might be worth ransom someday, and the day never comes." } },
      choices = {
        { text = "Others are locked up here too.", next = "others" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    others = {
      lines = { { id = "o_default", text = "A Stormwind marshal named Windsor sits a few cells down, and an orc commander called Gor'shak shouts at the guards every morning. I've had worse neighbours in Ironforge, truth be told." } },
      choices = {
        { text = "I'll see what I can do for them.", next = "BACK", fx = { affinity = 1, learn = { "detention_block" } } },
        { text = "I have another question for you.", next = "BACK", fx = { learn = { "detention_block" } } },
      },
    },
    prison = {
      lines = { { id = "pr_default", text = "Good enough to keep a Mighthammer in it, and that's saying something. Still, every lock has a key, and Dark Iron jailers drink at the Grim Guzzler like everybody else." } },
      choices = {
        { text = "So the keys are in a tavern?", next = "keys" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    keys = {
      lines = { { id = "k_default", text = "The jailers carry them, and the jailers carry them to the Guzzler when their shift ends, so ye can work out the rest. Mind the bouncers, though, because Plugger Spazzring doesn't take kindly to brawls he hasn't started himself." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    ironforge = {
      lines = { { id = "if_default", text = "Does it, now? I'd have thought they'd carved my name on a memorial stone and gone back to their ale. Tell me true, {g:lad|lass}, how's the king bearing up without his daughter?" } },
      choices = {
        { text = "He's grieving, but he's still our king.", next = "BACK", reply = "Aye, that's Magni. He'd stand at the forge with a broken heart and never let the hammer slip.", fx = { affinity = 1 } },
        { text = "He's shut himself in the throne room.", next = "BACK", reply = "Then my tale will hit him all the harder. I'd almost rather stay in this cell than be the one to tell it." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    horde = {
      lines = { { id = "hd_default", text = "Grudges? Not in a cell, an' not wi' ye, who didnae put me in it. The orc down the row, Gor'shak, has been the best company I've had in years, an' Ironforge needn't hear a word o' that." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
  },

  topics = {
    moira = { { id = "tp_moira", text = "The king's only daughter, and the Emperor's wife now, gods help us all.", next = "moira" } },
    _none = { { id = "tp_none", text = "I've been in a cell for longer than I care to count. Whatever ye're asking about, I've likely missed it." } },
  },
}

---------------------------------------------------------------------------
-- Marshal Windsor: the Stormwind marshal held in the Detention Block, waiting on his escape.
---------------------------------------------------------------------------
P:NPC {
  key = "dg_windsor", id = TODO_NPC("Marshal Windsor"), name = "Marshal Windsor",
  bible = "bibles/dg_windsor.md", role = "escort", tier = "quest",
  temper = { "stern", "dutiful" }, values = { "loyal", "brave" },
  notices = { "faction", "class" },
  impression = {
    first = "A soldier of Stormwind still standing straight in a Dark Iron cell.",
    third = "{name} found Marshal Windsor imprisoned in Blackrock Depths.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Stand easy, {class}, and welcome back. You're the best friend a prisoner ever had, and I'll not forget it." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back at my cell. Open the door if you're going to, and spare me the talk; I've waited long enough." },
    { id = "g_default", text = "Stand easy, {class}. If you've come through all that to reach this cell, you're the best news I've had in months." },
    { id = "g_break", when = { questActive = TODO_QUEST("Jail Break!") }, text = "Is it time? Then get this door open and keep close, because the Dark Irons won't let us walk out of here politely." },
  },

  notice = {
    { id = "n_ally", cat = "faction", when = { faction = "Alliance" },
      text = "Alliance colours. Light be praised, Morgan's Vigil hasn't forgotten me after all." },
    { id = "n_horde", cat = "faction", when = { faction = "Horde" },
      text = "A Horde soldier. Strange days, when I'm glad to see one of you on this side of a Dark Iron door." },
  },

  start = "hello",
  nodes = {
    x6_men = {
      lines = {
        { id = "x6_men_l0", text = "Twelve good soldiers of Stormwind, hand-picked, and Tobias Seecher, who wasn't hand-picked but volunteered so loudly I couldn't refuse him. Four of them are still alive, as far as I know, and every one of the others has a name I say aloud at night." },
      },
      choices = {
        { text = "You blame yourself for their deaths.", next = "x6_men2" },
        { text = "Tobias is one of the four, I take it.", next = "x6_men2" },
      },
    },
    x6_men2 = {
      lines = {
        { id = "x6_men2_l0", text = "A commander always does, and should, a little. They followed me because I asked, and I led them carelessly on the road past the Steppes. When I'm out, I'll write to each of their families myself, and I'll not let a clerk do it for me." },
      },
      choices = {
        { text = "That's the right thing to do.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    x6_prisoners = {
      lines = {
        { id = "x6_prisoners_l0", text = "Kharan Mighthammer is the best of them, a Bronzebeard who'd sooner die than talk. The orc, Gor'shak, is a soldier, whatever banner he's under, and I've come to respect his roaring. The rest, the killers and the Crusader, I'd leave where they are." },
      },
      choices = {
        { text = "An orc and a marshal, allies in a cell.", next = "x6_prisoners2" },
        { text = "Even the Crusader? He's human, like you.", next = "x6_prisoners2" },
      },
    },
    x6_prisoners2 = {
      lines = {
        { id = "x6_prisoners2_l0", text = "Strange company makes strange respect. As for the Crusader, his kind would burn half of Stormwind if they thought it carried the plague, and I'll not open a door to that. A cell has taught me a great deal about who my real enemies are." },
      },
      choices = {
        { text = "And who are they?", next = "BACK", reply = "The ones who smile in Stormwind's court. Get me out, and I'll tell you more." },
        { text = "Fair judgement, Marshal. Something else.", next = "BACK" },
      },
    },
    w8_str = {
      lines = { { id = "w8_str_a", text = "Drill, every morning, in a cell three paces wide, and a prayer every night for the men I brought into these mountains. A soldier's body follows his habits, and I'll not give the Dark Irons the satisfaction of watching me go soft." } },
      choices = {
        { text = "Do the others in the cells drill with you?", next = "w8_str2" },
        { text = "That's real discipline, Marshal.", next = "BACK", reply = "It's all a man has in a cell, friend. Tobias drills with me when I shout through the wall, and that's discipline enough for two." },
        { text = "I'm a warrior. Stormwind trains its soldiers well.", next = "w8_str2_g", when = { class = "WARRIOR" } },
        { text = "Let me ask you about something else, Marshal.", next = "BACK" },
      },
    },
    w8_str2 = {
      lines = {
        { id = "w8_str2_a", text = "Tobias does, when I shout at him through the wall, and the orc Gor'shak keeps time by roaring, which I've come to find almost companionable. We are strange allies in this place, and I mean to bring every one of them out with me." },
      },
      choices = {
        { text = "We'll bring them all out.", next = "BACK" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    w8_str2_g = {
      lines = {
        { id = "w8_str2_war", when = { class = "WARRIOR" }, text = "It shows on you. Stand beside me when that door opens, soldier, and we'll show the Dark Irons what a Stormwind shield wall looks like, even if it's only two shields wide." },
      },
      choices = {
        { text = "We'll bring them all out.", next = "BACK" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_default", key = true, text = "Marshal Windsor, of Stormwind. I came into these mountains to learn what the Dark Irons and the Blackrock orcs were planning together, and I learned more than they could let me carry home." },
      },
      again = {
        { id = "h_again", text = "We may not have long before the guards come round." },
        { id = "h_again2", text = "Speak quickly, soldier." },
      },
      choices = {
        { text = "What did you learn?", next = "learned" },
        { text = "Who betrayed you?", next = "betrayed" },
        { text = "You look well for a prisoner.", next = "well" },
        { text = "Morgan's Vigil sent word you were lost.", next = "vigil", when = { faction = "Alliance" } },
        { text = "A paladin of the Light at your service, Marshal.", next = "paladin", when = { class = "PALADIN" } },
        { text = "Let's get you out of here.", next = "BUSINESS" },
        { text = "How have you kept your strength in here?", next = "w8_str" },
        { text = "Who came with you into these mountains?", next = "x6_men" },
        { text = "What do you make of the other prisoners?", next = "x6_prisoners" },
        { text = "Hold on a little longer.", next = "END" },
      },
    },
    learned = {
      lines = { { id = "l_default", text = "I learned that the black dragonflight has its claws in both of them. Rend Blackhand sits in the Spire above, and a dragon in a nobleman's guise has been whispering in Stormwind's own court, though nobody believed me when I said so." } },
      choices = {
        { text = "A dragon in the court? That's madness.", next = "court" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    court = {
      lines = { { id = "c_default", text = "Madness is what they called it. But I've seen the documents the Dark Irons kept, and the plan to take Stormwind from within runs straight back to Blackrock Spire and the dragons that rule it." } },
      choices = {
        { text = "Then the court must be purged.", next = "BACK", reply = "Purged is a hard word, but it may come to that. Carry the truth home before the lady in question learns we know.", fx = { align = { order = 1 }, learn = { "black_dragonflight" } } },
        { text = "Stormwind's nobles made their own mess.", next = "BACK", reply = "Westfall still pays for it. But no noble deserves a dragon at his ear, and the realm deserves it least of all.", fx = { align = { order = -1 }, learn = { "black_dragonflight" } } },
        { text = "Let's speak of something else for a moment.", next = "BACK", fx = { learn = { "black_dragonflight" } } },
      },
    },
    betrayed = {
      lines = { { id = "b_default", text = "Nobody, which is the shame of it. I was careless on the road past the Burning Steppes, and a Dark Iron patrol was less careless than I." } },
      choices = {
        { text = "What became of your notes?", next = "notes" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    notes = {
      lines = { { id = "n_default", text = "The Dark Irons took my papers, and my memory's no substitute for them. Some of it went to the warden, and some of it, I'd wager, went up the mountain to the Spire, where Rend's people can read it at their leisure." } },
      choices = {
        { text = "Then we'll take them back.", next = "notes2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    notes2 = {
      lines = { { id = "n2_default", text = "That's the spirit, but get me out first, because the papers mean little without the man who can explain them. Once I'm free, I'll know where to look, and Morgan's Vigil can do the rest." } },
      choices = {
        { text = "Duty first, then. I'll follow your lead.", next = "BACK", reply = "Good soldier. Stormwind needs more who listen before they charge.", fx = { align = { order = 1 } } },
        { text = "I'll do it my own way, Marshal.", next = "BACK", reply = "Then do it well, because I'm in no position to give orders from in here.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    vigil = {
      lines = { { id = "v_default", text = "Lost, is it? I suppose that's kinder than dead, and closer to the truth. Tell whoever keeps the Vigil now that I haven't talked, and that I'll make my report in person." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    paladin = {
      lines = { { id = "pa_default", text = "Then the Light hasn't given up on this pit entirely. I've prayed more in this cell than I did in twenty years of service, and I'll take a paladin's sword arm as the answer, if you'll lend it." } },
      choices = {
        { text = "The Light brought me here for a reason.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    well = {
      lines = { { id = "w_default", text = "A Stormwind marshal keeps his back straight, even on Dark Iron gruel. Talk to the dwarf Kharan down the row if you want to see what years of this do to a man." } },
      choices = {
        { text = "You'll be home soon.", next = "BACK", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },

  topics = {
    _none = { { id = "tp_none", text = "I've been in a cell, soldier. Ask me again when I've had a decent meal and a report on my desk." } },
  },
}

---------------------------------------------------------------------------
-- Commander Gor'shak: an orc commander held in the Detention Block, sent by Thrall.
---------------------------------------------------------------------------
P:NPC {
  key = "dg_gorshak", id = TODO_NPC("Commander Gor'shak"), name = "Commander Gor'shak",
  bible = "bibles/dg_gorshak.md", role = "escort", tier = "quest",
  temper = { "fierce", "blunt" }, values = { "honorable", "loyal" },
  notices = { "faction", "race" },
  impression = {
    first = "An orc commander who rattles his chains like a war drum.",
    third = "{name} found Commander Gor'shak imprisoned in Blackrock Depths.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You returned, and that is honour indeed! Thrall chose well when he sent word to you, stranger." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. Open the cell or leave me be, because I have no patience for idle talk." },
    { id = "g_default", text = "You are no Dark Iron, or I would already be at your throat. Speak, stranger." },
    { id = "g_going", when = { questActive = TODO_QUEST("What Is Going On?") }, text = "The warchief's word reached you, then. Good. Open this cell and stand with me when the Dark Irons come." },
  },

  notice = {
    { id = "n_orc", cat = "race", when = { race = "Orc" },
      text = "A {g:brother|sister} of the Horde! Lok'tar, warrior, though I wish we met in better halls than these." },
    { id = "n_ally", cat = "faction", when = { faction = "Alliance" },
      text = "Alliance, here? Then the Dark Irons have made enemies of everyone, and that, at least, pleases me." },
  },

  start = "hello",
  nodes = {
    x6_windsor = {
      lines = {
        { id = "x6_windsor_l0", text = "He is a warrior, whatever his skin. He drills every morning in a cell where I would barely stand, and I roar the time for him through the wall, and he has learned to answer. If we meet on a battlefield after this, I will be sorry to kill him." },
      },
      choices = {
        { text = "Would you truly kill him?", next = "x6_windsor2" },
        { text = "Honour finds strange friends in a prison.", next = "BACK", reply = "Honour does, and I respect the human for it. But if the warchief commanded it, I would still kill him, quickly and with respect." },
      },
    },
    x6_windsor2 = {
      lines = {
        { id = "x6_windsor2_l0", text = "If the warchief commanded it, yes, and he would do the same for his king. But I would do it quickly and with respect, and I would tell my sons his name. That is more than I would give Rend." },
      },
      choices = {
        { text = "That's an orc's honour.", next = "BACK" },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    x6_thrall = {
      lines = {
        { id = "x6_thrall_l0", text = "He opened the gates of the internment camp where I had sat for six years, sick and listless like the rest of us, with the demon blood gone out of our veins and nothing to put in its place. He gave us the old ways back, and I have served him every day since." },
      },
      choices = {
        { text = "The camps must have been hard.", next = "x6_thrall2" },
        { text = "Six years. And now another cell.", next = "x6_thrall2" },
      },
    },
    x6_thrall2 = {
      lines = {
        { id = "x6_thrall2_l0", text = "Harder than this cell, because then I did not know why I was alive. Now I know: for the Horde, and for the warchief who freed it. A cage cannot take that from an orc, and the Dark Irons have not learned that yet." },
      },
      choices = {
        { text = "Lok'tar, commander.", next = "BACK", when = { faction = "Horde" } },
        { text = "Then hold on to it.", next = "BACK" },
      },
    },
    w8_sct = {
      lines = { { id = "w8_sct_a", text = "They died at the gate, with their axes in Dark Iron throats, as orcs should. I carry their names in my head, and every night I say them so the guards will hear, and so I will not forget." } },
      choices = {
        { text = "Tell me their names.", next = "w8_sct2" },
        { text = "They died with honour.", next = "w8_sct2" },
        { text = "Can we turn to something else, commander?", next = "BACK" },
      },
    },
    w8_sct2 = {
      lines = { { id = "w8_sct2_a", text = "Druk, Gashna and young Torvek, who had seen only nineteen winters and fought like he had seen fifty. When I am free, I will carve their names on the stones at Orgrimmar's gate, and the warchief will know what they gave." } },
      choices = {
        { text = "Lok'tar. Their names will be carved.", next = "BACK" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Gor'shak, commander in the warchief's service. Thrall sent me to learn what the Dark Irons plan in this mountain, and they have given me a cell instead of answers." },
      },
      again = {
        { id = "h_again", text = "What more? Speak plainly." },
        { id = "h_again2", text = "My patience wears thinner than these bars, so be quick." },
      },
      choices = {
        { text = "What did the Dark Iron want from you?", next = "go_want" },
        { text = "What are the Dark Irons to Thrall?", next = "thrall" },
        { text = "You share a mountain with Rend Blackhand.", next = "rend" },
        { text = "How did the Dark Irons take you?", next = "captured" },
        { text = "For the Horde, commander. I'll get you out.", next = "horde", when = { faction = "Horde" } },
        { text = "An Alliance soldier freeing a Horde commander. Strange times.", next = "alliance", when = { faction = "Alliance" } },
        { text = "What do you need?", next = "BUSINESS" },
        { text = "What became of the scouts who came with you?", next = "w8_sct" },
        { text = "What do you make of the Stormwind marshal?", next = "x6_windsor" },
        { text = "How did you come to serve Thrall?", next = "x6_thrall" },
        { text = "Be patient, commander.", next = "END" },
      },
    },
    go_want = {
      lines = {
        { id = "gow_default", narr = "He grips the bars until his knuckles pale, and his voice drops to a growl.", text = "The Warchief's plans. Where the Horde is weak, where Orgrimmar's walls are thin. They asked with words for a week, then with fire. I gave them nothing but my name and a great deal of spit." },
      },
      choices = {
        { text = "How did you hold out?", next = "go_wa_hold" },
        { text = "Do they still question you?", next = "go_wa_still" },
        { text = "You should have given them lies. Lies cost nothing.", next = "go_wa_lie", fx = { align = { honor = -1 } } },
        { text = "Silence under torture is a warrior's greatest honor.", next = "go_wa_silence", fx = { align = { honor = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    go_wa_hold = {
      lines = {
        { id = "gowh_default", text = "I counted. The stones in the ceiling, the drips from the wall, the guards' steps. Two thousand and eleven stones. When the fire came, I counted them again. An orc who is counting is not an orc who is talking." },
      },
      choices = {
        { text = "That's remarkable strength.", next = "BACK", reply = "Stubbornness, more like, and the Frostwolves taught it to me. Now get me out of here.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    go_wa_still = {
      lines = {
        { id = "gows_default", text = "Not for a month. I think they have forgotten me, which is its own kind of torment. A prisoner nobody asks about is a prisoner nobody will free. Then Thrall's word came through, and you came with it." },
      },
      choices = {
        { text = "You weren't forgotten.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    go_wa_lie = {
      lines = {
        { id = "gowl_default", narr = "He snorts.", text = "Lies cost nothing until the Dark Iron march on the place you lied about, find it empty, and come back angrier. No. Silence costs me alone. A lie costs whoever they find instead." },
      },
      choices = {
        { text = "I hadn't thought of that.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    go_wa_silence = {
      lines = {
        { id = "gows2_default", text = "Honor, glory, I do not know. It was only what had to be done. But I thank you for the words. Tell them to Thrall when you see him, and tell him Gor'shak counted every stone." },
      },
      choices = {
        { text = "I'll tell him.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    thrall = {
      lines = { { id = "t_default", text = "Orgrimmar. That is where what grows in this mountain will one day march. The Dark Irons stand shoulder to shoulder with Rend, and Rend calls himself warchief of a Horde that turned its back on Thrall." } },
      choices = {
        { text = "The Horde must strike first.", next = "BACK", reply = "The old Horde would have said the same, and I would not stop you. But strike wisely, because this mountain has swallowed bigger armies than ours.", fx = { align = { order = -1 } } },
        { text = "Learn their plans before shedding blood.", next = "BACK", reply = "That is the warchief's way, and that is why he sent a scout and not a warband. Still, my axe grows restless while I wait.", fx = { align = { order = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    rend = {
      lines = { { id = "r_default", text = "Rend and his brother Maim hold the Spire above us with the dragons as their masters. They call themselves the true Horde, yet they bow to a black wyrm, and there is no shame deeper than that." } },
      choices = {
        { text = "The Blackrock clan was always proud.", next = "proud" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    captured = {
      lines = { { id = "ca_default", text = "I came through the Burning Steppes with three scouts, and the Dark Irons found us at the gate. My scouts died well, and I was dragged down here to rot until someone thought to ask me questions." } },
      choices = {
        { text = "Did they get anything out of you?", next = "captured_talk" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    captured_talk = {
      lines = { { id = "ct_default", text = "Nothing but curses. But there is another prisoner in these depths, a dwarf called Kharan Mighthammer, who knows far more of this mountain's secrets than I do. Find him, and you will learn what Thrall needs to hear." } },
      choices = {
        { text = "A dwarf will speak to a Horde agent?", next = "captured_kharan" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    captured_kharan = {
      lines = { { id = "ck_default", text = "In a Dark Iron cell, enemies learn to talk to one another. He hates Thaurissan more than he hates me, and that is enough common ground for now." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    horde = {
      lines = { { id = "ho_default", text = "Lok'tar, {class}! The warchief chose well when he sent you after me. Break these chains and you will have my axe beside you until we reach the surface." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    alliance = {
      lines = { { id = "al_default", text = "Strange indeed, though I will not refuse an open door because of the hand that holds it. Tell your king that Gor'shak of the Horde pays his debts, even to the Alliance." } },
      choices = {
        { text = "Our peoples have common enemies in this mountain.", next = "BACK", reply = "They do. Perhaps that is how the old wars end, one cell at a time.", fx = { align = { order = 1 } } },
        { text = "Don't mistake this for friendship, orc.", next = "BACK", reply = "I would never, {class}. An honest enemy is worth more to me than a false friend.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    proud = {
      lines = { { id = "p_default", text = "Proud, and drunk on demon blood longer than any clan. Blackhand led the Horde once, and his sons would sell what's left of it to any master who promises them a crown." } },
      choices = {
        { text = "Their day will come.", next = "BACK", fx = { affinity = 1, learn = { "rend_blackhand" } } },
        { text = "Let's speak of something else for a moment.", next = "BACK", fx = { learn = { "rend_blackhand" } } },
      },
    },
  },

  topics = {
    _none = { { id = "tp_none", text = "I know battle and I know this cell. Of that, I know nothing." } },
  },
}

---------------------------------------------------------------------------
-- Franclorn Forgewright: Dark Iron ghost who built the city, mourning at his own tomb.
---------------------------------------------------------------------------
P:NPC {
  key = "dg_franclorn", id = TODO_NPC("Franclorn Forgewright"), name = "Franclorn Forgewright",
  bible = "bibles/dg_franclorn.md", role = "questgiver", tier = "quest",
  temper = { "sorrowful", "proud" }, values = { "creative", "repentant" },
  notices = { "race", "craft" },
  impression = {
    first = "A ghost who built the city that killed him, and cannot stop grieving for it.",
    third = "{name} spoke with the ghost of Franclorn Forgewright in Blackrock Depths.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return to an old ghost, mortal, and he is glad. Few of the living ever come back to hear me speak." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You can still see me, I suppose. Then hear me quickly, mortal, for I have little patience left." },
    { id = "g_default", text = "You can see me? Then hear me, mortal, before the forges drown out an old ghost's voice." },
    { id = "g_legacy", when = { questActive = TODO_QUEST("Dark Iron Legacy") }, text = "Ironfoe still hangs beneath the Golem Lord's hand, and my key with it. Bring it back to the dark, and my work will not be wasted." },
  },

  notice = {
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "Bronzebeard or Wildhammer, it hardly matters to a ghost. We were all one clan before the war, and I remember it." },
    { id = "n_smith", cat = "craft", when = { profession = { "Blacksmithing", "Engineering" } },
      text = "Your hands are scarred by the forge. Look around you, smith, and see what my hands made before the fire took them." },
  },

  start = "hello",
  nodes = {
    x6_death = {
      lines = {
        { id = "x6_death_l0", text = "In the hour Thaurissan's summoning went wrong, in the deep forge beneath the throne, where I had gone to watch my work be used. The fire came up through the floor I had laid, and I felt the mountain itself scream, and then there was only this." },
      },
      choices = {
        { text = "You saw the Firelord rise?", next = "x6_death2" },
        { text = "You died in your own forge. That's cruel.", next = "BACK", reply = "Cruel, and fitting, for I laid every stone of that forge for the Emperor who killed me in it." },
      },
    },
    x6_death2 = {
      lines = {
        { id = "x6_death2_l0", text = "I saw a light so great it had no colour, and a shape within it that the stone could not hold. The Emperor stood before it with his arms raised, laughing, and I remember thinking that he had never once laughed at anything I built." },
      },
      choices = {
        { text = "Then he understood nothing.", next = "BACK" },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    x6_before = {
      lines = {
        { id = "x6_before_l0", text = "Cool, if you can believe it, with water running in channels down every street and halls lit by crystal, not by fire. The forges were deep below the living quarters, and the smoke went out through shafts I designed myself, so a child could breathe in the market square." },
      },
      choices = {
        { text = "And now the city burns.", next = "x6_before2" },
        { text = "Water and crystal. That's hard to imagine here.", next = "x6_before2" },
      },
    },
    x6_before2 = {
      lines = {
        { id = "x6_before2_l0", text = "Now the channels run with slag and the crystals have cracked from the heat, and the Firelord's servants walk where children once played. If you find a dry channel with a carved fish on its edge, that is one of mine, and it is the last honest thing in this city." },
      },
      choices = {
        { text = "I'll look for the carved fish.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let's speak of something else, spirit.", next = "BACK" },
      },
    },
    w8_prd = {
      lines = { { id = "w8_prd_a", text = "The great gate, which no army has broken, and the Black Anvil, which no hammer but the Emperor's chosen has struck. I put my whole craft into stone and iron, mortal, and the stone and iron have outlived my good name." } },
      choices = {
        { text = "Your name still lives in this city.", next = "w8_prd2" },
        { text = "Pride is what doomed this place.", next = "w8_prd2" },
        { text = "Can we turn to something else, spirit?", next = "BACK" },
      },
    },
    w8_prd2 = {
      lines = { { id = "w8_prd2_a", text = "It lives as a ghost lives, half in shadow and half in regret. Pride doomed this place, yes, and some of the pride was mine, so finish my work, and let what I built be remembered for one good thing at least." } },
      choices = {
        { text = "I'll finish your work.", next = "BACK" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Franclorn Forgewright, who carved Shadowforge City for Thaurissan the Emperor. My bones lie in this statue's shadow, and my spirit lingers because the work was never finished." },
      },
      again = {
        { id = "h_again", text = "What more would you ask of the dead?" },
        { id = "h_again2", text = "While the forge-roar lets me speak, I will answer." },
      },
      choices = {
        { text = "You built this whole city?", next = "built" },
        { text = "What happened when Ragnaros woke?", next = "cataclysm" },
        { text = "Your own people keep this place now.", next = "people" },
        { text = "What is this statue you lie beside?", next = "statue" },
        { text = "I'm a Bronzebeard. We've not forgotten the War of the Three Hammers.", next = "bronzebeard", when = { race = "Dwarf" } },
        { text = "Can't a priest's prayers let you rest?", next = "priest", when = { class = { "PRIEST", "PALADIN" } } },
        { text = "What would you have me do?", next = "BUSINESS" },
        { text = "Which of your works are you proudest of?", next = "w8_prd" },
        { text = "How did you die, Franclorn?", next = "x6_death" },
        { text = "What was the city like, before the fire?", next = "x6_before" },
        { text = "Rest easy, spirit.", next = "END" },
      },
    },
    built = {
      lines = { { id = "b_default", text = "The halls, the vaults, the Black Anvil and the great gate, all from my plans. I gave the Emperor a city fit for a god, and the god he summoned burned it from the inside." } },
      choices = {
        { text = "That is a craftsman's pride.", next = "BACK", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    cataclysm = {
      lines = { { id = "c_default", text = "Thaurissan meant to call an elemental slave to win the war against Ironforge, and instead he called its master. The mountain split, the land around it turned to ash, and my people have bent the knee to fire ever since." } },
      choices = {
        { text = "Thaurissan doomed his own people.", next = "doom" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    doom = {
      lines = { { id = "d_default", text = "I helped him build the throne he did it from. A ghost has a long time to think about such things." } },
      choices = {
        { text = "You only built. The sin was his.", next = "BACK", reply = "Kind words, and I would like to believe them. But a builder who never asks what the hall is for is not innocent, only careless.", fx = { align = { light = 1 } } },
        { text = "Then you share his guilt.", next = "BACK", reply = "Yes, and so I linger. Perhaps when the key returns to the dark and my people are free, I will be allowed to sleep.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    people = {
      lines = { { id = "p_default", text = "They keep it as slaves keep a master's house. Some of them, the Thorium Brotherhood, have begun to remember they are smiths first, and that gives an old ghost hope." } },
      choices = {
        { text = "Can the Brotherhood free them?", next = "people_free", fx = { learn = { "thorium_brotherhood" } } },
        { text = "Let me take this in another direction.", next = "BACK", fx = { learn = { "thorium_brotherhood" } } },
      },
    },
    people_free = {
      lines = { { id = "pf_default", text = "Not alone, for the Firelord's grip is in the very forges they work. But smiths remember what their hands were made for, and a smith who remembers can be turned against any master in time." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    statue = {
      lines = { { id = "st_default", text = "My own likeness, raised by the Emperor in a kinder year, when he still thought my genius belonged to him. Now my bones lie in its shadow, and the Dark Irons walk past it without knowing whose face it wears." } },
      choices = {
        { text = "Is that why you can't move on?", next = "statue_why" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    statue_why = {
      lines = { { id = "sw_default", text = "Partly, and partly the Shadowforge Key, which I designed and which Thaurissan's heirs still covet. While that key opens doors it was never meant to, my work is not finished, and neither am I." } },
      choices = {
        { text = "Then I'll see the key used rightly.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    bronzebeard = {
      lines = { { id = "bz_default", text = "Nor have we, Bronzebeard, though I think we remember it differently. We lost that war and fled here to this mountain, and our grief made Thaurissan desperate enough to call up fire. Your king's grandfathers had a hand in this, whether you like to hear it or not." } },
      choices = {
        { text = "Your Emperor started that war.", next = "BACK", reply = "And I drew the siege engines for it. Stubbornness is the one thing all our clans share.", fx = { align = { light = -1 } } },
        { text = "Perhaps it's time the clans set it aside.", next = "BACK", reply = "From a Bronzebeard's mouth? Then perhaps there is hope for the stone after all.", fx = { align = { light = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    priest = {
      lines = { { id = "pr_default", text = "Your Light is kind, but it does not reach a soul tied to unfinished work. Help me finish the work, and I will need no prayers at all." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
  },

  topics = {
    _none = { { id = "tp_none", text = "The living world has moved on without me, mortal. I know only stone and fire and regret." } },
  },
}

---------------------------------------------------------------------------
-- Mistress Nagmara: Dark Iron hostess of the Grim Guzzler, sweet on Private Rocknot.
---------------------------------------------------------------------------
P:NPC {
  key = "dg_nagmara", id = 9500, name = "Mistress Nagmara", role = "questgiver", tier = "quest",
  temper = { "sly", "flirtatious" }, values = { "pleasure", "practical" },
  notices = { "race", "quest" },
  impression = {
    first = "A Dark Iron hostess with an eye on the bar's sullen guard and a plan for him.",
    third = "{name} brewed a love potion for Mistress Nagmara in the Grim Guzzler.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "There's my favourite matchmaker! Sit down, sweetling, an' let me pour ye somethin' from the good barrel." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Well, look who it is. Have ye got my ingredients, love? No? Then don't block the bar." },
    { id = "g_default", text = "Well now, a new face in the Guzzler, and not one of the Emperor's sour-mouthed guards. Sit a while, sweetling, I don't bite unless I'm asked." },
    { id = "g_potion", when = { questActive = TODO_QUEST("The Love Potion") }, text = "Have ye got my ingredients, love? Rocknot isn't getting any sweeter on his own, and neither am I getting any younger." },
    { id = "g_back", when = { questDone = TODO_QUEST("The Love Potion") }, text = "There's my favourite matchmaker! Rocknot and I have been getting on famously, thanks to you." },
  },

  notice = {
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "{g:A surface dwarf with a proper beard on him|A surface dwarf with proper braids and a proper scowl}. If ye weren't a Bronzebeard I might be tempted, but a girl has her standards." },
  },

  start = "hello",
  nodes = {
    x6_ways = {
      lines = {
        { id = "x6_ways_l0", text = "It means I pour, I smile, I break up the fights before Plugger has to, and I listen, love, which is the part nobody notices. A guard three ales deep tells a pretty face things he'd not tell his own captain." },
      },
      choices = {
        { text = "And what do you do with what you hear?", next = "x6_ways2" },
        { text = "So you're a spy as much as a hostess.", next = "BACK", reply = "A spy goes looking, love, and a hostess only listens. I keep what walks up to my bar, and I'll not say more with this many ears about." },
      },
    },
    x6_ways2 = {
      lines = {
        { id = "x6_ways2_l0", text = "Mostly I hold on to it, the way a dwarf keeps old coins. Now and then a quiet smith from the Brotherhood buys me a drink and asks what's new, and I tell him, and I'll not say more than that in a room with this many ears." },
      },
      choices = {
        { text = "Your secret's safe with me.", next = "BACK" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    x6_sweet = {
      lines = {
        { id = "x6_sweet_l0", text = "Oh, aren't ye a nosy one! Go on, then, I'll answer if ye will: have ye ever been sweet on somebody who wouldn't look at ye twice?" },
      },
      choices = {
        { text = "Once. It didn't end well.", next = "x6_sweet2", fx = { trait = { honest = 1 } } },
        { text = "Never. Nobody's ever ignored me.", next = "x6_sweet3", fx = { trait = { proud = 1 } } },
      },
    },
    x6_sweet2 = {
      lines = {
        { id = "x6_sweet2_l0", text = "Then ye know why I'm sendin' ye halfway across the world for a potion, and ye'll not laugh at me for it. There was a smith once, before Rocknot, who left for the Gorge with the Brotherhood, and I didn't follow, and I've wondered since." },
      },
      choices = {
        { text = "You could still go.", next = "BACK" },
      },
    },
    x6_sweet3 = {
      lines = {
        { id = "x6_sweet3_l0", text = "Ha! Then ye're either very lucky or ye've never noticed, love, and I'd bet on the second. Bring me that potion and maybe ye'll learn something about how the rest of us live." },
      },
      choices = {
        { text = "Perhaps I will. Something else?", next = "BACK" },
      },
    },
    w8_reg = {
      lines = { { id = "w8_reg_a", text = "Off-duty guards with sore heads, a few Brotherhood smiths who think nobody knows who they are, and Hurley Blackbreath when he can get in, which Plugger tries very hard to prevent. Hurley's the one who keeps stealing the thunderbrew recipe, sweetling, and Plugger keeps stealing it back." } },
      choices = {
        { text = "Is the recipe really so important?", next = "w8_reg2" },
        { text = "Sounds like a lively crowd.", next = "w8_reg2" },
        { text = "I'd like to talk about something else, Nagmara.", next = "BACK" },
      },
    },
    w8_reg2 = {
      lines = { { id = "w8_reg2_a", text = "Ever seen a Dark Iron without good ale, love? He starts thinking about his life. It's the best ale under the mountain; Plugger keeps the city drunk and docile, the Emperor pays him for it, and nobody says so out loud." } },
      choices = {
        { text = "I'll keep my voice down about it.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_default", key = true, text = "I'm Nagmara, and I keep the Grim Guzzler's guests happy, one way or another. Most nights it's easy work, but there's one guard by the taps who won't so much as look at me." },
      },
      again = {
        { id = "h_again", text = "Anything else on yer mind, sweetling?" },
        { id = "h_again2", text = "I've time for a charming stranger." },
      },
      choices = {
        { text = "Which guard won't look at you?", next = "rocknot" },
        { text = "This is an odd place for romance.", next = "guzzler" },
        { text = "What do you need from me?", next = "potion" },
        { text = "A Dark Iron flirting with a Bronzebeard. Now I've seen everything.", next = "dwarf", when = { race = "Dwarf" } },
        { text = "How did you end up in the Guzzler?", next = "yhow" },
        { text = "Who are the regulars in the Guzzler?", next = "w8_reg" },
        { text = "What does 'one way or another' mean, exactly?", next = "x6_ways" },
        { text = "Have you ever been sweet on anyone before Rocknot?", next = "x6_sweet" },
        { text = "I'll leave you to it.", next = "END" },
      },
    },
    rocknot = {
      lines = { { id = "r_default", text = "Private Rocknot, the big brute minding the kegs. He's got eyes only for Plugger's thunderbrew and never for me, and I'm sick of losing to a barrel." } },
      choices = {
        { text = "What does he see in the ale?", next = "rocknot2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    rocknot2 = {
      lines = { { id = "r2_default", text = "Courage, I'd guess, and a reason not to think about who he serves. Every guard in this city drinks to forget the fire lord under their boots, and Rocknot just drinks more than most." } },
      choices = {
        { text = "Then maybe he needs kindness, not a potion.", next = "BACK", reply = "Kindness! Oh, aren't ye sweet. Kindness never got a Dark Iron anything but a knife in the back, love.", fx = { align = { light = 1 } } },
        { text = "If he won't come willingly, make him.", next = "BACK", reply = "Now there's someone who understands how things are done in Shadowforge. I like ye already.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    guzzler = {
      lines = { { id = "gu_default", text = "Odd? This is the only warm place in the city that doesn't belong to the Emperor or his priests. Plugger Spazzring pours, the patrons drink, and nobody asks too many questions as long as the taps keep running." } },
      choices = {
        { text = "What happens if the taps stop?", next = "guzzler2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    guzzler2 = {
      lines = { { id = "gu2_default", text = "Then the whole room turns on whoever stopped them, and I'd not want to be that fool. Mind yerself around Plugger's kegs, sweetling, he counts every drop." } },
      choices = {
        { text = "I'll be careful.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    potion = {
      lines = { { id = "p_default", text = "A love potion, brewed right. I need Gromsblood, silver from the big veins, and a vial of water from the hot springs in Un'Goro Crater, and none of that grows down here in the dark." } },
      choices = {
        { text = "Un'Goro is a long way to go for a crush.", next = "potion2" },
        { text = "I'll fetch what you need.", next = "BACK", fx = { affinity = 1 } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    potion2 = {
      lines = { { id = "p2_default", text = "It's a long way for me, love, but you're the one with the legs for it. Bring it all back and I'll make it worth yer while, and Rocknot will finally learn what he's been missing." } },
      choices = {
        { text = "Drugging a man is a low trick.", next = "BACK", reply = "Low? Darling, this is Blackrock Depths. Everything worth having down here is had by a low trick.", fx = { align = { order = 1 } } },
        { text = "Love is a battle. Fight however you like.", next = "BACK", reply = "Ye've won a few, by the sound of it. Off with ye, then, and hurry back.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    dwarf = {
      lines = { { id = "d_default", text = "Ha! Don't flatter yerself, I was only looking. Yer folk and mine have three hundred years of blood between us, but a pretty face is a pretty face in any clan." } },
      choices = {
        { text = "Maybe our clans will make peace someday.", next = "BACK", reply = "Not while Thaurissan's line sits on the throne, love. But it's a sweet thought, I'll grant ye.", fx = { align = { light = 1 } } },
        { text = "Your clan burned Ironforge's kin. No peace for that.", next = "BACK", reply = "Aye, and yer clan buried mine under a mountain. We'll call it even and order another round.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    yhow = {
      narr = "She swirls the dregs in her mug and doesn't drink them.",
      lines = {
        { id = "yh_default", text = "Born in Shadowforge City, love, to a mother who scrubbed the Emperor's floors and a father who died at the forges. I learned young that a smile pays better than a scrub brush, and Plugger pays best of all, so here I am." },
        { id = "yh_dwarf", when = { race = "Dwarf" }, text = "Born in Shadowforge, to a mother who scrubbed the Emperor's floors and a father the forges took. Ye surface folk think we all love fire. Most of us just haven't anywhere else to go, sweetling." },
      },
      choices = {
        { text = "Do you ever think of leaving?", next = "yleave" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    yleave = {
      lines = { { id = "yl_default", text = "The Thorium Brotherhood up in the Gorge would take me, I hear, them that broke from the Emperor. But this is my city, rotten as it is. A girl doesn't walk out on her own mountain. Or should she?" } },
      choices = {
        { text = "Go to the Brotherhood. Break free.", next = "BACK", reply = "Maybe I will, once Rocknot's sorted. He'd need to come too.", fx = { align = { order = -1 } } },
        { text = "Stay. Your city needs folk like you.", next = "BACK", reply = "Ha! It needs a lot of things, love, and I'm the cheapest.", fx = { align = { order = 1 } } },
      },
    },
  },

  topics = {
    rocknot = { { id = "yt_rocknot", text = "Private Rocknot. Big shoulders, sad eyes, and in love with a barrel. I'll fix that." } },
    plugger = { { id = "yt_plug", text = "Plugger Spazzring runs the Grim Guzzler. Pours honest measures and hates thieves more than he hates the Emperor." } },
    thaurissan = { { id = "yt_thaur", text = "The Emperor and his fire lord. Say his name softer in here, sweetling, the walls drink too." } },
    _none = { { id = "tp_none", text = "Gossip's for the bar, love, and I'm only interested in one man's business tonight." } },
  },
}

---------------------------------------------------------------------------
-- Dughal Stormwing: a Wildhammer prisoner in the Detention Block, freed during Jail Break.
---------------------------------------------------------------------------
P:NPC {
  key = "dg_dughal", id = 9022, name = "Dughal Stormwing", role = "prisoner", tier = "service",
  temper = { "proud", "restless" }, values = { "free", "loyal" },
  notices = { "race" },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "It's my rescuer, back again! By Kurdran's beard, I'll be tellin' Aerie Peak about ye till the gryphons are sick of hearin' it." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "So, it's you. Ye've let me rot in here before, so I'll keep my cheerin' for someone who stays." },
    { id = "g_default", text = "Ye've a key, or ye've an axe, and either one will do. Get me out of this cage before the jailers come back round!" },
  },
  start = "hello",
  nodes = {
    x6_fight = {
      lines = {
        { id = "x6_fight_l0", text = "Wi' stormhammers, thrown from the saddle an' called back by the storm in them, or that's what we tell Bronzebeards who ask. The truth is half aim an' half the gryphon knowin' where ye'll want tae be before ye know it yourself." },
      },
      choices = {
        { text = "Can any dwarf learn to throw them?", next = "x6_fight2" },
        { text = "Half aim, half gryphon. That's a partnership.", next = "BACK", reply = "Och, the gryphon's the better half, though dinnae tell him I said so. Twenty years it takes, an' a beast who'll put up wi' ye." },
      },
    },
    x6_fight2 = {
      lines = {
        { id = "x6_fight2_l0", text = "A Wildhammer can, wi' twenty years an' a gryphon who'll put up wi' them. I've seen a Bronzebeard try it once at the Peak an' take his own ear off, an' Falstad laughed so hard he fell off the cliff, an' his gryphon had tae catch him." },
      },
      choices = {
        { text = "I'll leave the hammers to you.", next = "BACK" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    x6_tattoos = {
      lines = {
        { id = "x6_tattoos_l0", text = "Each one's a deed or a debt. This knot's my first flight, this one's the day I bonded wi' Skyrender, an' this wee line here is a friend I lost at Grim Batol, for we wear our dead on our skin so we cannae forget them." },
      },
      choices = {
        { text = "Will Grimbald have a mark too?", next = "x6_tattoos2" },
        { text = "A whole life written on your arms.", next = "BACK", reply = "Aye, every friend an' every fight, an' there's room left for Grimbald's mark, if I get out o' here." },
      },
    },
    x6_tattoos2 = {
      lines = {
        { id = "x6_tattoos2_l0", text = "If I get out, aye, the first thing I'll do at the Peak, before the ale even. An' if I don't get out, somebody'll have tae carve two marks, an' I'd rather they didnae have to." },
      },
      choices = {
        { text = "Then let's make sure they don't.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you, Dughal.", next = "BACK" },
      },
    },
    w8_gry = {
      lines = { { id = "w8_gry_a", text = "Skyrender, an' she's the best flier at Aerie Peak, whatever Falstad says about his own. She took a Dark Iron bolt for me on the slopes, an' I dinnae ken if she lived, for they dragged me off before I could see." } },
      choices = {
        { text = "A gryphon is hard to kill.", next = "w8_gry2" },
        { text = "I'm sorry, Dughal.", next = "w8_gry2" },
        { text = "I had something else on my mind, Dughal.", next = "BACK" },
      },
    },
    w8_gry2 = {
      lines = { { id = "w8_gry2_a", text = "Aye, she is, an' she's stubborn, an' if she lived she'll have flown home tae the roost an' be sulkin' there yet. That's what I tell myself in the dark, {g:lad|lass}, an' it's kept me from goin' mad." } },
      choices = {
        { text = "Then let's get you home to her.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_default", key = true, text = "Dughal Stormwing, of the Wildhammer clan of Aerie Peak. The Dark Irons dragged me down here after a skirmish in the Hinterlands' south, and I've not seen the sky since." },
        { id = "h_dwarf", when = { race = "Dwarf" }, text = "A cousin from Ironforge! I'll not hold the beard trimming against ye today. Dughal Stormwing of Aerie Peak, and I'd kiss ye for that key." },
      },
      again = {
        { id = "h_again", text = "Aye? Ask quick, the jailers have ears." },
        { id = "xh_again2", text = "Still talking? Talk while ye walk, then, for I've had enough of sitting." },
      },
      choices = {
        { text = "How did the Dark Irons catch a Wildhammer?", next = "caught" },
        { text = "Marshal Windsor is in these cells too.", next = "windsor" },
        { text = "Tell me about Aerie Peak.", next = "xaerie" },
        { text = "What did you see of the Dark Irons' halls?", next = "xhalls" },
        { text = "Are there other Wildhammers down here?", next = "xother" },
        { text = "I've flown a gryphon from Aerie Peak myself.", next = "xflown", when = { race = "Dwarf" } },
        { text = "What will you do when you're free?", next = "yfree" },
        { text = "What's your gryphon's name?", next = "w8_gry" },
        { text = "How do Wildhammers fight from gryphon-back?", next = "x6_fight" },
        { text = "What do the tattoos on your arms mean?", next = "x6_tattoos" },
        { text = "Go. Find your way out.", next = "END" },
      },
    },
    caught = {
      lines = { { id = "c_default", text = "My gryphon took a bolt and we came down hard on the slopes, and before I'd my wits back there were a dozen of them on me. I'd sooner have been eaten by a wyvern than walked in chains through that great gate." } },
      choices = {
        { text = "Your gryphon may still live.", next = "BACK", reply = "Aye, I'll hold to that, for it's a hope that costs nothing. Thank ye for saying it." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    windsor = {
      lines = { { id = "w_default", text = "The Stormwind marshal? He's the one with the plan, and if he says we run, we run. I'd follow any man who can keep his head after what they've done to him in here." } },
      choices = {
        { text = "Stand with him, then. Every blade counts.", next = "BACK", reply = "I've no blade, but I've two fists and a grudge, and that'll do.", fx = { align = { order = 1 } } },
        { text = "Forget Windsor. Save yourself.", next = "BACK", reply = "A lowlander's answer. A Wildhammer doesn't leave a friend in a cage, not even a Stormwind one.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xaerie = {
      narr = "He tips his head back as if he could see the sky through the stone.",
      lines = { { id = "xae_default", text = "High on the cliffs of the Hinterlands, where the wind smells of pine and the gryphons nest in the rocks. Falstad Wildhammer rules there, and he'd sooner fly a hundred miles than ask Ironforge for a favour." } },
      choices = {
        { text = "Why do the Wildhammers keep apart from Ironforge?", next = "xsplit" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xsplit = {
      lines = { { id = "xsp_default", text = "The War of the Three Hammers, long ago, when Bronzebeard, Wildhammer and Dark Iron tore the old kingdom in three. We took to the high places and the open air, and we've no wish to go back under a mountain, as ye can tell." } },
      choices = {
        { text = "The clans should stand together again.", next = "BACK", reply = "Maybe, so long as nobody asks us to trim our beards and live in a hole.", fx = { align = { order = 1 } } },
        { text = "Every clan has the right to its own road.", next = "BACK", reply = "Ye've the Wildhammer creed there, near enough. Ye'd fit in at the Peak.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xhalls = {
      lines = { { id = "xha_default", text = "Forges the size of a town and rivers of fire, and a great black city built into the mountain's guts. They marched me past an arena where they make prisoners fight for the crowd's sport, and I'll not forget the cheering." } },
      choices = {
        { text = "The Dark Irons deserve to burn in their own fires.", next = "BACK", reply = "Aye, and I'd fan the flames myself, if I'd the hands free.", fx = { align = { light = -1 } } },
        { text = "Not every Dark Iron chose this.", next = "BACK", reply = "Aye, maybe, but I've yet to meet the one who didn't. Show me him, and I'll think on it.", fx = { align = { light = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xother = {
      lines = { { id = "xot_default", text = "None that I've seen alive. There was a lad from Aerie Peak taken with me, Grimbald, and they took him up the stairs one morning and he never came back down." } },
      choices = {
        { text = "I'm sorry for him.", next = "BACK", reply = "So am I. Tell them at the Peak, if ye ever pass that way, so someone raises a mug for him." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xflown = {
      lines = { { id = "xfl_default", text = "Have ye, now? Then ye've felt the wind lift ye clean off the cliff, and ye'll know why I'm going half mad down here. A Bronzebeard on a gryphon, though, the lads at the Peak would laugh themselves silly." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    yfree = {
      lines = {
        { id = "yfr_default", text = "Find the nearest gryphon roost and beg a ride home, then drink the Peak's cellars dry and tell Falstad to his face that the Dark Irons need a lesson from the air. After that, I'll find out if my Skyrender still lives." },
        { id = "yfr_horde", when = { faction = "Horde" }, text = "Get out, first, and I'll thank ye for the key even if ye're Horde. Then home to Aerie Peak to find out if my gryphon Skyrender still lives, and to drink the cellars dry." },
      },
      choices = {
        { text = "Will you come back to fight?", next = "yreturn" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    yreturn = {
      narr = "He flexes hands rubbed raw by the chains.",
      lines = { { id = "yre_default", text = "Half the lads will want a raid on the mountain the day I tell them about Grimbald. I'd sooner bring the Bronzebeards in too and do it properly, but that'd mean asking Ironforge for help. What would ye do?" } },
      choices = {
        { text = "Strike now, with the Wildhammers alone.", next = "BACK", reply = "Fast and angry, the Wildhammer way. Aye, it's tempting.", fx = { align = { order = -1 } } },
        { text = "Swallow your pride and ask Ironforge.", next = "BACK", reply = "It'll stick in my throat, but ye may be right.", fx = { align = { order = 1 } } },
      },
    },
  },
  topics = {
    windsor = { { id = "yt_windsor", text = "Marshal Windsor of Stormwind. Grim man, sharp mind. If he says run, I run." } },
    gryphons = { { id = "yt_gryph", text = "A gryphon picks its rider, not the other way round. Mine's Skyrender, and she's the finest in the Peak." } },
    aerie_peak = { { id = "xtp_aerie", text = "Home, and the finest place in the world to drink and fly and argue. I'll see it again, or I'll die trying." } },
    dark_iron = { { id = "xtp_di", text = "Fire-loving cowards who strike from behind and then gloat about it. I owe them a long debt." } },
    _none = { { id = "tp_none", text = "Ask me again under the open sky, friend, and I'll tell ye anything ye like." } } },
}

---------------------------------------------------------------------------
-- Tobias Seecher: one of Windsor's old band, a prisoner in the Halls of the Law.
---------------------------------------------------------------------------
P:NPC {
  key = "dg_tobias", id = 9679, name = "Tobias Seecher", role = "prisoner", tier = "service",
  temper = { "wry", "weary" }, values = { "loyal" },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "So you returned for me, which is more than Windsor's lot ever expected anyone to do. I'm very glad to see you, friend." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. I'd hoped for a jailer with a heart, and I've got the next worst thing." },
    { id = "g_default", text = "Easy, I'm not one of the dangerous ones, whatever the guards have told you. Is that a key, or are you just glad to see me?" },
  },
  start = "hello",
  nodes = {
    x6_marshal = {
      lines = {
        { id = "x6_marshal_l0", text = "The kind who learns your name the first day and your mother's name the second, and shouts at you like a sergeant and then gives you his own blanket. I volunteered for this company because I'd seen him march past the Lakeshire bridge once and thought, there's a man worth following." },
      },
      choices = {
        { text = "Do you still think so?", next = "x6_marshal2" },
        { text = "He blames himself for your company.", next = "BACK", reply = "He does, though it's what a man does in the cell after that tells you who he is. He's held us together with nothing but his voice through a wall." },
      },
    },
    x6_marshal2 = {
      lines = {
        { id = "x6_marshal2_l0", text = "Still, though he walked us right into a Dark Iron patrol. Anybody can make a mistake on a road; it's what you do in the cell after that tells you who someone is, and he's held us together with nothing but his voice through a wall." },
      },
      choices = {
        { text = "That's loyalty well placed.", next = "BACK" },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    x6_lakeshire = {
      lines = {
        { id = "x6_lakeshire_l0", text = "Lake, bridge, inn, and Molly's bakery by the water, and the Redridge Mountains standing all round like they're keeping it safe. They're not, though, because the Blackrock orcs come down out of the Burning Steppes and the gnolls up from the hills, and I'd go back and fight them both for one honey cake." },
      },
      choices = {
        { text = "The orcs from these very mountains.", next = "x6_lakeshire2" },
        { text = "I've passed through Lakeshire. It still stands.", next = "x6_lakeshire2" },
      },
    },
    x6_lakeshire2 = {
      lines = {
        { id = "x6_lakeshire2_l0", text = "That's the joke of it, isn't it? I came all the way here to find out what the Blackrock orcs were up to, and I could have stayed home and watched them come over the hill. Still, it stands, you say, and that's worth more than you know." },
      },
      choices = {
        { text = "It stands. Hold on to that.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else, Tobias.", next = "BACK" },
      },
    },
    w8_food = {
      lines = { { id = "w8_food_a", text = "One of Molly's honey cakes, if she'll still make me one, and a whole roast chicken from the inn at Lakeshire, and then probably I'll be sick, because my stomach's forgotten anything that isn't gruel." } },
      choices = {
        { text = "Molly sounds worth coming home for.", next = "w8_food2" },
        { text = "Start with bread, Tobias.", next = "w8_food2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    w8_food2 = {
      lines = { { id = "w8_food2_a", text = "I've told her so in my head every night for months, and someday I'll say it out loud. Bread first, you're right, then honey cakes, then I'll ask her, if my nerve holds better than the rest of me." } },
      choices = {
        { text = "I'm sure it will.", next = "BACK" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    hello = {
      lines = { { id = "h_default", key = true, text = "Tobias Seecher. I rode with Marshal Windsor's company when we came to look into this mountain, and the Dark Irons took the lot of us in one bad night." } },
      again = {
        { id = "h_again", text = "Anything else, before they notice the door's open?" },
        { id = "xh_again2", text = "Still with me? Good, because the walls make terrible company." },
      },
      choices = {
        { text = "What happened to Windsor's company?", next = "company" },
        { text = "Who are the others in these cells?", next = "cells" },
        { text = "What was Windsor looking for here?", next = "xlooking" },
        { text = "How did you survive this long?", next = "xsurvive" },
        { text = "What will you do once you're out?", next = "xafter" },
        { text = "I'm from Stormwind. I'll carry word back.", next = "xstormwind", when = { race = "Human" } },
        { text = "Do you have family waiting for you?", next = "yfamily" },
        { text = "What's the first thing you'll eat when you're free?", next = "w8_food" },
        { text = "What's Marshal Windsor like, as a commander?", next = "x6_marshal" },
        { text = "Tell me about Lakeshire, then.", next = "x6_lakeshire" },
        { text = "Get moving.", next = "END" },
      },
    },
    company = {
      lines = { { id = "co_default", text = "Some died on the road, some died in here, and the marshal they kept apart from the rest of us. He found out something about Onyxia and the court in Stormwind, and the Dark Irons wanted it out of him badly." } },
      choices = {
        { text = "Then Stormwind must hear what he knows.", next = "BACK", reply = "I've been telling the walls as much for months. Glad someone finally answered.", fx = { align = { order = 1 } } },
        { text = "Stormwind left you to rot. I wouldn't bother.", next = "BACK", reply = "Fair point, but I'd rather prove them wrong than prove them right.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    cells = {
      lines = { { id = "ce_default", text = "Murderers, mostly, and a Scarlet zealot who prays louder than the jailers shout. I'd leave most of those doors shut if I were you, because not everyone in here will thank you for opening them." } },
      choices = {
        { text = "I'll keep that in mind.", next = "BACK" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xlooking = {
      lines = { { id = "xlo_default", text = "Answers, mostly, about who was really pulling the strings in Stormwind's court. The marshal had a notion that the Dark Irons and the black dragons knew more about it than they ought to, and he wanted proof." } },
      choices = {
        { text = "Did he find it?", next = "xproof" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xproof = {
      narr = "He glances down the corridor before he answers, lowering his voice.",
      lines = { { id = "xpr_default", text = "He found something, and they took it off him, notes and all, and scattered it among their own people. If you can find the pieces and get them back to him, he'll know what to do with them." } },
      choices = {
        { text = "Then I'll find every page and bring them back.", next = "BACK", reply = "Every page, eh? The marshal will want to shake your hand, if they've left him one.", fx = { align = { order = 1 } } },
        { text = "Court intrigue isn't worth dying in a cell over.", next = "BACK", reply = "He's already in the cell, and so am I. Might as well make it count.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xsurvive = {
      lines = { { id = "xsu_default", text = "By keeping my head down and my mouth shut, which anyone who knows me would tell you is a miracle. I tell myself jokes, and I laugh at them, because nobody else down here will." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    xafter = {
      lines = { { id = "xaf_default", text = "Find the deepest tavern in Lakeshire and sit in it until I've forgotten the smell of this place. Then I'll ride with the marshal again, because a man doesn't get to choose his debts." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    xstormwind = {
      lines = { { id = "xsw_default", text = "Tell them Tobias Seecher's alive, if anyone still asks after me. And tell the marshal's friends at the Keep that he never stopped working, not even in here." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    yfamily = {
      narr = "He rubs at the stubble on his jaw, and for once he doesn't smile.",
      lines = {
        { id = "yfa_default", text = "A girl in Lakeshire, if she's waited, which I wouldn't blame her for not doing. Her name's Molly, and she bakes the worst bread on the lake, and I'd eat a whole loaf of it right now and ask for another." },
        { id = "yfa_dwarf", when = { race = "Dwarf" }, text = "A girl in Lakeshire named Molly, who bakes bread so hard a Bronzebeard could use it for a whetstone. If she's waited, I'll eat a whole loaf and ask for another." },
      },
      choices = { { text = "She'll have waited. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
  },
  topics = {
    lakeshire = { { id = "yt_lake", text = "Lakeshire's got the best bridge and the worst bread in the kingdom, and I miss both." } },
    onyxia = { { id = "yt_onyx", text = "Windsor had a name he'd only whisper. I'll leave the whispering to him, friend." } },
    thaurissan = { { id = "yt_thaur", text = "The Emperor sits on a throne of black stone and talks to fire. I saw him once, from a cage, and once was plenty." } },
    shill = { { id = "yt_shill", text = "The Scarlet in the next cell prays all night. I'd let him out just to get some sleep." } },
    windsor = { { id = "xtp_windsor", text = "The best officer I ever served and the most stubborn man alive. If anyone gets out of here, it'll be him." } },
    dark_iron = { { id = "xtp_di", text = "They took us in one night and they've been taking us apart ever since. I don't forgive easily." } },
    _none = { { id = "tp_none", text = "I've been in a cell for longer than I care to count, friend, so I don't know much about anything lately." } } },
}

---------------------------------------------------------------------------
-- Crest Killer: a dwarf convict in the Halls of the Law who won't thank anyone for his freedom.
---------------------------------------------------------------------------
P:NPC {
  key = "dg_crest_killer", id = 9680, name = "Crest Killer", role = "prisoner", tier = "service",
  temper = { "menacing", "sneering" }, values = { "self" },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ye again, and still alive. I've a grudging likin' for ye now, which ye'd do well to treat as rare as it is." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back at my bars, are ye? I've killed folk for less than the look ye gave me last time." },
    { id = "g_default", text = "Well, look who's come to visit. Ye'd best have a good reason for standing so close to my door." },
  },
  start = "hello",
  nodes = {
    x6_hardest = {
      lines = {
        { id = "x6_hardest_l0", text = "A lord in the north of Lordaeron, before the plague, who slept in a tower with one door and twelve guards on it. I went in through the privy shaft, which I'll not describe, and I came out the same way with his ring, and I've never been able to wear that cloak again." },
      },
      choices = {
        { text = "Through the privy. That's dedication.", next = "x6_hardest2", fx = { trait = { witty = 1 } } },
        { text = "You murdered a man in his bed.", next = "x6_hardest2" },
      },
    },
    x6_hardest2 = {
      lines = {
        { id = "x6_hardest2_l0", text = "Through the privy, aye, and his nephew paid me double for it, and wept at the funeral like an actor. Nobles make the best clients and the worst victims, cousin, for they never once think it'll be them." },
      },
      choices = {
        { text = "And now you're the one in a cell.", next = "BACK", reply = "Aye, and it turns out I never once thought it'd be me, either." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    x6_prisoners = {
      lines = {
        { id = "x6_prisoners_l0", text = "The marshal's an honest soldier, which means he'd hang me the day we got out. Mighthammer's a Bronzebeard who looks at me like I'm something on his boot, and the Crusader prays all night, so I'd cut his throat for the quiet if I had a blade." },
      },
      choices = {
        { text = "You'd kill a fellow prisoner for silence?", next = "x6_prisoners2" },
        { text = "Not a popular man among the cells, then.", next = "x6_prisoners2" },
      },
    },
    x6_prisoners2 = {
      lines = {
        { id = "x6_prisoners2_l0", text = "Popular's never been my trade. But I'll tell ye one thing for free: the orc and the ogre are the only honest ones down here, because they'll tell ye to yer face they'd kill ye, and the rest of us only think it." },
      },
      choices = {
        { text = "Honest killers. A strange comfort.", next = "BACK" },
        { text = "I had something else on my mind, then.", next = "BACK" },
      },
    },
    w8_ring = {
      lines = { { id = "w8_ring_a", text = "I kept every one on a cord round my neck, until the Dark Irons took them off me and melted them down for the gold. Forty-one rings, and they made one ugly ingot, and some jailer's wife wears it now as a bangle." } },
      choices = {
        { text = "That's fitting, in a way.", next = "w8_ring2" },
        { text = "Forty-one people dead for a cord of rings.", next = "w8_ring2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    w8_ring2 = {
      lines = { { id = "w8_ring2_a", text = "Fitting or not, it's the first time I've been robbed, and I find I don't care for it. Forty-one, aye, and every one paid for by someone of their own blood, so don't look at me as if I was the worst thing in those families." } },
      choices = {
        { text = "I'll leave you to your conscience.", next = "BACK" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    hello = {
      lines = { { id = "h_default", key = true, text = "They call me Crest Killer, and I earned the name with more noble houses than ye can count. The Dark Irons lock up their worst in these halls, so ye can guess how proud I am to be here." } },
      again = {
        { id = "h_again", text = "Still here? Brave or daft, I can't tell which." },
        { id = "xh_again2", text = "Ye keep coming back to my bars. Most folk learn quicker than that." },
      },
      choices = {
        { text = "What did you do to earn that name?", next = "name" },
        { text = "Would you fight the jailers if I freed you?", next = "free" },
        { text = "Who paid you for your killings?", next = "xpaid" },
        { text = "How long have you been in here?", next = "xlong" },
        { text = "What do you think of the Dark Irons?", next = "xdark" },
        { text = "I know a few nobles I'd pay you to visit.", next = "xrogue", when = { class = "ROGUE" } },
        { text = "You're a disgrace to dwarvenkind.", next = "xdwarf", when = { race = "Dwarf" } },
        { text = "What became of the rings you took?", next = "w8_ring" },
        { text = "Which noble was the hardest to reach?", next = "x6_hardest" },
        { text = "What do you make of the other prisoners here?", next = "x6_prisoners" },
        { text = "I'll leave your door shut.", next = "END" },
      },
    },
    name = {
      lines = { { id = "n_default", text = "I hunted the ones who wore crests, lords and their heirs, and I took their signet rings as proof. Gold buys a knife easier than it buys loyalty, and I was always for sale." } },
      choices = {
        { text = "You deserve the cell you're in.", next = "BACK", reply = "Aye, likely. Deserving never had much to do with where a dwarf ends up.", fx = { align = { light = 1 } } },
        { text = "A killer for hire is still honest work.", next = "BACK", reply = "Ha! At last, someone who understands a trade when they see one.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    free = {
      lines = { { id = "f_default", text = "Where I come from, ye get shanked for opening another inmate's cell door. Think on that a good long while before ye reach for the lock." } },
      choices = {
        { text = "Understood.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xpaid = {
      narr = "He grins through the bars, and you count three missing teeth.",
      lines = { { id = "xpa_default", text = "Other nobles, mostly, for there's no man so keen to see a lord dead as his own cousin. I never asked their reasons, and they never asked my methods, and that's the whole secret of a long career." } },
      choices = {
        { text = "So how did you end up here?", next = "xcaught" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xcaught = {
      lines = { { id = "xca_default", text = "I took a contract on a Dark Iron, if ye can believe it, a fat steward who'd crossed the wrong merchant. The steward had more guards than sense, and I had more confidence than either." } },
      choices = {
        { text = "Then the cell's fair payment for that mistake.", next = "BACK", reply = "Fair? Ha. Fair is a word for honest men, and I've met few of those down here.", fx = { align = { order = 1 } } },
        { text = "Bad luck, not justice, put you here.", next = "BACK", reply = "Now ye're talking like a sensible sort. Luck turns, given time and a careless guard.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xlong = {
      lines = { { id = "xlo_default", text = "Long enough to know the jailers by their footsteps and the gruel by its smell. Some days I count the drips from the ceiling, and some days I count the ways I'd kill the one who brings the bowl." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    xdark = {
      lines = { { id = "xda_default", text = "They're cruel, proud and too clever with fire, and I'd admire them if they weren't the ones holding the key. Their Emperor bows to something bigger beneath the mountain, so the whispers say, though no prisoner's ever seen what." } },
      choices = {
        { text = "What does the whisper say it is?", next = "xwhisper" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xwhisper = {
      lines = { { id = "xwh_default", text = "Fire that walks and talks, and a lord made of it, deep down in the molten heart of the mountain. Could be jailers' talk to frighten us, but I've felt the floor go warm at night, and I don't scare easy." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    xrogue = {
      lines = { { id = "xro_default", text = "Do ye, now? Then ye understand the trade, and ye'll understand I don't work from a cell. Open the door and we'll talk about prices, or don't, and keep yer nobles to yerself." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    xdwarf = {
      lines = { { id = "xdw_default", text = "A disgrace, aye, and a rich one, until recently. Ironforge has its share of knives in the dark, cousin, it just pays them better and calls them something prettier." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
  },
  topics = {
    dark_iron = { { id = "xtp_di", text = "They pay their jailers in scraps and their soldiers in fire. I'd not work for them, and I've worked for anyone." } },
    stormwind = { { id = "xtp_sw", text = "Lots of crests in Stormwind, and lots of folk who'd like a few of them gone. I made a fair living there once." } },
    _none = { { id = "tp_none", text = "Ask the jailers, friend. I'm not in the habit of answering questions for free." } } },
}

---------------------------------------------------------------------------
-- Ograbisi: an ogre prisoner sharing a cell with the orc Jaz.
---------------------------------------------------------------------------
P:NPC {
  key = "dg_ograbisi", id = 9677, name = "Ograbisi", role = "prisoner", tier = "service",
  temper = { "brutish", "hungry" }, values = { "self" },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "The good one comes back! Ograbisi remembers you, and Ograbisi will not try to eat you, maybe." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Little one come back. Ograbisi does not like you, and Ograbisi is thinking you would taste better than gruel." },
    { id = "g_default", text = "You smell like food that walks. Ograbisi is very hungry, and the little dwarfs only bring gruel." },
  },
  start = "hello",
  nodes = {
    x6_firegut = {
      lines = {
        { id = "x6_firegut_l0", text = "Firegut is Ograbisi's clan, out in the burning lands where the ground smokes. Firegut ogres are big and strong and very hungry, and the black dragons pay them to stand in front of things and hit whatever comes." },
      },
      choices = {
        { text = "Do the Fireguts miss you?", next = "x6_firegut2" },
        { text = "Standing and hitting. Simple work.", next = "BACK", reply = "Simple, yes, little one, and Ograbisi is very good at simple. The Fireguts liked him for it, as much as Fireguts like anybody." },
      },
    },
    x6_firegut2 = {
      lines = {
        { id = "x6_firegut2_l0", text = "Fireguts do not miss anybody, little one, they only notice who is not at supper. Maybe they ate Ograbisi's share by now, and when Ograbisi gets out, he will go home and eat theirs, and that is fair." },
      },
      choices = {
        { text = "That does seem fair, for ogres.", next = "BACK" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    x6_laugh = {
      lines = {
        { id = "x6_laugh_l0", text = "The jailer with the yellow beard, who brings the gruel. He laughs when Ograbisi hits his head on the door, every time, and Ograbisi hits his head every time, so the dwarf is always laughing." },
      },
      choices = {
        { text = "You could stop hitting your head.", next = "x6_laugh2", fx = { trait = { witty = 1 } } },
        { text = "He shouldn't laugh at you.", next = "x6_laugh2", fx = { trait = { kind = 1 } } },
      },
    },
    x6_laugh2 = {
      lines = {
        { id = "x6_laugh2_l0", text = "Ograbisi thought about that, and the door is too small, and Ograbisi is too big, so Ograbisi will keep hitting it. But Ograbisi is counting the laughs, the same as the bars, and one day the counting will stop and the smashing will start." },
      },
      choices = {
        { text = "I'd stay away from that jailer, then.", next = "BACK" },
        { text = "Good luck with your counting. Something else.", next = "BACK" },
      },
    },
    w8_time = {
      lines = { { id = "w8_time_a", text = "Ograbisi counts the bars, and there are nine, and then he counts them again in case one ran away. Then he sleeps, and then he dreams of goat, and then he wakes up and there is only gruel." } },
      choices = {
        { text = "Do you ever talk to Jaz?", next = "w8_time2" },
        { text = "Nine bars. That's a lot of counting.", next = "BACK", reply = "Ograbisi counts them every morning, and some mornings there are ten. Counting keeps Ograbisi clever." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w8_time2 = {
      lines = { { id = "w8_time2_a", text = "Jaz talks to Ograbisi, and Ograbisi says yes so Jaz stops. Jaz is a good orc for a cellmate because he is too small to eat and too loud to sleep near, so Ograbisi has to stay awake and be clever." } },
      choices = {
        { text = "Stay clever, Ograbisi.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    hello = {
      lines = { { id = "h_default", key = true, text = "Ograbisi was a strong one in the mountain, and the dwarfs needed six chains to bring him in here. Now he sits with the orc and the orc talks too much." } },
      again = {
        { id = "h_again", text = "Ograbisi is still hungry. You want something more?" },
        { id = "xh_again2", text = "You come back. Ograbisi hopes you bring meat this time." },
      },
      choices = {
        { text = "The orc is your cellmate?", next = "jaz" },
        { text = "What did you do to end up locked in here?", next = "why" },
        { text = "What's it like being an ogre in a dwarf prison?", next = "xprison" },
        { text = "Where were you before Blackrock?", next = "xbefore" },
        { text = "What would you do if you got out?", next = "xout" },
        { text = "I'm an orc. I could speak to Jaz for you.", next = "xorc", when = { race = "Orc" } },
        { text = "What did ogres eat, back in the mountains?", next = "yfood" },
        { text = "How do you pass the time in this cell?", next = "w8_time" },
        { text = "Tell me about the Firegut ogres.", next = "x6_firegut" },
        { text = "Who is the dwarf who laughs loudest?", next = "x6_laugh" },
        { text = "Enjoy your gruel.", next = "END" },
      },
    },
    jaz = {
      lines = { { id = "j_default", text = "Jaz, he is called, and he says the Horde will come for him one day. Ograbisi says the Horde does not come for anybody down here, and then Jaz is quiet for a while." } },
      choices = {
        { text = "The Horde never forgets its own.", next = "BACK", reply = "Horde is very slow, then, little one. Ograbisi has counted many gruels.", fx = { align = { order = 1 } } },
        { text = "Nobody's coming for either of you.", next = "BACK", reply = "Ograbisi knows. That is why Ograbisi is so hungry and so angry.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    why = {
      lines = { { id = "w_default", text = "Ograbisi ate the Emperor's cattle, and then the Emperor's cattle man. The dwarfs did not think that was funny at all." } },
      choices = {
        { text = "I can't think why not.", next = "BACK" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xprison = {
      narr = "He shifts his weight, and the chains on his wrists clank against the stone.",
      lines = { { id = "xpr_default", text = "Small. Everything is small, the door is small, the bowl is small, the dwarfs are small. Ograbisi hits his head every morning and the jailers laugh, and Ograbisi remembers which ones laugh." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    xbefore = {
      lines = { { id = "xbe_default", text = "Ograbisi was in the mountain with the other ogres, the Firegut and the ones who serve the black dragons. Ogres fight for whoever pays, and the dwarfs did not pay, so Ograbisi ate their cows." } },
      choices = {
        { text = "Who pays the ogres now?", next = "xpays" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xpays = {
      lines = { { id = "xpa_default", text = "The black dragons up the mountain, and the orcs in the spire, they pay with meat and shiny things. Ograbisi thinks it is a good deal, but Jaz says ogres are fools to work for dragons." } },
      choices = {
        { text = "Jaz is right. Dragons use ogres and throw them away.", next = "BACK", reply = "Hm. Ograbisi does not like it when Jaz is right. Jaz gets loud.", fx = { align = { order = -1 } } },
        { text = "Strong ones fight for whoever is strongest. Sensible.", next = "BACK", reply = "Yes! You understand. You are small, but you are not stupid.", fx = { align = { order = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xout = {
      lines = { { id = "xou_default", text = "Eat. Then smash the dwarf who laughs loudest. Then eat again, because smashing makes Ograbisi hungry." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    xorc = {
      lines = { { id = "xor_default", text = "You are like Jaz, green and loud. Tell him to stop talking about honour in the night, because Ograbisi cannot sleep and honour does not fill bellies." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    yfood = {
      lines = {
        { id = "yfo_default", text = "Goats, boars, black-scale lizards, and sometimes a dwarf that walks too far from the forge. Ogre mothers cook with big rocks in big pots, and the smell goes all the way up the mountain. Ograbisi misses the smell more than the mountain." },
        { id = "yfo_tauren", when = { race = "Tauren" }, text = "Goats and boars and lizards, and once a cow-man like you, but small. Do not worry. Ograbisi is in chains, and also you look stringy. Ograbisi misses mother's big pot more than the mountain." },
      },
      choices = {
        { text = "You had a mother?", next = "ymother" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    ymother = {
      narr = "The ogre is quiet for a long moment, which seems to surprise even him.",
      lines = { { id = "ymo_default", text = "Everybody has a mother, little one, even ogres. Ograbisi's mother had two heads, one nice and one shouting. The shouting head told Ograbisi never to eat the cattle man. Ograbisi did not listen, and now Ograbisi is here." } },
      choices = { { text = "Mothers usually know best. Something else.", next = "BACK" } },
    },
  },
  topics = {
    gruel = { { id = "yt_gruel", text = "Gruel is grey and it is cold and it tastes of the jailer's thumb. Ograbisi hates gruel." } },
    chains = { { id = "yt_chains", text = "Six chains brought Ograbisi in. Now it is four. Ograbisi is patient, for an ogre." } },
    thaurissan = { { id = "yt_thaur", text = "The fire dwarf king. Ograbisi ate his cows. Ograbisi would eat the king too, but he is mostly beard." } },
    dark_iron = { { id = "xtp_di", text = "Small and mean and they smell of smoke. Ograbisi does not like dwarfs." } },
    jaz = { { id = "xtp_jaz", text = "Jaz is the orc. Jaz talks and talks, and Ograbisi listens because there is nothing else to do." } },
    _none = { { id = "tp_none", text = "Ograbisi does not know that. Ograbisi knows hungry and Ograbisi knows chains." } } },
}

---------------------------------------------------------------------------
-- Shill Dinger: a Scarlet Crusader imprisoned by the Dark Irons, still preaching.
---------------------------------------------------------------------------
P:NPC {
  key = "dg_shill_dinger", id = 9678, name = "Shill Dinger", role = "prisoner", tier = "service",
  temper = { "zealous", "suspicious" }, values = { "pious" },
  notices = { "race" },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return, and the Light has kept you whole in this heathen pit. I'll count you in my prayers tonight, friend." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back to gawk at the prisoner? I'll pray for your soul, since no one else will, but keep your distance from my cell." },
    { id = "g_default", text = "Halt! Before you come one step nearer, tell me whether you are clean of the plague, stranger." },
    { id = "g_undead", when = { race = "Scourge" }, text = "Abomination! Even in this pit the Light sends me trials, and you are the foulest of them." },
  },
  start = "hello",
  nodes = {
    x6_scourge = {
      lines = {
        { id = "x6_scourge_l0", text = "At Andorhal, in the fields where the grain was grown that killed my village, and at the gates of Hearthglen when the dead came over the hill in a tide. I've burned more than I can count and I'll burn more, if the Light lets me out of this pit." },
      },
      choices = {
        { text = "What did the dead look like, up close?", next = "x6_scourge2" },
        { text = "Burning the dead must haunt you.", next = "BACK", reply = "Every night, stranger. I knew the miller's face when I put the torch to him, and the Light gave me the strength to do it anyway." },
      },
    },
    x6_scourge2 = {
      lines = {
        { id = "x6_scourge2_l0", text = "Like neighbours, stranger, and that is the horror of it. I knew the miller's face when I put the torch to him, and the Light gave me the strength to do it anyway. Those who have not done such a thing should not judge those who have." },
      },
      choices = {
        { text = "I don't judge the burning. Only the innocents.", next = "BACK" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    x6_test = {
      lines = {
        { id = "x6_test_l0", text = "Every traveller who comes to Tyr's Hand is examined, by a priest and a blade, and if there's any doubt, there is no doubt. Would you submit to it, stranger, if the Crusade asked you to bare your arms?" },
      },
      choices = {
        { text = "Purity must be guarded, whatever the cost.", next = "BACK", reply = "So the Light has not abandoned you yet. There may be a place for you in the Crusade.", fx = { align = { light = -1 } } },
        { text = "The Light doesn't ask for murder, Crusader.", next = "BACK", reply = "The Light asks for whatever saves the living. You'll learn that, if the plague reaches your door.", fx = { align = { light = 1 } } },
        { text = "What happens to those who fail the test?", next = "x6_test2" },
      },
    },
    x6_test2 = {
      lines = {
        { id = "x6_test2_l0", text = "They are given the rites and a clean death, which is more than the plague would give them. Some weep, some curse, and some thank us, and I remember the ones who thanked us longest of all." },
      },
      choices = {
        { text = "That's a terrible thing to remember.", next = "BACK" },
        { text = "Let me ask you about something else, Crusader.", next = "BACK" },
      },
    },
    w8_win = {
      lines = { { id = "w8_win_a", text = "Uther the Lightbringer, with his hammer raised and the sun behind him, and the light through it used to fall on the altar like water. The plague came through the village before the harvest, and the window was the only thing left standing when we burned the rest." } },
      choices = {
        { text = "You burned your own village?", next = "w8_win2" },
        { text = "Uther would grieve at what the Crusade has become.", next = "BACK", reply = "You may say what you like about Uther and the Crusade, stranger, but you did not stand in that orchard with a torch, and I did." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w8_win2 = {
      lines = { { id = "w8_win2_a", text = "What was left of it, with my own torch, and I said the rites over every house as it went. You may say what you like about Uther and the Crusade, stranger, but you did not stand in that orchard, and I did." } },
      choices = {
        { text = "I'm sorry for your village.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    hello = {
      lines = { { id = "h_default", key = true, text = "I am Shill Dinger, a soldier of the Scarlet Crusade. I came south hunting the taint of the Scourge, and these heathen dwarves threw me in chains for my trouble." } },
      again = {
        { id = "h_again", text = "Be quick about it. My prayers are not finished." },
        { id = "xh_again2", text = "You linger. Are you here to repent, or to mock?" },
      },
      choices = {
        { text = "What brought a Crusader to Blackrock?", next = "why" },
        { text = "The Crusade kills innocents in Lordaeron.", next = "crusade" },
        { text = "Who leads the Scarlet Crusade?", next = "xleader" },
        { text = "How do the dwarves treat you here?", next = "xtreat" },
        { text = "What did you see in the fires below?", next = "xfire" },
        { text = "I'm a paladin. Your Crusade shames the Light.", next = "xpaladin", when = { class = "PALADIN" } },
        { text = "Where were you from, before the Crusade?", next = "yfrom" },
        { text = "What did your chapel's blue window show?", next = "w8_win" },
        { text = "Have you faced the Scourge yourself?", next = "x6_scourge" },
        { text = "Would the Crusade test me for the plague?", next = "x6_test" },
        { text = "Pray on, then.", next = "END" },
      },
    },
    why = {
      lines = { { id = "w_default", text = "Rumours of necromancy among the dark dwarves, and a fire that burns without the Light's blessing. I found the fire, and I found it far worse than any rumour." } },
      choices = {
        { text = "Your faith hasn't failed you here?", next = "BACK", reply = "Never. Every lash only proves the Light is testing me for something greater." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    crusade = {
      lines = { { id = "c_default", text = "There are no innocents in a plagued land, only the dead and those who have not yet died. If that sounds cruel to you, then you have never watched your neighbours rise from their graves." } },
      choices = {
        { text = "Cruelty in the Light's name is still cruelty.", next = "BACK", reply = "You have never had to burn a village to save a kingdom, I take it.", fx = { align = { light = 1 } } },
        { text = "Someone has to make the hard choices.", next = "BACK", reply = "At last, a voice of sense in this pit. The Crusade would welcome you, stranger.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xleader = {
      lines = { { id = "xle_default", text = "Grand Crusader Saidan Dathrohan, and under him the faithful of Tyr's Hand and the Monastery. The Light chose them to cleanse Lordaeron, and when I am free I will return to their banner." } },
      choices = {
        { text = "And if they're wrong?", next = "xwrong" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xwrong = {
      narr = "He stares at you, and his knuckles whiten on the bars.",
      lines = { { id = "xwr_default", text = "Wrong? The dead walk in the streets of Andorhal, stranger, and you ask if we are wrong to burn them. If there is a sin in the Crusade, it is that we have been too slow." } },
      choices = {
        { text = "Then the Light has left your Crusade behind.", next = "BACK", reply = "Heresy, spoken in a heathen pit. I will pray for you, though you do not deserve it.", fx = { align = { light = 1 } } },
        { text = "Hard times demand hard men. I understand.", next = "BACK", reply = "Few who pass these bars understand it. Remember that when you reach Lordaeron.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xtreat = {
      lines = { { id = "xtr_default", text = "They throw me bread and laugh at my prayers. But they have not broken me, and every day I outlast them is a sermon of its own." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    xfire = {
      lines = { { id = "xfi_default", text = "A city that worships flame, and priests who sing to it. Whatever lies beneath this mountain, it is no less a darkness than the Scourge, only warmer." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    xpaladin = {
      lines = { { id = "xpa_default", text = "Shames it? We are the last who still carry it into the dark, while your Silver Hand sits in Stormwind polishing its hammers. When Uther fell, his order fell with him, and we picked up what was left." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    yfrom = {
      narr = "For a moment the zealot's glare falters, and he looks only tired.",
      lines = {
        { id = "yfr_default", text = "A village outside Hearthglen, with an orchard and a mill and a chapel with a blue window. The plague came in the grain, and the chapel window was the last thing I saw before I ran. There is no village now. There is only the Crusade." },
        { id = "yfr_human", when = { race = "Human" }, text = "A village outside Hearthglen, with an orchard and a chapel with a blue window. You are Lordaeron-born too, maybe, or your parents were. Then you know there is nothing to go home to. There is only the Crusade." },
      },
      choices = { { text = "I'm sorry for your loss. Something else.", next = "BACK" } },
    },
  },
  topics = {
    hearthglen = { { id = "yt_hearth", text = "Hearthglen still holds, in the north. The Light keeps it, and so do the Crusade's swords." } },
    dark_iron = { { id = "yt_di", text = "Heathens who worship fire and laugh at prayer. The Light will judge them, and I hope to watch." } },
    light = { { id = "yt_light", text = "The Light does not ask whether we are gentle. It asks whether we are faithful." } },
    scarlet_crusade = { { id = "xtp_scarlet", text = "The only true army of the Light left in Lordaeron. You will come to see it, if you live long enough." } },
    scourge = { { id = "xtp_scourge", text = "The plague of the Lich King, and the reason I will never stop fighting. Every corpse is a soldier waiting to rise." } },
    _none = { { id = "tp_none", text = "I know only the Light and the evils it opposes. Ask me of those or ask me nothing." } } },
}

-- Elder Morndeep — Morndeep the Elder
P:NPC {
  key = "road_elder_morndeep", id = TODO_NPC("Elder Morndeep"), name = "Elder Morndeep",
  role = "elder", tier = "quest",
  impression = {
    first = "The old spirit holds out sootless hands.",
    third = "{name} paid respects to Elder Morndeep.",
  },
  greetings = {
    { id = "g_first", text = "I used to judge a furnace by the heat against my cheeks." },
    { id = "g_back", when = { metBefore = true }, text = "Aye, I know that step. Come closer to the light." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "I used to judge a furnace by the heat against my cheeks. Here in the Depths I could stand in the fire and learn nothing." },
        { id = "h_return", when = { metBefore = true }, text = "I'd know that footfall even over the sound of the anvils. Sit here by the fire." },
      },
      again = { { id = "h_again", text = "An old stone has a tale or two left in it." }, { id = "h_more", text = "Ask away while the lanterns burn." } },
      choices = {
        { text = "What do you miss about the forge?", next = "detail" },
        { text = "What is a Coin of Ancestry worth?", next = "place" },
        { text = "Must I know a prayer?", next = "story" },
        { text = "May I offer a blessing in return?", next = "closer", when = { class = "PRIEST" } },
        { text = "I'll remember you, Elder.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "The lad who brought our water. He sang so badly the whole shift would join in to drown him out." } },
      choices = {
        { text = "Do you remember the song?", next = "more" },
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "In Moonglade, the Starsongs will show you the festival goods they keep for those who have honoured the elders." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "Say the name of someone who taught you a kindness. That is a good beginning." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "I remember every word. I wish I could remember his face half as well." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
        { text = "I'll remember you, Elder.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "Speak it aloud, priest. Let those still on the road hear a friendly voice." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
        { text = "I'll remember you, Elder.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "Even a long life leaves a few mysteries." } } },
}

-- Hate'rel
P:NPC {
  key = "road_haterel", id = TODO_NPC("Hate'rel"), name = "Hate'rel",
  role = "soldier", tier = "service",
  impression = {
    first = "The shade's fists never unclench.",
    third = "{name} spoke with Hate'rel.",
  },
  greetings = {
    { id = "g_first", text = "I know that look." },
    { id = "g_back", when = { metBefore = true }, text = "You venture here again, mortal?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "I know that look. Ye came to see what sort of dwarf could bring a mountain down on his own kin." },
        { id = "h_return", when = { metBefore = true }, text = "Have ye heard what the others say of me? I'd wager they left their own names out." },
      },
      again = { { id = "h_again", text = "Speak while you may." }, { id = "h_more", text = "I await your question." } },
      choices = {
        { text = "Do you blame the other six?", next = "detail" },
        { text = "What holds you here?", next = "place" },
        { text = "I've heard enough.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "I could name every fault among them and still have my own two hands to answer for." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "There are names I need only hear to feel the old fire again. Six of them stand within earshot." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
        { text = "I've heard enough.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "That knowledge is denied you." } } },
}

-- Anger'rel
P:NPC {
  key = "road_angerrel", id = TODO_NPC("Anger'rel"), name = "Anger'rel",
  role = "soldier", tier = "service",
  impression = {
    first = "A boot beats an impatient rhythm on stone.",
    third = "{name} spoke with Anger'rel.",
  },
  greetings = {
    { id = "g_first", text = "Choose yer words while there's still a stone between us." },
    { id = "g_back", when = { metBefore = true }, text = "You venture here again, mortal?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Choose yer words while there's still a stone between us. I've had a long time to nurse a quarrel." },
        { id = "h_return", when = { metBefore = true }, text = "You're still in reach of my axe. I was beginning to wonder about your judgement." },
      },
      again = { { id = "h_again", text = "Speak while you may." }, { id = "h_more", text = "I await your question." } },
      choices = {
        { text = "With whom?", next = "detail" },
        { text = "Who speaks for you?", next = "place" },
        { text = "I've heard enough.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "With every fool who comes to our tomb thinking seven dead dwarves will be easier to pass than one live one." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Doom'rel will hear yer challenge. I'll be listening for my turn." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "I've heard enough.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "That knowledge is denied you." } } },
}

-- Vile'rel
P:NPC {
  key = "road_vilerel", id = TODO_NPC("Vile'rel"), name = "Vile'rel",
  role = "soldier", tier = "service",
  impression = {
    first = "A smile lingers after the face fades.",
    third = "{name} spoke with Vile'rel.",
  },
  greetings = {
    { id = "g_first", text = "What did they tell ye up above about the Seven?" },
    { id = "g_back", when = { metBefore = true }, text = "You venture here again, mortal?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "What did they tell ye up above about the Seven? They always leave out the cheering." },
        { id = "h_return", when = { metBefore = true }, text = "Go on, ask another of the Seven for the truth. Ye'll have a fine collection by the end." },
      },
      again = { { id = "h_again", text = "Speak while you may." }, { id = "h_more", text = "I await your question." } },
      choices = {
        { text = "Who would cheer a summoning?", next = "detail" },
        { text = "Do you regret it?", next = "place" },
        { text = "I've heard enough.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "The same folk who thought their enemies would burn first. There were plenty of willing hands that day." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "I'd give a good deal to see the faces of the ones who called us heroes before the ground split." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
        { text = "I've heard enough.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "That knowledge is denied you." } } },
}

-- Gloom'rel
P:NPC {
  key = "road_gloomrel", id = TODO_NPC("Gloom'rel"), name = "Gloom'rel",
  role = "scholar", tier = "service",
  impression = {
    first = "The ghost rubs invisible grit between two fingers.",
    third = "{name} spoke with Gloom'rel.",
  },
  greetings = {
    { id = "g_first", text = "If it's the secret of smelting Dark Iron ye want, show me ye know the worth of a miner's labour." },
    { id = "g_back", when = { metBefore = true }, text = "There ye are again. How's the road treating ye?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "If it's the secret of smelting Dark Iron ye want, show me ye know the worth of a miner's labour." },
        { id = "h_return", when = { metBefore = true }, text = "Have ye come to put something in the chalice, or to hear a little more about the forge?" },
      },
      again = { { id = "h_again", text = "Aye, what else is on yer mind?" }, { id = "h_more", text = "Go on, then. I'm listening." } },
      choices = {
        { text = "How do I prove it?", next = "detail" },
        { text = "Can any forge take Dark Iron?", next = "place" },
        { text = "Why ask a miner for gems?", next = "story" },
        { text = "Safe travels to you.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "A tribute at the spectral chalice will speak for ye. Bring gold and truesilver bars and a pair of star rubies." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Only the Black Forge has the heat ye need. A fine long walk that makes for a smith with a pack full of ore." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
        { text = "Safe travels to you.", next = "END" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "Any fool can bring up rock. It takes a patient hand to free a ruby without breaking it." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "Ye've got the wrong dwarf for that one." } } },
}

-- Seeth'rel
P:NPC {
  key = "road_seethrel", id = TODO_NPC("Seeth'rel"), name = "Seeth'rel",
  role = "soldier", tier = "service",
  impression = {
    first = "The stone beneath the shade looks almost molten.",
    third = "{name} spoke with Seeth'rel.",
  },
  greetings = {
    { id = "g_first", text = "Hear the rock grinding under our feet?" },
    { id = "g_back", when = { metBefore = true }, text = "You venture here again, mortal?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Hear the rock grinding under our feet? That's the sound I remember just before the fire came." },
        { id = "h_return", when = { metBefore = true }, text = "Stand still a moment. There's another tremor coming up through the stone." },
      },
      again = { { id = "h_again", text = "Speak while you may." }, { id = "h_more", text = "I await your question." } },
      choices = {
        { text = "What followed the fire?", next = "detail" },
        { text = "Do the others hear it?", next = "place" },
        { text = "I've heard enough.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "A silence that made me think I'd gone deaf. Then I heard a dwarf beside me calling for his mother." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Ask them. Each of the Seven remembers a different sound when the mountain stirs." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
        { text = "I've heard enough.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "That knowledge is denied you." } } },
}

-- Doom'rel
P:NPC {
  key = "road_doomrel", id = TODO_NPC("Doom'rel"), name = "Doom'rel",
  role = "soldier", tier = "service",
  impression = {
    first = "Six shadows turn as the seventh speaks.",
    third = "{name} spoke with Doom'rel.",
  },
  greetings = {
    { id = "g_first", text = "Speak for your company, stranger." },
    { id = "g_back", when = { metBefore = true }, text = "You venture here again, mortal?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Speak for your company, stranger. I would know what brings the living to the tomb of the Seven." },
        { id = "h_return", when = { metBefore = true }, text = "Have your companions agreed on an answer, or do you come before the Seven alone?" },
      },
      again = { { id = "h_again", text = "Speak while you may." }, { id = "h_more", text = "I await your question." } },
      choices = {
        { text = "Who are the Seven?", next = "detail" },
        { text = "What lies beyond your tomb?", next = "place" },
        { text = "Could you have stopped him?", next = "story" },
        { text = "I've heard enough.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "We stood with Thaurissan when he called upon the powers beneath the earth. Ragnaros answered, and ye stand inside the answer." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "A road through the mountain for those strong enough to take it. A challenge given here binds every soul who came with ye." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
        { text = "I've heard enough.", next = "END" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "I stood close enough to take his arm. Instead I raised my voice with his." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "That knowledge is denied you." } } },
}

-- Dope'rel
P:NPC {
  key = "road_doperel", id = TODO_NPC("Dope'rel"), name = "Dope'rel",
  role = "soldier", tier = "service",
  impression = {
    first = "The shade leans forward to count the visitors.",
    third = "{name} spoke with Dope'rel.",
  },
  greetings = {
    { id = "g_first", text = "Keep yer party together." },
    { id = "g_back", when = { metBefore = true }, text = "You venture here again, mortal?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Keep yer party together. I once lost count in a summoning and the others have never let me hear the end of it." },
        { id = "h_return", when = { metBefore = true }, text = "Aye, I counted ye in. I'd take care to see the same number go out." },
      },
      again = { { id = "h_again", text = "Speak while you may." }, { id = "h_more", text = "I await your question." } },
      choices = {
        { text = "What were you counting?", next = "detail" },
        { text = "Did that change the spell?", next = "place" },
        { text = "I've heard enough.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "The strokes before we spoke as one. There's a terrible moment when ye can hear yer own voice alone." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "The Firelord came all the same. Ye can take the matter of my timing up with him." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "I've heard enough.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "That knowledge is denied you." } } },
}

-- Plugger Spazzring
P:NPC {
  key = "road_plugger_spazzring", id = TODO_NPC("Plugger Spazzring"), name = "Plugger Spazzring",
  role = "vendor", tier = "service",
  impression = {
    first = "A rag works endlessly around the same mug.",
    third = "{name} spoke with Plugger Spazzring.",
  },
  greetings = {
    { id = "g_first", text = "Mind the barrels, friend." },
    { id = "g_back", when = { metBefore = true }, text = "Welcome back. Have you come to trade?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Mind the barrels, friend. I can mend a stool but I can't sweep good ale back into a keg." },
        { id = "h_return", when = { metBefore = true }, text = "You found your way back to my bar. Have you brought the empty mug with you?" },
      },
      again = { { id = "h_again", text = "Take your time looking things over." }, { id = "h_more", text = "What else can I do for you?" } },
      choices = {
        { text = "Who's the big fellow by the door?", next = "detail" },
        { text = "What does Rocknot drink?", next = "place" },
        { text = "Pour me a drink.", next = "BUSINESS" },
        { text = "Good day to you.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Phalanx keeps order. His idea of a quiet evening is one where he can still get the door shut." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Dark Iron Ale, as long as somebody else is buying. I keep a clean mug ready on the chance he finds a generous soul." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
        { text = "Good day to you.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I keep my mind on my trade." } } },
}

-- Phalanx
P:NPC {
  key = "road_phalanx", id = TODO_NPC("Phalanx"), name = "Phalanx",
  role = "soldier", tier = "service",
  impression = {
    first = "A metal head pivots towards the loudest table.",
    third = "{name} spoke with Phalanx.",
  },
  greetings = {
    { id = "g_first", text = "Patrons must leave the doorway clear." },
    { id = "g_back", when = { metBefore = true }, text = "Returning patron detected." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Patrons must leave the doorway clear. Furniture is to remain inside the Grim Guzzler." },
        { id = "h_return", when = { metBefore = true }, text = "The doorway must remain clear at all times. This includes your second visit." },
      },
      again = { { id = "h_again", text = "The door must remain clear." }, { id = "h_more", text = "State your request." } },
      choices = {
        { text = "What counts as furniture?", next = "detail" },
        { text = "What happens if a fight breaks out?", next = "place" },
        { text = "I'll be on my way.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Tables, benches and stools remain the property of the establishment, even when broken into smaller pieces." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Order will be restored. Patrons wishing to retain their current shape should stand well clear." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
        { text = "I'll be on my way.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "That matter is outside my duties." } } },
}

-- Private Rocknot — Rocknot's Ale
P:NPC {
  key = "road_private_rocknot", id = TODO_NPC("Private Rocknot"), name = "Private Rocknot",
  role = "questgiver", tier = "quest",
  impression = {
    first = "He has lined up the empty mugs by height.",
    third = "{name} spoke with Private Rocknot.",
  },
  greetings = {
    { id = "g_first", text = "Is that Dark Iron Ale I smell?" },
    { id = "g_back", when = { metBefore = true }, text = "Ye found yer way back to the bar, then?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Is that Dark Iron Ale I smell? Pull up a chair and bring the mug with ye." },
        { id = "h_return", when = { metBefore = true }, text = "I was keeping a seat for ye. Sit down before somebody takes the chair away." },
      },
      again = { { id = "h_again", text = "Speak up over the din." }, { id = "h_more", text = "What else have ye heard?" } },
      choices = {
        { text = "How many have you had?", next = "detail" },
        { text = "Does Nagmara know you're here?", next = "place" },
        { text = "What are you celebrating?", next = "story" },
        { text = "Shall I fetch another round?", next = "closer", when = { questActive = TODO_QUEST("Rocknot's Ale") } },
        { text = "I'll leave you in peace.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "I was keeping count till Plugger took the empties away. A very dishonest way to run a bar." } },
      choices = {
        { text = "Could you count the rings on the table?", next = "more" },
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "She knows where I sit. Once she smiled at me across the room and I missed my mouth entirely." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "A night off my feet in a room where nobody expects me to hold a spear straight." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "Half of those are mine from yesterday. I like this table." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "I'll leave you in peace.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "Aye, if ye can get Plugger's attention. One more and I might work up the nerve to speak to her." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
        { text = "I'll leave you in peace.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "Ask down the far end of the bar." } } },
}

-- Ribbly Screwspigot
P:NPC {
  key = "road_ribbly_screwspigot", id = TODO_NPC("Ribbly Screwspigot"), name = "Ribbly Screwspigot",
  role = "citizen", tier = "service",
  impression = {
    first = "He keeps one eye on the door.",
    third = "{name} spoke with Ribbly Screwspigot.",
  },
  greetings = {
    { id = "g_first", text = "If you're here for a drink, pull up a chair." },
    { id = "g_back", when = { metBefore = true }, text = "Back for a better price, friend?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "If you're here for a drink, pull up a chair. If somebody paid you to find me, let's discuss a better offer." },
        { id = "h_return", when = { metBefore = true }, text = "If you're back to talk numbers, turn round a moment so I can see who followed you." },
      },
      again = { { id = "h_again", text = "Go ahead, the first question's free." }, { id = "h_more", text = "I'm listening, pal." } },
      choices = {
        { text = "Who'd pay to find you?", next = "detail" },
        { text = "Why hide in the Grim Guzzler?", next = "place" },
        { text = "Good luck with business.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "A few former associates with an inflated idea of what I owe 'em. The price goes up every time they tell the story." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Anybody who's paid to come this far is already over budget. That puts me in a pretty good position to bargain." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
        { text = "Good luck with business.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "That information would cost me more than I could charge you." } } },
}

-- Grim Patron
P:NPC {
  key = "road_grim_patron", id = TODO_NPC("Grim Patron"), name = "Grim Patron",
  role = "citizen", tier = "service",
  impression = {
    first = "A mug sits untouched between scarred hands.",
    third = "{name} spoke with Grim Patron.",
  },
  greetings = {
    { id = "g_first", text = "Ye can have the seat if ye can get the last owner's axe out of it." },
    { id = "g_back", when = { metBefore = true }, text = "Ye found yer way back to the bar, then?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Ye can have the seat if ye can get the last owner's axe out of it." },
        { id = "h_return", when = { metBefore = true }, text = "Ye're welcome to the seat. I've given up on seeing that axe move." },
      },
      again = { { id = "h_again", text = "Speak up over the din." }, { id = "h_more", text = "What else have ye heard?" } },
      choices = {
        { text = "What happened to the owner?", next = "detail" },
        { text = "Does Plugger allow this?", next = "place" },
        { text = "I'll leave you in peace.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "He went to borrow a bigger axe. I'm keeping his ale safe till he gets back." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Plugger charges for a new bench every time. That one's paid for itself three times over." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "I'll leave you in peace.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "Ask down the far end of the bar." } } },
}

-- Guzzling Patron
P:NPC {
  key = "road_guzzling_patron", id = TODO_NPC("Guzzling Patron"), name = "Guzzling Patron",
  role = "citizen", tier = "service",
  impression = {
    first = "Ale runs down both sides of the mug.",
    third = "{name} spoke with Guzzling Patron.",
  },
  greetings = {
    { id = "g_first", text = "Hold the end of the bench steady, will ye?" },
    { id = "g_back", when = { metBefore = true }, text = "Ye found yer way back to the bar, then?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Hold the end of the bench steady, will ye? I'm trying to finish this before the foam gets away." },
        { id = "h_return", when = { metBefore = true }, text = "Watch this mug for me while I catch my breath, will ye?" },
      },
      again = { { id = "h_again", text = "Speak up over the din." }, { id = "h_more", text = "What else have ye heard?" } },
      choices = {
        { text = "What's the hurry?", next = "detail" },
        { text = "Does that happen often?", next = "place" },
        { text = "I'll leave you in peace.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "The last time I put a mug down some clever fellow filled it up with water." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Only when I sit with the lads from my shift. Best friends a dwarf could have till the second round." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
        { text = "I'll leave you in peace.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "Ask down the far end of the bar." } } },
}

-- Hammered Patron
P:NPC {
  key = "road_hammered_patron", id = TODO_NPC("Hammered Patron"), name = "Hammered Patron",
  role = "citizen", tier = "service",
  impression = {
    first = "One boot is missing and nobody seems concerned.",
    third = "{name} spoke with Hammered Patron.",
  },
  greetings = {
    { id = "g_first", text = "If ye see a boot go by with a buckle on it, tell it I'm ready to go home." },
    { id = "g_back", when = { metBefore = true }, text = "Ye found yer way back to the bar, then?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "If ye see a boot go by with a buckle on it, tell it I'm ready to go home." },
        { id = "h_return", when = { metBefore = true }, text = "Ye look familiar. Were there two of ye last time as well?" },
      },
      again = { { id = "h_again", text = "Speak up over the din." }, { id = "h_more", text = "What else have ye heard?" } },
      choices = {
        { text = "How did you lose a boot?", next = "detail" },
        { text = "Which beam was it?", next = "place" },
        { text = "I'll leave you in peace.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "I bet a fellow I could kick the beam without getting up. He owes me a drink if I can find him." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "The lower of the two, unless there's only one. Close one eye and tell me what ye see." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
        { text = "I'll leave you in peace.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "Ask down the far end of the bar." } } },
}

-- Ribbly's Crony
P:NPC {
  key = "road_ribblys_crony", id = TODO_NPC("Ribbly's Crony"), name = "Ribbly's Crony",
  role = "guard", tier = "service",
  impression = {
    first = "The guard shifts to block your view of Ribbly.",
    third = "{name} spoke with Ribbly's Crony.",
  },
  greetings = {
    { id = "g_first", text = "There's room to drink at the other end." },
    { id = "g_back", when = { metBefore = true }, text = "Back this way again? Keep your eyes open." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "There's room to drink at the other end. This table's taken and the boss likes his privacy." },
        { id = "h_return", when = { metBefore = true }, text = "You're back at our table again. Ribbly's starting to notice." },
      },
      again = { { id = "h_again", text = "I can spare a moment." }, { id = "h_more", text = "Keep to this side where I can see you." } },
      choices = {
        { text = "Is Ribbly expecting trouble?", next = "detail" },
        { text = "How much does he pay you?", next = "place" },
        { text = "I'll be on my way.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Ribbly expects a profit. Trouble generally follows it in through the door." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Enough to keep me standing here while he sits. You're welcome to guess which of us pays for the drinks." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
        { text = "I'll be on my way.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "You'll have to ask somebody off duty." } } },
}
