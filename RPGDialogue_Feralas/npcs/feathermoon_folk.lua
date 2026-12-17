-- Feathermoon Stronghold, more folk: Quintis Jonespyre (the druid in the tree-house: morrowgrain, psychometry)
-- and Ginro Hearthkindle (the missing courier Raschal). Voice: bibles/feathermoon_folk.md
local P = RPGDialogueAPI:Pack("rpgd.feralas")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Quintis Jonespyre
---------------------------------------------------------------------------
P:NPC {
  key = "quintis", id = TODO_NPC("Quintis Jonespyre"), name = "Quintis Jonespyre",
  bible = "bibles/feathermoon_folk.md", role = "scholar", tier = "quest",
  communities = { "feathermoon" }, temper = { "wry", "suspicious" }, values = { "knowledge", "truth" },
  notices = { "race", "class" },

  impression = {
    first = "He is a terrible card player, and he knows it.",
    third = "{name} met Quintis Jonespyre, the druid of Feathermoon Stronghold who reads an object's history by touch and keeps an eye on Darnassus's morrowgrain.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You again, and still uncursed! Come up, come up, and mind the third rung; I've saved you a stool." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. Mind the ladder and the charts, and tell me what you want before I lose my place." },
    { id = "g_hello", text = "Mind the ladder; the third rung is a liar. Come up, come up, and don't touch the charts." },
    { id = "g_knife", when = { questActive = TODO_QUEST("The Knife Revealed") }, text = "Ginro sent you with something, I see, and I can guess what he said about my debts." },
    { id = "g_grain", when = { questActive = TODO_QUEST("Morrowgrain to Feathermoon Stronghold") }, text = "More morrowgrain? Set it down gently. I want to know what it is before it knows what I am." },
    { id = "g_back", when = { metBefore = true }, text = "Back again, and nobody's cursed you in the meantime. I'd have noticed." },
  },

  notice = {
    { id = "n_druid", cat = "class", when = { class = "DRUID" },
      text = "A fellow druid! Then you'll forgive the mess; everything up here is either an experiment or a cup of tea, and I've stopped being sure which." },
    { id = "n_warlock", cat = "class", when = { class = "WARLOCK" },
      text = "Ah. Curses are my study, and from the ink on your fingers I suspect they're your trade, so please don't practise on the furniture." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Quintis Jonespyre, druid, researcher, and the stronghold's resident expert on curses, which is a speciality nobody wants until suddenly everybody does. What brings you up my ladder?" },
        { id = "h_request", when = { questActive = TODO_QUEST("Jonespyre's Request") },
          text = "Shyria at the inn sent you, bless her. I've a small puzzle, and I need somebody with steady hands who doesn't ask too many questions of Darnassus." },
        { id = "h_knife", when = { questActive = TODO_QUEST("The Knife Revealed") },
          text = "A knife, from the wreck of Raschal's boat? Give it here. If I hold it long enough, it will tell me where it has been, and who has been holding it." },
        { id = "h_reading", tags = { "news" }, when = { questActive = TODO_QUEST("Psychometric Reading") },
          text = "I saw gnolls, Woodpaw gnolls, quarrelling over packs by firelight, and a boat breaking in the surf. Take that to Ginro, and tell him the debt is paid in full." },
        { id = "h_druid", when = { class = "DRUID" },
          text = "A druid, and a Moonglade one by the look of you. Then perhaps you can tell me what nobody in Darnassus will: why the Arch Druid needs quite so much morrowgrain." },
        { id = "h_dd_woodpaw", tags = { "news" }, when = { questDone = TODO_QUEST("The Woodpaw Gnolls") }, text = "Ginro says you went into the Woodpaw camps and came back with Raschal's packs, just as the knife showed me. I don't often get to see a reading proven so plainly, and I can't say I enjoyed it." },
      },
      again = {
        { id = "h_again", text = "The tea's cooling, and I can't decide if that's a problem. Anything more?" },
        { id = "h_again2", text = "I'm better at answers than at cards, so you've come to the right table." },
      },
      choices = {
        { text = "How do you read a knife's history?", next = "psych" },
        { text = "What is this morrowgrain?", next = "grain" },
        { text = "Ginro says you owe him money.", next = "debt" },
        { text = "Curses seem a grim thing to study.", next = "curses" },
        { text = "How do the druids see Darnassus's research?", next = "xdruid", when = { class = "DRUID" } },
        { text = "What can I do for you?", next = "BUSINESS" },
        { text = "What's the worst curse you've ever lifted?", next = "w7_curse" },
        { text = "I'll mind the third rung on my way down.", next = "END" },
      },
    },
    w7_curse = {
      lines = {
        { id = "w7_curse_l1", text = "A Sentinel's helm, salvaged from the Ruins of Isildien, that whispered to whoever wore it about all the people they had ever failed. Three soldiers wore it in a week before anyone thought to bring it to me, and none of them would say what they'd heard." },
      },
      choices = {
        { text = "How did you lift it?", next = "w7_curse2" },
        { text = "Some things should stay buried.", next = "w7_curse3" },
        { text = "Can we turn to something else, Quintis?", next = "BACK" },
      },
    },
    w7_curse2 = {
      lines = {
        { id = "w7_curse2_l1", text = "Patiently, and with a great deal of tea. I sat with it for four nights and listened to it, and on the fifth I found the voice was only an echo of the Highborne who'd enchanted it, nagging still after ten thousand years. I told it to be quiet, firmly, and it was." },
        { id = "w7_curse2_l2", when = { class = { "PRIEST", "MAGE", "WARLOCK" } }, text = "You'll appreciate the method: no banishing, no counterspell. I listened to it until I found the Highborne echo at the bottom, and then I simply answered it back. Most curses are only questions that nobody ever answered." },
      },
      choices = {
        { text = "That's an odd sort of cure.", next = "BACK", reply = "Odd works. Ask Ginro, he's lost enough cards to me to know." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    w7_curse3 = {
      lines = {
        { id = "w7_curse3_l1", text = "They should, and they won't, because someone always digs. Better they dig and bring it to me than dig and keep it." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    psych = {
      lines = { { id = "ps_default", text = "Everything remembers, if you listen with the right part of yourself. A knife remembers the hand that made it, the hands that carried it, and especially the hand that dropped it in a hurry." } },
      choices = {
        { text = "Can you do it with anything?", next = "psych_any" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    psych_any = {
      lines = { { id = "pa_default", text = "With most things, though it tires me, and some objects have histories I'd rather not share a room with. I once held a gnoll's bowl and tasted its supper for a week." } },
      choices = {
        { text = "Could you read anything of mine?", next = "psych_mine" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    psych_mine = {
      big = true,
      lines = { { id = "pm_default", text = "I could, but I've learned to ask first, because people don't always like what their belongings remember. Some say a secret kept is a secret owed; others think the truth should always come out. Which are you?" } },
      choices = {
        { text = "The truth should always come out, Quintis.", next = "BACK", reply = "Then I will tell you what I see, and I will trust you to carry it gently, because the truth is heavier than it looks.", fx = { align = { order = 1 } } },
        { text = "Some secrets are nobody's business.", next = "BACK", reply = "A wise answer, and one the moon would approve of, so I will keep my hands in my sleeves and leave your things their silence.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    grain = {
      lines = { { id = "gr_default", text = "A grain grown with a little nature magic, quickly, in great quantity. Arch Druid Staghelm wants sacks of it gathered in the name of the Cenarion Circle, and the Circle's own druids can't tell me why." } },
      choices = {
        { text = "Why does that trouble you?", next = "grain_why" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    grain_why = {
      lines = { { id = "gw_default", text = "The Circle's name and the Circle's coin are being spent, and the Circle does not know on what. General Feathermoon and I have spent a good many evenings on this, and on whether the High Priestess will ever ask Staghelm about it." } },
      choices = {
        { text = "And will she?", next = "grain_tyrande" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    grain_tyrande = {
      lines = { { id = "gt_default", text = "She says the Cenarion Circle lies outside her authority, and she's right, more's the pity. So I keep a little of every shipment that passes through here, and I study it, and I wait." } },
      choices = {
        { text = "Keep me told what you learn.", next = "BACK", fx = { trait = { curious = 1 }, learn = { "cenarion_circle" } } },
        { text = "Maybe it's only grain, Quintis.", next = "BACK", fx = { trait = { skeptical = 1 } } },
      },
    },

    debt = {
      lines = { { id = "de_default", text = "Kalimdor Hold 'Em, and the less said about it the better. Ginro is a patient man with a long memory and an excellent poker face, and I'm a druid who can read objects but apparently not cards." } },
      choices = {
        { text = "Can't you read the cards?", next = "debt_cheat" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    debt_cheat = {
      lines = { { id = "dc_default", text = "I could, technically, and Ginro knows it, so he plays with a deck he carved himself from ironwood. Every card in it remembers only Ginro winning." } },
      choices = {
        { text = "He's cleverer than he looks.", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    curses = {
      lines = { { id = "cu_default", text = "Grim? Perhaps, but nobody else would do it. A curse is only a question somebody asked of the world in an angry voice. If you can hear the question, you can usually find a gentler answer." } },
      choices = {
        { text = "That's a kind way to see it.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    xdruid = {
      lines = { { id = "xd_default", text = "Quietly, and that's what bothers me. Druids grumble about everything, about the weather and the moonwells and each other, but on this they've gone very quiet, as though someone told them to." } },
      choices = {
        { text = "I'll listen for what they won't say.", next = "BACK", fx = { trait = { discreet = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Curses, objects with memories, morrowgrain, and how to lose at cards gracefully." } },
    background = { { id = "tp_bg", text = "A druid who preferred books to bears, posted to the general's island so I'd stop asking questions in Darnassus.", next = "grain" } },
    cenarion_circle = { { id = "tp_circle", text = "The Circle answers to Cenarius's memory and to its own druids, not to the temple. That's its strength, and lately I think it's a weakness." } },
    _none = { { id = "tp_none", text = "I don't know it. Bring me something it has touched, and perhaps I will." } },
  },
}

---------------------------------------------------------------------------
-- Ginro Hearthkindle
---------------------------------------------------------------------------
P:NPC {
  key = "ginro", id = TODO_NPC("Ginro Hearthkindle"), name = "Ginro Hearthkindle",
  bible = "bibles/feathermoon_folk.md", role = "questgiver", tier = "quest",
  communities = { "feathermoon" }, temper = { "steady", "worried" }, values = { "loyalty", "comrades" },
  notices = { "race", "class" },

  impression = {
    first = "He keeps glancing at the jetty for a courier a week overdue.",
    third = "{name} met Ginro Hearthkindle, who keeps Feathermoon's dispatches and is searching for the missing courier Raschal.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You're back, and the kettle's on! Come in, {name}; it's good to see a friendly face on this island." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. Come in if you must, but I'm not in the mood for chatter today." },
    { id = "g_hello", text = "Any word from the mainland? No? Come in anyway; the kettle's on." },
    { id = "g_boat", when = { questActive = TODO_QUEST("The Missing Courier") }, text = "The boat, {name}. Find the boat, and we'll know where to start." },
    { id = "g_gnolls", when = { questActive = TODO_QUEST("The Woodpaw Gnolls") }, text = "The Woodpaw camps. Tear them apart if you have to; I'm done being polite." },
    { id = "g_done", when = { questDone = TODO_QUEST("Thalanaar Delivery") }, text = "The parcel reached Falfindel. Raschal would have wanted that more than anything." },
  },

  notice = {
    { id = "n_rogue", cat = "class", when = { class = "ROGUE" },
      text = "You've a gambler's hands. Don't sit down at a table with me, friend; Quintis will tell you why." },
    { id = "n_b1", cat = "race", when = { race = "NightElf" },
      text = "Ishnu-alah. If you came by way of Darnassus, I'd welcome any news that's fresher than my last dispatch bag." },
    { id = "n_b2", cat = "class", when = { class = "HUNTER" },
      text = "A tracker would be worth ten clerks to me this week. If you find a boot print on the Forgotten Coast, I want to hear about it." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", when = { ["not"] = { questDone = TODO_QUEST("Thalanaar Delivery") } }, key = true,
          text = "Ginro Hearthkindle. I handle the stronghold's dispatches, which mostly means waiting for couriers and worrying about the ones who don't come back. One hasn't, and his name is Raschal." },
        { id = "h_before", when = { questBefore = TODO_QUEST("The Missing Courier") },
          text = "Raschal set out for Thalanaar a week ago. His plan was to row down the coast, then cross southern Feralas to keep clear of the Horde camp. I couldn't find his boat, but maybe you can, and it may hold a clue." },
        { id = "h_boat", when = { questActive = TODO_QUEST("The Missing Courier") },
          text = "Search the Forgotten Coast, south of the jetty. If the boat sank, it'll be in the shallows, and if it's hidden, it'll be hidden badly; Raschal was never good at hiding things." },
        { id = "h_knife", when = { questActive = TODO_QUEST("The Knife Revealed") },
          text = "A knife from the wreck. Take it up to Quintis Jonespyre in his tree-house and tell him his Kalimdor Hold 'Em debt is paid if he works his mojo on it. I don't understand how he does it, but I've seen it work." },
        { id = "h_gnolls", when = { questActive = TODO_QUEST("The Woodpaw Gnolls") },
          text = "Quintis saw gnolls, so the Woodpaw camps in the south are where we start. Gnolls keep what they scavenge and fight over it, so if they found Raschal's packs, they'll still have them." },
        { id = "h_after", tags = { "news" }, when = { questRecent = { TODO_QUEST("Thalanaar Delivery"), days = 5 } },
          text = "Falfindel has his parcel, and that's Raschal's last errand finished, whatever became of him. Thank you, {name}. I'll write it in the log in his name." },
        { id = "h_settled", when = { questDone = TODO_QUEST("Thalanaar Delivery") }, text = "Ginro Hearthkindle. I handle the stronghold's dispatches, and Raschal's last one reached Falfindel, thanks to you. I still look up when the door opens, though I know it won't be him." },
        { id = "h_dd_shalzaru", tags = { "news" }, when = { questDone = TODO_QUEST("Against Lord Shalzaru") }, text = "The dispatch about Lord Shalzaru crossed my table this morning, and your name was in it. It's a pleasant change to send good news to Darnassus for once." },
      },
      again = {
        { id = "h_again", text = "I've a dispatch to finish, but it can wait." },
        { id = "h_again2", text = "I'm listening, and I'll deal you in if the story's good enough." },
        { id = "h_again_b1", text = "Anything more? The courier bag is still empty, so I've time." },
      },
      choices = {
        { text = "Tell me about Raschal.", next = "raschal" },
        { text = "Who are the Woodpaw?", next = "woodpaw" },
        { text = "Do you play cards here at Feathermoon, Ginro?", next = "cards" },
        { text = "How did the stronghold come to be here?", next = "stronghold" },
        { text = "What can I do?", next = "BUSINESS" },
        { text = "Your table is buried in dispatches.", next = "dispatches" },
        { text = "I can read a trail. Where did Raschal land?", next = "trail", when = { ["not"] = { questDone = TODO_QUEST("Thalanaar Delivery") }, class = { "ROGUE", "HUNTER" } } },
        { text = "Does Darnassus answer your reports?", next = "darnassus", when = { faction = "Alliance" } },
        { text = "I'll keep an eye out for him.", next = "END", when = { ["not"] = { questDone = TODO_QUEST("Thalanaar Delivery") } } },
        { text = "Raschal's errand is done, Ginro. Rest easy.", next = "END", when = { questDone = TODO_QUEST("Thalanaar Delivery") } },
      },
    },

    raschal = {
      lines = { { id = "ra_default", text = "He's been with us since General Feathermoon led the expedition here, and he knows Feralas better than anyone on this island. That's what worries me, because a man who knows the land this well doesn't just get lost." } },
      choices = {
        { text = "Then something stopped him.", next = "raschal_fate" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    raschal_fate = {
      lines = { { id = "rf_default", text = "Something did, and I've lain awake trying to guess what: gnolls, ogres, the Horde, the sea. I sent two Sentinels along the coast last week, and they came back with nothing but sand in their boots." } },
      choices = {
        { text = "He might still be alive.", next = "raschal_hope" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    raschal_hope = {
      big = true,
      lines = { { id = "rh_default", text = "He might be, and I'll keep believing it until I'm shown otherwise. Some here say I should give up the search and spend our scouts on the naga instead." } },
      choices = {
        { text = "Never leave a comrade behind. Keep searching.", next = "BACK", reply = "Thank you, and Elune bless you for saying it, because I have begun to feel very alone in that conviction.", fx = { align = { honor = 1 } } },
        { text = "The living need those scouts more. Let him go.", next = "BACK", reply = "Perhaps you are right, and the Sentinels say the same, but I cannot stop listening for his footsteps on the road.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    woodpaw = {
      lines = { { id = "wo_default", text = "Gnolls in the southern hills, cowardly one by one and dangerous by the dozen. Our friends the Woodpaw like to pick over anything that falls in their territory, and they don't share." } },
      choices = {
        { text = "I'll get his packs back.", next = "BACK", fx = { trait = { brave = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    cards = {
      lines = { { id = "ca_default", text = "Quint owes me a sum I'd rather not name, from a long winter of Kalimdor Hold 'Em. He's the cleverest man on this island, and he bluffs like a moonkin in a hailstorm." } },
      choices = {
        { text = "Teach me to play some time.", next = "cards_teach" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    cards_teach = {
      lines = { { id = "ct_default", text = "Gladly, once Raschal's home and I can enjoy taking your money. Bring your own coin, because I don't play for promises; I've a druid's worth of those already." } },
      choices = {
        { text = "I'll hold you to that.", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    stronghold = {
      lines = { { id = "st_default", text = "The general brought us across to Sardor Isle because an island is easy to hold and the ogres can't swim. We built the walls, then the inn, then the jetty, and somewhere in between I became the man who counts the boats." } },
      choices = {
        { text = "A useful man to be.", next = "BACK", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    dispatches = {
      lines = {
        { id = "b_dispatches_default", text = "Half of them are mine and half are waiting on a courier to carry them. Latronicus wants word sent about the Hatecrest, Troyas wants books from Darnassus, and Pratt wants to know where his leather order went." },
      },
      choices = {
        { text = "And all of it waits on Raschal?", next = "dispatches_wait" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    dispatches_wait = {
      lines = {
        { id = "b_dispatches_wait_default", text = "Most of it. Fyldren's hippogryphs carry the urgent things, but a bird can't take a crate or walk into Thalanaar with a parcel under its arm. For that you need a courier, and I am one short." },
      },
      choices = {
        { text = "I've carried a parcel or two myself.", next = "BACK" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    trail = {
      lines = {
        { id = "b_trail_default", text = "Somewhere on the Forgotten Coast, south of the jetty, if he kept to his plan. He always dragged his boat above the tide line and covered it with brush, so look for brush that's browner than it ought to be." },
      },
      choices = {
        { text = "And from the boat, which way would he go?", next = "trail_inland" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    trail_inland = {
      lines = {
        { id = "b_trail_inland_default", text = "Inland and south, keeping to the low ground between the hills, where the Woodpaw gnolls have their camps. He knew they were there and trusted himself to slip past them, and I've wondered since whether that trust was misplaced." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    darnassus = {
      lines = {
        { id = "b_darnassus_default", text = "Eventually, and politely, and usually to ask for more reports. The Temple cares a great deal about Feathermoon, because the General is the High Priestess's own daughter in all but blood, but Darnassus is a long way off." },
      },
      choices = {
        { text = "So the isle mostly looks after itself.", next = "BACK", reply = "It does, and it does it well. I only wish it didn't have to do it with one courier fewer." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Who left, who came back, and who's late. That's all the dispatch office is, friend, and lately it's mostly the last one." } },
    background = { { id = "tp_bg", text = "One of the general's expedition, keeper of the stronghold's dispatches.", next = "stronghold" } },
    sentinels = { { id = "tp_sent", text = "The finest soldiers in Kalimdor, and the worst at writing reports, so the General keeps a clerk on the island, and the clerk is me." } },
    tyrande = { { id = "tp_b_tyrande", text = "The High Priestess reads every dispatch that carries the General's name, or so I'm told. It makes a clerk careful with his spelling." } },
    rumors = { { id = "tp_b_rumors", text = "The only rumour I care about this week is where Raschal's boat went, and nobody on this isle has it." } },
    _none = { { id = "tp_none", text = "Nothing in the dispatches about that, I'm afraid." } },
  },
}
