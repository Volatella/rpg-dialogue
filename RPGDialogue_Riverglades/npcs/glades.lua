-- Out in the glades: Marshal Ryan in the Twilight's Shroud, a goblin gas-prospector, and Gadgetzan's fight promoter.
-- Voice: bibles/riverglades.md ("Horde side (1.10.0)", "Out in the glades")
local P = RPGDialogueAPI:Pack("rpgd.riverglades")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "rg_ryan", id = TODO_NPC("Marshal Ryan"), name = "Marshal Ryan",
  bible = "bibles/riverglades.md", role = "soldier", tier = "quest",
  communities = { "farholde", "brotherhood_horse" }, temper = { "grim", "proud" }, values = { "loyal", "stern" },
  notices = { "class", "race" },

  impression = {
    first = "His last breath went to his duty and a woman named Abigail.",
    third = "{name} found Marshal Ryan, the Brotherhood's best scout, dying inside the Twilight's Shroud.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Is that you again? Good, I know your voice now, and I'm glad to hear it." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Who's there? Oh, it's you. Speak up, and be quick about it." },
    { id = "g_default", text = "Who's there? Speak up; my eyes aren't what they were an hour ago." },
  },

  notice = {
    { id = "n_horde", cat = "race", when = { faction = "Horde" },
      text = "Horde. Of all the faces to see at the end, it had to be one of yours, so finish it or leave me be." },
    { id = "n_priest", cat = "class", when = { class = { "PRIEST", "PALADIN" } },
      text = "Don't waste your Light on me, there's not enough left of me to hold it. Save it for the scouts in the cages." },
  },

  start = "hello",
  nodes = {

    mr_log = {
      lines = { { id = "mrl_1", text = "Every wagon that came up the road into this fortress, stranger, what it carried and how many guarded it. I counted iron and grain and cages, and the cages were the part that frightened me, because they were coming in empty and going out full." } },
      choices = {
        { text = "Full of what? Prisoners?", next = "mr_log2" },
        { text = "Then the log matters more than any of us.", next = "BACK", reply = "It might, stranger, so I keep it closer than my own sword." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    mr_log2 = {
      lines = { { id = "mrl2_1", text = "People from the farms, and the odd Horde scout, and once a whole wagon of folk from Windstead's country. Whatever the Hammer means to do with them, it needs a great many, and Demar has to know that before he decides what to send against this place." } },
      choices = {
        { text = "He'll know. I'll see to it.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    mr_demar = {
      lines = { { id = "mrd_1", text = "One of his best, was I? He'd never have said it to my face, and I'd never have believed him if he had. Demar's held the Riverglades for twenty years, and he did it by sending people like me where he couldn't go himself." } },
      choices = {
        { text = "You sound bitter about it.", next = "mr_demar2" },
        { text = "Tell me about Thaddeus Brillyard.", next = "mr_thaddeus", when = { race = "Dwarf" } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    mr_demar2 = {
      lines = { { id = "mrd2_1", text = "Not bitter, only tired. He's a good commander, stranger, and good commanders spend men, and I'd have done the same in his boots. Tell him I said so, because he'll be hard on himself, and the keep can't afford that." } },
      choices = {
        { text = "I'll tell him exactly that.", next = "BACK", reply = "Good. And tell Riftan his lads are in the cages, if he doesn't know already." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    mr_thaddeus = {
      lines = { { id = "mrt_1", text = "A dwarf rider in a company of human horsemen, and the most stubborn soul at Farholde, which is saying a great deal. He taught me to shoe my own horse, and he'll tell you I never learned it properly, and he'll be right." } },
      choices = {
        { text = "I'll give him your regards.", next = "BACK", reply = "Tell him the horse threw a shoe on the way here. He'll laugh, and then he'll go quiet, and that'll be enough.", fx = { affinity = 1 } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Who sent you? Never mind, it doesn't matter now. I won't be walking out of this one, stranger, and Abigail will never know why." },
        { id = "h_saving", when = { questActive = TODO_QUEST("Saving Marshal Ryan") },
          text = "You've come from Farholde, so Knight Commander Demar must have read my log. I'm glad of it, stranger, though I won't be walking out of this one." },
        { id = "h_dying", when = { questActive = TODO_QUEST("Dying Wish") },
          text = "Take the crest to the Knight Commander. Tell him what I saw in here, and tell him I'm sorry I didn't come back to report it myself." },
        { id = "h_human", when = { race = "Human" },
          text = "A human face, thank the Light. Are you from Stormwind? No, don't tell me; it'll only make me think of her." },
        { id = "h_dwarf", when = { race = "Dwarf" },
          text = "A dwarf. Thaddeus Brillyard, the dwarf who rides with us at the keep, will take to you, though he never takes to anyone at first." },
      },
      again = {
        { id = "h_again", text = "While I can still answer, I will." },
        { id = "h_again2", text = "There's time enough for that, at least." },
      },
      choices = {
        { text = "What happened to you?", next = "what" },
        { text = "Who is Abigail?", next = "abigail" },
        { text = "You've been fighting a long time, Marshal.", next = "why" },
        { text = "Let me pray with you.", next = "xpray", when = { class = { "PRIEST", "PALADIN" } } },
        { text = "What's in this log of yours?", next = "mr_log" },
        { text = "Demar sent me. He called you one of his best.", next = "mr_demar" },
        { text = "I'll carry your crest to Demar.", next = "END", when = { questActive = TODO_QUEST("Dying Wish") } },
        { text = "Rest now, Marshal.", next = "END" },
      },
    },
    what = {
      lines = {
        { id = "wh_default", text = "I followed the Twilight's supply trains here, to this fortress of theirs in the west, and I wrote down every wagon in my log. Then I got too close, as I always said I wouldn't, and they caught me." },
      },
      choices = {
        { text = "You must have seen a good deal inside.", next = "what_saw" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    what_saw = {
      lines = {
        { id = "ws_default", text = "More cultists than Demar thinks, and better armed than they've any right to be. Their scouts catch our runners on the road, so warn him yourself; he has to know." },
      },
      choices = {
        { text = "Your scouts are in cages here?", next = "what_cages" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    what_cages = {
      lines = {
        { id = "wc_default", text = "Some of mine, and Sergeant Riftan's lads besides, if they're still breathing. The keys are on the brutes who guard the cages, so don't leave them here the way I've been left." },
      },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    abigail = {
      lines = {
        { id = "ab_default", text = "My betrothed, once. She wanted me to come to Stormwind and live with her family, and I told her I'd come when this land was clean of orcs, and we haven't spoken since." },
      },
      choices = {
        { text = "You sound as if you regret it.", next = "abigail_regret" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    abigail_regret = {
      big = true,
      lines = {
        { id = "ar_default", text = "I should have gone home with her. I kept thinking there'd be time after the next patrol, and the one after that, and now there isn't any." },
      },
      choices = {
        { text = "You stayed to protect others. That counts for something.", next = "BACK", reply = "It counts, I suppose, but it doesn't keep me warm at night. Thank you for saying it, all the same.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "No war is worth losing the people you love.", next = "BACK", reply = "No, it isn't, and I learned that too late to do anything about it. Don't make the same mistake.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    why = {
      big = true,
      lines = {
        { id = "wy_default", text = "Since the First War, when the orcs came through and killed my family. I swore I'd drive the last of them out of these glades. It started as duty, I think. Somewhere along the road it turned into something that ate me." },
        { id = "wy_horde", when = { faction = "Horde" },
          text = "Your kind came through in the First War and killed my family, and I swore I'd see every one of you out of these glades. Don't expect me to make peace with you now, at the end." },
      },
      choices = {
        { text = "Hatred kept you fighting. It also cost you everything.", next = "BACK", reply = "It did, both, and I knew it the whole time. I'm still not sure I'd choose differently.", fx = { align = { light = 1 } } },
        { text = "They earned your hatred. Don't apologize for it.", next = "BACK", reply = "I don't, and I won't. But I've learned it doesn't bring anyone back.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xpray = {
      lines = {
        { id = "xp_default", text = "If you must, then pray for Abigail, not for me. I made my choices, and she had to live with them." },
      },
      choices = {
        { text = "For both of you, then.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
      },
    },
  },

  topics = {
    brotherhood_horse = { { id = "tp_bh", text = "Best riders in the east, and the most stubborn. Tell them I kept the oath, right to the end." } },
    twilights_hammer = { { id = "tp_th", text = "There are more of them than anyone at Farholde wants to believe. It's all in the log, every wagon of it." } },
    holy_light = { { id = "tp_holy_light", text = "Light keep me. I'm too far gone for prayers to mend, but say one for Abigail, if you would." } },
    bolvar = { { id = "tp_bolvar", text = "Tell Stormwind the Marshal held his post. Tell them that, and tell Abigail I'm sorry." } },
    second_war = { { id = "tp_second_war", text = "When the orcs came, I was just a boy, and I swore I'd never let the glades fall again. I held them as long as I could." } },
    _none = { { id = "tp_none", text = "That's one for Demar; I won't be finding out now." } },
  },
}

P:NPC {
  key = "rg_sleebo", id = TODO_NPC("Sleebo Fizzlespout"), name = "Sleebo Fizzlespout",
  bible = "bibles/riverglades.md", role = "questgiver", tier = "quest",
  temper = { "eager", "shrewd" }, values = { "witty" },
  notices = { "race", "profession" },

  impression = {
    first = "He won't explain his engine, likely because it doesn't work yet.",
    third = "{name} met Sleebo Fizzlespout, a goblin inventor collecting marsh gas from the Riverglades' ponds for a secret engine.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "My favourite helper's back, chum! The future's lookin' bright, and it looks even brighter with you in it." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh. You. Swell. The future's still takin' investors, chum, but I ain't takin' chatter today." },
    { id = "g_default", text = "Hey, chum! You look like somebody who appreciates the future, and the future's takin' investors right now." },
    { id = "g_back", when = { metBefore = true }, text = "My favourite investor's back! Well, my favourite helper, chum, since you haven't actually invested yet, but the door's open." },
  },

  notice = {
    { id = "n_gnome", cat = "race", when = { race = "Gnome" },
      text = "A gnome! Don't look at my engine, and don't take notes, because I know how you people are with notes, and I know how much notes sell for." },
    { id = "n_engineer", cat = "profession", when = { profession = { name = "Engineering", min = 1 } },
      text = "You've got grease under your nails, chum, so you're an engineer, and that means you'll understand why I'm not tellin' you anything." },
  },

  start = "hello",
  nodes = {

    sf_neigh = {
      lines = { { id = "sfn_1", text = "Cultists, chum, which are terrible neighbours, and an ogre called Clubtoe up in the Sunnyglade ruins who wants the cultists gone even worse than I do. And the Brotherhood's horse boys, who ride past twice a day and look at my engine like it owes them money." } },
      choices = {
        { text = "An ogre who hates the cultists? Tell me more.", next = "sf_neigh2" },
        { text = "The Brotherhood probably thinks you're a spy.", next = "sf_neigh2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    sf_neigh2 = {
      lines = { { id = "sfn2_1", text = "Clubtoe's all right, chum, for an ogre; he doesn't eat customers and he doesn't ask about the engine, which makes him my favourite person in the Riverglades. The horse boys, though, think a goblin in a swamp has to be up to somethin', and they're right, but it's legal." } },
      choices = {
        { text = "Mostly legal, I'd guess.", next = "BACK", reply = "Mostly's a legal term, pal, look it up. Actually, don't, the fee's terrible." },
        { text = "I'll look in on Clubtoe.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    sf_boom = {
      lines = { { id = "sfb_1", text = "Oh, that's nothin', that's from the second lid. The first lid took my cousin Grizzik's eyebrows clean off, and he says they grew back thicker, so really that was a free cosmetic service, and I'm thinkin' of chargin' for it." } },
      choices = {
        { text = "Who do you mean to sell this engine to?", next = "sf_sell" },
        { text = "Gnomes tried marsh-gas engines years ago, you know.", next = "sf_boom2", when = { race = "Gnome" } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    sf_boom2 = {
      lines = { { id = "sfb2_1", text = "Tried, chum, tried! And where are they now? Livin' in a tinker's closet in Ironforge, while I'm out here with a valve you people never thought of, which I'm still not showin' you, so stop leanin'." } },
      choices = {
        { text = "I wasn't leaning. Much.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    sf_sell = {
      lines = { { id = "sfs_1", text = "Anybody with coin, chum, Alliance, Horde, the Cartel, the boat crews at Melbin's port, and maybe even the Brotherhood, once they stop glarin'. A good engine doesn't care whose wagon it pulls, and neither does a good businessman." } },
      choices = {
        { text = "Both sides of a war. That's a big market.", next = "BACK", reply = "The biggest, pal, and the best part is they keep breakin' each other's wagons." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Sleebo Fizzlespout, inventor, visionary and future fuel baron! The fuel of the future isn't coal and it isn't oil, chum, it's gas, and these glades are practically burping it for free." },
        { id = "h_gas", when = { questActive = TODO_QUEST("Gaseous Gold") },
          text = "The gas is in those marshy ponds to the southwest, chum, where it bubbles up by the water. Bottle it and bring it back, and don't light anything on the way, because I can't sell a crater." },
        { id = "h_gas_done", tags = { "news" }, key = true, when = { questRecent = { TODO_QUEST("Gaseous Gold"), days = 3 } },
          text = "That gas is perfect, chum, and the engine already sounds less like it wants to explode, which is a big step up from last week. Now, about one more little favour..." },
        { id = "h_orc", when = { race = "Orc" },
          text = "An orc! Your people ride wolves, right? Imagine a wolf that never gets tired and runs on swamp burps, chum, and imagine what I could charge for it." },
        { id = "h_dwarf", when = { race = "Dwarf" },
          text = "A dwarf, and you people love a good boiler! Mine's better, though, and quieter, mostly, and it's only blown the lid off twice." },
        { id = "h_magecl", when = { class = "MAGE" }, text = "A mage? Keep your fireballs to yourself around here, chum, because the ponds aren't the only thing full of gas, and I'm not insured." },
      },
      again = {
        { id = "h_again", text = "Time's money, chum, and the future's expensive." },
        { id = "h_again2", text = "Nothin' about the engine, chum, and we're square." },
      },
      choices = {
        { text = "What does this engine actually do?", next = "engine" },
        { text = "Why marsh gas?", next = "gas" },
        { text = "Does Melbin Powderfuse know you're out here?", next = "melbin" },
        { text = "I'm an engineer too. Show me.", next = "xengineer", when = { profession = { name = "Engineering", min = 1 } } },
        { text = "Who else is out here in the glades with you?", next = "sf_neigh" },
        { text = "Your boots are singed right up to the ankle.", next = "sf_boom" },
        { text = "How do you bottle swamp gas, anyway?", next = "w9_bottle" },
        { text = "Good luck with the future.", next = "END" },
      },
    },

    w9_bottle = {
      lines = { { id = "w9_bottle_d", text = "Very carefully, chum, upside down, with a funnel, a cork and absolutely no lanterns within forty yards. You hold the bottle over the bubbles, you count to ten, and you cork it before the gas changes its mind, which it does, often." } },
      choices = {
        { text = "What happens if it changes its mind?", next = "w9_bottle2" },
        { text = "Is that where the singed boots came from?", next = "w9_bottle2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    w9_bottle2 = {
      lines = { { id = "w9_bottle2_d", text = "You learn to swim very fast, chum, because the pond's the safest place to be when the bottle goes. My boots are a record of every lesson, and I've learned a lot of lessons, and I'm about two lessons away from needing new boots." } },
      choices = {
        { text = "I'll keep my lantern away.", next = "BACK", reply = "Smart, chum! See, you're practically an investor already." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    engine = {
      lines = {
        { id = "en_default", text = "It goes, chum, and that's all you need to know. I'm keeping you on a need-to-know basis, because trade secrets are the only thing in this business nobody can steal twice." },
      },
      choices = {
        { text = "It doesn't look like it works yet.", next = "engine_works" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    engine_works = {
      big = true,
      lines = {
        { id = "ew_default", text = "Define 'work.' It runs, it shakes, and it only caught fire once, chum, which in my line of business means it's practically ready to sell." },
      },
      choices = {
        { text = "Then don't sell it until it's safe.", next = "BACK", reply = "Safe? Safe's a luxury, chum, and luxuries cost extra. Fine, fine, I'll test it a few more times.", fx = { align = { order = 1 } } },
        { text = "Sell it now. Let the buyers find the flaws.", next = "BACK", reply = "Now you're talkin' like a goblin, pal! The buyers find the flaws, and I sell 'em the repair kit.", fx = { align = { order = -1 }, affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    gas = {
      lines = {
        { id = "ga_default", text = "Nobody owns a swamp's burps, chum, not even Melbin down at the port! The ponds out here put out tons of the stuff, and it's free. Pure profit, if you can catch it!" },
      },
      choices = {
        { text = "That must be dangerous to collect.", next = "gas_danger" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    gas_danger = {
      lines = {
        { id = "gd_default", text = "Only if you breathe it, or light it, or stand near anybody who does, chum. It's a real pain to bottle, so I hire nice helpful people like you, who work for very reasonable rates." },
      },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    melbin = {
      big = true,
      lines = {
        { id = "me_default", text = "Melbin Powderfuse thinks he owns everything from his port to the horizon, and he'd want a cut of the air if he could bottle it, chum. So no, he doesn't know, and if you tell him, I'll deny I ever met you." },
      },
      choices = {
        { text = "Your secret's safe with me.", next = "BACK", reply = "You're a real pal, pal. Melbin don't need to know what's runnin' under his nose, and I'll keep it that way.", fx = { align = { honor = -1 }, affinity = 1 } },
        { text = "If he asks, I won't lie to him.", next = "BACK", reply = "Honest, huh? Then I'll make sure he don't ask, which costs me a little extra in bribes. You're expensive, kid.", fx = { align = { honor = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xengineer = {
      lines = {
        { id = "xe_default", text = "Nice try, chum. I'll tell you this much: it's got a valve, and the valve is very important, and that's all an honest competitor gets for free." },
      },
      choices = { { text = "I'd like to talk about something else.", next = "BACK", fx = { affinity = 1 } } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "Born with nothin' but ideas, and I've still got most of the ideas, chum. The money's comin', any day now, and when it does, I'll remember who bottled the gas." } },
    advice = { { id = "tp_ad", text = "Never tell anybody how it works until they've paid, chum. After they've paid, tell 'em it's under warranty." } },
    powderfuse_port = { { id = "tp_port", text = "Melbin's port, if you ask Melbin, and I don't, chum. I sell to anybody who comes by boat, and most of 'em don't ask questions." } },
    gadgetzan = { { id = "tp_gadgetzan", text = "Gadgetzan's full of engineers who think they know fuel, pal, and none of them have even heard of marsh gas. When my engine runs, they'll come crawling to me for a license." } },
    venture_company = { { id = "tp_venture_company", text = "The Venture Company would steal my design in a heartbeat, so I'm not tellin' anybody how it works. Nobody, not even you, especially not you." } },
    steamwheedle = { { id = "tp_steamwheedle", text = "The Cartel's always looking for the next big thing, and I'm it. Marsh gas, pal, remember where you heard it first." } },
    booty_bay = { { id = "tp_booty_bay", text = "Booty Bay runs on coal and rum, and both are going to be obsolete when my engine's done. Mark my words." } },
    _none = { { id = "tp_none", text = "Is that somethin' I can sell? No? Then I don't know about it, chum." } },
  },
}

P:NPC {
  key = "rg_jezap", id = TODO_NPC("Jezap Jinglesprocket"), name = "Jezap Jinglesprocket", title = "Fight Promoter",
  bible = "bibles/riverglades.md", role = "questgiver", tier = "quest",
  temper = { "chatty", "shrewd" }, values = { "witty" },
  notices = { "class", "pvp" },

  impression = {
    first = "He looks at everyone like a price tag on two legs.",
    third = "{name} met Jezap Jinglesprocket, a fight promoter out of Gadgetzan scouting the northern Riverglades for talent.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "There's my favourite contender, kid! Still pretty, still breathin', and still worth a small fortune to me." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you, kid. The crowd ain't askin' for you, so unless you're here to fight, step aside." },
    { id = "g_default", text = "Step right up, step right up, kid! Let me get a look at you, front and side, because the crowd's gonna want both." },
    { id = "g_back", when = { metBefore = true }, text = "There's my contender! Still breathin', still pretty, still worth money, and that's all I ask, kid." },
  },

  notice = {
    { id = "n_pvp", cat = "pvp", when = { pvpRank = 3 },
      text = "You've got a rank, kid, a real one, from the real war. Do you know what that's worth on a poster? I do, and it's a lot." },
    { id = "n_warrior", cat = "class", when = { class = "WARRIOR" },
      text = "Look at those shoulders, kid! The crowd in Gadgetzan would throw money at you before you even swung, and I'd catch it." },
  },

  start = "hello",
  nodes = {

    jj_best = {
      lines = { { id = "jjb_1", text = "Best ever? A troll out of Stranglethorn who'd fought in the Gurubashi pit, kid, three seasons in Gadgetzan and never lost a bout. The crowd loved him, the bookies hated him, and I loved the bookies hatin' him, because that's when the side bets get interesting." } },
      choices = {
        { text = "What happened to him?", next = "jj_best2" },
        { text = "A champion's only good while he keeps winning.", next = "jj_best2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    jj_best2 = {
      lines = { { id = "jjb2_1", text = "He retired rich, kid, which nobody in this business ever does, and I'm still a little sore about it. Took his purse back to the jungle and never fought again, and I've been lookin' for the next one ever since, which is why I'm standin' in a swamp." } },
      choices = {
        { text = "Maybe the next one's standing in front of you.", next = "BACK", reply = "Ha, confidence, kid! I like it! Win a few more out there and we'll talk about your poster.", fx = { affinity = 1 } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    jj_ogre = {
      lines = { { id = "jjo_1", text = "Kid, I tried, believe me, I walked right up to Sunnyglade with a contract and a smile. Clubtoe took the contract, ate half of it, and told me he only fights the cultists, and he does it for free, which broke my heart a second time." } },
      choices = {
        { text = "Some fighters care about more than the purse.", next = "BACK", reply = "Sure, kid, and those are the ones who die poor." },
        { text = "Did he at least eat the half with the fees?", next = "jj_ogre2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    jj_ogre2 = {
      lines = { { id = "jjo2_1", text = "Ha! He ate the signature line, kid, so I can't even sue him. But I'm patient, and once the Hammer's out of those ruins, an ogre with nothin' to punch is gonna come lookin' for work, and I'll have a pen ready." } },
      choices = {
        { text = "Krom'rosh would fight anyone you put in front of him.", next = "BACK", when = { faction = "Horde" }, reply = "The old orc at your camp? Kid, he looked at me like I was a cultist with a moustache. Put in a good word, would ya?" },
        { text = "You'll wait a long time, I think.", next = "BACK", reply = "Waitin's free, kid, and free's my favourite price when I'm the one payin' it." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    -- Deeds pass: the player's deaths, as a business proposition.
    dd_deaths = {
      lines = { { id = "dd_default", text = "Want to? Kid, a fighter who keeps gettin' back up is the best investment in the business! If the spirit healer keeps sendin' you back, that's repeat bookings, and repeat bookings means repeat tickets." } },
      choices = {
        { text = "So you'd make money every time I died.", next = "BACK", reply = "Money's a strong word, kid. I'd say I'm diversifyin' around your mortality, and so would anybody with a head for numbers." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_kills", when = { killed = { min = 1500 } },
          text = "Kid, word in the glades is you've put more bodies in the mud than the whole Twilight's Hammer, and that's a number I can print on a poster. You ever thought about gettin' a manager?" },
        { id = "h_dd_deaths", when = { deaths = { min = 15 } },
          text = "Heard you've been dyin' a lot out there, kid. That's fine, that's fine, crowds love a comeback, but you gotta win the rematch or the bettin' goes sour." },
        { id = "h_default", key = true,
          text = "Jezap Jinglesprocket, fight promoter, all the way from Gadgetzan, and I'm out here scouting talent, kid. These glades are full of folks hittin' each other for free, and it's breakin' my heart." },
        { id = "h_tauren", when = { race = "Tauren" },
          text = "A tauren! You know how many tickets I could sell with a tauren on the bill, kid? I'd need a bigger arena, and a bigger cash box, and I'm already pricin' both." },
        { id = "h_gnome", when = { race = "Gnome" },
          text = "A gnome, huh? Don't worry, kid, the crowds love an underdog, and they love it even more when the underdog bites, and they pay double for the biting." },
        { id = "h_hpriest", when = { class = "PRIEST" }, text = "Robes and a holy book, perfect! Every good fight needs a healer standin' by, so you're hired, kid, in spirit, and the pay is also in spirit for now." },
        { id = "h_roguecl", when = { class = "ROGUE" }, text = "Whoa, whoa, where'd you come from? The crowd can't cheer what it can't see, kid, so stay visible if you want to get paid." },
      },
      again = {
        { id = "h_again", text = "Talk fast, kid; I've got scouting to do and a war out there givin' away my product." },
        { id = "h_again2", text = "Keep talkin', kid. I like a contender who talks, because talkers sell tickets." },
      },
      choices = {
        { text = "I've died a lot. Still want to sign me?", next = "dd_deaths", when = { deaths = { min = 15 } } },
        { text = "What are you doing out here?", next = "why" },
        { text = "Do you know Jazzle Cheapshot at the port?", next = "jazzle", when = { heardLine = "jazzle.h_default" } },
        { text = "What makes a good fighter, to you?", next = "fighter" },
        { text = "Here's a rank. Want to sign me?", next = "xpvp", when = { pvpRank = 3 } },
        { text = "Who's the best fighter you ever booked?", next = "jj_best" },
        { text = "That ogre Clubtoe would make a fine headliner.", next = "jj_ogre" },
        { text = "What happens to fighters who lose?", next = "w9_lose" },
        { text = "I'll pass.", next = "END" },
      },
    },

    w9_lose = {
      lines = { { id = "w9_lose_d", text = "Depends how they lose, kid! A fighter who loses big, with a lot of blood and a good speech, sells more tickets the next time than the one who won quiet. A fighter who loses boring, well, he goes back to whatever he did before, and I never book him again." } },
      choices = {
        { text = "That's harsh.", next = "w9_lose2" },
        { text = "So losing well is a skill?", next = "w9_lose2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    w9_lose2 = {
      lines = { { id = "w9_lose2_d", text = "It's show business, kid, and the show is the business. Win if you can, lose loud if you can't, and never, ever die before the second round, because refunds are murder on my margins." } },
      choices = {
        { text = "I'll keep it loud.", next = "BACK", reply = "That's my contender! I'll put your name on the posters already." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    why = {
      lines = {
        { id = "wh_default", text = "Scouting, kid. You've got Horde and Alliance and cultists and ogres all brawlin' up and down this river, and not one of 'em is charging admission, which is the biggest waste of talent I've ever seen." },
      },
      choices = {
        { text = "That's a war, not a show.", next = "why_war" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    why_war = {
      big = true,
      lines = {
        { id = "ww_default", text = "Sure, and a war's just a show with bad seating and no ticket booth, kid. In a ring, nobody burns down a farm, everybody gets paid, and the losers walk home, so you tell me which one's better business." },
      },
      choices = {
        { text = "Fair point. Better a ring than a battlefield.", next = "BACK", reply = "Now you're thinkin' like a promoter, kid! Nobody dies, everybody pays, and I take my cut at the door.", fx = { align = { honor = -1 } } },
        { text = "Some fights matter more than gold.", next = "BACK", reply = "Maybe, but they don't sell tickets, kid. When you're ready for a fight that pays, you know where I am.", fx = { align = { honor = 1 }, affinity = -1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    jazzle = {
      lines = {
        { id = "jz_default", text = "Cheapshot? Sure, I know him, kid. He's got an arena down at the port with no fights in it, and he thinks the Riverglades are his turf, but Gadgetzan's got deeper pockets." },
      },
      choices = {
        { text = "So you're rivals.", next = "jazzle_rival" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    jazzle_rival = {
      big = true,
      lines = {
        { id = "jr_default", text = "Rivals is a big word, kid. He's a guy with an empty arena and I'm a guy with a full schedule, so if you're any good, come fight for me before he gets his act together and his prices down." },
      },
      choices = {
        { text = "I'll fight for whoever pays more.", next = "BACK", reply = "Music to my ears! Highest bidder, and the bidder's usually me. Come see me after the fight.", fx = { align = { honor = -1 }, affinity = 1 } },
        { text = "I'd sooner keep faith with Jazzle.", next = "BACK", reply = "Loyalty, huh? That's sweet, kid, and it'll get you a lot of empty seats. Suit yourself.", fx = { align = { honor = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    fighter = {
      lines = {
        { id = "fi_default", text = "Two things, kid: you've got to win, and you've got to look good doing it. Plenty of folks out here can do one of those, but the ones who do both get top billing and the big cut." },
      },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    xpvp = {
      lines = {
        { id = "xp_default", text = "Sign you? I'd frame you, kid! Come see me when the ring's set up, and bring that rank, because the posters write themselves and I'm savin' on the painter." },
      },
      choices = { { text = "I had something else on my mind.", next = "BACK", fx = { affinity = 1 } } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "Gadgetzan born, ring-raised, kid. I've promoted fights between things you wouldn't believe, and I sold out every one, even the one where the stands blew up." } },
    advice = { { id = "tp_ad", text = "Never fight for free, kid. The war out here's the worst-paid job in Azeroth, and I've seen the books." } },
    powderfuse_port = { { id = "tp_port", text = "Nice port, small arena, smaller crowds. Cheapshot's got a lot to learn about crowds, kid, and I'm not givin' lessons for free." } },
    gurubashi_arena = { { id = "tp_gurubashi_arena", text = "The Gurubashi Arena's the best show in the world, pal, blood and gold and screaming crowds. I want to bring that kind of excitement to the Riverglades, and the war here's already half the show." } },
    gadgetzan = { { id = "tp_gadgetzan", text = "Gadgetzan's where I got my start, promoting fights in the dust for anybody with a coin to bet. Good town, great customers." } },
    booty_bay = { { id = "tp_booty_bay", text = "Booty Bay's crowds love a good brawl, and they pay through the nose for a ringside seat. The Riverglades could be just as profitable, with the right management." } },
    thrall = { { id = "tp_thrall", text = "The Horde's got some fine fighters, and the orcs especially put on a good show. I'd love to get a few of them in the ring, for the right price." } },
    _none = { { id = "tp_none", text = "Does it sell tickets? No? Then I can't help you, kid." } },
  },
}

---------------------------------------------------------------------------
-- Clubtoe: a lone ogre in the ruins of Sunnyglade who wants the Twilight's Hammer gone from them.
-- Quest text isn't captured, so what each quest asks is kept to what its name says.
---------------------------------------------------------------------------
P:NPC {
  key = "rg_clubtoe", id = TODO_NPC("Clubtoe"), name = "Clubtoe",
  bible = "bibles/riverglades.md", role = "questgiver", tier = "major",
  temper = { "gruff", "earnest" }, values = { "brave", "stubborn" },
  notices = { "race", "class" },

  impression = {
    first = "An ogre hiding in the ruins of Sunnyglade, who hates the purple robes more than anyone alive.",
    third = "{name} met Clubtoe, an ogre in the ruins of Sunnyglade who wants the Twilight's Hammer gone from the glades.",
  },

  greetings = {
    { id = "g_default", text = "Shh! Little one gets down, because the purple ones look this way sometimes.", when = { ["not"] = { questDone = TODO_QUEST("Twilight No More!") } } },
    { id = "g_back", when = { metBefore = true }, text = "Little one came back, and Clubtoe is glad, because nobody else comes to talk to Clubtoe." },
    { id = "g_done", when = { questDone = TODO_QUEST("Twilight No More!") }, text = "Little one who broke the Twilight! Clubtoe tells everybody, and everybody says Clubtoe lies, but Clubtoe does not lie." },
  },

  notice = {
    { id = "n_orc", cat = "race", when = { race = "Orc" },
      text = "An orc. Long ago orcs and ogres burned this town together, and Clubtoe was small then, but Clubtoe remembers the smoke." },
    { id = "n_lock", cat = "class", when = { class = "WARLOCK" },
      text = "Little one smells like the purple ones' magic. Clubtoe keeps his club close, and you keep your hands where Clubtoe sees them." },
  },

  start = "hello",
  nodes = {
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true,
          text = "Clubtoe watches the purple ones in Sunnyglade, every day and every night. They do bad things in the old human town, and somebody must stop them, so maybe it is you.", when = { ["not"] = { questDone = TODO_QUEST("Twilight No More!") } } },
        { id = "h_purple", tags = { "news" }, when = { questActive = TODO_QUEST("The Purple Ones") },
          text = "Did little one hit the purple ones yet? They walk around the ruins in their robes like they own them, and Clubtoe wants fewer of them walking." },
        { id = "h_lights", tags = { "news" }, when = { questActive = TODO_QUEST("Sickening Lights") },
          text = "The lights are still burning, little one. Clubtoe can see them from here, and they make Clubtoe's belly turn over." },
        { id = "h_nomore", tags = { "news" }, when = { questActive = TODO_QUEST("Twilight No More!") },
          text = "Today is the day, little one. You go in and break the Twilight in Sunnyglade, and Clubtoe will sing about it after, even though Clubtoe sings badly." },
        { id = "h_spread", tags = { "news" }, when = { questActive = TODO_QUEST("Spread the Word") },
          text = "Go tell them, little one! Everybody must know the Twilight can bleed, because then everybody stops being afraid." },
        { id = "h_dig", tags = { "news" }, when = { questActive = TODO_QUEST("Digging for Answers") },
          text = "Somebody sent you to Clubtoe for answers? Clubtoe has some answers, though not many, so ask good questions." },
        { id = "h_after", when = { questDone = TODO_QUEST("Twilight No More!") },
          text = "Sunnyglade is quieter now, and Clubtoe sleeps all night for the first time in a long time. That is because of you, little one." },
        { id = "h_tauren", when = { race = "Tauren" },
          text = "Big little one with horns! You are almost ogre-sized, so Clubtoe thinks you are a good one to fight the purple ones." },
        { id = "h_gnome", when = { race = "Gnome" },
          text = "Very little one. Clubtoe could step on you by accident, so stand on the rock where Clubtoe can see you." },
      },
      again = {
        { id = "h_again", text = "Little one has more words? Say them quietly, because the purple ones have ears." },
        { id = "h_again2", text = "Clubtoe is listening, and watching the road too." },
      },
      choices = {
        { text = "Who are the purple ones?", next = "purple" },
        { text = "Those lights over the ruins don't look natural.", next = "lights" },
        { text = "An ogre fighting the Twilight. Where's your clan?", next = "self" },
        { text = "What was Sunnyglade before all this?", next = "town" },
        { text = "What happens once the cult is broken here?", next = "after", when = { questDone = TODO_QUEST("Twilight No More!") } },
        { text = "Who should hear that the cult can bleed?", next = "spread", when = { questActive = TODO_QUEST("Spread the Word") } },
        { text = "You know the dark magic they use, ogre?", next = "xmagic", when = { class = { "WARLOCK", "MAGE", "PRIEST" } } },
        { text = "Keep your head down, Clubtoe.", next = "END" },
      },
    },

    purple = {
      lines = {
        { id = "pu_default", text = "The purple ones are the Twilight's Hammer, the cultists in the long robes. They say the world will end soon, and they want to help it end, and they bring ogres to carry things and fight for them.",
          fx = { learn = { "twilights_hammer" } } },
      },
      choices = {
        { text = "How do they get ogres to follow them?", next = "purple_why" },
        { text = "They sound mad, not dangerous.", next = "purple_mad" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    purple_why = {
      lines = {
        { id = "pw_default", text = "Ogres like big words, and the purple ones talk big words. They promise power. Then the ogres go up to Krol'dok or onto the stones, and they do not come back the same." },
      },
      choices = {
        { text = "Krol'dok is their fortress?", next = "purple_kroldok" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    purple_kroldok = {
      big = true,
      lines = {
        { id = "pk_default", text = "Krol'dok is up north in the mountains, full of ogres and full of purple ones who tell the ogres what to do. Sunnyglade is only their little camp, but little camps grow, so Clubtoe wants it gone first." },
      },
      choices = {
        { text = "Then we cut them out, root and branch.", next = "BACK", reply = "Root and branch! Clubtoe likes that, it sounds like hitting.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "Some of those ogres might be turned, like Bolder'ok.", next = "BACK", reply = "Clubtoe thinks maybe some, if they are not too far gone. Clubtoe hopes so, but Clubtoe does not count on it.", fx = { align = { light = 1 } } },
        { text = "Not my fight. I'm only passing through.", next = "BACK", reply = "Nobody passes through the glades, little one. The purple ones will make it your fight soon enough.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    purple_mad = {
      lines = {
        { id = "pm_default", text = "Mad and dangerous both, little one, and that is the worst kind. A sane enemy wants to live, but the purple ones want everything to die, and they don't mind going first." },
      },
      choices = { { text = "Point taken. Something else.", next = "BACK" } },
    },

    lights = {
      lines = {
        { id = "li_default", text = "You see them too! Green and purple lights, burning at night over the old stones, and when Clubtoe goes too close his belly hurts and his head buzzes like bees." },
        { id = "li_after", when = { questDone = TODO_QUEST("Sickening Lights") },
          text = "The lights are out now, thanks to you, and Clubtoe's belly is happy again. But Clubtoe still does not know what they were for, and that worries him." },
      },
      choices = {
        { text = "What do you think they're for?", next = "lights_for" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    lights_for = {
      lines = {
        { id = "lf_default", text = "Clubtoe thinks they are calling something, or feeding something, because the purple ones stand around them and chant. The humans had a magic tower here once, and maybe the purple ones want what was in it." },
      },
      choices = {
        { text = "The old mage tower still stands?", next = "lights_tower" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    lights_tower = {
      lines = {
        { id = "lt_default", text = "It still stands, because the orcs left it alone long ago to learn human magic from it. Now the purple ones crawl all over it, and Clubtoe does not like a tower full of cultists one bit." },
      },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },

    self = {
      lines = {
        { id = "se_default", text = "Clubtoe has no clan now. Clubtoe was with the Twilight once, carrying their boxes, until they took Clubtoe's brother up onto the stones, and he did not come down again." },
      },
      choices = {
        { text = "I'm sorry about your brother.", next = "self_brother" },
        { text = "Bolder'ok left the cult too. Couldn't you join them?", next = "self_bolderok" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    self_brother = {
      big = true,
      lines = {
        { id = "sb_default", text = "His name was Grunk, and he was bigger than Clubtoe and dumber than Clubtoe, and he was happy all the time. Clubtoe stays near Sunnyglade so the purple ones never forget somebody remembers him." },
      },
      choices = {
        { text = "Then we'll make them pay for Grunk.", next = "BACK", reply = "Yes. Clubtoe does not need them to say sorry, only to stop.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "Revenge won't bring him back, Clubtoe.", next = "BACK", reply = "Clubtoe knows. But it stops more brothers going up the stones, and that is enough.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    self_bolderok = {
      lines = {
        { id = "sbo_default", text = "Bolder'ok went to the orcs, and Clubtoe is happy for them. But Clubtoe watches here, because here is where Grunk went, and Clubtoe will not leave Grunk alone with the stones." },
      },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },

    town = {
      lines = {
        { id = "to_default", text = "Humans lived here a long time ago, rich humans with a tall magic tower, before the orcs and ogres came and burned it. Now it is all broken walls, and the purple ones like broken places." },
        { id = "to_human", when = { race = "Human" },
          text = "This was your people's town, little one, a rich one, before the old Horde burned it. Clubtoe is sorry for that, even if Clubtoe was very small then." },
      },
      choices = {
        { text = "The Brotherhood at Farholde still fights for this land.", next = "town_farholde" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    town_farholde = {
      lines = {
        { id = "tf_default", text = "The horse humans, yes. They do not like ogres, and Clubtoe understands, so Clubtoe stays far from their keep. But if they kill purple ones, Clubtoe cheers for them quietly." },
      },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },

    after = {
      lines = {
        { id = "af_default", text = "Now Clubtoe can sit in the sun without hiding. But Krol'dok is still up north, and the purple ones there will hear what happened and send more, so Clubtoe stays and watches." },
      },
      choices = {
        { text = "You've earned some rest, Clubtoe.", next = "BACK", reply = "Clubtoe will rest a little, maybe with one eye open.", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    spread = {
      lines = {
        { id = "sp_default", text = "Everybody! The horse humans, the orcs at Rog'mar, the ogres at Bolder'ok, even the goblins at the port. If everybody knows the Twilight can lose, then everybody fights them a little harder." },
      },
      choices = { { text = "I'll carry the word.", next = "BACK" } },
    },
    xmagic = {
      lines = {
        { id = "xm_default", text = "Clubtoe knows it only from the outside, little one, from carrying boxes past the chanting. It makes the air cold and the shadows too long, and Clubtoe thinks magic like that eats the one who uses it." },
      },
      choices = {
        { text = "Power is only a tool. It's the hand that matters.", next = "BACK", reply = "Hmph. Then keep your hand clean, little one, and Clubtoe will keep watching it.", fx = { align = { light = -1 } } },
        { text = "You're right. Some magic should stay buried.", next = "BACK", reply = "Yes! Buried deep, under a big rock, with a big ogre sitting on it.", fx = { align = { light = 1 }, affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },

  topics = {
    twilights_hammer = { { id = "tp_th", text = "Purple ones. Liars in robes who want the sky to fall on everybody, and Clubtoe wants them gone." } },
    sunnyglade = { { id = "tp_sg", text = "Old human town, burned and broken. Clubtoe watches it every day, so ask Clubtoe anything about it." } },
    krol_dok = { { id = "tp_kd", text = "Up north in the mountains, full of Twilight ogres. Clubtoe does not go there, because ogres who go there do not come back." } },
    _none = { { id = "tp_none", text = "Clubtoe does not know that. Clubtoe knows the purple ones, and the ruins, and hitting." } },
  },
}
