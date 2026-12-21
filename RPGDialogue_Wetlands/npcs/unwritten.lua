-- Wetlands folk without a conversation yet: Einar Stonegrip, the croc hunter at the crossroads who won't set foot in Menethil.
-- Voice: bibles/missed.md
local P = RPGDialogueAPI:Pack("rpgd.wetlands")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Einar Stonegrip: dwarf hunter at the Wetlands crossroads.
P:NPC {
  key = "wl_einar_stonegrip", id = TODO_NPC("Einar Stonegrip"), name = "Einar Stonegrip", gender = "male",
  bible = "bibles/missed.md", role = "hunter", tier = "quest",
  communities = { "wetlands" }, temper = { "gruff", "stubborn" }, values = { "work", "proud" },
  impression = {
    first = "Einar Stonegrip camps at the crossroads where the roads from Dun Modr, Dun Algaz and Menethil Harbor meet, with crocolisk skins stretched on frames behind him. He is a dwarf hunter who looks at the road to Menethil as if it had insulted him.",
    third = "{name} met Einar Stonegrip, a dwarf hunter who camps at the Wetlands crossroads and won't go into Menethil.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Now there's a welcome sight! Sit by the frames a while, friend, for ye're the only one who ever brings my bundles in whole." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ho, traveller. If ye're headed tae Menethil, I've a bundle, an' if ye're no', ye can keep walkin' down the road." },
    { id = "g_default", text = "Hail, traveller. Ye headed to Menethil, by any chance?" },
    { id = "g_back", when = { metBefore = true }, text = "Ye've come at the right time, I've another bundle needs deliverin'." },
    { id = "g_qactive", when = { questActive = TODO_QUEST("Daily Delivery") }, text = "Take that bundle to James Halloran in Menethil, an' don't let him short ye." },
    { id = "g_qdone", when = { questDone = TODO_QUEST("Daily Delivery") }, tags = { "news" }, text = "Halloran paid ye fair? Good, he's a decent sort, for a harbour man." },
  },
  start = "hello",
  nodes = {
    x6_comar = {
      lines = {
        { id = "x6_comar_l0", text = "Aye, poor soul, he passes my fire most nights wi' his eyes on the road an' never stops to warm his hands. I leave a strip o' smoked croc on the waystone for him, an' it's always gone by morning, though I've never once seen him eat." },
      },
      choices = {
        { text = "Do you think his wife is still out there?", next = "x6_comar2" },
        { text = "That's a kindness, Einar, whatever you claim.", next = "BACK", reply = "Kindness, stubbornness, it's all the same tae a dwarf. He needs someone tae sit wi', that's all." },
      },
    },
    x6_comar2 = {
      lines = {
        { id = "x6_comar2_l0", text = "The marsh took her a long while back, an' he knows it somewhere he'll not look. There's a lesson in him for a stubborn dwarf, an' I'm not so thick I can't see it, thank ye." },
      },
      choices = {
        { text = "Then don't wait as long as he has.", next = "BACK", reply = "Aye, aye. I heard ye. The traps first, though." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    x6_sida = {
      narr = "He goes very still, and pretends to look at a skin frame.",
      lines = {
        { id = "x6_sida_l0", text = "Have ye, now. An' how did she look, if ye don't mind me askin'?" },
      },
      choices = {
        { text = "Well enough, but she watches the north road.", next = "x6_sida2", fx = { trait = { kind = 1 } } },
        { text = "Angry. She's as stubborn as you are.", next = "x6_sida3", fx = { trait = { honest = 1 } } },
        { text = "That's between the two of you, Einar.", next = "BACK", reply = "Aye, it is, an' ye're right to stay out of it. Most don't.", fx = { trait = { discreet = 1 } } },
      },
    },
    x6_sida2 = {
      lines = {
        { id = "x6_sida2_l0", text = "Does she. Well, the north road's where I am, so maybe she's lookin' for the same thing I'm lookin' for, an' neither of us'll say. Thank ye for tellin' me, friend. It's more than I'd have dared to ask her." },
      },
      choices = {
        { text = "Go to her, then.", next = "BACK" },
      },
    },
    x6_sida3 = {
      lines = {
        { id = "x6_sida3_l0", text = "Ha! That's my Sida, an' I'd not want her any other way. If she's still angry she's still thinkin' about me, an' that's better than the other thing." },
      },
      choices = {
        { text = "That's one way to see it. Something else.", next = "BACK" },
      },
    },
    w8_trap = {
      lines = { { id = "w8_trap_a", text = "Along the river bends where the bank's been worn smooth, for that's where they slide in an' out. I set them at dusk an' check them at dawn, an' I've learned tae check from a long way back, for a croc in a trap isnae a happy croc." } },
      choices = {
        { text = "Have you ever been caught by one?", next = "w8_trap2" },
        { text = "Traps seem cruel to the beast.", next = "BACK", reply = "Crueler than an arrow, maybe, but kinder than starvin'. An' I check them every dawn." },
        { text = "I'm a hunter. I'd rather track them than trap them.", next = "w8_trap2_g", when = { class = "HUNTER" } },
        { text = "Let me take this another way, Einar.", next = "BACK" },
      },
    },
    w8_trap2 = {
      lines = {
        { id = "w8_trap2_a", text = "My own trap, once, when I was tired an' foolish, an' I sat in the reeds a full day till a gnoll trader came by an' freed me for a price. Sida laughed for a week when she heard, an' that was back when we were still speakin'." },
      },
      choices = {
        { text = "Maybe go and speak to Sida.", next = "BACK" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    w8_trap2_g = {
      lines = {
        { id = "w8_trap2_hu", when = { class = "HUNTER" }, text = "So would I, when I was young an' had the knees for it. A trap doesnae tire an' doesnae miss, {g:lad|lass}, an' an old hunter learns tae let the river do the stalkin' for him." },
      },
      choices = {
        { text = "Maybe go and speak to Sida.", next = "BACK" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    hello = {
      lines = { { id = "h_default", text = "Einar Stonegrip, hunter, an' this is my camp, an' that's the road to Menethil I'll not walk. I trap crocolisks in the marsh an' sell the skins to James Halloran, if someone'll carry them for me." } },
      again = { { id = "h_again", text = "Aye, what else? Speak up, {g:lad|lass}, before the raptors catch our scent again." }, { id = "h_again2", text = "Aye, go on, an' keep yer boots out o' the trap line while ye talk." } },
      choices = {
        { text = "Is it true you won't set foot in Menethil?", next = "why" },
        { text = "How's crocolisk hunting?", next = "crocs" },
        { text = "This crossroads sees a lot of traffic.", next = "road" },
        { text = "Any tips for hunting crocolisks?", next = "hunter", when = { class = "HUNTER" } },
        { text = "How did you meet Sida?", next = "ymeet" },
        { text = "Who buys your hides?", next = "ybuy" },
        { text = "I'm a dwarf. Do you miss Ironforge?", next = "BACK", when = { race = "Dwarf" }, reply = "Some days. Mostly I miss the ale, an' the noise, an' Sida's cookin', though I'll nae say that last part tae her." },
        { text = "Where do you set your crocolisk traps?", next = "w8_trap" },
        { text = "Do you know Comar, the man searching for his wife?", next = "x6_comar" },
        { text = "I've been to Menethil. I've met Sida.", next = "x6_sida" },
        { text = "Farewell.", next = "END" },
      },
    },
    why = {
      lines = { { id = "why_default", text = "We've had words, Sida an' me, an' I'll not be the first tae say sorry. She knows where I am if she wants me." } },
      choices = {
        { text = "What did you argue about?", next = "argue" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    argue = {
      lines = { { id = "argue_default", text = "Her granny's tomb, at Ironbeard's, an' whether it's worth riskin' her neck to visit. I said it wasn't, an' she said I'd no heart, an' that was that." } },
      choices = {
        { text = "Maybe you should apologise.", next = "sorry" },
        { text = "Back to what we were saying.", next = "BACK" },
      },
    },
    sorry = {
      lines = { { id = "sorry_default", text = "Maybe I should, an' maybe she should, an' maybe the marsh'll dry up tomorrow. I'll think on it, but don't hold yer breath." } },
      choices = {
        { text = "Pride isn't worth losing your wife over.", next = "BACK", reply = "Hmph. Ye sound like Sida.", fx = { align = { order = -1 } } },
        { text = "She should come to you first.", next = "BACK", reply = "Exactly what I've been sayin'!", fx = { align = { order = 1 } } },
        { text = "One more thing, then.", next = "BACK" },
      },
    },
    crocs = {
      lines = { { id = "crocs_default", text = "Good, if ye don't mind wet boots an' the odd missin' finger. The big ones lurk by the river, an' their hides fetch the best price from Halloran." } },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    road = {
      lines = { { id = "road_default", text = "Aye, everyone headin' north to Dun Modr or south to Loch Modan passes right by me. It's lonely, but it's never quiet." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    hunter = {
      lines = { { id = "hunter_default", text = "Go for the soft belly, never the back, an' keep yer pet clear of their jaws. A croc'll take a wolf's leg off in one snap." } },
      choices = {
        { text = "Back to what we were saying.", next = "BACK" },
      },
    },
  
    ymeet = {
      lines = {
        { id = "yeinars_ymeet_d", text = "At a feast in Thelsamar, twenty years back. She beat me at arm-wrestlin' in front o' the whole hall, an' I asked her tae marry me the same night. She said no, then aye a week later. She's been beatin' me at things since." },
      },
      choices = {
        { text = "Will you go to Menethil?", next = "ygo" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    ygo = {
      lines = {
        { id = "yeinars_ygo_d", text = "Every mornin' I think it, an' every mornin' I check the traps instead. My granda would say a dwarf who backs down from an argument is nae a dwarf. My mam would say a dwarf who loses his wife over pride is a fool." },
      },
      choices = {
        { text = "Go to her. Pride isn't worth a marriage.", next = "BACK", reply = "Aye. I'll walk the road at dawn, an' if I come back alone, I'll blame ye.", fx = { align = { honor = 1 } } },
        { text = "Stand your ground. She'll come round.", next = "BACK", reply = "That's my granda talkin', an' he died alone. I'll think on it.", fx = { align = { honor = -1 } } },
      },
    },
    ybuy = {
      lines = {
        { id = "yeinars_ybuy_d", text = "The tanner Halloran in Menethil, mostly, an' a goblin trader who comes through twice a year. Halloran's fair. The goblin's a thief, but he pays in silver, an' silver doesnae care who's fair." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },
  topics = {
    sida = { { id = "yeinars_tp_sida", text = "Sida's in Menethil. If ye see her, dinnae tell her I'm thinkin' about her." } },
    crocolisks = { { id = "yeinars_tp_crocolisks", text = "Crocolisks are all teeth an' bad temper. Their hides make the best boots in the marsh, though." } },

    _none = { { id = "tp_none", text = "Nae idea. Ask somebody in Menethil, since I'll not be goin' there." } },
  },
}


---------------------------------------------------------------------------
-- Dun Algaz mountaineers, Grugelm and Rharen, holding the pass at the southern end of the Wetlands.
---------------------------------------------------------------------------
P:NPC {
  key = "wl_mountaineer_grugelm", id = 2466, name = "Mountaineer Grugelm", gender = "male",
  role = "guard", tier = "service",
  communities = { "ironforge" }, temper = { "gruff" }, values = { "duty" },
  notices = { "race" },
  impression = {
    first = "A thickset dwarf mountaineer stands at Dun Algaz with a rifle on his shoulder, glancing every so often at his partner as if they'd just been arguing.",
    third = "{name} met Mountaineer Grugelm at Dun Algaz.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ye again, an' still on the right side o' the pass. Rharen owes me a silver, for he said ye'd no' come back." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Halt, an' dinnae make me ask twice." },
    { id = "g_default", text = "Halt there. Oh, ye're no orc, so ye can pass, but mind ye don't take Rharen's side in anything." },
  },
  start = "hello",
  nodes = {
    w8_chess = {
      lines = { { id = "w8_chess_a", text = "Driftwood from the lake, an' I made the kings tae look like Magni an' the queens like my mother, which is why the queens are the angrier pieces. The pawns are all Rharen, every one, an' he's never noticed." } },
      choices = {
        { text = "Does anyone ever play with you?", next = "w8_chess2" },
        { text = "Rharen as the pawns? That's cruel.", next = "BACK", reply = "Cruel, aye, but he's got the face for it. Don't tell him I said so." },
        { text = "I had something else on my mind, Grugelm.", next = "BACK" },
      },
    },
    w8_chess2 = {
      lines = { { id = "w8_chess2_a", text = "A dwarf from the Explorers' League beat me twice last summer, an' I've been practisin' against myself ever since, an' losin'. Rharen won't play because he says the pieces look at him funny, which, aye, I suppose they do." } },
      choices = {
        { text = "I'll play you one day.", next = "BACK" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    hello = {
      lines = { { id = "h_default", text = "Grugelm, mountaineer of Ironforge, and I guard Dun Algaz with that great lump Rharen. The pass is the only road between Loch Modan and the Wetlands, and the Dragonmaw would dearly love to own it." } },
      again = { { id = "h_again", text = "Say it plain, {g:lad|lass}; the pass doesn't watch itself." } },
      choices = {
        { text = "A pass this important should be held by strict orders.", next = "BACK", reply = "That's how we've held it, though Rharen thinks the orders are optional.", fx = { align = { order = 1 } } }, -- dp_stance
        { text = "A good guard trusts his own judgement over any order.", next = "BACK", reply = "Rharen likes that sort o' talk, an' ye'll notice he's the one who keeps gettin' in trouble.", fx = { align = { order = -1 } } }, -- dp_stance
        { text = "Tell me about the Dragonmaw.", next = "dragonmaw" },
        { text = "You and Rharen don't get along?", next = "rharen" },
        { text = "Is this pass really worth guarding?", next = "xpass" },
        { text = "What's the worst Dragonmaw raid you've seen?", next = "xraid" },
        { text = "I'm a dwarf. I'll stand a watch with you.", next = "xdwarf", when = { race = "Dwarf" } },
        { text = "Do you have family back home?", next = "yfam" },
        { text = "What do you do when it's quiet?", next = "yquiet" },
        { text = "Tell me about the chessmen you carved.", next = "w8_chess" },
        { text = "Hold the pass. Farewell.", next = "END" },
      },
    },
    dragonmaw = {
      lines = { { id = "d_default", text = "Orcs who rode red dragons in the Second War, and who haven't forgotten it. They hold Grim Batol and the ruins of Dun Modr, and they raid the road whenever they feel brave." } },
      choices = {
        { text = "They should be driven out entirely.", next = "BACK", fx = { align = { order = 1 } } },
        { text = "Then let them have the hills.", next = "BACK", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    rharen = {
      lines = { { id = "r_default", text = "We get along like a forge and a bucket of water, which is to say loudly. He's a good dwarf in a fight, mind, and I'd not trade him, though if ye repeat that, I'll call ye a liar." } },
      choices = {
        { text = "What do you argue about?", next = "argue" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    argue = {
      lines = { { id = "a_default", text = "Whose turn it is on watch, whose turn it is to cook, and who drank the last of the stout. He'll tell ye it was me, and he'll be lying." } },
      choices = { { text = "I'll keep out of it.", next = "BACK" } },
    },
    xpass = {
      narr = "He slaps the rough stone of the gate with a gloved hand.",
      lines = { { id = "xpa_default", text = "There's not much glory in a tunnel, but there's a great deal of importance. Should the Dragonmaw take Dun Algaz, they cut Ironforge off from Menethil and every ship to Kalimdor." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    xraid = {
      lines = { { id = "xra_default", text = "Last spring, fifty of them came down from the hills at night, with wolves and torches. Rharen and I held the gate till dawn, and when the sun came up there were thirty fewer, and we'd both lost our hats." } },
      choices = {
        { text = "Do the Dragonmaw still have dragons?", next = "xdragons" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xdragons = {
      lines = { { id = "xdg_default", text = "Some say they keep a red or two at Grim Batol still, chained up and broken. I've seen nothing, mind, but I listen for wings every night." } },
      choices = {
        { text = "Then free the dragons, and break the Dragonmaw.", next = "BACK", reply = "Free a red dragon? Ye've more nerve than sense, friend.", fx = { align = { light = 1 } } },
        { text = "Kill any dragon that comes near. Simple as that.", next = "BACK", reply = "Aye, that's how I'd see it too, if I had the rifle for it.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xdwarf = {
      lines = { { id = "xdw_default", text = "Would ye? Then take Rharen's spot, and I'll finally get some peace. Mind, he'll tell ye I asked for it, and I didn't." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
  
    yfam = {
      lines = {
        { id = "ymounta_yfam_d", text = "A sister in Kharanos, and a mother who writes every month to ask when I'll come home. I keep saying next season. Rharen's got nobody, which is why I think he likes it here so much." },
        { id = "ymounta_yfam_v0", when = { race = "Dwarf" }, text = "A sister in Kharanos and a mam who writes monthly. Ye'll know the kind of letter, {g:lad|lass}, all love and nagging. Rharen's got nobody, which is why he likes it here." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    yquiet = {
      lines = {
        { id = "ymounta_yquiet_d", text = "Whittle, mostly. I've carved a whole set of chessmen out of driftwood, though Rharen won't play because he says it's a game for gnomes. I think he's just afraid of losing." },
      },
      choices = {
        { text = "Should Rharen go home?", next = "yrharen" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    yrharen = {
      lines = {
        { id = "ymounta_yrharen_d", text = "The captain offered him leave last year, and he turned it down. He says the pass is home now. I say a dwarf without kin is a dwarf who needs to find some. He says I'm his kin, which is a terrible thing to hear from Rharen." },
      },
      choices = {
        { text = "You are his kin. Stand by him here.", next = "BACK", reply = "Aye, I suppose I am. Don't tell him I said so, he'll be unbearable.", fx = { align = { honor = 1 } } },
        { text = "He should go home and build a proper life.", next = "BACK", reply = "Maybe. I'll push him again. He'll grumble, and drink my stout.", fx = { align = { honor = -1 } } },
      },
    },
  },
  topics = {
    dun_algaz = { { id = "ymounta_tp_dun_algaz", text = "Dun Algaz is the gate between the Wetlands and Loch Modan. If it falls, Ironforge loses the sea." } },
    stout = { { id = "ymounta_tp_stout", text = "The stout's mine. Rharen will tell ye different, and he'll be lying." } },

    dragonmaw = { { id = "xtp_dmaw", text = "Orcs from the Second War, still lurking in Grim Batol. They'll not take this pass while I stand." } },
    rharen = { { id = "xtp_rhar", text = "My partner, and the loudest dwarf in Khaz Modan. Don't tell him I said he's good in a fight." } },
    _none = { { id = "tp_none", text = "No idea, {g:lad|lass}. Ask in Menethil." } } },
}

P:NPC {
  key = "wl_mountaineer_rharen", id = 2469, name = "Mountaineer Rharen", gender = "male",
  role = "guard", tier = "service",
  communities = { "ironforge" }, temper = { "cheerful" }, values = { "duty" },
  notices = { "race" },
  impression = {
    first = "A ruddy-cheeked dwarf mountaineer grins at you from the Dun Algaz gate. His beard has crumbs in it, and he doesn't seem to mind.",
    third = "{name} met Mountaineer Rharen at Dun Algaz.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ho, it's yerself again! Grugelm's scowl got a wee bit softer when ye came up the road, an' that's a miracle." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Even I've got a scowl for ye today, an' I'm the cheerful one." },
    { id = "g_default", text = "Ho there, traveller! Don't mind Grugelm's scowl, he was born with it." },
  },
  start = "hello",
  nodes = {
    w8_tale = {
      lines = { { id = "w8_tale_a", text = "The night Grugelm fell asleep on watch an' woke up wi' a raptor sniffin' his beard, an' he screamed so loud the Dragonmaw on the ridge ran off thinkin' it was a battle cry! He tells it different, mind, an' in his version I'm the one screamin'." } },
      choices = {
        { text = "Who's telling the truth?", next = "w8_tale2" },
        { text = "So a scream won the night.", next = "w8_tale2" },
        { text = "I'd like to talk about something else, Rharen.", next = "BACK" },
      },
    },
    w8_tale2 = {
      lines = { { id = "w8_tale2_a", text = "Both of us, a wee bit, for there was a lot o' screamin' that night an' some of it might've been mine. The raptor ran off as well, so whoever screamed, it worked, an' that's the only part that matters on a wall." } },
      choices = {
        { text = "A good story, either way.", next = "BACK" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_default", text = "Rharen's the name, and watchin' this pass is the game. Loch Modan's just through the tunnel, and the Wetlands spread out to the north, so we see everybody comin' and goin'." },
        { id = "h_dwarf", when = { race = "Dwarf" }, text = "A dwarf! Come in, come in, there's a fire and there's stout, though Grugelm will swear there isnae." },
      },
      again = { { id = "h_again", text = "Anythin' else, friend? There's always time for one more, an' Grugelm's no' listenin'." } },
      choices = {
        { text = "Grugelm's right. The orders keep this pass in dwarven hands.", next = "BACK", reply = "Don't tell him ye said that, or he'll be unbearable till the snows come.", fx = { align = { order = 1 } } }, -- dp_stance
        { text = "Rules are for Grugelm. A guard can bend them now and then.", next = "BACK", reply = "Ha! That's the spirit, though I'd keep it quiet within earshot o' the old grump.", fx = { align = { order = -1 } } }, -- dp_stance
        { text = "What's the road north like?", next = "north" },
        { text = "Grugelm says you drank the last stout.", next = "stout" },
        { text = "How long have you guarded Dun Algaz?", next = "xlong" },
        { text = "Do you think the Dragonmaw will come again?", next = "xdmaw" },
        { text = "What's in the tunnel behind you?", next = "xtunnel" },
        { text = "I'm a dwarf. Pour me one of that stout.", next = "xdwarf", when = { race = "Dwarf" } },
        { text = "Do you never go home on leave?", next = "yleave" },
        { text = "What do you like about this post?", next = "ylike" },
        { text = "I'm a hunter. Any game near the pass?", next = "BACK", when = { class = "HUNTER" }, reply = "Raptors, all the way up the ridge, and the big crocs down by the river. Bring me a raptor steak and I'll owe ye." },
        { text = "What's the best tale you tell at the fire?", next = "w8_tale" },
        { text = "Take care, mountaineer.", next = "END" },
      },
    },
    north = {
      lines = { { id = "n_default", text = "Wet, which ye might have guessed from the name, and full of raptors, crocolisks and Dragonmaw. Stick to the road until Menethil and ye'll do fine." } },
      choices = {
        { text = "What's at Menethil?", next = "menethil" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    menethil = {
      lines = { { id = "m_default", text = "The harbour, and ships to Darkshore and Theramore. Half of it's sinkin' into the bog, but the keep's sturdy and the ale is passable." } },
      choices = { { text = "Thanks for the advice.", next = "BACK" } },
    },
    stout = {
      lines = { { id = "s_default", text = "He would say that, the old liar! I'll admit to the second-to-last, but the last one was his, and the bottom of his mug will testify to it." } },
      choices = {
        { text = "I believe you.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xlong = {
      lines = { { id = "xlo_default", text = "Six years, three months and a good many days, and Grugelm's been here for every one of 'em. We came out together from Ironforge, and we'll go home together, or not at all." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    xdmaw = {
      narr = "He grins, but his hand drifts to the stock of his rifle.",
      lines = { { id = "xdm_default", text = "Oh, aye, they always come back, like weeds and tax collectors. But every time, we send fewer of them home, and one day there'll be none left to come." } },
      choices = {
        { text = "March on Grim Batol and end them.", next = "BACK", reply = "Grand idea, and I'll bring the stout. Grugelm can bring his scowl.", fx = { align = { order = -1 } } },
        { text = "Hold the pass. That's the job.", next = "BACK", reply = "The job it is, and we do it well. No need to go lookin' for trouble.", fx = { align = { order = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xtunnel = {
      lines = { { id = "xtu_default", text = "The road through the mountain to Loch Modan, dark and damp and full of echoes. Grugelm swears he heard a ghost in there once, but I think it was his own snoring." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    xdwarf = {
      lines = { { id = "xdw_default", text = "Ha! Now there's a proper dwarf. There's a keg in the guardhouse, half full, and if Grugelm asks, ye never saw it." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
  
    yleave = {
      lines = {
        { id = "ymounta_yleave_d", text = "Home's here, friend. My folk are gone, every one, lost at Grim Batol in the Second War. Grugelm's the nearest thing I've got to a brother, though I'll deny I said it." },
      },
      choices = {
        { text = "Do you want revenge on the Dragonmaw?", next = "yrevenge" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    yrevenge = {
      lines = {
        { id = "ymounta_yrevenge_d", text = "Some nights, aye. I dream of marchin' on Grim Batol with a keg of powder. But Grugelm says that's how ye lose the last of what ye've got. Some say vengeance is a dwarf's right. Others say it's a dwarf's ruin." },
      },
      choices = {
        { text = "Your family deserves vengeance.", next = "BACK", reply = "Aye. One day, when the King calls, I'll be first through the gate.", fx = { align = { honor = 1 } } },
        { text = "Grugelm is right. Hold what you have left.", next = "BACK", reply = "He's always right, the old grump. Don't tell him that either.", fx = { align = { honor = -1 } } },
      },
    },
    ylike = {
      lines = {
        { id = "ymounta_ylike_d", text = "The view, the quiet nights, and Grugelm's face when I drink his stout. There's worse places to grow old, and I've seen most of them." },
        { id = "ymounta_ylike_v0", when = { race = "Dwarf" }, text = "The view, the quiet, and Grugelm's face when I drink his stout. Ye're a dwarf, so ye'll understand. A good post and a good friend are worth more than a hall." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    grim_batol = { { id = "ymounta_tp_grim_batol", text = "Grim Batol's a cursed place. Even the Dragonmaw only hold it because nobody else wants it." } },
    loch_modan = { { id = "ymounta_tp_loch_modan", text = "Loch Modan's through the tunnel, and Thelsamar's got a proper inn." } },

    grugelm = { { id = "xtp_grug", text = "Old grump, best friend, worst cook. Don't tell him the middle part." } },
    menethil = { { id = "xtp_meneth", text = "Down the north road, a harbour sinkin' slowly into the bog. Good ships, mind." } },
    _none = { { id = "tp_none", text = "Cannae help ye there, friend. Ask Grugelm, if ye dare." } } },
}

---------------------------------------------------------------------------
-- Maiden's Virtue Crewman: sailors from the Theramore ship at Menethil's docks.
---------------------------------------------------------------------------
P:NPC {
  key = "wl_maidens_virtue_crewman", id = 2099, name = "Maiden's Virtue Crewman", gender = "male",
  role = "sailor", tier = "service",
  communities = { "menethil" }, temper = { "cheerful" }, values = { "work" },
  notices = { "race", "class" },
  impression = {
    first = "A sunburnt sailor coils rope on the Menethil docks, humming a shanty under his breath. The name Maiden's Virtue is stitched on his cap.",
    third = "{name} talked with a crewman of the Maiden's Virtue at Menethil Harbor.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ahoy again, friend! The tide's in your favour, and so's the crew, for you're always welcome aboard." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Wait for the tide like the rest, and keep off the deck till it comes." },
    { id = "g_default", text = "Ahoy, friend! If you're for Theramore, you'll be waitin' on the tide like the rest of us." },
  },
  start = "hello",
  nodes = {
    w8_job = {
      lines = { { id = "w8_job_a", text = "Scraping the hull at low tide, friend, standing up to my waist in Menethil mud with a crowbar and the barnacles fighting back. The captain says a clean hull sails faster, and I say it's the slowest job in the world." } },
      choices = {
        { text = "Who gets stuck with it?", next = "w8_job2" },
        { text = "A clean ship's a proud ship.", next = "BACK", reply = "Aye, and a scrubbed deck is a sore back. You can guess whose." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    w8_job2 = {
      lines = { { id = "w8_job2_a", text = "Whoever was last back from the Deepwater on shore leave, which is usually me, if I'm honest. I've started leaving the tavern early, and the barnacles have started missing me, I think." } },
      choices = {
        { text = "Leave the tavern earlier, then.", next = "BACK" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    hello = {
      lines = { { id = "h_default", text = "I crew the Maiden's Virtue, between here and Theramore across the sea. It's a long haul, but the lady's a good ship, and the captain's fair." } },
      again = { { id = "h_again", text = "These ropes won't coil themselves, so talk while I work." } },
      choices = {
        { text = "What's Theramore like?", next = "theramore" },
        { text = "Is the crossing dangerous?", next = "danger" },
        { text = "Who's your captain?", next = "xcaptain" },
        { text = "What's Menethil like for a sailor?", next = "xmenethil" },
        { text = "Do you carry Horde passengers?", next = "xhorde" },
        { text = "I'm a night elf. Do you sail to Auberdine?", next = "xelf", when = { race = "NightElf" } },
        { text = "How long have you sailed?", next = "ylong" },
        { text = "Do you miss anywhere?", next = "ymiss" },
        { text = "What's the worst job aboard the Maiden's Virtue?", next = "w8_job" },
        { text = "Fair winds.", next = "END" },
      },
    },
    theramore = {
      lines = { { id = "t_default", text = "Clean and white and full of folk from Lordaeron, all of them following Lady Proudmoore. It's the only Alliance port in southern Kalimdor, so we're never short of passengers." } },
      choices = { { text = "Sounds worth the trip.", next = "BACK" } },
    },
    danger = {
      lines = { { id = "d_default", text = "There's storms, and there's naga in the deep, and there's whatever sank the old fleet off the Wetlands coast. Most crossings we just get wet and bored, mind." } },
      choices = {
        { text = "Whatever sank the old fleet?", next = "fleet" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    fleet = {
      lines = { { id = "f_default", text = "There's wrecks along the coast north of here, and sailors swear their crews still walk the decks at night. I don't go near them, and neither should you." } },
      choices = {
        { text = "Ghost stories don't frighten me.", next = "BACK", fx = { align = { order = -1 } } },
        { text = "I'll heed the warning.", next = "BACK", fx = { align = { order = 1 } } },
      },
    },
    xcaptain = {
      lines = { { id = "xca_default", text = "Fair-minded, quick with a curse and quicker with a rope. He's sailed the Great Sea since before the Second War, and he says the sea's calmer than any city he's ever been in." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    xmenethil = {
      narr = "He laughs and waves a hand at the half-sunk docks around him.",
      lines = { { id = "xme_default", text = "Wet, and sinking a little more every year, but the taverns are warm and the fish is fresh. The Dragonmaw keep the Mountaineers busy inland, so the docks are the safest place in the Wetlands." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    xhorde = {
      lines = { { id = "xho_default", text = "Not a chance, friend. The Maiden's Virtue's an Alliance ship, and Lady Proudmoore may talk peace with the orcs, but the captain hasn't heard about it." } },
      choices = {
        { text = "Peace with the orcs is the right course.", next = "BACK", reply = "Tell it to the lads who lost family in the Second War.", fx = { align = { honor = 1 } } },
        { text = "Good. Orcs shouldn't set foot on our ships.", next = "BACK", reply = "Most of the crew sees it that way, and the captain too.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xelf = {
      lines = { { id = "xel_default", text = "Not us, but the Bravery does, out of the other pier, to Auberdine on Darkshore. Your folk are good passengers, quiet and polite, though they look at the sea like it owes them something." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
  
    ylong = {
      lines = {
        { id = "ymaiden_ylong_d", text = "Since I was twelve, when my father put me on a fishing boat out of Southshore. I've sailed the Great Sea twice over since, and I've lost two ships and a good many friends to it." },
      },
      choices = {
        { text = "What happened to the ships?", next = "yships" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    yships = {
      lines = {
        { id = "ymaiden_yships_d", text = "One sank in a storm off Kul Tiras, and the other was boarded by pirates out of Booty Bay. I swam to shore from the first one. From the second, I bought my way out with my boots and a gold tooth." },
      },
      choices = {
        { text = "Would you fight pirates next time?", next = "yfight" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    yfight = {
      lines = {
        { id = "ymaiden_yfight_d", text = "The captain says a crew that fights pirates is a crew that dies. Others say a crew that pays them only teaches them to come back. I've never decided." },
      },
      choices = {
        { text = "Fight them. Paying pirates only feeds them.", next = "BACK", reply = "Brave words. I'll remember them next time, if I've the nerve.", fx = { align = { honor = 1 } } },
        { text = "Pay and live. Ships can be replaced.", next = "BACK", reply = "Aye, that's how I see it most days. Boots are cheaper than graves.", fx = { align = { honor = -1 } } },
      },
    },
    ymiss = {
      lines = {
        { id = "ymaiden_ymiss_d", text = "Southshore, where I grew up. My mother still lives there, near the docks. I'd like to visit, but the road through Hillsbrad isn't safe anymore, with the Forsaken in the hills." },
        { id = "ymaiden_ymiss_v0", when = { race = "Human" }, text = "Southshore, where I grew up. You'll know the place, maybe. My mother's still there, but the road through Hillsbrad isn't safe with the Forsaken about." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },
  topics = {
    southshore = { { id = "ymaiden_tp_southshore", text = "Southshore's a quiet fishing town, or was. Too close to the Forsaken now for comfort." } },
    storms = { { id = "ymaiden_tp_storms", text = "The storms off the Wetlands coast come fast. Watch the sky to the west, and pray." } },

    theramore = { { id = "xtp_thera", text = "Lady Proudmoore's city, across the sea. We sail there and back, rain or shine." } },
    menethil = { { id = "xtp_meneth", text = "Our home port, more or less. It's wet, but it's ours." } },
    _none = { { id = "tp_none", text = "Couldn't say, friend. I just sail where they point me." } } },
}

---------------------------------------------------------------------------
-- Aman: an ancient spirit tied to the Prospector chain. The bible keeps his story
-- out of Menethil's mouths (the parts share one title), so he speaks only of himself,
-- in riddles, and never names what Ironband's men are digging for.
---------------------------------------------------------------------------
P:NPC {
  key = "wet_aman", id = 3582, name = "Aman",
  role = "citizen", tier = "service",
  temper = { "ancient", "cryptic" }, values = { "secrets", "the earth" },
  impression = {
    first = "A vast, translucent shape that seems carved of old stone and older light. When it speaks, the ground hums beneath your feet.",
    third = "{name} spoke with Aman, an ancient spirit that answers in riddles.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return, small one, and the stones remember your step with something near to warmth." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. The stones remember you, and they are not pleased." },
    { id = "g_default", text = "Small one. You stand where the stones remember things your people have not yet learned to ask." },
    { id = "g_back", when = { metBefore = true }, text = "You return. The stones noticed. They notice very little." },
  },
  start = "hello",
  nodes = {
    w8_seen = {
      lines = { { id = "w8_seen_a", text = "The sea, which came and went and came again, and the mountains, which rose and settled. Then small ones with fire and iron, and more small ones after them, each certain they were the first to stand here." } },
      choices = {
        { text = "Were we the first, in any way?", next = "w8_seen2" },
        { text = "That's a humbling thought.", next = "BACK", reply = "Humility suits the young, small one. The stones have seen many peoples come and go." },
        { text = "My people came from the stone, the League believes.", next = "w8_seen2_g", when = { race = "Dwarf" } },
        { text = "Let me ask you about something else, Aman.", next = "BACK" },
      },
    },
    w8_seen2 = {
      lines = {
        { id = "w8_seen2_a", text = "You were the first to ask me, small one, and that is a kind of first. The stones do not often hear a question, and they will remember yours a little longer than they remember most things." },
      },
      choices = {
        { text = "Thank you, Aman.", next = "BACK" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    w8_seen2_g = {
      lines = {
        { id = "w8_seen2_dw", when = { race = "Dwarf" }, text = "The League digs well, and it will find what it finds, child of the mountain. I will say only that the stone is not surprised by you, and that should comfort you more than any answer." },
      },
      choices = {
        { text = "Thank you, Aman.", next = "BACK" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Aman. I was set to watch over what lies beneath, long before your kingdoms raised their walls. I do not speak of what I guard, so do not ask it." },
      },
      again = {
        { id = "h_again", text = "The earth has patience, and it lends me some." },
        { id = "xh_again2", text = "The stones are listening, small one. Ask, if you must." },
      },
      choices = {
        { text = "Who set you to watch?", next = "who" },
        { text = "The dwarves are digging everywhere. Does that trouble you?", next = "dig" },
        { text = "How long have you stood here?", next = "xlong" },
        { text = "What do you make of Ironband's diggers?", next = "xdiggers" },
        { text = "What are you, exactly?", next = "xwhat" },
        { text = "My people seek our origins in the stone.", next = "xdwarf", when = { race = "Dwarf" } },
        { text = "Do you ever grow weary of watching?", next = "yweary" },
        { text = "Have others come asking before me?", next = "yothers" },
        { text = "What have the stones seen in this marsh?", next = "w8_seen" },
        { text = "I'll leave you to your watch.", next = "END" },
      },
    },
    who = {
      lines = { { id = "wh_default", text = "Those who shaped the mountains, and then left them. Their names are not for your tongue. Perhaps one day your people will dig deep enough to read them." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    dig = {
      lines = { { id = "di_default", text = "The dwarves dig because they wish to know where they came from. It is a worthy wish, and a dangerous one. Some doors are shut for a reason." } },
      choices = {
        { text = "Every truth deserves to be uncovered.", next = "BACK", reply = "So the young always say. The old ones keep their doors shut.", fx = { align = { order = -1 } } },
        { text = "Some secrets are better left buried.", next = "BACK", reply = "Wiser than most who come here.", fx = { align = { order = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xlong = {
      narr = "The light within the shape dims and brightens, slowly, like a breath.",
      lines = { { id = "xlo_default", text = "Long enough to see the mountains wear down by a hand's width. Your kind count in summers, but I count in the slow turning of stone, and to me you are a spark that has only just struck." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    xdiggers = {
      lines = { { id = "xdi_default", text = "They are eager, and loud, and they think the earth will give its secrets to whoever brings the biggest pick. The earth is not so generous, small one, and it does not like to be hurried." } },
      choices = {
        { text = "Then should they stop digging?", next = "xstop" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xstop = {
      lines = { { id = "xst_default", text = "I do not tell them to stop, because they would not hear me. I tell you instead, and you may carry it or not, as you choose." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    xwhat = {
      lines = { { id = "xwa_default", text = "A watcher, set in place, and that is all you need to know. A name is a small thing to give, and I have given it, so do not ask for more." } },
      choices = {
        { text = "Answers should be given freely, to all who ask.", next = "BACK", reply = "A poor guardian you would make, and an honest friend.", fx = { align = { order = -1 } } },
        { text = "A guardian keeps its silence. I respect that.", next = "BACK", reply = "You see the shape of things, small one. That is rare.", fx = { align = { order = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xdwarf = {
      lines = { { id = "xdw_default", text = "And the stone remembers your people more kindly than you think. Dig carefully, child of the mountain, for not everything beneath you wishes to be found." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
  
    yweary = {
      lines = {
        { id = "yaman_yweary_d", text = "Weariness is a thing of flesh. Stone does not tire; it only settles. But I have watched many small ones come and go, and I confess I remember some of them more fondly than stone should." },
      },
      choices = {
        { text = "Who do you remember?", next = "ywho" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    ywho = {
      lines = {
        { id = "yaman_ywho_d", text = "A dwarf child who came here long ago, before your harbour was built, and sat beside me for a whole day without asking anything. Then she went home. I have wondered since whether she was the wisest of all of them." },
        { id = "yaman_ywho_v0", when = { race = "Dwarf" }, text = "A child of your own people, long ago, who sat beside me a whole day and asked nothing. You have her look about you, small one, though that is likely only the stone in your blood." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    yothers = {
      lines = {
        { id = "yaman_yothers_d", text = "Many. Treasure hunters, scholars of the League, a Dark Iron once who came by night with a lantern and a rope. I let them all pass, and I told none of them anything. Only the Dark Iron I sent away, for his intent was not knowledge." },
      },
      choices = {
        { text = "Should you have stopped him for good?", next = "ystop" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ystop = {
      lines = {
        { id = "yaman_ystop_d", text = "Perhaps. A watcher may turn away, but he may not strike, or so I was made. Some guardians are made otherwise, and I have wondered if they are the wiser. You choose, small one, for you have the hands I lack." },
      },
      choices = {
        { text = "A guardian should strike when the danger is plain.", next = "BACK", reply = "Harder than I am, then. Perhaps the world needs both kinds of watcher.", fx = { align = { order = 1 } } },
        { text = "Turning him away was enough. You kept your purpose.", next = "BACK", reply = "So I have told myself, for a long time. It is good to hear it from another.", fx = { align = { order = -1 } } },
      },
    },
  },
  topics = {
    titans = { { id = "yaman_tp_titans", text = "The makers are not names for your tongue, small one. Leave them where they are." } },
    stone = { { id = "yaman_tp_stone", text = "Stone remembers everything that has ever pressed upon it. That is why it is heavy." } },

    explorers_league = { { id = "xtp_league", text = "Eager diggers with lamps and maps. They seek what their own stone has not told them." } },
    wetlands = { { id = "xtp_wet", text = "The waters rose here long ago, and they will fall again. The stone does not mind." } },
    _none = { { id = "xtp_none", text = "The stones have not spoken of that, small one." } },
  },
}

-- Menethil Guard
P:NPC {
  key = "road_menethil_guard", id = TODO_NPC("Menethil Guard"), name = "Menethil Guard",
  role = "guard", tier = "service",
  impression = {
    first = "A coil of dock rope hangs beside the sword.",
    third = "{name} spoke with Menethil Guard.",
  },
  greetings = {
    { id = "g_first", text = "Wait till the gangplank's down before you start running." },
    { id = "g_back", when = { metBefore = true }, text = "Back this way again? Keep your eyes open." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Wait till the gangplank's down before you start running. Menethil harbour is deeper than it looks." },
        { id = "h_return", when = { metBefore = true }, narr = "A coil of dock rope hangs beside the sword.", text = "Back this way again? Keep your eyes open." },
      },
      again = { { id = "h_again", text = "I can spare a moment." }, { id = "h_more", text = "Keep to this side where I can see you." } },
      choices = {
        { text = "Do many fall in?", next = "detail" },
        { text = "How do you recognise the ships in fog?", next = "place" },
        { text = "I'll be on my way.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Just enough to keep this rope wet. Plate armour gives a man some very odd ideas about how well he swims." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Each captain rings the bell a little differently. One of them rings till every dog in town joins in." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "I'll be on my way.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "You'll have to ask somebody off duty." } } },
}
