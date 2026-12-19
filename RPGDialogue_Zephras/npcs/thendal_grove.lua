-- Thendal Grove: Yala Windwatcher at the standing stones, two more Rangers of Thendal Grove
-- (Elatrell Featherlight and Valreaa Valewind), and Dalia the Collector of windstones.
-- Voices: bibles/zep_yala.md, bibles/zep_elatrell.md, bibles/zep_valreaa.md, bibles/zep_dalia.md
-- Facts from warcraft.wiki.gg (Zephras Isle storyline); see bibles/zephras.md for the zone.
local P = RPGDialogueAPI:Pack("rpgd.zephras")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Yala Windwatcher, Rorian's apprentice, watching the standing stones
---------------------------------------------------------------------------
P:NPC {
  key = "zep_yala", id = TODO_NPC("Yala Windwatcher"), name = "Yala Windwatcher",
  bible = "bibles/zep_yala.md", role = "questgiver", tier = "quest",
  communities = { "zephras_isle" }, temper = { "calm", "earnest" }, values = { "dutiful", "patient" },
  notices = { "class", "kin" },

  impression = {
    first = "It hurts her that the cure meant shedding shen'dorei blood.",
    third = "{name} met Yala Windwatcher, Rorian's apprentice, who watches the troubled winds at Thendal Grove's standing stones.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Here you are again, and the stones seem calmer for it. I'm glad to see you, truly." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "It's you. Stay clear of the stones, please, and tell me quickly what you need." },
    { id = "g_default", text = "Careful near the stones. The winds here are neither kind nor gentle any more." },
    { id = "g_rorian", when = { questActive = TODO_QUEST("Elemental Unrest") }, text = "Rorian sent you? Good. I could use another pair of hands." },
    { id = "g_agit", when = { questActive = TODO_QUEST("Agitators") }, text = "Is it done? The winds are still restless; I can feel them." },
    { id = "g_after", when = { questDone = TODO_QUEST("Agitators") }, text = "The stones are quieter now. I wish the price had been smaller." },
    { id = "g_away", when = { away = 14 }, text = "The stones have had their moods in the {away} since you left. Gale's greetings, all the same." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You've grown strong since the day Rorian sent you to me. The winds would think twice about you now." },
    { id = "g_word_lie", when = { word = "caughtLying" }, text = "Rorian heard you were caught in a lie, and so I've heard it too. Please don't make me tell him I trusted you anyway." },
  },

  notice = {
    { id = "n_shaman", cat = "class", when = { class = "SHAMAN" },
      text = "You're learning from Windshaper Boro, aren't you? Then you'll feel it as I do, that there's nothing here to answer us, only echoes." },
    { id = "n_young", cat = "kin", when = { race = "Skyborne", maxLevel = 4 },
      text = "You still have the smell of the great tree on you, child. Stay close to the paths, because the sprites here don't know a friend from a cultist." },
  },

  start = "hello",
  nodes = {
    x8_log = {
      lines = {
        { id = "x8_log_1", text = "Every dawn, though Rorian calls it a journal of my handwriting more than of the winds. I mark which way the air moves through the stones, how hard, and whether the sprites came with it, and lately the pages read like a fever chart." },
      },
      choices = {
        { text = "Show me the worst of the pages.", next = "x8_log2" },
        { text = "A fever chart means something's sick, then.", next = "x8_log2" },
        { text = "Keep writing. I'll ask about something else.", next = "BACK" },
      },
    },
    x8_log2 = {
      lines = {
        { id = "x8_log2_1", text = "Here, the day the Al'Aketh held their shouting on the ridge: the wind turned three times before noon and the sprites came down on the grove like hail. The day after, nothing at all, not even a breeze, which frightened me more." },
        { id = "x8_log2_2", when = { race = "Skyborne" }, text = "You'll know this feeling, I think: the day the Al'Aketh shouted on the ridge, the wind turned three times before noon, and the day after there was nothing at all. A dead calm feels wrong to anyone with feathers in their hair, doesn't it?" },
      },
      choices = {
        { text = "The calm after is the wind holding its breath.", next = "x8_log3" },
        { text = "Bring those pages to Rorian. He'll want proof.", next = "BACK", reply = "He has copies, but he'll want to hear it said aloud by someone who isn't his apprentice. I'll tell him you saw them.", fx = { affinity = 1 } },
      },
    },
    x8_log3 = {
      lines = {
        { id = "x8_log3_1", text = "My grandmother used to say the same about storms, and I'd forgotten it until now. If it's holding its breath, then something is going to come out of it, and I'd rather be here with the journal open than asleep when it does." },
      },
      choices = {
        { text = "Then I'll leave you to your watch, Yala.", next = "BACK" },
      },
    },
    x8_alone = {
      big = true,
      lines = {
        { id = "x8_alone_1", text = "He trusts me to sit still, which isn't the same thing, though I'll take the kindness. Truthfully, some nights I wonder whether an apprentice should be out here at all while the cult walks these hills. What would you do in my place, stay or go back to the village?" },
      },
      choices = {
        { text = "Stay. Someone has to watch, and you're the one who listens.", next = "BACK", reply = "I'll stay, and I'll listen harder for knowing someone thought it mattered. Thank you.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "Go back. No stone is worth an apprentice's life.", next = "BACK", reply = "Maybe you're right, and Rorian would never say it himself. I'll think on it, though I suspect the wind will keep me here.", fx = { align = { order = -1 } } },
        { text = "Who would watch if you didn't?", next = "x8_alone2" },
      },
    },
    x8_alone2 = {
      lines = {
        { id = "x8_alone2_1", text = "Nobody, and that's the trouble. Dalia counts the windstones and Rorian reads the old texts, but the stones themselves would sit here unwatched, and the first anyone would know of a change is when the sprites came through the village." },
      },
      choices = {
        { text = "Then you're the village's early warning. That's no small thing.", next = "BACK" },
      },
    },

    w8_lis = {
      lines = { { id = "w8_lis_a", text = "Mostly the sprites, which sound like a kettle that never quite boils. Once in a long while there's something deeper underneath them, like a breath held in a very large chest, and then it's gone before I'm sure I heard it." } },
      choices = {
        { text = "Could it be one of the old spirits?", next = "w8_lis2" },
        { text = "Maybe it's only the wind.", next = "w8_lis2" },
        { text = "I'm a shaman. Let me listen with you.", next = "w8_lis2_g", when = { class = "SHAMAN" } },
        { text = "I'd like to talk about something else, Yala.", next = "BACK" },
      },
    },
    w8_lis2 = {
      lines = {
        { id = "w8_lis2_a", text = "I've told Rorian, and he wrote it down and told me to keep listening, which is what he says about everything. I'd like it to be a spirit, and I'm afraid it's something the Al'Aketh have woken instead." },
      },
      choices = {
        { text = "Keep listening, Yala.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w8_lis2_g = {
      lines = {
        { id = "w8_lis2_sham", when = { class = "SHAMAN" }, text = "Would you? Stand here, where the third stone leans, and close your eyes. If you hear the deep breath, tell me whether it sounds glad or angry, because I've never been able to tell." },
      },
      choices = {
        { text = "Keep listening, Yala.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_default", key = true, text = "I'm Yala Windwatcher, and Rorian the Dayseeker sent me to watch the winds at these stones. The wind spirits have left us, and what remains here are only mindless echoes, and lately those echoes have turned angry." },
        { id = "h_unrest", tags = { "news" }, when = { questActive = TODO_QUEST("Elemental Unrest") },
          text = "Rorian sent you to me? Good; I could use your help. I've watched long enough to know what's stirring the sprites, and it isn't the weather." },
        { id = "h_agit", when = { questActive = TODO_QUEST("Agitators") },
          text = "Disperse the roiling winds before they hurt someone, and drive the Al'Aketh converts out of the grove. They need to know they are not welcome here." },
        { id = "h_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("Agitators"), days = 2 } },
          text = "It pains me to shed shen'dorei blood here in the grove, but we did what we had to. Go back to Rorian and tell him what we found; he'll want to hear it from you." },
        { id = "h_outsider", when = { ["not"] = { race = "Skyborne" } },
          text = "You're from below the clouds, aren't you? Then you may know winds that still talk back. Ours stopped some years ago, and I've never heard what they sounded like." },
      },
      again = {
        { id = "h_again", text = "I'll keep one eye on the stones while we talk." },
        { id = "h_again2", text = "The sprites are calm for the moment." },
      },
      choices = {
        { text = "What are these sprites?", next = "sprites" },
        { text = "Someone seems to be stirring them up.", next = "cult" },
        { text = "Does Rorian keep you busy?", next = "rorian" },
        { text = "Do you think the true spirits will return?", next = "spirits" },
        { text = "The spirits still answer me, Yala.", next = "xshaman", when = { class = "SHAMAN", ["not"] = { race = "Skyborne" } } },
        { text = "What do you hear when you listen to the stones?", next = "w8_lis" },
        { text = "You keep a journal of the winds, don't you?", next = "x8_log" },
        { text = "Rorian trusts you with the stones alone. That says something.", next = "x8_alone" },
        { text = "Winds guide you, Yala.", next = "END" },
      },
    },
    sprites = {
      lines = {
        { id = "s_default", text = "Little manifestations of the wind, not aware the way the old spirits were. They answer whatever moves around them, fear or calm or anger, the way water takes the shape of a cup." },
      },
      choices = {
        { text = "So someone filled the cup with anger.", next = "cult" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    cult = {
      lines = {
        { id = "c_default", text = "The Al'Aketh, I'm sure of it. I've seen their converts among the stones, praying and shouting into the wind, and every time they come the sprites grow wilder." },
      },
      choices = {
        { text = "What do the Al'Aketh want?", next = "cult_want", fx = { learn = { "al_aketh" } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    cult_want = {
      lines = {
        { id = "cw_default", text = "To serve Al'Akir, whom they call the ruler of Skywall, and to make the rest of us bow as well. Rorian says many of them only joined because they were afraid, and I believe him, which makes this harder." },
      },
      choices = {
        { text = "Then what should be done with them?", next = "cult_do" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    cult_do = {
      big = true,
      lines = {
        { id = "cd_default", text = "I wish I knew. They are our cousins, and some of them are frightened children, but they're turning our own winds against our homes, and that can't go unanswered." },
      },
      choices = {
        { text = "Show them mercy where we can. They're still shen'dorei.", next = "BACK", reply = "I'd like to believe that's still possible, and I'm glad someone else does. Rorian will want to hear it.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "They chose the cult. They answer for it.", next = "BACK", reply = "They did, and some days I can't argue with that. I only wish it didn't feel so much like cutting off our own hand.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    rorian = {
      lines = {
        { id = "r_default", text = "Quiet, mostly, and long hours of watching. He says a Windwatcher who can't sit still for a day will never notice anything worth noticing, and he's usually right, though I'd never tell him so." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK", fx = { affinity = 1 } },
      },
    },
    spirits = {
      lines = {
        { id = "sp_default", text = "I don't know, and nobody does. Some say they were called away, and some say they're angry with us, and the High Order says we never needed them as much as we believed." },
      },
      choices = {
        { text = "What do you believe?", next = "spirits_believe", fx = { learn = { "two_orders" } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    spirits_believe = {
      big = true,
      lines = {
        { id = "sb_default", text = "That we owe them, whatever the High Order says. The pylons and the windstones were their gifts, and a debt doesn't vanish because the one you owe has gone quiet." },
      },
      choices = {
        { text = "The debt is real. We should keep faith with them.", next = "BACK", reply = "Few in the High Order understand the Windshapers so well. Winds keep you.", fx = { align = { order = 1 } } },
        { text = "They left us. We owe them nothing now.", next = "BACK", reply = "Gone quiet isn't the same as gone, and I'll keep watching the stones until they tell me otherwise.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xshaman = {
      lines = {
        { id = "xs_default", text = "They do? Then I envy you more than I can say. Will you listen here, by the stones, and tell me if you hear anything besides the echoes?" },
      },
      choices = {
        { text = "Only echoes here, Yala. I'm sorry.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I'm Rorian's apprentice, and I watch the winds. One day, he says, I'll know what I'm watching for." } },
    advice = { { id = "tp_ad", text = "Go calmly among the stones. The sprites give back whatever you bring them." } },
    al_aketh = { { id = "tp_alak", text = "Grey robes and shaved heads, shouting at the sky. They've made the winds in our own grove hate us." } },
    windstones = { { id = "tp_ws", text = "The winds' last gift to us, and we're spending them faster than I like. Ask Dalia; she counts every one." } },
    the_elements = { { id = "tp_the_elements", text = "The sprites aren't wicked, they only feel what's near them, and something near them has been angry. Rorian says I must learn to tell the anger that's theirs from the anger that's ours." } },
    highborne = { { id = "tp_highborne", text = "The Highborne used magic without asking anything first, Rorian says, and the sprites remember that kind of carelessness. I try very hard to ask first." } },
    elune = { { id = "tp_elune", text = "I've never prayed to the moon, but I sometimes thank it when it lights my way back from the stones. I don't think it minds." } },
    _none = { { id = "tp_none", text = "The wind hasn't told me. Rorian might; he knows most things eventually, the way the wind finds every gap in a wall." } },
  },
}

---------------------------------------------------------------------------
-- Elatrell Featherlight, Rangers of Thendal Grove
---------------------------------------------------------------------------
P:NPC {
  key = "zep_elatrell", id = TODO_NPC("Elatrell Featherlight"), name = "Elatrell Featherlight", title = "Rangers of Thendal Grove",
  bible = "bibles/zep_elatrell.md", role = "questgiver", tier = "quest",
  communities = { "zephras_isle" }, temper = { "brisk", "dry" }, values = { "practical", "dutiful" },
  notices = { "class", "kit" },

  impression = {
    first = "He thinks I'd make a fine ranger, if the other thing fails.",
    third = "{name} met Elatrell Featherlight, a dry-humored Ranger of Thendal Grove at war with the cirrusflies.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Gale's greetings, and welcome back! You're the only one who's ever made the pest problem feel smaller." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Pests everywhere, and now you again. What is it you want this time?" },
    { id = "g_default", text = "Pests, everywhere pests, riding every draught through the grove. Gale's greetings, and what can I do for you?" },
    { id = "g_infest", when = { questActive = TODO_QUEST("Infestation Investigation") }, text = "The cirrusflies are breeding at the eastern end of the grove. Don't let the swarm grow, and don't let them land on you." },
    { id = "g_queen", when = { questActive = TODO_QUEST("The Cirrusfly Queen") }, text = "Watch the big ones around the queen. The bigger they are, the meaner they get." },
    { id = "g_done", when = { questDone = TODO_QUEST("The Cirrusfly Queen") }, text = "The grove's quieter without that queen. One less problem to think about." },
    { id = "g_away", when = { away = 14 }, text = "Gone {away}, and the cirrusflies didn't miss you. I did, a little, though I'd not say so in front of the other rangers." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You've come a long way from bug duty. The rangers notice that sort of thing." },
    { id = "g_word_helped", when = { word = "helped" }, text = "Word is you've been helping around the village. Good; we've more work than rangers." },
  },

  notice = {
    { id = "n_guts", cat = "kit", when = { killed = { name = "Cirrusfly", min = 8 } },
      text = "Judging by the bug entrails all over you, that infestation was worse than I was told. Go and wash before Rorian sees you." },
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "A hunter, is it? Tai'ree, our hunter trainer, will be pleased, and so am I, since your sort actually enjoys this work." },
  },

  start = "hello",
  nodes = {
    ela_hal1 = {
      lines = {
        { id = "ela_hal1_1", text = "He taught every ranger in Thendal Grove worth the name, and a few who weren't. He's slow now and stiff in the knees, but he can still tell you which way a hive lies by the hum of the air, and I've never learned the trick of it." },
      },
      choices = {
        { text = "How did he teach you?", next = "ela_hal2" },
        { text = "I had something else on my mind, Elatrell.", next = "BACK" },
      },
    },
    ela_hal2 = {
      lines = {
        { id = "ela_hal2_1", text = "By sending me out alone with a waterskin and no map, and waiting at the edge of the grove until I came back. The first time I was gone two days, and he only said I'd taken the long way round, which I had." },
      },
      choices = {
        { text = "That's a hard way to learn.", next = "ela_hal3" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    ela_hal3 = {
      lines = {
        { id = "ela_hal3_1", text = "Hard, but nobody on this isle ever got lost twice after one of Halaan's walks. He's grateful for every ranger who comes back, and he says so stiffly, as if gratitude were a piece of armour that didn't fit him." },
      },
      choices = {
        { text = "Then I'll thank him for you. Something else.", next = "BACK" },
      },
    },
    ela_st1 = {
      lines = {
        { id = "ela_st1_1", text = "Yala Windwatcher keeps the stones, but I keep an eye on Yala, because the cultists who stirred up the sprites came out of those same trees. If the Al'Aketh want the grove, they'll go through the stones first." },
      },
      choices = {
        { text = "What would the cult want with the stones?", next = "ela_st2" },
        { text = "I've walked the stones. The air there hums.", next = "ela_st2", when = { race = "Skyborne" } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ela_st2 = {
      lines = {
        { id = "ela_st2_1", text = "Rorian could tell you better, but the stones were raised to listen to the winds, back when the winds still answered. The Al'Aketh think that if they shout loud enough into them, something will shout back, and I'd rather not find out what." },
      },
      choices = {
        { text = "Then the grove needs its rangers more than ever.", next = "BACK" },
        { text = "Back to other matters.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_agitators", when = { questDone = TODO_QUEST("Agitators") },
          text = "Yala told me what you found among the standing stones: cultists stirring the sprites up on purpose. It's one thing to fight cirrusflies and another to fight our own people, and I'm glad it was you who had to, and not her." },
        { id = "h_default", key = true, text = "Elatrell Featherlight, Rangers of Thendal Grove. One of our rangers reported cirrusflies in the grove, and if a swarm like that grows too large it stops being a nuisance and starts being dangerous." },
        { id = "h_infest", tags = { "news" }, when = { questRecent = { TODO_QUEST("Infestation Investigation"), days = 2 } },
          text = "Judging by the state of you, it's quite the infestation. Killing the workers won't be enough, I'm afraid; we'll have to go after the one making them." },
        { id = "h_queen", tags = { "news" }, when = { questRecent = { TODO_QUEST("The Cirrusfly Queen"), days = 2 } },
          text = "Excellent work. You'd make a fine ranger, if this whole adventurer business doesn't work out for you, and I don't say that to everyone." },
        { id = "h_ranger", when = { origin = "skyborne_thendal_ranger" },
          text = "Back from the paths, and still in one piece. Halaan Hawk-Eye says you were the only one of your year who could find a nest by smell." },
        { id = "h_outsider", when = { ["not"] = { race = "Skyborne" } },
          text = "A visitor from below, out among the bugs. You didn't come all this way for cirrusflies, I'd hope, but since you're here, I won't turn down help." },
      },
      again = {
        { id = "h_again", text = "The bugs won't wait, so be quick." },
        { id = "h_again2", text = "Quickly, then; the stones won't watch themselves." },
      },
      choices = {
        { text = "What are cirrusflies?", next = "flies" },
        { text = "Is something leading the swarm?", next = "queen" },
        { text = "The rangers must have their hands full out here.", next = "rangers" },
        { text = "I hunt for a living. Bugs included.", next = "xhunter", when = { class = "HUNTER" } },
        { text = "Halaan Hawk-Eye taught you, didn't he?", next = "ela_hal1" },
        { text = "You watch the standing stones as closely as the bugs.", next = "ela_st1" },
        { text = "Winds be with you, Elatrell.", next = "END" },
      },
    },
    flies = {
      lines = {
        { id = "f_default", text = "Insects, about the size of your hand, that drift on the wind and bite when they land. One or two are a nuisance, but a swarm can strip a grove bare, and they've been breeding at the eastern end." },
      },
      choices = {
        { text = "There seem to be far more of them now.", next = "flies_why" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    flies_why = {
      lines = {
        { id = "fw_default", text = "Rangers don't hear what Windshapers hear, so I'll not pretend to know. Every creature on this island has been strange lately, the vuldren and the ursera and now the bugs, and I'd guess it's all one trouble with many faces." },
      },
      choices = {
        { text = "Then we should find the cause.", next = "flies_cause" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    flies_cause = {
      big = true,
      lines = {
        { id = "fc_default", text = "That's for the elders and their orders to argue about. My work is keeping the village standing until they've finished arguing, which could be some time." },
      },
      choices = {
        { text = "The elders should act, not argue.", next = "BACK", reply = "They should, and I've said so more than once, quietly. Until they do, I'll keep my bow strung.", fx = { align = { order = -1 } } },
        { text = "Do your duty and trust the elders.", next = "BACK", reply = "Each day, and it's good to hear it called duty and not stubbornness. Winds guide you.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    queen = {
      lines = {
        { id = "q_default", text = "Deeper in the forest, near the hive, and surrounded by soldiers bigger and nastier than the workers. Put her down, and the swarm will dwindle on its own." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    rangers = {
      lines = {
        { id = "r_default", text = "We keep the beasts away from the village and the village away from the edges, and we watch for anything the elders ought to hear about. Halaan sees farthest, Myriaal jokes loudest, and I mostly deal with bugs." },
      },
      choices = {
        { text = "Bug work can't be anyone's favourite duty.", next = "rangers_mind" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    rangers_mind = {
      lines = {
        { id = "rm_default", text = "Someone has to, and I'm good at it. There's no glory in it, but a boy can play at the foot of the elder tree without being stung, and I'll take that over a song any day." },
      },
      choices = {
        { text = "That's a fine way to see it.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xhunter = {
      lines = {
        { id = "xh_default", text = "It's not the small ones you watch, it's the big ones, because the bigger they are, the meaner. Take what Tai'ree taught you out there and you'll do fine." },
      },
      choices = {
        { text = "I'll mind the big ones.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "Thendal born, ranger by trade, and bug-catcher by misfortune, which is not an heirloom anyone hopes to inherit." } },
    advice = { { id = "tp_ad", text = "Watch the big ones. It's good advice for bugs and better advice for people." } },
    the_elements = { { id = "tp_the_elements", text = "The winds used to keep the pests down, and now the cirrusflies breed unchecked. When the spirits come back, I hope they bring a swatter." } },
    highborne = { { id = "tp_highborne", text = "The High Order keeps telling me I'm Highborne, as if I'd misplaced it. I'm a ranger, and that's a perfectly good thing to be." } },
    elune = { { id = "tp_elune", text = "The rangers pray to the winds before a hunt and to nothing after. A few of the young ones have taken to the moon, and they shoot no straighter for it." } },
    _none = { { id = "tp_none", text = "Not my department. Ask Rorian, or Aetheen, if you've the nerve to interrupt an elder reading the winds." } },
  },
}

---------------------------------------------------------------------------
-- Valreaa Valewind, Rangers of Thendal Grove
---------------------------------------------------------------------------
P:NPC {
  key = "zep_valreaa", id = TODO_NPC("Valreaa Valewind"), name = "Valreaa Valewind", title = "Rangers of Thendal Grove",
  bible = "bibles/zep_valreaa.md", role = "questgiver", tier = "quest",
  communities = { "zephras_isle" }, temper = { "steady", "earnest" }, values = { "protective", "dutiful" },
  notices = { "class", "kin" },

  impression = {
    first = "She keeps wondering why it had to be done at all.",
    third = "{name} met Valreaa Valewind, a Ranger of Thendal Grove worried about the ursera growing bold.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Winds be with you, and welcome back! The Rangers are glad to see you, and I'm gladder than most." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "It's you. Keep clear of the southwest paths, and tell me what you need." },
    { id = "g_default", text = "Keep clear of the southwest paths if you can. The ursera are restless, and the winds carry our scent straight to their den." },
    { id = "g_active", when = { questActive = TODO_QUEST("Aggressive Encroachment") }, text = "Cull the scrawny ursera outside the den, and bring me their claws." },
    { id = "g_done", when = { questDone = TODO_QUEST("Aggressive Encroachment") }, text = "The Rangers of the Grove are in your debt, and I mean that as surely as I mean the winds be with you." },
    { id = "g_away", when = { away = 14 }, text = "Gone {away}, and the ursera haven't quieted, but I'm glad you're back." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You've grown into your weapons since you first stood here, and I'm glad to see it." },
    { id = "g_word_angered", when = { word = "angered" }, text = "Someone in the village is angry with you. It's a small grove on a small isle, and our people have carried enough old grudges across the ages already, so please mend it." },
  },

  notice = {
    { id = "n_druid", cat = "class", when = { class = "DRUID", form = { "bear" } },
      text = "Please don't wander toward the den looking like that. The ursera might take you for one of their own, or worse, for a rival." },
    { id = "n_young", cat = "kin", when = { race = "Skyborne", maxLevel = 4 },
      text = "You're barely older than the boy the ursera went for. Be careful out there, and come back with all your fingers." },
  },

  start = "hello",
  nodes = {
    w8_rng = {
      lines = { { id = "w8_rng_a", text = "Seven, counting me, and two of them are barely past their coming of age. We used to be twenty, before the young ones started leaving for the mainland and the old ones started being too old." } },
      choices = {
        { text = "Seven isn't many for a whole grove.", next = "w8_rng2" },
        { text = "Do you blame the ones who left?", next = "w8_rng2" },
        { text = "I'm a hunter. I'll walk a watch with you.", next = "w8_rng2_g", when = { class = "HUNTER" } },
        { text = "Let's speak of something else, Valreaa.", next = "BACK" },
      },
    },
    w8_rng2 = {
      lines = {
        { id = "w8_rng2_a", text = "It isn't, and we know every path because we have to. I don't blame anyone for going below the clouds, but I'd be lying if I said I didn't count the empty bunks some nights." },
      },
      choices = {
        { text = "The grove is well guarded, even so.", next = "BACK" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    w8_rng2_g = {
      lines = {
        { id = "w8_rng2_hu", when = { class = "HUNTER" }, text = "Then take the southwest path at dusk, where the ursera come closest, and keep your companion upwind. If you do, I'll count eight on the roster tonight, and that'll be the first time in a season." },
      },
      choices = {
        { text = "The grove is well guarded, even so.", next = "BACK" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    val_xy1 = {
      lines = {
        { id = "val_xy1_1", text = "Patient with beasts and impatient with rangers, which is the wrong way round for a man who lives in a village. He thinks we cull too quickly, and he's told me so in front of the whole grove, and I've told him he's welcome to stand between an ursera and a child." },
      },
      choices = {
        { text = "Has he ever done it?", next = "val_xy2" },
        { text = "Can we turn to something else, Valreaa?", next = "BACK" },
      },
    },
    val_xy2 = {
      lines = {
        { id = "val_xy2_1", text = "Once, and he came back with claw marks and the young bear calmed, so I've had to eat a few of my words. He can't do it every time, though, and I can't wait for him every time either." },
      },
      choices = {
        { text = "Then you both have a point.", next = "val_xy3" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    val_xy3 = {
      lines = {
        { id = "val_xy3_1", text = "We do, and that's what makes it so tiresome. We've agreed that he tries first if there's time, and I draw if there isn't, and neither of us is happy with it, which I suppose makes it fair." },
      },
      choices = {
        { text = "That sounds like a good bargain. Something else.", next = "BACK" },
      },
    },
    val_tree1 = {
      lines = {
        { id = "val_tree1_1", text = "Haal and Meeri, mostly, and half a dozen others who climb it whenever their parents aren't looking. They think the tree keeps them safe, and for now it does, because a ranger is always within a bowshot of it." },
      },
      choices = {
        { text = "Do they know how close the ursera came?", next = "val_tree2" },
        { text = "I climbed that tree as a child too.", next = "val_tree2", when = { race = "Skyborne" } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    val_tree2 = {
      lines = {
        { id = "val_tree2_1", text = "They know a little, and they've turned it into a game where one of them is the bear and the rest run screaming. I can't decide if that's healthy or not, but it does mean they all know which way to run." },
      },
      choices = {
        { text = "Better a game than a nightmare.", next = "BACK" },
        { text = "Back to other matters, ranger.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Valreaa Valewind, Rangers of Thendal Grove. The ursera den to the southwest is becoming a problem; just last week we had to kill a young one that came too close and went for a boy playing at the foot of the elder tree." },
        { id = "h_active", when = { questActive = TODO_QUEST("Aggressive Encroachment") },
          text = "The scrawniest of them are the hungriest, and the hungriest are the ones that come near the village. They're outside the den, not inside it, so don't go deeper than you must." },
        { id = "h_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("Aggressive Encroachment"), days = 2 } },
          text = "Well done. The Rangers of the Grove are in your debt, and the children can play by the tree again, at least for a while." },
        { id = "h_druid", when = { class = "DRUID" },
          text = "Druid, listen. Xyton, our druid trainer, would say the ursera are only doing what hunger tells them, and he's right, but hunger doesn't care whose child is in the way." },
      },
      again = {
        { id = "h_again", text = "Quickly, while the grove is quiet; the wind changes fast here." },
        { id = "h_again2", text = "I've a moment before my watch." },
      },
      choices = {
        { text = "What happened to the boy?", next = "boy" },
        { text = "The ursera have grown very bold.", next = "why" },
        { text = "Is killing them the only answer?", next = "kill" },
        { text = "Couldn't a druid calm the ursera?", next = "xdruid", when = { class = "DRUID" } },
        { text = "Xyton sounds a patient sort of druid.", next = "val_xy1" },
        { text = "Do the village children still play by the elder tree?", next = "val_tree1" },
        { text = "How many rangers guard Thendal Grove?", next = "w8_rng" },
        { text = "Winds be with you, Valreaa.", next = "END" },
      },
    },
    boy = {
      lines = {
        { id = "b_default", text = "He escaped with his life, by luck and by a ranger who was close enough to draw. He's back at play already, the way children are, but his mother hasn't let him out of her sight since." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    why = {
      lines = {
        { id = "w_default", text = "Hunger and desperation, I think, though I keep asking what changed to make them so hungry. They've grown far more aggressive of late, and beasts don't change their habits for no reason." },
      },
      choices = {
        { text = "Any guesses?", next = "why_guess" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    why_guess = {
      lines = {
        { id = "wg_default", text = "The island's getting smaller, a little at a time, as the edges fall away. Less land means less food, and the ursera don't know why, only that they're hungry and we live near the berries." },
      },
      choices = {
        { text = "Then the island itself is the problem.", next = "why_island" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    why_island = {
      big = true,
      lines = {
        { id = "wi_default", text = "That's the fear nobody likes to say aloud. The pylons hold us together, and they're fading, and whatever the orders argue about, the ursera are already feeling it." },
      },
      choices = {
        { text = "The orders should stop arguing and save the island.", next = "BACK", reply = "I couldn't agree more, though I'd not say it where Falorne can hear. The ursera won't wait for a vote.", fx = { align = { order = -1 } } },
        { text = "The elders will find a way. We hold the line meanwhile.", next = "BACK", reply = "Let's trust they will, and I'll hold my end of it. Elders think best on full stomachs, and I mean to keep them full.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    kill = {
      big = true,
      lines = {
        { id = "k_default", text = "For now it is, and I hate it. If we cull the hungriest, the rest may keep away, but I'd rather we fed them than buried them, if we had food enough for both." },
      },
      choices = {
        { text = "The village comes first. Cull them.", next = "BACK", reply = "I'll do what I must. I just don't have to like it.", fx = { align = { light = -1 } } },
        { text = "Then we should find them another way to live.", next = "BACK", reply = "If you find one, I'll be the first to try it. Until then, I'll do what keeps the children safe.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xdruid = {
      lines = {
        { id = "xd_default", text = "Maybe, if you can speak to a beast that's starving. Xyton tried, I think, and came back with claw marks and a very thoughtful look." },
      },
      choices = {
        { text = "I'll try, carefully.", next = "BACK", fx = { affinity = 1, trait = { brave = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I keep the southwest paths, and the children off them. That's my whole story, and on an isle that has lost so much, it's enough." } },
    advice = { { id = "tp_ad", text = "A hungry beast is more dangerous than an angry one. Remember that, wherever you go." } },
    the_elements = { { id = "tp_the_elements", text = "When the winds were with us, the beasts were calmer, I'm certain of it. The ursera came to the elder tree out of hunger, and I think the island is hungry too." } },
    elune = { { id = "tp_elune", text = "I've started speaking to the moon at night, after the ursera. I don't know whether I believe, but I need to speak to someone who won't tell me it was necessary." } },
    highborne = { { id = "tp_highborne", text = "The Highborne were said to command beasts with a word. I'd have traded my bow for a word that would have turned that ursera aside." } },
    _none = { { id = "tp_none", text = "I couldn't tell you. Ask Aetheen; she reads the grove's winds better than anyone on the Council." } },
  },
}

---------------------------------------------------------------------------
-- Dalia the Collector, who gathers windstones
---------------------------------------------------------------------------
P:NPC {
  key = "zep_dalia", id = TODO_NPC("Dalia the Collector"), name = "Dalia the Collector",
  bible = "bibles/zep_dalia.md", role = "questgiver", tier = "quest",
  communities = { "zephras_isle" }, temper = { "cheerful", "brisk" }, values = { "practical", "careful" },
  notices = { "craft", "arcane" },

  impression = {
    first = "Her cheer belongs to someone determined not to be frightened.",
    third = "{name} met Dalia the Collector, who gathers the precious windstones of Thendal Grove.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Winds be with you, and welcome back! You always seem to turn up with a pocket full of good fortune." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Hello again. If you've no windstones for me, I'm afraid I've no time, with the pylons as they are." },
    { id = "g_default", text = "Hello there, and winds be with you! Have you seen any blue crystals lying about?" },
    { id = "g_active", when = { questActive = TODO_QUEST("Harvesting Windstones") }, text = "The raw windstones are all over the grove; you can't miss them, they glow." },
    { id = "g_done", when = { questDone = TODO_QUEST("Harvesting Windstones") }, text = "Thank you again for those stones. Every one matters now, with the pylons failing and the isle's magic thinning year by year." },
    { id = "g_away", when = { away = 14 }, text = "Back after {away}? You didn't bring me any windstones, I suppose. No, I didn't think so." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You've grown since you went crystal-hunting for me. I hope you kept one of those manuals." },
    { id = "g_word_pleased", when = { word = "pleased" }, text = "People in the village speak well of you. I'd trade a windstone for that, very nearly." },
  },

  notice = {
    { id = "n_mine", cat = "craft", when = { profession = "Mining" },
      text = "A miner! Then you'll know how to get a stone out of the ground without cracking it, and half the young ones I send out still can't." },
    { id = "n_mage", cat = "arcane", when = { class = "MAGE" },
      text = "You're a student of the High Order, aren't you? Don't drain the stones to practice your spells, please; the mage Dorii's apprentices tried that once." },
  },

  start = "hello",
  nodes = {
    dal_find1 = {
      lines = {
        { id = "dal_find1_1", text = "You feel for them more than you see them, because a windstone makes the air around it go still for a moment, as if it were holding its breath. Once you know that stillness, you find them everywhere the elementals used to rest." },
      },
      choices = {
        { text = "Can anyone learn to feel it?", next = "dal_find2" },
        { text = "I have another question for you, Dalia.", next = "BACK" },
      },
    },
    dal_find2 = {
      lines = {
        { id = "dal_find2_1", text = "Most shen'dorei can, with a little patience, because we were born with the wind's magic in us. Outsiders find it harder, I think, though one of the Kirin Tor visitors managed it in a single afternoon and was terribly pleased with himself." },
      },
      choices = {
        { text = "I'll try it in the grove.", next = "dal_find3" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    dal_find3 = {
      lines = {
        { id = "dal_find3_1", text = "Do, and if you find one, sit beside it before you pick it up and listen. It's a small thing, but I think the stones like to be noticed before they're carried off, and the clusters come out cleaner for it." },
      },
      choices = {
        { text = "I'll remember that. Something else.", next = "BACK" },
      },
    },
    dal_main1 = {
      lines = {
        { id = "dal_main1_1", text = "Do you have anything like them where you come from, stones that hold a piece of the weather? I've heard the mainland is full of crystals and ores, but I've never met anyone who could tell me which ones are alive." },
      },
      choices = {
        { text = "There are elemental stones in many places.", next = "dal_main2" },
        { text = "I couldn't tell you, I'm afraid.", next = "dal_main2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    dal_main2 = {
      lines = {
        { id = "dal_main2_1", text = "Then the elementals must live on the mainland still, which is more than they do here. That's a comfort and a sorrow at once, because it means they could have stayed with us and chose not to." },
      },
      choices = {
        { text = "Perhaps they'll come back. Something else.", next = "BACK" },
      },
    },
    dal_buy1 = {
      lines = {
        { id = "dal_buy1_1", text = "Destin Thriceforged, who'd rather have stones than coin, and Othesia in Valanaar, who uses them for her dyes, and every apprentice of the High Order who thinks I won't notice when a few go missing. I count every one of them, and I always notice." },
      },
      choices = {
        { text = "Do the High Order pay fairly?", next = "dal_buy2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    dal_buy2 = {
      lines = {
        { id = "dal_buy2_1", text = "They pay in lectures, mostly, about how windstones are wasted on lamps and warmth. I tell them the elders want warm houses more than they want Highborne magic, and we part as unhappy as we met." },
      },
      choices = {
        { text = "I think the elders have the right of it.", next = "BACK" },
        { text = "Back to other matters, Dalia.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I'm Dalia, and they call me the Collector, because I collect windstones. They hold the raw, concentrated energy of the winds themselves, and since the wind elementals left us, they've become very precious indeed." },
        { id = "h_active", when = { questActive = TODO_QUEST("Harvesting Windstones") },
          text = "The raw windstones are blue crystals, scattered all around the grove, and each one holds a few clusters. Bring me as many as you can, and mind you don't crack them." },
        { id = "h_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("Harvesting Windstones"), days = 2 } },
          text = "Thank you very much for these. As elves we all have a deep bond with magic, and these stones grow more precious the more the anchor pylons fade. Windstones aren't the only thing worth harvesting, though, and that's what the manual is for." },
        { id = "h_outsider", when = { ["not"] = { race = "Skyborne" } },
          text = "You're from the mainland? Then perhaps you have stones like these where you come from. I'd dearly like to know." },
      },
      again = {
        { id = "h_again", text = "I'm counting, but I can count and talk." },
        { id = "h_again2", text = "The stones will keep. What else would you know?" },
      },
      choices = {
        { text = "What exactly is a windstone?", next = "stones" },
        { text = "The island's magic seems to be fading.", next = "fading" },
        { text = "What happens to the stones you collect?", next = "use" },
        { text = "I'd like to study a windstone's magic.", next = "xmage", when = { class = "MAGE" } },
        { text = "I carried windstones between Valanaar and Shen'dramar, Dalia. Quietly.", next = "xorig_runner", when = { origin = "skyborne_windstone_runner" } },
        { text = "How do you find the stones in the grove?", next = "dal_find1" },
        { text = "Would you like to hear about stones from the mainland?", next = "dal_main1", when = { ["not"] = { race = "Skyborne" } } },
        { text = "Who else in Thendal wants your windstones?", next = "dal_buy1" },
        { text = "Winds guide you, Dalia.", next = "END" },
      },
    },
    xorig_runner = {
      big = true,
      lines = {
        { id = "xru_default", text = "Quietly, you say, which means past the Council's counters, which means some of the stones I've been counting all season might have gone through your hands first! Oh, don't look like that; I'm not cross, only curious. Where did they all end up?" },
      },
      choices = {
        { text = "With people who needed them more than the Council did.", next = "BACK", reply = "Oh, how lovely, and how terribly irregular! I won't tell a soul, but I'll be adjusting my ledgers all evening.", fx = { align = { order = -1 } } },
        { text = "Somewhere they shouldn't. I'd like to put that right.", next = "BACK", reply = "You'd put it right? Then I'll help you, if I can, because a stone in the wrong hands is a stone that might not come home.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    stones = {
      lines = {
        { id = "s_default", text = "A piece of the wind made solid, more or less, left behind where the elementals used to gather. They're not without their limits, but they're a reliable source of power, and nothing else on Zephras is reliable any more." },
      },
      choices = {
        { text = "Surely they'll run out one day.", next = "stones_out", fx = { learn = { "windstones" } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    stones_out = {
      lines = {
        { id = "so_default", text = "Not this year, nor next. But no new ones have formed since the elementals left, as far as anyone can tell, so every stone we use is one fewer for our grandchildren." },
      },
      choices = {
        { text = "Then they should be rationed.", next = "stones_ration" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    stones_ration = {
      big = true,
      lines = {
        { id = "sr_default", text = "The elders hear that from me every week, and they keep telling me the village needs them now. They're both right, which is the worst kind of argument." },
      },
      choices = {
        { text = "Save them for the future. The village will manage.", next = "BACK", reply = "Maybe they'll listen to you, because they won't listen to me.", fx = { align = { order = 1 } } },
        { text = "The living need them now. Use them.", next = "BACK", reply = "That's the elders' answer, and I can't fault it with children going cold. I'll keep counting either way.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    fading = {
      lines = {
        { id = "f_default", text = "The wind elementals who lived here with us vanished a number of years ago, and the magic that keeps the island aloft has been fading ever since. The great anchor pylons still hold, but they hold a little less each season." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    use = {
      lines = {
        { id = "u_default", text = "Some go to the village, for light and warmth and the little workings that keep Thendal comfortable. The rest I keep, carefully, for whatever comes next, because something always does." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xmage = {
      lines = {
        { id = "xm_default", text = "You may look at one, but please don't drain it to see what happens. The High Order's apprentices are always curious, and curiosity has cost me three good stones this season." },
      },
      choices = {
        { text = "I'll only look, Dalia.", next = "BACK", fx = { affinity = 1, trait = { cautious = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I collect windstones. Before that I collected other things, but nothing that mattered as much." } },
    advice = { { id = "tp_ad", text = "Learn to gather from the land, whatever you gather. The island won't always provide as it once did." } },
    windstones = { { id = "tp_ws", text = "The winds' own energy, made solid. I could talk about them all day, and some days I do." } },
    the_elements = { { id = "tp_the_elements", text = "The windstones are what the winds left behind, and I count every one, because nobody's seen a new one form since the spirits went quiet. As far as anyone can tell, that is." } },
    highborne = { { id = "tp_highborne", text = "The High Order's apprentices drain a windstone a week practicing Highborne spells, and I've told the elders so. They don't count, so I count for them." } },
    elune = { { id = "tp_elune", text = "The moon doesn't make windstones, so I've no professional interest in her. Personally, I think she's lovely." } },
    _none = { { id = "tp_none", text = "That's not a thing I collect, I'm afraid, and my shelves are full of the things I do collect. Ask Rorian." } },
  },
}
