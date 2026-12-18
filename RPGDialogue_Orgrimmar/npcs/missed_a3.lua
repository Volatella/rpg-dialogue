-- Missed Orgrimmar folk, part three: the Drag's traders (Asoran, Magenius, Borstan, Kor'geld), Godan's
-- Runeworks (Jhag, Kithas), Kor'ghan in the Cleft of Shadow, and two filed here from the assignment whose
-- Classic posts are elsewhere: Kali Remik (Darkspear, Sen'jin Village) and Estelle Gendry (Rogues' Quarter,
-- Undercity). Voices: bibles/missed_a.md
local P = RPGDialogueAPI:Pack("rpgd.orgrimmar")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Asoran: general goods, Asoran's Market in the Drag.
P:NPC {
  key = "asoran", id = TODO_NPC("Asoran"), name = "Asoran", title = "General Goods", gender = "male",
  bible = "bibles/missed_a.md", role = "vendor", tier = "service",
  communities = { "orgrimmar" }, temper = { "plain", "steady" }, values = { "practical", "fair" },
  notices = { "purse", "weary" },
  impression = {
    first = "Asoran keeps the market that bears his name in the Drag, selling the plain things a traveller forgets until the road reminds them. He is an orc of few wasted words who can tell how far a customer has walked by the state of their pack.",
    third = "{name} met Asoran, who sells general goods at his market in the Drag.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Welcome back, friend! If it fits in a pack, I'll find it, and I'll find it cheap for you." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Welcome to Asoran's Market. If it fits in a pack, it's for sale, at the listed price." },
    { id = "g_default", text = "Welcome to Asoran's Market, {class}. If it fits in a pack and keeps you alive on the road, I probably have it." },
    { id = "g_back", when = { metBefore = true }, text = "You are back, and your pack looks lighter than when you left. Let us mend that." },
  },
  notice = {
    { id = "n_low", cat = "purse", when = { maxLevel = 12 },
      text = "You are new to the road, I think. Buy your food and water before your weapons, young one, because hunger has killed more grunts than the Alliance has." },
  },
  start = "hello",
  nodes = {
    x4_thief = {
      lines = {
        { id = "x4_thief_1", text = "They try, and the young ones try hardest, because they come up out of the Cleft of Shadow wanting to show their trainers something. I keep the good stock behind the counter and the stale bread at the front." },
      },
      choices = {
        { text = "What do you do when you catch one?", next = "x4_thief2" },
        { text = "Stale bread as bait. That's clever.", next = "BACK", reply = "Clever, and cheap, which is better. A thief never notices the crust is three days old." },
        { text = "I'll keep my purse close. Something else.", next = "BACK" },
      },
    },
    x4_thief2 = {
      lines = {
        { id = "x4_thief2_1", text = "I take back what is mine and I make them carry crates for an hour, which hurts their pride more than a beating. Some grunts say I am too soft, and that a thief who keeps his fingers will be back next week." },
      },
      choices = {
        { text = "Feed a hungry thief, and he stops being one.", next = "BACK", reply = "That is what my mother said in the camps. Half of them come back to buy, which proves her right.", fx = { align = { light = 1 } } },
        { text = "A broken finger teaches faster than a crate.", next = "BACK", reply = "Maybe it does, but then he cannot carry my crates, so where is the profit?", fx = { align = { light = -1 } } },
        { text = "Your stall, your rules.", next = "BACK" },
      },
    },
    x4_pack = {
      lines = {
        { id = "x4_pack_1", text = "Old habit from the quartermaster's tent, I am afraid. Your straps are worn on the left, so you carry your weight badly, and your waterskin is near empty, which is how people get into trouble." },
      },
      choices = {
        { text = "Where would you send me next, then?", next = "x4_pack2" },
        { text = "You notice too much.", next = "BACK", reply = "A merchant who notices nothing does not stay a merchant for long." },
        { text = "I'll trust you on the waterskin.", next = "BACK" },
      },
    },
    x4_pack2 = {
      lines = {
        { id = "x4_pack2_1", text = "That depends on where you are going, and you have not told me. Where is the road taking you?" },
      },
      choices = {
        { text = "South to the Barrens and the Crossroads.", next = "BACK", reply = "Then take two skins and keep one hidden, because the Barrens drinks the first one for you.", fx = { trait = { brave = 1 } } },
        { text = "Wherever the Warchief needs a blade.", next = "BACK", reply = "A good answer for a grunt and a bad one for a pack. Fill the skin either way.", fx = { trait = { stern = 1 } } },
        { text = "Nowhere you need to know about.", next = "BACK", reply = "Fair. Secrets weigh nothing, which is why I cannot sell them.", fx = { trait = { discreet = 1 } } },
      },
    },
    w2stock = {
      lines = {
        { id = "w2st_tauren", when = { race = "Tauren" }, text = "Your people's bread, if you want the truth. Mulgore spiced bread comes up the road from the Crossroads in a caravan, and half of it is eaten by the drivers and the other half by centaur, and what reaches me sells before I can unwrap it." },
        { id = "w2st_default", text = "Mulgore spiced bread. It comes up the road from the Crossroads by caravan, and half of it is eaten by the drivers and the other half by the centaur, and what reaches me sells before I can unwrap it." },
      },
      choices = {
        { text = "The centaur raid the caravans that often?", next = "w2stock2" },
        { text = "Bake it yourself, then.", next = "BACK", reply = "I would, if the flour came through. It rides the same caravans the centaur raid." },
        { text = "Can we turn to something else, Asoran?", next = "BACK" },
      },
    },
    w2stock2 = {
      lines = { { id = "w2st2_default", text = "Often enough that I count each crate twice when it arrives, and pray to no one in particular before I open it. The Kolkar watch the road south of the Crossroads like vultures, and every grunt the Warchief sends there is one less guard on my bread." } },
      choices = { { text = "I'll watch the road when I pass.", next = "BACK" }, { text = "Let me take this in another direction.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I am Asoran, and this market is mine. I sell food, drink, bags and all the dull things nobody sings about, and without them no warrior gets as far as the song." },
      },
      again = {
        { id = "h_again", text = "Your pack still looks light to me, {class}. I can usually tell what it lacks, but I would rather you told me." },
        { id = "h_again2", text = "Neither I nor the stock is going anywhere, so take your time." },
      },
      choices = {
        { text = "Let me see your goods.", next = "BUSINESS" },
        { text = "What sells best in the Drag?", next = "sells" },
        { text = "Who are your neighbours here?", next = "neighbours" },
        { text = "How did you come to own a market?", next = "xhow" },
        { text = "Do goblins compete with you?", next = "xgoblins" },
        { text = "Any advice for a hunter on the road?", when = { class = "HUNTER" }, next = "xhunter" },
        { text = "What's the hardest thing to keep on your shelves?", next = "w2stock" },
        { text = "Do the cutpurses of the Drag trouble your stalls?", next = "x4_thief" },
        { text = "You look at my pack as if you're counting it.", next = "x4_pack" },
        { text = "Good trading, Asoran.", next = "END" },
      },
    },
    sells = {
      lines = { { id = "s_default", text = "Waterskins, always, because Durotar is a thirsty country and the Barrens is worse. After that it is bags, since everyone who leaves this city comes back carrying more than they meant to." } },
      choices = {
        { text = "What do travellers forget most?", next = "forget" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    forget = {
      lines = {
        { id = "f_hunter", when = { class = "HUNTER" }, text = "Hunters forget food for their beasts, and then they wonder why the wolf looks at them sideways. Feed {pet} before you feed yourself, and you will both come home." },
        { id = "f_default", text = "They forget something to light a fire with. They remember the axe and the armor and three kinds of jerky, and then they sit in the dark in the Barrens and eat it cold." },
      },
      choices = { { text = "I have another matter to ask about.", next = "BACK" } },
    },
    neighbours = {
      lines = { { id = "n_default", text = "Magenius sells his reagents under my roof, and the casters who come for him buy bread from me, so we get on. Borstan smokes meat down the way, and on a still day the whole Drag smells of his firepit, which is good for my trade in water." } },
      choices = {
        { text = "The Drag never gets much sun.", next = "shade" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    shade = {
      lines = { { id = "sh_default", text = "No, and I thank the builders for it every summer. The canyon walls keep it cool enough that food does not spoil by noon, which is why the traders settled here and left the open valleys to the warriors." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    xhow = {
      lines = {
        { id = "xhow_default", text = "I was a quartermaster in the Horde's march across the Barrens, and when we reached Durotar, nobody else knew how to count a sack of grain. The Warchief gave me a corner of the Drag, and I made it a market." },
      },
      choices = {
        { text = "Was the march hard?", next = "xmarch" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xmarch = {
      lines = {
        { id = "xmarch_default", text = "Hard and hungry, with centaur on one side and the human fleet on the other. We ate whatever we could find, and I swore that no grunt would go hungry under my count again." },
      },
      choices = {
        { text = "Then this market is a promise kept.", next = "BACK", reply = "I suppose it is, though I never said it so plainly.", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xgoblins = {
      lines = {
        { id = "xgoblins_default", text = "They compete with everyone, and they compete well. They sell cheaper, and they sell to the Alliance as well, and I will not." },
      },
      choices = {
        { text = "Selling to both sides is only business.", next = "BACK", reply = "Then buy from them, {class}, and count your fingers after.", fx = { align = { honor = -1 } } },
        { text = "A Horde merchant should feed only the Horde.", next = "BACK", reply = "That is what I say, and it costs me coin, and I do not regret it.", fx = { align = { honor = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xhunter = {
      lines = {
        { id = "xhunter_default", text = "Carry meat for your beast and water for yourself, and do not trust the water holes in the Barrens without boiling them. The beast will forgive you a lot, but not hunger." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I carried supplies for the Horde's march across the Barrens. When the city was built I simply put the pack down and opened it." } },
    trade = { { id = "tp_x_trade", text = "The Drag is where Orgrimmar buys and sells. If something cannot be found here, it is not worth having or not worth the risk." } },
    _none = { { id = "tp_none", text = "I do not know about that. I know what is on my shelves and what it costs." } },
  },
}

-- Magenius: reagents, in Asoran's Market.
P:NPC {
  key = "magenius", id = TODO_NPC("Magenius"), name = "Magenius", title = "Reagents", gender = "male",
  bible = "bibles/missed_a.md", role = "vendor", tier = "service",
  communities = { "orgrimmar" }, temper = { "curious", "careful" }, values = { "knowledge", "practical" },
  notices = { "class", "fel" },
  impression = {
    first = "Magenius sells reagents in the Drag from rows of small labelled pots, and he asks each customer what the purchase is for with real interest. He works no magic himself, and he has made a study of everyone who does.",
    third = "{name} met Magenius, the reagent seller in the Drag.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Ah, friend. Reagents for every art, and for you, the purest I have on the shelf." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Reagents for every art practised here, {class}. Please don't practise any of yours in my shop." },
    { id = "g_default", text = "Reagents for every art practised in Orgrimmar, {class}. Tell me what you mean to cast, and I will tell you what it burns." },
    { id = "g_back", when = { metBefore = true }, text = "You have used them all up already? Then they worked, and I am glad of it." },
  },
  notice = {
    { id = "n_shaman", cat = "class", when = { class = "SHAMAN" },
      text = "You will want ankhs, shaman, and I keep them well stocked, because nobody asks for one twice in the same life." },
    { id = "n_warlock", cat = "fel", when = { class = "WARLOCK" },
      text = "I sell to your kind as to any other. I only ask that you open nothing in my shop that you bought in the Cleft." },
  },
  start = "hello",
  nodes = {
    mn_ask = {
      lines = {
        { id = "mn_ask_l", narr = "He taps a thick ledger bound in kodo hide that sits beside his scales.", text = "I cannot cast, and asking is the nearest I will ever come to it. I write every answer in this ledger: what a frost bolt feels like leaving the hand, what an ankh sounds like when it cracks, how a priest's prayer tastes in the mouth. Three years of other people's magic. I read it in the evenings the way some orcs read old war stories." },
      },
      choices = {
        { text = "Which answer surprised you the most?", next = "mn_as_strange" },
        { text = "Do you ever read the ledger to anyone?", next = "mn_as_read" },
        { text = "The Warchief's advisors should read it. Knowledge should serve the Horde.", next = "mn_as_horde", fx = { align = { order = 1 } } },
        { text = "What a customer tells you should stay between you two.", next = "mn_as_private", fx = { align = { order = -1 } } },
        { text = "Close the ledger for now. Something else.", next = "BACK" },
      },
    },
    mn_as_strange = {
      lines = { { id = "mn_as_strange_l", text = "A Forsaken warlock, who told me that summoning his imp felt like remembering a name he had forgotten while he was alive. I wrote it down, and then I sat with it for a long while, and I did not sell anything else that day." } },
      choices = {
        { text = "That sounds unsettling to write down.", next = "BACK", reply = "My hand shook the whole time, and I am glad I asked all the same. A thing you are afraid to write down is a thing you do not yet understand.", fx = { affinity = 1 } },
        { text = "I'd rather hear about something else.", next = "BACK" },
      },
    },
    mn_as_read = {
      lines = { { id = "mn_as_read_l", text = "Only to the young ones who come in wanting to be shaman, as I once did, and who have not yet heard the elements answer. I read them what the spirits feel like to those who hear them, so they know what to listen for, and so they know there is no shame if it never comes." } },
      choices = {
        { text = "That's a generous thing to do for them.", next = "BACK", reply = "It is the thing I wished someone had done for me. The pots can wait while I do it.", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    mn_as_horde = {
      lines = { { id = "mn_as_horde_l", text = "Perhaps, and if the Warchief's people ever ask, I will not refuse them. But I would tell every customer first, because a ledger nobody trusts soon becomes a ledger of lies." } },
      choices = {
        { text = "That seems an honest way to do it.", next = "BACK", reply = "It is the only way I know to keep both the Warchief and my customers." },
        { text = "There's another matter I'd like to raise.", next = "BACK" },
      },
    },
    mn_as_private = {
      lines = { { id = "mn_as_private_l", text = "That is how I have always kept it, and it is why they tell me the truth. A mage who fears his words will reach the throne room says nothing worth writing down." } },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    mg_asoran = {
      lines = { { id = "mg_asoran_l", text = "I have told him so, and he has never once offered me a loaf for the compliment. We share a roof because the rent in the Drag is high, and because a customer who forgets his reagents usually forgets his supper too." } },
      choices = {
        { text = "So you send each other customers.", next = "mg_asoran2" },
        { text = "An odd pair, a baker and a powder-seller.", next = "mg_asoran2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    mg_asoran2 = {
      lines = { { id = "mg_asoran2_l", text = "We do, without ever having agreed to it. A shaman comes to me for an ankh, and Asoran sells him bread on the way out, and a hungry grunt buys bread and sees my flash powder and wonders what it does, which is how half my sales begin." } },
      choices = {
        { text = "And what does flash powder do?", next = "mg_asoran3" },
        { text = "Let's speak of something else, Magenius.", next = "BACK" },
      },
    },
    mg_asoran3 = {
      lines = { { id = "mg_asoran3_l", text = "It lets a rogue vanish from where he was standing, or so the rogues tell me, because I have never seen one do it. I suppose that is the point, and they pay well enough that I do not ask for a demonstration." } },
      choices = {
        { text = "Wise of you not to ask.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    mg_source = {
      lines = { { id = "mg_source_l", text = "From all over, which is why the prices go up and down like the tide at Ratchet. The ankhs come from the shaman of the Valley of Wisdom, the powders from the Undercity, and the feathers from the plains of Mulgore, where the tauren gather them." } },
      choices = {
        { text = "The Forsaken make your powders?", next = "mg_source2" },
        { text = "So the whole Horde stocks your shelves.", next = "BACK", reply = "Every corner of it, and each corner wants paying in its own way." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    mg_source2 = {
      lines = { { id = "mg_source2_l", text = "They make a great many things, and I prefer not to know how. The crates arrive by zeppelin from Tirisfal with the lids nailed down, and I open them in the yard, upwind." } },
      choices = {
        { text = "A sensible precaution.", next = "BACK" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I am Magenius. I sell the powders, runes and charms that a spell consumes, and I share Asoran's roof because those who run short of reagents have usually run short of bread as well." },
      },
      again = {
        { id = "h_again", text = "People interest me far more than pots, though the pots pay better. Was there something more?" },
        { id = "h_again2", text = "Most traders hate questions, {class}. I happen to enjoy them, so keep them coming." },
      },
      choices = {
        { text = "Do you ask every customer what they mean to cast?", next = "mn_ask" },
        { text = "Show me your reagents.", next = "BUSINESS" },
        { text = "Do you cast anything yourself?", next = "cast" },
        { text = "Who buys the most from you?", next = "buys" },
        { text = "I need runes for my teleports.", next = "m_runes", when = { class = "MAGE", minLevel = 20 } },
        { text = "I'm an orc and a mage. What do you make of that?", next = "m_orcmage", when = { class = "MAGE", race = "Orc" } },
        { text = "Asoran's bread smells better than your powders.", next = "mg_asoran" },
        { text = "Where do your charms and powders come from?", next = "mg_source" },
        { text = "Farewell, Magenius.", next = "END" },
      },
    },
    m_runes = {
      lines = {
        { id = "mr_default", text = "Second row, beside the light feathers and the arcane powder, because a mage always wants all three at once and always on the way out of the door. Each rune is spent the moment you step, so buy more than you think you need." },
        { id = "mr_portal", when = { minLevel = 40 }, text = "Second row for the teleportation runes, and the portal runes beside them, which cost more because they carry more than one of you. I sell a great many on the eve of a muster, when every mage in the Valley of Spirits remembers at once." },
      },
      choices = {
        { text = "Where do the runes come from?", next = "m_runes2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    m_runes2 = {
      lines = { { id = "mr2_default", text = "They come by zeppelin in crates from the Undercity, packed in straw, with no letter and no maker's mark. I ask every mage who buys one what it feels like when it breaks, and no two have ever given me the same answer, so tell me yours." } },
      choices = {
        { text = "Like a door slamming shut behind me.", next = "BACK", reply = "A door. That is the third door this month. I shall have to start keeping a tally.", fx = { affinity = 1 } },
        { text = "I've never noticed anything at all.", next = "BACK", reply = "You are either very gifted or very busy, and I shall not ask which." },
      },
    },
    m_orcmage = {
      big = true,
      lines = { { id = "mo_default", text = "You have more courage than I had. I wanted the spirits, and when they would not answer I sold powders rather than reach for anything else, and you know what became of the orcs who did reach. An orc who takes up the arcane in daylight, with no bargain, is what we should have been the first time." } },
      choices = {
        { text = "Then I'll carry it in daylight, always.", next = "BACK", reply = "Then come and buy your runes where the elders can see you do it. It does them good.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Power is power. I don't care who it frightens.", next = "BACK", reply = "That is very nearly what my grandfather's warlock said. I hope you will forgive me for not liking it.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    cast = {
      lines = { { id = "c_default", text = "I do not, and I have made my peace with it. The spirits never spoke to me and the arcane never answered, but I found I could learn what every spell needs and have it ready, and that is its own kind of service." } },
      choices = {
        { text = "Does it trouble you, selling to mages?", next = "mages" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    mages = {
      lines = {
        { id = "m_mage", when = { class = "MAGE" }, text = "You would know better than I how the old orcs look at you. I say that a rune is a tool and the Horde needs every tool it has, and that our warlocks failed us because of what they bargained with, which is not your art." },
        { id = "m_default", text = "Some of the elders say all such magic led us to the demons, and they will not walk past my pots. I think the fault lay in what was bargained for, and a troll mage with a pouch of my runes has bargained with nobody." },
      },
      choices = { { text = "There's another matter I'd like to raise.", next = "BACK" } },
    },
    buys = {
      lines = { { id = "b_default", text = "The shaman, by weight, because every one of them carries an ankh against the worst day of their life. The mages buy little and often, and they always need it at once, as if a portal were a thing one decided on suddenly." } },
      choices = {
        { text = "An ankh against the worst day?", next = "ankh" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ankh = {
      lines = {
        { id = "a_shaman", when = { class = "SHAMAN" }, text = "You know the rite better than I do. I only know that the ones who buy two come back more often than the ones who buy one, so I have started saying so." },
        { id = "a_default", text = "A shaman who falls may ask the spirits to stand them up again, and the ankh is the price of asking. I have never seen it done, but I have sold a second ankh to the same customer many times, which tells me enough." },
      },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I wished to be a shaman when I was young, and the elements had other plans. I serve those they did choose, and I find that I do not mind." } },
    _none = { { id = "tp_none", text = "That is beyond my pots and labels, I am afraid. Ask one of the trainers, who know the arts from the inside." } },
  },
}

-- Borstan: meat vendor in the Drag. (Forever: ends Meal Appeal, gives Favorite Food; Changing Tastes.)
P:NPC {
  key = "borstan", id = TODO_NPC("Borstan"), name = "Borstan", title = "Meat Vendor", gender = "male",
  bible = "bibles/missed_a.md", role = "vendor", tier = "quest",
  communities = { "orgrimmar" }, temper = { "hearty", "gruff" }, values = { "generous", "craft" },
  notices = { "hunger", "class" },
  impression = {
    first = "Borstan sells meat in the Drag from a firepit that never quite goes out, and the smell of it reaches the street well before he does. He is loud, greasy to the elbow, and convinced that most of the Horde's troubles begin with an empty stomach.",
    third = "{name} met Borstan, the meat vendor whose smoke hangs over the Drag.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ha! My best customer, back by the fire! Sit down and smell that, {class}, because I've saved you the end piece, and the end piece is the best." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Hungry again? If you're buying, buy, and if you're not, stand out of the smoke so the hungry ones can find me." },
    { id = "g_default", text = "Come closer, {class}, and smell that! You cannot fight on an empty belly, and you cannot have a full one anywhere better than here." },
    { id = "g_back", when = { metBefore = true }, text = "Ha, the smoke pulled you back! It does that to everyone, sooner or later." },
    { id = "g_done", when = { questDone = TODO_QUEST("Favorite Food") }, text = "The lunch bringer! Thatog's boy was here at midday again with three friends, and they ate like a raiding party." },
  },
  notice = {
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "You bring down the meat, hunter, and I make it worth eating, so I count the two of us as partners in the same honest trade." },
    { id = "n_cook", cat = "hunger", when = { profession = "Cooking" },
      text = "You work a kitchen yourself, and I can tell by the way you looked at the fire before you looked at me. Do not ask what is in the glaze, because I will not tell you." },
  },
  start = "hello",
  nodes = {
    bs_hunt = {
      lines = { { id = "bs_hunt_l", text = "I did, when I was younger and my knees worked. Now the hunters bring me what they kill in Durotar and the Barrens, and I pay them fair, and I keep the best of it for the glaze." } },
      choices = {
        { text = "Do you miss the hunting?", next = "bs_hunt2" },
        { text = "Your knees seem fine to me.", next = "BACK", reply = "On flat stone, perhaps. Put them on a hunting trail and they will tell you otherwise." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    bs_hunt2 = {
      lines = { { id = "bs_hunt2_l", text = "Some mornings, when the smoke is thick and the Drag is loud. But a pit is a good place to grow old, and the meat tastes better when I am not the one who had to drag it home across a mile of red rock." } },
      choices = {
        { text = "That's honest of you.", next = "BACK" },
        { text = "I had something else on my mind, Borstan.", next = "BACK" },
      },
    },
    bs_grunts = {
      lines = { { id = "bs_grunts_l", text = "Whatever the barracks kitchens give them, which is boiled and grey and kept warm for too long. So they come to my pit when they are off watch, and they pay for proper meat out of their own coin." } },
      choices = {
        { text = "The Warchief should feed his grunts better.", next = "bs_grunts2" },
        { text = "A grunt doesn't need fine food to fight.", next = "bs_grunts2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    bs_grunts2 = {
      lines = { { id = "bs_grunts2_l", text = "I have heard both said, and both are true enough. A grunt fights on porridge, but he fights better on a good rib, and I think the Warchief knows it, because he has eaten at this pit himself." } },
      choices = {
        { text = "Thrall ate here? Truly?", next = "bs_grunts3" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    bs_grunts3 = {
      lines = { { id = "bs_grunts3_l", text = "Once, when the city was new and the Drag had only half a roof. He paid like anyone else, and he asked my name, and he said the ribs reminded him of a meal he had once with the Frostwolves." } },
      choices = {
        { text = "That's a story worth telling.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_meal", when = { questActive = TODO_QUEST("Meal Appeal") }, text = "Thatog sent you about young Migi, did he? I pack that boy's lunch every morning and most days it sits here until it is cold, because he will not leave his game to fetch it." },
        { id = "h_food", when = { questActive = TODO_QUEST("Favorite Food") }, text = "That lunch is going cold in your hands, {class}. The boy plays behind Grommash Hold, so take it to him while the crumbs on top are still crisp." },
        { id = "h_default", text = "I am Borstan, and I sell meat, smoked and roasted and glazed. Boar is my trade for the most part, with whatever else the hunters drag in, and nobody has ever left my pit hungry who had the coin to stay." },
      },
      again = {
        { id = "h_again", text = "Hold the plate while I turn these, or they'll burn. Now, what's the next thing?" },
        { id = "h_again2", text = "Talk while I work; I have ears to spare and hands that do not." },
      },
      choices = {
        { text = "Do you ever feed those who can't pay?", next = "bo_feed" },
        { text = "Let me see what's on the fire.", next = "BUSINESS" },
        { text = "About Thatog's boy and his lunch.", next = "migi", when = { any = { { questActive = TODO_QUEST("Meal Appeal") }, { questActive = TODO_QUEST("Favorite Food") }, { questDone = TODO_QUEST("Favorite Food") } } } },
        { text = "What's your best cut?", next = "best" },
        { text = "Your smoke fills the whole Drag.", next = "smoke" },
        { text = "Where does the meat come from?", next = "hunters" },
        { text = "Do you hunt your own boars?", next = "bs_hunt" },
        { text = "What do the grunts on the wall eat?", next = "bs_grunts" },
        { text = "Keep the fire hot, Borstan.", next = "END" },
      },
    },
    bo_feed = {
      lines = {
        { id = "bof_default", narr = "He turns a skewer over the coals and doesn't look up right away.", text = "Every night, after the market closes. The scraps and the ends go to the young ones in the Drag and the old grunts who can't work. I ate camp gruel for nine years, {class}. Nobody in Orgrimmar goes hungry while I have a fire lit." },
      },
      choices = {
        { text = "What was the camp food like?", next = "bo_fe_camp" },
        { text = "Doesn't it cost you?", next = "bo_fe_cost" },
        { text = "Good. The strong should feed the weak.", next = "bo_fe_good", fx = { align = { light = 1 } } },
        { text = "Charity makes people soft. Let them earn it.", next = "bo_fe_earn", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    bo_fe_camp = {
      lines = {
        { id = "bofc_default", text = "Grey. Grey porridge, grey bread, grey water. The humans fed us enough to keep us breathing and not a mouthful more. The first time I tasted roast kodo after the Warchief freed us, I wept like a whelp. I'm not ashamed of it." },
      },
      choices = {
        { text = "Nor should you be.", next = "BACK", reply = "No. Now, you'll have a skewer, and you'll not argue.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    bo_fe_cost = {
      lines = {
        { id = "bofco_default", text = "Some silver a week, and the grumbling of my wife, who keeps the purse. But the hunters bring me more meat than I can sell, and meat that rots helps nobody. Call it good business, if it makes you feel better." },
      },
      choices = {
        { text = "I'll call it what it is: kindness.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    bo_fe_good = {
      lines = {
        { id = "bofg_default", narr = "He grins, tusks gleaming in the firelight.", text = "Ha! That's the Horde I fought to build. Come by after dark some night and help me hand it out. The young ones like a new face." },
      },
      choices = {
        { text = "I might do that.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    bo_fe_earn = {
      lines = {
        { id = "bofe_default", text = "Earn it? With what, the strength they don't have from not eating? A whelp can't hunt on an empty belly. Feed them first, then tell them to work. That's the order of things." },
      },
      choices = {
        { text = "Fair point.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    migi = {
      lines = {
        { id = "mi_done", when = { questDone = TODO_QUEST("Favorite Food") }, text = "He comes on his own now, and he brings the others, and I did nothing but crumble a little sweetglazed hog belly over the top. A child will not come for what is good for him, but he will cross the city for the crispy bits." },
        { id = "mi_default", text = "Migi is a good boy with a head full of wolves and battles, and no room in it for midday. His father shouts, which never fed anyone, so I have another idea, and it starts with something he can smell from the road." },
      },
      choices = {
        { text = "What's the idea?", next = "idea" },
        { text = "Thatog worries about him.", next = "thatog" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    idea = {
      lines = { { id = "id_default", text = "I take hog belly glazed sweet and smoked hard, and I break it over his lunch so the smell walks ahead of whoever carries it. If the food comes to the game and the game stops for it once, then he will learn what he has been missing." } },
      choices = { { text = "A smoker's cunning. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    thatog = {
      lines = { { id = "th_default", text = "Thatog worries the way he does everything, at the top of his voice, and he calls my chops overcooked while he buys a dozen. He is a good father, and a boy who is shouted at with that much love will turn out well enough." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    best = {
      lines = {
        { id = "b_tauren", when = { race = "Tauren" }, text = "For you I would say the boar ribs, and I say it with respect, because I know your people give thanks for the animal. I waste nothing of it, and I think the Earth Mother and I would agree on that much." },
        { id = "b_default", text = "The sweetglazed hog belly, and I will hear no argument. It takes the whole night over a low fire, and I have turned away grunts at dawn who tried to buy it before it was ready." },
      },
      choices = {
        { text = "A whole night for one cut?", next = "night" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    night = {
      lines = { { id = "n_default", text = "A smith does not pull the blade early because the customer is impatient, and I will not either. Zamja up the street says I cook like an orc, and I tell her that is the kindest thing a troll has ever said to me." } },
      choices = { { text = "Let me turn to another matter.", next = "BACK" } },
    },
    smoke = {
      lines = { { id = "s_default", text = "Which is why I have never paid a copper for a crier. Asoran says it makes his customers thirsty, and the leatherworkers say it covers the smell of their vats, so the whole street comes out ahead." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    hunters = {
      lines = { { id = "hu_default", text = "It comes out of Durotar, most of it, on the shoulders of whoever killed it. The boars out there are lean and mean, and that makes for good smoking, though I will not take one that was sick when it fell." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I cooked for a warband on the march, over whatever would burn. A pit that stays in one place still feels like a luxury to me." } },
    _none = { { id = "tp_none", text = "I could not say, {class}. Ask me about meat and I will talk until the fire dies." } },
  },
}

-- Kor'geld: alchemy supplies in the Drag. (Forever: Yelmak's Medley.)
P:NPC {
  key = "korgeld", id = TODO_NPC("Kor'geld"), name = "Kor'geld", title = "Alchemy Supplies", gender = "male",
  bible = "bibles/missed_a.md", role = "vendor", tier = "quest",
  communities = { "orgrimmar" }, temper = { "patient", "careful" }, values = { "order", "craft" },
  notices = { "profession", "class" },
  impression = {
    first = "Kor'geld sells vials and alchemist's supplies in the Drag, and he handles glass with a gentleness that looks odd on hands his size. He keeps the shelves in strict order and winces whenever something in the back room of the shop goes bang.",
    third = "{name} met Kor'geld, who sells alchemy supplies in the Drag.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, it's you again. Come in, and mind the shelves, though I know you will, because you're one of the few who ever does." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. Keep your elbows to yourself and your hands off the glass, {class}. I remember who breaks things in my shop." },
    { id = "g_default", text = "Mind your elbows near the shelves, {class}. Everything on them is glass, and none of it bounces." },
    { id = "g_back", when = { metBefore = true }, text = "You are back for more vials, I hope, and not to tell me the last ones leaked." },
  },
  notice = {
    { id = "n_alch", cat = "profession", when = { profession = "Alchemy" },
      text = "Stained fingers and singed eyebrows. You are an alchemist, and I would guess you are short of vials, because your kind always are." },
  },
  start = "hello",
  nodes = {
    kp_price = {
      lines = {
        { id = "kp_price_l", narr = "He sets a vial down very carefully before he answers.", text = "No, and Yelmak scolds me for it. A grunt bound for the Barrens with a cut on his arm pays what the glass cost me, and a goblin trader buying in bulk pays what the shelf says. I keep it written in a little book, so it is not soft-heartedness. It is a rule, only a rule of my own making." },
      },
      choices = {
        { text = "What does Yelmak say about it?", next = "kp_pr_yelmak" },
        { text = "Has anyone ever tried to cheat your rule?", next = "kp_pr_cheat" },
        { text = "Helping grunts at cost is the honorable thing. Keep the rule.", next = "kp_pr_keep", fx = { align = { honor = 1 } } },
        { text = "Charge everyone full price. A shop isn't a charity.", next = "kp_pr_full", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    kp_pr_yelmak = {
      lines = { { id = "kp_pr_yelmak_l", text = "He says the Drag will think I am an easy mark, and that one day a warlock will wrap a bandage round his arm to save four coppers. Then he borrows my ladder and does not bring it back, so I do not listen to him on matters of fairness." } },
      choices = {
        { text = "The ladder settles it.", next = "BACK", reply = "It does. It always does." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    kp_pr_cheat = {
      lines = { { id = "kp_pr_cheat_l", text = "Once, a young orc with red paint on his arm where the blood should have been. I sold him the vials at cost anyway and told him that next time the cut had better be real, because I would know. He came back a month later and paid full price without being asked." } },
      choices = {
        { text = "You taught him something there.", next = "BACK", reply = "I hope so. Glass teaches patience, but that day I was teaching shame.", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    kp_pr_keep = {
      lines = { { id = "kp_pr_keep_l", text = "Good, then I am not the only orc in the Drag who thinks so. The Horde bleeds for every one of us, and a vial is a small thing to give back. My ledger stays honest, and my sleep stays easy." } },
      choices = {
        { text = "Both are worth a few coppers.", next = "BACK", reply = "A few? Worth rather more than that. Mind the shelf on your way out." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    kp_pr_full = {
      lines = { { id = "kp_pr_full_l", text = "That is how Ratchet thinks, and Ratchet is very rich and very lonely. I am not a charity, {class}; the goblins pay for the grunts and never notice. Run your own shop the other way if you like, but you will not find a grunt who remembers your name." } },
      choices = {
        { text = "Maybe there's sense in your way.", next = "BACK", reply = "There is. It is written in a book, so it must be." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w2vial = {
      lines = { { id = "w2v_default", text = "A goblin glassblower in Ratchet makes them from the sand of the coast, and they come up by wagon packed in straw. I pay her well, because a vial that cracks on the road costs me nothing, but one that cracks in an alchemist's hand costs a customer his fingers." } },
      choices = {
        { text = "How many survive the journey?", next = "w2vial2" },
        { text = "You could blow the glass yourself.", next = "BACK", reply = "And burn down the Drag doing it? I'll leave the furnace to those who know it." },
        { text = "Let me ask you about something else, Kor'geld.", next = "BACK" },
      },
    },
    w2vial2 = {
      lines = {
        { id = "w2v2_alch", when = { profession = "Alchemy" }, text = "Nine in ten, on a good month, and you know as well as I do that the tenth one always seems to be the one you needed. I hold every vial to the light before it goes on the shelf, and I throw out any with a bubble in the neck." },
        { id = "w2v2_default", text = "Nine in ten, on a good month. I hold every vial up to the light before it goes on the shelf, and any with a bubble in the neck goes straight into the rubbish, however much it cost me." },
      },
      choices = { { text = "That care must save lives.", next = "BACK" }, { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    kg_shelves = {
      lines = { { id = "kg_shelves_l", text = "The Drag has no room to spread sideways, so I spread up. The vials go on the top because the students can't reach them, and the students are why I keep losing vials." } },
      choices = {
        { text = "How do you reach them yourself?", next = "kg_shelves2" },
        { text = "A clever way to keep the stock safe.", next = "BACK", reply = "Safe from thieves and children, and from me too, most days." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    kg_shelves2 = {
      lines = { { id = "kg_shelves2_l", text = "With a ladder that Yelmak borrows and never brings back, so most days I climb the shelves like a troll up a palm tree. My father would be ashamed, but my father never sold a vial in his life." } },
      choices = {
        { text = "Then ask Yelmak for the ladder back.", next = "BACK" },
        { text = "Can we turn to something else, Kor'geld?", next = "BACK" },
      },
    },
    kg_cust = {
      lines = { { id = "kg_cust_l", text = "The Forsaken apothecaries who pass through on their way to the Barrens buy more than anyone, and they never haggle. They also never say what they're brewing, and I've stopped asking, because the answers made me uneasy." } },
      choices = {
        { text = "What did they tell you?", next = "kg_cust2" },
        { text = "The Forsaken brew dangerous things.", next = "kg_cust2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    kg_cust2 = {
      lines = { { id = "kg_cust2_l", text = "One told me he was making something to end the Scourge forever, and he said it the way an orc speaks of a good axe. I sold him his vials and washed my hands afterward, though I couldn't have told you why." } },
      choices = {
        { text = "Anything that ends the Scourge is welcome.", next = "BACK", reply = "Maybe so, and I hope you're right. I've just never seen a weapon that only cut one way.", fx = { align = { light = -1 } } },
        { text = "A poison like that should frighten us all.", next = "BACK", reply = "It frightens me, and I only sell the glass. Tell no one I said so, {class}.", fx = { align = { light = 1 } } },
        { text = "Can we turn to something else?", next = "BACK", fx = { learn = { "scourge" } } },
      },
    },
    kg_brewer = {
      lines = { { id = "kg_brewer_l", text = "A brewer knows the worst of it already, which is that a cracked vial wastes a whole afternoon's work. Buy the leaded ones for anything that fumes, and keep your thin glass for the healing draughts." } },
      choices = {
        { text = "Leaded for fumes. I'll remember.", next = "BACK" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_medley", when = { questActive = TODO_QUEST("Yelmak's Medley") }, text = "Yelmak has sent you on one of his errands, has he? Then tell me what he wants this time, and try to remember all of it, because his lists are never short." },
        { id = "h_default", text = "I am Kor'geld, and I supply the alchemists of Orgrimmar. Yelmak teaches the brewing and I sell the glass to put it in, and between us nobody in the Drag goes without a potion who needs one." },
      },
      again = {
        { id = "h_again", text = "Something more? Ask slowly, {class}, and keep your hands still while you do." },
        { id = "h_again2", text = "Keep clear of the top shelf while you talk, and you may ask me whatever you like." },
      },
      choices = {
        { text = "Do you charge every customer the same price?", next = "kp_price" },
        { text = "Show me your supplies.", next = "BUSINESS" },
        { text = "What is Yelmak like to work beside?", next = "yelmak" },
        { text = "It's strange to see an orc selling glass.", next = "glass" },
        { text = "What do alchemists run out of first?", next = "runout" },
        { text = "I'm a warrior. Which potion should never leave my belt?", next = "warbelt", when = { class = "WARRIOR" } },
        { text = "Your shelves are stacked higher than the doorway.", next = "kg_shelves" },
        { text = "Who are your best customers, besides students?", next = "kg_cust" },
        { text = "I brew my own potions already.", next = "kg_brewer", when = { profession = "Alchemy" } },
        { text = "Where do all these vials come from?", next = "w2vial" },
        { text = "Farewell, Kor'geld.", next = "END" },
      },
    },
    yelmak = {
      lines = { { id = "y_default", text = "He is a fine alchemist, and he is tidy about nothing except his measures. He will send a student across the whole city for one ingredient he has just thought of, and then think of two more before they are back." } },
      choices = {
        { text = "And the bangs from the back room?", next = "bangs" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    bangs = {
      lines = { { id = "b_default", text = "Those are students, for the most part. I count the bang and then I count the breaking glass after it, and I add the second number to what they owe me." } },
      choices = {
        { text = "Has anyone been badly hurt?", next = "hurt" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hurt = {
      lines = { { id = "hu_default", text = "Not since I began selling the leaded vials for anything that fumes. A young troll lost his eyebrows last season and was proud of it for a week, which tells you what sort of orcs and trolls take up this craft." } },
      choices = { { text = "I have another matter to ask about.", next = "BACK" } },
    },
    warbelt = {
      lines = { { id = "wb_default", text = "A healing potion, warrior, and a second one behind it, because the first always goes sooner than you planned. Rage will carry you into a fight, but it will not stitch you closed once you are out of it." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    glass = {
      lines = { { id = "g_default2", text = "Maybe so. But I was a clumsy whelp once, and an old alchemist put a crate of empty vials in my arms and told me to carry it a mile, and by the end of that mile I had learned how to be careful." } },
      choices = { { text = "A good teacher. Something else.", next = "BACK" } },
    },
    runout = {
      lines = {
        { id = "r_alch", when = { profession = "Alchemy" }, text = "You run out of vials before herbs, every one of you. You go out and pick half of Durotar, and then you stand at the cauldron with nothing to pour it into and come running to me." },
        { id = "r_default", text = "They run out of vials first and patience second. A potion in the pot is no use to a grunt in the field, so the glass matters as much as the brew, though no alchemist will admit it." },
      },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I have sold glass in the Drag since the shop opened. I have broken four vials in that time, and I remember each one." } },
    _none = { { id = "tp_none", text = "I cannot help you there. If it does not come in a vial, it is not my trade." } },
  },
}

-- Jhag: enchanter at Godan's Runeworks in the Drag. (Forever: Camping 101: Enchanting.)
P:NPC {
  key = "jhag", id = TODO_NPC("Jhag"), name = "Jhag", gender = "male",
  bible = "bibles/missed_a.md", role = "enchanter", tier = "quest",
  communities = { "orgrimmar" }, temper = { "eager", "earnest" }, values = { "craft", "humble" },
  notices = { "profession", "kit" },
  impression = {
    first = "Jhag works at Godan's Runeworks in the Drag, a young orc enchanter with rune dust on his sleeves who is delighted when anyone asks him a question. He knows the first steps of the craft thoroughly and looks to Godan for the rest.",
    third = "{name} met Jhag, the young enchanter at Godan's Runeworks in the Drag.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You came back! I have learned three new runes since you left, and I cannot wait to tell you about every one of them." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, you're back. Please don't touch the dust on the bench, I've only just sorted it, and Godan says I'm too trusting." },
    { id = "g_default", text = "Welcome to Godan's Runeworks, {class}! If you have come about enchanting, then you may start with me, and I will not waste your time." },
    { id = "g_back", when = { metBefore = true }, text = "You came back! Have you broken anything down into dust yet, and did it feel as strange as I said?" },
  },
  notice = {
    { id = "n_ench", cat = "profession", when = { profession = "Enchanting" },
      text = "You have the dust on your fingers already. It does not wash off, you know, and Godan says that is how enchanters recognise each other." },
  },
  start = "hello",
  nodes = {
    jw_road = {
      lines = {
        { id = "jw_road_l", narr = "He glances toward Godan's back and lowers his voice.", text = "I have thought about it every night this season. A caravan driver told me there are tauren in Thunder Bluff who carve runes into totems, and Forsaken in the Undercity who study magic older than any orc's. Godan says I should finish what he teaches before I go chasing what others teach, and he is probably right, but my feet itch all the same." },
      },
      choices = {
        { text = "What would you hope to learn out there?", next = "jw_ro_learn" },
        { text = "Have you told Godan you want to go?", next = "jw_ro_godan" },
        { text = "Finish your lessons first. A craft needs one master before many.", next = "jw_ro_stay", fx = { align = { order = 1 } } },
        { text = "Go now. You'll learn more on the road than at one bench.", next = "jw_ro_go", fx = { align = { order = -1 } } },
        { text = "I'd like to ask about something else, Jhag.", next = "BACK" },
      },
    },
    jw_ro_learn = {
      lines = { { id = "jw_ro_learn_l", text = "Everything! But mostly why the dust comes out a different colour in different hands. Godan says it is the material, and I think it is the enchanter, and I would like to find someone old enough to tell us which of us is wrong." } },
      choices = {
        { text = "I hope you find them.", next = "BACK", reply = "So do I! And if it is me who is wrong, I will tell Godan very quietly.", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    jw_ro_godan = {
      lines = { { id = "jw_ro_godan_l", text = "Not in so many words. I asked him once whether the Forsaken enchant the way we do, and he looked at me for a long time and told me to draw the rune for minor stamina a hundred more times. I think that was an answer." } },
      choices = {
        { text = "That sounds like a no.", next = "BACK", reply = "I hope it sounds like a not yet." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    jw_ro_stay = {
      lines = { { id = "jw_ro_stay_l", text = "That is exactly what Godan says, almost to the word. I suppose if two people tell me the same thing, I should listen to at least one of them. The road will still be there when my runes stop wobbling." } },
      choices = {
        { text = "It will, Jhag.", next = "BACK", reply = "Then I will finish the hundred runes, and maybe a hundred more." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    jw_ro_go = {
      lines = { { id = "jw_ro_go_l", text = "You think so? My father left the Valley of Honor at my age to fight centaur, and he says he learned more in one season than in five years at the forge. But he also came back with half an ear, so I am not sure he is the best example." } },
      choices = {
        { text = "Keep both ears. Go carefully.", next = "BACK", reply = "I will try! Godan would never forgive me for losing one." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    w2dream = {
      lines = { { id = "w2d_default", text = "Fiery weapon! Godan put it on a warrior's axe last month, and the edge glowed like a forge coal when she swung it. I have read the formula nine times, but he says I am not to try it until my hands stop shaking when I hold an essence." } },
      choices = {
        { text = "Do your hands still shake?", next = "w2dream2" },
        { text = "Godan's right to make you wait.", next = "BACK", reply = "I know he is, though it does not make the waiting any shorter." },
        { text = "I had something else on my mind, Jhag.", next = "BACK" },
      },
    },
    w2dream2 = {
      lines = {
        { id = "w2d2_ench", when = { profession = "Enchanting" }, text = "A little, still, but less than they did! You know the feeling, I expect, when the essence starts to hum in your palm. Godan says the shaking is only respect, and that a good enchanter keeps the respect and loses the shake." },
        { id = "w2d2_default", text = "A little, still, but less than they did. Godan says the shaking is only respect, and that a good enchanter keeps the respect and loses the shake, and I am trying very hard to do both." },
      },
      choices = { { text = "You'll get there, Jhag.", next = "BACK", fx = { affinity = 1 } }, { text = "Let me ask you about something else.", next = "BACK" } },
    },
    jh_kithas = {
      lines = { { id = "jh_kithas_l", text = "She does, because every rune I botch means a rod she has to sell again. Kithas pretends to mind, but I think she likes it, since she makes her coin twice off my mistakes." } },
      choices = {
        { text = "Do you botch many runes?", next = "jh_kithas2" },
        { text = "A shopkeeper who profits from failure.", next = "BACK", reply = "Kithas would call it a fair trade. I call it an expensive lesson." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    jh_kithas2 = {
      lines = { { id = "jh_kithas2_l", text = "Fewer than I did, which Godan says is a sign I'm learning. When I began I burned through a copper rod a day, and now it takes a week, and Kithas has started asking if I'm feeling well." } },
      choices = {
        { text = "That's progress you can measure.", next = "BACK" },
        { text = "I had something else on my mind, Jhag.", next = "BACK" },
      },
    },
    jh_first = {
      lines = { { id = "jh_first_l", text = "Their own patience, before anything else. A student sees the dust come out of a broken bracer and wants to put it into a new one straight away, and then the rune slips and the dust is gone." } },
      choices = {
        { text = "So the craft punishes haste.", next = "BACK", reply = "Very much, and usually by burning whatever you were hasty with." },
        { text = "And after their patience?", next = "jh_first2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    jh_first2 = {
      lines = { { id = "jh_first2_l", text = "After their patience comes a good pair of gloves, usually, because they try to enchant something they're still wearing. Godan says every enchanter does it once, and he still has the scar on his thumb to prove it." } },
      choices = {
        { text = "I'll take my gloves off first.", next = "BACK" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    jh_ench = {
      lines = { { id = "jh_ench_l", text = "So you know the strange quiet when something gives up its magic, and the dust that comes out a different colour each time. Bring me your strange essences, if you find any, because I'm still learning to name them all." } },
      choices = {
        { text = "I'll bring you the odd ones.", next = "BACK" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_camp", tags = { "news" }, when = { questActive = TODO_QUEST("Camping 101: Enchanting") }, text = "You were sent to me about a camp, were you? A camp wants an enchanter as much as it wants a cook and a fire, because cold steel is only steel until somebody wakes it up." },
        { id = "h_camp_done", when = { questDone = TODO_QUEST("Camping 101: Enchanting") }, text = "How does your camp fare? I hope you put the rune where I showed you, and not where it looked best." },
        { id = "h_default", text = "I am Jhag, and I teach the first lessons of enchanting here under Godan. Kithas sells the rods and dusts across the room, so a beginner needs to walk no farther than this shop." },
      },
      again = {
        { id = "h_again", text = "I like explaining things, so you'll find me a willing ear. What's next?" },
        { id = "h_again2", text = "If I do not know the answer, Godan will, so try me." },
      },
      choices = {
        { text = "Would you ever leave Orgrimmar to study enchanting elsewhere?", next = "jw_road" },
        { text = "Teach me what you can.", next = "BUSINESS" },
        { text = "I was sent about a camp.", next = "camp", when = { questActive = TODO_QUEST("Camping 101: Enchanting") } },
        { text = "How does enchanting work?", next = "works" },
        { text = "What's it like, learning under Godan?", next = "godan" },
        { text = "Orcs aren't known for enchanting.", next = "orcs" },
        { text = "Kithas seems to watch your runes closely.", next = "jh_kithas" },
        { text = "What's the first thing every student breaks?", next = "jh_first" },
        { text = "I've disenchanted a few things already.", next = "jh_ench", when = { profession = "Enchanting" } },
        { text = "What enchantment do you most want to learn?", next = "w2dream" },
        { text = "Good luck with the runes, Jhag.", next = "END" },
      },
    },
    camp = {
      lines = { { id = "c_default", text = "Then here is what a camp needs from my craft. It needs somebody who can take the spoils nobody wants and break them down, and put that strength back into the gear you do want before you march again." } },
      choices = {
        { text = "Show me how it's done.", next = "BUSINESS" },
        { text = "Something else first.", next = "BACK" },
      },
    },
    works = {
      lines = { { id = "w_default", text = "Everything that holds magic can be made to give it up. You break an enchanted thing into dust and essence with a rod, and then you draw a rune and feed the dust to it, and the rune stays in the steel." } },
      choices = {
        { text = "You destroy things to make things.", next = "destroy" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    destroy = {
      lines = { { id = "d_default", text = "Yes, and it troubled me at first, because my father was a smith and I had been taught never to waste good work. Godan told me that a blade nobody carries is already wasted, and that I was only moving its strength to where it would fight." } },
      choices = {
        { text = "What did your father say?", next = "father" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    father = {
      lines = { { id = "f_default", text = "He said nothing for a month. Then I put a rune on his hammer and it has not chipped since, so now he tells the whole Valley of Honor that his son is an enchanter, as if it had been his idea." } },
      choices = { { text = "There's another matter I'd like to raise.", next = "BACK", fx = { affinity = 1 } } },
    },
    godan = {
      lines = { { id = "g_default2", text = "He is patient with my questions and has no patience at all with a crooked rune. He makes me draw each one a hundred times in sand before I am allowed near a weapon, and I am on my fourth rune now." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    orcs = {
      lines = {
        { id = "o_shaman", when = { class = "SHAMAN" }, text = "You would understand it better than most, shaman. It is not the warlocks' way, because nothing is summoned and nothing is owed; the strength was already in the world, and we only move it." },
        { id = "o_default", text = "We are not, and some of the old warriors frown at the shop when they pass it. Then they hear what a rune does for an axe, and they come in frowning and leave without the frown." },
      },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I am a smith's son from the Valley of Honor who liked the patterns better than the hammering. Godan took me on, and I have been here since." } },
    _none = { { id = "tp_none", text = "I do not know that yet! Ask Godan, because he has forgotten more than I have learned." } },
  },
}

-- Kithas: enchanting supplies at Godan's Runeworks.
P:NPC {
  key = "kithas", id = TODO_NPC("Kithas"), name = "Kithas", title = "Enchanting Supplies", gender = "female",
  bible = "bibles/missed_a.md", role = "vendor", tier = "service",
  communities = { "orgrimmar" }, temper = { "dry", "sharp" }, values = { "practical", "shrewd" },
  notices = { "profession", "class" },
  impression = {
    first = "Kithas sells rods, dusts and vellum at Godan's Runeworks, and she weighs everything twice on a small brass scale. She has a dry tongue and a soft spot for the apprentice across the room, which she would deny.",
    third = "{name} met Kithas, who sells enchanting supplies at Godan's Runeworks.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Ah, friend. Rods, dusts and essences, and I'll weigh yours generously." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Rods, dusts and essences, {class}, weighed honestly. I'll weigh yours twice." },
    { id = "g_default", text = "Rods, dusts and essences, {class}, weighed honestly. Do not sneeze near the scale." },
    { id = "g_back", when = { metBefore = true }, text = "Hm, a returning customer. Tell me you have not come to return dust, because it does not go back in the jar." },
  },
  notice = {
    { id = "n_ench", cat = "profession", when = { profession = "Enchanting" },
      text = "An enchanter. Good, then I will not have to explain why a pinch of dust costs what it does." },
  },
  start = "hello",
  nodes = {
    x4_godan = {
      lines = {
        { id = "x4_godan_1", text = "A slow one, and I mean that as praise. Godan will sit an hour over a single rune before he touches the vellum, because he says a rune drawn twice is a rune drawn wrong." },
      },
      choices = {
        { text = "Does he ever lose his temper?", next = "x4_godan2" },
        { text = "He sounds like you with your scale.", next = "BACK", reply = "Perhaps he does, though I would never say so where he could hear." },
        { text = "Patience is wasted on me. Another thing.", next = "BACK" },
      },
    },
    x4_godan2 = {
      lines = {
        { id = "x4_godan2_1", text = "Only over waste, and then the whole room hears it. Jhag spoiled three sheets in one morning last week, and Godan made him copy the same rune on slate until supper, which did more good than shouting would have." },
      },
      choices = {
        { text = "Slate before vellum. I'll remember that.", next = "BACK", reply = "Good. Slate is cheap, and so are mistakes made on it." },
        { text = "Poor Jhag.", next = "BACK", reply = "Poor Jhag will be a fine enchanter, and he knows it. Do not let him hear you pity him.", fx = { affinity = 1 } },
      },
    },
    x4_young = {
      lines = {
        { id = "x4_young_1", text = "Barely weaned, some of them, because Jhag sends them over the moment they have learned to hold a rod. They buy one copper rod and a pouch of dust, and then they come back a day later having enchanted their own boots wrong." },
      },
      choices = {
        { text = "What goes wrong with the boots?", next = "x4_young2" },
        { text = "I'm an enchanter myself, and I remember those boots.", when = { profession = "Enchanting" }, next = "x4_young2" },
        { text = "They have to learn somehow. Something else.", next = "BACK" },
      },
    },
    x4_young2 = {
      lines = {
        { id = "x4_young2_1", text = "They rush the last line of the rune, so the magic leaks out by the second day and the boots are just boots again. I tell them to finish slowly, and they never listen, and then they buy more dust from me, so I am not complaining very loudly." },
      },
      choices = {
        { text = "You profit from their haste.", next = "BACK", reply = "Everyone in this trade profits from someone's haste. At least I warn them first." },
        { text = "I'll finish my next rune slowly.", next = "BACK", reply = "See that you do. A scale and a steady hand are the whole of the trade." },
      },
    },
    w2scale = {
      lines = { { id = "w2sc_default", text = "From a goblin trader who used it to cheat me, as it happens. His scale read light by a pinch on every weighing, and when I found the shim he had hidden under the pan, he paid me back with the scale itself and walked out a good deal lighter." } },
      choices = {
        { text = "Do you still check it for tricks?", next = "w2scale2" },
        { text = "So that's why you weigh things twice.", next = "w2scale2" },
        { text = "Let's speak of something else, Kithas.", next = "BACK" },
      },
    },
    w2scale2 = {
      lines = {
        { id = "w2sc2_ench", when = { profession = "Enchanting" }, text = "Every morning, against a copper coin I know the weight of. You buy dust, {class}, so you know how dear a pinch is, and I will not have my customers paying for a goblin's air." },
        { id = "w2sc2_default", text = "Every morning, against a copper coin I know the weight of. A pinch of dust is worth more than most people think, and I will not have anyone paying for a goblin's air." },
      },
      choices = { { text = "An honest scale is rare.", next = "BACK" }, { text = "Let me ask you about something else.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I am Kithas, and I sell what the enchanters of this shop use up. Godan draws the runes, Jhag teaches the beginners, and I make sure neither of them ever reaches for a rod and finds the shelf bare." },
      },
      again = {
        { id = "h_again", text = "Softly, please. I am weighing, and the scale hears everything." },
        { id = "h_again2", text = "The scale has settled, {class}, so I am all yours for the moment." },
      },
      choices = {
        { text = "Let me see your supplies.", next = "BUSINESS" },
        { text = "Dust costs a fortune here. Is it really that scarce?", next = "dust" },
        { text = "How is the apprentice coming along?", next = "jhag" },
        { text = "How does an orc come to enchanting?", next = "xorc" },
        { text = "What is the strangest thing anyone sold you?", next = "xstrange" },
        { text = "Do mages buy from you?", when = { class = "MAGE" }, next = "xmage" },
        { text = "Where did you get that brass scale?", next = "w2scale" },
        { text = "What sort of master is Godan?", next = "x4_godan" },
        { text = "Most of your customers look very young.", next = "x4_young" },
        { text = "Farewell, Kithas.", next = "END" },
      },
    },
    dust = {
      lines = {
        { id = "d_ench", when = { profession = "Enchanting" }, text = "You have broken a good blade down and seen how little comes out of it, so you know. I sell the patience of every enchanter who did that before you, by the pinch." },
        { id = "d_default", text = "Look closely at a pinch of it. That was once a sword or a ring or a cloak that somebody enchanted and somebody else took apart. You are buying what is left of a great deal of work, and there is never much left." },
      },
      choices = {
        { text = "Do you enchant as well as sell?", next = "self" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    self = {
      lines = { { id = "s_default", text = "I can draw a rune that holds, and I prefer to count. Somebody in an enchanter's shop has to know what things cost, and it is never the enchanter." } },
      choices = { { text = "Let me turn to another matter.", next = "BACK" } },
    },
    jhag = {
      lines = { { id = "j_default", text = "He talks too much and he wastes vellum, and his runes are straighter every week. Do not tell him I said the last part, because he is hard enough to quiet as it is." } },
      choices = {
        { text = "You like him.", next = "like" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    like = {
      lines = { { id = "l_default", text = "I like that he sweeps up without being asked. The rest is your imagination, {class}, and I will thank you to keep it away from my scale." } },
      choices = { { text = "Of course. Something else.", next = "BACK" } },
    },
    xorc = {
      lines = {
        { id = "xorc_default", text = "Through warlocks, sadly, since the first orcs to touch magic touched the wrong sort. The Warchief prefers shamans, but Godan says enchanting is only craft, and craft has no master but the hands." },
      },
      choices = {
        { text = "Do you agree with him?", next = "xagree" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xagree = {
      lines = {
        { id = "xagree_default", text = "Mostly. Magic is like fire, and the Horde learned the hard way how it burns. Some say it should be kept far from orc hands, and some say we must learn it or fall behind the Alliance." },
      },
      choices = {
        { text = "We must master it, or the Alliance will master us.", next = "BACK", reply = "That is Godan's view, and he is usually right, which is irritating.", fx = { align = { light = -1 } } },
        { text = "Some power is better left alone, after the demon blood.", next = "BACK", reply = "You sound like a shaman. I do not entirely disagree.", fx = { align = { light = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xstrange = {
      lines = {
        { id = "xstrange_default", text = "A goblin sold me a jar of what he swore was dust from a dragon's hoard. It was sand and powdered copper, and I keep it on the shelf to remind me never to trust a goblin twice." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xmage = {
      lines = {
        { id = "xmage_default", text = "Now and then, the Forsaken ones, who learned their trade in Dalaran before they died. They are polite and precise, and they always count the change." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I kept the stores for a warband once, and dust is easier to count than grunts. It also complains less." } },
    dalaran = { { id = "tp_x_dalaran", text = "The human city of mages. The Forsaken who learned there buy from me and speak of it the way an orc speaks of the old clan lands." } },
    _none = { { id = "tp_none", text = "That is not on my shelves, so it is not my business. Ask Godan, if he will look up from his runes." } },
  },
}
