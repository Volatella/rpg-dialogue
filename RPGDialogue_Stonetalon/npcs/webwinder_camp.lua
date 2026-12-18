-- The little Alliance camp above Windshear Crag: Gaxim Rustfizzle, gnome mage of the EAAAES, and
-- Kaela Shadowspear, the Sentinel sent with him (0.72.0). Voice: bibles/webwinder_camp.md
-- Classic: On Guard in Stonetalon, A Gnome's Respite, An Old Colleague, Covert Ops - Alpha/Beta (Gaxim);
-- Enraged Spirits, Wounded Ancients, Kaela's Update (Kaela).
local P = RPGDialogueAPI:Pack("rpgd.stonetalon")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "gaxim", id = TODO_NPC("Gaxim Rustfizzle"), name = "Gaxim Rustfizzle",
  bible = "bibles/webwinder_camp.md", role = "questgiver", tier = "quest",
  communities = { "webwinder_camp" }, temper = { "excitable", "talkative" }, values = { "invention", "ambitious" },
  notices = { "race", "craft" },
  impression = {
    first = "He means to save the forest, chiefly with high explosives.",
    third = "{name} met Gaxim Rustfizzle, a gnome mage of the Enlightened Assembly camped above Windshear Crag with a plan to blow up the Venture Company.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You're back! Splendid, I've rebuilt the detonator and it's eleven percent less likely to go off by accident, so come and admire it." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. Don't touch the crate with the red stripe, or the blue one, or really any of them, please." },
    { id = "g_hello", text = "Oh, good, a visitor! Don't touch the crate with the red stripe. Or the blue one, actually." },
    { id = "g_respite", when = { questActive = TODO_QUEST("A Gnome's Respite") }, text = "Stop ten loggers and ten deforesters in the Crag! Every one you stop buys me an hour at the workbench." },
    { id = "g_lomac", when = { questActive = TODO_QUEST("An Old Colleague") }, text = "Lomac's in Tinker Town, in Ironforge. Be charming! He hates charming, but try anyway." },
    { id = "g_alpha", when = { questActive = TODO_QUEST("Covert Ops - Alpha") }, text = "The plans, the plans, the plans! The explosions are a lovely bonus, but it's the plans we need." },
    { id = "g_done", when = { questDone = TODO_QUEST("Covert Ops - Alpha") }, text = "I've been reading the Venture Company's own engineering plans every night since you brought them. Shoddy welding, all of it! I'm thrilled." },
    { id = "g_away", when = { away = 14 }, text = "You've been gone {away}! I've built two things and blown up one of them, so you've not missed much." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You look sturdier than when you first ran errands for me! Sturdier is good, in my line of work." },
  },

  notice = {
    { id = "n_gnome", cat = "race", when = { race = "Gnome" },
      text = "A fellow gnome, out here among all these trees! Are you EAAAES? If not, you should be; we have excellent biscuits at the meetings." },
    { id = "n_alch", cat = "craft", when = { profession = "Alchemy" },
      text = "An alchemist! Lomac, my old colleague in Tinker Town, will like you, or at least he'll dislike you less, which for him is the same thing." },
  },

  start = "hello",
  nodes = {
    x8_wind = {
      lines = {
        { id = "x8_wind_1", text = "Shredders, mostly, and a great deal of machinery for turning trees into lumber and mountains into money. They've got a lumber mill and storage sheds and a camp of goblins in overalls, and if my calculations are correct, which they generally are, they cut a tree every eleven minutes." },
        { id = "x8_wind_2", when = { profession = "Engineering" }, text = "Shredders, mostly, and you'll appreciate the engineering, terrible as it is: steam-driven saws and lumber sleds, at roughly one tree every eleven minutes. Their pressure valves are badly maintained, which is useful information for a certain sort of sabotage." },
      },
      choices = {
        { text = "Every eleven minutes?", next = "x8_wind2" },
        { text = "Cutting a mountain on a schedule. That's very goblin.", next = "BACK", reply = "Very goblin, and very punctual, give or take the shredders I've interrupted that week. I keep a tally on the inside of my hat." },
      },
    },
    x8_wind2 = {
      lines = {
        { id = "x8_wind2_1", text = "Give or take a minute, depending on how many shredders I've interrupted that week! I keep a tally on the inside of my hat, and the numbers are going the right way, slowly, which Kaela says is what she said about the last war." },
      },
      choices = {
        { text = "Keep the numbers going the right way.", next = "BACK" },
      },
    },
    x8_gnome = {
      lines = {
        { id = "x8_gnome_1", text = "Every day, though I try to think of it in the past tense, which is harder than any formula. I had a workshop near the Reactor District, with a window and a kettle and a very fine set of calipers, and I hope whoever's living there now is taking care of the calipers." },
        { id = "x8_gnome_2", when = { race = "Gnome" }, text = "Every day, as you do, I'm sure. I had a workshop near the Reactor District, with a window and a kettle and very fine calipers, and I try not to think about whether the troggs have them now, because that line of thought ends badly." },
      },
      choices = {
        { text = "Do you think you'll go back?", next = "x8_gnome2" },
        { text = "A forest is a long way from a reactor.", next = "x8_gnome2" },
      },
    },
    x8_gnome2 = {
      lines = {
        { id = "x8_gnome2_1", text = "When the High Tinker takes it back, I'll be first through the gate with a cleaning kit and a great deal of opinions. Until then, I'd rather blow up goblins in a forest than sit in Tinker Town counting my lost calipers." },
      },
      choices = {
        { text = "That's a healthy way to grieve.", next = "BACK", reply = "Explosive grief is still grief. Lomac calls it therapy." },
      },
    },

    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Gaxim Rustfizzle, of the Enlightened Assembly of Arcanology, Alchemy and Engineering Sciences! It's my duty to show the night elves that a blend of magic, mixtures and mechanisms can help save their forests. Kaela keeps watch over the camp, and my old colleague Lomac Gearstrip in Tinker Town keeps me supplied, mostly." },
        { id = "h_arrive", tags = { "news" }, when = { questActive = TODO_QUEST("On Guard in Stonetalon") },
          text = "Someone from Ashenvale, come to check on us? Kaela will be thrilled, and I'm thrilled too, because I need a pair of hands that isn't holding a bow." },
        { id = "h_respite_before", when = { questBefore = TODO_QUEST("A Gnome's Respite") },
          text = "It's a hard-fought war out here, and the goblins breed like rabbits, I swear it. I haven't even had time to build my newest inventions, so I need someone to keep them busy in Windshear Crag." },
        { id = "h_respite_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("A Gnome's Respite"), days = 3 } },
          text = "You're back just in time, because I've got the perfect plan, and it involves explosives. No, the explosives aren't the plan, they're only part of it, but they're my favourite part." },
        { id = "h_ng5", when = { questActive = TODO_QUEST("Ineptitude + Chemicals = Fun") },
          text = "Lomac wants potions before he'll make the NG-5? Of course he does. Bring him what he asks for, and try not to stand too close while he mixes it." },
        { id = "h_alpha_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("Covert Ops - Alpha"), days = 3 } },
          text = "Truly amazing! A huge blow to the Venture Company, and we'll learn every weakness in their machines from their own drawings." },
        { id = "h_young", when = { maxLevel = 18 },
          text = "You're a bit new to be out here, aren't you? The Crag's full of goblins with axes, so come back when you're a little more explosion-proof." },
      },
      again = {
        { id = "h_again", text = "I can talk and calibrate at the same time, mostly, with about a seven percent margin for error." },
        { id = "h_again2", text = "Questions are good for the brain, and the brain is good for detonators! Ask!" },
      },
      choices = {
        { text = "What is the Enlightened Assembly?", next = "eaaaes" },
        { text = "How do you fight the goblins, Gaxim?", next = "boom" },
        { text = "I've never heard of Lomac Gearstrip.", next = "lomac" },
        { text = "How do you and Kaela get along?", next = "kaela_g" },
        { text = "Show me what you're building.", next = "eng_gx", when = { any = { { profession = "Engineering" }, { race = "Gnome" } } } },
        { text = "What do you need?", next = "BUSINESS" },
        { text = "What's the biggest explosion you've ever set off here?", next = "w5_boom" },
        { text = "What is the Venture Company building up in Windshear?", next = "x8_wind" },
        { text = "Do you ever miss Gnomeregan?", next = "x8_gnome" },
        { text = "Good luck, Gaxim.", next = "END" },
      },
    },

    w5_boom = {
      lines = { { id = "w5_boom_l", text = "A cluster of charges under a Venture Company shredder depot, with a forty percent margin for error, which is generous for me. It took out three shredders, a supply tent and about half of my eyebrows. Kaela said it was too much." } },
      choices = {
        { text = "Was it too much?", next = "w5_boom2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    w5_boom2 = {
      lines = { { id = "w5_boom2_l", text = "Statistically? Yes. Philosophically? Also yes. But it worked! The Venture crew pulled back a whole mile, and three acres of saplings got another season to grow. I'll take a little too much if it means the forest gets a little more." } },
      choices = {
        { text = "A bit of excess saves the forest. It worked.", next = "BACK", reply = "Exactly! See, I keep telling Kaela, results matter. She just glares at me.", fx = { align = { order = -1 } } },
        { text = "Kaela's right. Big explosions hurt the forest too.", next = "BACK", reply = "Hm. That's a fair point. I'll recalibrate. Probably. With a slightly smaller margin.", fx = { align = { order = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    eaaaes = {
      lines = {
        { id = "ea_default", text = "A society of the finest minds who refuse to choose between the arcane, the alchemical and the mechanical. Most gnomes pick one, which is fine, I suppose, if you like being bored." },
      },
      choices = {
        { text = "And the night elves? Do they like you?", next = "eaaaes_elves" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    eaaaes_elves = {
      lines = {
        { id = "ee_default", text = "They're suspicious of everything with a gear in it, which is fair, because the goblins have given gears a terrible name round here. That's why I'm here: to show them a gear can be a friend." },
      },
      choices = {
        { text = "Can it, though?", next = "eaaaes_friend" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    eaaaes_friend = {
      big = true,
      lines = {
        { id = "ef_default", text = "Of course it can! A shredder cuts a forest down; a better machine could plant one, or put out a fire, or knock a goblin into a lake. It's all in who's holding the wrench." },
      },
      choices = {
        { text = "The forest should be left to the druids.", next = "BACK", reply = "The druids are doing their best, but they can't plant faster than a shredder can cut! A little engineering never hurt a forest that wasn't already on fire.", fx = { align = { order = 1 } } },
        { text = "If machines can help, use every one.", next = "BACK", reply = "Exactly, that's what I keep telling Kaela! Every machine has a good use in it somewhere, you just have to find the right lever.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    boom = {
      big = true,
      lines = {
        { id = "bo_default", text = "With explosives, carefully placed! Along the mountains' edges, I can herd the goblins back with a few key detonations, and the trees don't mind as long as I aim at the cliffs. Don't worry, they're not as dangerous as everyone thinks." },
      },
      choices = {
        { text = "Blow them all off the mountain.", next = "BACK", reply = "Well, I did say carefully placed, and I meant it, mostly. A goblin who flies off a cliff makes his own choices, I suppose.", fx = { align = { light = -1 } } },
        { text = "Scare them off, but don't kill if you can help it.", next = "BACK", reply = "That's the plan exactly, a big bang and a lot of running goblins. Kaela will be so relieved you said that.", fx = { align = { light = 1 } } },
        { text = "How dangerous are they, exactly?", next = "boom_how" },
      },
    },
    boom_how = {
      lines = {
        { id = "bh_default", text = "Well, I've still got all my fingers, and most of my eyebrows. That's a better record than anyone else in the Assembly, I'll have you know." },
      },
      choices = {
        { text = "That is not reassuring.", next = "BACK", fx = { trait = { cautious = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    lomac = {
      lines = {
        { id = "lo_default", text = "An old friend in Tinker Town, and the only person alive who can make Nitromirglyceronium, which we call NG-5 because nobody can say it twice. He's grumpy and suspicious and brilliant, and he'll accuse you of lying the moment you mention my name." },
      },
      choices = {
        { text = "What makes him think I'd lie?", next = "lomac_why" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    lomac_why = {
      lines = {
        { id = "lw_default", text = "Money, mostly. I owe him a little, plus a workbench, which is a slightly larger amount. Don't mention the workbench, actually." },
      },
      choices = {
        { text = "My lips are sealed.", next = "BACK", fx = { affinity = 1, trait = { discreet = 1 } } },
        { text = "Goodbye, Gaxim.", next = "END" },
      },
    },

    kaela_g = {
      lines = {
        { id = "kg_default", text = "Splendidly! She thinks I'm going to blow us both up, and I think she's too gloomy about the trees, and we're both a little right. She's the bravest person I know, and I'd never tell her that, so you mustn't either." },
      },
      choices = {
        { text = "I won't say a word.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    eng_gx = {
      lines = {
        { id = "eg_default", text = "A detonator with a timer, so I can be somewhere else when it goes off. It's revolutionary, pal, trust me; you'd be amazed how few designs bother with that part." },
      },
      choices = {
        { text = "Very sensible, Gaxim.", next = "BACK", fx = { trait = { curious = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "Mage, alchemist, engineer and Assembly member in good standing! Mostly good standing. There was an incident with a teapot." } },
    advice = { { id = "tp_ad", text = "Always label your crates, every last one, and don't ask me why; just do it." } },
    venture_company = { { id = "tp_venture", text = "Greedy, wasteful and terrible engineers, and that last one offends me most of all." } },
    gnomeregan = { { id = "tp_gnomeregan", text = "I'd rather not talk about Gnomeregan, if it's all the same to you. That's why I'm out here saving somebody else's home." } },
    dalaran = { { id = "tp_dalaran", text = "Dalaran's mages are the finest in the world, and I'd give my left eyebrow to study there. I've already given the right one to an experiment, so it's a fair trade." } },
    kirin_tor = { { id = "tp_kirin_tor", text = "The Kirin Tor are rebuilding Dalaran, very slowly, very carefully, with a great many wards. I sent them a letter offering my services, and they haven't written back, which I'm choosing to take as a good sign." } },
    tyrande = { { id = "tp_tyrande", text = "Tyrande Whisperwind is the night elves' high priestess, and she's very serious about trees. I'm very serious about explosions, so we have a lot in common, if you squint." } },
    thrall = { { id = "tp_thrall", text = "The orcs' Warchief is a big fellow with a big hammer, and he's never once tried to blow me up. That puts him ahead of the Venture Company, at least." } },
    _none = { { id = "tp_none", text = "No idea! But give me a week and a workbench, and I'll have an opinion." } },
  },
}

P:NPC {
  key = "kaela", id = TODO_NPC("Kaela Shadowspear"), name = "Kaela Shadowspear",
  bible = "bibles/webwinder_camp.md", role = "soldier", tier = "quest",
  communities = { "webwinder_camp" }, temper = { "melancholy", "steady" }, values = { "nature", "loyal" },
  notices = { "form", "class" },
  impression = {
    first = "She misses Ashenvale and stays because somebody has to.",
    third = "{name} met Kaela Shadowspear, a Sentinel sent from Ashenvale to watch over Stonetalon and the gnome mage who came with her.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ishnu-alah, friend, and welcome back. Watch the valley with me a while; it feels less lonely with you here." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You return. Watch the valley or move along, as you please, but I'll ask you not to disturb my watch." },
    { id = "g_hello", text = "Ishnu-alah, {class}. Watch the valley with me a moment, if you've time, beneath Elune's patient eye." },
    { id = "g_embers", when = { questActive = TODO_QUEST("Enraged Spirits") }, text = "Bring me the smoldering embers of the Charred Vale's fire elementals, and the Vale may breathe again." },
    { id = "g_ancients", when = { questActive = TODO_QUEST("Wounded Ancients") }, text = "Bring me shrapnel from a wounded treant, {class}. Gaxim thinks the goblins' weapons poisoned them, and I'd like to know if he's right." },
    { id = "g_away", when = { away = 14 }, text = "You've been gone {away}. Did you pass through Ashenvale? Tell me the trees there are still green." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You've grown since you first came up this path from Ashenvale. Thenysil in Astranaar would be proud of who she sent me." },
  },

  notice = {
    { id = "n_druid", cat = "form", when = { form = { "tree", "bear", "cat" } },
      text = "A druid of the Circle, in Stonetalon! If you see the treants of the Vale, speak to them gently, because they've forgotten what kindness looks like." },
    { id = "n_nelf", cat = "class", when = { race = "NightElf", class = { "HUNTER", "WARRIOR" } },
      text = "Kaldorei, and armed for the road. You remind me of Astranaar, {g:brother|sister}, and I'm glad of it." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I am Kaela Shadowspear of the Sentinels. I was sent here to learn what's happening to the land, and to keep watch over the Venture Company, and over Gaxim, which is the harder of the two." },
        { id = "h_arrive", tags = { "news" }, when = { questActive = TODO_QUEST("On Guard in Stonetalon") },
          text = "You've come from Ashenvale, sent by my friend in Astranaar? How I miss her, and my homeland. It is a pleasure to meet you, {class}." },
        { id = "h_embers_before", when = { questBefore = TODO_QUEST("Enraged Spirits"), minLevel = 20 },
          text = "The Venture Company set the Charred Vale aflame, and in their ignorance they woke something: elementals of flame and stone and rage. The land has no chance to see Elune's smile while they roam free." },
        { id = "h_embers_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("Enraged Spirits"), days = 3 } },
          text = "The remains of our enemy. Your strength serves us well, {class}, and thank you." },
        { id = "h_ancients_before", when = { questBefore = TODO_QUEST("Wounded Ancients"), questDone = TODO_QUEST("Enraged Spirits") },
          text = "The treants of the Vale must have helped drive the goblins back, but now even they have turned. Gaxim thinks it's the goblins' weapons, and I've told him I'll fetch him a sample from a wounded one." },
        { id = "h_ancients_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("Wounded Ancients"), days = 3 } },
          text = "This should be more than enough for Gaxim to learn how the treants were corrupted. I'll take it to him now, and pray the answer is something we can mend." },
      },
      again = {
        { id = "h_again", text = "The valley's quiet for now, {class}, though the smoke still hangs where the old trees stood." },
        { id = "h_again2", text = "I'll keep one eye on the Crag while we talk." },
      },
      choices = {
        { text = "What happened to the Charred Vale?", next = "vale" },
        { text = "Do you miss your home, Kaela?", next = "home" },
        { text = "You seem unsure of Gaxim.", next = "gaxim_k" },
        { text = "What's corrupting the treants?", next = "treants", when = { any = { { questActive = TODO_QUEST("Wounded Ancients") }, { questDone = TODO_QUEST("Enraged Spirits") } } } },
        { text = "I know Thenysil in Astranaar.", next = "thenysil", when = { questDone = TODO_QUEST("On Guard in Stonetalon") } },
        { text = "What do you need?", next = "BUSINESS" },
        { text = "Sun Rock is close. Do the Sentinels watch the Horde here?", next = "sunrock" },
        { text = "What does Elune's eye see in this valley?", next = "elune" },
        { text = "What would you do if you were called back to Ashenvale?", next = "w5_called" },
        { text = "Elune keep you, Kaela.", next = "END" },
      },
    },

    w5_called = {
      lines = { { id = "w5_called_l", text = "Go, and gladly. Then I'd spend every night in Astranaar wondering what Gaxim had blown up. I've grown used to this valley. I've grown used to him, too, though I'll deny it if you repeat that." } },
      choices = {
        { text = "You'd miss Gaxim?", next = "w5_called2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    w5_called2 = {
      lines = { { id = "w5_called2_l", text = "I'd miss the noise. The forest's been quiet a long time, the bad kind of quiet. Gaxim is the only living thing in this valley louder than the Venture Company's saws. When he's not blowing something up, I start to worry." } },
      choices = {
        { text = "Then I hope you're not called back too soon.", next = "BACK", reply = "So do I, though I wouldn't say it to my captain. Elune keep you, {class}." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    vale = {
      lines = {
        { id = "va_default", text = "The goblins came for the trees and found more than they bargained for, and when the Vale fought back, they burned it. The first time I saw it, {class}, I almost wept." },
      },
      choices = {
        { text = "It might heal, in time.", next = "vale_heal" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    vale_heal = {
      lines = {
        { id = "vh_default", text = "In time, if the fire spirits are put down and the goblins kept out. The druids at Stonetalon Peak say the ash makes good soil, which is a hard sort of comfort." },
      },
      choices = {
        { text = "Then we start with the fire spirits.", next = "vale_spirits" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    vale_spirits = {
      big = true,
      lines = {
        { id = "vs_default", text = "Yes, though they're only doing what fire does, and the goblins are the ones who set it loose. Sometimes I'd rather hunt the men with the torches than the flames." },
      },
      choices = {
        { text = "Then hunt the goblins too. They earned it.", next = "BACK", reply = "They earned it, and I've been tempted more nights than I'd admit. But the Sentinels need me with the trees, not chasing torches.", fx = { align = { light = -1 } } },
        { text = "Mend the land first. Vengeance can wait.", next = "BACK", reply = "Every morning I remind myself of that, and I'm glad to hear it from someone else. The goblins will still be there when the saplings are standing.", fx = { align = { light = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    home = {
      lines = {
        { id = "ho_default", text = "Every day, because Ashenvale is green and quiet in the mornings, and here the mornings smell of smoke and goblin oil. But Sentinel Thenysil asked, and I came." },
      },
      choices = {
        { text = "That's loyalty.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    gaxim_k = {
      big = true,
      lines = {
        { id = "gk_default", text = "I'm sure he'll blow us both off this mountain one day, and that he means well with every bit of him. I was angry when the Alliance sent a gnome mage with me, but he's cared for these trees as hard as any druid." },
      },
      choices = {
        { text = "His way works. Let him blast the goblins out.", next = "BACK", reply = "It works, and that's what frightens me about it. Fine, I'll let him blast, but I'll be standing well back.", fx = { align = { order = -1 } } },
        { text = "You should keep him on a short leash.", next = "BACK", reply = "A short leash on Gaxim? I'd need one made of mithril, and he'd only blow it up. I'll keep an eye on him, at least.", fx = { align = { order = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    treants = {
      lines = {
        { id = "tr_default", text = "Gaxim thinks it's the goblins' shrapnel, buried in their bark and rotting them from the inside. If he's right, every blade the goblins left behind is still killing the forest." },
      },
      choices = {
        { text = "Then I'll bring you a sample.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    thenysil = {
      lines = {
        { id = "th_default", text = "You know she worries too much and laughs too little, and that she's the best friend I have. Tell her I'm well, and that the gnome hasn't blown me up yet." },
      },
      choices = {
        { text = "I'll tell her.", next = "BACK", fx = { affinity = 2 } },
        { text = "Goodbye, Kaela.", next = "END" },
      },
    },
    sunrock = {
      lines = { { id = "sr_default", text = "We watch them, and they watch us, and so far neither has drawn a bow. Their tauren care for the mountain as we do, and their braves fight the Venture Company harder than any Sentinel. It troubles me to admire an enemy I was sent to watch." } },
      choices = {
        { text = "Maybe they aren't enemies here.", next = "sunrock2" },
        { text = "The orcs still cut Ashenvale's trees.", next = "sunrock2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    sunrock2 = {
      lines = { { id = "sr2_default", text = "In Ashenvale, yes, and I have buried friends there because of it. Here, the goblins are the axe and the Horde only another hand against them. I report what I see to Astranaar and let wiser heads decide what it means, {class}." } },
      choices = {
        { text = "I'm a night elf. Our wars don't follow us everywhere.", next = "BACK", reply = "Perhaps not, {g:brother|sister} of the forest, though in my experience they follow us further than we'd like.", when = { race = "NightElf" } },
        { text = "Can we turn to something else, Kaela?", next = "BACK" },
      },
    },
    elune = {
      lines = { { id = "el_default", text = "Smoke, mostly, and a forest learning how to breathe through it. On clear nights the moon lights the Charred Vale silver, and you can see where the new shoots have come up through the ash. Those are the nights I can believe the priestesses." } },
      choices = {
        { text = "And on the other nights?", next = "elune2" },
        { text = "The new shoots are a good sign.", next = "BACK", reply = "They are, and I thank Elune for each one. On the other nights, I sharpen my glaive and listen for shredders." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    elune2 = {
      lines = { { id = "el2_default", text = "On the other nights I sharpen my glaive and listen for goblin shredders. Elune is patient, and I try to be, but she has had ten thousand years to practise. I have only had a few centuries, and they were mostly spent in Ashenvale." } },
      choices = { { text = "Only a few centuries. Something else.", next = "BACK" } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "A Sentinel of Ashenvale, posted far from home. That's all there is, {class}, and it's enough." } },
    advice = { { id = "tp_ad", text = "Stay off the Crag's lower roads after dark. The goblins post guards there, and they shoot at anything that moves." } },
    venture_company = { { id = "tp_venture", text = "They take what they want and burn what they don't, and they call it business." } },
    sentinels = { { id = "tp_sentinels", text = "We're spread thin from here to Feralas, and still we hold. Don't ask me how." } },
    tyrande = { { id = "tp_tyrande", text = "Tyrande Whisperwind is the high priestess of Elune, and she leads us through the darkest times. I would follow her anywhere, though I would rather follow her home to Ashenvale." } },
    elune = { { id = "tp_elune", text = "Elune watches over the forests, and she weeps for the Charred Vale as I do. I pray to her every night that it will grow again." } },
    thrall = { { id = "tp_thrall", text = "The orcs' Warchief speaks of peace, but his people cut our forests and the goblins burn whatever is left. I do not believe in his peace, though I would like to." } },
    emerald_dream = { { id = "tp_emerald_dream", text = "The druids say the Dream holds the forests as they were meant to be. I would like to see the Charred Vale there, green and whole, if only once." } },
    _none = { { id = "tp_none", text = "I couldn't say. Gaxim might know; he knows a little about everything, and too much about explosives, which a Sentinel tries very hard not to hold against him." } },
  },
}
