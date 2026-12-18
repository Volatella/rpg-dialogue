-- Talonbranch Glade's two shopkeepers: Malygen (general goods) and Mylini Frostmoon (weapons).
-- Voice: bibles/talonbranch_trade.md
local P = RPGDialogueAPI:Pack("rpgd.felwood")
local TODO_NPC = P.TODO_NPC

---------------------------------------------------------------------------
-- Malygen, General Goods
---------------------------------------------------------------------------
P:NPC {
  key = "malygen", id = TODO_NPC("Malygen"), name = "Malygen", title = "General Goods",
  bible = "bibles/talonbranch_trade.md", role = "vendor", tier = "service",
  communities = { "talonbranch" }, temper = { "steady", "warm" }, values = { "practical", "kind" },
  notices = { "race", "class" },

  impression = {
    first = "He speaks of clean water the way other people speak of gold.",
    third = "{name} met Malygen, the night elf who keeps the general goods at Talonbranch Glade in northern Felwood.",
  },

  greetings = {
    { id = "g_disp_warm", when = { metBefore = true, disposition = { min = 65 } }, text = "There you are, friend! I put a little extra by for you, as usual. Talonbranch is brighter with you about." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "You'll pay what everyone pays, and you'll check your own change. That's all I'll say." },
    { id = "g_default", text = "Welcome to Talonbranch, friend. Everything on my table came from outside Felwood, so it's safe to eat." },
    { id = "g_horde", when = { faction = "Horde" }, text = "You're a long way from Bloodvenom, and the Sentinels here will be watching you. Buy what you need and keep your weapons sheathed." },
    { id = "g_away", when = { away = 14 }, text = "Back after {away}, and still breathing. Felwood hasn't had you yet, then." },
  },

  notice = {
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "A dwarf! You'll want something stronger than moonwell water, I expect, and I'm sorry to tell you I don't sell it." },
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "A hunter. Don't cook anything you kill in this forest, however hungry you get; buy your meat from me, even at my prices." },
  },

  start = "hello",
  nodes = {
    mn_water = {
      lines = {
        { id = "mnt_default", narr = "He taps a sealed clay jar on the counter as though it were a treasure chest.", text = "From the moonwell, friend, and nowhere else, because every stream in this forest runs green with Jaedenar's filth. We draw a few barrels each dawn with the Sentinels' leave, and I seal it in clay and sell it by the jar. I've seen a Sentinel weep over a single cup of it after a week in the woods." },
      },
      choices = {
        { text = "Does the moonwell ever run low?", next = "mn_wa_low" },
        { text = "You sell it by the jar?", next = "mn_wa_jar" },
        { text = "Clean water should be given freely to anyone who asks.", next = "mn_wa_free", fx = { align = { light = 1 } } },
        { text = "Charge what it's worth. Charity won't pay for the carts.", next = "mn_wa_sell", fx = { align = { light = -1 } } },
        { text = "Let's turn to something else.", next = "BACK" },
      },
    },
    mn_wa_low = {
      lines = { { id = "mnwalow_default", text = "Not yet, Elune be thanked, but last summer the water dropped a hand's width and nobody could tell me why. I didn't sleep for a week. If that well fails, Talonbranch empties within a month, and Felwood forgets us for good." } },
      choices = {
        { text = "Then I'll drink sparingly while I'm here.", next = "BACK", reply = "Bless you for it. Most travellers wash their boots in it, and I have to bite my tongue.", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    mn_wa_jar = {
      lines = { { id = "mnwajar_default", text = "I used to fill waterskins, and people took more than they needed and poured the rest on the ground. I couldn't stand to watch it. A jar makes them think. The coin pays the potter in Astranaar who makes the jars, so it all comes out even." } },
      choices = {
        { text = "Clever, and a little stern.", next = "BACK", reply = "Felwood makes everyone a little stern, friend. I used to be the soft one in my family." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    mn_wa_free = {
      lines = { { id = "mnwafree_default", text = "I give it free to the Sentinels and to anyone who comes in sick from the woods, and I've never charged a druid. But if I gave it to every passing traveller, the well would be low by autumn, and I'd have nothing left for the ones who truly need it." } },
      choices = {
        { text = "Then keep giving where it matters most.", next = "BACK", reply = "That's all I try to do. It's good to hear someone else say it.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    mn_wa_sell = {
      lines = { { id = "mnwasell_default", text = "You sound like a goblin, friend, though I'll admit the goblins wouldn't be wrong. Still, I'll not grow rich on the one clean thing left in Felwood, or my grandmother would come back from Elune's side to scold me." } },
      choices = {
        { text = "A fair price isn't getting rich.", next = "BACK", reply = "No, it isn't, and a fair price is what I charge. Not a copper over." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I'm Malygen, and I keep the stores for Talonbranch Glade: bread, water, bags, flint and tinder, and a few recipes for anyone who can cook. It all comes up the road from Ashenvale or across from Darkshore, because nothing that grows in Felwood is fit to put in your mouth." },
        { id = "h_druid", when = { class = "DRUID" },
          text = "A druid of the Circle? Then you know why I don't sell anything picked in this forest. The moonwell keeps our corner clean, but the rest of Felwood would poison a bear." },
      },
      again = {
        { id = "h_again", text = "Something else you need, friend?" },
        { id = "h_again2", text = "Customers are rare enough up here." },
      },
      choices = {
        { text = "Where does Talonbranch get its clean water?", next = "mn_water" },
        { text = "It's good of you to keep the glade supplied.", next = "BACK", reply = "Someone must, and the Sentinels would starve if they had to cook for themselves.", fx = { align = { honor = 1 } } },
        { text = "I'd sooner forage than pay these prices.", next = "BACK", reply = "Forage in Felwood, then, and come back when the berries have made you sick.", fx = { align = { honor = -1 } } },
        { text = "What's Talonbranch Glade like?", next = "glade" },
        { text = "How do you get supplies up here?", next = "supplies" },
        { text = "Is the forest food really so bad?", next = "food" },
        { text = "Let me see your goods.", next = "BUSINESS" },
        { text = "Who are the two drivers you lost?", next = "drivers" },
        { text = "Do the Horde at Bloodvenom ever trade with you?", next = "bloodvenom" },
        { text = "What would you sell if the forest were clean?", next = "w_clean" },
        { text = "Farewell, Malygen.", next = "END" },
      },
    },
    glade = {
      lines = {
        { id = "g_glade", text = "Small and stubborn, like most things kaldorei that are still standing in Felwood. We have the moonwell, a few Sentinels, Mishellena's hippogryphs and Golhine to teach the druids, and that's about all of us." },
      },
      choices = {
        { text = "Is a post here worth holding at all?", next = "glade_why" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    glade_why = {
      big = true,
      lines = {
        { id = "gw_default", text = "Some in Darnassus say Felwood is lost and we should stop spending lives on it. I understand them. I don't agree. Leave, and the forest forgets it was ever ours, and so do we." },
      },
      choices = {
        { text = "You're right to hold on. This land is worth it.", next = "BACK", reply = "Thank you, and I'll keep holding as long as there's breath in me. My grandmother sold honey in this glade when it was green.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Darnassus has a point. Spend your lives where they count.", next = "BACK", reply = "I can't fault them, not really. But someone has to stay, or the forest will forget us entirely.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    supplies = {
      lines = {
        { id = "s_default", text = "Carts from Ashenvale when the road's clear, and hippogryphs when it isn't. The riders hate carrying flour sacks, so I pay them in sweet bread, which they eat on the way, so I order more flour." },
      },
      choices = {
        { text = "Is the road dangerous?", next = "road" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    road = {
      lines = {
        { id = "r_default", text = "Between the satyrs at Jadefire Run, the Deadwood and the beasts gone wrong in the woods, every cart that arrives feels like a small miracle. I've lost two drivers this year, and I knew both their families." },
      },
      choices = {
        { text = "I'm sorry. I'll watch the road when I travel it.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    food = {
      lines = {
        { id = "f_default", text = "Worse. I've seen a Sentinel eat a handful of berries from beside the Bloodvenom River and spend three days seeing things that weren't there. The deer taste of rust, and the water tastes of nothing at all, which is somehow the most frightening part." },
      },
      choices = {
        { text = "Will it ever be clean again?", next = "food_clean" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    food_clean = {
      big = true,
      lines = {
        { id = "fc_default", text = "The Emerald Circle believes so, and the druids at the sanctuary plant something new every day. I'll believe it when I can sell a Felwood apple without lying about where it came from." },
      },
      choices = {
        { text = "Have faith. The druids will mend it in time.", next = "BACK", reply = "I'll try, and I'll keep stocking the clean apples from Ashenvale until then. Faith is easier on a full stomach.", fx = { align = { order = 1 } } },
        { text = "Waiting won't fix it. Burn out the rot and replant.", next = "BACK", reply = "Some say that, and the druids flinch every time. Fire is how this forest started dying, after all.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    drivers = {
      lines = { { id = "dv_default", text = "Lerian, who'd been driving the Ashenvale road since before I came, and a young one named Aeradyn on his second run. The Deadwood took them both near Jadefire Run, and the cart came in on its own a day later, with the horse half mad from what it had seen." } },
      choices = {
        { text = "Who drives the road now?", next = "drivers2" },
        { text = "Who rides with the carts now? The road ought to have an escort.", next = "drivers2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    drivers2 = {
      lines = { { id = "dv2_default", text = "Whoever I can pay, and the Sentinels ride with them when they can be spared, which isn't often. I'd rather go without bread than lose a third driver, so on bad weeks I ask Mishellena for her hippogryphs and we live on what they can carry." } },
      choices = { { text = "That's a hard choice. Something else.", next = "BACK" } },
    },
    bloodvenom = {
      lines = { { id = "bv_default", text = "Trade? No. They have their own supplies coming in from somewhere, and the Sentinels would never allow it. But I've seen their scouts on the ridge, watching the same satyrs we watch, and I've wondered more than once whether they eat any better than we do." } },
      choices = {
        { text = "Maybe they're as hungry as you are.", next = "bloodvenom2" },
        { text = "The Sentinels are right not to trust them.", next = "bloodvenom2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    bloodvenom2 = {
      lines = { { id = "bv2_default", text = "Perhaps. Felwood doesn't care who's hungry, friend, it starves everyone the same. I keep my shelves for my own people and I don't apologise for it, but I don't wish the forest on anyone either." } },
      choices = {
        { text = "I'm Horde. Bloodvenom eats no better, believe me.", next = "BACK", when = { faction = "Horde" }, reply = "Then we share at least one misery. Buy what you need and go carefully past the Sentinels.", when = { faction = "Horde" } },
        { text = "I have another question for you, Malygen.", next = "BACK" },
      },
    },
    w_clean = {
      lines = {
        { id = "w_clean_default", text = "Fresh fruit, friend, from the trees outside my door, instead of bread hauled up from Ashenvale. I used to sell nightberries by the basket before the forest turned. Now I can't even look at the berry bushes without thinking of the Sentinel who ate from them." },
      },
      choices = {
        { text = "What happened to her?", next = "w_clean2" },
        { text = "Nightberries. I'd like to taste one.", next = "BACK", reply = "So would I, friend, but not until the druids say they're clean. I've seen what they did to the last one who tried." },
      },
    },
    w_clean2 = {
      lines = {
        { id = "w_clean2_default", text = "She lived, thanks to the Emerald Circle, but her hands still shake. She comes by for bread every week and never looks at the bushes. When the druids say the berries are clean again, I'll give her the first basket, and I won't charge her a copper." },
        { id = "w_clean2_w1", when = { class = "DRUID" }, text = "You're of the Circle, so you might be the one who tells me the berries are safe. Come back when you are sure, and not a day sooner." },
      },
      choices = {
        { text = "I'll hold you to that basket.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "I'd like to talk about something else, Malygen.", next = "BACK" },
      },
    },
  },

  topics = {
    cenarion_circle = { { id = "tp_cc", text = "The Circle's druids buy half my bandages. I've stopped asking what they need them for." } },
    satyrs = { { id = "tp_sat", text = "They've taken Jadefire Run and they raid the road from there. I'd pay a good deal to never hear one laugh again." } },
    _none = { { id = "tp_none", text = "I sell bread, friend, not answers. Try the Sentinels." } },
  },
}

---------------------------------------------------------------------------
-- Mylini Frostmoon, Weapon Merchant
---------------------------------------------------------------------------
P:NPC {
  key = "mylini", id = TODO_NPC("Mylini Frostmoon"), name = "Mylini Frostmoon", title = "Weapon Merchant",
  bible = "bibles/talonbranch_trade.md", role = "vendor", tier = "service",
  communities = { "talonbranch" }, temper = { "proud", "sharp" }, values = { "craft", "brave" },
  notices = { "class" },

  impression = {
    first = "She thinks Felwood is hard on steel and harder on its holders.",
    third = "{name} met Mylini Frostmoon, the sharp-eyed weapon merchant of Talonbranch Glade.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Ah, you. Let me see your blade. Yes, you've kept it well, as I knew you would. What can I sell you today?" },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Your blade's a disgrace, and I doubt you'll listen. Buy something or move along." },
    { id = "g_default", text = "Let me see your blade. No, really, let me see it; I can tell a lot about someone from their edge." },
    { id = "g_worn", when = { durability = { max = 0.3 } }, text = "Elune's mercy, what have you been hitting with that? Put it on the counter before it falls apart in your hand." },
    { id = "g_horde", when = { faction = "Horde" }, text = "I don't sell steel to the Horde, and I'd think twice before drawing yours in this glade. Move along." },
  },

  notice = {
    { id = "n_warrior", cat = "class", when = { class = "WARRIOR" },
      text = "A warrior, and you hold yourself like someone who's broken a few weapons in their time. That's good for my business and, I hope, bad for the satyrs." },
    { id = "n_rogue", cat = "class", when = { class = "ROGUE" },
      text = "You keep your hands where I can't see them, which I'll take as habit rather than intent. I sell daggers, if you're running short." },
  },

  start = "hello",
  nodes = {
    mgl_glaive = {
      lines = {
        { id = "mgl_glaive_l", narr = "She laughs once, short and sharp, and sets down her whetstone.", text = "Never, and anyone who offers you one is selling a fake or a dead Sentinel's weapon. The Sentinels give the glaive to their own, and it is not mine to sell. I can sharpen one, if a Sentinel trusts me with it, and that is as close as a merchant ever gets." },
      },
      choices = {
        { text = "Have you ever thrown one yourself?", next = "mgl_throw" },
        { text = "What makes a glaive so special?", next = "mgl_special" },
        { text = "Some weapons should belong to the Sentinels alone.", next = "mgl_keep", fx = { align = { order = 1 } } },
        { text = "A good weapon should go to anyone who can use it.", next = "mgl_free", fx = { align = { order = -1 } } },
        { text = "Let me ask about something else, Mylini.", next = "BACK" },
      },
    },
    mgl_throw = {
      lines = { { id = "mgl_throw_l", text = "Once, years ago, on a dare from a Sentinel who should have known better. It came back to me exactly as it was meant to, and I was so pleased with myself that I forgot to catch it. I still have the scar on my forearm, and she has never stopped laughing about it." } },
      choices = {
        { text = "That sounds like a lesson well learned.", next = "BACK", reply = "Learned, and paid for in blood. The best kind of lesson, or so they tell me.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    mgl_special = {
      lines = { { id = "mgl_special_l", text = "The balance, mostly. A glaive's blades must agree with one another, and if one is a hair heavier, it wobbles in the air and falls short. Our smiths spend longer weighing a glaive than forging it, and the finest are blessed under the moon before they are given." } },
      choices = {
        { text = "No wonder you won't sell them.", next = "BACK", reply = "I couldn't, even if I wanted to. And I don't want to.", fx = { affinity = 1 } },
        { text = "Let's move on to something else.", next = "BACK" },
      },
    },
    mgl_keep = {
      lines = { { id = "mgl_keep_l", text = "You've seen what happens when the wrong hands take a Sentinel's weapon, then. The satyrs here would like nothing better than to throw our own glaives back at us. Some things are not merchandise, however good the coin." } },
      choices = {
        { text = "Your people are wise to guard them.", next = "BACK", reply = "Wise, or proud. With my people it is often hard to tell the difference.", fx = { affinity = 1 } },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    mgl_free = {
      lines = { { id = "mgl_free_l", text = "I've heard that from more than one outsider, usually while they were eyeing a Sentinel's belt. A blade is only as good as the training behind it, and a glaive thrown by an untrained hand is more danger to the thrower than to the foe. Ask my forearm." } },
      choices = {
        { text = "Point taken.", next = "BACK", reply = "Good. Now, may I interest you in something with a handle?", fx = { affinity = 1 } },
        { text = "Something else, then.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I'm Mylini Frostmoon, and I sell swords, axes, maces and staves to whoever is brave or foolish enough to fight in this forest. I keep everything well oiled, because the damp in Felwood eats an edge in a week if you let it." },
        { id = "h_hunter", when = { class = "HUNTER" },
          text = "A hunter. Most of you want bows from the glade's bowyers, but the beasts here don't always die from arrows, so you might want something for when they get close." },
      },
      again = {
        { id = "h_again", text = "Anything else, or shall I get back to my whetstone?" },
        { id = "h_again2", text = "The blades aren't going anywhere." },
      },
      choices = {
        { text = "Do you ever sell moonglaives?", next = "mgl_glaive" },
        { text = "A fighter should honor the blade that keeps them alive.", next = "BACK", reply = "Exactly. Neglect a weapon and it will fail you on the worst day of your life.", fx = { align = { honor = 1 } } },
        { text = "Blades break. I'll buy another when this one does.", next = "BACK", reply = "And it will break at the worst possible moment. Go on, then.", fx = { align = { honor = -1 } } },
        { text = "Felwood ruins steel? How?", next = "steel" },
        { text = "Who buys weapons out here?", next = "buyers" },
        { text = "What should I fight with here?", next = "advice" },
        { text = "Show me your weapons.", next = "BUSINESS" },
        { text = "That humming sword in the back. Can I see it?", next = "sword" },
        { text = "Where does your steel come from?", next = "forge" },
        { text = "How do you keep steel clean in Felwood?", next = "w_clean" },
        { text = "I'll be going, Mylini.", next = "END" },
      },
    },
    steel = {
      lines = {
        { id = "s_default", text = "The water's tainted and so is the air, and both get into everything. A blade that's been through a few satyrs comes back stained green along the fuller, and you can scrub until your hands bleed and it won't come out." },
      },
      choices = {
        { text = "Is that stain dangerous?", next = "stain" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    stain = {
      big = true,
      lines = {
        { id = "st_default", text = "I don't know, and that's what bothers me. I've a sword in the back I won't sell because it's drunk so much fel blood it hums at night, and some would say I should melt it down, and others would pay me a fortune for it." },
      },
      choices = {
        { text = "Melt it down. Nothing good comes of fel steel.", next = "BACK", reply = "Perhaps you're right, and perhaps I should. But I can't bring myself to destroy something so well made.", fx = { align = { light = 1 } } },
        { text = "A weapon that hums is still a weapon. Sell it.", next = "BACK", reply = "Not to anyone who'd want it, and not to anyone I'd trust with it. It stays in the back until I decide.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    buyers = {
      lines = {
        { id = "b_default", text = "Sentinels mostly, and adventurers on their way to Jaedenar, and the occasional dwarf who's lost his axe in a Deadwood and wants to go back for it. I sell the same steel to all of them and pray it's enough." },
      },
      choices = {
        { text = "Do many come back for more?", next = "buyers_back" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    buyers_back = {
      lines = {
        { id = "bb_default", text = "Some, with their blades notched and their faces older. The ones who don't come back I try not to count, because I'd stop selling to anyone if I did." },
      },
      choices = {
        { text = "I'll make sure to come back.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    advice = {
      lines = {
        { id = "a_default", text = "Something heavy for the corrupted beasts, because they don't feel pain the way they ought to, and something quick for the satyrs, because they're faster than they look. If you can only carry one, take the heavy one and duck." },
      },
      choices = {
        { text = "What about the furbolgs?", next = "advice_furbolg" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    advice_furbolg = {
      big = true,
      lines = {
        { id = "af_default", text = "The Deadwood fight like cornered bears, and they were people once, which some find hard. I tell my customers to strike fast and not think about it until afterwards, and some of them tell me I'm cold." },
      },
      choices = {
        { text = "You're not cold. Mercy is a quick death.", next = "BACK", reply = "Most days, that's enough to sleep on. A quick end is the kindest thing I can sell.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "Every life deserves a thought, even a mad one's.", next = "BACK", reply = "I give it one every time, afterwards. But a thought in the middle of a fight gets you killed.", fx = { align = { honor = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    sword = {
      lines = { { id = "sw_default", text = "You can look, from there. It was a Sentinel's blade, carried into Jaedenar three times and back twice, and the third time someone else carried it back. Listen close and you'll hear it, a low sound like a hornet in a jar." } },
      choices = {
        { text = "Shouldn't it go back to her family?", next = "sword2" },
        { text = "A blade like that should be melted down.", next = "sword2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    sword2 = {
      lines = { { id = "sw2_default", text = "Her family didn't want it, and I don't blame them. Golhine thinks the fel in it could be drawn out with time and moonwell water, and every full moon the druid sits with it a while. It hums a little less each month, or I tell myself it does." } },
      choices = { { text = "I hope it falls silent. Something else.", next = "BACK" } },
    },
    forge = {
      lines = { { id = "fg_default", text = "Darnassus, mostly, by way of Auberdine and the long road through Ashenvale. A smith in Astranaar sends me what Darnassus won't, and I finish it here, though there's no forge worth the name in the glade. I grind and oil and pray, mostly." } },
      choices = {
        { text = "Do dwarven blades fare better in the damp?", next = "forge2" },
        { text = "Grinding and praying. That's honest work.", next = "BACK", reply = "It's honest, and it's slow, and in this damp the praying does about as much as the grinding." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    forge2 = {
      lines = { { id = "fg2_default", text = "They hold an edge, I'll give the dwarves that, but they rust like any other, and they're heavy as sin. A dwarf came through last season and laughed at my swords, and then he bought one, because his axe had gone green from haft to blade." } },
      choices = {
        { text = "I'm a dwarf. Our axes don't go green.", next = "BACK", when = { race = "Dwarf" }, reply = "Give it a month in Felwood, and we'll see. Come back when it does, and I'll be gracious about it.", when = { race = "Dwarf" } },
        { text = "Let me ask you about something else, Mylini.", next = "BACK" },
      },
    },
    w_clean = {
      lines = {
        { id = "w_clean_default", text = "Oil, three times a day, and a wax made from the beeswax the Emerald Circle sends up, which the damp can't seem to get through. I tried the dwarves' grease once, and it turned green in a week. The forest eats anything it doesn't recognise." },
      },
      choices = {
        { text = "And the beeswax holds?", next = "w_clean2" },
        { text = "Three times a day is a lot of work.", next = "BACK", reply = "It is, but a blade I sell in Felwood has to outlast the forest, and the forest never rests." },
      },
    },
    w_clean2 = {
      lines = {
        { id = "w_clean2_default", text = "Mostly. The bees are from the Sanctuary's own hives, fed on cleansed flowers, and whatever is in them keeps the taint off. I can't prove it, and Golhine thinks I'm superstitious. But my stock doesn't rust, and his does." },
        { id = "w_clean2_w1", when = { class = "WARRIOR" }, text = "You'll take a blade into Jaedenar, I expect. Wax it before you go, and again when you come out, and don't skip the second time." },
      },
      choices = {
        { text = "Wax before and after.", next = "BACK", fx = { trait = { cautious = 1 } } },
        { text = "Can we turn to something else, Mylini?", next = "BACK" },
      },
    },
  },

  topics = {
    satyrs = { { id = "tp_sat", text = "Fast and nasty, and their hides turn a cheap blade. Buy a good one." } },
    furbolgs = { { id = "tp_fb", text = "The Timbermaw are decent folk, I'm told. The Deadwood have blunted more of my blades than anything else in this forest." } },
    _none = { { id = "tp_none", text = "If it isn't about steel, I'm the wrong elf to ask." } },
  },
}
