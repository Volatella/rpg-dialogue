-- Astranaar's shopkeepers (0.39.0): Haljan Oakheart's general goods, Xai'ander's weapons,
-- Aeolynn the clothier and Maliynn's food and drink. Voices: bibles/unsung.md.
local P = RPGDialogueAPI:Pack("rpgd.ashenvale")
local TODO_NPC = P.TODO_NPC

-- Haljan Oakheart: general goods in Astranaar.
P:NPC {
  key = "haljan", id = TODO_NPC("Haljan Oakheart"), name = "Haljan Oakheart", title = "General Goods",
  bible = "bibles/unsung.md", role = "vendor", tier = "service",
  communities = { "astranaar" }, temper = { "steady", "plainspoken" }, values = { "community", "endurance" },
  notices = { "weary", "lock_steed" },
  impression = {
    first = "He is the sort a village under siege leans on.",
    third = "{name} met Haljan Oakheart, who keeps Astranaar supplied through the war.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Ishnu-alah, friend! Come in. I've set aside what you need, at the old price." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Come in off the bridge. Buy what you need, and go." },
    { id = "g_default", text = "Ishnu-alah, and come in off the bridge. Whatever you need for the road, I likely have it, or I'll have it when the next cart gets through." },
    { id = "g_back", when = { metBefore = true }, text = "Back in one piece. Good; I like customers who come back." },
  },

  notice = {
    { id = "n_weary", cat = "weary", when = { durability = { max = 0.3 } },
      text = "You look like you've been dragged through the Thistlefur's whole hold and back. Sit a moment before you buy anything." },
    { id = "n_lock_steed", cat = "lock_steed", when = { aura = { 5784, 23161 } },
      text = "Your horse left hoofprints burned into the bridge planks, and the Sentinels will ask me about them before they ask you. Next time, lead it across, if a horse made of fire can be led." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "More each week, but I keep the shelves stocked all the same. A shaman's lightning would help the carts get through." } },
      choices = {
        { text = "Then I'll guard the carts, Haljan.", next = "BACK", reply = "Thank you, friend. The drivers will sleep better knowing it, and so will I.", fx = { align = { order = 1 } } },
        { text = "Let the soldiers guard carts. I'm not a wagon guard.", next = "BACK", reply = "Fair enough, and I'll not hold it against you. The soldiers are stretched thin, but they'll manage.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "It reaches everything, because every cart the orcs turn back is flour and thread that never arrives. The druids tell me the forest will outlast the Warsong, and I believe them, but the forest doesn't bake bread." } },
      choices = {
        { text = "Then the Sentinels must hold the roads, whatever it costs.", next = "BACK", reply = "They're trying, Elune knows, and I'll not fault them. But the roads are long and the Sentinels are few.", fx = { align = { order = 1 } } },
        { text = "Then trade with whoever can get through, goblins included.", next = "BACK", reply = "I've thought of it, and I'd not tell the Sentinels so. Bread is bread, whoever carries it.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Many of them this season, and the rest arrive late and short. The Sentinels can't guard every cart, so when a warrior's going the same way I ask, and most of them are good enough to say yes." } },
      choices = {
        { text = "I'll guard your carts. Astranaar needs its bread.", next = "BACK", reply = "Thank you. Astranaar will eat because of you, and I'll remember it.", fx = { align = { honor = 1 } } },
        { text = "I'm no cart guard. Hire someone.", next = "BACK", reply = "I've tried, and nobody's for hire this season. I'll ask the next one.", fx = { align = { honor = -1 } } },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Scarcer every season, because the logging drives the stags deeper and the wolves follow them. The hunters who bring meat to Astranaar walk twice as far as they used to, and I don't know how much farther they can go." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Scarcer every season, because the logging drives the stags deeper and the wolves follow them. Your {pet} looks well fed, at least, so keep it close on the roads, because the Warsong have no love for elven beasts." },
      },
      choices = {
        { text = "I'll hunt farther so Astranaar eats.", next = "BACK", reply = "Then Astranaar will eat, and the hunters will thank you. Walk carefully out there.", fx = { align = { honor = 1 } } },
        { text = "Scarce game means better prices for me.", next = "BACK", reply = "Better prices for you, perhaps, and hungrier children for us. I'd ask you to think on that.", fx = { align = { honor = -1 } } },
        { text = "I had another question.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "No, but I've learned not to guess, and a wise shopkeeper counts the shelves either way. If you want to be useful, find out which of the Warsong scouts has been watching my carts on the eastern road, and I'll count you a friend." } },
      choices = {
        { text = "I'll find the scout and drive him off in the open.", next = "BACK", reply = "Good, and in the open, the way Astranaar likes. Thank you.", fx = { align = { honor = 1 } } },
        { text = "I'll find him, and his own camp will lose a cart.", next = "BACK", reply = "That's a bit more than I asked for, friend. But I'll not weep over a Warsong cart.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "I'd settle for someone who could ride beside them and turn the Warsong's arrows, because my drivers are carters and not soldiers. The Sentinels can't guard every cart, and the hippogryphs carry too little to feed a whole town." } },
      choices = {
        { text = "I'll ride with your next cart and keep it safe.", next = "BACK", reply = "Thank you, and the driver will be glad of it. He's a carter, not a hero.", fx = { align = { light = 1 } } },
        { text = "Carts are your trouble, Haljan, not mine.", next = "BACK", reply = "Mine to carry, then, and I'll keep carrying them. But I'll remember who helped and who didn't.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Often enough that I keep a cot in the back for them. If you're in Astranaar a while, I'd be glad to send for you when the next cart limps in." } },
      choices = {
        { text = "Send for me whenever a cart comes in hurt.", next = "BACK", reply = "Thank you, priest. I'll send a runner the moment one comes in.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "I'm not staying long enough to be your healer.", next = "BACK", reply = "That's fair, and I'll not keep you. The cot's here if you change your mind.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "I'd not say no, though I can't pay a paladin's worth for it. It's plain work, keeping bread on the shelves, but a village under siege lives or dies by it." } },
      choices = {
        { text = "I'll ride escort. Plain work is still good work.", next = "BACK", reply = "You're the first to offer. Thank you, paladin.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I didn't come here to guard bread carts.", next = "BACK", reply = "Few do, but someone has to, and the bread doesn't care who guards it. I'll find someone.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Likely none, but the Sentinels buy their bread from me, and if one of them smells sulphur on a loaf I'll lose their trade by morning. With the Warsong turning back my carts already, I can't afford that." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Likely none, but the Sentinels buy their bread from me, and your demon is breathing sulphur right over my loaves as we speak. With the Warsong turning back my carts already, I can't afford to lose the Sentinels, so stand it away from the counter." },
      },
      choices = {
        { text = "Right, then. It can wait outside.", next = "BACK", reply = "Thank you. It's not about you, friend; it's about the Sentinels' noses.", fx = { align = { order = 1 } } },
        { text = "The Sentinels can learn to tolerate my kind.", next = "BACK", reply = "They might, in a few centuries. Until then, please, outside.", fx = { align = { order = -1 } } },
        { text = "I had another question.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I am Haljan Oakheart, and I keep the general goods here in Astranaar: bread, water, bags and thread. With the orcs on the roads, my days go to getting the goods here at all, and my nights to praying to Elune that they stay." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" },
          text = "I keep my eye on the satchels when your sort come in, no offence meant, because a shop under siege can't spare a single loaf. If you're buying, though, you're as welcome as anyone." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" },
          text = "You're a mage, and you'll travel light, I expect, though even mages need thread and a good bag. If you know a spell that keeps the Warsong off my eastern road, you'd be the most popular person in Astranaar." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "If you're heading out on the roads with that blade, you could do worse than keep an eye on my supply carts while you're at it." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "You'll want food for the road, hunter, and something for your companion, and I've both." },
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "Thank Elune, a priest, because too many of the carts that make it here come in with someone hurt aboard, and I'm no healer." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "A paladin! The carts could use one riding alongside them, because the Warsong have turned back more than I'd like." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Alliance" }, text = "There's moss on your boots, druid, so I'd guess you came through the woods instead of along the road, and I wish my supply carts could do the same." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" }, text = "I'll sell you thread and bread like anyone else, though I'd ask you not to bring your companion in among the flour sacks." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "Shaman, the supply carts keep getting turned back by the Horde, but I keep Astranaar stocked all the same, and perhaps your spirits might guard the carts." },
      },
      again = {
        { id = "h_again", text = "Something else? Ask away." },
        { id = "h_again2", text = "Plenty of time between carts. The last one came in with a wheel off and furbolg teeth marks in the flour sacks." },
      },
      choices = {
        { text = "Keeping Astranaar stocked keeps it alive.", next = "BACK", reply = "It does. Every bag and loaf matters.", fx = { align = { order = 1 } } },
        { text = "Astranaar can supply itself from the forest.", next = "BACK", reply = "With what? The forest is full of orcs.", fx = { align = { order = -1 } } },
        { text = "Show me your goods.", next = "BUSINESS" },
        { text = "How do supplies reach Astranaar?", next = "supply" },
        { text = "Astranaar seems safe enough.", next = "safe" },
        { text = "Who keeps your carts coming, these days?", next = "helpers" },
        { text = "Do Astranaar's folk mind outlanders like me?", next = "xout_h", when = { race = { "Human", "Dwarf", "Gnome" } } },
        { text = "Do you really think I'd rob a village under siege?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "Is there a spell that could help your carts?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "The Warsong seem to be raiding your supply carts, Haljan.", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "Is game scarce now the Warsong are cutting the forest?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "Do the supply carts come in with wounded often?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Should I ride escort for your supply carts?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Has the war with the Warsong reached your shelves, Haljan?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "What harm would my companion do among your flour?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "Are the Warsong raiding your supply carts, Haljan?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Goodbye, Haljan.", next = "END" },
      },
    },
    supply = {
      lines = {
        { id = "su_default", text = "By cart from Maestra's Post in the north and by hippogryph when the carts can't make it. Lately the Warsong have been watching the eastern road, so more comes by air than I'd like, because hippogryphs don't carry much flour." },
      },
      choices = {
        { text = "I'd guess the Horde have attacked your carts.", next = "supply2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    supply2 = {
      lines = {
        { id = "su2_default", text = "Twice this season, and both times the drivers ran for the trees and lived, which is all I asked of them. The flour was lost, but flour can be replaced, and a driver cannot." },
      },
      choices = {
        { text = "The Horde should pay for every cart.", next = "BACK", reply = "It should, and I'd send them the bill if I could. But they'd laugh at it.", fx = { align = { light = -1 }, learn = { "warsong" } } },
        { text = "Lives first. You chose rightly.", next = "BACK", reply = "It helps to hear it. Flour can be bought again; drivers can't.", fx = { align = { light = 1 }, affinity = 1, learn = { "warsong" } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    -- Kaldorei factions: Haljan is grateful for the outlanders who keep Astranaar fed.
    helpers = {
      lines = {
        { id = "hp_default", key = true,
          text = "Outlanders, mostly, and I'll say it louder than some here would like. Feero Ironhand walks my carts up from Maestra's Post when no Sentinel can be spared, a dwarf from the Wetlands sent me new harness when the Warsong burned mine, and half the travelers who cross that bridge stop to help unload." },
      },
      choices = {
        { text = "Not everyone in Astranaar sounds so grateful.", next = "helpers2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    helpers2 = {
      lines = {
        { id = "hp2_default", text = "No, and I understand them. Raene has buried scouts and Xai'ander his brother, and Aeolynn would have the whole forest empty again if she could. But I watched a human carter take a Warsong arrow meant for my driver, and I'll not hear a word against his people in my shop." },
      },
      choices = {
        { text = "Grief is no excuse for ingratitude.", next = "BACK", reply = "That's harder than I'd put it, but I'll not argue. Gratitude costs nothing, and it buys a great deal.", fx = { align = { honor = 1 }, opinion = { alliance = "trust" } } },
        { text = "Grief earns them their anger. Let them keep it.", next = "BACK", reply = "It earns them that, and I don't begrudge them a drop of it. I only ask that they save it for the Warsong.", fx = { align = { honor = -1 } } },
        { text = "What happened to the carter?", next = "helpers3" },
      },
    },
    helpers3 = {
      lines = {
        { id = "hp3_default", text = "He lived, thanks to Kimlya's broth and a priestess from the moonwell, and he went home to Stormwind with a limp and a story. He writes at the turn of every season to ask after my driver, and I read the letters aloud at the counter whether anyone asks me to or not." },
      },
      choices = {
        { text = "That's a good story to keep telling.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xout_h = {
      lines = {
        { id = "xo_default", text = "Some do, and they'll be perfectly polite to your face, which is how kaldorei mind things. Me, I'd rather have you on the bridge than not, because the Sentinels can't be everywhere and the Warsong very nearly are." },
      },
      choices = {
        { text = "Glad to hear it, Haljan.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    safe = {
      lines = {
        { id = "sa_default", text = "Safer than anywhere else in Ashenvale, with Lake Iris all around and the Sentinels on the bridges. But I keep a bow behind the counter all the same, and so does everyone else in town." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK", fx = { learn = { "sentinels" } } },
      },
    },
  },

  topics = {
    warsong = { { id = "tp_ws", text = "The Warsong watch the eastern road now. My carts go north and around." } },
    background = { { id = "tp_bg", text = "I keep the general goods in Astranaar. I've done it since before the orcs came to the forest." } },
    advice = { { id = "tp_ad", text = "Keep enough food for two days, even on a short trip. The roads here get closed without warning." } },
    thrall = { { id = "tp_thrall", text = "The orcs' warchief seems a reasonable sort, from the stories. I'd like him a good deal more if his Warsong stopped cutting my neighbours' trees." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "The Darkmoon Faire sells trinkets that fall apart by the time you get home. I sell honest supplies that don't, and I still sell less." } },
    blackfathom = { { id = "tp_blackfathom", text = "Folk heading to Blackfathom buy rope, torches and extra bread. I've stopped asking what they need the rope for." } },
    _none = { { id = "tp_none", text = "Can't say I know. Ask Sentinel Thenysil; she hears everything, and has for longer than I've kept this shop." } },
  },
}

-- Xai'ander: weaponsmith in Astranaar.
P:NPC {
  key = "xaiander", id = TODO_NPC("Xai'ander"), name = "Xai'ander", title = "Weaponsmith",
  bible = "bibles/unsung.md", role = "vendor", tier = "service",
  communities = { "astranaar" }, temper = { "intense", "grim" }, values = { "defense", "vigilance" },
  prejudice = { class = "WARLOCK", amount = 13, why = "Forged blades for Sentinels who died on Warsong axes; blames demon-craft for the orcs' rage." },
  notices = { "class", "race", "lock_taint" },
  impression = {
    first = "His blades are good, and his anger at the orcs is close.",
    third = "{name} met Xai'ander, Astranaar's grim weaponsmith.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "You. Good. Let me show you a blade worthy of you." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "I've forged blades for Sentinels who died. I'd rather not forge one for you." },
    { id = "g_prejlock1", when = { prejudiced = true }, text = "I've forged blades for Sentinels who died on Warsong axes, and it was demon-craft that put the rage behind those axes. Buy what you need and go." },
    { id = "g_prejlock2", when = { prejudiced = true }, text = "My forge is hot and my patience isn't. You'll get no welcome from me, demon-caller." },
    { id = "g_prejlock_over", when = { prejudiced = "overcome" }, text = "You've paid honestly and never once called up that creature in my shop. Fine. I'll sell to you without glaring, mostly." },
    { id = "g_default", text = "If you're fighting for Ashenvale, I'll arm you. If you're not, there are other shops, though none this side of the Falfarren that the Sentinels trust." },
    { id = "g_back", when = { metBefore = true }, text = "Back again. How many orcs did that blade see?" },
    { id = "g_human", when = { race = "Human", ["not"] = { class = "WARLOCK" } }, priority = 5,
      text = "A human. Your kings caged the orcs and then let them loose on us, so forgive me if I sell to you with my jaw tight." },
    { id = "g_soft", when = { npcFlagBefore = "xaiander_soft" }, priority = 10,
      text = "The human who came to pay the kings' debt. Come in; I've set aside a blade that's better than the ones on the wall." },
  },

  notice = {
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "A dwarf. Your smiths work steel better than mine, I'll admit, and I keep a few Ironforge axes in the back for anyone who'd rather trust them." },
    { id = "n_warrior", cat = "class", when = { class = "WARRIOR" },
      text = "That's a fighter's grip. Good, the Sentinels need people who can stand in front of an axe. I've something heavier than that, if you're interested." },
    { id = "n_lock_taint", cat = "lock_taint", when = { taint = { min = 30 } },
      text = "There is a green fever-light about you that I last saw in the eyes of the Warsong, when they came over the hills. I am told yours came from study rather than drinking, but on you it looks much the same." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "I hate the Warsong, and you are not Warsong, but your lightning looks the same as theirs, so prove you're different." } },
      choices = {
        { text = "I'll prove it, Xai'ander. I fight for Astranaar.", next = "BACK", reply = "Then I'll watch you prove it, shaman. Astranaar remembers its friends.", fx = { align = { honor = 1 } } },
        { text = "Hatred clouds your judgement.", next = "BACK", reply = "Perhaps it does, but it keeps me alive. I'll trust my eyes over my judgment.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Far too gentle, and I've said so to their faces, because the Circle talks of balance while the orcs chop down trees older than Astranaar. A bear can break an orc's back as well as any blade I sell, so I don't see why your kind should hold back." } },
      choices = {
        { text = "We fight when we must, but we won't become butchers.", next = "BACK", reply = "That's the Circle's answer, and I've heard it before. Butchers or not, the orcs are cutting.", fx = { align = { honor = 1 } } },
        { text = "You're right. Every axe-swinger in this forest should fear us.", next = "BACK", reply = "There, a druid with sense at last. I'll forge you something for it.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Something long, because an orc axe is short and brutal, and a warrior with reach can keep it off you. Strike at the hands that hold the axe, and they'll stop cutting trees soon enough." } },
      choices = {
        { text = "I'll drive them out, not slaughter them all.", next = "BACK", reply = "Driving them out would be enough, I suppose. But they'll not go easily.", fx = { align = { honor = 1 } } },
        { text = "Every orc in this forest dies. No exceptions.", next = "BACK", reply = "Then I'll forge you something long and sharp. Astranaar won't mourn them.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind, then.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "They hunt anything that moves near their camps and leave the rest to burn when the trees come down. A hunter who's seen what a Warsong clearing looks like doesn't need me to tell them why I sell good blades." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "They hunt anything that moves near their camps and leave the rest to burn when the trees come down. Your {pet} would tear an orc apart, I'd wager, but keep it clear of their camps, because the Warsong keep wolves of their own." },
      },
      choices = {
        { text = "I'll serve where the Sentinels send me.", next = "BACK", reply = "Good, and the Sentinels will put you to use. They need every bow.", fx = { align = { order = 1 } } },
        { text = "I'll hunt the orcs on my own terms.", next = "BACK", reply = "Your terms, then, and I'll not ask what they are. Just make them count.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Not much, though the Sentinels tell me I should, since they fight in the open under Elune's eye. The orcs who killed my friends at the lumber camps didn't give them a fair fight, so I won't weep if you don't give them one." } },
      choices = {
        { text = "I'll fight them fairly. That's what separates us from them.", next = "BACK", reply = "A better soul than me, and I'll not argue. Elune would approve.", fx = { align = { honor = 1 } } },
        { text = "They earned a knife in the dark. I'll give it.", next = "BACK", reply = "They did, and I'll not stop you. Just don't tell the Sentinels I said so.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "I'd trust your frost and I'd not trust your fire, because the Warsong burn enough of this forest without our allies helping them. The Sentinels mutter about the arcane, but I've stopped caring what kills an orc so long as the trees live." } },
      choices = {
        { text = "No fire in the forest, then. Frost will serve.", next = "BACK", reply = "Good. Frost won't burn the trees, and it'll stop an orc as dead as fire.", fx = { align = { light = 1 } } },
        { text = "Fire wins battles. The trees can grow back.", next = "BACK", reply = "They grow back slower than you think, mage. No fire in this forest, please.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "It comforts the wounded, and I'll not mock that, but it never stopped an axe. Pray for the forest by all means, and then carry something heavy into it." } },
      choices = {
        { text = "Prayer and steel together, then. Both have their place.", next = "BACK", reply = "Both, then, and I'll forge the steel. You do the praying.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "You're right. Steel does more than prayer out there.", next = "BACK", reply = "I've said it for years, priest, and nobody listens. Carry something heavy.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Not while they cut our trees, and they'll not stop cutting while there's an orc in Splintertree. I'd see them driven out, and I don't much care how." } },
      choices = {
        { text = "They should be driven out, but by honourable means.", next = "BACK", reply = "Honourable means, then, if they work. I'll not hold my breath.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Any means will do, so long as they go.", next = "BACK", reply = "My thoughts exactly. I'll forge whatever it takes.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Close enough for me, because their chieftain drank Mannoroth's blood and the whole clan went mad with it, and they're cutting our trees still. Your sort binds rather than drinks, I'm told, but I've yet to see the difference with my own eyes." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Close enough for me, because their chieftain drank Mannoroth's blood and the whole clan went mad with it. You say you bind your demons rather than drink from them, and here's one bound beside you, staring at me with the same red hunger I saw in Warsong eyes, so I'm still waiting to see the difference." },
      },
      choices = {
        { text = "Then watch me kill orcs, and decide for yourself.", next = "BACK", reply = "Then I'll watch, and I'll decide. Kill orcs well, and I'll forge for you.", fx = { align = { honor = 1 } } },
        { text = "I don't owe you an explanation, smith.", next = "BACK", reply = "No, you don't, and I'll not ask. But I'll watch you all the same.", fx = { align = { honor = -1 } } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I am Xai'ander, and I sell weapons in Astranaar. Every blade I sell might be the one that keeps an orc axe off a tree that was old when the Well of Eternity still shone, so I don't sell bad ones." },
        { id = "h_human", when = { race = "Human" },
          text = "I am Xai'ander, and I sell weapons in Astranaar. I'll sell them to you too, human, though I'd like it understood that your kings are the reason I sell so many." },
        { id = "h_soft", when = { npcFlagBefore = "xaiander_soft" },
          text = "Back from the eastern road, I hope, with a few Warsong fewer behind you. I've told Raene there's one human I'd trust with a Sentinel's glaive, and she didn't argue, which is rare." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" },
          text = "You carry yourself like a rogue, and that suits me, because an orc can't swing an axe at what he never sees coming. I've daggers in the back sharp enough for the work." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" },
          text = "A mage won't buy my blades, but I'll speak with one all the same, because frost stops an orc's charge as well as steel does." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "Another sword arm! Good, because every blade I sell a warrior is one more between the Warsong and the trees." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "Bows are fine at range, hunter, but you'll be wanting a blade for when the orcs get close, because they always get close." },
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "Even a priest needs a mace or a staff here, because the orcs won't wait for you to finish your prayers." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "A paladin. Then you've seen orcs at war, and you'll understand why I don't sell anything blunt or badly made." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Alliance" }, text = "Druid, the Warsong are felling the old trees by the dozen, and I'll wager you feel every one of them come down." },
        { id = "h_prejlock", when = { class = "WARLOCK", prejudiced = true }, text = "Gul'dan's warlocks gave the orcs their bloodlust, and the orcs gave Ashenvale its graves. Don't expect me to smile at one of his heirs." },
        { id = "h_prejlock_over", when = { class = "WARLOCK", prejudiced = "overcome" }, text = "You're back. I'd still sooner you weren't, but your coin has been honest. What will it be?" },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" }, text = "The Warsong drank demon blood before they ever came to these woods, and you carry a whiff of the same. I have no wish to see that craft again." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "Keep those totems where I can see them. Orc shamans call lightning down on Astranaar's scouts, so don't be surprised if I flinch at your totems." },
      },
      again = {
        { id = "h_again", text = "These blades want sharpening, but ask." },
        { id = "h_again2", text = "This edge is chipped from some Warsong grunt's skull, and it wants work, so talk while I hone it." },
      },
      choices = {
        { text = "A good blade can save a Sentinel's life.", next = "BACK", reply = "It can. That is why I forge.", fx = { align = { light = 1 } } },
        { text = "A blade's just a tool for killing.", next = "BACK", reply = "Then use a rock. Leave my blades alone.", fx = { align = { light = -1 } } },
        { text = "Show me your weapons.", next = "BUSINESS" },
        { text = "How do you feel about the orcs, Xai'ander?", next = "angry" },
        { text = "You blame more than the orcs, I think.", next = "blame" },
        { text = "You don't look kindly on humans either, smith.", next = "xhuman", when = { race = "Human" } },
        { text = "What weapon suits Ashenvale?", next = "suits" },
        { text = "Do you care how an orc dies, Xai'ander?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "A mage would be useful beside your Sentinels.", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "What blade would you give a warrior facing the Warsong?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "Do the Warsong hunt the forest's beasts as well?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "I doubt prayer does much good against the Warsong.", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Is there any end to the war with the Warsong?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Do you think druids are too gentle with the Warsong?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "Is what I do the same as the Warsong's, Xai'ander?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "Do you hate all shamans for the orcs' sake, Xai'ander?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Farewell.", next = "END" },
      },
    },
    angry = {
      lines = {
        { id = "an_default", text = "They came to our forest to cut down our trees for their war, and when we said no, they killed the Sentinels who said it. I've every right to be angry, and I'd like to know why everyone else isn't." },
      },
      choices = {
        { text = "Some orcs want peace, though. Thrall signed a treaty.", next = "angry2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    angry2 = {
      lines = {
        { id = "an2_default", text = "With the humans, perhaps, but the axes in Ashenvale didn't stop falling when he signed it. I'll believe in his peace when the lumber camps go quiet." },
      },
      choices = {
        { text = "The orcs must be driven from the forest.", next = "BACK", reply = "They must, and I'll forge the blades to do it. Elune grant us the strength.", fx = { align = { honor = -1 }, affinity = 1, learn = { "warsong" } } },
        { text = "Peace needs someone to try first.", next = "BACK", reply = "Perhaps it does, but not with an axe in its hand. I'll wait until the camps go quiet.", fx = { align = { honor = 1 }, affinity = -1, learn = { "warsong" } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    -- Kaldorei factions: Xai'ander blames the humans for the orcs, and wants open war.
    blame = {
      lines = {
        { id = "bl_default", key = true, fx = { hear = "humans_brought_orcs" },
          text = "I blame the humans who lost to them, then caged them, then let them go. When their war ended, Lordaeron penned the orcs in camps instead of making peace or finishing it, and when the camps broke, the orcs sailed west to the one land that had nothing to do with any of it." },
      },
      choices = {
        { text = "The Legion brought the orcs, not the humans.", next = "BACK", reply = "The Legion opened the door, I'll grant you. The humans held it open for twenty years and then looked away, and I'll not forgive that for Elune herself.", fx = { align = { light = 1 } } },
        { text = "You're right. Their failure is written in our stumps.", next = "BACK", reply = "In our stumps, and in the graves behind the moonwell. I'm glad someone outside Astranaar can read it.", fx = { align = { light = -1 } } },
        { text = "Should Astranaar march on the Warsong, then?", next = "war" },
      },
    },
    war = {
      lines = {
        { id = "wa_default", text = "Yes, and today, while their camps are still small. Shindrell talks of a fragile peace and Tyrande's orders, and every week we wait another grove comes down, and the Warsong grow bolder because they know we'll wait." },
      },
      choices = {
        { text = "Open war would bring the whole Horde down on Astranaar.", next = "BACK", reply = "Then let it come here, where every tree is ours to fight from. I'd sooner face the whole Horde now than watch it eat us one grove at a time.", fx = { align = { order = 1 }, opinion = { peace = "peace" } } },
        { text = "Then strike. Every day we wait, they cut.", next = "BACK", reply = "Now you sound like a Sentinel. Say it to Shindrell, because she listens to outlanders more than she listens to me.", fx = { align = { order = -1 }, opinion = { peace = "war" } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xhuman = {
      lines = {
        { id = "xh_default", text = "Not very, and you may as well hear why. Your kings lost a war to the orcs, kept them as prisoners when they should have made peace or ended it, and when they broke loose they came here, to my brother's lumber camp." },
      },
      choices = {
        { text = "Lordaeron paid for those camps. The Scourge took it.", next = "BACK", reply = "It did, and I'm not so bitter that I'd wish the Scourge on anyone. But the bill for the camps came to Ashenvale too, and no one in Stormwind has paid it.", fx = { align = { honor = 1 } } },
        { text = "Fair. My people left you this mess.", next = "BACK", reply = "You're the first human who's said so in my shop. I'll sell you the good steel, then, and not the second-best.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "Then let me fight the debt off beside you.", tag = "Persuade", next = "xhuman_soft",
          check = { pass = { any = { { disposition = { min = 65 } }, { honorKills = { min = 25 } }, { class = "PALADIN" } } } },
          fail = { next = "xhuman_fail", fx = { affinity = -1 } } },
      },
    },
    xhuman_soft = {
      lines = {
        { id = "xhs_default", key = true, fx = { npcFlag = { set = { "xaiander_soft" } } },
          text = "Then fight them, and I'll forge for you as I'd forge for a Sentinel. A human who comes this far to pay a debt his kings ran up is worth more than the kings were, I suppose." },
      },
      choices = {
        { text = "I'll make the steel count.", next = "BACK", fx = { affinity = 2 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xhuman_fail = {
      lines = {
        { id = "xhf_default", text = "Every human says that, until the Warsong come over the hill and they remember an appointment in Theramore. Show me out on the eastern road, not in my shop." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
        { text = "Then I'll see you after the road.", next = "END" },
      },
    },
    suits = {
      lines = {
        { id = "su_default", text = "Something you can swing between trees without catching a branch, so nothing too long. The Sentinels favor glaives and bows, but for most travelers a sword or a mace does the job well enough." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK", fx = { learn = { "sentinels" } } },
      },
    },
  },

  topics = {
    warsong = { { id = "tp_ws", text = "The Warsong cut our trees and kill our Sentinels. Every blade I sell is meant for them." } },
    background = { { id = "tp_bg", text = "I sell weapons in Astranaar. I've lost friends to the orcs, and that's all I'll say about it." } },
    thrall = { { id = "tp_thrall", text = "Thrall's orcs killed my brother at the lumber camps. I've nothing more to say about the warchief than that." } },
    blackfathom = { { id = "tp_blackfathom", text = "If you're going into Blackfathom, buy a short blade. Long ones catch on the walls, and the naga are faster than they look." } },
    gurubashi_arena = { { id = "tp_gurubashi_arena", text = "There's an arena in Stranglethorn for people who like to fight for coin. I prefer to sell to people who fight for a reason." } },
    _none = { { id = "tp_none", text = "I don't know, and I've more urgent things to think about, with the Warsong camped on our eastern edge." } },
  },
}

-- Aeolynn: clothier in Astranaar.
P:NPC {
  key = "aeolynn", id = TODO_NPC("Aeolynn"), name = "Aeolynn", title = "Clothier",
  bible = "bibles/unsung.md", role = "vendor", tier = "service",
  communities = { "astranaar" }, temper = { "gentle", "wistful" }, values = { "beauty", "peace" },
  notices = { "class", "lock_shadow" },
  impression = {
    first = "She longs for Ashenvale as it was before the orcs came.",
    third = "{name} met Aeolynn, Astranaar's wistful clothier.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Elune's light on you, friend. I've a new cloak for the rain, and I made it with you in mind." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Robes, gloves, cloaks. Buy, please." },
    { id = "g_default", text = "Elune's light on you. Robes, gloves, a good cloak for the rain; whatever you need, I hope I have it." },
    { id = "g_back", when = { metBefore = true }, text = "You've come back. I'm glad; it's nice to see a familiar face these days." },
  },

  notice = {
    { id = "n_priest", cat = "class", when = { class = { "PRIEST", "MAGE", "WARLOCK" } },
      text = "You'll want robes, then, and something with a good hem for walking these wet paths. Let me see what I have in your size." },
    { id = "n_lock_shadow", cat = "lock_shadow", when = { class = "WARLOCK" },
      text = "The black cloth on my shelf has never looked so dark as it does with you beside it, and the white has gone grey. The satyrs had the same way about them, before the end, though I try not to think so." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "I miss it with all my heart, because it was beautiful before the axes came. Your spirits might remember it too." } },
      choices = {
        { text = "It can be beautiful again, Aeolynn.", next = "BACK", reply = "It can, I think, if we're patient, and I'm glad you believe it. Thank you.", fx = { align = { light = 1 } } },
        { text = "The past is gone. Look forward.", next = "BACK", reply = "Perhaps, but I'll keep remembering, if you don't mind. Someone has to.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Quieter, and so green it almost hurt your eyes in the morning, because nobody had yet cut the old groves where the Warsong camps stand now. The druids say it will all grow back in time, but their time is longer than I'd like to wait." } },
      choices = {
        { text = "It will grow back. We must be patient and tend it.", next = "BACK", reply = "We must, and the druids say so too. I'll keep a little green in my shop until then.", fx = { align = { order = 1 } } },
        { text = "Patience is how we lost it. We should take it back.", next = "BACK", reply = "Perhaps you're right, and the Sentinels would agree. I only hope it doesn't cost the rest.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Not as it does now, because the forest was quiet and the Sentinels kept it so with very little steel. I remember when Astranaar's Sentinels wore silk under their armor for the beauty of it, and nobody needed to tell me what a Warsong axe looked like." } },
      choices = {
        { text = "I'll fight so the forest can be quiet again.", next = "BACK", reply = "Thank you, and I'll stitch you something soft for under your armour. A small kindness.", fx = { align = { light = 1 } } },
        { text = "The forest was never safe. You just didn't see it.", next = "BACK", reply = "Perhaps I didn't, and perhaps the Sentinels kept it from me. But I'd like to see it that way again.", fx = { align = { light = -1 } } },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "The stags walked into Astranaar some mornings, bold as anything, and the hunters left them alone out of courtesy. Now they hide deep in the forest, and I can't blame them, because I'd hide too if I could." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "The stags walked into Astranaar some mornings, bold as anything, but now they hide deep in the forest, and I can't blame them. Your {pet} has beautiful fur, mind, and I'm a seamstress, so I'm allowed to notice." },
      },
      choices = {
        { text = "I'll help bring those mornings back.", next = "BACK", reply = "Thank you. I'd like to see a stag in the market again before I die.", fx = { align = { light = 1 } } },
        { text = "The past is gone. I hunt what's here now.", next = "BACK", reply = "Gone, and I suppose you're right. But I'll keep hoping, all the same.", fx = { align = { light = -1 } } },
        { text = "I had another question.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Often enough, because my people turned from the arcane after the Sundering, and some of them have never stopped flinching at it. I think it's sad that something so beautiful should frighten us, but I wasn't alive when the Well drowned, so perhaps I don't understand." } },
      choices = {
        { text = "Their caution is earned. I'll give them no reason to flinch.", next = "BACK", reply = "Thank you, and they'll notice, I think. Caution is all they have left.", fx = { align = { order = 1 } } },
        { text = "Fear shouldn't rule what's beautiful. Let them stare.", next = "BACK", reply = "I'd let them stare too, if it were up to me. But they've earned their fear.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "A little, because the satyrs who creep out of the dark woods at night were once my people, and they started with a bargain much like yours. But you came in and asked about cloth like anyone else, and I'd like to believe that counts for something." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "A little, because the satyrs who creep out of the dark woods at night were once my people, and they started with a bargain much like yours. Your servant hasn't stopped watching me since you came in, but you asked about cloth like anyone else, and I'd like to believe that counts for something." },
      },
      choices = {
        { text = "It counts. I'll never become what they became.", next = "BACK", reply = "Thank you, and I'll believe you. I'd like to keep believing in people.", fx = { align = { light = 1 } } },
        { text = "Their bargain failed. Mine won't, and I'll go further.", next = "BACK", reply = "Further? I hope you know where it ends, then, because they didn't.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "The priestesses come for robes, and the wounded come for linen, and I'd say the second visit is the sadder one. I sew both as well as I can, because both matter." } },
      choices = {
        { text = "Your work matters as much as any healer's.", next = "BACK", reply = "Thank you, that's kind of you to say. I'll sew as well as I can.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Cloth won't save anyone from the Warsong.", next = "BACK", reply = "No, but it might keep someone warm while they heal. That's enough for me.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "I try to, because a town that forgets beauty forgets what it's fighting for. You protect the trees with your hammer, and I'll keep a little colour in the market." } },
      choices = {
        { text = "Then I'll protect what's beautiful here, too.", next = "BACK", reply = "Thank you, and I'll keep the colour bright for you. Both matter.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Beauty can wait until the war is won.", next = "BACK", reply = "Perhaps, but then what was it all for? I'll keep the colour, if you don't mind.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xrogue_default", text = "Nothing in Ashenvale is truly black except the burned ground round the Warsong camps. A black cloak under these trees stands out like a crow on snow. The Sentinels' scouts wear green and grey, and I've never once spotted them in the forest, which is rather the point." },
      },
      choices = {
        { text = "Green, then. I'll learn from the Sentinels' scouts.", next = "BACK", reply = "Good, and the scouts will help you choose. Green is the colour of Ashenvale.", fx = { align = { order = 1 } } },
        { text = "I'll wear what I like. A dark night does the rest.", next = "BACK", reply = "Your choice, of course, but the Sentinels will spot you a mile off. Be careful.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else, then.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I'm Aeolynn, and I sell cloth armor here in Astranaar. It isn't much protection against an orc's axe, I know, but it keeps the rain off, and the priestesses tell me it suits them better than mail." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" },
          text = "You'll want a robe with deep sleeves for your reagents, I expect, and I've a few with good hems for these wet paths. I sewed for the moon festivals once, so I know how to make a mage look lovely, though the Sentinels may still stare." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" },
          text = "I've a deep violet cloth that hides scorch marks well, if you're looking for something dark to wear. Pardon me, but that little creature keeps eyeing my silks, and I'd thank you to keep it from touching them." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "Ah, mail and scars. My robes won't stop an axe, but I've a few sturdy cloaks, if you'd like something to keep the rain off your mail." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "You've walked the deep woods, hunter, so you'll have seen how the forest looked before the Warsong cut into it, I hope." },
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "Oh, you'd look lovely in white, priest! I sell robes the priestesses like, and I'm sure I have something that would suit you, whatever you pray to." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "A paladin! I'm afraid my cloth won't stop an axe, but I could line your gambeson if it's rubbing under the plate." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Alliance" }, text = "Druids are my hardest customers. The priestesses wear my robes, but your people always ask for colours that won't show the moss, and I've never decided whether that's practical or sad." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" }, text = "You'd want something dark and close-fitting, I imagine, that won't catch on the branches. I've a forest-green cloth that does better in Ashenvale than black, if you'll let me show you." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "Tell me something, shaman. I try to keep a little beauty in a town at war, so tell me, do your spirits remember Ashenvale before the orcs came?" },
      },
      again = {
        { id = "h_again", text = "Something else? Take your time; we kaldorei rarely hurry a guest." },
        { id = "h_again2", text = "It's quiet today, and every cloak I own is still damp from last week's rain, so stay and talk." },
      },
      choices = {
        { text = "Even cloth armor has its purpose.", next = "BACK", reply = "It does. It keeps the rain off, at least.", fx = { align = { light = 1 } } },
        { text = "Cloth is useless against an orc's axe.", next = "BACK", reply = "I know. Please, go.", fx = { align = { light = -1 } } },
        { text = "Show me your wares.", next = "BUSINESS" },
        { text = "What was Ashenvale like before the war?", next = "before" },
        { text = "What would make Ashenvale whole again, Aeolynn?", next = "whole" },
        { text = "Do outlanders like me make it worse?", next = "xout", when = { race = { "Human", "Dwarf", "Gnome" } } },
        { text = "Your cloth must come from somewhere far off.", next = "cloth" },
        { text = "The Sentinels seem to stare at mages.", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "Did Ashenvale need warriors before the orcs came?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "Was the hunting better in Ashenvale before the orcs came?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "Do I frighten you, Aeolynn?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "Do priests come to you often, Aeolynn?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Can Astranaar keep anything beautiful while it's at war?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Ashenvale must have been different before the orcs came, Aeolynn.", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "Why green rather than black for a rogue, Aeolynn?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "Do you miss Ashenvale as it was, Aeolynn?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Goodbye, Aeolynn.", next = "END" },
      },
    },
    before = {
      lines = {
        { id = "be_default", text = "It was quiet, and green all the way to the mountains, with the furbolgs as our neighbors and the moonwells clear. Now the furbolgs have gone mad, the satyrs come out at night and the orcs are cutting the trees, and I can't remember the last time I walked by the lake for pleasure." },
      },
      choices = {
        { text = "Do you think it can be like that again?", next = "before2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    before2 = {
      lines = {
        { id = "be2_default", text = "I hope so, but hope isn't a plan, and the Sentinels are stretched thin. If enough travelers like you stay to help, maybe, but most of them pass through on their way somewhere else." },
      },
      choices = {
        { text = "I'll do my part to set it right.", next = "BACK", reply = "Thank you, and I'll hope a little harder because of it. Every pair of hands helps.", fx = { align = { order = 1 }, affinity = 2, trait = { kind = 1 } } },
        { text = "The forest has to save itself. I'm passing through.", next = "BACK", reply = "Then go well, friend, and I hope the road is kind to you. The forest will try.", fx = { align = { order = -1 }, affinity = -1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK", fx = { learn = { "satyrs" } } },
      },
    },
    -- Kaldorei factions: Aeolynn, a gentle isolationist, would have every outsider leave the forest.
    whole = {
      lines = {
        { id = "wh_default", key = true,
          text = "If you want my honest answer, everyone leaving it. The orcs with their saws, yes, but also the Explorers' League with their spades, the soldiers with their cookfires and the goblins selling the Warsong their blades, because the forest was whole when it was only us and the furbolgs and the moon." },
      },
      choices = {
        { text = "Even the Alliance?", next = "whole2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    whole2 = {
      lines = {
        { id = "wh2_default", text = "Even them, gently, and with thanks. I don't hate anyone, I promise you; I only think Ashenvale has been a battlefield for other peoples' wars since the Sundering, and none of those wars began here." },
      },
      choices = {
        { text = "Without allies, the Warsong would take it all.", next = "BACK", reply = "Perhaps they would, and I'd grieve every tree. But a forest that needs an army to keep it is already half lost, I think.", fx = { align = { order = 1 }, opinion = { alliance = "useful" } } },
        { text = "You're right. Let the forest close behind them all.", next = "BACK", reply = "I knew someone would understand. The forest would heal faster than anyone believes, if only everyone would stop helping it.", fx = { align = { order = -1 }, opinion = { alliance = "distrust" } } },
        { text = "Raene says Stormwind sends too little, not too much.", next = "whole3" },
      },
    },
    whole3 = {
      lines = {
        { id = "wh3_default", text = "Raene wants more outsiders and fewer orcs, and I want fewer of both, so we argue over the same table at Kimlya's most evenings. She calls me a dreamer and I call her a general, and I suspect we're both right." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xout = {
      lines = {
        { id = "xo_default", text = "Not you yourself, no, and I'd be ashamed if you thought so. But every outlander who comes to help brings a fire to cook on and a road to walk, and the forest has to make room for both, and it has made room for so very much already." },
      },
      choices = {
        { text = "Then I'll go home when the war ends.", next = "BACK", reply = "That's kinder than you know, and I'll hold you to it. Come back afterward as a guest, then, and not as a soldier.", fx = { align = { light = 1 } } },
        { text = "Wars need soldiers. The forest can spare a footpath.", next = "BACK", reply = "It can spare one, I suppose, but it's been asked for a thousand. Forgive me; I'm sure you're one of the gentle ones.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    cloth = {
      lines = {
        { id = "cl_default", text = "Some I weave myself, and some comes from Darnassus when the hippogryphs can carry it. The tailors there make finer cloth, but mine is sewn for Ashenvale's damp, so it lasts longer here." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    satyrs = { { id = "tp_sat", text = "They come out of the dark woods at night. I lock my door and don't look out the window." } },
    background = { { id = "tp_bg", text = "I sell cloth armor in Astranaar. I used to sew for festivals; now I sew for soldiers." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "I used to sew costumes for festivals, and I'd love to sew for the Darkmoon Faire. Their colours are wild, I'm told, and nobody's ever asked them to tone it down." } },
    elune = { { id = "tp_elune", text = "I sewed robes for Elune's festivals before the war came to Ashenvale. Now I sew padding for Sentinels, which is a prayer of a kind." } },
    theramore = { { id = "tp_theramore", text = "Theramore cloth is heavy and plain, and very sensible. I'd make something lovelier, but nobody asks." } },
    _none = { { id = "tp_none", text = "I'm sorry, I don't know. Perhaps Innkeeper Kimlya could tell you, for she hears all of Astranaar's news." } },
  },
}

-- Maliynn: food and drink vendor in Astranaar.
P:NPC {
  key = "maliynn", id = TODO_NPC("Maliynn"), name = "Maliynn", title = "Food & Drink Vendor",
  bible = "bibles/unsung.md", role = "vendor", tier = "service",
  communities = { "astranaar" }, temper = { "cheerful", "motherly" }, values = { "care", "hospitality" },
  notices = { "hunger", "lock_shards" },
  impression = {
    first = "She thinks everyone is too thin, but her bread is very good.",
    third = "{name} met Maliynn, who feeds Astranaar's Sentinels and travelers alike.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "There you are! Sit, sit; you look hungry, as always. I've something warm." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "You look hungry. Pay, please, and eat elsewhere." },
    { id = "g_default", text = "You look half-starved! Sit down, sit down, and let me find you something warm." },
    { id = "g_back", when = { metBefore = true }, text = "Back again, and still too thin. What can I get you?" },
  },

  notice = {
    { id = "n_young", cat = "hunger", when = { maxLevel = 22 },
      text = "You're young to be this far from home, aren't you? Make sure you eat properly; the Sentinels never do, and look at them." },
    { id = "n_lock_shards", cat = "lock_shards", when = { class = "WARLOCK", carrying = { id = 6265, min = 5 } },
      text = "Your pack's so cold the butter's gone hard on the counter, dear, and only soul shards keep a chill like that. Eat something warm before you go, because carrying all that winter can't be good for you." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "I feed everyone who looks thin, which is everyone, and my bread is very good, so your spirits might agree." } },
      choices = {
        { text = "Thank you, Maliynn. You're the kindest baker in Ashenvale.", next = "BACK", reply = "Thank you, dear, and here's a little extra for the road. Your spirits look hungry too.", fx = { align = { light = 1 } } },
        { text = "I'm not thin. Save it for others.", next = "BACK", reply = "Everyone says that, dear, and they all come back for more. I'll keep a loaf aside.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "The young ones come in starving after a week in the woods, and the old ones swear they don't need my bread and then eat three loaves. The forest feeds them less than it used to, with the Foulweald gone sour and the orcs scaring off the game." } },
      choices = {
        { text = "I'll pay for my bread and leave the forest's food alone.", next = "BACK", reply = "Thank you, dear, and the forest will be glad of it. The deer need what's left.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "The forest's food is free. I won't pay for bread.", next = "BACK", reply = "Hungry, then, dear, because the forest has nothing left to give. My bread is cheaper than starving.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Never well enough, because they're always in a hurry and they think hunger keeps them sharp. I tell them an empty stomach makes them slow, and the ones who listen come back to tell me I was right." } },
      choices = {
        { text = "You're right. I'll eat before I fight.", next = "BACK", reply = "Good, dear, and come back for seconds. You'll fight better for it.", fx = { align = { order = 1 } } },
        { text = "Hunger keeps me sharp. I'll eat later.", next = "BACK", reply = "Hunger slows a fighter, dear, and that's the truth. Take a roll at least.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else, then.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Whatever it likes, so long as it's fresh and there's plenty of it, because a hungry beast is a cross beast. The cheese is for you and not for it, mind, because cheese does terrible things to a cat." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Whatever it likes, so long as it's fresh and there's plenty of it, because a hungry beast is a cross beast. Your {pet} is looking at my bread as if it's never been fed in its life, so feed it properly before you go, dear." },
      },
      choices = {
        { text = "My companion eats first. Always.", next = "BACK", reply = "Good, dear, and it'll love you the better for it. Here's a scrap for it, too.", fx = { align = { honor = 1 } } },
        { text = "It hunts its own. That keeps it sharp.", next = "BACK", reply = "Sensible, dear, but take a bit of bread for yourself, at least. Hunting's hungry work.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "All of them, and they come back from the eastern woods so hungry I could weep, though they never say where they've been. I pack them honey cakes for the road, because a scout lying still in the ferns from dawn to dusk needs more than water." } },
      choices = {
        { text = "A scout's work is hard. They deserve every cake.", next = "BACK", reply = "They get them, every one. Thank you, dear.", fx = { align = { light = 1 } } },
        { text = "Scouts should learn to go hungry. It keeps them sharp.", next = "BACK", reply = "Hungry scouts are slow scouts, dear. I'll keep packing the cakes.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "It fills the stomach and does nothing for the heart, dear, because nobody kneaded it and nobody waited for it to rise. The Sentinels eat my bread on the bridge and think of home for a moment, and I don't believe a spell can do that." } },
      choices = {
        { text = "You're right. Bread made by hand is worth more.", next = "BACK", reply = "The Sentinels know it too, dear. Thank you for seeing it.", fx = { align = { light = 1 } } },
        { text = "Bread is bread, and mine never goes stale.", next = "BACK", reply = "Never stale, maybe, but never warm either. Come and have a proper loaf, dear.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Only with bread and broth, but you'd be surprised how many of them need that more than a bandage. Eat first, and then go and pray over them, and they'll be glad of both." } },
      choices = {
        { text = "I'll take your bread to them myself.", next = "BACK", reply = "Bless you, dear, and they'll be glad of it. Bread and prayer go together.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "I'll eat, but the wounded aren't my concern.", next = "BACK", reply = "That's your choice, dear, but I'll still send a loaf with you. Just in case.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Too many, because they leave in a hurry and come back worse. If you're walking their way, take some bread for whoever you meet." } },
      choices = {
        { text = "I'll carry bread for every patrol I meet.", next = "BACK", reply = "Bless you, dear, and the patrols will thank you. Here, take a sack.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I'll carry enough for myself, and no more.", next = "BACK", reply = "Fair enough, dear, but here's an extra roll, just in case. You never know who you'll meet.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "I'm more afraid of the Warsong burning my ovens, dear, and a hungry customer is a hungry customer whatever they keep. Just keep the little one away from the cheese, because the Sentinels count it." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "I'm more afraid of the Warsong burning my ovens, dear, and a hungry customer is a hungry customer whatever they summon. That said, your {pet} has its eyes on the cheese, so keep it close, because the Sentinels count every wheel." },
      },
      choices = {
        { text = "Be careful, Maliynn. Not everyone like me is as kind.", next = "BACK", reply = "I know, dear, and I'm careful. But a hungry customer is still a hungry customer.", fx = { align = { light = 1 } } },
        { text = "There's nothing to fear. What I keep is only a tool.", next = "BACK", reply = "They all say so, dear, and the cheese still goes missing. Keep it out of the pantry.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I am Maliynn, and I keep Astranaar fed: bread, fruit, cheese and water for the road. The Sentinels come in from the forest hungry, and so does everyone else, so by Elune's grace I'm never short of customers." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" },
          text = "You crept in so quietly I nearly dropped the bread, dear, and you're far too thin for someone who sneaks about for a living. Sit down and eat something before you vanish again." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" },
          text = "You've been living on that conjured bread, I can tell by your cheeks, dear. Sit down and have something that came out of a proper oven." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "A warrior, and too thin for the work, I'd say. Eat something before you go and fight the orcs, dear." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "Oh, dear, your companion's thinner than you are. That simply won't do." },
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "Healers never eat enough! Sit and eat, you're thin as a willow, and I'll not have you fainting over some poor scout's bandages." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "All that holy plate must take some feeding, dear, so let me find you something hearty before you go out to the roads." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Alliance" }, text = "Thin as a sapling, druid, like all of you who live on berries and moonlight. Sit down and let me find you something with a little more to it." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" }, text = "Oh, you're pale as a candle, dear. Whatever you've been dealing with hasn't been feeding you, so sit down and eat something." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "Oh, shaman, you look too thin, like everyone from the forest, so eat some bread, and your spirits will thank me." },
      },
      again = {
        { id = "h_again", text = "Anything else, friend? There's more in the oven, and the moonberries are fresh." },
        { id = "h_again2", text = "I'm listening, and eat while you talk. Mind the bones in the stew, for the fish put up a fight." },
      },
      choices = {
        { text = "Feeding Astranaar is a worthy task.", next = "BACK", reply = "It is! The Sentinels would starve without me.", fx = { align = { light = 1 } } },
        { text = "The Sentinels should feed themselves.", next = "BACK", reply = "They are busy fighting. Pay, please.", fx = { align = { light = -1 } } },
        { text = "Let me see your food.", next = "BUSINESS" },
        { text = "Do the Sentinels eat here often?", next = "sentinels" },
        { text = "Keeping the shop stocked must be hard work.", next = "stock" },
        { text = "Do the scouts who watch the Warsong camps eat here?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "Conjured bread seems good enough to me, Maliynn.", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "Do the Sentinels eat well before they go to the front?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "What should I feed my companion on the road, Maliynn?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "You seem to look after the wounded as well, Maliynn.", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Do the Sentinels ever go hungry on patrol?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Do the druids eat in town, or live off the forest?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "Aren't you afraid of someone like me in your shop, Maliynn?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "Do you feed everyone who comes in, Maliynn?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Goodbye, Maliynn.", next = "END" },
      },
    },
    sentinels = {
      lines = {
        { id = "se_default", text = "Every day, and they never sit down long enough to finish a meal. I've taken to wrapping bread for them so they can eat it on the bridge, because I'd rather they ate on duty than not at all." },
      },
      choices = {
        { text = "That's kind of you.", next = "sentinels2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    sentinels2 = {
      lines = {
        { id = "se2_default", text = "It's the least I can do, when they're the ones standing between us and the Warsong. I can't hold a glaive, but I can make sure the ones who do aren't fighting on an empty stomach." },
      },
      choices = {
        { text = "Every part matters in a war.", next = "BACK", reply = "Bread is a weapon in its way, dear, and the Sentinels march on it.", fx = { align = { light = 1 }, affinity = 1, learn = { "sentinels" } } },
        { text = "Wars are won by soldiers, not cooks.", next = "BACK", reply = "Soldiers who've eaten, dear. Don't forget that part.", fx = { align = { light = -1 }, affinity = -1, learn = { "sentinels" } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    stock = {
      lines = {
        { id = "st_default", text = "Haljan, who keeps the general goods, brings in flour when the carts get through, and the rest I grow or gather on the island. It's not a feast, but nobody in Astranaar has gone hungry yet, and I mean to keep it that way." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    sentinels = { { id = "tp_sent", text = "They guard the bridges day and night. I make sure they eat something while they do it." } },
    background = { { id = "tp_bg", text = "I sell food and drink in Astranaar. I've fed more Sentinels than I can count." } },
    advice = { { id = "tp_ad", text = "Eat before a fight, not after. You'll fight better, and you might not get the chance afterwards." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "The Faire sells sweets that'd make any Sentinel forget her post. I'm glad it never comes this far into the forest." } },
    theramore = { { id = "tp_theramore", text = "Theramore soldiers passing through always want something hot and heavy. I make them a stew, and they look at me like I've saved their lives." } },
    elune = { { id = "tp_elune", text = "I say a little prayer to Elune over every pot. I can't swear it makes it taste better, but nobody's complained." } },
    _none = { { id = "tp_none", text = "I wouldn't know, friend. Have some bread and ask Haljan." } },
  },
}
