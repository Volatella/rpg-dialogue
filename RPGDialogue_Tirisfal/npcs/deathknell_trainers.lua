-- Deathknell's teachers: the warlock who binds the first imp, and the rogue and mage trainers
-- by the chapel. Voices: bibles/deathknell_trainers.md
local P = RPGDialogueAPI:Pack("rpgd.tirisfal")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Venya Marthand: Deathknell's warlock trainer.
P:NPC {
  key = "tir_venya", id = TODO_NPC("Venya Marthand"), name = "Venya Marthand", title = "Warlock Trainer",
  bible = "bibles/deathknell_trainers.md", role = "trainer", tier = "quest",
  communities = { "deathknell" }, temper = { "dry", "sharp" }, values = { "ambitious", "cunning" },
  notices = { "class", "pet", "greenness" },
  impression = {
    first = "She is faintly amused by everything, including her own death.",
    third = "{name} met Venya Marthand, the warlock trainer of Deathknell, who teaches the risen to bind their first imp.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, you again. I'll admit, I'm faintly amused to see you, and with me that's very nearly a welcome." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Careful, the circle! Be quick, because it's drawn and it doesn't care for interruptions, and neither, today, do I." },
    { id = "g_default", text = "If you've a question, be quick about it, because I've a circle drawn and it doesn't like to wait." },
    { id = "g_lock", when = { class = "WARLOCK" }, text = "A young warlock, and you look like you'd rather command something than be commanded. That's the first lesson, and you seem to have learned it on your own." },
    { id = "g_active", when = { questActive = TODO_QUEST("Piercing the Veil") }, text = "Three skulls from the Rattlecages by the old smithy, if you please, and not cracked ones, because a cracked skull leaks." },
    { id = "g_done", when = { questDone = TODO_QUEST("Piercing the Veil") }, text = "How is your imp? Still sulking, I expect, since they always sulk the first week." },
    { id = "g_away", when = { away = 14 }, text = "You've been gone {away}, and you come back still in one piece. Your imp must be keeping you alive, or keeping you amused." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "Your power's grown since Deathknell. I can feel the things that listen to you now, and there are more of them than there were." },
  },

  notice = {
    { id = "n_imp", cat = "pet", when = { class = "WARLOCK", pet = { family = "Imp" } },
      text = "Your imp is giving me a look. Tell it I bound a hundred of its cousins before it was spawned, and I'll not take its cheek." },
    { id = "n_void", cat = "pet", when = { class = "WARLOCK", pet = { family = "Voidwalker" } },
      text = "A voidwalker at your back already, so Halgar has had his hands on you. Did he tell you about his own first binding, or does he still pretend there wasn't one?" },
    { id = "n_green", cat = "greenness", when = { maxLevel = 4 },
      text = "You've barely stopped twitching from the grave, so sit and steady yourself, and then we'll talk about calling things from beyond it." },
  },

  start = "hello",
  nodes = {
    hello = {
      narr = "She keeps one finger on the open page of a book as she talks, as though it might turn itself.",
      lines = {
        { id = "h_default", key = true, text = "Venya Marthand. I teach warlocks, which is to say I teach the dead how to make other things do as they're told. Death has a great many drawbacks, but fear of demons isn't one of them, and that makes us excellent students." },
        { id = "h_before", when = { class = "WARLOCK", questBefore = TODO_QUEST("Piercing the Veil") },
          text = "You're ready to learn binding, I think. A servant from beyond the veil needs an anchor, and the skull of something that was once held by another's will makes the best anchor there is." },
        { id = "h_recent", tags = { "news" }, when = { questRecent = { TODO_QUEST("Piercing the Veil"), days = 3 } },
          text = "You've summoned and bound your imp, and it hasn't eaten you, which puts you ahead of a student I won't name. Don't be fooled by its size, because it's cleverer than it looks, and so, I hope, are you." },
        { id = "h_lock_up", when = { class = "WARLOCK", minLevel = 10 },
          text = "You've grown past what I can teach you here, though you're welcome to my conversation. Brill is where you'll go next, and after Brill the Magic Quarter, where they keep the bigger circles." },
        { id = "h_notlock", when = { ["not"] = { class = "WARLOCK" } },
          text = "You're not one of mine, so I've nothing to teach you. You can stand there all the same, provided you don't step on the chalk." },
      },
      again = {
        { id = "h_again", text = "Listen properly this time, because I won't repeat myself." },
        { id = "h_again2", text = "My circle can wait a little longer, though it sulks." },
      },
      choices = {
        { text = "Train me. I've tasted enough to want the rest.", next = "BUSINESS", when = { class = "WARLOCK" } },
        { text = "What makes skulls so useful?", next = "skulls" },
        { text = "What is an imp, really?", next = "imp" },
        { text = "What comes after the imp?", next = "after", when = { class = "WARLOCK" } },
        { text = "You keep a small bag of grey stones on your belt.", next = "shards", when = { class = "WARLOCK" } },
        { text = "Isn't trafficking with demons dangerous?", next = "danger" },
        { text = "How does one of the Forsaken become a warlock?", next = "become" },
        { text = "What happened to the smithy?", next = "smithy" },
        { text = "The Light would cleanse that circle.", next = "xlight", when = { class = { "PRIEST", "PALADIN" } } },
        { text = "I'll leave you to your circle.", next = "END" },
      },
    },

    skulls = {
      lines = { { id = "s_default", text = "Bone remembers. The Rattlecages were bound to the Scourge's will, and a demon given an anchor that already knows obedience takes the binding far more easily than it would on a clean bone." } },
      choices = {
        { text = "So we use the Scourge's own work against it.", next = "skulls_stance" },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    skulls_stance = {
      big = true,
      lines = { { id = "ss_default", text = "We use whatever's to hand, and the Scourge left bones lying in every field from here to Andorhal. Some of my students find it distasteful to work with the remains of their old masters' servants, and I find it efficient." } },
      choices = {
        { text = "Efficient, I'd call it. Nothing goes to waste.", next = "BACK", reply = "The Scourge would be appalled to see its leftovers turned against it, which only makes the work sweeter. You'll find plenty more skulls by the smithy when you need them.", fx = { affinity = 1, align = { light = -1 } } },
        { text = "I'd rather not build my power on their bones.", next = "BACK", reply = "A tender conscience, and in a warlock, too. Keep it if you can, though the Nether won't care whose bones you stand on, only how firmly you stand.", fx = { align = { light = 1 } } },
        { text = "Back to the lessons, then.", next = "BACK" },
      },
    },

    imp = {
      lines = { { id = "i_default", text = "A small, spiteful creature of the Burning Legion, the least of its servants and the one every warlock begins with. It throws fire, it complains constantly, and it knows far more than it lets on." } },
      choices = {
        { text = "Does it hate being bound?", next = "imp_hate" },
        { text = "Let's talk about something else.", next = "BACK", fx = { learn = { "burning_legion" } } },
      },
    },
    imp_hate = {
      lines = { { id = "ih_default", text = "Bitterly, and it will tell you so every day. That's why you never let it see you hesitate, because an imp that smells doubt will start testing the edges of the binding, and the edges are where students lose fingers." } },
      choices = {
        { text = "I'll keep it in line.", next = "imp_line" },
        { text = "Let me ask you about something else, Venya.", next = "BACK", fx = { learn = { "burning_legion" } } },
      },
    },
    imp_line = {
      big = true,
      lines = { { id = "il_default", text = "You will, or you'll learn otherwise in a hurry. Some warlocks rule their demons with cruelty and some with a sort of grudging partnership, and both kinds survive, though only one of them sleeps well." } },
      choices = {
        { text = "A firm hand, always. Demons respect nothing else.", next = "BACK", reply = "Respect is a generous word for what a demon feels, but fear will do nicely in its place. Just never let it see you tired, because it's always watching for that.", fx = { align = { order = 1 }, learn = { "burning_legion" } } },
        { text = "I'll bargain with it. Partners work harder.", next = "BACK", reply = "It'll work harder, certainly, and it'll read every word of the bargain for the loophole. Write your terms carefully and sleep with one eye open.", fx = { align = { order = -1 }, learn = { "burning_legion" } } },
        { text = "Back to the lessons, then.", next = "BACK", fx = { learn = { "burning_legion" } } },
      },
    },

    after = {
      lines = {
        { id = "af_default", text = "Brill first, where Rupert Boch will teach you to curse a man so that he rots on his feet. Then, once you've some real practice behind you, Carendin Halgar sends for you from the Undercity, and you'll learn to call a voidwalker, which is a very different sort of guest." },
        { id = "af_void", when = { pet = { family = "Voidwalker" } }, text = "You know already, because you've a voidwalker behind you. After that comes the succubus, then the felhunter, and every one of them is bound in its own way, with its own price, and Halgar or his blind assistant will tell you each one when you're ready." },
      },
      choices = {
        { text = "What's different about a voidwalker?", next = "after2" },
        { text = "Halgar. What sort of man is he?", next = "halgar" },
        { text = "Back to the lessons, then.", next = "BACK" },
      },
    },
    after2 = {
      lines = { { id = "af2_default", text = "An imp you bind with an anchor, but a voidwalker you have to beat down in the circle with your own hands until it understands who's master. It doesn't complain, it doesn't speak, and it takes every blow meant for you while it waits for you to slip." } },
      choices = {
        { text = "I won't slip.", next = "BACK", reply = "Everyone says that before their first voidwalker, and most of them are right. I'd like you to be one of the most." },
        { text = "That sounds worse than an imp.", next = "BACK", reply = "It's quieter, which isn't the same as better. I'd rather a demon who tells me what it thinks." },
      },
    },
    halgar = {
      lines = { { id = "ha_default", text = "Impatient, gifted and proud of both, and he keeps the chalk of the students he's lost in a box by his door. He was overconfident once, at his own first binding, and I think he's spent every year since making sure none of us forget what it cost him." } },
      choices = {
        { text = "What did it cost him?", next = "BACK", reply = "Ask him, if you're brave, and watch his hands when he answers. That'll tell you more than his words." },
        { text = "I'll mind my manners with him.", next = "BACK", reply = "Mind your circles. He forgives bad manners far sooner than bad chalk." },
      },
    },

    shards = {
      lines = { { id = "sh_default", text = "Soul shards, and you'll carry a bag of your own before long. When you drain the life from something as it dies, you can tear loose a sliver of what made it go, and that sliver is the coin every summoning past the imp is paid in." } },
      choices = {
        { text = "Whose souls are these?", next = "shards2" },
        { text = "I'll start collecting, then.", next = "BACK", reply = "Collect them from the Scourge and the Scarlets, if you'd like my advice. Neither will miss what they're losing." },
      },
    },
    shards2 = {
      big = true,
      lines = { { id = "sh2_default", text = "These were Scarlet Crusaders on the road to the monastery, mostly, and one very surprised cultist of the Damned. Some of my students go pale the first time they feel a shard come loose in their hand, and I'd like to know which sort you are." } },
      choices = {
        { text = "They'd have burned me. I'll sleep well.", next = "BACK", reply = "So would they, on our pyres. I find that a great comfort when I'm counting the bag.", fx = { align = { light = -1 } } },
        { text = "I'll take them, but I won't pretend it's clean.", next = "BACK", reply = "Good, because it isn't, and the warlocks who pretend otherwise are the ones the Nether finds easiest to talk to.", fx = { align = { light = 1 } } },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },

    danger = {
      lines = { { id = "d_default", text = "For the living, terribly, because a demon can promise them anything and the living want so many things. We want very little now, and a creature that has nothing to offer you has very little hold on you." } },
      choices = {
        { text = "Surely we still want something.", next = "danger_want" },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    danger_want = {
      big = true,
      lines = { { id = "dw_default", text = "Vengeance, mostly, and demons are very happy to help with that, which is the one danger I'd warn you about. Want your vengeance, but want it for yourself, and never let something from the Nether want it on your behalf." } },
      choices = {
        { text = "My vengeance is my own. I'll keep it so.", next = "BACK", reply = "Then say it again every night, because the demons will keep offering. The ones who keep their vengeance their own are the ones I still have the pleasure of teaching.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "If a demon helps me get it, so be it.", next = "BACK", reply = "That's the very sentence every warlock says before something else starts doing the wanting for them. I'll remember you said it, if only for the cautionary tale.", fx = { align = { honor = -1 } } },
        { text = "Back to the lessons, then.", next = "BACK" },
      },
    },

    become = {
      lines = {
        { id = "b_default", text = "The same way anyone does, by wanting power more than they fear what it costs. Lordaeron hanged warlocks when it caught them, so there were never many of us alive, but the Undercity is far more broad-minded." },
        { id = "b_scourge", when = { race = "Scourge", class = "WARLOCK" }, text = "You've already done it, so you tell me. You woke up, looked at what was left of you, and decided you'd rather command than kneel, and the rest is only technique." },
      },
      choices = {
        { text = "Were you a warlock before you died?", next = "become_before" },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    become_before = {
      lines = { { id = "bb_default", text = "I was a woman who read books she shouldn't have, in a house in Lordaeron where nobody asked what I read. I don't remember the house, but I remember the books, every page of them, and I think that tells you which mattered to me more." } },
      choices = {
        { text = "That's a little chilling, Venya.", next = "BACK", reply = "Only a little? I must be losing my touch.", fx = { affinity = 1 } },
        { text = "Back to the lessons, then.", next = "BACK" },
      },
    },

    smithy = {
      lines = { { id = "sm_default", text = "The Scourge came through the north of Deathknell before the Dark Lady drove them out, and the forge was where they made their stand. The Rattlecages still wander around it, waiting for orders that will never come." } },
      choices = {
        { text = "Do they suffer?", next = "smithy_suffer" },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    smithy_suffer = {
      narr = "She glances north toward the smithy, and her finger finally leaves the page.",
      lines = { { id = "sms_default", text = "I don't think there's enough of them left to suffer, and I hope there isn't. Taking their skulls is the kindest thing anyone's done for them in years, so do it quickly and don't be squeamish." } },
      choices = {
        { text = "I'll make it quick.", next = "BACK" },
        { text = "Back to the lessons, then.", next = "BACK" },
      },
    },

    xlight = {
      big = true,
      lines = { { id = "xl_default", text = "It would, and then I'd draw it again, and we'd both have wasted an afternoon. Your Light raised no hand when the plague came through these graves, so you'll forgive me if I trust a circle I drew myself." } },
      choices = {
        { text = "The Light still answers the Forsaken who seek it.", next = "BACK", reply = "Sarvis says much the same, and I've no quarrel with whatever answers him. My circle answers me, and that's the arrangement I prefer.", fx = { align = { light = 1 } } },
        { text = "Fair. The Light did little enough for Lordaeron.", next = "BACK", reply = "There's someone I could talk to. Don't let Sarvis hear you say it.", fx = { align = { light = -1 } } },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    burning_legion = { { id = "tp_legion", text = "The Legion are the masters of the things I bind. Fear them and study them, and never once believe a word they say." } },
    _none = { { id = "tp_none", text = "That's not in my books, and I've read a great many. Ask Shadow Priest Sarvis, who likes to talk." } },
  },
}

-- David Trias: Deathknell's rogue trainer.
P:NPC {
  key = "tir_trias", id = TODO_NPC("David Trias"), name = "David Trias", title = "Rogue Trainer",
  bible = "bibles/deathknell_trainers.md", role = "trainer", tier = "service",
  communities = { "deathknell" }, temper = { "wry", "watchful" }, values = { "cunning", "practical" },
  notices = { "class", "stealth" },
  impression = {
    first = "He watches everyone's hands while he talks.",
    third = "{name} met David Trias, the rogue trainer of Deathknell.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Come here, then, and show me your hands. Steady as a stone, and your purse is still on the inside, so you've listened to me." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. Keep your hands where I can see them, and don't think I've forgotten what you did with them last time." },
    { id = "g_rogue", when = { class = "ROGUE" }, text = "Come here, and show me your hands. Steady, good; the grave didn't take your fingers, and that's half the work done." },
    { id = "g_other", when = { ["not"] = { class = "ROGUE" } }, text = "Not one of mine, I see. Keep your purse on the inside of your coat anyway; I teach a very good class." },
  },
  notice = {
    { id = "n_stealth", cat = "stealth", when = { stealthed = true },
      text = "I can hear your bones creak, friend. We'll fix that, but not today." },
  },
  start = "hello",
  nodes = {
    w3_lifted = {
      lines = {
        { id = "w3_lifted_1", text = "My own purse, on the first day of the lesson, while I was explaining how nobody would ever manage it. She returned it at the end of the week with an extra copper in it and a note that said \"tuition,\" and I've never been prouder of anyone." },
        { id = "w3_lifted_2", when = { class = "ROGUE" }, text = "My own purse, by a girl on her first day, while I was telling the class it couldn't be done. She returned it a week later with a copper extra and a note that said \"tuition.\" You'll try it, I expect, so I'll tell you now: I've moved it." },
      },
      choices = {
        { text = "Where is she now?", next = "w3_where" },
        { text = "She sounds like your best student.", next = "BACK", reply = "The best and the worst, because she learned my one lesson faster than I could teach the rest." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w3_where = {
      lines = {
        { id = "w3_where_1", text = "With the Deathstalkers in Silverpine, the last I heard, doing very quietly whatever Mennet Carkad needs done. She writes now and then, and every letter arrives in my pocket rather than by courier." },
      },
      choices = {
        { text = "She's keeping in practice. Something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "David Trias. I teach the quiet arts in Deathknell, to the risen who woke up with light fingers and no memory of how they got them. The memory doesn't matter; the fingers do." },
      },
      again = {
        { id = "h_again", text = "I'm listening. I'm always listening." },
        { id = "h_again2", text = "Lessons here don't run to schedules, so carry on." },
      },
      choices = {
        { text = "A rogue should never cut the purse of someone who can't spare it.", next = "BACK", reply = "No, and the best of us never have. There's plenty of rich men left to rob in Lordaeron.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "A purse is a purse. Rich or poor, I'll take it.", next = "BACK", reply = "Take a beggar's last copper and call it skill, then, and I'll call it something else.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Train me.", next = "BUSINESS", when = { class = "ROGUE" } },
        { text = "What do you teach first?", next = "first" },
        { text = "Do the dead make good rogues?", next = "dead" },
        { text = "Where should I go after Deathknell?", next = "after", when = { class = "ROGUE" } },
        { text = "Who were you, before all this?", next = "before" },
        { text = "Can one of the living learn your arts?", next = "xliving", when = { race = { "Orc", "Troll", "Tauren" } } },
        { text = "I'd rather meet my enemies head on.", next = "xwarrior", when = { class = "WARRIOR" } },
        { text = "What's the best thing a student ever lifted off you?", next = "w3_lifted" },
        { text = "Farewell.", next = "END" },
      },
    },
    first = {
      lines = { { id = "f_default", text = "How to stand still, which is hard for the newly risen, because your body twitches and you don't notice. After that, how to strike first, and how to be gone before anyone remembers your face." } },
      choices = {
        { text = "How do you teach someone to stand still?", next = "first2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    first2 = {
      lines = { { id = "f2_default", text = "I stand them in the chapel yard at dusk and set a bat loose, and they don't move until it lands on them. Some take an hour and some take a week, and one fellow is still out there, I think, though he may simply have liked it." } },
      choices = {
        { text = "And striking first?", next = "first3" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    first3 = {
      lines = { { id = "f3_default", text = "Is simply deciding sooner than the other fellow, {class}, nothing more mysterious than that. Most people spend the first moment of a fight working out whether it's a fight, and you'll spend it ending one." } },
      choices = {
        { text = "Decide sooner, then. I'll remember that.", next = "BACK", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    dead = {
      lines = { { id = "d_default", text = "The best, if they're careful. We don't breathe loudly, we don't sweat, and we don't flinch when we're hurt, but we creak, and we smell, and the Crusade's dogs can find us a mile away." } },
      choices = {
        { text = "How do I get past their dogs?", next = "dogs" },
        { text = "Is stealth honourable, though?", next = "dead_stance" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    dead_stance = {
      big = true,
      lines = { { id = "ds_default", text = "Honour's a thing the knights of Lordaeron had plenty of, and look where they all are. I'll take a knife in the dark that brings my people home over a fair fight that buries them." } },
      choices = {
        { text = "Then the dark it is. Results matter.", next = "BACK", reply = "There's a student after my own heart. Results bring people home, and nobody in the Undercity ever asked me how cleanly a Scarlet died.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "I'll keep some honour, even with a knife.", next = "BACK", reply = "Keep what you like, so long as it doesn't slow your hand. I've known rogues who kept a little honour and lived, and I've buried a few who kept too much.", fx = { align = { honor = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    after = {
      lines = { { id = "a_default", text = "Brill, where Marion Call at the tavern will teach you more than I can, and then the Undercity, where the deathstalkers will decide whether you're worth their time. Keep your hands clean of the Deathguard's purses, because they're the ones who decide whether you hang." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    dogs = {
      lines = { { id = "dg_default", text = "Downwind, always, and through water where you can, since it carries the smell off. Failing that, a little of Faruza's crushed mint rubbed on your coat, which confuses them, and confuses the Scarlets even more when they catch a whiff of a dead man smelling like a kitchen garden." } },
      choices = { { text = "Mint and water, then. Something else.", next = "BACK", fx = { trait = { cautious = 1 } } } },
    },
    before = {
      lines = { { id = "be_default", text = "A man who could open any lock in the capital and was paid by the lords who owned them to prove it. Whether I ever opened one I wasn't paid for is a thing the plague has very conveniently made me forget." } },
      choices = {
        { text = "That's very convenient indeed.", next = "before2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    before2 = {
      lines = { { id = "b2_default", text = "Isn't it? The grave's the finest pardon there is, friend, and the Dark Lady doesn't ask what you stole in your first life, only what you'll take for her in this one. I find that a very fair arrangement." } },
      choices = {
        { text = "A clean slate suits me fine.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xliving = {
      lines = { { id = "xl_default", text = "Better than the dead, in some ways, because you don't creak and the dogs don't know you. Worse in others, because you breathe like a bellows when you're frightened, and you will be frightened." } },
      choices = { { text = "I'll learn to breathe quietly, then.", next = "BACK", fx = { affinity = 1 } } },
    },
    xwarrior = {
      lines = { { id = "xw_default", text = "Perfect, you'll make a fine distraction while my students go round the back. Every good rogue needs a loud friend, and I mean that more kindly than it sounds." } },
      choices = { { text = "Happy to be the loud friend.", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } } },
    },
  },
  topics = {
    scarlet_crusade = { { id = "tp_scarlet", text = "Loud, righteous and fond of dogs. They're the easiest people in Lordaeron to rob and the hardest to hide from." } },
    advice = { { id = "tp_ad", text = "Stand still, decide sooner, and stay downwind. That's most of what I teach, and the rest is practice." } },
    _none = { { id = "tp_none", text = "Not my business, and I make a point of knowing whose business things are. Ask Executor Arren." } },
  },
}

-- Isabella: Deathknell's mage trainer.
P:NPC {
  key = "tir_isabella", id = TODO_NPC("Isabella"), name = "Isabella", title = "Mage Trainer",
  bible = "bibles/deathknell_trainers.md", role = "trainer", tier = "service",
  communities = { "deathknell" }, temper = { "dry", "earnest" }, values = { "wise", "curious" },
  notices = { "class", "arcane" },
  impression = {
    first = "Her disappointment in the Kirin Tor seems more personal than she admits.",
    third = "{name} met Isabella, the mage trainer of Deathknell.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, my attentive student, back again. Sit, sit, and I promise the lecture will be short, though we both know I'm lying." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "In my classroom again? Sit, pay attention, and don't interrupt, because I've less patience for you than for the Kirin Tor." },
    { id = "g_mage", when = { class = "MAGE" }, text = "A student. Sit, and pay attention, and I'll try to keep the lecture short, though I've never once managed it." },
    { id = "g_other", when = { ["not"] = { class = "MAGE" } }, text = "You're not a mage, but I suppose you can listen. Most of my students don't, so it would make a pleasant change." },
  },
  notice = {
    { id = "n_arcane", cat = "arcane", when = { class = "MAGE", race = "Scourge" },
      text = "You still hold your hands the way they taught in the old schools. Somebody trained you once, before; I wonder who." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I'm Isabella, and I teach the arcane to the risen who still have the knack for it. Most of what you knew is still in there; it simply needs coaxing out, like a cat from under a bed." },
        { id = "h_troll", when = { race = "Troll", class = "MAGE" }, text = "A troll mage, in Deathknell! I've read a little of your people's magic, and I'd like to compare notes one day, if you've the patience for an old scholar." },
        { id = "h_scroll", when = { questReady = TODO_QUEST("Glyphic Scroll") }, text = "You've brought the scroll, I see, and the glyphs on it are mine, though my hand has grown shakier since I died. Sit down and I'll show you what it says, and then we'll set fire to something." },
      },
      again = {
        { id = "h_again", text = "Don't let me wander off about Dalaran again. What is it?" },
        { id = "h_again2", text = "I'm better at answers than lessons." },
      },
      choices = {
        { text = "A mage should share what he learns, not hoard it like Dalaran.", next = "BACK", reply = "Yes, exactly that. The Kirin Tor hoarded their secrets, and Lordaeron died for want of them.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Knowledge is power, and power should be kept from the weak.", next = "BACK", reply = "You sound like an archmage of the Violet Citadel, and I'd hoped never to hear that voice again.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Train me.", next = "BUSINESS", when = { class = "MAGE" } },
        { text = "Did you study in Dalaran?", next = "dalaran" },
        { text = "What's the first spell you teach?", next = "first" },
        { text = "Does death change magic?", next = "death" },
        { text = "I remember a little of my old training.", next = "xmemory", when = { class = "MAGE", race = "Scourge" } },
        { text = "Fire's my art too, though mine burns from a darker place.", next = "xwarlock", when = { class = "WARLOCK" } },
        { text = "What should a risen mage learn first?", next = "m_first", when = { class = "MAGE" } },
        { text = "Will you teach me to turn people into sheep?", next = "m_poly", when = { class = "MAGE", minLevel = 6 } },
        { text = "Do the dead even need conjured water?", next = "m_water", when = { class = "MAGE" } },
        { text = "They let me into Dalaran, once. I studied there.", next = "m_inside", when = { class = "MAGE", race = "Scourge" } },
        { text = "Compare notes with me, then. Ask anything.", next = "m_troll", when = { class = "MAGE", race = "Troll" } },
        { text = "Farewell.", next = "END" },
      },
    },
    m_first = {
      lines = { { id = "mf_default", text = "Frost on your skin before anything, because the Scarlet recruits in the fields below swing first and pray afterwards. Then fire, for the reasons I've already bored you with, and water and bread as soon as you can manage them." } },
      choices = {
        { text = "Armor first. I'd rather last than impress.", next = "m_first2", reply = "Good, because nobody in Deathknell is impressed by anything, and the lasting is all that counts.", fx = { align = { order = 1 } } },
        { text = "I'd rather end fights quickly than survive slow ones.", next = "m_first2", reply = "So did half the corpses in those fields, and I'm told they ended very quickly indeed.", fx = { align = { order = -1 } } },
        { text = "And after Deathknell?", next = "m_first2" },
      },
    },
    m_first2 = {
      lines = { { id = "mf2_default", text = "After Deathknell comes Brill, and Cain Firesong at the Gallows' End, who teaches well and talks about Dalaran rather less than I do, which you may count a mercy. At twenty you'll learn to step into the Undercity from anywhere, and then you'll never visit poor Brill again." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    m_poly = {
      big = true,
      lines = { { id = "mp_default", text = "At eight, yes, and it's the first spell that will truly frighten you, because it works on people. I've watched the Scarlet recruits in the fields and wondered which of them I'd have known in life, and I find a sheep easier to look at than a corpse." } },
      choices = {
        { text = "A sheep is kinder. I'll use it where I can.", next = "BACK", reply = "You've kept something the plague usually takes first. Hold onto it.", fx = { align = { light = 1 } } },
        { text = "They'd burn me without a thought. I'll return the favor.", next = "BACK", reply = "They would, and you may. Only don't pretend you're teaching them anything by it.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    m_water = {
      lines = { { id = "mw_default", text = "I cried, the first time, or did whatever we do instead of crying. Conjuring something out of nothing is the first proof that magic is still yours after everything else was taken, and the orcs who visit the Undercity need the water besides." } },
      choices = {
        { text = "I'll make it for whoever's thirsty, then.", next = "BACK", reply = "Every camp in the Horde will welcome you, which is more than most of us can say.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "The living can find their own water.", next = "BACK", reply = "They can, and they'll remember that you made them. The dead need friends more than the living do.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    m_inside = {
      big = true,
      lines = { { id = "mi_default", text = "They let you in? Then you walked the halls I only ever saw from the road, and they shut the gates on you at the end, the same as on me. Tell me honestly, was it worth it, being one of the worthy?" } },
      choices = {
        { text = "Every hour of it. I'd not trade those years.", next = "BACK", reply = "Then I envy you, and I'm glad someone had them, even if it wasn't me.", fx = { align = { order = 1 } } },
        { text = "No. Worthy meant obedient, and look where that got us.", next = "BACK", reply = "I knew it! I always suspected the examiner was a terrible bore.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "I hardly remember. It comes back in pieces.", next = "xmemory" },
      },
    },
    m_troll = {
      lines = { { id = "mt_default", text = "Then tell me this: when your witch doctors make a hex, do they write it down? I've a theory that half of Lordaeron's magic was borrowed from the trolls a thousand years ago, and nobody had the manners to say so." } },
      choices = {
        { text = "We don't write it. We remember, and we sing.", next = "BACK", reply = "Sing! Oh, that's wonderful, and it explains why I could never find the books. Thank you.", fx = { affinity = 1 } },
        { text = "Your theory flatters us. Keep it.", next = "BACK", reply = "I shall, and I'll footnote you, once I find someone who still reads footnotes.", fx = { trait = { witty = 1 } } },
      },
    },
    dalaran = {
      lines = { { id = "d_default", text = "I studied near it, which is a polite way of saying they turned me away from the city itself, twice. I learned anyway, from books they thought were safely locked up, and I've never quite forgiven them for being right that I'd misuse them." } },
      choices = {
        { text = "Misuse them how?", next = "dalaran_misuse" },
        { text = "Turned away twice? What for?", next = "twice" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    twice = {
      lines = { { id = "tw_default", text = "The first time for being a farmer's daughter with no letters of introduction, and the second for having read a book I wasn't meant to have, which I'd foolishly mentioned to the examiner. He asked me where I'd found it, and I told him, and that was the end of the interview." } },
      choices = {
        { text = "Where had you found it?", next = "twice2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    twice2 = {
      lines = { { id = "t2_default", text = "In a pedlar's cart outside Andorhal, wrapped in sacking, and I still don't know whose it was. I suspect the Kirin Tor knew exactly whose, which is why they were so very cross about it." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    dalaran_misuse = {
      big = true,
      lines = { { id = "dm_default", text = "By teaching them to anyone who asked, of course, which is what I'm doing now. The Kirin Tor kept knowledge locked away for the worthy, and Kel'Thuzad was one of the worthy, so I'm not convinced their method works." } },
      choices = {
        { text = "Knowledge should be free. You're right.", next = "BACK", reply = "There, at least one of you has been listening. Kel'Thuzad learned his worst in secret, and secrets are exactly what I'm trying to put an end to.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "Some knowledge should be guarded closely.", next = "BACK", reply = "Guarded by whom, though, the Kirin Tor? They guarded it right up until it marched out of Stratholme and killed us all. Still, you're cautious, and caution never hurt a mage.", fx = { align = { order = 1 } } },
        { text = "Did you ever meet Kel'Thuzad?", next = "kt" },
      },
    },
    kt = {
      lines = { { id = "kt_default", text = "Once, at a distance, when he came through Andorhal talking to the farmers about a better life, before anyone understood what he meant by it. He was brilliant and he was charming, and I envied every one of them for being spoken to by a real magus of the Kirin Tor." } },
      choices = {
        { text = "And now?", next = "kt2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    kt2 = {
      lines = { { id = "k2_default", text = "Now I teach the dead, which he'd find very amusing, I'm sure, wherever he's got to. I keep my lectures to fire and frost, and if a student asks about the other thing, I send them to Executor Arren." } },
      choices = { { text = "That was wise of you. Something else.", next = "BACK" } },
    },
    first = {
      lines = { { id = "f_default", text = "Fire, because it's honest and it shows you your mistakes right away, usually on your sleeve. Frost comes after, once you've learned patience, and the newly risen have little else, having nowhere to be." } },
      choices = {
        { text = "What does frost ask of a mage, then?", next = "frost" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    frost = {
      lines = { { id = "fr_default", text = "Coaxing, mostly. Fire wants to happen, but frost is a slow drawing-down of warmth until the air gives up, and the dead have an advantage there, I've noticed, since we haven't much warmth left to argue with." } },
      choices = { { text = "That's a cold sort of comfort.", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } } },
    },
    xmemory = {
      lines = { { id = "xm_default", text = "Do you? Then hold onto it, and don't force the rest, because it comes back in pieces and in the wrong order. One of my students remembered a ward against fire before she remembered her own mother's face, and she still isn't sure which upset her more." } },
      choices = {
        { text = "I'll let it come as it will.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xwarlock = {
      lines = { { id = "xw_default", text = "After a fashion, yes, and a fashion I don't teach and won't, though I'll admit your shadowbolts are tidier than my students' fireballs. Venya can tell you about your fire, and I'll stick to mine." } },
      choices = { { text = "Fair enough, Isabella. Keep to your candles.", next = "BACK" } },
    },
    death = {
      lines = { { id = "de_default", text = "Less than you'd fear. The mind keeps what it used most, and magic is a deep habit, so the risen mages usually find it sooner than they find their own names. That's either comforting or terrible, and I change my mind about which every week." } },
      choices = {
        { text = "I'd call it comforting.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },
  topics = {
    dalaran = { { id = "tp_dalaran", text = "A city that turned me away twice and then let a necromancer teach in its schools. I've no wish to see it again, and I think of it every day." } },
    kelthuzad = { { id = "tp_kt", text = "The worthiest of the worthy, by the Kirin Tor's own measure, and look where their measure got us all. I've never trusted a locked library since." } },
    _none = { { id = "tp_none", text = "That's outside my books, I'm afraid. Ask Executor Arren, if you can get more than a word from him." } },
  },
}
