-- Sun Rock Retreat's traders: Grawnal (general goods), Kulwia (trade supplies), Krond (butcher),
-- Borand (bowyer). All Horde, all service tier. Voice: bibles/sun_rock_traders.md
local P = RPGDialogueAPI:Pack("rpgd.stonetalon")
local TODO_NPC = P.TODO_NPC

-- Grawnal: orc general goods vendor.
P:NPC {
  key = "grawnal", id = TODO_NPC("Grawnal"), name = "Grawnal", title = "General Goods",
  bible = "bibles/sun_rock_traders.md", role = "vendor", tier = "service",
  communities = { "sun_rock" }, temper = { "gruff", "practical" }, values = { "practical", "loyal" },
  notices = { "race", "purse", "weary" },
  impression = {
    first = "He grumbles like an old sergeant and means about half of it.",
    third = "{name} met Grawnal, the orc who keeps Sun Rock Retreat stocked with bread, water and bags.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Ah, you. Here, friend, the freshest bread, carried up the mountain just for you." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Bread, water, bags and thread. All of it carried up the mountain. Pay for the carrying." },
    { id = "g_default", text = "Bread, water, bags and thread, all of it carried up the mountain the hard way. Buy something, so the kodo's back ache was worth it." },
    { id = "g_back", when = { metBefore = true }, text = "Back again? Good, because the last caravan made it up without losing a crate, and I'd like to sell what's in them." },
    { id = "g_away", when = { away = 14 }, text = "Gone {away}, and the prices haven't moved while you were away, though the road's got twice as dangerous." },
  },

  notice = {
    { id = "n_orc", cat = "race", when = { race = "Orc" },
      text = "Another of the clans, this far from Durotar. Sit if you like, because the tauren built these benches and they're the only good thing in the place that I didn't haul up myself." },
    { id = "n_scourge", cat = "race", when = { race = "Scourge" },
      text = "Forsaken. You don't eat much, I'm told, so I'll guess you want thread and a bag and none of the bread." },
    { id = "n_broke", cat = "purse", when = { money = { max = 100 } },
      text = "Your purse sounds light from here, {class}. Water's cheap, and I don't sell credit to anyone, not even Maggran." },
    { id = "n_weary", cat = "weary", when = { durability = { max = 0.3 } },
      text = "Your gear's falling off you. Borand can mend it next door, and I'll sell you bread for while you wait." },
  },

  start = "hello",
  nodes = {
    x8_neigh = {
      lines = {
        { id = "x8_neigh_1", text = "Tauren, mostly, and good ones, though they talk slower than a kodo walks. Maggran Earthbinder keeps the place, Tammra tends the herbs and tells me the land will heal, Kulwia does the leather, and Borand mends what you break, which in these mountains is everything." },
        { id = "x8_neigh_2", when = { race = "Orc" }, text = "Tauren, mostly, and you'll find them patient with an orc who isn't. Maggran Earthbinder keeps the place, Tammra tends herbs and tells me the land will heal, Kulwia works leather, and Borand mends what you break up here, which is everything." },
      },
      choices = {
        { text = "Do you get on with them?", next = "x8_neigh2" },
        { text = "An orc sergeant among tauren. That must test your patience.", next = "x8_neigh2" },
        { text = "I'll meet them myself. Something else, Grawnal.", next = "BACK" },
      },
    },
    x8_neigh2 = {
      lines = {
        { id = "x8_neigh2_1", text = "Better than I expected. They don't shout, so I've had to learn not to, and Maggran doesn't hand out orders, he just looks at you until you work out what he wants. I've had worse commanders, and louder ones." },
      },
      choices = {
        { text = "High praise from you.", next = "BACK", reply = "Don't spread it about. I've a reputation to keep." },
      },
    },
    x8_boots = {
      lines = {
        { id = "x8_boots_1", text = "Barrens dust under mountain mud, that's what yours say. Boots tell me where you've been and where you're going. So where are you headed, {class}, up the switchbacks or down the road?" },
        { id = "x8_boots_2", when = { minLevel = 30 }, text = "Boots tell me where you've been, and yours have seen more than these mountains. You'll be through here on the way somewhere worse, I expect, so where are you headed, {class}?" },
      },
      choices = {
        { text = "Up the switchbacks, toward the peak.", next = "x8_boots2" },
        { text = "Down to the Barrens and home.", next = "BACK", reply = "Then buy water before you go, because the springs down the pass taste of ash too.", fx = { trait = { practical = 1 } } },
      },
    },
    x8_boots2 = {
      lines = {
        { id = "x8_boots2_1", text = "Then keep clear of the Windshear Crag unless you mean to fight goblins, and don't sleep under the cliffs, because the harpies hunt at dusk. Buy rope here, too, because the shop at the top is a tree and a night elf, and neither sells rope." },
      },
      choices = {
        { text = "Rope, then, and no sleeping under cliffs.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Grawnal, and this is my stall. Everything Sun Rock eats, drinks or carries comes up the road from the Barrens on a kodo, and I'm the one who counts it when it gets here." },
        { id = "h_tauren", when = { race = "Tauren" },
          text = "Earth Mother keep you, as your people say. Most of what I sell came up the road on your people's kodos, so you've more right to it than most." },
        { id = "h_troll", when = { race = "Troll" },
          text = "A Darkspear this far into the mountains. The witch doctor down at Malaka'jin buys from me sometimes, and I don't ask what he does with the empty flasks." },
        { id = "h_young", when = { maxLevel = 16 },
          text = "You're young to be up here, {class}. Buy water, keep to the road, and stay away from the webs to the south, because Besseleth doesn't care how young you are." },
      },
      again = {
        { id = "h_again", text = "I've crates to count, but I can count and listen." },
        { id = "h_again2", text = "The kodo's not unloading itself, so talk while I work." },
      },
      choices = {
        { text = "How does it all get up here?", next = "road" },
        { text = "What sells best at Sun Rock?", next = "sells" },
        { text = "What's the trouble on the road?", next = "trouble" },
        { text = "How did an orc end up up here?", next = "why_here" },
        { text = "Let me see your goods.", next = "BUSINESS" },
        { text = "What did the last caravan lose on the road up?", next = "w5_lost" },
        { text = "Who are your neighbours around Sun Rock?", next = "x8_neigh" },
        { text = "You keep looking at my boots.", next = "x8_boots" },
        { text = "Farewell, Grawnal.", next = "END" },
      },
    },

    w5_lost = {
      lines = { { id = "w5_lost_l", text = "Two crates of thread and a kodo's dignity. A harpy came down on the switchbacks and spooked the lead beast, and the crates went over the edge into the canyon. I sent a brave down after them. He came back with one crate and a broken horn." } },
      choices = {
        { text = "Was the thread worth a broken horn?", next = "w5_lost2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    w5_lost2 = {
      lines = { { id = "w5_lost2_l", text = "To Kulwia it was. She'd been waiting a season for that thread, and when it came up the road she nearly kissed the brave. He says the horn was worth it. I say next time we tie the crates down properly, and I said it loud enough for the whole caravan to hear." } },
      choices = {
        { text = "Tie the crates, and keep the horns. Sound advice.", next = "BACK", reply = "Ha! Somebody listens to me at last. Buy something, while you're in a listening mood." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    road = {
      lines = {
        { id = "rd_default", text = "On a kodo, up from the Barrens, through the pass and past the Grimtotem, who watch every caravan go by like they're pricing it. The drovers are tauren and they're braver than I'd be, because I only count the crates once they're safe." },
      },
      choices = {
        { text = "Have the Grimtotem ever attacked a caravan?", next = "road_grim" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    road_grim = {
      big = true,
      lines = {
        { id = "rg_default", text = "Twice since the thaw, and they took the water and left the bread, so the Grimtotem know exactly what Sun Rock can't live without. Maggran wants an escort on every caravan, and the tauren want to talk to the Grimtotem first, and while they argue I lose water." },
      },
      choices = {
        { text = "Talk first. They're still tauren.", next = "BACK", reply = "Tauren still, and the tauren will thank you for saying it. Just remember the Grimtotem took the water, so talk with your hand near your axe.", fx = { align = { light = 1 } } },
        { text = "Escort every caravan and strike back hard.", next = "BACK", reply = "Maggran wants the same, and I can't say he's wrong. Strike back hard, and the next caravan might reach me with its water.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    sells = {
      lines = {
        { id = "se_default", text = "Water, by a long way, because the springs up here taste of ash since the vale burned. After that it's bags, since everyone who comes through here is carrying something back for somebody." },
        { id = "se_lock", when = { class = "WARLOCK" }, text = "Water and bags, mostly, though folk with your sort of look have asked for odder things, and I tell them all the same. Ask Jeeda upstairs at the inn, and don't tell me what it's for." },
      },
      choices = {
        { text = "The springs taste of ash?", next = "sells_ash" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    sells_ash = {
      lines = {
        { id = "sa_default", text = "Ever since the Venture Company set the Charred Vale burning. Tammra says the land will clean the water in time, and I believe her, but I've a business to run in the meantime." },
      },
      choices = {
        { text = "Then the goblins owe you for every barrel.", next = "BACK", fx = { trait = { witty = 1 }, learn = { "venture_company" } } },
        { text = "I have another question for you.", next = "BACK", fx = { learn = { "venture_company" } } },
      },
    },

    trouble = {
      lines = {
        { id = "tr_default", text = "Harpies on the cliffs, spiders on the Webwinder Path, and goblins cutting down anything with bark on it. Maggran keeps the braves busy, and I keep them fed, and neither of us gets much sleep." },
      },
      choices = {
        { text = "Which is the worst?", next = "trouble_worst" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    trouble_worst = {
      big = true,
      lines = {
        { id = "tw_default", text = "The goblins, because harpies and spiders only want to eat you, and the goblins want to sell the mountain out from under all of us. Still, a goblin pays in coin, and I've taken their coin before, when they came up the road honest." },
      },
      choices = {
        { text = "Coin is coin. Sell to whoever pays.", next = "BACK", reply = "Between us, I agree, though I'd never say it near the tauren. Honest coin is honest coin, whoever's purse it falls out of.", fx = { align = { honor = -1 } } },
        { text = "I wouldn't sell a single loaf to the Venture Company.", next = "BACK", reply = "Neither would I, not since they cut the Charred Vale down. Some coin isn't worth the smell.", fx = { align = { honor = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    why_here = {
      lines = {
        { id = "wh_default", text = "Orgrimmar needed someone to keep the post supplied, and I'd kept a warband in boots and bread through worse country than this. The tauren run the place, and I run the stall, and we get along because I never tell them how to pray." },
      },
      choices = {
        { text = "Do you miss Durotar?", next = "why_miss" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    why_miss = {
      lines = {
        { id = "wm_default", text = "I miss the heat, and I miss being able to see a raider coming from a mile off. Here everything comes at you round a corner, and that's no way to live, though the air's better." },
      },
      choices = {
        { text = "The mountains suit you more than you admit.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "Farewell, Grawnal.", next = "END" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "Quartermaster to a warband once, shopkeeper now, and the work's the same, only the customers pay." } },
    advice = { { id = "tp_ad", text = "Carry more water than you think you'll need, because the springs past the vale aren't fit to drink." } },
    _none = { { id = "tp_none", text = "Don't know, and it's not on my shelves, so ask someone with more time than me." } },
  },
}

-- Kulwia: tauren trade supplies vendor; sells the enchanting formulas Hgarth's students need.
P:NPC {
  key = "kulwia", id = TODO_NPC("Kulwia"), name = "Kulwia", title = "Trade Supplies",
  bible = "bibles/sun_rock_traders.md", role = "vendor", tier = "service",
  communities = { "sun_rock" }, temper = { "patient", "warm" }, values = { "craft", "nature" },
  notices = { "craft", "race" },
  impression = {
    first = "She asks what I make before she asks what I want.",
    third = "{name} met Kulwia, the patient tauren who sells trade supplies at Sun Rock Retreat.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Welcome, friend. Tell me what you make, and I'll find the best of everything for you." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Welcome, {class}. Tell me what you need, and I'll tell you what it costs." },
    { id = "g_default", text = "Welcome, {class}. Tell me what you make, and I'll tell you what you need, which is not always the same thing." },
    { id = "g_back", when = { metBefore = true }, text = "You've come back to my corner. Good; I've new thread from Thunder Bluff, and it's finer than the last." },
  },

  notice = {
    { id = "n_ench", cat = "craft", when = { profession = "Enchanting" },
      text = "You carry the smell of dust from a broken enchantment. Have you found Hgarth on his cliff yet? Few do on their first try." },
    { id = "n_tailor", cat = "craft", when = { profession = "Tailoring" },
      text = "A tailor's fingers, I can see the needle calluses. My thread comes from Thunder Bluff, and it won't snap on you the way the goblins' thread does." },
    { id = "n_alch", cat = "craft", when = { profession = "Alchemy" },
      text = "An alchemist, so you'll want vials, and you'll want more of them than you think, because the mountain is hard on glass." },
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "Earth Mother's blessing on you, {g:kinsman|kinswoman}. It's good to see a tauren face that isn't worried about the Grimtotem for once." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I am Kulwia, and I sell what crafters need: thread, vials, rods, and a few formulas for those who work with enchantments. The traders come from Thunder Bluff twice a season, and in between I make do with what the mountain gives." },
        { id = "h_ench", when = { profession = "Enchanting" },
          text = "An enchanter, so you've come for my formulas, or for directions to Hgarth, or both. Most enchanters who reach Sun Rock want both, and they want the directions first." },
      },
      again = {
        { id = "h_again", text = "I'm only sorting thread, so there's time for more." },
        { id = "h_again2", text = "Craft goes better with talk, {class}." },
      },
      choices = {
        { text = "Where do I find Hgarth?", next = "hgarth" },
        { text = "Enchanting formulas, out here at Sun Rock?", next = "formulas" },
        { text = "What does the mountain give a crafter?", next = "mountain" },
        { text = "I'm no crafter. Should I learn something?", next = "learn", when = { maxLevel = 30 } },
        { text = "Show me your supplies.", next = "BUSINESS" },
        { text = "Who else trades here on Sun Rock?", next = "neighbours" },
        { text = "The Venture Company must make your work harder.", next = "venture" },
        { text = "What's the finest thing a crafter has made from your supplies?", next = "w5_finest" },
        { text = "Earth Mother keep you.", next = "END" },
      },
    },

    w5_finest = {
      lines = { { id = "w5_finest_l", text = "A wand, from one of Hgarth's students, that held a little of the mountain wind in it. When she tipped it, you could hear the gale over the Crag. She cried when it was done, and so did I, and then I put the price of my rods up." } },
      choices = {
        { text = "You raised your prices for that?", next = "w5_finest2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    w5_finest2 = {
      lines = { { id = "w5_finest2_l", text = "Of course. If my rods make wands like that, they're worth more than I've been charging. She laughed and paid it, and so have the others since. A crafter should be proud of what she sells. Pride costs a little extra." } },
      choices = {
        { text = "Pride costs extra. That's fair.", next = "BACK", reply = "Fair, {class}. And humility is free, but nobody wants to buy it." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hgarth = {
      lines = {
        { id = "hg_default", text = "Up on the cliff above the town, on a ledge you would never find by looking for it. There's a narrow path from a nook behind the largest tent, steep enough that I've watched orcs climb it on their hands." },
      },
      choices = {
        { text = "Why does he live up there?", next = "hgarth_why" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hgarth_why = {
      big = true,
      lines = {
        { id = "hw_default", text = "He says the wind keeps the enchantments clean, and that anyone who won't climb for his teaching doesn't want it badly enough. I say he dislikes company, but I sell his students their rods, so I keep that to myself." },
      },
      choices = {
        { text = "A teacher should be easy to find.", next = "BACK", reply = "Easy to find and easy to ignore, which is why he lives up on that ledge, I think. Still, I'd like him to come down for supper once.", fx = { align = { order = -1 } } },
        { text = "The climb is a fair test. Let him keep it.", next = "BACK", reply = "Perhaps you're right, and his students do finish what they start. I'll keep selling rods to the ones who make the climb.", fx = { align = { order = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    formulas = {
      lines = {
        { id = "fo_default", text = "Sell what travels light, a tauren trader taught me once. A formula weighs less than a crate of iron on a kodo's back, and Hgarth sends his students down to me when they need one." },
      },
      choices = {
        { text = "Do tauren trust enchanting?", next = "formulas_trust" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    formulas_trust = {
      lines = {
        { id = "ft_default", text = "Some of the elders don't, because they say it binds a spirit into a thing that never asked for one. I think a cloak that keeps a brave alive is a good thing, whatever is bound into it, but I don't argue with elders in public." },
      },
      choices = {
        { text = "The elders may have a point.", next = "BACK", fx = { trait = { cautious = 1 } } },
        { text = "A living brave matters more than old rules.", next = "BACK", fx = { trait = { practical = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    mountain = {
      lines = {
        { id = "mo_default", text = "Wood that has stood a thousand winters, if you can find any the goblins haven't cut, and stone, and the hides of beasts that climb. The Charred Vale gave us ash for a while, and the dyers used it, though nobody was glad of it." },
      },
      choices = {
        { text = "You used the ash from the fires?", next = "mountain_ash" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    mountain_ash = {
      big = true,
      lines = {
        { id = "ma_default", text = "We did, for grey dye, and some at Sun Rock said it was wrong to make anything from that burning. I said wasting it was worse, since the trees had already given everything they had." },
      },
      choices = {
        { text = "Nothing should be wasted, not even ash.", next = "BACK", reply = "I said so, and I'm glad someone agrees. The ash dye takes beautifully, too, a grey like a storm coming in.", fx = { align = { light = 1 } } },
        { text = "Some things should be left alone to mourn.", next = "BACK", reply = "Perhaps some things should, and I've wondered. But the ash will go to the wind either way, and I'd rather it went into cloth.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    learn = {
      lines = {
        { id = "le_default", text = "Everyone should make something with their hands, even a warrior, because a thing you've made is a thing nobody can take from you the way they take land. Learn to sew, or to skin, or to draw ore from rock, and you'll never go hungry on the road." },
      },
      choices = {
        { text = "I'll think on it, Kulwia.", next = "BACK", fx = { affinity = 1, trait = { curious = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    neighbours = {
      lines = { { id = "nb_default", text = "Krond the butcher, who is loud enough to be heard in Thunder Bluff, and Borand, who makes bows and says very little. Gereck keeps the beasts, and Jayka keeps the inn. We are few, so we lean on one another the way tent poles do." } },
      choices = {
        { text = "An orc butcher and an orc bowyer among tauren?", next = "neighbours2" },
        { text = "A small camp needs every pole.", next = "neighbours2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    neighbours2 = {
      lines = { { id = "nb2_default", text = "The Horde sent who it could spare, and Maggran Earthbinder took them gladly. Krond teases us about thanking the beasts, and then I see him lower his head over a goat when he thinks nobody is looking. We are learning one another." } },
      choices = { { text = "That's good to hear. Something else.", next = "BACK" } },
    },
    venture = {
      lines = { { id = "vn_default", text = "It does. They cut the old trees at Windshear Crag faster than any forest could grow them back, and the wood I would have bought for rods goes into their mills instead. The traders from Thunder Bluff must come by Talondeep Path now, because the goblins watch the other roads." } },
      choices = {
        { text = "Does Sun Rock fight them?", next = "venture2" },
        { text = "The goblins only see coin in a tree.", next = "BACK", reply = "They do, and the mountain pays for it. Maggran sends braves when he can, and the night elves at the Peak fight them too, in their own way." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    venture2 = {
      lines = { { id = "vn2_default", text = "Maggran sends braves when he can, and the night elves at the Peak fight them too, in their own way. It is strange to share an enemy with the Sentinels and not a single word, but the mountain does not care which of us saves it." } },
      choices = {
        { text = "I'm an enchanter. I'll look for good wood on the way.", next = "BACK", reply = "Then bring me ash from above the tree line, and I will turn it into rods for Hgarth's students.", when = { profession = "Enchanting" } },
        { text = "I'd like to talk about something else, Kulwia.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I traded between Thunder Bluff and the Crossroads for years before I came up here. The mountain is quieter, most days." } },
    advice = { { id = "tp_ad", text = "Wrap your vials in cloth before you climb, because glass doesn't forgive a fall." } },
    _none = { { id = "tp_none", text = "I don't know that, {class}. Ask Jayka, because everyone tells the innkeeper everything eventually." } },
  },
}

-- Krond: orc butcher.
P:NPC {
  key = "krond", id = TODO_NPC("Krond"), name = "Krond", title = "Butcher",
  bible = "bibles/sun_rock_traders.md", role = "vendor", tier = "service",
  communities = { "sun_rock" }, temper = { "loud", "jovial" }, values = { "practical", "hearty" },
  notices = { "race", "hunger", "pet" },
  impression = {
    first = "He judges people by what they eat.",
    third = "{name} met Krond, the loud orc butcher of Sun Rock Retreat.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Meat! Ham, mutton, the finest haunch, and for you, friend, a little extra on the side!" },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Meat. Ham, mutton, quail. None of it's harpy. Pay, and be quick about it." },
    { id = "g_default", text = "Meat! Ham, mutton, haunch and quail, and none of it harpy, whatever the braves tell you." },
    { id = "g_back", when = { metBefore = true }, text = "Back for more? Good; a hungry fighter is a bad fighter, and a well-fed one is a regular customer." },
    { id = "g_night", when = { timeOfDay = "night" }, text = "Late for meat, but I'm still here, and so's the ham, so let's not waste the evening." },
  },

  notice = {
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "Tauren don't buy my mutton, and I've stopped asking why, because the last one explained it for an hour. There's quail, though, and nobody's ever been offended by a quail." },
    { id = "n_hunter_pet", cat = "pet", when = { pet = { type = "Beast" } },
      text = "Your {pet} has been staring at my haunches since you came up the path. I don't give scraps away, but I'll sell you some cheap enough." },
    { id = "n_hungry", cat = "hunger", when = { resting = true },
      text = "You've the look of someone who's been living on trail bread. Sit down and eat something that used to walk." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Krond, butcher to Sun Rock, and the only orc for a hundred miles who can dress a mountain goat in the time it takes a tauren to apologise to it. The hunters bring the beasts in and I make them into dinner." },
        { id = "h_orc", when = { race = "Orc" },
          text = "Good to see a proper orc appetite up here, because the tauren eat like birds and the trolls eat things I won't sell. Haunch, then? I can see it in your face." },
        { id = "h_scourge", when = { race = "Scourge" },
          text = "A Forsaken at the butcher's stall. I'll sell to anyone, but if you're buying for the smell, I'd rather not know." },
      },
      again = {
        { id = "h_again", text = "Talk quick, the flies are bad today." },
        { id = "h_again2", text = "Still here? Then you're hungry, or curious, and I can help with both." },
      },
      choices = {
        { text = "Where does the meat come from?", next = "meat" },
        { text = "What do you make of the tauren, Krond?", next = "tauren" },
        { text = "Any harpy on the menu?", next = "harpy" },
        { text = "Let me see what you've got.", next = "BUSINESS" },
        { text = "How did an orc butcher end up on a tauren mountain?", next = "how" },
        { text = "Mirkfallon Lake. What's it like down there?", next = "lake" },
        { text = "What's the worst thing a customer ever asked you to cook?", next = "w5_worst" },
        { text = "I'm not hungry. Farewell.", next = "END" },
      },
    },

    w5_worst = {
      lines = { { id = "w5_worst_l", text = "Harpy. Every brave on this rock asks me at least once, usually after they've been clawed. I tell them a harpy tastes like a buzzard that was angry about something. They don't believe me until they try it. Then they go back to goat." } },
      choices = {
        { text = "You've tried it yourself?", next = "w5_worst2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    w5_worst2 = {
      lines = { { id = "w5_worst2_l", text = "Once, to settle an argument. It's stringy, sour and the feathers get in your teeth no matter how you pluck it. The tauren who lost the argument apologised to the harpy afterward. I laughed so hard I nearly dropped my cleaver." } },
      choices = {
        { text = "So harpy stays off the menu.", next = "BACK", reply = "Off the menu forever, unless the goats run out. And the goats will never run out." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    meat = {
      lines = {
        { id = "me_default", text = "Goats from the high slopes, boar when the hunters go down to the foothills, and mutton that comes up from the Barrens salted, because sheep don't climb. The quail are from Mirkfallon Lake, where they're fat and foolish." },
      },
      choices = {
        { text = "Do you hunt it yourself?", next = "meat_hunt" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    meat_hunt = {
      lines = {
        { id = "mh_default", text = "Not anymore, because my knees gave out on the slopes and the braves are faster. I buy from anyone who brings it in clean, mind, and I can tell when a beast died badly, because it tastes of it." },
        { id = "mh_hunter", when = { class = "HUNTER" }, text = "Not anymore, but a hunter like you could bring me goats and I'd buy them fair. Kill clean, though, because I can taste a bad death, and so can my customers." },
      },
      choices = {
        { text = "A bad death has a taste?", next = "meat_taste" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    meat_taste = {
      big = true,
      lines = {
        { id = "mt_default", text = "Sour and tough, and the tauren say it's the spirit's anger and I say it's the fear in the blood. Either way, kill quick or don't bother bringing it to me." },
      },
      choices = {
        { text = "Then the spirits are right to be angry.", next = "BACK", reply = "Then they'll be angry at the ones who killed it badly, not me. I'm only the butcher, but I'll take a clean kill any day.", fx = { align = { order = 1 } } },
        { text = "It's only meat. Spirits have nothing to do with it.", next = "BACK", reply = "I say so to the tauren, and they shake their heads at me. Kill it quick anyway, because meat with fear in it is meat nobody wants.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    tauren = {
      lines = {
        { id = "ta_default", text = "They thank every beast before they eat it, which I respect, and they don't eat kodo, which I also respect, since I've met kodo. But a tauren once told me my mutton was cruel, and I've been trying to work that out for three winters." },
      },
      choices = {
        { text = "Maybe they meant the way you cut it.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "They honour the beast. You could too.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    harpy = {
      lines = {
        { id = "hp_default", text = "No, and anyone who says otherwise is a liar, because I tried it once when we were short, and it tasted of feathers and spite. The braves still bring them in as a joke, and I throw them off the cliff, which is where they came from." },
      },
      choices = {
        { text = "Fair. I won't bring you any.", next = "BACK", fx = { affinity = 1 } },
        { text = "Farewell, Krond.", next = "END" },
      },
    },
    how = {
      lines = { { id = "hw_default", text = "Walked, mostly. I cooked for a warband in the Barrens until my knees went, and the warchief's people said Sun Rock needed someone who could feed braves on what the mountain gives. Nobody said the mountain gives mostly goat." } },
      choices = {
        { text = "Do you miss the warband?", next = "how2" },
        { text = "A camp can't fight hungry.", next = "BACK", reply = "No, it can't, and that's my war now. The braves come back with goats and tales about harpies, and I keep the pots full." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    how2 = {
      lines = { { id = "hw2_default", text = "I miss the noise of it, and the stories round the fire, but I don't miss the marching. Up here the braves come back with goats and tales about harpies, and Maggran lets me sit in when they talk about the Venture Company. It's a warband, just a slower one." } },
      choices = {
        { text = "And the tauren? Do they eat your cooking?", next = "how3" },
        { text = "Let me ask you about something else, Krond.", next = "BACK" },
      },
    },
    how3 = {
      lines = { { id = "hw3_default", text = "They eat it, and they thank the goat first, and then they ask for seconds, so I've stopped minding the thanking. Tammra Windfield says I have a tauren's heart in an orc's belly, which I think was a compliment." } },
      choices = { { text = "It sounds like one. Something else.", next = "BACK" } },
    },
    lake = {
      lines = { { id = "lk_default", text = "Pretty, cold and full of fish that bite back. The quail nest in the reeds by the shore, and the Venture Company has started dumping something from their mills into the streams that run toward it. The fish taste of oil now, and I won't sell them." } },
      choices = {
        { text = "Has anyone told Maggran about the streams?", next = "lake2" },
        { text = "Oil in the water poisons everything downstream.", next = "BACK", reply = "Everything, aye, and I told Maggran the day I tasted it. He went very quiet, which with Maggran means he's angry." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    lake2 = {
      lines = { { id = "lk2_default", text = "I told him the day I tasted it, and he went very quiet, which with Maggran means he's angry. He's sent word to the druids, and I'm told the night elves at the Peak are just as unhappy, which is the first thing we've agreed on." } },
      choices = {
        { text = "I'm tauren. The water's sacred to us.", next = "lake3", when = { race = "Tauren" } },
        { text = "I had something else on my mind, then.", next = "BACK" },
      },
    },
    lake3 = {
      lines = { { id = "lk3_default", text = "So Kulwia tells me, and so I'm learning. Go and see Maggran, then, and tell him a tauren wants the streams clean as badly as an orc wants his fish. Between the two of us, maybe he'll send more braves." } },
      choices = { { text = "I'll speak to him. Something else.", next = "BACK" } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "Cooked for a warband, then for a camp, and now for a town, so I'm working my way up, aren't I?" } },
    advice = { { id = "tp_ad", text = "Never eat anything the trolls cook without asking what it was first, and then don't eat it anyway." } },
    _none = { { id = "tp_none", text = "Don't know, but if it was meat, I'd know it, so it wasn't meat." } },
  },
}

-- Borand: orc bowyer.
P:NPC {
  key = "borand", id = TODO_NPC("Borand"), name = "Borand", title = "Bowyer",
  bible = "bibles/sun_rock_traders.md", role = "vendor", tier = "service",
  communities = { "sun_rock" }, temper = { "dry", "steady" }, values = { "craft", "practical" },
  notices = { "class", "race", "weary" },
  impression = {
    first = "He took up bows after watching harpies fly over axe-men.",
    third = "{name} met Borand, the orc bowyer of Sun Rock Retreat.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Ah, friend. Bows, arrows, and I'll mend your gear for nothing while you browse." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Bows, arrows, quivers. I'll mend your gear too, if you pay for it." },
    { id = "g_default", text = "Bows, arrows and quivers, and I'll mend what you're wearing while you look. Mind the shavings." },
    { id = "g_back", when = { metBefore = true }, text = "Back from the hunt? Did the last string hold? It should have; I waxed it myself." },
  },

  notice = {
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "At last, a hunter who'll know what they're looking at. Most here buy a bow by the colour." },
    { id = "n_warrior", cat = "class", when = { class = "WARRIOR" },
      text = "A warrior at the bowyer's. You'll want a bow for pulling harpies down off the rocks, which is wise, because they won't come down to your axe on their own." },
    { id = "n_troll", cat = "race", when = { race = "Troll" },
      text = "Darkspear. Your people throw and shoot better than mine, and I'll admit it, which I don't do for many." },
    { id = "n_weary", cat = "weary", when = { durability = { max = 0.3 } },
      text = "That gear's hanging off you in strips. Let me mend it before you buy anything, or you'll be back tomorrow in pieces." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Borand, bowyer. I make bows from mountain ash and sell arrows by the bundle, and I mend armour when the smith's away, which is always, because there isn't one." },
        { id = "h_orc", when = { race = "Orc" },
          text = "Yes, an orc who makes bows, and yes, my father would have spat. My father never had to fight harpies on a cliff, though, so he can keep his opinions." },
      },
      again = {
        { id = "h_again", text = "Stay and talk; I can talk and string at the same time." },
        { id = "h_again2", text = "The glue's drying either way." },
      },
      choices = {
        { text = "An orc bowyer? I'd have thought you'd favour an axe.", next = "why" },
        { text = "What makes a good bow up here?", next = "wood" },
        { text = "Who buys from you?", next = "buyers" },
        { text = "Let me see your stock.", next = "BUSINESS" },
        { text = "What makes a harpy hard to shoot?", next = "harpies" },
        { text = "Why is there no smith at Sun Rock?", next = "smith" },
        { text = "How long does a mountain ash bow take to make?", next = "w5_time" },
        { text = "Farewell, Borand.", next = "END" },
      },
    },

    w5_time = {
      lines = { { id = "w5_time_l", text = "A full season, if you want it to last. Cut the stave in the cold, let it dry for three moons, then shape it slow so the grain doesn't split. The Venture Company cuts the ash down by the hundred. I take one tree a year, and I ask it first." } },
      choices = {
        { text = "You ask the tree?", next = "w5_time2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w5_time2 = {
      lines = { { id = "w5_time2_l", text = "The tauren taught me. I laughed the first time, and then I watched one of their bows outlast mine by ten years. Maybe it's the asking, maybe it's the waiting that goes with it. Either way, my bows don't crack in the cold any more." } },
      choices = {
        { text = "Patience and asking. That's the secret, then.", next = "BACK", reply = "It's two secrets. Both of them take a season to learn." },
        { text = "I'll ask the tree, too, when I make my next bow.", next = "BACK", when = { class = "HUNTER" }, reply = "Good. And if it says no, find another tree." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    why = {
      lines = {
        { id = "wh_default", text = "Harpies, that's why. Three good grunts died on these cliffs with axes in their hands and nothing to swing them at, while the harpies sat on the rocks and laughed. I went and learned the bow the next season." },
      },
      choices = {
        { text = "Did the others mock you for it?", next = "why_mock" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    why_mock = {
      big = true,
      lines = {
        { id = "wm_default", text = "Some did, until I shot a harpy off the rock above their heads. An orc fights with what wins, and anyone who says an axe is more honourable than an arrow hasn't buried enough friends." },
      },
      choices = {
        { text = "Honour is in how you fight, not what you carry.", next = "BACK", reply = "A tauren's answer, and I won't argue with you. I'll keep my bow, and you keep your honour, and we'll both stay alive.", fx = { align = { honor = 1 } } },
        { text = "Winning matters. Honour can wait for the songs.", next = "BACK", reply = "Now you're talking like a soldier, and I'll sell you the best bow I've got. Let the songs say what they like.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    wood = {
      lines = {
        { id = "wd_default", text = "Mountain ash from above the tree line, because it grows slow and bends without breaking. The goblins cut the good stands down for their mills, and I have to climb higher every year to find a stave worth the work." },
      },
      choices = {
        { text = "So the Venture Company costs you too?", next = "wood_venture" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    wood_venture = {
      lines = {
        { id = "wv_default", text = "It costs everyone, but I notice it in my arms when I'm climbing. Tell Maggran's braves to save me any ash they find when they burn a Venture camp, and I'll string them a bow each for it." },
      },
      choices = {
        { text = "I'll tell them, Borand.", next = "BACK", fx = { affinity = 1, learn = { "venture_company" } } },
        { text = "I'd like to talk about something else.", next = "BACK", fx = { learn = { "venture_company" } } },
      },
    },

    buyers = {
      lines = {
        { id = "bu_default", text = "The braves, mostly, and hunters passing through to Desolace, and the odd tauren who'd rather shoot a harpy than fight it. Trolls buy arrows and laugh at my bows, so I charge them full price." },
      },
      choices = {
        { text = "Serves them right.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "Farewell, Borand.", next = "END" },
      },
    },
    harpies = {
      lines = { { id = "hp_default", text = "They don't fly straight, for one, and they scream just before they dive, which makes a young archer flinch. The Bloodfury hold the Charred Vale and the cliffs to the south, and they're cleverer than they look, which isn't saying much." } },
      choices = {
        { text = "How do you teach someone not to flinch?", next = "harpies2" },
        { text = "Clever enough to wait for the scream?", next = "sa_scream" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    sa_scream = {
      lines = {
        { id = "sa_scream_1", text = "Clever enough to scream and not dive, and then to dive without screaming. They learn from every brave they kill, so I make sure my braves learn faster." },
      },
      choices = {
        { text = "I'll watch for the quiet ones.", next = "BACK" },
      },
    },
    harpies2 = {
      lines = { { id = "hp2_default", text = "You don't teach it, you wear it out of them. I take the young braves to the rocks above the camp and let them get screamed at until it's just noise, and then they shoot. The ones who still flinch after a week go back to the axe." } },
      choices = {
        { text = "I'm a hunter. The scream doesn't bother me.", next = "harpies3", when = { class = "HUNTER" } },
        { text = "I'd like to talk about something else, Borand.", next = "BACK" },
      },
    },
    harpies3 = {
      lines = { { id = "hp3_default", text = "Good, then aim low, because they always drop a little before they strike. Take a bundle of my heavy arrows if you're going into the vale, and bring back any of their feathers that aren't too bloody. They fletch well, which is the one useful thing about a harpy." } },
      choices = { { text = "Aim low. Something else.", next = "BACK" } },
    },
    smith = {
      lines = { { id = "sm_default", text = "Would you haul an anvil up a mountain? No smith worth his anvil would, and the tauren here never needed one. Iron comes up from Thunder Bluff when there's room on the kodo, and I make do with leather and wood and a lot of cursing." } },
      choices = {
        { text = "So you mend armour by cursing at it?", next = "smith2" },
        { text = "A bowyer who mends armour is a rare thing.", next = "BACK", reply = "Rare and rough, and the rivets do most of it. I once sewed a grunt's split chest plate back together with kodo leather and wire, and he's still alive." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    smith2 = {
      lines = { { id = "sm2_default", text = "Cursing and rivets, and the rivets do most of it. A grunt from the Barrens once walked up here with his chest plate split down the front, and I sewed it back together with kodo leather and wire. He's still alive, so I call it a success, though it looked terrible." } },
      choices = {
        { text = "Alive and terrible beats dead and handsome.", next = "smith3" },
        { text = "Let me ask you about something else, Borand.", next = "BACK" },
      },
    },
    smith3 = {
      lines = { { id = "sm3_default", text = "I told him so, and he laughed and paid double. If the Horde ever sends a real smith up here, I'll gladly go back to bows and nothing else. Until then, bring me whatever's broken, and don't expect it pretty." } },
      choices = { { text = "Not pretty. Something else.", next = "BACK" } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "Grunt first, bowyer second. The second one keeps more people alive." } },
    advice = { { id = "tp_ad", text = "Shoot harpies when they land, not when they're in the air, because they always land to gloat." } },
    _none = { { id = "tp_none", text = "I don't know. I make bows, so ask me about bows." } },
  },
}
