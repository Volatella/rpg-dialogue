-- Foothold Citadel and the Theramore workshops: Commander Samaul (The Missing Diplomat), Caz Twosprocket
-- (The Black Shield) and Torq Ironblast (gunsmith). Voice: bibles/theramore_citadel.md
local P = RPGDialogueAPI:Pack("rpgd.dustwallow")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Commander Samaul
---------------------------------------------------------------------------
P:NPC {
  key = "samaul", id = TODO_NPC("Commander Samaul"), name = "Commander Samaul",
  bible = "bibles/theramore_citadel.md", role = "soldier", tier = "quest",
  communities = { "theramore" }, temper = { "stern", "fair" }, values = { "duty", "order" },
  notices = { "race", "class" },

  impression = {
    first = "He is stern, but he listens, and he hates being kept ignorant.",
    third = "{name} met Commander Samaul, commander of the Theramore Guard in Foothold Citadel.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Good to see you again. Theramore needs people it can trust, and you've proven you're one of them." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. I've a garrison to run, so I'll thank you to state your business and be on your way." },
    { id = "g_hello", text = "State your business. I've a garrison to run and a marsh full of trouble to keep out of it." },
    { id = "g_active", when = { questActive = TODO_QUEST("The Missing Diplomat") }, text = "You're still looking into Hendel, I take it. I'd like to know what you find, all of it." },
    { id = "g_done", when = { questDone = TODO_QUEST("The Missing Diplomat") }, text = "I've read the report about Hendel three times now. It reads worse every time." },
  },

  notice = {
    { id = "n_paladin", cat = "class", when = { class = "PALADIN" },
      text = "A paladin. The Lady's guard could use a few more of your kind, if you ever tire of wandering." },
    { id = "n_warrior", cat = "class", when = { class = "WARRIOR" },
      text = "You carry yourself like a soldier. Whose army trained you, and why aren't you still in it?" },
    { id = "n_b1", cat = "race", when = { race = "Dwarf" },
      text = "A dwarf. Your riflemen held a pass beside my company in the last war, and I've not forgotten how they held it." },
    { id = "n_b2", cat = "race", when = { race = "NightElf" },
      text = "One of the kaldorei. Your people fought beside the Lady at Hyjal, and that buys you a hearing in my garrison." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Commander Samaul, of the Theramore Guard. I command the soldiers who hold this isle and the towers along the road, and I have a duty to protect these lands from anything that would disturb them, visitors included." },
        { id = "h_diplomat", when = { questActive = TODO_QUEST("The Missing Diplomat") },
          text = "Hendel? Yes, I know the man, but why would you need one of my soldiers? Elling Trias sent you, did he? Then your business is troubling, or he'd not have sent you to me first. Hendel was stationed at Sentry Point, the first tower outside Theramore. Be cautious." },
        { id = "h_after", tags = { "news" }, when = { questRecent = { TODO_QUEST("The Missing Diplomat"), days = 5 } },
          text = "One of my own soldiers, mixed up in this. I'll be going through every name on the roster myself, {name}, and I won't be gentle about it." },
        { id = "h_alliance", when = { race = "Human" },
          text = "From Stormwind? We don't see many of you. Theramore was built by Lordaeron's survivors and Kul Tirans, and we've had to learn to trust Stormwind's people one at a time." },
      },
      again = {
        { id = "h_again", text = "Be brief." },
        { id = "h_again2", text = "I'm listening, for the moment." },
        { id = "h_again_b1", text = "I have a watch to inspect, so be quick." },
      },
      choices = {
        { text = "What sort of man is Private Hendel?", next = "hendel" },
        { text = "What threatens Theramore most?", next = "threats" },
        { text = "How do you deal with deserters?", next = "deserters" },
        { text = "What do you think of the Lady's peace with the Horde?", next = "peace" },
        { text = "I'm looking into Hendel.", next = "BUSINESS", when = { ["not"] = { questDone = TODO_QUEST("The Missing Diplomat") } } },
        { text = "Your towers are spread very thin along that road.", next = "towers" },
        { text = "What do you look for in a soldier?", next = "recruit", when = { class = { "WARRIOR", "PALADIN" } } },
        { text = "You fought for Lordaeron before all this.", next = "lordaeron", when = { race = "Human" } },
        { text = "I'll not keep you, Commander.", next = "END" },
      },
    },

    hendel = {
      lines = {
        { id = "he_default", text = "Steady, quiet, never late to his watch, and that's a rare thing in this garrison. He asked for Sentry Point himself, and I thought it was because he liked the quiet." },
        { id = "he_done", when = { questDone = TODO_QUEST("The Missing Diplomat") }, text = "I thought I knew him. He asked for Sentry Point himself, and now I know why he wanted a tower where nobody would be watching him." },
      },
      choices = {
        { text = "Do you trust your soldiers?", next = "hendel_trust" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hendel_trust = {
      big = true,
      lines = { { id = "ht_default", text = "I have to, or I can't command them. But if one of mine has turned, I'll have to start asking every man on this isle where he goes at night, and a garrison that's watched that closely starts to rot from the inside." } },
      choices = {
        { text = "Watch them all. Better safe than betrayed.", next = "BACK", reply = "Safe is a hard thing to be on this isle, and I'll do it if I must. I only hope the men forgive me for it when this is over.", fx = { align = { order = 1 } } },
        { text = "Trust your men. Suspicion does more harm.", next = "BACK", reply = "I want to, and most days I do. But if Hendel's gone over and I'm wrong about my men, it's Jaina who'll pay for my trust.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    threats = {
      lines = { { id = "th_default", text = "The Stonemaul ogres in the marsh, the black dragonspawn in the south, the Grimtotem on the road west, and whoever burned the Shady Rest Inn. I'd add the marsh itself, which has killed more of my soldiers than all the rest put together." } },
      choices = {
        { text = "The marsh kills soldiers?", next = "threats_marsh" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    threats_marsh = {
      lines = { { id = "tm_default", text = "Fever, crocolisks, bad water and worse footing. A soldier who survived the Third War steps off a path in the fog and we find his helmet a week later. Tell your friends to stay on the road." } },
      choices = {
        { text = "I'll keep to the road.", next = "BACK", fx = { trait = { cautious = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    deserters = {
      lines = { { id = "de_default", text = "Too often, lately. Men slip away from the towers and don't come back, and I hear they're gathering out at the old ruins in the marsh. Captain Vimes takes those reports; I sign them, and I don't enjoy it." } },
      choices = {
        { text = "Is it the marsh that drives them to desert?", next = "deserters_why" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    deserters_why = {
      lines = { { id = "dw_default", text = "Some say it's the marsh, and some say it's the peace, that they didn't cross the sea to stand guard over orcs. And some never needed a reason, only a gap in the fence." } },
      choices = {
        { text = "Desertion is betrayal.", next = "BACK", fx = { trait = { stern = 1 } } },
        { text = "Some had good reasons.", next = "BACK", fx = { trait = { kind = 1 } } },
      },
    },

    peace = {
      lines = { { id = "pe_default", text = "My opinion is that the Lady made it, and my job is to keep it. In private I'll say this much: I've buried soldiers from both wars, and I don't care to dig any more graves if I can help it." } },
      choices = {
        { text = "That's a soldier's wisdom.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    towers = {
      lines = {
        { id = "b_towers_default", text = "Thin as paper, and I'll not pretend otherwise to someone with eyes. North Point and Sentry Point each hold a handful of men, and the marsh between them belongs to whatever crawls through it." },
      },
      choices = {
        { text = "Wouldn't the men be safer back on the isle?", next = "towers_pull" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    towers_pull = {
      lines = {
        { id = "b_towers_pull_default", text = "And be deaf until the enemy knocks? Those towers buy me an hour of warning before anything reaches the gate, and I have spent soldiers' lives on worse bargains." },
      },
      choices = {
        { text = "An hour can save a city.", next = "towers_hour" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    towers_hour = {
      lines = {
        { id = "b_towers_hour_default", text = "It saved this one once already, in the first year, when the murlocs came up the shore in numbers. Captain Vimes had the gate shut and the archers standing ready before the first of them reached the bridge." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    recruit = {
      lines = {
        { id = "b_recruit_default", text = "Someone who's on time, who cleans his own kit, and who tells me the truth when the truth is bad. Courage I can do without for a week, but I can't do without those three for a day." },
      },
      choices = {
        { text = "That rules out half the heroes I've met.", next = "BACK", reply = "It rules out most of them. I'd take one dull, reliable private over three heroes, and so would any commander who's had to write the letters afterwards." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    lordaeron = {
      lines = {
        { id = "b_lordaeron_default", text = "I did, right up until there was nothing left of it to fight for. I followed the Lady across the sea because she was the only one giving orders that still made sense." },
      },
      choices = {
        { text = "Do you regret leaving?", next = "lordaeron_regret" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    lordaeron_regret = {
      lines = {
        { id = "b_lordaeron_regret_default", text = "Not once. Everyone I left behind who stayed is dead or worse, and everyone who sailed with her is alive to grumble about the damp. That's all the proof a soldier needs." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "The garrison, the towers, the roster, and who's late for his watch." } },
    background = { { id = "tp_bg", text = "A soldier of Lordaeron who followed the Lady west, and now I run her guard." } },
    theramore = { { id = "tp_b_theramore", text = "This city exists because a few thousand people did as they were told on the worst day of their lives. I mean to see that it was worth it." } },
    jaina = { { id = "tp_b_jaina", text = "I've served under generals and kings, and she is the only commander I've known who has never once wasted a man. I'd follow her into the sea." } },
    lordaeron = { { id = "tp_b_lordaeron", text = "I don't speak of it much. It was home, and now it's a graveyard with a banshee's flag over it." } },
    _none = { { id = "tp_none", text = "That's not a matter for the Guard. Ask the archmage, or the captain." } },
  },
}

---------------------------------------------------------------------------
-- Caz Twosprocket
---------------------------------------------------------------------------
P:NPC {
  key = "caz", id = TODO_NPC("Caz Twosprocket"), name = "Caz Twosprocket",
  title = "Engineering Trainer",
  bible = "bibles/theramore_citadel.md", role = "trainer", tier = "quest",
  communities = { "theramore" }, temper = { "chatty", "restless" }, values = { "craft", "curiosity" },
  notices = { "race", "craft" , "class" },

  impression = {
    first = "When he's bored he talks, and he draws on whatever's nearest.",
    third = "{name} met Caz Twosprocket, Theramore's gnome engineer and smith.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You're back, you're back! Come here, I've got three new gadgets and nobody to show them to but the guards." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. I'm in the middle of something delicate, so please don't touch anything that sparks." },
    { id = "g_hello", text = "Hello, hello! You're not an engineer, are you? Please say you're an engineer." },
    { id = "g_shield", when = { questActive = TODO_QUEST("The Black Shield") }, text = "Is that the shield? Bring it here, bring it here, I've been dying for something interesting." },
  },

  notice = {
    { id = "n_eng", cat = "craft", when = { profession = "Engineering" },
      text = "An engineer! Oh, splendid; finally someone who'll understand when I say my gear ratios are sulking." },
    { id = "n_gnome", cat = "race", when = { race = "Gnome" },
      text = "Another gnome, out here in the swamp! Were you in Gnomeregan when it happened? No, don't answer, not yet, I'll get maudlin." },
    { id = "n_b1", cat = "class", when = { class = "MAGE" },
      text = "A mage! Archmage Tervosh says engines are what people build when they can't cast, and I say spells are what people cast when they can't build." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Caz Twosprocket, engineer, smith, and Theramore's resident tinkerer. The garrison's engines are nearly finished, which means I'm nearly out of work, which means I'm getting a little bit bored, if I'm honest." },
        { id = "h_shield", when = { questActive = TODO_QUEST("The Black Shield") },
          text = "Ah, I almost missed this! The leather strap on the back has been burned off, but look at the fittings: it was made to sit on a very big arm. A tauren's, I'd guess. Tell Captain Vimes I'm sorry I can't tell him more than that." },
        { id = "h_after", tags = { "news" }, when = { questDone = TODO_QUEST("The Black Shield") },
          text = "Did the captain make anything of the shield? I keep thinking about those fittings. Tauren smithing, I'm nearly sure, but tauren don't usually paint their shields black." },
        { id = "h_eng", when = { profession = "Engineering" },
          text = "A fellow engineer! Sit down, sit down, I'll show you the schematics I'm not supposed to show anyone, and then I'll teach you whatever you've come for." },
      },
      again = {
        { id = "h_again", text = "I've time; I've far too much time. Ask!" },
        { id = "h_again2", text = "Questions are the second-best cure for boredom!" },
        { id = "h_again_b1", text = "Still here? Wonderful! Nobody stays this long unless something of theirs is broken." },
      },
      choices = {
        { text = "Teach me engineering.", next = "BUSINESS" },
        { text = "A gnome who smiths?", next = "smith" },
        { text = "What engines are you building?", next = "engines" },
        { text = "What did you see in that shield?", next = "shield" },
        { text = "How did you end up in Theramore?", next = "how" },
        { text = "That harbor crane leans badly to one side.", next = "crane" },
        { text = "I'm an engineer too. Have you any schematics worth seeing?", next = "schematics", when = { profession = "Engineering" } },
        { text = "Do you miss Khaz Modan out here?", next = "khaz", when = { race = { "Gnome", "Dwarf" } } },
        { text = "Good luck with the boredom, Caz.", next = "END" },
      },
    },

    smith = {
      lines = { { id = "sm_default", text = "Every engineer has to make his own parts eventually, and somewhere along the way I got rather good at it. Piter and Hans pretend not to mind, but I've seen Hans measuring my work when he thinks I'm not looking." } },
      choices = {
        { text = "Is it better than theirs?", next = "smith_better" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    smith_better = {
      lines = { { id = "sb_default", text = "Different, let's say, because I build things to move and they build things to stop moving things. Between the three of us, Theramore's very well equipped, and very well argued over." } },
      choices = {
        { text = "A good rivalry.", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    engines = {
      lines = { { id = "en_default", text = "Siege engines, for the walls, in case anything ever comes across the marsh that the guards can't handle. The Lady signed the order, though she didn't look happy about it." } },
      choices = {
        { text = "Why wasn't she happy?", next = "engines_why" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    engines_why = {
      big = true,
      lines = { { id = "ew_default", text = "Picture it: a lovely new catapult, pointed straight at Brackenwall, in a town that's trying very hard to keep a peace! The captain says it's prudence; the archmage says it's an invitation." } },
      choices = {
        { text = "The captain's right. Be ready for war.", next = "BACK", reply = "Prudence, aye, and I'll keep building them, because that's what I'm paid for. If they never get fired, I'll call it the best work I ever did.", fx = { align = { light = -1 } } },
        { text = "The archmage is right. Weapons invite war.", next = "BACK", reply = "The archmage is a smart man, I'll give him that, and smarter than me about orcs. Still, the captain signs my orders, so I keep tightening bolts.", fx = { align = { light = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    shield = {
      lines = {
        { id = "sh_default", text = "Haven't seen it yet, but the captain's been muttering about a black shield found at the burned inn. If somebody brings it to me, I'll tell them everything the metal knows." },
        { id = "sh_seen", when = { questDone = TODO_QUEST("The Black Shield") }, text = "Big, heavy, crudely riveted, and painted black over older paint. Made for a tauren, I'd bet my workbench, but the black was added later by somebody else." },
      },
      choices = {
        { text = "Somebody's framing the Horde.", next = "BACK", fx = { trait = { skeptical = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    how = {
      lines = { { id = "ho_default", text = "I came over on a supply ship to fix the harbor crane, and the harbor crane is still broken, because every time I fix it, somebody asks me to fix something else. That was four years ago." } },
      choices = {
        { text = "So the crane's still broken?", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    crane = {
      lines = {
        { id = "b_crane_default", text = "It leans because the marsh is eating the pilings, and no amount of gearing will fix a foundation made of mud. I've written three reports on it, and I believe the dockmaster uses them to light his pipe." },
      },
      choices = {
        { text = "What would it take to fix it properly?", next = "crane_fix" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    crane_fix = {
      lines = {
        { id = "b_crane_fix_default", text = "Stone footings sunk right down to the bedrock, a month of dry weather, and a dock crew who'll stop using it while I work. I can't get any one of those in Dustwallow, never mind all three." },
      },
      choices = {
        { text = "So you patch it and hope.", next = "crane_patch" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    crane_patch = {
      lines = {
        { id = "b_crane_patch_default", text = "I patch it and I measure the lean every morning, which is quite a different thing from hoping. When it reaches nine degrees, I'll stop writing reports and start shouting." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    schematics = {
      lines = {
        { id = "b_schematics_default", text = "Here, look at this one: a counterweighted arm that throws twice the load at half the strain on the frame. The garrison wanted something simple, so I gave them something simple, and I kept the good one in this drawer." },
      },
      choices = {
        { text = "Build the good one anyway.", next = "schematics_build" },
        { text = "It looks likely to shake itself apart.", next = "schematics_build" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    schematics_build = {
      lines = {
        { id = "b_schematics_build_default", text = "That's the trouble with an honest colleague; you say what my own sums say. The pivot wants a better alloy than Theramore can pour, so in the drawer it stays, until somebody ships me thorium." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    khaz = {
      lines = {
        { id = "b_khaz_default", text = "The cold, mostly, and tunnels that don't sweat. In Dun Morogh a bolt stays where you put it, and here I've watched rust arrive overnight like a caller who won't take a hint." },
      },
      choices = {
        { text = "The marsh is hard on good steel.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Gears, springs, rivets, and roughly everything else that clicks." } },
    background = { { id = "tp_bg", text = "Gnomish engineer, accidental smith, and the man the harbor crane forgot.", next = "how" } },
    gnomeregan = { { id = "tp_gnomer", text = "I'd rather not talk about it, if that's all the same, because I had friends there." } },
    theramore = { { id = "tp_b_theramore", text = "It's a brave little city built on the worst ground in Kalimdor. As an engineer I disapprove, and as a resident I'm rather proud of it." } },
    jaina = { { id = "tp_b_jaina", text = "The Lady reads every work order herself, you know. She once sent one back with a correction to my arithmetic, and she was right, which stung for a week." } },
    _none = { { id = "tp_none", text = "No idea! But if it has moving parts, bring it here and I'll find out." } },
  },
}

---------------------------------------------------------------------------
-- Torq Ironblast
---------------------------------------------------------------------------
P:NPC {
  key = "torq", id = TODO_NPC("Torq Ironblast"), name = "Torq Ironblast",
  title = "Gunsmith",
  bible = "bibles/theramore_citadel.md", role = "vendor", tier = "service",
  communities = { "theramore" }, temper = { "gruff", "proud" }, values = { "craft", "memory" },
  notices = { "race", "class" },

  impression = {
    first = "He speaks of the orcs like a storm that took his roof.",
    third = "{name} met Torq Ironblast, the dwarven gunsmith of Foothold Citadel.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Ah, there ye are! Guns, powder, an' good advice, free today." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Guns an' powder. Advice costs extra." },
    { id = "g_hello", text = "Guns, powder, an' a bit o' good advice. Two o' those cost money." },
    { id = "g_hunter", when = { class = "HUNTER" }, text = "A hunter! Let's see that rifle, {g:lad|lass}. Aye, it's been dragged through the marsh, I can smell it." },
  },

  notice = {
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "Ironforge, is it? Ye'll know a proper barrel when ye see one, then, an' ye'll not haggle like a human." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Torq Ironblast, gunsmith to the Theramore Guard an' anyone else wi' coin. Best guns this side o' the sea, an' I'll fight any gnome who says different." },
      },
      again = { { id = "h_again", text = "Out wi' it, then; I've a barrel half-bored an' it'll warp if I let it cool too long." } },
      choices = {
        { text = "A gun takes skill to master.", next = "BACK", reply = "Aye, it does! Ye know your craft.", fx = { align = { honor = 1 } } },
        { text = "A gun's just a loud stick.", next = "BACK", reply = "Then go buy a stick.", fx = { align = { honor = -1 } } },
        { text = "Show me your guns.", next = "BUSINESS" },
        { text = "You fought in the Third War?", next = "war" },
        { text = "Any advice for the marsh?", next = "marsh" },
        { text = "I saw you listening to that barrel like it could talk.", next = "ear" },
        { text = "What do you make of Caz Twosprocket?", next = "caz" },
        { text = "Which hold did ye learn yer trade in?", next = "dwarf", when = { race = "Dwarf" } },
        { text = "So you'll fight any gnome? Here I am.", next = "gnome", when = { race = "Gnome" } },
        { text = "What should a hunter carry in this swamp?", next = "hunter", when = { class = "HUNTER" } },
        { text = "What's the best gun you ever built?", next = "w7_best" },
        { text = "Farewell, Torq.", next = "END" },
      },
    },
    w7_best = {
      lines = {
        { id = "w7_best_l1", text = "A long rifle I made for a dwarven sharpshooter at Thelsamar, wi' a barrel bored true from end tae end. She shot a crow off a weathervane at four hundred paces, an' then shot the weathervane for good measure." },
      },
      choices = {
        { text = "Is she still using it?", next = "w7_best2" },
        { text = "That's a lot of bragging for one gun.", next = "w7_best3" },
        { text = "Let me ask you about something else, Torq.", next = "BACK" },
      },
    },
    w7_best2 = {
      lines = {
        { id = "w7_best2_l1", text = "As far as I know. She sends a letter every year wi' a count o' what she's hit, an' the count's never short. I keep the letters in a box under the bench, an' when a gnome tells me gnomish rifles are better, I read him one." },
        { id = "w7_best2_l2", when = { class = "HUNTER" }, text = "Aye, still huntin' the Loch wi' it. Ye'd appreciate her count, {g:lad|lass}. If ye ever want somethin' close tae that rifle, save yer coin for a season and come back; I'll bore ye one tae match." },
      },
      choices = {
        { text = "I'll save up.", next = "BACK", reply = "Do. A good rifle's worth more than a good horse." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    w7_best3 = {
      lines = {
        { id = "w7_best3_l1", text = "Bragging's only bragging if it's no' true, {g:lad|lass}. Ask anyone in Loch Modan about the weathervane." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ear = {
      lines = { { id = "ea_default", text = "It can talk, if ye know how tae listen! Tap a good barrel an' it rings clean, like a bell at the Great Forge, but a cracked one goes dull an' sour, an' I'll not sell a gun that's lyin' tae me." } },
      choices = {
        { text = "Who taught you that trick?", next = "ea_teacher" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ea_teacher = {
      lines = { { id = "eat_default", text = "An old gunsmith in the Military Ward back in Ironforge, deaf in one ear from his own work an' still the best listener I ever met. He used tae say a dwarf who cannae hear his barrel deserves what it does tae him." } },
      choices = {
        { text = "Do you miss Ironforge?", next = "ea_home" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ea_home = {
      lines = { { id = "eah_default", text = "Every time it rains, which here is every day. But I came over wi' the Alliance in the war an' stayed when the Lady built her walls, an' a dwarf finishes what he starts, even if it's a swamp." } },
      choices = { { text = "I have another question for you.", next = "BACK", fx = { learn = { "theramore" } } } },
    },
    caz = {
      lines = { { id = "cz_default", text = "Ha! A clever wee gnome who builds siege engines that never see a siege, an' calls my rifles 'charmingly primitive'. I call his engines kindling, so we're even, an' we drink together on a Friday." } },
      choices = {
        { text = "Guns or engines, which wins a war?", next = "cz_war" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    cz_war = {
      lines = { { id = "czw_default", text = "Engines knock down walls, I'll grant him that, but walls don't win wars, lads wi' rifles do. Ye'll want both, if the peace ever breaks, an' I pray tae the stone it doesnae." } },
      choices = {
        { text = "A strong army keeps the peace. Build the engines.", next = "BACK", fx = { align = { order = 1 } },
          reply = "Aye, that's Caz's argument too. Dinnae tell him ye agree." },
        { text = "Engines are a threat. They invite the war they're built for.", next = "BACK", fx = { align = { order = -1 } },
          reply = "Mebbe so. A gun on the wall never started a war, but a row o' engines might." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    dwarf = {
      lines = { { id = "dw_default", text = "Ironforge, Military Ward, under a master who'd box yer ears for a crooked sight. Ye'll know the type, {g:lad|lass}, every one o' us had one. Mind ye bring yer rifle tae me before ye go intae the marsh, an' I'll listen tae it for free." } },
      choices = { { text = "I have another question for you.", next = "BACK", fx = { affinity = 1 } } },
    },
    gnome = {
      lines = { { id = "gn_default", text = "Ha! Ye've more nerve than height, I'll give ye that. It's a figure o' speech, wee one, mostly aimed at Caz, so put yer wrench away an' I'll show ye what a proper rifle looks like." } },
      choices = { { text = "Can we turn to something else?", next = "BACK", fx = { trait = { witty = 1 } } } },
    },
    hunter = {
      lines = { { id = "hu_default", text = "Twice the shot ye think ye'll need, oilcloth for the powder, an' a spare bowstring if ye shoot a bow, which I'll forgive. The crocolisks out past the Den have hides like a tavern door, so aim for the eye." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    war = {
      lines = { { id = "wa_default", text = "Aye, in the Stonetalon Mountains, holdin' a post when the Warsong came through. Grom Hellscream's lot hit us like a landslide, an' I'll not forget the sound o' them drums as long as I live." } },
      choices = {
        { text = "And now the Lady keeps peace with them.", next = "war_peace" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    war_peace = {
      big = true,
      lines = { { id = "wp_default", text = "She does, an' I sell guns to the men who keep her peace, which is a funny sort o' joke when ye think on it. Some nights I think she's right, an' some nights I hear them drums again." } },
      choices = {
        { text = "She's right. The war has to end somewhere.", next = "BACK", reply = "Aye, it does, an' I'd like tae see it end afore I'm grey all the way through. Maybe she's the one tae do it, if anyone can.", fx = { align = { light = 1 } } },
        { text = "Keep your powder dry. Orcs don't change.", next = "BACK", reply = "The drums tell me the same, friend, an' I keep my powder dry anyway. Still, it'd be a fine thing tae be wrong for once.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    marsh = {
      lines = { { id = "ma_default", text = "Keep yer powder in oilcloth, or the damp'll have it before the crocolisks have you. An' clean yer barrel every night, because rust in this place grows like moss." } },
      choices = {
        { text = "Good advice.", next = "BACK", fx = { affinity = 1 } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Guns, powder, an' how tae keep 'em dry in a swamp." } },
    advice = { { id = "tp_ad", text = "Oilcloth, {g:lad|lass}, oilcloth for everythin', or the swamp'll have rust on yer blade by mornin'." } },
    caz = { { id = "tp_caz", text = "Builds kindlin' an' calls it engines. Good company on a Friday, though." } },
    warsong = { { id = "tp_warsong", text = "I still hear them drums some nights. I'll say no more about it." } },
    _none = { { id = "tp_none", text = "Never heard o' it, an' I'd sooner say so than make somethin' up." } },
  },
}
