-- The loch's edges: the Deepwaters on the western bank, and Mountaineer Pebblebitty at the Searing Gorge gate in the Valley of Kings. Voice: bibles/loch_edges.md
local P = RPGDialogueAPI:Pack("rpgd.lochmodan")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Warg Deepwater: fishing trainer on the western bank.
P:NPC {
  key = "lm_warg", id = TODO_NPC("Warg Deepwater"), name = "Warg Deepwater",
  bible = "bibles/loch_edges.md", role = "trainer", tier = "service",
  communities = { "thelsamar" }, temper = { "calm", "dry" }, values = { "patient", "practical" },
  notices = { "craft", "class" },

  impression = {
    first = "He measures time in bites rather than hours.",
    third = "{name} met Warg Deepwater, who teaches fishing on the western shore of Loch Modan.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, my best pupil. Sit ye down, for the perch are risin' an' I've kept yer old spot on the jetty." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Fish where ye like, so long as it's well down the shore from me." },
    { id = "g_default", text = "Shh, friend, for they're bitin'. I'm Warg Deepwater, an' if ye've come tae learn fishin', sit down an' be quiet, for that's the first lesson." },
    { id = "g_back", when = { metBefore = true }, text = "Back again. Sit, then, an' tell me what ye caught, an' I'll tell ye what ye did wrong." },
    { id = "g_dawn", when = { timeOfDay = "dawn" }, text = "Mornin'. Best hour on the loch, this, before the wind comes up an' the mountaineers start shoutin' on the road." },
  },

  notice = {
    { id = "n_fisher", cat = "craft", when = { profession = "Fishing" },
      text = "Ye've a fisher's squint, an' a line burn on yer thumb. Good; that means ye've had somethin' worth pullin'." },
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "I'll wager a hunter thinks fishin' is huntin' wi' a string. It isnae, for here the patience is the whole o' it." },
  },

  start = "hello",
  nodes = {
    w2_lost = {
      lines = {
        { id = "w2_lost_l0", text = "A loch trout the size o' a pony, twenty years past, just off the point by the island. I had her on the line half the night, an' at dawn she simply swam away wi' my hook, my line an' most o' my pride." },
      },
      choices = {
        { text = "Twenty years? Is she still out there?", next = "w2_lost_still" },
        { text = "Every fisher has a story like that.", next = "BACK" },
      },
    },
    w2_lost_still = {
      lines = {
        { id = "w2_lost_still_l0", text = "Khara says she'd be long dead. I say I've seen a fin out by the island on still mornings that nothin' else in the loch could be. One day she'll bite again, an' I'll be ready." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I teach fishin' here on the bank, an' my sister Khara sells the tackle, so between us there's no excuse for anyone tae go hungry on the loch. The water's deep an' cold an' full o' good eatin', if ye've the patience." },
        { id = "h_rain", when = { timeOfDay = "night" },
          text = "Night fishin', is it? The big ones come up when the light goes, but so does the cold, so I hope ye've brought a cloak." },
      },
      again = {
        { id = "h_again", text = "Keep yer voice down, mind. What is it?" },
        { id = "h_again2", text = "Quiet-like, if ye please. The fish have ears, whatever the scholars in Ironforge say, an' I've caught more fish than they have." },
      },
      choices = {
        { text = "A fisher should throw the small ones back, by rights.", next = "BACK", reply = "Aye, an' that's why there's still fish in this loch for yer grandbairns tae catch.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "If it bites my hook, it's mine, whatever its size.", next = "BACK", reply = "Then ye'll empty the shallows in a season an' sit here wonderin' where the perch went.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "I'd like to learn.", next = "BUSINESS" },
        { text = "What's in the loch?", next = "loch" },
        { text = "What's the secret to fishing?", next = "secret" },
        { text = "Tell me about Khara.", next = "khara" },
        { text = "What's the best bait in the loch?", next = "wd_bait" },
        { text = "Khara runs the shop, then, and not you?", next = "wd_shop" },
        { text = "What's the biggest fish you've ever lost?", next = "w2_lost" },
        { text = "Good day, Warg.", next = "END" },
      },
    },
    wd_bait = {
      lines = {
        { id = "wd_bait_1", text = "Worms from the mud by the dam, an' I'll no' say more than that. The trout in the loch are fussy beasts, an' they'll turn their noses up at anythin' that's no' wriggled its last within the hour." },
      },
      choices = {
        { text = "Fresh worms for fussy trout. Got it.", next = "BACK", reply = "Aye, an' dinnae let them dry out, or the trout'll laugh at ye." },
        { text = "I fish. What else works?", next = "wd_trout", when = { profession = "Fishing" } },
        { text = "Worms from the dam. I'll dig some.", next = "BACK" },
      },
    },
    wd_trout = {
      lines = {
        { id = "wd_trout_1", text = "Cheese, if ye can believe it, a wee pellet o' it, for the fish here have been eatin' scraps off the dam for years. Hinderweir's workers throw their lunch crusts in the water, an' the trout have learned tae wait for them." },
      },
      choices = {
        { text = "Cheese-fed trout. That's a new one.", next = "wd_cheese" },
        { text = "I'll try cheese, then.", next = "BACK" },
      },
    },
    wd_cheese = {
      lines = {
        { id = "wd_cheese_1", text = "Aye, an' they're the fattest trout in Khaz Modan because of it. Dinnae tell Khara I told ye, for she'd sell cheese at the counter an' charge ye double for the privilege." },
      },
      choices = {
        { text = "Your secret's safe with me.", next = "BACK", fx = { affinity = 1 } },
        { text = "She'd be right to charge for it. Something else.", next = "BACK" },
      },
    },
    wd_shop = {
      lines = {
        { id = "wd_shop_1", text = "She says I'd give the stock away, an' she's no' wrong. I'd rather sit on the dock wi' a line than count coin, an' Khara would rather count coin than sit anywhere, so it works out." },
      },
      choices = {
        { text = "She seems to like counting.", next = "wd_khara" },
        { text = "Fishing beats counting any day.", next = "wd_khara", reply = "Ye've the right idea, friend." },
      },
    },
    wd_khara = {
      lines = {
        { id = "wd_khara_1", text = "She loves it, an' she's good at it, an' she's kept us both in boots for years. I bring the fish an' the stories, an' she turns them intae silver, an' that's the Deepwater family business." },
      },
      choices = {
        { text = "A good partnership.", next = "wd_partner" },
        { text = "I had something else on my mind, Warg.", next = "BACK" },
      },
    },
    wd_partner = {
      lines = {
        { id = "wd_partner_1", text = "The best, though she'd no' admit it either. Ask her about the time I fell in the loch wi' a whole crate o' hooks, an' she'll tell ye it was the worst day o' her life, an' then she'll laugh." },
      },
      choices = {
        { text = "I'll ask her about it.", next = "BACK" },
        { text = "I'll leave that story alone. Something else.", next = "BACK" },
      },
    },
    loch = {
      lines = {
        { id = "lo_default", text = "Trout an' perch near the shore, an' bigger things further out, where it's deep enough that nobody's ever found the bottom. The dam made the loch, an' the loch filled the valley, an' what lives down there now was here before either." },
      },
      choices = {
        { text = "What lives at the bottom?", next = "loch_deep" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    loch_deep = {
      lines = {
        { id = "ld_default", text = "Old houses, they say, an' a road, from before the valley was flooded. I've pulled up a door hinge once, rusted through, an' I hung it over my hearth, for I couldnae bring myself tae throw it back." },
      },
      choices = {
        { text = "Leave the drowned houses in peace.", next = "BACK", reply = "Aye, that's my thinkin', an' I hung the hinge over my hearth as a kind o' apology. Whoever lived down there deserves tae sleep.", fx = { align = { light = 1 } } },
        { text = "Dive down and see what's left.", next = "BACK", reply = "Dive? In that cold? Ye'd come up blue an' wi' nothin' but weed. Go on, though, an' tell me what's down there if ye find it.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK", fx = { learn = { "stonewrought_dam" } } },
      },
    },
    secret = {
      lines = {
        { id = "se_default", text = "There's no secret, only sittin' still longer than ye think ye can, an' then a wee bit longer. Most folk quit just before the fish decides tae trust them." },
      },
      choices = {
        { text = "Patience wins in the end.", next = "BACK", reply = "Ye've the makin's o' a proper fisher for knowin' it. Sit down an' I'll show ye how long a wee bit longer is.", fx = { align = { order = 1 }, trait = { patient = 1 } } },
        { text = "I'd rather try a new spot every hour.", next = "BACK", reply = "Every hour? Ye'll spend more time walkin' than fishin', an' the fish will laugh at ye from every spot ye leave.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    khara = {
      lines = {
        { id = "kh_default", text = "My sister, an' the busy one o' the two of us. She sells the hooks an' the lures an' the fish food, an' runs about all day while I sit, an' she says it's no' fair, an' she's right." },
      },
      choices = {
        { text = "Why don't you help her?", next = "khara_help" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    khara_help = {
      lines = {
        { id = "kh2_default", key = true, text = "I tried, once, an' I sold a lure for half what she paid for it. She's banned me from the counter ever since, an' I cannae say I'm sorry." },
      },
      choices = {
        { text = "Everyone should stick to what they're good at.", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I was born on this bank, an' I mean tae die on it, wi' a rod in my hand if I've any say." } },
    advice = { { id = "tp_ad", text = "Sit still. Most things in life go better if ye sit still a moment first." } },
    _none = { { id = "tp_none", text = "I couldnae say, friend. Ask me about fish." } },
  },
}

-- Khara Deepwater: fishing supplies on the western bank.
P:NPC {
  key = "lm_khara", id = TODO_NPC("Khara Deepwater"), name = "Khara Deepwater",
  bible = "bibles/loch_edges.md", role = "vendor", tier = "service",
  communities = { "thelsamar" }, temper = { "brisk", "warm" }, values = { "practical", "friendly" },
  notices = { "craft" },

  impression = {
    first = "She is cheerful about every chore except her brother's idea of work.",
    third = "{name} met Khara Deepwater, who sells fishing supplies on the shore of Loch Modan.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "There's my favourite customer! I've a tin o' the bright lures put by, an' Warg's no' allowed tae see them." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. Pay for the bait this time before ye go wanderin' off down the shore wi' it." },
    { id = "g_default", text = "I'm Khara Deepwater, an' I sell fishin' supplies, but I've a lot o' chores today, so what can I get ye?" },
    { id = "g_back", when = { metBefore = true }, text = "Back again! Lost another lure tae the big one, have ye? Everyone does." },
    { id = "g_clip", when = { questActive = TODO_QUEST("Silver of the Waves") }, text = "Ye've somethin' in yer hand that's glintin' like a fish scale, an' I'd know that glint anywhere." },
  },

  notice = {
    { id = "n_fisher", cat = "craft", when = { profession = "Fishing" },
      text = "A fisher! Then ye'll be wantin' lures, an' I've some new ones that the perch cannae resist." },
  },

  start = "hello",
  nodes = {
    w2_bank = {
      lines = {
        { id = "w2_bank_l0", text = "Nobody worth havin' tae supper, if ye ask Warg, but there's the farmhands at the Ironband dig road, an' old travellers campin' by the water. Most nights it's just us an' the frogs." },
      },
      choices = {
        { text = "Do you ever wish you lived in Thelsamar?", next = "w2_bank_town" },
        { text = "Peace and frogs sounds pleasant.", next = "BACK" },
      },
    },
    w2_bank_town = {
      lines = {
        { id = "w2_bank_town_l0", text = "Every market day. Then I walk intae town an' hear the noise, an' Vidra's shoutin' in the inn kitchen, an' I'm glad tae come back tae the frogs. They dinnae ask me for credit." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I sell hooks, lines, lures an' fish food, an' a recipe or two for when ye've caught somethin' worth cookin'. My brother Warg teaches, I sell, an' between us the loch's kept fed." },
        { id = "h_clip", tags = { "news" }, when = { questActive = TODO_QUEST("Silver of the Waves") },
          text = "Is that my hair clip? It is, wi' my letters on it an' all! I lost it off the boat last spring an' I'd given up hope." },
        { id = "h_clip_done", when = { questDone = TODO_QUEST("Silver of the Waves") },
          text = "See? It's shinin' again, just like I said it would. Every time I put it in, I think o' ye divin' about at the bottom o' the loch." },
      },
      again = {
        { id = "h_again", text = "I've nets tae mend an' a delivery comin', so be quick." },
        { id = "h_again2", text = "Quick-like, for there's a crate o' worms that won't sort itself." },
      },
      choices = {
        { text = "I'd sooner pay full price than cheat a busy shopkeeper.", next = "BACK", reply = "Bless ye for that, for I've a long list o' chores an' nae time tae count twice.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "If you miscount the change, that's your loss, not mine.", next = "BACK", reply = "Is it now? Then I'll count it twice for ye, an' slowly, while ye stand there.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Is there a fish in the loch nobody's ever caught?", next = "dw_brass" },
        { text = "Let me see your stock.", next = "BUSINESS" },
        { text = "How did you lose your hair clip?", next = "clip", when = { any = { { questActive = TODO_QUEST("Silver of the Waves") }, { questDone = TODO_QUEST("Silver of the Waves") } } } },
        { text = "What sells best?", next = "sells" },
        { text = "Warg says you banned him from the counter.", next = "warg", when = { heardLine = "lm_warg.kh2_default" } },
        { text = "What's a busy day for you?", next = "chores" },
        { text = "What do the townsfolk buy from you?", next = "kd_buy" },
        { text = "Do you fish yourself?", next = "kd_fish" },
        { text = "Who else lives along the western bank?", next = "w2_bank" },
        { text = "Good day, Khara.", next = "END" },
      },
    },
    dw_brass = {
      lines = {
        { id = "dw_brass_l1", narr = "Her eyes light up, and she leans across the counter.", text = "Old Brassjaw! He's a mudfish near as long as a pony, wi' a lip full o' hooks from every fisher who's ever tried for him. My grandda swore he had him once, right up tae the side o' the boat, an' then the line snapped an' Grandda went in after it." },
      },
      choices = {
        { text = "Have you ever seen him yourself?", next = "dw_br_seen" },
        { text = "What bait would you use for him?", next = "dw_br_bait" },
        { text = "I'd catch him fair, with a rod and patience.", next = "dw_br_fair", fx = { align = { honor = 1 } } },
        { text = "A bit of blasting powder would bring him up quick.", next = "dw_br_blast", fx = { align = { honor = -1 } } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    dw_br_seen = {
      lines = { { id = "dw_br_seen_l1", text = "Once, early in the mornin', when the mist was still on the water. Somethin' big rolled out by the islands an' went back down, an' the whole boat rocked. Warg says it was a log, but logs dinnae have whiskers." } },
      choices = {
        { text = "I believe you, Khara.", next = "BACK", reply = "Then ye're a better soul than my brother.", fx = { affinity = 1 } },
        { text = "I'd like to ask something else.", next = "BACK" },
      },
    },
    dw_br_bait = {
      lines = { { id = "dw_br_bait_l1", text = "No' worms, for he's eaten a thousand o' them an' laughed at every one. I'd try a whole trout on a steel line, an' I'd tie myself tae the boat first." } },
      choices = {
        { text = "Sound advice. Especially the tying.", next = "BACK", reply = "Learned from Grandda, that one, an' the hard way.", fx = { affinity = 1 } },
        { text = "Let's talk about other things.", next = "BACK" },
      },
    },
    dw_br_fair = {
      lines = { { id = "dw_br_fair_l1", text = "That's the proper way, an' the only way that counts at the inn. Catch him fair an' bring me the hook out o' his lip, an' I'll stand ye a drink every night for a month." } },
      choices = {
        { text = "I'll hold you to that.", next = "BACK", reply = "Ye'll no' need tae, for I'll be too busy braggin' about ye.", fx = { affinity = 1 } },
        { text = "Something else, then.", next = "BACK" },
      },
    },
    dw_br_blast = {
      lines = { { id = "dw_br_blast_l1", narr = "She laughs, then stops laughing rather quickly.", text = "Ye'd no' be the first tae think o' it, nor the first the Mountaineers hauled off the shore by the ear. Blast the loch an' ye'll kill every fish in it for a mile, an' then I'll have nothin' tae sell but worms." } },
      choices = {
        { text = "Fine. No blasting powder.", next = "BACK", reply = "Good, an' I'll be watchin' yer pockets all the same.", fx = { affinity = 1 } },
        { text = "Another question.", next = "BACK" },
      },
    },
    kd_buy = {
      lines = {
        { id = "kd_buy_1", text = "Hooks, line, bait an' a great deal o' advice they didnae ask for. The mountaineers fish off the dam on their days off, an' the Farstriders come down for the big trout, an' every one o' them thinks he kens better than me." },
      },
      choices = {
        { text = "Do they?", next = "kd_better" },
        { text = "Advice is free, I hope.", next = "BACK", reply = "Advice is free, but listenin' tae it costs ye." },
      },
    },
    kd_better = {
      lines = {
        { id = "kd_better_1", text = "Never, though Warg sometimes does, an' I'd no' tell him that for all the trout in the loch. He's a terrible shopkeeper an' the best fisher in the valley, an' it's a crime that the two dinnae go together." },
      },
      choices = {
        { text = "You're proud of your brother.", next = "kd_proud" },
        { text = "A shopkeeper and a fisher. Something else.", next = "BACK" },
      },
    },
    kd_proud = {
      lines = {
        { id = "kd_proud_1", text = "I am, an' if ye tell him, I'll deny it. Our da fished this loch before us, an' Warg's the only one who ever matched him, so I keep the counter an' let him keep the dock." },
      },
      choices = {
        { text = "I won't tell him.", next = "BACK", fx = { affinity = 1 } },
        { text = "Family keeps the shop going. Something else.", next = "BACK" },
      },
    },
    kd_fish = {
      lines = {
        { id = "kd_fish_1", text = "When I've the time, which is never, so I fish on the day after the market, an' I catch more than Warg on those days, which he blames on luck. The trick is patience, an' I've got that for fish if no' for people." },
      },
      choices = {
        { text = "Patience for fish and not people. Fair.", next = "BACK", reply = "Fair, an' honest. Fish dinnae haggle." },
        { text = "I'm a fisher. Where should I cast?", next = "kd_people", when = { profession = "Fishing" } },
      },
    },
    kd_people = {
      lines = {
        { id = "kd_people_1", text = "The north shore by the Farstrider Lodge, in the mornin', when the mist's still on the water an' the trout are hungry. Dinnae cast near the dam, mind, for the workers throw scraps an' the fish are lazy there." },
      },
      choices = {
        { text = "The north shore in the morning. Thanks.", next = "BACK" },
        { text = "Lazy fish by the dam. Something else.", next = "BACK" },
      },
    },
    clip = {
      lines = {
        { id = "cl_default", text = "Out on the boat, reachin' for a line I'd tangled, an' the clip slipped right out an' down intae the deep. It was my mother's, an' I cried like a bairn, though I'll deny it if Warg asks." },
      },
      choices = {
        { text = "Some things are worth diving for.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    sells = {
      lines = {
        { id = "sl_default", text = "Bright lures tae the young ones, who think fish care about shine, an' plain hooks tae the old ones, who know better. I sell the shiny ones at a better margin, an' I've no shame about it." },
      },
      choices = {
        { text = "Then tell the young ones the truth.", next = "BACK", reply = "The truth? An' lose half my shiny sales? I'll tell them when they're old enough tae appreciate it.", fx = { align = { honor = 1 } } },
        { text = "They'll learn. That's business.", next = "BACK", reply = "Aye, they will, an' they'll come back for plain hooks when they do. I've sold the same lad three shiny lures this month an' he's caught nothin' on any of them.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    warg = {
      lines = {
        { id = "wg_default", text = "He did, did he? Half price on my best lure, an' he was so pleased wi' himself he bought the fella a drink. I love him dearly, but he'll never touch my till again." },
      },
      choices = {
        { text = "Family and money don't mix.", next = "BACK", reply = "They dinnae, an' I married one who proves it every week. I'd no' trade him, mind, but I'll keep the till.", fx = { align = { order = 1 } } },
        { text = "Let him try again. Everyone deserves a chance.", next = "BACK", reply = "Again? He's had three chances this year! I'll give him a fourth, but only because I love the daft man.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    chores = {
      lines = {
        { id = "ch_default", text = "I'm up before Warg, which isnae hard, an' then there's nets tae mend, worms tae dig, tackle tae count, an' then the Stoutlager wants fish for supper. Somewhere in there I try tae eat." },
      },
      choices = {
        { text = "Who wants the fish at the Stoutlager?", next = "chores_inn" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    chores_inn = {
      lines = {
        { id = "ci_default", text = "Innkeeper Hearthstove, though Vidra the cook would rather sell ye sausages than fish, an' says so tae anyone in earshot. I bring the fish anyway, an' the mountaineers eat every scrap." },
      },
      choices = {
        { text = "Fish over sausage, any day.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "The Deepwaters have fished this bank since before the dam was finished. Warg an' I are the last o' us here." } },
    advice = { { id = "tp_ad", text = "Mend yer nets before ye need them, an' never lend a lure tae a brother." } },
    _none = { { id = "tp_none", text = "No time tae think about that, friend. Ask me somethin' wi' fins." } },
  },
}

-- Mountaineer Pebblebitty: guards the gate of Stonewrought Pass into Searing Gorge.
P:NPC {
  key = "lm_pebblebitty", id = TODO_NPC("Mountaineer Pebblebitty"), name = "Mountaineer Pebblebitty",
  bible = "bibles/loch_edges.md", role = "soldier", tier = "quest",
  communities = { "thelsamar" }, temper = { "stern", "sharp" }, values = { "dutiful", "stubborn", "brave" },
  notices = { "race", "level", "class" },

  impression = {
    first = "She is stubborn as granite and still sore about losing her axe.",
    third = "{name} met Mountaineer Pebblebitty, who guards the sealed gate between Loch Modan and the Searing Gorge.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ach, it's you, an' I'm glad tae see ye, though the answer's still no about the gate. Sit a while, if ye like." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. The answer's still no, an' it'll still be no tomorrow, so save yer breath an' yer boots." },
    { id = "g_default", text = "Before ye ask, the answer's no. I will NOT open that gate, so save yer breath for the walk round." },
    { id = "g_back", when = { metBefore = true }, text = "Back at my post, an' I can see the question in yer face from here. It's still no." },
    { id = "g_away", when = { away = 14 }, text = "Ye've been gone {away}, an' ye've come back tae ask about the gate again, I suppose. My answer hasnae moved, an' neither have I." },
    { id = "g_horn", when = { questActive = TODO_QUEST("The Horn of the Beast") }, text = "Is that a horn ye're carryin'? Wait, let me see it, for there's somethin' stuck in it I'd know anywhere." },
    { id = "g_key", when = { questDone = TODO_QUEST("At Last!") }, text = "So Curator Thorius gave ye a key, did he? Then ye can open that gate yerself, an' I'll still no' do it for ye." },
  },

  notice = {
    { id = "n_low", cat = "level", when = { maxLevel = 40 },
      text = "Ye're no' ready for the Gorge, an' I'd say that even if the gate were open. Come back when ye've a few more years on ye." },
    { id = "n_rogue", cat = "class", when = { class = "ROGUE" },
      text = "An' don't think about pickin' that lock either, for it's dwarven work an' it'll still be laughin' at ye come midwinter." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I'm Mountaineer Pebblebitty, an' my orders are tae keep this gate shut, for beyond it lies the Searing Gorge an' every Dark Iron who'd like tae walk intae Loch Modan. If I let one o' ye through, I'll have tae let ye all through, an' then where would we be?" },
        { id = "h_horn", tags = { "news" }, when = { questActive = TODO_QUEST("The Horn of the Beast") },
          text = "That's the horn o' Margol the Rager, an' that's MY axe head buried in it! I left it there when I ran, an' I've been waitin' for somebody daft enough tae go back for it." },
        { id = "h_proof", tags = { "news" }, when = { questActive = TODO_QUEST("Proof of Deed") },
          text = "Take my word tae Curator Thorius in Ironforge, at the Hall o' Explorers. He keeps the keys tae more doors than I'd like, an' he'll know what tae do." },
        { id = "h_after", when = { questDone = TODO_QUEST("Proof of Deed") },
          text = "Ye've been tae Ironforge an' back since I saw ye, by the dust on ye. I hope Thorius gave ye what ye came for, for he made me wait a month for mine." },
        { id = "h_dwarf", when = { race = "Dwarf" },
          text = "A dwarf! Then ye know an order's an order, an' ye'll no' be askin' me tae open it. Will ye?" },
        { id = "h_gnome", when = { race = "Gnome" },
          text = "A gnome, an' ye'll be lookin' at the hinges thinkin' ye could have it off in a minute. Ye could, an' I'd have ye off the cliff in less." },
      },
      again = {
        { id = "h_again", text = "If it's the gate, I'll hear the question an' say no just the same. Anythin' else, I'll hear out." },
        { id = "h_again2", text = "Anythin' but the gate, friend; that's no' a subject I'll be discussin'." },
        { id = "h_again3", text = "I've all day, for I'm no' goin' anywhere, an' neither's that gate." },
      },
      choices = {
        { text = "Please open the gate.", next = "gate" },
        { text = "Then how do I reach the Searing Gorge?", next = "route" },
        { text = "What's beyond the gate?", next = "gorge" },
        { text = "Have you ever crossed axes with an ogre, Pebblebitty?", next = "margol" },
        { text = "I'm invulnerable. The Gorge can't hurt me.", next = "boast" },
        { text = "I've brought you Margol's horn.", next = "horn", when = { questActive = TODO_QUEST("The Horn of the Beast") } },
        { text = "Fine. I'll leave you to it.", next = "END" },
      },
    },

    gate = {
      lines = {
        { id = "gt_default", key = true, text = "I will NOT open that gate! Ye can ask me in Common, Dwarvish or Thalassian, an' the answer's the same in all three." },
        { id = "gt_again", when = { heardLine = "lm_pebblebitty.gt_default" },
          text = "Did ye think the answer would change if ye asked again? I've stood here longer than ye've been askin', an' I'll stand here longer still." },
      },
      choices = {
        { text = "It's only one gate. Surely you can bend a little?", next = "gate_why" },
        { text = "What if I said the king sent me?", next = "gate_king" },
        { text = "Can we turn to something else, then?", next = "BACK" },
      },
    },
    gate_why = {
      lines = {
        { id = "gw_default", text = "One gate's all it takes, lad. Let one person through an' the gate's open, an' an open gate goes both ways. The Dark Irons have been tryin' tae come up the pass since before ye were born, an' this door's the only reason they've no' managed it." },
      },
      choices = {
        { text = "Orders are orders. You're right to hold.", next = "BACK", reply = "Aye, they are, an' I'm glad someone understands. Most folk think I'm just bein' stubborn.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "A rule with no exceptions is a foolish rule.", next = "BACK", reply = "Maybe it is, but it's kept the Dark Irons out o' Loch Modan since before ye were born. I'll keep my foolish rule.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    gate_king = {
      lines = {
        { id = "gk_default", text = "Then I'd say the king can come an' tell me himself, an' bring a letter wi' his seal, an' I'd still check the seal twice. Don't push it, friend, or ye'll see how far the drop is from this ledge." },
      },
      choices = {
        { text = "Fair enough. I'll stop pushing.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    route = {
      lines = {
        { id = "rt_default", text = "The long way, through the Badlands, an' up from the south. It's a hard walk, an' ye'll curse me every step o' it, but ye'll arrive wi' all yer limbs, which is more than I'd promise if ye went through here." },
      },
      choices = {
        { text = "Is there no key to this gate?", next = "route_key" },
        { text = "I'll take the long way.", next = "BACK", fx = { trait = { patient = 1 } } },
      },
    },
    sa_thorius = {
      lines = {
        { id = "sa_thorius_a", text = "He'll read my proof, grumble that I lost a good axe, an' hand ye the key tae this gate. Thorius is a stickler, but once a deed's done he keeps his word." },
      },
      choices = { { text = "Then I'll go and see him.", next = "BACK" } },
    },
    route_key = {
      lines = {
        { id = "rk_default", text = "There's a key, aye, an' Curator Thorius keeps it in Ironforge, an' he doesnae hand it out tae anyone who asks. Do somethin' worth tellin' him about first, an' then we'll see." },
        { id = "rk_done", when = { questDone = TODO_QUEST("At Last!") },
          text = "Ye've got one, so stop askin' me about it. Open the gate yerself, an' close it behind ye, or I'll be after ye." },
      },
      choices = {
        { text = "What would be worth telling him?", next = "margol" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    gorge = {
      lines = {
        { id = "gg_default", text = "That's the Searing Gorge, an' it's well named. Fire from the ground, Dark Iron slavers in the Cauldron, an' things in the rocks that I've no names for an' don't want any." },
      },
      choices = {
        { text = "Dark Iron slavers?", next = "gorge_slaves" },
        { text = "Has anyone friendly ever lived there?", next = "gorge_friends" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    gorge_slaves = {
      lines = {
        { id = "gs_default", text = "They take what workers they can catch an' work them in the Cauldron till they drop. Some say there are Dark Irons in the Gorge who've turned against their own, but I'll believe in a kind Dark Iron when one knocks on this gate an' says please." },
      },
      choices = {
        { text = "Even Dark Irons can change their ways.", next = "BACK", reply = "Maybe some can, an' I'd like tae believe it. But I'll no' bet the valley on it, no' wi' this gate.", fx = { align = { light = 1 }, learn = { "dark_iron" } } },
        { text = "A Dark Iron is a Dark Iron. Keep it shut.", next = "BACK", reply = "Shut it is, an' that's what the gate's for. Barred, an' my axe on it.", fx = { align = { light = -1 }, learn = { "dark_iron" } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    gorge_friends = {
      lines = {
        { id = "gf_default", text = "Long ago, maybe, before the Firelord's fire came up out o' the mountain an' burned it all. Now there's only those that cannae leave an' those too stubborn tae, an' I'm no' sure which is worse." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK", fx = { learn = { "blackrock_depths" } } },
      },
    },

    margol = {
      lines = {
        { id = "mg_default", text = "Margol the Rager, a great brute of an ogre who lives down in the south-east o' the Gorge. I went in after him, an' I put my axe intae his horn, an' it stuck, an' I came back out without it, an' that's the whole o' the story." },
      },
      choices = {
        { text = "You fought an ogre alone?", next = "margol_alone" },
        { text = "Do you want your axe back?", next = "margol_axe" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    margol_alone = {
      lines = {
        { id = "ma_default", text = "Aye, an' I'd do it again, though maybe wi' a heavier axe. My sergeant called it the bravest daft thing he'd ever seen, an' then he put me on gate duty for a year so I couldnae do it twice." },
      },
      choices = {
        { text = "Brave is never daft.", next = "BACK", reply = "Is it no'? Ye'd make a fine sergeant, an' I'd follow ye anywhere. Brave an' daft both, that's me.", fx = { align = { order = -1 }, affinity = 1 } },
        { text = "Your sergeant was right to rein you in.", next = "BACK", reply = "Aye, he was, though I'll no' admit it tae his face. I wanted tae go straight back intae the Gorge after him alone, an' I'd be in it now, in bits.", fx = { align = { order = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    margol_axe = {
      lines = {
        { id = "mx_default", text = "The axe I can do without, but I'd like that horn, for then everybody who laughed would know I hit him. Bring me Margol's horn, an' I'll put in a word wi' Curator Thorius that might be worth more than ye'd think." },
      },
      choices = {
        { text = "I'll bring you that horn.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    horn = {
      lines = {
        { id = "hn_default", text = "Ha! Look at that, my axe head still in it, rusted solid! Ye killed the brute, didn't ye, an' ye brought this back tae a stranger at a gate. I'll write ye a proof o' the deed, an' ye take it tae Curator Thorius in Ironforge." },
      },
      choices = {
        { text = "Keep the axe head. You earned it first.", next = "BACK", reply = "I will, then, an' I'll hang it over this gate for the sergeant tae see. Thank ye, truly.", fx = { affinity = 2, align = { honor = 1 } } },
        { text = "I did the killing. The horn's my trophy.", next = "BACK", reply = "Yer trophy, aye, an' ye earned it fair. I'll only ask ye tae tell folk where the axe head came from.", fx = { align = { honor = -1 } } },
        { text = "What will Thorius do?", next = "sa_thorius" },
      },
    },

    boast = {
      lines = {
        { id = "bs_default", text = "No one is invulnerable, friend, an' the Gorge has buried better boasters than you. I've heard that line from three folk, an' I've seen two o' them carried back." },
      },
      choices = {
        { text = "And the third?", next = "boast_third" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    boast_third = {
      lines = {
        { id = "bt_default", text = "Never came back at all, so I suppose he might still be invulnerable somewhere down there. I wouldnae bet on it." },
      },
      choices = {
        { text = "Point taken.", next = "BACK", fx = { trait = { cautious = 1 } } },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "I know this gate, an' what's behind it, an' who's tried tae get through. That's enough for anyone." } },
    background = { { id = "tp_bg", text = "I'm a Thelsamar Mountaineer, an' the gate's been mine since I came back from the Gorge without my axe." } },
    advice = { { id = "tp_ad", text = "Go round through the Badlands. Ye'll get there slower, but ye'll get there." } },
    dark_iron = { { id = "tp_di", text = "The Dark Irons would come up this pass in a heartbeat if I let them, so I don't." } },
    _none = { { id = "tp_none", text = "I'm a gate guard, friend, no' a scholar. Ask me about the gate, an' I'll still say no." } },
  },
}
