-- Dustwallow Marsh, folk no earlier pass reached: Theramore's shopkeepers and trainers (Uma Bartulm, Marie Holdston,
-- Craig Nollward, Helenia Olden, Timothy Worthington, Medic Helaina), a Theramore Lieutenant and Sentry, a Brackenwall
-- Enforcer, and the black drake Emberstrife in the Wyrmbog.
local P = RPGDialogueAPI:Pack("rpgd.dustwallow")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Uma Bartulm: herbalism and alchemy supplies.
P:NPC {
  key = "dw_uma_bartulm", id = TODO_NPC("Uma Bartulm"), name = "Uma Bartulm", gender = "female",
  role = "vendor", tier = "service",
  communities = { "theramore" }, temper = { "brisk" }, values = { "craft" },
  notices = { "craft" },
  impression = {
    first = "Uma Bartulm sells herbs and alchemy supplies on Theramore Isle, and her shop smells of drying leaves and swamp water. She weighs everything twice and talks while she does it.",
    third = "{name} met Uma Bartulm, Theramore's herbalism and alchemy supplier.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Come in, friend! Shut the door, and I'll show you the fresh peacebloom." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Come in and shut the door. What are you after?" },
    { id = "g_default", text = "Come in and shut the door, please, the damp gets into the vials. What are you after?" },
    { id = "g_herb", when = { profession = "Herbalism" }, text = "You've been picking in the marsh, I can smell it on you. If there's liferoot in that bag, I'll have a look at it." },
  },
  start = "hello",
  nodes = {
    ycant = {
      lines = {
        { id = "ybdwumabartulm1", text = "Peacebloom that's fresh, and anything that wants sun. I grow a little in pots on the roof, and the guards laugh at me, but they're happy enough to buy the poultices." },
        { id = "ybdwumabartulm2", when = { profession = "Herbalism" }, text = "If you find peacebloom on your travels, dry it before you bring it. I'll pay double for a good bundle." },
      },
      choices = {
        { text = "Growing herbs in pots is clever work.", next = "BACK", reply = "It is! The damp won't stop me.", fx = { align = { order = 1 } } },
        { text = "Herbs should be gathered wild.", next = "BACK", reply = "Gather them wild, then.", fx = { align = { order = -1 } } },
        { text = "Do you ever go into the marsh yourself?", next = "ymarsh2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    ymarsh2 = {
      lines = {
        { id = "ybdwumabartulm3", text = "Once a month, with a guard, to the riverbanks for liferoot. I saw a deserters' camp the last time, and I didn't report it, because one of them was the boy who used to carry my crates." },
      },
      choices = {
        { text = "You should report it. They're bandits now.", next = "BACK", reply = "You're right, I know you are. It's just that I remember his face.", fx = { align = { order = 1 } } },
        { text = "Leave him be. He's not hurt anyone yet.", next = "BACK", reply = "I hope so. I hope we're both right.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ylearn = {
      lines = {
        { id = "ydwumabartulm1", text = "Under an old herbalist in Southshore, who taught me that every root has two uses, one kind and one not. I came over with the fleet because the plague taught me which use mattered more." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "I stock vials, solvents and the odd herb that doesn't grow here. Half the guard buys healing draughts from the alchemists I supply, so I like to think I've saved a few of them." } },
      again = { { id = "h_again", text = "Shut the door behind you if you're staying; the damp's already got into the fadeleaf twice this week." } },
      choices = {
        { text = "What grows well in the marsh?", next = "marsh" },
        { text = "The damp must ruin your stock.", next = "damp" },
        { text = "Who buys from you?", next = "xbuyers" },
        { text = "What's the rarest thing on your shelf?", next = "xrare" },
        { text = "Your shop smells of mint and swamp.", next = "xsmell" },
        { text = "I'm an alchemist. What should I brew here?", next = "xalch", when = { profession = "Alchemy" } },
        { text = "Where did you learn your trade?", next = "ylearn" },
        { text = "Is there anything you can't stock here?", next = "ycant" },
        { text = "What's that on the roof?", next = "w7_roof" },
        { text = "Good day, Uma.", next = "END" },
      },
    },
    w7_roof = {
      lines = {
        { id = "w7_roof_l1", text = "My little garden, in pots, where the sun hits for half the day if the fog lets it. Peacebloom, mostly, and a stubborn sprig of silverleaf that a sailor brought me from Westfall, which has survived three storms out of pure spite." },
      },
      choices = {
        { text = "How do you keep it alive?", next = "w7_roof2" },
        { text = "Plants on a roof in a swamp?", next = "w7_roof3" },
        { text = "Can we turn to something else, Uma?", next = "BACK" },
      },
    },
    w7_roof2 = {
      lines = {
        { id = "w7_roof2_l1", text = "Fresh water, carried up the ladder every morning, and a cloth over them when the rain's too hard. And I talk to them, which the guards think is mad, but nothing grows here without a little encouragement." },
        { id = "w7_roof2_l2", when = { profession = "Herbalism" }, text = "Fresh water from the cistern, never the marsh, and a cloth over them in the heavy rains. You'll know the trick of it: marsh water carries salt and rot, and peacebloom can't abide either." },
      },
      choices = {
        { text = "Good to know.", next = "BACK", reply = "Come up and see them sometime, if you've a head for ladders." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    w7_roof3 = {
      lines = {
        { id = "w7_roof3_l1", text = "It's the driest place on the isle. That's not saying much, but it's enough for a few pots." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    marsh = {
      lines = { { id = "m_default", text = "Liferoot and kingsblood along the drier ground, and fadeleaf if you don't mind the shade. Don't pick anything near the Wyrmbog, though, because the dragons' mess gets into the roots." } },
      choices = {
        { text = "Dragons' mess?", next = "dragons" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    dragons = {
      lines = { { id = "d_default", text = "Black dragons nest in the south of the marsh, and everything that grows near them comes up bitter and sooty. I threw out a whole crate once, and the smell hung about the shop half the season." } },
      choices = { { text = "I'll keep north. Something else.", next = "BACK" } },
    },
    damp = {
      lines = { { id = "da_default", text = "Unless you're stubborn about it, and I am. Everything goes in waxed jars, and I keep a brazier going even in summer, which the neighbours complain about." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    xbuyers = {
      lines = { { id = "xxbuyers_d", text = "The alchemists in town, the medics and the odd adventurer who's run out of vials. Medic Helaina buys swiftthistle by the sack, and I don't ask what she does with it." } },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xrare = {
      lines = { { id = "xxrare_d", text = "A dried sprig of goldthorn from Stranglethorn, which took three months to arrive and cost more than my rent. I'm saving it for something that matters, though I've not decided what." } },
      choices = {
        { text = "Who would you give it to?", next = "xgive" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xgive = {
      lines = { { id = "xxgive_d", text = "There's a soldier in the barracks with a wound that won't close, and a goldthorn draught might help him. But it might also help ten others, if I sell it to the alchemist instead." } },
      choices = {
        { text = "Give it to the soldier. One life you can save matters.", next = "BACK", reply = "Yes. I'll take it to the infirmary tomorrow, first thing.", fx = { align = { light = 1 } } },
        { text = "Sell it. Ten draughts serve the garrison better.", next = "BACK", reply = "Sensible, and I hate that it is.", fx = { align = { light = -1 } } },
      },
    },
    xsmell = {
      narr = "She tucks a fresh bunch of mint into a crack in the shelving without looking.",
      lines = { { id = "xxsmell_d", text = "Mint for the shelves, to keep the mould down, and swamp because it gets in everywhere no matter what I do. You get used to it, or you go back on the boat." } },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xalch = {
      lines = { { id = "xxalch_d", text = "Healing potions, as many as you can, because the garrison drinks them like ale. Liferoot grows along the riverbanks here, and it's the best in Kalimdor, so pick it and bring me some." } },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },
  topics = {
    southshore = { { id = "ydwumabartulm2", text = "I learned my trade there, from a woman who could tell a root by the smell of the soil." } },
    liferoot = { { id = "tp_xliferoot", text = "Grows by the rivers in the marsh. Best quality I've seen anywhere." } },
    goldthorn = { { id = "tp_xgoldthorn", text = "I've a single sprig, and I'm saving it for something important." } },
    _none = { { id = "tp_none", text = "I couldn't say, dear. Ask me about roots and I'll talk all day." } } },
}

-- Marie Holdston: blacksmithing trainer and weapon vendor.
P:NPC {
  key = "dw_marie_holdston", id = TODO_NPC("Marie Holdston"), name = "Marie Holdston", gender = "female",
  role = "trainer", tier = "service",
  communities = { "theramore" }, temper = { "gruff" }, values = { "craft", "duty" },
  notices = { "craft", "kit" },
  impression = {
    first = "Marie Holdston trains blacksmiths and sells weapons on Theramore Isle. She has forearms like a dockhand and a voice that carries over the anvil without effort.",
    third = "{name} met Marie Holdston, Theramore's blacksmithing trainer.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Ah, you. Mind the sparks, but come in. I've something to teach you." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Mind the sparks. Blades on the rack. Buy or learn." },
    { id = "g_default", text = "Stand clear of the sparks. If you want a blade, they're on the rack, and if you want to learn to make one, roll up your sleeves." },
  },
  notice = {
    { id = "n_smith", cat = "craft", when = { profession = "Blacksmithing" },
      text = "You've a smith's burns on your hands. Let's see what you know, and then I'll show you what you don't." },
    { id = "n_worn", cat = "kit", when = { durability = { max = 0.3 } },
      text = "That gear's half rust. The marsh does that, and so does neglect, and I'd guess both." },
  },
  start = "hello",
  nodes = {
    mh_orc = {
      lines = {
        { id = "mht_default", narr = "She sets her hammer down, which she hasn't done all day.", text = "I already have, once, and half the garrison won't let me forget it. One of the Horde envoys came to see Lady Proudmoore last spring, and his guard's axe had a crack along the bit wide enough to lose a copper in. The Lady wants peace, and a man with a broken axe makes a poor guest." },
      },
      choices = {
        { text = "What did the garrison say?", next = "mh_or_garrison" },
        { text = "Was the orc grateful?", next = "mh_or_orc" },
        { text = "Honest work for an honest guest. You did right.", next = "mh_or_right", fx = { align = { honor = 1 } } },
        { text = "A sharp orc axe is a danger, peace or not.", next = "mh_or_wrong", fx = { align = { honor = -1 } } },
        { text = "I'd rather talk about something else.", next = "BACK" },
      },
    },
    mh_or_garrison = {
      lines = { { id = "mhorgarrison_default", text = "The young ones grumbled, and the old sailors from Kul Tiras grumbled louder, and one of them asked whether I'd be fletching Horde arrows next. I told him I'd sharpen his tongue if he liked, and he went quiet after that." } },
      choices = {
        { text = "That shut him up, then.", next = "BACK", reply = "For a week. Sailors hold their silence about as well as their ale.", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    mh_or_orc = {
      lines = { { id = "mhororc_default", text = "He didn't say much, since orcs rarely do with a human, but he ran a thumb along the edge and nodded the way my father used to. Then he paid in good silver and left a strip of boar jerky on the anvil, which I took for a compliment." } },
      choices = {
        { text = "Was it any good, the jerky?", next = "BACK", reply = "Tough as harness leather and twice as salty. I ate every bite.", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    mh_or_right = {
      lines = { { id = "mhorright_default", text = "That's how I see it. A smith who picks her customers by their colours isn't a smith any more, she's a quartermaster, and I've no head for that work." } },
      choices = {
        { text = "Your father would have agreed, I think.", next = "BACK", reply = "He'd have charged the orc double and then given him a discount. That was his way." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    mh_or_wrong = {
      lines = { { id = "mhorwrong_default", text = "Fair point. I'll not pretend I didn't think it while the iron was heating. But if the peace ever breaks, one axe won't be what breaks it, and I'd sooner they remembered that we treated them fair." } },
      choices = {
        { text = "Fair enough. I hope you're right.", next = "BACK", reply = "So do I, every time I hear a horn from the harbour." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "I came over with Lady Proudmoore's fleet and I've kept the garrison armed ever since. The damp here eats steel faster than any orc, so most of my day is fighting rust." } },
      again = { { id = "h_again", text = "Something else? Say it quick, the iron's cooling and I'll have to heat the whole thing again if it goes grey." } },
      choices = {
        { text = "Would you ever mend an orc's blade?", next = "mh_orc" },
        { text = "Keeping the garrison armed is hard work.", next = "BACK", reply = "It is. Lady Proudmoore relies on it.", fx = { align = { order = 1 } } },
        { text = "The garrison could buy cheaper blades.", next = "BACK", reply = "Then they'd break. Mind the sparks.", fx = { align = { order = -1 } } },
        { text = "How do you fight rust?", next = "rust" },
        { text = "You sailed with the fleet from Lordaeron?", next = "fleet" },
        { text = "Who taught you to smith?", next = "xtaught" },
        { text = "Does the garrison keep you busy?", next = "xbusy" },
        { text = "What's the best steel for this climate?", next = "xsteel" },
        { text = "I'm a warrior. What would you forge for me?", next = "xwarrior", when = { class = "WARRIOR" } },
        { text = "What's the strangest thing you've been asked to forge?", next = "w7_strange" },
        { text = "Thanks, Marie.", next = "END" },
      },
    },
    w7_strange = {
      lines = {
        { id = "w7_strange_l1", text = "A set of iron teeth for a dock hand who'd lost his in a brawl. I made them, against my better judgment, and he wore them for a week before he bit into a crab shell and broke the hinge." },
      },
      choices = {
        { text = "Did you fix them?", next = "w7_strange2" },
        { text = "You should've said no.", next = "w7_strange3" },
        { text = "Let's speak of something else, Marie.", next = "BACK" },
      },
    },
    w7_strange2 = {
      lines = {
        { id = "w7_strange2_l1", text = "I made him a second set out of bronze, which doesn't rust, and told him to stay away from crabs. He still comes by every month to have them polished, and he grins at me like I'm his favourite aunt." },
        { id = "w7_strange2_l2", when = { profession = "Blacksmithing" }, text = "A second set in bronze; you'll know why, iron rusts in a mouth faster than in this marsh. The hinge was the trick; I used a jeweller's pin. He still grins at me with them." },
      },
      choices = {
        { text = "That's quite a commission.", next = "BACK", reply = "Strangest I've had, and I've had a few." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    w7_strange3 = {
      lines = {
        { id = "w7_strange3_l1", text = "Probably. But he paid well, and a smith who refuses honest work in a town this size soon has none." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    rust = {
      lines = { { id = "r_default", text = "Oil every night, and a good scabbard, and never put a blade away wet. Most soldiers manage one of the three, and I see the rest of them at my rack." } },
      choices = { { text = "I'll oil mine. Something else.", next = "BACK" } },
    },
    fleet = {
      lines = { { id = "f_default", text = "I did, with my hammer wrapped in sailcloth and not much else. We left a dying kingdom behind us, and I'd sooner talk about steel than about that." } },
      choices = {
        { text = "Then we'll talk about steel.", next = "BACK", fx = { affinity = 1 } },
        { text = "Do you miss it?", next = "miss" },
      },
    },
    miss = {
      lines = { { id = "m_default", text = "I miss the forge my father built, and I miss the man himself. The rest is ash now, and Theramore is home, rain and all." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    xtaught = {
      lines = { { id = "xxtaught_d", text = "My father, in Kul Tiras, at a forge by the harbour where they made fittings for the Admiral's ships. I learned to keep iron from the sea before I learned to make a sword, and that's served me better here than anything." } },
      choices = {
        { text = "Kul Tiras? Do you still think of home?", next = "xhome" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xhome = {
      lines = { { id = "xxhome_d", text = "Sometimes, when the smoke goes right. But Admiral Proudmoore died on these shores, and the Lady stayed, and most of us who came with her decided that was the end of the argument." } },
      choices = {
        { text = "Was the Admiral wrong to attack the Horde?", next = "xadmiral" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xadmiral = {
      lines = { { id = "xxadmiral_d", text = "That's a question that splits this town down the middle, and I've heard both halves in my own shop. He was a great man, and he came here to fight a war the Lady had already ended." } },
      choices = {
        { text = "The Admiral was wrong. Jaina chose peace, and she was right.", next = "BACK", reply = "I think so too, though I'll not say it loud near the old sailors.", fx = { align = { order = -1 } } },
        { text = "He was her father and her admiral. She owed him obedience.", next = "BACK", reply = "Plenty here would shake your hand for that. I'll just say it cost her more than any of us.", fx = { align = { order = 1 } } },
      },
    },
    xbusy = {
      narr = "She drops a red-hot strip into the quench barrel, and the steam rolls across the counter.",
      lines = { { id = "xxbusy_d", text = "Busy enough that I never see the sun before noon. Swords rust, mail rusts, the hinges on the gate rust, and every time the dragons come down from the Wyrmbog someone needs a new shield." } },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xsteel = {
      lines = { { id = "xxsteel_d", text = "Good dwarven steel, oiled every night, and never stored wet, which in Dustwallow means never stored at all. A blade here wants a thick spine and a plain grip, because fancy work just gives the rust somewhere to hide." } },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xwarrior = {
      lines = { { id = "xxwarrior_d", text = "Something heavy with no frills, because out here you fight crocolisks and black dragonspawn, not duelists. Learn to keep it oiled and it'll outlast three of those pretty swords from Stormwind." } },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
  },
  topics = {
    kul_tiras = { { id = "tp_xkul_tiras", text = "Home, once. The forges by the harbour smelled of salt and tar, and I miss them some nights." } },
    rust = { { id = "tp_xrust", text = "The marsh's greatest weapon is rust. It's beaten more soldiers here than the dragons have." } },
    _none = { { id = "tp_none", text = "Not my trade. Ask at the inn, they've nothing better to do." } } },
}

-- Craig Nollward: cook at the Theramore inn.
P:NPC {
  key = "dw_craig_nollward", id = TODO_NPC("Craig Nollward"), name = "Craig Nollward", gender = "male",
  role = "trainer", tier = "service",
  communities = { "theramore" }, temper = { "cheerful" }, values = { "craft" },
  notices = { "craft" },
  impression = {
    first = "Craig Nollward cooks and sells food at the Theramore inn, and he has strong opinions about seasoning that he will share with anyone who stands still.",
    third = "{name} met Craig Nollward, the cook at the Theramore inn.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Hungry? Of course you are. Sit, friend; there's real fish in today's pot." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Hungry? Sit, if you must. Pay first." },
    { id = "g_default", text = "Hungry? You look hungry. Sit down, I've a pot of something that's nearly fish." },
  },
  notice = {
    { id = "n_cook", cat = "craft", when = { profession = "Cooking" },
      text = "A cook! Thank the Light. Tell me, do you salt before or after, because there's a man down the dock who's wrong about it." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = { { id = "h_default", text = "I feed the off-watch, the dock hands and anyone who wanders in out of the rain. I also teach a bit of cooking, if you've patience and a strong stomach." } },
      again = { { id = "h_again", text = "Ask me while I stir, friend; this pot sticks if I leave it for the length of a sneeze." } },
      choices = {
        { text = "A hot meal keeps the off-watch cheerful.", next = "BACK", reply = "Cheerful and quiet, which is how I like a watch. Nothing settles a guardsman like a full bowl and a dry seat.", fx = { align = { light = 1 } } },
        { text = "The soldiers should cook for themselves.", next = "BACK", reply = "They'd burn the place down. Pay first.", fx = { align = { light = -1 } } },
        { text = "Who's wrong about salt?", next = "stern" },
        { text = "What do you cook in a swamp?", next = "swamp" },
        { text = "What's the most popular dish on the docks?", next = "xdish" },
        { text = "Who do you feed, mostly?", next = "xwho" },
        { text = "This place smells better than the marsh.", next = "xsmell" },
        { text = "I'm a dwarf, and I want something with ale in it.", next = "xdwarf", when = { race = "Dwarf" } },
        { text = "What's your argument with Morgan Stern really about?", next = "w7_morgan" },
        { text = "Later, Craig.", next = "END" },
      },
    },
    w7_morgan = {
      lines = {
        { id = "w7_morgan_l1", text = "Salt, on the surface. Underneath, it's that he cooks for the Guard and I cook for everyone else, and the Guard eat better, and I'm jealous of his budget, and he's jealous of my customers." },
      },
      choices = {
        { text = "Have you ever cooked together?", next = "w7_morgan2" },
        { text = "Sounds like a petty feud.", next = "w7_morgan3" },
        { text = "I have another question for you, Craig.", next = "BACK" },
      },
    },
    w7_morgan2 = {
      lines = {
        { id = "w7_morgan2_l1", text = "Once, for the Lady's midsummer feast, and it was the best meal Theramore's ever had. We didn't speak to each other for a week afterward, because we each thought the other took the credit." },
        { id = "w7_morgan2_l2", when = { profession = "Cooking" }, text = "Once, for the Lady's midsummer feast. You'll know how it goes with two cooks in one kitchen; it was the best meal we ever made and we nearly came to blows over the gravy." },
      },
      choices = {
        { text = "You should do it again.", next = "BACK", reply = "Maybe next midsummer. If he admits I was right about the salt." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w7_morgan3 = {
      lines = {
        { id = "w7_morgan3_l1", text = "Petty as they come, and I love it. A town this small needs something to argue about that isn't the Horde." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    stern = {
      lines = { { id = "s_default", text = "Morgan Stern, who cooks for the guard. He salts after and he swears by bogbean leaves, and we've had the same argument every night for a year." } },
      choices = {
        { text = "Bogbean leaves?", next = "bogbean" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    bogbean = {
      lines = { { id = "b_default", text = "Bitter green things from the north marsh. He sends poor Ignatz out to pick them, raptors and all, and I still say the dish would be better without them." } },
      choices = { { text = "I'll take no side. Something else.", next = "BACK" } },
    },
    swamp = {
      lines = { { id = "sw_default", text = "Fish, crab, turtle if the hunters bring one back, and raptor when I'm desperate. Raptor's stringy, but it's honest food, which is more than I can say for anything with tentacles." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    xdish = {
      lines = { { id = "xxdish_d", text = "Crocolisk steak, done slow with a bit of pepper, because the soldiers bring in crocolisk tails every other day and they'll not waste the meat. It's tough as a boot if you rush it, and better than beef if you don't." } },
      choices = {
        { text = "Is crocolisk safe to eat?", next = "xsafe" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xsafe = {
      lines = { { id = "xxsafe_d", text = "Safe as anything in this swamp, which is to say mostly. Cut the green bits off, cook it through, and you'll live, though I've had a few complaints from the stomachs of new recruits." } },
      choices = {
        { text = "Do you teach the recipe?", next = "xteach" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xteach = {
      lines = { { id = "xxteach_d", text = "I'll teach anyone who'll stand over a fire for an hour without wandering off. Bring me the meat and I'll show you, and you'll never be hungry in Dustwallow again, only tired of crocolisk." } },
      choices = {
        { text = "I'll think about it.", next = "BACK" },
      },
    },
    xwho = {
      lines = { { id = "xxwho_d", text = "Off-watch guards, sailors off the Menethil boat, and the odd Horde courier who's brave enough to sit in a corner. Lady Jaina says we serve anyone peaceable, so I serve anyone peaceable, though some of the lads grumble." } },
      choices = {
        { text = "You'd serve an orc at your table?", next = "xorc" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xorc = {
      lines = { { id = "xxorc_d", text = "Served one last month. He ate like a soldier and paid like a gentleman, which is more than I can say for our own garrison. What do you think, should the Lady keep the door open?" } },
      choices = {
        { text = "Yes. Bread and peace go together.", next = "BACK", reply = "That's my thinking too. A full belly picks fewer fights, whatever colour it is.", fx = { align = { honor = 1 } } },
        { text = "No. Theramore should look after its own first.", next = "BACK", reply = "Well, you'll find plenty of the garrison who'd agree with you. I just cook, and the Lady decides.", fx = { align = { honor = -1 } } },
      },
    },
    xsmell = {
      narr = "He waves a ladle toward the shuttered window without looking up from the pot.",
      lines = { { id = "xxsmell_d", text = "It ought to, with the onions I go through. The trick is to keep the shutters closed on the marsh side, because the wind off the bog smells like a dead heron and gets into everything." } },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xdwarf = {
      lines = { { id = "xxdwarf_d", text = "Ale in it? I'll do you a stew with a splash of Thunderbrew, if the supply boat brought any, which it sometimes doesn't. Dwarves always ask for that, and I've never once had one complain about the result." } },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    crocolisk = { { id = "tp_xcrocolisk", text = "Tough meat, good flavour. Slow is the only way to cook it." } },
    theramore_inn = { { id = "tp_xtheramore_inn", text = "The inn's never empty. Soldiers come in wet and leave full, and I like it that way." } },
    _none = { { id = "tp_none", text = "Couldn't tell you, friend. Ask me what goes in a fish chowder and I'll talk till the pot boils dry." } } },
}

-- Helenia Olden: trade supplies, first house by the docks.
P:NPC {
  key = "dw_helenia_olden", id = TODO_NPC("Helenia Olden"), name = "Helenia Olden", gender = "female",
  role = "vendor", tier = "service",
  communities = { "theramore" }, temper = { "kindly" }, values = { "plain_dealing" },
  notices = { "craft" },
  impression = {
    first = "Helenia Olden sells trade supplies from the first house past Theramore's docks. She is the first shopkeeper most newcomers meet, and she seems to have made a habit of giving directions.",
    third = "{name} met Helenia Olden, who sells trade supplies near Theramore's docks.",
  },
  greetings = {
    { id = "g_disp_warm", when = { metBefore = true, disposition = { min = 65 } }, text = "Just off the boat again? Welcome back, friend. Directions are free, and so is a smile." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Just off the boat? Thread, dye, flux. Directions are free. That's all." },
    { id = "g_default", text = "Just off the boat? Everyone is, at first. I've thread, dye and flux, and directions are free." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = { { id = "h_default", text = "My shop's the first one off the dock, so I see every face that comes to Theramore. Most are lost, a few are trouble, and some just need a spool of thread." } },
      again = { { id = "h_again", text = "Directions, thread, a dry corner to stand in; I've a little of all three." } },
      choices = {
        { text = "A friendly face makes a new town easier.", next = "BACK", reply = "It does, and I've smiled at every new face off the boats for six years.", fx = { align = { light = 1 } } },
        { text = "Newcomers can find their own way.", next = "BACK", reply = "They can. Most get lost.", fx = { align = { light = -1 } } },
        { text = "Where should a newcomer go first?", next = "where" },
        { text = "What kind of trouble comes off the boat?", next = "trouble" },
        { text = "What do you sell the most of?", next = "xsell" },
        { text = "You must hear a lot of gossip here.", next = "xgossip" },
        { text = "What brought you to Theramore?", next = "xwhy" },
        { text = "I'm a tailor. Is your thread any good?", next = "xtailor", when = { profession = "Tailoring" } },
        { text = "What's the funniest thing a newcomer has asked you?", next = "w7_funny" },
        { text = "Thank you, Helenia.", next = "END" },
      },
    },
    w7_funny = {
      lines = {
        { id = "w7_funny_l1", text = "A young gnome off the Menethil boat who asked me where the city was, and I said this was it, and he looked about at the docks and the inn and the citadel and said, 'Oh, but where's the rest of it?'" },
      },
      choices = {
        { text = "What did you tell him?", next = "w7_funny2" },
        { text = "Theramore is small.", next = "w7_funny3" },
        { text = "Let me ask you about something else, Helenia.", next = "BACK" },
      },
    },
    w7_funny2 = {
      lines = {
        { id = "w7_funny2_l1", text = "I told him the rest of it was across the sea, under the plague, and that this was all of Lordaeron that got away. He went very quiet and bought a spool of blue thread, and I haven't forgotten his face." },
        { id = "w7_funny2_l2", when = { race = "Gnome" }, text = "I told him the rest was under the plague in Lordaeron. You'll understand that better than most; your people lost a whole city too. He bought blue thread, and I think of him whenever I sell a spool." },
      },
      choices = {
        { text = "That's sad.", next = "BACK", reply = "It is. But we're still here, and so is he." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w7_funny3 = {
      lines = {
        { id = "w7_funny3_l1", text = "Small, and stubborn, and ours. We'll grow, given time and a little less fog." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    where = {
      lines = { { id = "w_default", text = "The inn for a bed, the keep if you're looking for work, and Lady Proudmoore's tower only if you've been sent for. The guards will point you right if I haven't." } },
      choices = {
        { text = "What sort of work at the keep?", next = "work" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    work = {
      lines = { { id = "wk_default", text = "Deserters in the marsh, raptors, the black dragons to the south, and something about Stonemaul ogres. There's always more trouble than soldiers here." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    trouble = {
      lines = { { id = "t_default", text = "Men who left something bad behind in Lordaeron and think the sea will hide it. It doesn't, and the guard usually works it out before I do." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    xsell = {
      lines = { { id = "xxsell_d", text = "Thread and flux, mostly, because soldiers tear their coats and smiths burn through flux like it's water. Dye sells to the officers, who like their colours bright even in a swamp." } },
      choices = {
        { text = "Bright colours in a swamp seems foolish.", next = "xcolour" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xcolour = {
      lines = { { id = "xxcolour_d", text = "Foolish, maybe, but a blue coat in the fog tells the guard you're one of theirs before he shoots. Captain Vimes insisted on it after a sentry put an arrow in a supply clerk." } },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xgossip = {
      narr = "She glances at the open door before she answers, and lowers her voice.",
      lines = { { id = "xxgossip_d", text = "Too much, and I keep most of it behind the counter where it belongs. Lately it's all about the hoofprints by the burnt inn, and whether the Horde's up to something or someone wants it to look that way." } },
      choices = {
        { text = "What do you think?", next = "xthink" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xthink = {
      lines = { { id = "xxthink_d", text = "That a peace is a fragile thing, and there are folk on both sides who'd like to see it break. Some say Theramore's too soft on the Horde, and some say it's the only sense left in the world." } },
      choices = {
        { text = "Jaina's right. Peace with Thrall is worth protecting.", next = "BACK", reply = "You and I would get along, I think, and the Lady too.", fx = { align = { light = 1 } } },
        { text = "Trusting orcs will cost Theramore dearly someday.", next = "BACK", reply = "Well, you're not alone in saying so. I hope you're wrong, that's all.", fx = { align = { light = -1 } } },
      },
    },
    xwhy = {
      lines = { { id = "xxwhy_d", text = "My husband was a sailor in the Proudmoore fleet, and when it came here, so did I. He sails the Menethil run now, and I mind the shop and watch the boats come in." } },
      choices = {
        { text = "Do you worry when he sails?", next = "xworry" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xworry = {
      lines = { { id = "xxworry_d", text = "Every time, because the sea between here and Menethil has pirates and storms and worse. But he always comes back with a story and a bad cold, so I've learned to keep a pot of tea ready." } },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xtailor = {
      lines = { { id = "xxtailor_d", text = "It's good thread from Lakeshire mills, not the rough sailcloth stuff the docks use. Bring me silk or mageweave from the marsh and you'll want the finer spools, and I keep those on the top shelf." } },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
  },
  topics = {
    menethil = { { id = "tp_xmenethil", text = "The boat to Menethil runs when the weather lets it. My husband's on it more often than he's home." } },
    theramore = { { id = "tp_xtheramore", text = "Theramore was a swamp when we got here. Now it's a city, and I helped, with thread." } },
    _none = { { id = "tp_none", text = "I sell thread, love, not secrets. Try the inn." } } },
}

-- Timothy Worthington: tailoring trainer.
P:NPC {
  key = "dw_timothy_worthington", id = TODO_NPC("Timothy Worthington"), name = "Timothy Worthington", gender = "male",
  role = "trainer", tier = "service",
  communities = { "theramore" }, temper = { "fussy" }, values = { "craft" },
  notices = { "craft" },
  impression = {
    first = "Timothy Worthington trains tailors in Theramore and keeps his own clothes spotless, which in Dustwallow Marsh is a small miracle he is quietly proud of.",
    third = "{name} met Timothy Worthington, Theramore's tailoring trainer.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Ah, friend. You may keep your boots on; I trust you not to track mud." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Wipe your boots. Please." },
    { id = "g_default", text = "Please wipe your boots. I've mud enough from the soldiers, and I've only just finished brushing the bench." },
  },
  notice = {
    { id = "n_tailor", cat = "craft", when = { profession = "Tailoring" },
      text = "A fellow tailor, and your seams are straight, which I can't say for half the garrison. Come and see what I can teach you." },
  },
  start = "hello",
  nodes = {
    yhardest = {
      lines = {
        { id = "ybdwtimothyworthington1", text = "Silk, because it hates water, and leather, because it stinks of it. The worst job I ever had was a sentry's cloak that had been soaked for a week. I could smell the bog on my hands for a month." },
        { id = "ybdwtimothyworthington2", when = { profession = "Tailoring" }, text = "You'll know already, then. Never cut silk on a damp day, and keep your shears oiled, or the marsh will eat them by the season's end." },
      },
      choices = {
        { text = "Good tailoring takes careful hands.", next = "BACK", reply = "Hands that rush leave puckers no iron will press out. I'm glad someone appreciates the patience of it.", fx = { align = { order = 1 } } },
        { text = "Clothes are clothes. Just stitch them.", next = "BACK", reply = "Then stitch them yourself.", fx = { align = { order = -1 } } },
        { text = "Do you miss Dalaran?", next = "ydalaran" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ydalaran = {
      lines = {
        { id = "ybdwtimothyworthington3", text = "I miss the dry air and the libraries. I don't miss the magi. When the Lady leaves the island, the town fills with whispers that she'll not come back, and I find myself thinking about what I'd do if Dalaran called her home." },
      },
      choices = {
        { text = "Stay with Theramore. This is your home now.", next = "BACK", reply = "I believe it is. My needles have grown used to the damp, at least.", fx = { align = { order = 1 } } },
        { text = "Follow the Lady wherever she goes.", next = "BACK", reply = "Oh, I'd follow her to the far end of Kalimdor if she asked. Heaven help my seams, though.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "I teach tailoring to anyone with steady hands and keep the officers' uniforms presentable. Mageweave is the cloth of the hour, if you can find it." } },
      again = { { id = "h_again", text = "Yes? Do mind the cloth on the bench." } },
      choices = {
        { text = "Where does mageweave come from?", next = "mageweave" },
        { text = "Clean clothes in a swamp seems hopeless.", next = "clean" },
        { text = "How did you become a tailor?", next = "xhow" },
        { text = "Whose uniforms do you mend?", next = "xuniforms" },
        { text = "What would you make with the right cloth?", next = "xdream" },
        { text = "I'm a mage. Do you make robes for casters?", next = "xmage", when = { class = "MAGE" } },
        { text = "Will you teach me the Dalaran cut?", next = "BACK", when = { profession = "Tailoring" }, reply = "Gladly. Keep the bias true and never trim a hem before you've hung it, and you'll be ahead of most magi already." },
        { text = "What's the hardest thing to sew in a swamp?", next = "yhardest" },
        { text = "What's Captain Vimes like to sew for?", next = "w7_vimes" },
        { text = "Good day, Timothy.", next = "END" },
      },
    },
    w7_vimes = {
      lines = {
        { id = "w7_vimes_l1", text = "Exacting. He wants his coat pressed, his buttons polished and his seams straight to the width of a hair, and he checks. With a ruler. I respect him enormously and I would like, just once, to hem his trousers an inch short." },
      },
      choices = {
        { text = "Have you ever done it?", next = "w7_vimes2" },
        { text = "He sounds like a good officer.", next = "w7_vimes3" },
        { text = "I'd like to talk about something else, Timothy.", next = "BACK" },
      },
    },
    w7_vimes2 = {
      lines = {
        { id = "w7_vimes2_l1", text = "Never, though I've dreamed of it. He'd notice within a heartbeat and say nothing at all, and just look at me, and that would be far worse than any shouting." },
        { id = "w7_vimes2_l2", when = { profession = "Tailoring" }, text = "Never; you know as well as I do that a tailor's honour is in the hem. But I've let his collar out a quarter-inch for comfort without telling him, and he's said twice that it fits better than ever." },
      },
      choices = {
        { text = "Your secret's safe.", next = "BACK", reply = "Thank you. A tailor's secrets are all in the seams." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w7_vimes3 = {
      lines = {
        { id = "w7_vimes3_l1", text = "That's exactly what makes him exhausting. A careless captain's coat is easy; a careful one's is a lifetime of work." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    mageweave = {
      lines = { { id = "mw_default", text = "Off the backs of those who can afford it, mostly, so the ogres and the cultists and the like. I won't ask how you come by it, and you needn't tell me." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    clean = {
      lines = { { id = "c_default", text = "It is hopeless, which is exactly why it matters. If the officers look like soldiers, the soldiers remember they are, and Lady Proudmoore notices these things." } },
      choices = {
        { text = "Appearances keep discipline. You're right.", next = "BACK", reply = "Someone finally understands.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "A soldier fights just as well muddy.", next = "BACK", reply = "Perhaps, but he salutes worse.", fx = { align = { order = -1 } } },
      },
    },
    xhow = {
      lines = { { id = "xxhow_d", text = "I apprenticed in Dalaran, sewing robes for magi who never once said thank you. When the city fell under the Scourge's shadow I took passage with the Lady, because she at least remembers her tailor's name." } },
      choices = {
        { text = "You knew Jaina in Dalaran?", next = "xjaina" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xjaina = {
      lines = { { id = "xxjaina_d", text = "Knew is a strong word, but I hemmed her apprentice robes once and she apologised for standing on my pins. A mage who apologises is rarer than a clean boot in this marsh." } },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xuniforms = {
      narr = "He holds up a coat sleeve to the light and sighs at a mud stain no bigger than a coin.",
      lines = { { id = "xxuniforms_d", text = "The officers', mostly, and Captain Vimes' in particular, because he insists his coat be presentable even when he's knee-deep in a bog. I approve of the principle and despair of the practice." } },
      choices = {
        { text = "Is looking smart really important here?", next = "xsmart" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xsmart = {
      lines = { { id = "xxsmart_d", text = "I've heard both sides argued at my bench, mostly by soldiers who want to get out of polishing." } },
      choices = {
        { text = "Yes. A tidy garrison is a disciplined one.", next = "BACK", reply = "At last someone sensible has walked through my door.", fx = { align = { order = 1 } } },
        { text = "No. Mud is honest. Polish is for parades.", next = "BACK", reply = "Hmph. Then I suppose you'll be wanting to mend your own coat.", fx = { align = { order = -1 } } },
      },
    },
    xdream = {
      lines = { { id = "xxdream_d", text = "Mageweave, enough of it, and silk from the marsh spiders for the lining. I'd make the Lady a proper winter robe, because the citadel is draughty and she works far too late." } },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xmage = {
      lines = { { id = "xxmage_d", text = "Gladly. Mageweave takes an enchantment better than any linen, and I can teach you to cut a robe that won't catch on a staff. Dalaran's patterns, though I'll thank you not to tell Dalaran." } },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    silk = { { id = "ycdwtimothyworthington1", text = "Hates water, and so does my temper when I have to sew it here." } },
    vimes = { { id = "ydwtimothyworthington1", text = "Captain Vimes keeps the most presentable coat on the isle, and he gets the most mud on it." } },
    dalaran = { { id = "tp_xdalaran", text = "I sewed robes there once. The magi were brilliant and very hard on the hems." } },
    mageweave = { { id = "tp_xmageweave", text = "Good cloth, soft and strong. Most of it comes off bandits and cultists, which I try not to think about." } },
    _none = { { id = "tp_none", text = "I'm sure I couldn't say. I keep to my needles." } } },
}

-- Medic Helaina: a young first aid medic.
P:NPC {
  key = "dw_medic_helaina", id = TODO_NPC("Medic Helaina"), name = "Medic Helaina", gender = "female",
  role = "trainer", tier = "service",
  communities = { "theramore" }, temper = { "earnest" }, values = { "healing" },
  notices = { "craft", "kit" },
  impression = {
    first = "Medic Helaina is young for a medic and works harder than anyone to make up for it. She learned her trade from the healers of the Alliance and treats the guard's cuts and fevers on Theramore Isle.",
    third = "{name} met Medic Helaina, a first aid medic on Theramore Isle.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Are you hurt? Sit, friend; I'll look at you even if you're not." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Are you hurt? Sit. I'll look, then you can go." },
    { id = "g_default", text = "Are you hurt? Sit down and let me look, even if you think it's nothing." },
    { id = "g_low", when = { health = { max = 0.5 } }, text = "You're bleeding on my floor. Sit, please, before you fall over." },
  },
  notice = {
    { id = "n_aid", cat = "craft", when = { profession = "First Aid" },
      text = "You carry bandages. Good. Let me see how you wrap them, because most people do it too loosely." },
  },
  start = "hello",
  nodes = {
    hl_desert = {
      lines = {
        { id = "hlt_default", narr = "She glances at the door before she answers, and lowers her voice.", text = "I already have, though I'll thank you to keep it to yourself. A lad from the garrison came in one night with marsh fever, half out of his head, and I knew his face from the notices by the gate. He'd run off to the deserters hiding on the coast, and he came back because none of them knew how to break a fever." },
      },
      choices = {
        { text = "What happened to him?", next = "hl_de_after" },
        { text = "Do many soldiers desert out here?", next = "hl_de_why" },
        { text = "You should have reported him. The law is the law.", next = "hl_de_law", fx = { align = { order = 1 } } },
        { text = "A healer owes the sick, not the stockade.", next = "hl_de_heal", fx = { align = { order = -1 } } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    hl_de_after = {
      lines = { { id = "hldeafter_default", text = "I broke the fever by morning, gave him dry socks and a day's bread, and he went back out the window he came in by. I don't know whether he went back to them or somewhere else entirely, and I've decided not to wonder." } },
      choices = {
        { text = "Dry socks, even for a deserter?", next = "BACK", reply = "Especially for a deserter. Rot doesn't care which side of the gate you sleep on.", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hl_de_why = {
      lines = { { id = "hldewhy_default", text = "Fever, mostly, and fear of the dragons, and letters from home saying the farm needs hands. The marsh wears a soldier down long before any enemy does, and some of them simply stop being able to bear it." } },
      choices = {
        { text = "Then the marsh is the real enemy.", next = "BACK", reply = "I've always said so, and nobody ever listens to the medic." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hl_de_law = {
      lines = { { id = "hldelaw_default", text = "I know, and I've lain awake over it more than once. But if I'd called the guard, he'd have died in the stockade of a fever I could break in a night, and I don't believe Captain Vimes would have wanted that either." } },
      choices = {
        { text = "Then perhaps you report him now, after the fact.", next = "BACK", reply = "Perhaps. I'll think on it, and I'll likely still be thinking on it next year." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hl_de_heal = {
      lines = { { id = "hldeheal_default", text = "My mother taught me the same in Southshore: you treat whoever is bleeding on your floor, and let the magistrates sort out the rest. I'm glad to hear someone else say it plainly." } },
      choices = {
        { text = "Your mother sounds wise.", next = "BACK", reply = "She's wise and stubborn as a mule, and I'm told I take after her in both.", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "My days go to patching up the garrison and teaching first aid to anyone who'll learn. In this marsh it's fever as often as swords, and fever doesn't care how brave you are." } },
      again = { { id = "h_again", text = "Quickly, please, I've a soldier with marsh rot on the cot and he will not stop picking at it." } },
      choices = {
        { text = "Would you ever treat a deserter?", next = "hl_desert" },
        { text = "First aid saves more lives than swords.", next = "BACK", reply = "It does. Thank you for saying so.", fx = { align = { light = 1 } } },
        { text = "First aid is for those who can't fight.", next = "BACK", reply = "Everyone bleeds when it matters. Sit.", fx = { align = { light = -1 } } },
        { text = "What's the worst you see here?", next = "worst" },
        { text = "Who taught you?", next = "teacher" },
        { text = "How did you become a medic?", next = "xhow" },
        { text = "What's marsh rot, exactly?", next = "xrot" },
        { text = "You look like you haven't slept.", next = "xsleep" },
        { text = "I'm a priest. Could the Light help your patients?", next = "xpriest", when = { class = "PRIEST" } },
        { text = "What would make your work easier?", next = "w7_easier" },
        { text = "Thanks, Helaina.", next = "END" },
      },
    },
    w7_easier = {
      lines = {
        { id = "w7_easier_l1", text = "Dry socks, honestly. Half the marsh rot I treat would never happen if the soldiers changed their socks every watch. I've asked Captain Vimes for an order, and he says he can't order men to change their socks." },
      },
      choices = {
        { text = "Why not?", next = "w7_easier2" },
        { text = "I'll change my socks.", next = "w7_easier3" },
        { text = "Can we turn to something else, Helaina?", next = "BACK" },
      },
    },
    w7_easier2 = {
      lines = {
        { id = "w7_easier2_l1", text = "He says it would be undignified, and I said rot between the toes is undignified, and he went red and changed the subject. I've started handing out socks with every bandage, and the men take them, and some of them even wear them." },
        { id = "w7_easier2_l2", when = { class = "WARRIOR" }, text = "He says it's undignified. You're a soldier, you'll know how it is: nobody wants to be the first to care about his feet. Change yours every watch out here, please, and set an example for the young ones." },
      },
      choices = {
        { text = "Good luck with the socks.", next = "BACK", reply = "Thank you. It's a war, but I'm winning, slowly." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    w7_easier3 = {
      lines = {
        { id = "w7_easier3_l1", text = "Thank you. You'd be amazed how rare that promise is." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    worst = {
      lines = { { id = "w_default", text = "Raptor bites that go bad in the damp. If you're bitten out there, clean it with boiled water the same day, not the next, or you'll be back here losing the arm." } },
      choices = {
        { text = "Boiled water. I'll remember.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    teacher = {
      lines = { { id = "t_default", text = "The field healers, mostly, in the camps after the war. They had more wounded than hands, so they taught anyone who didn't faint." } },
      choices = {
        { text = "You didn't faint?", next = "faint" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    faint = {
      lines = { { id = "f_default", text = "Once, the first day, but I came back the second. They said that was the part that counted." } },
      choices = { { text = "It is. Something else.", next = "BACK" } },
    },
    xhow = {
      lines = { { id = "xxhow_d", text = "My mother was a midwife in Southshore, and I held her lamp from the time I could stand. When the fleet sailed I came along to bind wounds, and nobody's sent me home since." } },
      choices = {
        { text = "Southshore? Do you hear from there?", next = "xsouth" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xsouth = {
      lines = { { id = "xxsouth_d", text = "Now and then, through the Menethil boat, and the news is never good. The Forsaken are thick in the hills and the Syndicate rob the roads, and my mother writes that she's fine, which means she isn't." } },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xrot = {
      lines = { { id = "xxrot_d", text = "It starts as a rash between the toes and climbs, and if you leave it, it eats the skin right off you. Dry socks, clean bandages and a salve of swiftthistle keep it off, if the soldiers would listen." } },
      choices = {
        { text = "They won't listen to you?", next = "xlisten" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xlisten = {
      lines = { { id = "xxlisten_d", text = "Pride, mostly. A soldier would sooner die brave than change his socks, I sometimes think. Should I order them, or let them learn the hard way?" } },
      choices = {
        { text = "Order them. Their lives are worth a little pride.", next = "BACK", reply = "I will, then. Captain Vimes owes me a favour or two.", fx = { align = { order = 1 } } },
        { text = "Let them learn. Grown soldiers choose for themselves.", next = "BACK", reply = "Fine, then. I'll leave the salve on the shelf and wait for them to come limping.", fx = { align = { order = -1 } } },
      },
    },
    xsleep = {
      narr = "She rubs her eyes with the back of a wrist, careful of the blood on her hands.",
      lines = { { id = "xxsleep_d", text = "I sleep when the infirmary's empty, and it hasn't been empty since the new recruits arrived. But a medic who complains about being tired is a medic who isn't working, so I'll thank you to keep it between us." } },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xpriest = {
      lines = { { id = "xxpriest_d", text = "The Light helps, of course it does, and I'm glad of every priest who stops in. But a prayer doesn't keep a wound clean for a week, and a good bandage does, so I'd have you learn both." } },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    marsh_rot = { { id = "tp_xmarsh_rot", text = "Dry socks, clean wraps, a swiftthistle salve. Simple, and nobody does it." } },
    southshore = { { id = "tp_xsouthshore", text = "My mother still delivers babies in Southshore, with the Forsaken over the hill. She's braver than I am." } },
    _none = { { id = "tp_none", text = "I don't know about that, I'm afraid. Ask me about a wound instead." } } },
}

-- Theramore Lieutenant.
P:NPC {
  key = "dw_theramore_lieutenant", id = TODO_NPC("Theramore Lieutenant"), name = "Theramore Lieutenant", gender = "male",
  role = "soldier", tier = "service",
  communities = { "theramore" }, temper = { "stern" }, values = { "duty" },
  notices = { "class" },
  impression = {
    first = "The Theramore Lieutenants keep the watch on the isle and answer to Captain Garran Vimes. This one looked at me as if I were a report he had not yet decided to file.",
    third = "{name} spoke with a Theramore Lieutenant on the isle.",
  },
  greetings = {
    { id = "g_disp_warm", when = { metBefore = true, disposition = { min = 65 } }, text = "Welcome back, friend. Theramore is glad of your help, always." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "State your business on the isle, please." },
    { id = "g_default", text = "State your business on the isle, please. If it's honest, you'll find us glad of the help." },
  },
  start = "hello",
  nodes = {
    ybest = {
      lines = {
        { id = "ybdwtheramorelieutenant1", text = "Combat Master Criton would say whoever he trained last, and Captain Thomas would hand you a ledger. I'd say the sentries at Sentry Point, because Captain Wymor runs the only post that's never once been late with a report." },
        { id = "ybdwtheramorelieutenant2", when = { class = { "WARRIOR", "PALADIN" } }, text = "You've the look of someone who'd make my rotation. Ask at the citadel and I'll pencil you in for the north wall." },
      },
      choices = {
        { text = "Theramore keeps the peace for everyone.", next = "BACK", reply = "It does. Lady Proudmoore sees to it.", fx = { align = { order = 1 } } },
        { text = "Theramore should strike the Horde first.", next = "BACK", reply = "That's not our way. State your business.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    yborder = {
      lines = {
        { id = "ydwtheramorelieutenant1", text = "Northwatch writes that the orcs are massing, and the orcs write that Northwatch is provoking them. The Lady reads both letters and sighs, and I file them. Somebody's lying, or nobody is and it's worse." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "The watch rotation's mine, and I pass reports up to Captain Vimes. Between the deserters, the Horde scouts and the dragons, there's never a short report." } },
      again = { { id = "h_again", text = "Brief as you can, please; Captain Vimes wants this rotation sheet before the evening bell." } },
      choices = {
        { text = "What's in the reports lately?", next = "reports" },
        { text = "Where do I find Captain Vimes?", next = "vimes" },
        { text = "What's the rotation like?", next = "xrota" },
        { text = "Tell me about the deserters.", next = "xdesert" },
        { text = "You look like you'd rather be in the field.", next = "xfield" },
        { text = "I'm a warrior. Do you need another blade?", next = "xwarrior", when = { class = "WARRIOR" } },
        { text = "What's the latest from the Barrens border?", next = "yborder", when = { faction = "Alliance" } },
        { text = "Who's the best soldier on your rotation?", next = "ybest" },
        { text = "What's the hardest report you've had to write?", next = "w7_report" },
        { text = "Carry on, lieutenant.", next = "END" },
      },
    },
    w7_report = {
      lines = {
        { id = "w7_report_l1", text = "The one after the Shady Rest burned. Three dead, an inn gone, and the only clues a few hoofprints and a lot of rumours. I wrote it four times before I could stand to send it up to the captain." },
      },
      choices = {
        { text = "Why was it so hard?", next = "w7_report2" },
        { text = "Reports are just paper.", next = "w7_report3" },
        { text = "Can we turn to something else, lieutenant?", next = "BACK" },
      },
    },
    w7_report2 = {
      lines = {
        { id = "w7_report2_l1", text = "I wrote it a dozen ways, and every one of them sounded like the Horde did it, which I don't believe. Write it badly and I could have started a war, so I wrote what I saw, and nothing more, and hoped it was enough." },
        { id = "w7_report2_l2", when = { faction = "Horde" }, text = "Every draft sounded like an accusation against your people, and I don't believe it was them. I wrote only what I saw. I hope, for both our sakes, that someone finds the truth soon." },
      },
      choices = {
        { text = "You did the right thing.", next = "BACK", reply = "So we all hope. The Lady thought so, at least." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w7_report3 = {
      lines = {
        { id = "w7_report3_l1", text = "To you. To the men who read them, they're the difference between a patrol and a war." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    reports = {
      lines = {
        { id = "r_default", text = "Orcs seen near the Shady Rest, and some of the men are calling for blood. The Lady wants it looked into before anyone draws steel, and I'm of the same mind." },
        { id = "r_orc", when = { questDone = TODO_QUEST("The Orc Report") }, text = "Your report on the orcs reached the captain. He read it twice, which is more than he does for mine." },
      },
      choices = {
        { text = "Peace with the Horde is worth keeping.", next = "BACK", reply = "Lady Proudmoore thinks so, and I follow her.", fx = { align = { order = 1 } } },
        { text = "The Horde will break the peace anyway.", next = "BACK", reply = "Maybe, but not because we broke it first.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    vimes = {
      lines = { { id = "v_default", text = "In the keep, behind a desk he hates. He'd rather be on the walls, and so would I, but the Lady wants every report read twice, and we're the ones she trusts with them." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    xrota = {
      lines = { { id = "xxrota_d", text = "Four watches a day, each one a little shorter than the soldiers want and a little longer than the marsh allows. I pair the new recruits with the old hands, because a recruit alone in the fog sees ghosts in every reed." } },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xdesert = {
      narr = "His jaw tightens, and he squares the stack of reports on the table without looking at them.",
      lines = { { id = "xxdesert_d", text = "They've a camp out in the marsh, and they call themselves free men while they rob our supply wagons. Some of them I trained myself, which makes it worse." } },
      choices = {
        { text = "What drove them to leave?", next = "xwhy" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xwhy = {
      lines = { { id = "xxwhy_d", text = "They didn't care for peace with the Horde, or for mud, or for the pay, depending which one you ask. Some say we should hang them, and some say we should take them back." } },
      choices = {
        { text = "What would you do?", next = "xdo" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xdo = {
      lines = { { id = "xxdo_d", text = "I'd rather hear what you'd do, honestly, since I've argued it with myself all week." } },
      choices = {
        { text = "Desertion is betrayal. They should hang.", next = "BACK", reply = "The law says so, and Captain Vimes would agree with you. I'll put it in the report.", fx = { align = { order = 1 } } },
        { text = "Offer them a way home. Theramore needs every sword.", next = "BACK", reply = "A soft answer, and I half believe it. The Lady might too.", fx = { align = { order = -1 } } },
      },
    },
    xfield = {
      lines = { { id = "xxfield_d", text = "Is it that obvious? I was a sergeant in the field before they gave me a desk and a stack of paper. Captain Vimes says a good lieutenant knows the marsh from the reports, and I say he knows it better from the mud." } },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xwarrior = {
      lines = { { id = "xxwarrior_d", text = "Always, and Captain Vimes takes on capable help for the marsh patrols. Ask him in the citadel, and tell him the lieutenant sent you, so he knows you've been vetted." } },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },
  topics = {
    wymor = { { id = "ybdwtheramorelieutenant3", text = "Captain Wymor runs Sentry Point. Dry reports, never late." } },
    northwatch = { { id = "ydwtheramorelieutenant2", text = "Admiral Proudmoore's old men hold Northwatch, and they don't take orders from the Lady." } },
    deserters = { { id = "tp_xdeserters", text = "Former soldiers who'd sooner rob our wagons than stand our walls. I trained some of them." } },
    vimes = { { id = "tp_xvimes", text = "Captain Garran Vimes runs the garrison. He's fair and he's tired, like the rest of us." } },
    _none = { { id = "tp_none", text = "That's not in my orders. Ask at the keep." } } },
}

-- Theramore Sentry.
P:NPC {
  key = "dw_theramore_sentry", id = TODO_NPC("Theramore Sentry"), name = "Theramore Sentry", gender = "male",
  role = "guard", tier = "service",
  communities = { "theramore" }, temper = { "weary" }, values = { "duty" },
  notices = {},
  impression = {
    first = "The Theramore Sentries stand on the walls and towers around the isle, watching the marsh for anything that moves. This one was wet through and did not seem to expect otherwise.",
    third = "{name} spoke with a Theramore Sentry.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Halt, and good day, friend. You're always welcome here." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Halt. You're not a raptor, so you may pass. Barely." },
    { id = "g_default", text = "Halt, and good day. You're not a raptor, so you're welcome enough." },
    { id = "g_night", when = { timeOfDay = "night" }, text = "Quiet, please. You hear more of the marsh at night when nobody's talking." },
  },
  start = "hello",
  nodes = {
    yfamily = {
      lines = {
        { id = "ybdwtheramoresentry1", text = "A wife in the town, and a little girl who wants a raptor for a pet. I've told her raptors eat little girls, and she says that's only the bad ones. She'll go far, if the marsh lets her." },
        { id = "ybdwtheramoresentry2", when = { pet = { type = "Beast" } }, text = "She'd love your animal. Bring it past the market one day, if you can, and keep it off the bread stall." },
      },
      choices = {
        { text = "Standing guard keeps families safe.", next = "BACK", reply = "It does. My little girl sleeps soundly.", fx = { align = { order = 1 } } },
        { text = "Guarding a gate is easy work.", next = "BACK", reply = "Try it in the fog with raptors about.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    yhome = {
      lines = {
        { id = "ydwtheramoresentry1", text = "Stratholme, though I don't say it much. I was a baker's boy, and I left the year before the plague reached the granaries. Every one of my family stayed." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "I stand watch and I count what comes out of the marsh. Raptors, deserters, now and then a black dragon high up, and fog, always fog." } },
      again = { { id = "h_again", text = "Quickly, please; the sergeant counts how many words I say on watch, and I'm over already." } },
      choices = {
        { text = "Dragons fly this far north?", next = "dragons" },
        { text = "Deserters?", next = "deserters" },
        { text = "What's the strangest thing you've seen?", next = "xstrange" },
        { text = "How do you stay awake out here?", next = "xawake" },
        { text = "Do raptors really come this close?", next = "xraptor" },
        { text = "I'm a hunter. I could help with those raptors.", next = "xhunter", when = { class = "HUNTER" } },
        { text = "Where are you from originally?", next = "yhome", when = { race = "Human" } },
        { text = "Do you have family here?", next = "yfamily" },
        { text = "What do you think that blue light in the fog was?", next = "w7_light" },
        { text = "Stay dry.", next = "END" },
      },
    },
    w7_light = {
      lines = {
        { id = "w7_light_l1", text = "I've thought about it every night since. Some say ghosts from the old ships that sank off the coast, and some say marsh gas, and the old dock hands say it's a will-o'-the-wisp that leads sailors to drown." },
      },
      choices = {
        { text = "What do you think?", next = "w7_light2" },
        { text = "It was probably marsh gas.", next = "w7_light3" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    w7_light2 = {
      lines = {
        { id = "w7_light2_l1", text = "It was looking for something, if you ask me. It moved slow, back and forth, like a man searching a field. And I hope it found it, whatever it was, because I don't want it coming any closer to my wall." },
        { id = "w7_light2_l2", when = { class = { "PRIEST", "PALADIN" } }, text = "I think it was a soul that hasn't found rest. You'd know better than I, Light keep you. If you're ever on the north wall at night and see it, would you say something over it? I don't know the words." },
      },
      choices = {
        { text = "I'll keep an eye out.", next = "BACK", reply = "Thank you. I'll sleep a little better for it." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w7_light3 = {
      lines = {
        { id = "w7_light3_l1", text = "Probably. That's what I tell the recruits, anyway. I don't tell them about the humming." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    dragons = {
      lines = { { id = "d_default", text = "Not often, but I've seen them, black as a coal against the clouds. They come from the Wyrmbog to the south, and they never land, thank the Light." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    deserters = {
      lines = { { id = "de_default", text = "Men who ran off into the marsh, and some have turned bandit since. I knew a few of them once, which makes the watch longer." } },
      choices = {
        { text = "They chose their road.", next = "BACK", reply = "They did, and it's a hard one.", fx = { align = { order = 1 } } },
        { text = "Maybe they had reasons.", next = "BACK", reply = "Maybe. I'd still have to stop them.", fx = { align = { order = -1 } } },
      },
    },
    xstrange = {
      lines = { { id = "xxstrange_d", text = "A light moving out in the fog one night, blue and slow, like a lantern carried by nobody. It went toward the old ruins in the south and never came back, and the sergeant told me not to put it in my report." } },
      choices = {
        { text = "He wouldn't let you report it?", next = "xreport" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xreport = {
      lines = { { id = "xxreport_d", text = "He said ghost stories make the recruits jumpy, and jumpy recruits shoot at herons. Should I have put it in anyway?" } },
      choices = {
        { text = "Yes. A sentry reports what he sees, whatever it is.", next = "BACK", reply = "I thought so. I'll write it in tonight, and the sergeant can scowl.", fx = { align = { order = 1 } } },
        { text = "No. Some things are better kept to yourself.", next = "BACK", reply = "Maybe you're right. I've kept it this long, and nobody's died of it yet.", fx = { align = { order = -1 } } },
      },
    },
    xawake = {
      narr = "He stifles a yawn behind a gloved fist and straightens up at once.",
      lines = { { id = "xxawake_d", text = "Strong tea, cold water on the face and counting the frogs. There are a great many frogs in Dustwallow, and I've never finished counting them." } },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xraptor = {
      lines = { { id = "xxraptor_d", text = "Close enough to steal a ration pack off the wall once, and to bite the sergeant's boot another time. They come up from the south in packs, and they're cleverer than they look." } },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xhunter = {
      lines = { { id = "xxhunter_d", text = "You're welcome on my watch any night. A hunter who knows raptors is worth ten guards who've only read about them, and I've only read about them." } },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    dragons = { { id = "ycdwtheramoresentry1", text = "Black as coal against the clouds. They come up from the Wyrmbog and never land, thank the Light." } },
    family = { { id = "ybdwtheramoresentry3", text = "A wife in town and a little girl who wants a raptor. Light help me." } },
    stratholme = { { id = "ydwtheramoresentry2", text = "My home, once. I don't go there, even in my head." } },
    raptors = { { id = "tp_xraptors", text = "Clever, fast and always hungry. They stole my supper once." } },
    fog = { { id = "tp_xfog", text = "The fog comes off the marsh every evening, and you learn to listen instead of look." } },
    _none = { { id = "tp_none", text = "Couldn't say. Ask the lieutenant." } } },
}

-- Brackenwall Enforcer: Stonemaul ogre guard.
P:NPC {
  key = "dw_brackenwall_enforcer", id = TODO_NPC("Brackenwall Enforcer"), name = "Brackenwall Enforcer", gender = "male",
  role = "guard", tier = "service",
  communities = { "brackenwall" }, temper = { "gruff" }, values = { "strength" },
  notices = {},
  impression = {
    first = "The Brackenwall Enforcers are Stonemaul ogres in red war paint who guard the village with maces as long as a man. This one counted on his fingers while he talked, and kept losing his place.",
    third = "{name} spoke with a Brackenwall Enforcer of the Stonemaul.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Friend! Enforcer likes you. You can be good in Brackenwall." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "You come in Brackenwall, you be good. Enforcer is watching." },
    { id = "g_default", text = "You come in Brackenwall, you be good. Enforcer is watching, and Enforcer has big mace." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = { { id = "h_default", text = "Enforcer guards Brackenwall for the Stonemaul and for the Horde. Stonemaul used to live in the south, but the black dragons came and burned everything, so now we live here." } },
      again = { { id = "h_again", text = "You still talking? Good. Enforcer listens with both ears, and Enforcer's ears are very big." } },
      choices = {
        { text = "Enforcer keeps Brackenwall safe.", next = "BACK", reply = "Yes! Enforcer does good work.", fx = { align = { order = 1 } } },
        { text = "Brackenwall doesn't need an enforcer.", next = "BACK", reply = "Enforcer does not like you. Be good.", fx = { align = { order = -1 } } },
        { text = "The dragons drove you out?", next = "dragons" },
        { text = "How did the Stonemaul come to fight for the Horde?", next = "horde" },
        { text = "What does an Enforcer do all day?", next = "xjob" },
        { text = "You keep counting on your fingers.", next = "xfingers" },
        { text = "What do you think of the humans in Theramore?", next = "xhumans" },
        { text = "I am Horde too. Throm-ka, big one.", next = "xorc", when = { race = "Orc" } },
        { text = "Where did Enforcer get that big mace?", next = "w7_mace" },
        { text = "Goodbye, big one.", next = "END" },
      },
    },
    w7_mace = {
      lines = {
        { id = "w7_mace_l1", text = "Zulrg sold it to Enforcer, and Krak put the spikes on, and Enforcer named it Talks-Loud. When Talks-Loud talks, everybody listens, even the crocolisks." },
      },
      choices = {
        { text = "Has Talks-Loud ever lost?", next = "w7_mace2" },
        { text = "That's a silly name.", next = "w7_mace3" },
        { text = "I have another question for you, big one.", next = "BACK" },
      },
    },
    w7_mace2 = {
      lines = {
        { id = "w7_mace2_l1", text = "Once, to a black dragonspawn, and Talks-Loud got bent. Krak fixed it, and now Talks-Loud has a little bend in the middle, and Enforcer thinks it hits harder that way, because it is angry." },
        { id = "w7_mace2_l2", when = { class = "WARRIOR" }, text = "Once, to a dragonspawn, and it got bent. You fight, so you know: a weapon that has lost once remembers, and it does not want to lose again. Talks-Loud hits very hard now." },
      },
      choices = {
        { text = "Good mace.", next = "BACK", reply = "Talks-Loud says thank you. Talks-Loud does not talk, but Enforcer knows." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w7_mace3 = {
      lines = {
        { id = "w7_mace3_l1", text = "Talks-Loud does not think so. You say sorry to Talks-Loud, maybe." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    dragons = {
      lines = { { id = "d_default", text = "Big black ones, from the bog. They burned the old village and ate many ogres, and Enforcer wants to smash them, but Enforcer cannot reach that high." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    horde = {
      lines = { { id = "h2_default", text = "Rexxar came and helped Stonemaul when the bad ogres fought us. Rexxar is strong and Thrall is strong, so Stonemaul is Horde now, and Enforcer smashes for them." } },
      choices = {
        { text = "Strength earns loyalty. That's fair.", next = "BACK", reply = "Yes! You are smart, for a small one.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Loyalty should come from more than strength.", next = "BACK", reply = "Enforcer does not know what that means, but Enforcer will think about it.", fx = { align = { honor = -1 } } },
      },
    },
    xjob = {
      lines = { { id = "xxjob_d", text = "Enforcer stands by the gate and looks scary, and Enforcer is very good at looking scary. When something bad comes from the bog, Enforcer smashes it, and then Enforcer stands by the gate again." } },
      choices = {
        { text = "What comes out of the bog?", next = "xbog" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xbog = {
      lines = { { id = "xxbog_d", text = "Crocolisks, mostly, and sometimes the mean ogres from the old mound who did not want to be Horde. Once a dragon man came, all scales and wings, and Enforcer hit him so hard his friends carried him home." } },
      choices = {
        { text = "The mean ogres? Who are they?", next = "xmound" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xmound = {
      lines = { { id = "xxmound_d", text = "They are Stonemaul too, but they followed the old chief and not Rexxar's friend Rok'tar. Now they hide in the burnt mound and growl at us. Chieftain says they are not Stonemaul any more, and Enforcer agrees, mostly." } },
      choices = {
        { text = "Rok'tar? Who's he?", next = "xroktar" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xroktar = {
      lines = { { id = "xxroktar_d", text = "Chief of Brackenwall! He has two heads that agree with each other, which is very rare for ogres. You talk to him by the big fire, but bring him something, because he likes presents." } },
      choices = {
        { text = "I'll remember that.", next = "BACK" },
      },
    },
    xfingers = {
      narr = "He holds up both enormous hands and frowns at them as if they had cheated him.",
      lines = { { id = "xxfingers_d", text = "Enforcer counts the people who go in and the people who go out, so nobody stays who should not stay. Enforcer runs out of fingers at ten, and then Enforcer starts again and hopes it is right." } },
      choices = {
        { text = "That seems like a flawed system.", next = "xcount" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xcount = {
      lines = { { id = "xxcount_d", text = "Chieftain says it is good enough, because nobody bad stays very long near Enforcer anyway. You want to count instead? Enforcer will hold your mace." } },
      choices = {
        { text = "Counting is your duty. Do it right, or ask for help.", next = "BACK", reply = "Hmph. You sound like Chieftain's smart head. Enforcer will ask the shaman to count, then.", fx = { align = { order = 1 } } },
        { text = "Forget counting. Just smash whatever looks wrong.", next = "BACK", reply = "Ha! That is what Enforcer does anyway. You are a good small one.", fx = { align = { order = -1 } } },
      },
    },
    xhumans = {
      lines = { { id = "xxhumans_d", text = "Enforcer is told the little lady wizard is friends with Thrall, so Enforcer does not smash humans. But they come with swords and look at Enforcer like Enforcer is a crocolisk, and Enforcer does not like that." } },
      choices = {
        { text = "Would you fight them, if Thrall allowed it?", next = "xfight" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xfight = {
      lines = { { id = "xxfight_d", text = "Thrall says no, so the answer is no. Enforcer does not think hard about things the Warchief already thought about, because his head is better at it." } },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xorc = {
      lines = { { id = "xxorc_d", text = "Throm-ka, little orc! Rexxar was half orc and Enforcer likes orcs very much, because orcs hit hard and do not talk too long. You stay in Brackenwall as long as you like." } },
      choices = {
        { text = "I have another question for you, big one.", next = "BACK" },
      },
    },
  },
  topics = {
    stonemaul = { { id = "tp_xstonemaul", text = "Stonemaul is the best clan of ogres. The others are angry because they know it." } },
    rexxar = { { id = "tp_xrexxar", text = "Rexxar walks with a bear and has very big axes. Enforcer wants to be Rexxar one day." } },
    _none = { { id = "tp_none", text = "Enforcer does not know. Ask somebody with smaller head." } } },
}

-- Emberstrife: black drake of the Wyrmbog, who tests dragonspawn for Onyxia's guard.
P:NPC {
  key = "dw_emberstrife", id = TODO_NPC("Emberstrife"), name = "Emberstrife", gender = "male",
  role = "questgiver", tier = "quest",
  communities = {}, temper = { "proud", "cruel" }, values = { "power" },
  notices = { "race" },
  impression = {
    first = "Emberstrife is an ancient black drake who lairs in the Wyrmbog, and his den reeks of ash and old bones. He spoke to me the way a cat speaks to a mouse it has not decided to eat.",
    third = "{name} faced Emberstrife, the black drake of the Wyrmbog.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return to my den, mortal, and you still have not bored me. Few of your kind can claim as much, so speak." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You come crawling back to my den. My patience is short and my appetite is not, mortal, so choose your words well." },
    { id = "g_default", text = "Another small thing walks into my den on two legs. Speak quickly, mortal, while I am still curious." },
    { id = "g_disguise", when = { questActive = TODO_QUEST("Emberstrife") }, text = "You smell of dragonspawn, and badly. Do you think you are the first to wear a borrowed shape before me?" },
  },
  notice = {
    { id = "n_orc", cat = "race", when = { race = "Orc" },
      text = "An orc. Your people once held my kin in chains at Grim Batol, and my flight has a very long memory." },
  },
  start = "hello",
  nodes = {
    x7_lair = {
      lines = { { id = "x7_lair_l", text = "No accident, mortal. Whoever would come before my mistress must pass through the Wyrmbog first, and the Wyrmbog belongs to me, my whelps and my dragonspawn." } },
      choices = {
        { text = "So you are her gatekeeper.", next = "x7_lair2" },
        { text = "And what lies beyond your den?", next = "x7_lair2" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    x7_lair2 = {
      lines = { { id = "x7_lair2_l", text = "Her lair, and her brood, and her temper, which is older than your kingdoms. I am the door, mortal, and a door decides who is worth the trouble of opening it for; most of your kind are not." } },
      choices = {
        { text = "Then I'll prove I'm worth the trouble.", next = "BACK", reply = "Many have said so. Some of their skulls are in the corner." },
        { text = "Let me take this another way, dragon.", next = "BACK" },
      },
    },
    x7_rise = {
      lines = { { id = "x7_rise_l", text = "You ask a drake about ambition? Every black drake would sit nearer to the throne, mortal, and every one of us knows how little space there is beside it." } },
      choices = {
        { text = "What stands in your way?", next = "x7_rise2" },
        { text = "Then you are only a servant with wings.", next = "BACK", reply = "A servant who waits, mortal, and I am very, very good at waiting. A drake who reaches too far is eaten by his betters." },
        { text = "Let us speak of something else.", next = "BACK" },
      },
    },
    x7_rise2 = {
      lines = { { id = "x7_rise2_l", text = "Patience, mostly, and my mistress's favour, which is given rarely and taken back quickly. A drake who reaches too far is eaten by his betters, so I test your kind, and I wait, and I am very, very good at waiting." } },
      choices = {
        { text = "Ambition should be earned, not seized.", next = "BACK", reply = "So my mistress says. She does not always say it to herself.", fx = { align = { order = 1 } } },
        { text = "Seize what you can, while you can.", next = "BACK", reply = "How very mortal, to hurry so. I have time, and I will use all of it.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    ymortals = {
      lines = {
        { id = "ybdwemberstrife1", text = "You are fleeting, and you are numerous, and you mistake both for strength. Some of you walk in here wearing our amulets and lie to me with every breath. I let you, because I enjoy the show." },
        { id = "ybdwemberstrife2", when = { race = "Dwarf" }, text = "A dwarf. Your kin dug too deep at Grim Batol, and my flight remembers who led the Dragonmaw there. We have long memories, and long patience." },
        { id = "ybdwemberstrife3", when = { faction = "Horde" }, text = "The Horde once chained the red dragons. We blacks are not so easily held. Remember that, if your Warchief ever grows ambitious." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    yserved = {
      lines = {
        { id = "ydwemberstrife1", text = "Longer than your kingdoms have kept records, mortal. I was old when Deathwing broke the world, and I chose his daughter over the wreck of his madness. She is cunning, and cunning outlives rage." },
      },
      choices = {
        { text = "Is she loyal to her father?", next = "yfather" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    yfather = {
      lines = {
        { id = "ydwemberstrife2", text = "Loyalty is a mortal word. She serves the flight, and the flight serves itself, and her father is a storm that may yet return. You would do well to hope he does not." },
      },
      choices = {
        { text = "Then we will be ready for him.", next = "BACK", reply = "Ready. How charming. The dwarves of Grim Batol were ready too.", fx = { align = { light = 1 } } },
        { text = "A storm like that should be served, not fought.", next = "BACK", reply = "You learn quickly, little thing. Perhaps you will survive the lesson.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hello = {
      big = true,
      lines = { { id = "h_default", text = "I am Emberstrife, and I serve Onyxia, daughter of Deathwing. Dragonspawn who would join her guard come to me, and I test them, and most of them do not come back out." } },
      again = { { id = "h_again", text = "You are still here, and still talking. Few mortals find their tongues in my den twice; I am almost entertained." } },
      choices = {
        { text = "What is the test?", next = "test" },
        { text = "Why does Onyxia need guards?", next = "onyxia" },
        { text = "Deathwing's brood will fall in time.", next = "defy" },
        { text = "How long have you served Onyxia?", next = "yserved" },
        { text = "What do you make of mortals who come here?", next = "ymortals" },
        { text = "What do you do with those who fail your test?", next = "w7_fail" },
        { text = "Your den is close to Onyxia's own lair.", next = "x7_lair" },
        { text = "Do you mean to rise higher in her service?", next = "x7_rise" },
        { text = "I'll leave you to your den.", next = "END" },
      },
    },
    w7_fail = {
      lines = {
        { id = "w7_fail_l1", text = "They feed the whelps, mortal, which is a use of a kind. The Wyrmbog is generous with failure; it is success that is rare, and I have seen perhaps one in ten return with what I asked." },
      },
      choices = {
        { text = "And the one in ten?", next = "w7_fail2" },
        { text = "That's monstrous.", next = "w7_fail3" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w7_fail2 = {
      lines = {
        { id = "w7_fail2_l1", text = "They go south, to Onyxia's lair, where she keeps the ones she finds worthy close and the rest closer. None of them have ever come back to tell me whether they found her service sweet." },
        { id = "w7_fail2_l2", when = { class = { "MAGE", "WARLOCK" } }, text = "They go south to Onyxia. You dabble in powers, mortal, so you will understand: a servant is only as safe as her mistress is pleased. I have never seen any of them come back to speak of it." },
      },
      choices = {
        { text = "I'll remember that.", next = "BACK", reply = "Remember it in the dark, mortal. That is where it is most useful." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    w7_fail3 = {
      lines = {
        { id = "w7_fail3_l1", text = "Monstrous is a word for creatures who do not understand that the strong eat. I am a dragon. The word was invented for me." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    test = {
      lines = { { id = "t_default", text = "Strength, cunning and obedience, mortal, and the skulls of my enemies as proof. Those who return to me with the right skulls may ascend, and the rest feed the bog." } },
      choices = {
        { text = "Whose skulls?", next = "skulls" },
        { text = "I wear the amulet. Test me.", next = "skulls", when = { questActive = TODO_QUEST("Emberstrife") } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    skulls = {
      lines = { { id = "sk_default", text = "Dragons of the other flights, the blue and the green and the bronze and the red, who think themselves Azeroth's guardians. Let them guard their own heads, if they can." } },
      choices = {
        { text = "That's no test. It's murder.", next = "BACK", reply = "Murder is a word for cattle. Dragons call it rank.", fx = { align = { light = 1 } } },
        { text = "Only the strong deserve to rise.", next = "BACK", reply = "Ah, you understand. How very unusual in a mortal.", fx = { align = { light = -1 } } },
      },
    },
    onyxia = {
      lines = { { id = "o_default", text = "She keeps a lair in the south of this marsh and a mask in your human kingdom, and she needs loyal claws in both. I would say more, but you would only understand half of it." } },
      choices = {
        { text = "A mask in Stormwind?", next = "mask" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    mask = {
      lines = { { id = "m_default", text = "Did I say Stormwind? You mortals hear what you fear to hear. Go home and look closely at your nobles, and see how long you keep your head after." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    defy = {
      lines = { { id = "df_default", text = "Bold words in a black dragon's den. Your kind built your little kingdoms in the ashes we left, and you will build them again when we have burned them a second time." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
  },
  topics = {
    grim_batol = { { id = "ybdwemberstrife4", text = "A fortress of the dwarves, and later of the Dragonmaw. It is cursed now, and rightly so." } },
    onyxia = { { id = "ydwemberstrife3", text = "The daughter of Deathwing, and my mistress. Speak her name with care." } },
    wyrmbog = { { id = "ydwemberstrife4", text = "My flight's nest. You walk on our land, whatever your maps say." } },
    black_dragonflight = { { id = "tp_black", text = "We are the eldest flight and the greatest, and the world will remember it." } },
    _none = { { id = "tp_none", text = "I do not answer the questions of insects. Ask something worth my breath." } },
  },
}

-- Falgran Hastil: a Theramore tracker sent to follow the hoofprints after "Suspicious Hoofprints".
P:NPC {
  key = "dw_falgran_hastil", id = 5088, name = "Falgran Hastil", gender = "male",
  role = "soldier", tier = "service",
  communities = { "theramore" }, temper = { "dutiful", "terse" }, values = { "duty", "order" },
  notices = { "class", "travel" },
  impression = {
    first = "A lean tracker with mud to his knees and a map he keeps folding.",
    third = "{name} met Falgran Hastil, a tracker of the Theramore Guard.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Falgran Hastil. Ah, you. Glad of your help, friend." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Falgran Hastil. If it's the hoofprints, ask quickly." },
    { id = "g_default", text = "Falgran Hastil, Theramore Guard. If you've come about the hoofprints, I'm the one they're sending after them." },
    { id = "g_back", when = { metBefore = true }, text = "You've come by again? I've not found where those tracks end yet, but I will." },
  },
  notice = {
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" }, text = "A hunter, good. You'll know a fresh print from an old one, which is more than half the Guard can say." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = { { id = "h_default", text = "Somebody left hoofprints by the burnt-out inn on the Barrens road, and the Lady Jaina wants to know whose they were. I'm to follow them wherever they go and report back to the citadel." } },
      again = { { id = "h_again", text = "Make it quick, friend. Tracks don't wait for anyone, least of all in a swamp." } },
      choices = {
        { text = "Following orders keeps Theramore safe.", next = "BACK", reply = "It does. I follow mine.", fx = { align = { order = 1 } } },
        { text = "Some orders are wrong. A soldier should think.", next = "BACK", reply = "Thinking is for captains. Ask quickly.", fx = { align = { order = -1 } } },
        { text = "Whose hoofprints do you think they are?", next = "whose" },
        { text = "How do you track anything in this mud?", next = "mud" },
        { text = "How long have you tracked for the Guard?", next = "xpast" },
        { text = "What does a tracker carry into the marsh?", next = "xkit" },
        { text = "You seem uneasy about where those tracks lead.", next = "xuneasy" },
        { text = "Tauren tracks, maybe? I'm tauren myself.", next = "xtauren", when = { race = "Tauren" } },
        { text = "What will you do if the tracks lead to Brackenwall?", next = "w7_lead" },
        { text = "Good hunting, Falgran.", next = "END" },
      },
    },
    w7_lead = {
      lines = {
        { id = "w7_lead_l1", text = "Report it, plainly, and hope the Lady keeps her head. I've seen what happens when soldiers decide on their own who's guilty, back in Lordaeron, and I won't have a hand in starting it here." },
      },
      choices = {
        { text = "What happened in Lordaeron?", next = "w7_lead2" },
        { text = "Some would want vengeance.", next = "w7_lead3" },
        { text = "Can we turn to something else, Falgran?", next = "BACK" },
      },
    },
    w7_lead2 = {
      lines = {
        { id = "w7_lead2_l1", text = "A village near Hearthglen burned a family of refugees because they were sure the family carried the plague. They didn't. The real carriers came three days later, and by then the village had nothing left to fight with but its own shame." },
        { id = "w7_lead2_l2", when = { race = "Human" }, text = "A village near Hearthglen burned a refugee family for the plague they didn't carry. You'll know the kind of story, if you're Lordaeron born. I learned that day to follow the tracks and nothing else." },
      },
      choices = {
        { text = "That's why you track carefully.", next = "BACK", reply = "It is. A wrong guess can kill as surely as a sword." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w7_lead3 = {
      lines = {
        { id = "w7_lead3_l1", text = "Some do, in the barracks every night. Vengeance is easy. The truth is harder, and it's my job." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    whose = {
      lines = { { id = "w_default", text = "Tauren, by the size of them, which is what has the Guard worried. Some say it's the Horde stirring up trouble, and others say someone wants it to look that way, so we can't afford to guess wrong." } },
      choices = {
        { text = "It's the Horde. Treat it as an attack.", next = "BACK", reply = "Plenty in the barracks would agree, but Lady Proudmoore wants proof before she wants war. I'll bring her proof.", fx = { align = { order = -1 } } },
        { text = "Find the truth before anyone draws a sword.", next = "BACK", reply = "That's exactly my orders, and I mean to keep them. A wrong guess here costs lives on both sides.", fx = { align = { order = 1 } } },
      },
    },
    mud = {
      lines = { { id = "m_default", text = "Patience, mostly, and a good eye for broken reeds. The marsh swallows a print within a day, so you follow what the creature brushed past rather than what it stepped on." } },
      choices = {
        { text = "Have you seen anything strange out there?", next = "strange" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    strange = {
      lines = { { id = "s_default", text = "Plenty, and none of it friendly. Black dragonspawn in the Wyrmbog, the Grimtotem moving through the reeds, and things in the water I'd rather not describe before supper." } },
      choices = { { text = "Then watch your back. Something else.", next = "BACK" } },
    },
    xpast = {
      lines = { { id = "xxpast_d", text = "Since Lordaeron, when I tracked deserters and orcs both for the old army. I came over with the Lady's fleet because I'd nobody left at home, and a man who can read mud is useful in a place made of it." } },
      choices = {
        { text = "Do you miss Lordaeron?", next = "xmiss" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xmiss = {
      lines = { { id = "xxmiss_d", text = "I miss the hills and the dry roads, but not what came after. There's nothing back there now but ghouls, and I'd rather follow hoofprints in a swamp than footprints that don't belong to the living." } },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xkit = {
      lines = { { id = "xxkit_d", text = "A good knife, a waterskin, oil for the boots and a length of cord to measure stride. The cord tells me how tall the walker was and how fast it was going, and the mud tells me the rest." } },
      choices = {
        { text = "What did the cord tell you here?", next = "xstride" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xstride = {
      lines = { { id = "xxstride_d", text = "Long stride, heavy body, cloven hoof, and walking calm, not running. Whoever left them wasn't afraid of anyone finding them, and that's what bothers me most about it." } },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xuneasy = {
      narr = "He rubs a thumb along the edge of his knife and doesn't look up.",
      lines = { { id = "xxuneasy_d", text = "Uneasy's a fair word. If those tracks lead to the Horde, the peace with Thrall gets tested, and if they lead somewhere else, someone wants us to think they lead to the Horde. Either way, I'm the one who has to report it." } },
      choices = {
        { text = "What would you tell the Lady if it's the Horde?", next = "xtell" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xtell = {
      lines = { { id = "xxtell_d", text = "The truth, plain, and let her decide what to do with it. Some in the garrison would rather I bent a report toward war, and some toward peace." } },
      choices = {
        { text = "Report it plain. The Lady can only judge what she's told.", next = "BACK", reply = "Aye. That's the job, and I'll not dress it up for anyone.", fx = { align = { order = 1 } } },
        { text = "If it keeps the peace, soften it a little.", next = "BACK", reply = "Fair point, and I won't pretend I've not thought it. But a soft report gets soldiers killed later.", fx = { align = { order = -1 } } },
      },
    },
    xtauren = {
      lines = { { id = "xxtauren_d", text = "You'd know a tauren hoof better than I would. Look at these prints sometime and tell me if they're a tauren walking honest, or one walking to be seen, because I've a feeling it's the second." } },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },
  topics = {
    hoofprints = { { id = "tp_xhoofprints", text = "Cloven, heavy, walking calm. Whoever left them wanted them found, or didn't care." } },
    lordaeron = { { id = "tp_xlordaeron", text = "I tracked for the old army. Lordaeron's gone, and I don't track there any more." } },
   
    _none = { { id = "tp_none", text = "Not my concern, friend. Ask someone at the citadel who sits behind a desk." } },
  },
}

-- Medic Tamberlyn: a neophyte First Aid medic on Theramore Isle, still learning the trade.
P:NPC {
  key = "dw_medic_tamberlyn", id = 5199, name = "Medic Tamberlyn", gender = "female",
  role = "citizen", tier = "service",
  communities = { "theramore" }, temper = { "earnest", "nervous" }, values = { "compassion", "duty" },
  notices = { "kit" },
  impression = {
    first = "A young medic with bandage rolls tucked into every pocket.",
    third = "{name} met Medic Tamberlyn, a young First Aid medic on Theramore Isle.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Oh, it's you! I'm so glad. I've learned a new bandage; can I show you?" },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Oh. Hello. You're not bleeding, are you? Good. Please go." },
    { id = "g_default", text = "Oh, hello! You're not bleeding, are you? I mean, I could help if you were, I've been practising all week." },
    { id = "g_back", when = { metBefore = true }, text = "Oh, good, still in one piece, which is the best kind of patient there is." },
  },
  notice = {
    { id = "n_hurt", cat = "kit", when = { health = { max = 0.5 } }, text = "Light above, you're hurt! Sit down, keep the pressure on it, and please don't faint until I've found my scissors." },
  },
  start = "hello",
  nodes = {
    tb_ship = {
      lines = {
        { id = "tbt_default", narr = "She flushes and turns back to her linen, too late to pretend she wasn't looking.", text = "There's a Kul Tiran ship in, the Gull's Cry, and her surgeon has offered to take me on as his mate when she sails. He says I'd learn more in one season at sea than in three years here. But I promised Doctor VanHowzen I'd finish my training, and I've never broken a promise in my life." },
      },
      choices = {
        { text = "What would you do aboard a ship?", next = "tb_sh_work" },
        { text = "What does the doctor think of it?", next = "tb_sh_doctor" },
        { text = "You gave your word. Finish your training first.", next = "tb_sh_stay", fx = { align = { honor = 1 } } },
        { text = "Promises can bend. Chances like this rarely come twice.", next = "tb_sh_go", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    tb_sh_work = {
      lines = { { id = "tbshwork_default", text = "Everything! Splinters and rope burns and arms broken in the rigging, and scurvy, which I've only ever read about. And I'd see Kul Tiras and Menethil and maybe even Booty Bay, when I've never been farther than the end of the Theramore docks." } },
      choices = {
        { text = "That's a great many splinters.", next = "BACK", reply = "I know! I've been practising on Sergeant Linen, though he hasn't got any.", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    tb_sh_doctor = {
      lines = { { id = "tbshdoctor_default", text = "I haven't told him yet. He'd only look at me over his spectacles and say nothing, which is worse than shouting, and then I'd stay because of the look." } },
      choices = {
        { text = "You'll have to tell him eventually.", next = "BACK", reply = "Believe me, I've written him three letters about it, and I've burned all three." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    tb_sh_stay = {
      lines = { { id = "tbshstay_default", text = "I tell myself so, and it sounds right every time I say it. There will be other ships, won't there? Theramore is nothing but ships." } },
      choices = {
        { text = "There will, and you'll be a better medic by then.", next = "BACK", reply = "Thank you. I think I needed someone to say it out loud.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    tb_sh_go = {
      lines = { { id = "tbshgo_default", text = "Oh, don't say that, because it's exactly what I wanted to hear, and now I'll be thinking about it all night. I suppose the doctor might understand, if I asked him properly." } },
      choices = {
        { text = "Ask him, then. He might surprise you.", next = "BACK", reply = "He might. Or he might give me the look. I'll tell you which." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "I'm Tamberlyn, and I'm learning field medicine here at Theramore, though I'm still a neophyte, so mostly I roll bandages and fetch water. My teacher says every medic starts that way, and I hope he's right." } },
      again = { { id = "h_again", text = "I've a basket of linen to cut, but I can talk while I do it." } },
      choices = {
        { text = "You keep glancing at the harbour. Is something on your mind?", next = "tb_ship" },
        { text = "Practice makes a good medic.", next = "BACK", reply = "It does! I practice every day.", fx = { align = { order = 1 } } },
        { text = "A medic is born, not made.", next = "BACK", reply = "Oh. I hope that's not true.", fx = { align = { order = -1 } } },
        { text = "What drew you to being a medic?", next = "why" },
        { text = "What's the hardest part of the work?", next = "hard" },
        { text = "Who's your teacher?", next = "xteacher" },
        { text = "Have you ever treated a real wound?", next = "xreal" },
        { text = "Your bandages look very neat.", next = "xneat" },
        { text = "I'm a paladin. May the Light guide your hands.", next = "xpaladin", when = { class = "PALADIN" } },
        { text = "How is Sergeant Linen holding up?", next = "w7_linen" },
        { text = "Keep up the good work.", next = "END" },
      },
    },
    w7_linen = {
      lines = {
        { id = "w7_linen_l1", text = "Oh, he's been very brave! I've bandaged his head, his arm, both legs and a wound I invented in his middle, and he hasn't complained once. Doctor VanHowzen walked in on me practising last night and pretended he hadn't seen." },
      },
      choices = {
        { text = "Did he say anything?", next = "w7_linen2" },
        { text = "You need a real patient.", next = "w7_linen3" },
        { text = "Let me ask you about something else, Tamberlyn.", next = "BACK" },
      },
    },
    w7_linen2 = {
      lines = {
        { id = "w7_linen2_l1", text = "This morning he left a note on my table that said, 'Tighter at the elbow.' I nearly cried, because it means he looked closely, and he thought it was worth correcting." },
        { id = "w7_linen2_l2", when = { class = { "PRIEST", "PALADIN" } }, text = "He left a note, 'Tighter at the elbow.' You heal, so you'll know what it means when a teacher bothers to correct you. I've been practising the elbow all day." },
      },
      choices = {
        { text = "That's high praise.", next = "BACK", reply = "It's the highest I've ever had!" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    w7_linen3 = {
      lines = {
        { id = "w7_linen3_l1", text = "I'd love one! Not because I want anyone hurt, you understand, but because Sergeant Linen never tells me if it's too tight." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    why = {
      lines = { { id = "w_default", text = "My brother came home from the Barrens road with a wound nobody knew how to dress, and he very nearly didn't recover. I decided then that I'd never stand by and watch somebody bleed again because I didn't know what to do." } },
      choices = {
        { text = "Do you tend Horde wounded too?", next = "horde" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    horde = {
      lines = { { id = "ho_default", text = "Lady Jaina wants peace with Thrall's people, and I think a medic ought to treat whoever's in front of her. Some of the soldiers say I'm soft for thinking it, but blood looks the same on everyone." } },
      choices = {
        { text = "A wound is a wound. You're right.", next = "BACK", reply = "Finally! I'll tell the sergeant someone agreed with me, though he won't care.", fx = { align = { light = 1 } } },
        { text = "Our own soldiers come first, always.", next = "BACK", reply = "Well, yes, of course they would, if it came to choosing. I just hope it never does.", fx = { align = { light = -1 } } },
      },
    },
    hard = {
      lines = { { id = "h2_default", text = "Keeping my hands steady when someone is screaming, honestly. The bandaging I can do in my sleep now, but the noise and the blood still make my stomach turn over." } },
      choices = { { text = "That gets easier with time. Something else.", next = "BACK" } },
    },
    xteacher = {
      lines = { { id = "xxteacher_d", text = "Doctor VanHowzen, and he's very strict, but he knows everything. He says I hold a bandage like it might bite me, and he's not wrong, because the first one I tied came undone on the soldier's arm." } },
      choices = {
        { text = "What happened to the soldier?", next = "xsoldier" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xsoldier = {
      lines = { { id = "xxsoldier_d", text = "He was fine, thank the Light, it was only a scratch from a crocolisk. But he told the whole barracks, and now they all ask for 'the neophyte' when they want a laugh." } },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xreal = {
      narr = "She looks down at her own hands as though checking they're still steady.",
      lines = { { id = "xxreal_d", text = "Once, when a sentry came in from the marsh with a raptor bite, and the doctor was busy with a fever case. My hands were shaking the whole time, but I stopped the bleeding, and he walked out on his own legs." } },
      choices = {
        { text = "That's a real start.", next = "xstart" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xstart = {
      lines = { { id = "xxstart_d", text = "The doctor said much the same, though he also said I used twice the linen I needed. Do you think a healer should be brave, or careful?" } },
      choices = {
        { text = "Careful. A steady hand saves more lives than courage.", next = "BACK", reply = "That's very sensible, and I'll try to remember it when my hands are shaking.", fx = { align = { order = 1 } } },
        { text = "Brave. Sometimes you must act before you're sure.", next = "BACK", reply = "Oh, I like that. I'll tell the doctor you said so, and he'll frown at me.", fx = { align = { order = -1 } } },
      },
    },
    xneat = {
      lines = { { id = "xxneat_d", text = "Thank you! I practise on a rolled-up blanket every night, and I've named it Sergeant Linen. He's very patient and never complains." } },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xpaladin = {
      lines = { { id = "xxpaladin_d", text = "Oh, thank you, that's kind. I've seen a paladin close a wound with a touch, and I wish I could, but I'll have to make do with linen and practice." } },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
  },
  topics = {
    vanhowzen = { { id = "tp_xvanhowzen", text = "My teacher. He's stern, but every soldier in Theramore owes him a scar that healed clean." } },
    first_aid = { { id = "tp_xfirst_aid", text = "Pressure, clean water, tight wraps. I'm learning, slowly." } },
   
    _none = { { id = "tp_none", text = "Oh, I wouldn't know about that. Ask my teacher at the infirmary; he knows everything, or at least he sounds like he does." } },
  },
}

-- Theramore Guard: Lady Jaina Proudmoore's soldiers who keep the walls and docks of Theramore Isle.
P:NPC {
  key = "dw_theramore_guard", id = 4979, name = "Theramore Guard", gender = "male",
  role = "guard", tier = "service",
  communities = { "theramore" }, temper = { "steady", "polite" }, values = { "duty", "peace" },
  notices = { "race" },
  impression = {
    first = "A guard in Theramore's blue and white stands at his post, damp from the marsh air.",
    third = "{name} spoke with one of the Theramore Guard.",
  },
  greetings = {
    { id = "g_disp_warm", when = { metBefore = true, disposition = { min = 65 } }, text = "Welcome back to Theramore, friend. Lady Proudmoore would be glad to see you." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Welcome to Theramore. Mind yourself; we keep the peace here." },
    { id = "g_default", text = "Welcome to Theramore, traveller. Lady Proudmoore keeps the peace here, and we keep it for her, so please do the same." },
  },
  notice = {
    { id = "n_orc", cat = "race", when = { race = "Orc" }, text = "One of Thrall's people, and walking openly in Theramore. Lady Jaina says we're at peace, so keep your weapon sheathed and we'll stay that way." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = { { id = "h_default", text = "I'm with the Theramore Guard, and I'll point you to the inn, the docks or the citadel, wherever you need. Is there something I can help with?" } },
      again = { { id = "h_again", text = "Anything else, traveller? Ask away; the marsh breeds trouble faster than flies, but it hasn't bred any in the last hour." } },
      choices = {
        { text = "Lady Proudmoore keeps the peace well.", next = "BACK", reply = "She does. We're proud to serve her.", fx = { align = { order = 1 } } },
        { text = "Lady Proudmoore is too soft on the Horde.", next = "BACK", reply = "That's not your judgment to make. Mind yourself.", fx = { align = { order = -1 } } },
        { text = "I need directions.", next = "BUSINESS" },
        { text = "What's the trouble in the marsh?", next = "marsh" },
        { text = "How do you feel about peace with the Horde?", next = "peace" },
        { text = "How long have you served the Lady?", next = "xserve" },
        { text = "What's the worst post on the isle?", next = "xpost" },
        { text = "Theramore feels quieter than Stormwind.", next = "xquiet" },
        { text = "I'm human too. Where did you come from?", next = "xhuman", when = { race = "Human" } },
        { text = "What do the guards do for amusement here?", next = "w7_fun" },
        { text = "Thank you.", next = "END" },
      },
    },
    w7_fun = {
      lines = {
        { id = "w7_fun_l1", text = "Dice in the barracks, races along the docks when the sergeant isn't looking, and a long-running wager on whether Craig Nollward or Morgan Stern will be first to poison somebody." },
      },
      choices = {
        { text = "Who's winning the wager?", next = "w7_fun2" },
        { text = "Soldiers shouldn't gamble.", next = "w7_fun3" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    w7_fun2 = {
      lines = {
        { id = "w7_fun2_l1", text = "Morgan, by a nose, because of the bogbean stew. But Craig's made up ground lately with a crab chowder that had half the night watch at the latrines, so it's anyone's guess." },
        { id = "w7_fun2_l2", when = { profession = "Cooking" }, text = "Morgan, but you'd know better than us whether that's fair. Have a taste of both kitchens and tell the barracks which one's more dangerous; we'd pay you in dice winnings, if anyone ever won." },
      },
      choices = {
        { text = "I'll stay out of it.", next = "BACK", reply = "Wise. Half the barracks have food poisoning and opinions." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w7_fun3 = {
      lines = {
        { id = "w7_fun3_l1", text = "Probably not. But a soldier with nothing to do in Dustwallow goes mad, and dice are cheaper than madness." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    marsh = {
      lines = { { id = "m_default", text = "Black dragons in the Wyrmbog, murlocs and crocolisks along the shore, and the Grimtotem and the Defias hiding out in the swamp. And now some of our own deserters are talking treason in the old shacks to the north." } },
      choices = { { text = "I'll keep my eyes open. Something else.", next = "BACK" } },
    },
    peace = {
      lines = { { id = "p_default", text = "Lady Jaina fought beside Thrall against the Burning Legion at Mount Hyjal, and she says the orcs have changed, and I believe her. Not everyone who came with her from Lordaeron does, though, and some of them would sooner see the Horde burn." } },
      choices = {
        { text = "Then who's against it?", next = "against" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    against = {
      lines = { { id = "a_default", text = "Men who lost families in the Second War, mostly, and some who served under the Lady's father, Admiral Proudmoore, before the orcs killed him. I understand the anger, but I swore to serve her, and I'll keep her peace." } },
      choices = {
        { text = "Jaina is right. The peace is worth keeping.", next = "BACK", reply = "Glad to hear it from a traveller. Some of the sailors grumble otherwise.", fx = { align = { order = 1 } } },
        { text = "The orcs haven't earned forgiveness yet.", next = "BACK", reply = "Plenty here would agree, but keep it quiet near the citadel.", fx = { align = { order = -1 } } },
      },
    },
    xserve = {
      lines = { { id = "xxserve_d", text = "Since the fleet sailed from Lordaeron, when she gathered everyone who'd listen and led us west across the sea. I was a farm boy from Hillsbrad with a borrowed spear, and now I've a proper sword and a city to guard." } },
      choices = {
        { text = "What was the crossing like?", next = "xcross" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xcross = {
      lines = { { id = "xxcross_d", text = "Long, wet and frightening, with half the fleet seasick and the other half praying. Then we landed and fought demons beside orcs, which nobody would have believed back home." } },
      choices = {
        { text = "You fought beside orcs?", next = "xbeside" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xbeside = {
      lines = { { id = "xxbeside_d", text = "At Mount Hyjal, against the Legion. I'll not say I like them, but I watched an orc grunt pull one of ours out from under a demon, and I've not forgotten it. Should we trust them now?" } },
      choices = {
        { text = "They earned some trust at Hyjal. Keep the peace.", next = "BACK", reply = "Aye, that's what I tell the new lads, though not all of them want to hear it.", fx = { align = { light = 1 } } },
        { text = "One good deed doesn't wipe out the old wars.", next = "BACK", reply = "Plenty of the old soldiers feel that way. I just do as the Lady says.", fx = { align = { light = -1 } } },
      },
    },
    xpost = {
      narr = "He shifts his grip on his halberd and looks toward the gate without meaning to.",
      lines = { { id = "xxpost_d", text = "The north gate at night, facing the marsh road. You hear things moving out there all night, and in the morning there's always a new set of tracks in the mud, and nobody ever saw who made them." } },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xquiet = {
      lines = { { id = "xxquiet_d", text = "Quieter, aye, but don't let it fool you. Between the Grimtotem, the black dragons and the deserters in the marsh, the quiet's just the marsh holding its breath." } },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xhuman = {
      lines = { { id = "xxhuman_d", text = "Hillsbrad, near Southshore, before the plague. Most of us here are Lordaeron folk, and we look at Stormwind people a bit like rich cousins, so don't mind if the lads tease you." } },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },
  topics = {
    hyjal = { { id = "tp_xhyjal", text = "We fought the Legion beside orcs and night elves at Hyjal. Strange days." } },
    jaina = { { id = "tp_xjaina", text = "The Lady Jaina built this city. Every man on these walls would die for her, and some have." } },
    _none = { { id = "tp_none", text = "Couldn't say, traveller. Ask at the inn by the docks, someone there will know." } } },
}

-- Varian Wrynn
P:NPC {
  key = "road_varian_wrynn", id = TODO_NPC("Varian Wrynn"), name = "Varian Wrynn",
  title = "King of Stormwind", role = "noble", tier = "service",
  impression = {
    first = "A prisoner's bearing belies his chains.",
    third = "{name} spoke with Varian Wrynn.",
  },
  greetings = {
    { id = "g_first", text = "Keep your voice down." },
    { id = "g_back", when = { metBefore = true }, text = "I remember you. Come a little closer." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Keep your voice down. A word carried over water can reach the wrong ears long before a boat reaches shore." },
        { id = "h_return", when = { metBefore = true }, narr = "A prisoner's bearing belies his chains.", text = "I remember you. Come a little closer." },
      },
      again = { { id = "h_again", text = "There's time yet." }, { id = "h_more", text = "What would you know?" } },
      choices = {
        { text = "What message would you send?", next = "detail" },
        { text = "Are you hurt?", next = "place" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "That Stormwind's king lives. I have a son who deserves to hear that much from a friend." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "I can stand and I can walk. What troubles me is the distance between this island and my people." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I have no answer to give you." } } },
}
