-- Durotar folk the roster scan found missing, part one: the Den's Nartok (warlocks), Rwag (rogues) and
-- Hraug (demon grimoires), the Valley of Trials' Huklah (cloth and leather) and Rarc (armor and shields),
-- and Razor Hill's Magga (voucher keeper), Ophek (Gan'rul's messenger), Rawrk (bandages) and the wounded
-- Grunt Kor'ja on the south road. Voices: bibles/missed.md
local P = RPGDialogueAPI:Pack("rpgd.durotar")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Magga: Razor Hill; takes the gift vouchers some newcomers carry.
P:NPC {
  key = "magga", id = TODO_NPC("Magga"), name = "Magga", gender = "female",
  bible = "bibles/missed.md", role = "citizen", tier = "service",
  communities = { "razor_hill" }, temper = { "warm", "curious" }, values = { "welcome" },
  notices = { "pet" },
  impression = {
    first = "Magga stands in Razor Hill and greets newcomers as though each one were expected. A few of them arrive carrying a voucher with her name on it, and she keeps a basket of small, strange creatures for those few.",
    third = "{name} met Magga of Razor Hill, who greets newcomers and trades vouchers for small companions.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Hello, friend! It's always a joy when you come up the road. Sit a while!" },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Hello. Keep to the road, please." },
    { id = "g_default", text = "Hello, {class}! It's a pleasure to see a new face come up the road in one piece." },
    { id = "g_voucher", when = { questActive = TODO_QUEST("Welcome!") }, text = "Hello! Is that a voucher I see in your pack? Bring it here, because I've been keeping something for whoever carried it." },
    { id = "g_back", when = { metBefore = true }, text = "There you are again. Razor Hill's a little less dusty with you in it." },
  },
  notice = {
    { id = "n_pet", cat = "pet", when = { class = "HUNTER" },
      text = "A hunter! Please keep your beast clear of my basket, because the little ones in it frighten easily, and one of them bites back." },
  },
  start = "hello",
  nodes = {
    w2newcomer = {
      lines = { { id = "w2nw_default", text = "A Forsaken who came up the road carrying a little pot of Tirisfal soil with a sprout in it. He'd brought it all the way from Brill, he said, so that something of home would be alive in Durotar even if he wasn't." } },
      choices = {
        { text = "Did the sprout survive?", next = "w2newcomer2" },
        { text = "A plant? That's a strange thing to carry.", next = "BACK", reply = "Strange, yes, but he carried it like it was the last warm thing he owned." },
        { text = "I had something else on my mind, Magga.", next = "BACK" },
      },
    },
    w2newcomer2 = {
      lines = {
        { id = "w2nw2_scourge", when = { race = "Scourge" }, text = "It did, and it's taller than me now, there by Grosk's inn. You might know why he did it better than I ever could. He passes through every year, and he waters it, and he never stays the night." },
        { id = "w2nw2_default", text = "It did, and it's taller than me now, there by Grosk's inn. He passes through every year, waters it, and goes on without staying the night. I think it's the only thing in Durotar he talks to." },
      },
      choices = { { text = "That's a lovely thing.", next = "BACK" }, { text = "I would rather hear about something else.", next = "BACK" } },
    },
    mg_back = {
      lines = { { id = "mg_back_l", text = "Some do, older and taller and with scars they want to show me. One came back last month in armor from the Crossroads and told me I'd been the first orc to smile at him in Durotar, and I've been smiling ever since." } },
      choices = {
        { text = "And the ones who don't come back?", next = "mg_back2" },
        { text = "A smile can matter more than people think.", next = "BACK", reply = "It can, and I learned that from him, not the other way round." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    mg_back2 = {
      lines = { { id = "mg_back2_l", text = "I hope they've gone far, to the Barrens and Ashenvale and beyond. I don't ask Gar'Thok about the others, because he'd tell me, and some things I would rather not know." } },
      choices = {
        { text = "Then I'll come back and show you my scars.", next = "BACK", reply = "You'd better, {class}. I'll be right here with the basket.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else, Magga.", next = "BACK" },
      },
    },
    mg_inn = {
      lines = { { id = "mg_inn_l", text = "Lively after the patrols come in, and loud enough that you can hear it from the barracks. Grosk keeps the fire going and the stew warm, and the grunts argue about whose kill was bigger until he throws them out." } },
      choices = {
        { text = "Is it safe to sleep there?", next = "mg_inn2" },
        { text = "I could use a warm stew.", next = "BACK", reply = "Then go and see Grosk, and get there before the patrols come in and eat it all." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    mg_inn2 = {
      lines = { { id = "mg_inn2_l", text = "Safe as anywhere in Durotar, with the barracks next door and Gar'Thok's grunts drinking downstairs. Tell Grosk to make it your home, and you can come back to Razor Hill from wherever you wander." } },
      choices = {
        { text = "I'll speak with Grosk.", next = "BACK" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "I'm Magga. I welcome the ones who come up from the Valley of Trials, since the grunts are too busy to do it and Gar'Thok only knows how to give orders." } },
      again = {
        { id = "h_again", text = "Something more, {class}? Ask away; I've a kettle on, and nobody else to pour for until the next patrol." },
        { id = "h_again2", text = "Welcoming people is the whole of my day." },
      },
      choices = {
        { text = "Welcoming the recruits is good work.", next = "BACK", reply = "It is! They need a kind face after the valley.", fx = { align = { light = 1 } } },
        { text = "Recruits should be hardened, not welcomed.", next = "BACK", reply = "They'll be hardened soon enough. Move along.", fx = { align = { light = -1 } } },
        { text = "What's in the basket?", next = "basket" },
        { text = "What should a newcomer know about Razor Hill?", next = "town" },
        { text = "How long have you welcomed newcomers?", next = "ylong" },
        { text = "Where did the creatures come from?", next = "ycreatures" },
        { text = "What do you think of the young ones?", next = "yyoung" },
        { text = "I came through the Valley too.", next = "yorc", when = { race = "Orc" } },
        { text = "Do the recruits ever come back to see you?", next = "mg_back" },
        { text = "Grosk's inn seems a lively place.", next = "mg_inn" },
        { text = "Who's the strangest newcomer you ever welcomed?", next = "w2newcomer" },
        { text = "I'm glad of the welcome. Farewell.", next = "END" },
      },
    },
    basket = {
      lines = { { id = "b_default", text = "Small companions, and odd ones, from places I couldn't point to on a map. Some travellers arrive with a voucher that entitles them to choose one, and all I do is keep the creatures fed until the right hand comes along." } },
      choices = {
        { text = "Odd in what way?", next = "odd" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    odd = {
      lines = { { id = "o_default", text = "One is a fat little bear that's black and white like a painted shield, and it eats nothing but reeds. Another has more teeth than body and runs in circles until it falls over, and I won't tell you about the third, because it looks at me." } },
      choices = { { text = "I'd leave the third one be. Something else.", next = "BACK" } },
    },
    town = {
      lines = { { id = "t_default", text = "Sleep at Grosk's inn, and listen to Gar'Thok even when he shouts. Don't go east to Tiragarde Keep alone either, because the humans there are Proudmoore's leftovers and they've nowhere to run, which makes them fight harder." } },
      choices = { { text = "Good counsel. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    ylong = {
      lines = {
        { id = "yylong_d", text = "Since the first young ones came up from the Valley. Gar'Thok said somebody should, and he looked at me, and I didn't say no fast enough. I've never regretted it." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ycreatures = {
      lines = {
        { id = "yycreatures_d", text = "Some of them come from the goblins in Ratchet, and some from a strange old troll in Sen'jin who won't say where he found them. I ask no questions. They're small and they don't bite, mostly." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    yyoung = {
      lines = {
        { id = "yyyoung_d", text = "They're brave and loud and foolish, and some of them die too soon. I tell them to be careful, and they never listen. Some say we should send them out to fight young, to make them strong. Others say we should keep them home a little longer." },
      },
      choices = {
        { text = "Send them out. They learn by fighting.", next = "BACK", reply = "That is Gar'Thok's view. He was young once too.", fx = { align = { honor = -1 } } },
        { text = "Keep them home. Teach them first.", next = "BACK", reply = "I agree. Though they never listen to me.", fx = { align = { honor = 1 } } },
      },
    },
    yorc = {
      lines = {
        { id = "yyorc_v0", when = { race = "Orc" }, text = "You came up through the Valley yourself, I think. You have the look. Welcome home, and come back if you need a meal or a friendly face." },
        { id = "yyorc_d", text = "You came up through the Valley yourself, I think. You have the look. Welcome home, then, and come back if you need a meal or a friendly face." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },
  topics = {
    basket = { { id = "ytp_basket", text = "My basket holds the little ones. One of them bites, so I don't tell anyone which." } },
    gar_thok = { { id = "ytp_gar_thok", text = "Gar'Thok gives orders and I give welcomes. We each do the job we're good at." } },
    valley_of_trials = { { id = "ytp_valley_of_trials", text = "The Valley of Trials is where the young ones learn. I wish it taught them caution." } },
    background = { { id = "tp_bg", text = "I came to Durotar with the first wagons and I've been greeting the later ones ever since." } },
    _none = { { id = "tp_none", text = "Oh, I wouldn't know about that, {class}. Ask at the barracks, and smile when you do, because it confuses them." } },
  },
}

-- Grunt Kor'ja: wounded on the road just south of Razor Hill.
P:NPC {
  key = "grunt_korja", id = TODO_NPC("Grunt Kor'ja"), name = "Grunt Kor'ja", gender = "female",
  bible = "bibles/missed.md", role = "soldier", tier = "service",
  communities = { "razor_hill" }, temper = { "stubborn", "proud" }, values = { "duty", "honor" },
  notices = { "class" },
  impression = {
    first = "Grunt Kor'ja holds the road just south of Razor Hill with one arm bound against her side and blood dried down her leg. She took the wounds from Tiragarde's marines, and she plainly intends to go back for more.",
    third = "{name} met Grunt Kor'ja, wounded on the road south of Razor Hill and still at her post.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "You. Good. Stand with me a moment, friend. I'll tell you what Tai'jin won't." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Keep walking, and don't stare." },
    { id = "g_default", text = "Keep walking, {class}, and don't stare. I've had worse than this and so has the other side." },
    { id = "g_priest", when = { class = "PRIEST" }, text = "A priest, and not before time. I won't ask for it twice, but I wouldn't turn away your help either." },
    { id = "g_back", when = { metBefore = true }, text = "You again. I'm still standing, in case you came to check." },
  },
  notice = {
    { id = "n_healer", cat = "class", when = { class = { "SHAMAN", "DRUID" } },
      text = "You've a healer's look, but Tai'jin said she'd send one of her own, so I'll wait for that. A grunt takes her orders as they're given, even the kind ones." },
  },
  start = "hello",
  nodes = {
    w2keep = {
      lines = { { id = "w2kp_default", text = "Grey stone and blue banners on the coast, built by Proudmoore's men when they came to drive us out of Durotar and failed. The ones left behind never went home, and now they sit behind their walls and send patrols up my road to remind us they're there." } },
      choices = {
        { text = "How has Razor Hill not taken it yet?", next = "w2keep2" },
        { text = "They sound more stubborn than dangerous.", next = "BACK", reply = "Stubborn men with crossbows are dangerous enough, and these ones sit on my road." },
        { text = "I had something else on my mind, grunt.", next = "BACK" },
      },
    },
    w2keep2 = {
      lines = {
        { id = "w2kp2_warrior", when = { class = "WARRIOR" }, text = "Gar'Thok says the Warchief wants no war with Theramore over a pile of rocks. You carry an axe, so you'll understand how much I like that. But orders are orders, and I hold the road, and the marines come to me." },
        { id = "w2kp2_default", text = "Gar'Thok says the Warchief wants no war with Theramore over a pile of rocks, and orders are orders. So I hold the road, and the marines come to me, and that will have to do." },
      },
      choices = { { text = "Hold it well, then.", next = "BACK" }, { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    kj_road = {
      lines = { { id = "kj_road_l", text = "Quiet is when they come. The marines learned that the hard way, because I was waiting on the hill where they thought nobody would be, and four of them didn't see the morning." } },
      choices = {
        { text = "What else comes up this road?", next = "kj_road2" },
        { text = "You chose your position well.", next = "BACK", reply = "I did, and I'd choose it again. Nothing reaches Razor Hill from the south without passing that hill." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    kj_road2 = {
      lines = { { id = "kj_road2_l", text = "Razormane scouts from the south, and the odd cultist pretending to be a trader. Goblin carts too, bound for Ratchet, and they pay me no toll, which I've told Gar'Thok is a mistake." } },
      choices = {
        { text = "Every road should have its toll.", next = "BACK" },
        { text = "Let me take this another way, grunt.", next = "BACK" },
      },
    },
    kj_father = {
      lines = { { id = "kj_father_l", text = "He fought in the old Horde, and then he spent his last years behind the humans' walls. He never once bowed to a guard, and he never lived to see the Warchief break the camps open." } },
      choices = {
        { text = "He sounds like a fierce warrior.", next = "kj_father2" },
        { text = "So you fight to honor him.", next = "kj_father2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    kj_father2 = {
      lines = { { id = "kj_father2_l", text = "I fight because I'm a grunt, and because Durotar is mine to keep. But when I hold this road, I think about him holding his, and I don't step back one pace." } },
      choices = {
        { text = "A warrior holds the line no matter the cost.", next = "BACK", reply = "Lok'tar. You understand, then, even if Rawrk never will.", fx = { align = { honor = 1 } } },
        { text = "A dead grunt holds no road at all.", next = "BACK", reply = "Hm. Hard to argue with that. I'll go to the barracks when this watch ends, and not before.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK", fx = { learn = { "internment" } } },
      },
    },
    hello = {
      lines = {
        { id = "h_garm", when = { questActive = TODO_QUEST("Garments of Spirituality") },
          text = "Tai'jin sent you, then. Do what you came to do, priest, and be quick, because the humans won't wait politely while you pray over me." },
        { id = "h_default", text = "Grunt Kor'ja, Razor Hill. This is my stretch of road, and a few holes in me don't change whose it is." },
      },
      again = {
        { id = "h_again", text = "I'm watching the road, so make it short." },
        { id = "h_again2", text = "Speak, {class}." },
      },
      choices = {
        { text = "A grunt's wounds are a mark of honor.", next = "BACK", reply = "They are. I wear mine proudly.", fx = { align = { honor = 1 } } },
        { text = "Getting hurt is just carelessness.", next = "BACK", reply = "You've never stood in a real fight, then.", fx = { align = { honor = -1 } } },
        { text = "Who gave you those wounds, Kor'ja?", next = "who" },
        { text = "You should be in the barracks, not on the road.", next = "barracks" },
        { text = "How many marines did you face?", next = "ymany" },
        { text = "What will you do when you heal?", next = "yheal" },
        { text = "Don't you ever want to let others fight for a while?", next = "yrest" },
        { text = "A troll priest sent me. Are you friends?", next = "ytaijin" },
        { text = "Your stretch of road looks quiet now.", next = "kj_road" },
        { text = "Was your father a warrior too, Kor'ja?", next = "kj_father" },
        { text = "What's Tiragarde Keep like?", next = "w2keep" },
        { text = "Hold fast, grunt.", next = "END" },
      },
    },
    who = {
      lines = { { id = "w_default", text = "A patrol out of Tiragarde Keep, four of Proudmoore's old marines who came up the gully thinking the road was unwatched. I put two of them down and the other two ran, though not before they'd left me these to remember them by." } },
      choices = {
        { text = "They still fight, with their admiral dead?", next = "why" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    why = {
      lines = { { id = "wy_default", text = "I almost respect it, {class}. They've no ship to leave on and no orders to stop, and I'd do the same in their place. But respect has never yet stopped me from killing a man." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    barracks = {
      lines = { { id = "b_default", text = "Rawrk would wrap me up and Gar'Thok would put some whelp on my road, and by nightfall the humans would be at the gate. I'll go in when I'm relieved or when I fall over, and I don't plan on falling over." } },
      choices = { { text = "Then I hope you're relieved soon.", next = "BACK", fx = { affinity = 1 } } },
    },
    ymany = {
      lines = {
        { id = "yymany_d", text = "Four, the same patrol. I killed two before the third put a spear through my arm, and the other two ran back to the keep. Humans are brave when there are more of them." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    yheal = {
      lines = {
        { id = "yyheal_d", text = "Go back, and finish what they started. Tiragarde is close, and it should not be there. Every day it stands, the humans think Durotar is theirs to take." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    yrest = {
      lines = {
        { id = "yyrest_d", text = "My father fought in the old Horde, and he never rested. A grunt doesn't rest while her blood is still warm, and rest is how the humans win another day." },
      },
      choices = {
        { text = "Then rest, and come back stronger.", next = "BACK", reply = "Maybe. But I'll only rest an hour.", fx = { align = { honor = -1 } } },
        { text = "Your courage honours your father.", next = "BACK", reply = "Thank you. I will tell him so, when I see him again.", fx = { align = { honor = 1 } } },
      },
    },
    ytaijin = {
      lines = {
        { id = "yytaijin_v0", when = { class = "PRIEST" }, text = "Tai'jin sent you? Then you're a priest, and she trusts you. Her hands are steady, and so should yours be. I'd trust her with my life, and I have." },
        { id = "yytaijin_d", text = "Tai'jin is a good healer, for a troll. She talks too much, but her hands are steady. I'd trust her with my life, and I have." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },
  topics = {
    tiragarde_keep = { { id = "ytp_tiragarde_keep", text = "Tiragarde Keep is a human fort on our coast. It shouldn't be there." } },
    razor_hill = { { id = "ytp_razor_hill", text = "Razor Hill is home. I'll defend it till I can't stand." } },
    background = { { id = "tp_bg", text = "I'm a grunt of Razor Hill, and that tells you everything about me worth knowing." } },
    _none = { { id = "tp_none", text = "I watch a road, {class}. Ask me about the road or ask someone else." } },
  },
}
