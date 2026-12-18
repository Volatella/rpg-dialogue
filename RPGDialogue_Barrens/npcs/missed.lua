-- Barrens folk the roster scan found missing, part one: Camp Taurajo's Gahroot (butcher), Kelsuwa (stable
-- master) and Sanuye Runetotem (leather armor); Brine (Call of Water) in the southern hills; Takar the Seer
-- (the Alliance warlocks' seer, camped east of Taurajo); Vrang Wildgore (smith and trapper north-west of
-- Dreadmist Peak); Lanti'gah at Regthar's bunker; Jorb, Lizzarik's ogre; and Pilot Wizzlecrank of the
-- Sludge Fen shredder. Voices: bibles/missed.md
local P = RPGDialogueAPI:Pack("rpgd.barrens")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Brine: orc shaman alone in the southern Barrens hills; Call of Water.
P:NPC {
  key = "brine", id = TODO_NPC("Brine"), name = "Brine", gender = "female",
  bible = "bibles/missed.md", role = "questgiver", tier = "quest",
  communities = { "taurajo" }, temper = { "still", "searching" }, values = { "water", "hope" },
  notices = { "class" },
  impression = {
    first = "Brine is an orc shaman who lives by herself on a hill in the south of the Barrens, with quilboar country all around her. She studies water in a land that has almost none, and she asks every visitor why they have come before she tells them anything.",
    third = "{name} met Brine, an orc shaman of the southern Barrens who guides young shaman toward the spirit of water.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You climbed my hill again, {class}, and you did it gladly, I think. Sit, and let the water's lessons settle in you a while longer." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You've climbed my hill again. Speak truly and speak quickly, because I've not forgotten how you spoke the last time." },
    { id = "g_default", text = "You climbed a long way to find one orc on a hill, {class}. Tell me why, and tell it truly, because I'll know if you don't." },
    { id = "g_shaman", when = { class = "SHAMAN" }, text = "A shaman on my hill, and thirsty for more than drink. Islen sends them to me when they're ready, so we'll see whether she judged you well." },
    { id = "g_back", when = { metBefore = true }, text = "You've come back up the hill. The water said you would, though it doesn't always say when." },
  },
  notice = {
    { id = "n_troll", cat = "class", when = { race = "Troll" },
      text = "A Darkspear, born with the sea on every side. You'll find it strange that I look for water here, and some days so do I." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_call", when = { questActive = TODO_QUEST("Call of Water") },
          text = "Islen Waterseer sent you from her shore, so you already know that water gives life back and that fouled water takes it. What you don't know yet is how far you'll walk to learn the rest." },
        { id = "h_default", text = "I am Brine. I came to the driest place I could find to learn about water, because you only understand a thing properly when you've had to go without it." },
      },
      again = {
        { id = "h_again", text = "What more did you carry up the hill with you?" },
        { id = "h_again2", text = "I've nothing but time and a little water." },
      },
      choices = {
        { text = "How do you study water where there is none?", next = "dry" },
        { text = "Aren't you afraid, alone among the quilboar?", next = "alone" },
        { text = "What gives you hope out here?", next = "hope" },
        { text = "What must I do to hear the water?", next = "task", when = { class = "SHAMAN" } },
        { text = "How do you live up here, with no water to hand?", next = "live" },
        { text = "Islen Waterseer sends you her shaman. You know her well?", next = "islen" },
        { text = "Kranal Fiss says the Horde needs burners, not menders.", next = "w5_kranal" },
        { text = "I'll go back down the hill.", next = "END" },
      },
    },
    w5_kranal = {
      lines = { { id = "w5_kranal_l", text = "He would. Kranal is all hunger, and fire feeds hunger. He thinks I sit on this hill doing nothing because there is no water to command. He forgets that after every one of his burnings, someone has to wash the wounds." } },
      choices = {
        { text = "Who is right, you or Kranal?", next = "w5_kranal2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w5_kranal2 = {
      lines = { { id = "w5_kranal2_l", text = "Both of us, which neither of us will ever say to the other. The Horde lives in a land that wants to kill it. It needs fire to hold the walls and water to keep the people behind them alive. I only wish more young shaman chose the slower lesson." } },
      choices = {
        { text = "The Horde needs its healers more than its fire.", next = "BACK", reply = "Say that in Orgrimmar and they will laugh, until the day they need me.", fx = { align = { light = 1 } } },
        { text = "Fire wins wars. Healers only tidy up afterward.", next = "BACK", reply = "Go to Kranal, and when the fire is done with you, come back up my hill.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    dry = {
      lines = { { id = "d_default", text = "There is some, and that's the lesson. The oases north of here are green in the middle of dust, and every beast in the Barrens knows the way to them, so tell me which is stronger, the dust or the water.", fx = { learn = { "oases" } } } },
      choices = {
        { text = "The water, since everything walks to it.", next = "dry2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    dry2 = {
      lines = { { id = "d2_default", text = "Good, and you answered without stopping to think, which is how I know you believe it. Fire and earth announce themselves, {class}, but water wins by being needed, and that's a quieter sort of power than most orcs are taught to respect." } },
      choices = {
        { text = "Is that why so few orcs follow it?", next = "dry3" },
        { text = "Let's speak of something else, Brine.", next = "BACK" },
      },
    },
    dry3 = {
      lines = { { id = "d3_default", text = "Our people chose fire once, the worst sort, and it burned us hollow. I think the Horde needs shaman who know how to mend more than it needs ones who know how to scorch, though I wouldn't say so in front of Kranal Fiss." } },
      choices = { { text = "I won't repeat it to him. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    alone = {
      lines = { { id = "a_default", text = "The Bristlebacks know I'm here, and they leave me be, for the most part. A quilboar respects a shaman even when it's the wrong sort of shaman, and I've made it plain that this hill would be costly to take.", fx = { learn = { "quilboar" } } } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    hope = {
      lines = { { id = "ho_default", text = "When I was small, someone told me that even in the worst pain there is a sliver of hope, some small thing a person can rally to. I've come to think that for our people the small thing was water, the first clean drink after the camps." } },
      choices = { { text = "That's worth climbing a hill for. Something else.", next = "BACK" } },
    },
    task = {
      lines = { { id = "t_default", text = "I need water carried from three places that are a long way apart. The first is the old well below this hill, and after that the spirits will send you north to Ashenvale and then across the sea to Tarren Mill." } },
      choices = {
        { text = "Why those three, and not any water?", next = "task2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    task2 = {
      lines = { { id = "t2_default", text = "Don't spill any on the road, mind. Each one has kept itself pure with ruin all around it, and you need to taste what that's like before Islen sends you to water that hasn't. Bring all three back to her." } },
      choices = { { text = "I'll carry them carefully. Something else.", next = "BACK" } },
    },
    live = {
      lines = { { id = "lv_default", text = "Carefully. I catch the rain in skins when it comes, I drink from the old well below when it doesn't, and I eat what the plainstriders don't. A shaman who wants to learn water should learn first how little of it a body truly needs." } },
      choices = {
        { text = "That sounds like penance more than study.", next = "BACK", reply = "Call it penance if you like. Up here, every mouthful of water is mine, and that's no punishment." },
        { text = "And when the well runs dry?", next = "live2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    live2 = {
      lines = { { id = "lv2_default", text = "It hasn't in all my years here, and I don't think it will, because something below keeps it filled. Call it penance if you like. I spent my youth in the camps drinking whatever the humans poured, and up here, every mouthful is mine." } },
      choices = { { text = "Every mouthful yours. Something else.", next = "BACK" } },
    },
    islen = {
      lines = { { id = "il_default", text = "Well enough to argue with. She sits by the sea and listens, and I sit on a dry hill and wait, and we both think we've found the truer path. She's tauren, so she's patient with me, and I'm orc, so I'm not patient with anyone." } },
      choices = {
        { text = "Which of you is right?", next = "islen2" },
        { text = "Patience is a kind of water too.", next = "BACK", reply = "A good thought, and Islen would say the same. Hold onto it, and the dust will teach you the rest." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    islen2 = {
      lines = { { id = "il2_default", text = "Both of us, which is why the spirits send the young ones from her shore to my hill and back again. The sea shows you how much water there is, and the dust shows you what it's worth, and you need to know both before the totem means anything." } },
      choices = {
        { text = "I'm a shaman. I'll carry both lessons, Brine.", next = "BACK", reply = "Then carry them carefully, {class}, and don't spill either one.", when = { class = "SHAMAN" } },
        { text = "Let me ask you about something else, then.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I left Orgrimmar to learn the one element nobody there had time for. That's all there is to tell, and the rest is water." } },
    oases = { { id = "tp_oa", text = "The oases are the Barrens' heart, and something has been troubling them lately. The water tastes of it." } },
    quilboar = { { id = "tp_qb", text = "They pray to their own spirits in the thorns below me. I don't love them, but I'd be lying if I said they had no faith." } },
    _none = { { id = "tp_none", text = "The water hasn't told me anything of that, {class}, and I don't hear much else up here." } },
  },
}

-- Takar the Seer: human seer camped east of Camp Taurajo; Alliance warlocks' succubus quest.
P:NPC {
  key = "takar", id = TODO_NPC("Takar the Seer"), name = "Takar the Seer", gender = "male",
  bible = "bibles/missed.md", role = "questgiver", tier = "quest",
  communities = {}, temper = { "serene", "odd" }, values = { "sight", "solitude" },
  notices = { "class" },
  impression = {
    first = "Takar the Seer is a human who keeps a small camp alone in the grass east of Camp Taurajo, a long way from any Alliance wall. He speaks to visitors as though he had already had the conversation once, and is being polite about hearing it again.",
    third = "{name} met Takar the Seer, a human hermit in the southern Barrens who looks through time for those who ask.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, you've come, just as I'd hoped. I saw you on the road a little while ago and put an extra cup out for you." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You've come back, {class}, though I saw this conversation coming and didn't much care for how it ends. Ask what you came to ask." },
    { id = "g_default", text = "There you are, {class}. I put the kettle on a little early, I'm afraid, but you've made good time across the grass." },
    { id = "g_lock", when = { class = "WARLOCK", faction = "Alliance" }, text = "Was the crossing hard, warlock? You've come a long way from the cellar under the Slaughtered Lamb, and I know who sent you and what you're after." },
    { id = "g_horde", when = { faction = "Horde" }, text = "You may stand by the fire, but I'll ask you to keep your hands where I can see them. I've watched what your people do to lone travellers, and I'd rather not watch it twice." },
    { id = "g_back", when = { metBefore = true }, text = "Here you are, just as the smoke foretold. Do sit down, since the hyenas rarely trouble this fire." },
  },
  notice = {
    { id = "n_nelf", cat = "class", when = { race = "NightElf" },
      text = "One of the kaldorei, out here in the open sun. I've looked at a great deal of your people's past, and I hope you'll forgive the intrusion." },
    { id = "n_succ", cat = "class", when = { class = "WARLOCK", pet = { family = "Succubus" } },
      text = "So you bound her after all, and she's watching me as if I were a door she hasn't found the key to yet. Keep her on your side of the fire, if you would." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_devourer", when = { questActive = TODO_QUEST("Devourer of Souls") },
          text = "Gakin was wise to send you to me, and don't fear, because I can help. You need a symbol of love to tempt the creature you mean to bind, and I've looked across the world for one on your behalf." },
        { id = "h_heartswood", tags = { "news" }, when = { questActive = TODO_QUEST("Heartswood") },
          text = "You haven't been to Ordil'Aran yet, I can see it on your boots. The heartswood is waiting where the two lovers fell, in the north-west of Ashenvale, and it has been waiting a good deal longer than you have." },
        { id = "h_love", tags = { "news" }, when = { questActive = TODO_QUEST("What Is Love?") },
          text = "You have the heartswood, and it's warm in your pack, isn't it? It will stay warm for a long while yet, and that is the very thing the demon will want from it." },
        { id = "h_bound", when = { class = "WARLOCK", pet = { family = "Succubus" } },
          text = "I watched you bind her a dozen times before you ever came to me, and in most of those you kept your head. I'm glad to see this was one of them." },
        { id = "h_horde", when = { faction = "Horde" },
          text = "I am Takar, and I am no use to the Horde, I'm afraid. The water shows me more of your people's past than I'd like, so say what you came to say and I'll answer what I can." },
        { id = "h_default", text = "I am Takar, and people call me a seer, which is near enough. I look over the world and back through the mists of its years, and now and then somebody crosses an ocean to ask me what I saw." },
      },
      again = {
        { id = "h_again", text = "Yes, I thought you'd ask something more. Go on, the kettle's barely warm." },
        { id = "h_again2", text = "Try me, {class}, and I'll do my best to look surprised at the question." },
        { id = "h_again3", when = { class = "WARLOCK" }, text = "There's more you want to know about her, I expect. Every one of Gakin's students asks the same three things, though not always in the same order." },
      },
      choices = {
        { text = "A seer, living out here among the Horde?", next = "why" },
        { text = "What do you see when you look?", next = "see" },
        { text = "The tauren camp is close. Do they trouble you?", next = "tauren" },
        { text = "Where is this symbol of love?", next = "heart", when = { questActive = TODO_QUEST("Devourer of Souls") } },
        { text = "What do you know of my craft, Seer? Speak plainly.", next = "craft", when = { class = "WARLOCK" } },
        { text = "What has love to do with binding a demon?", next = "love", when = { class = "WARLOCK" } },
        { text = "My voidwalker won't come near your fire.", next = "void", when = { class = "WARLOCK", pet = { family = "Voidwalker" } } },
        { text = "You help warlocks call up demons, seer?", next = "light", when = { class = { "PALADIN", "PRIEST" } } },
        { text = "You're a long way from your own people, human.", next = "horde", when = { faction = "Horde" } },
        { text = "I'll leave you to your fire.", next = "END" },
      },
    },
    why = {
      lines = { { id = "w_default", text = "Stormwind nearly drove me mad. Every stone showed me its whole history each time I crossed the street; a city is terribly loud to a man with my sort of ears. Here there is only grass, and grass remembers very little and says less." } },
      choices = {
        { text = "Don't your friends want you back?", next = "why2" },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    why2 = {
      lines = { { id = "w2_default", text = "Gakin writes now and then to say I ought to come back to civilisation, as he puts it. I always mean to answer, and then I look ahead and see that I didn't, so I save myself the ink." } },
      choices = {
        { text = "That's one way to keep up a friendship.", next = "BACK", fx = { affinity = 1 } },
        { text = "You could still surprise yourself and write.", next = "BACK", reply = "I could, and once or twice I've seen myself do it. He never writes back about those letters, which tells me something about my handwriting." },
      },
    },
    see = {
      lines = { { id = "s_default", text = "Whatever I turn toward, though the old things are clearest, because they've stopped moving. I've watched the War of the Ancients more times than I'd like, and it doesn't get any easier to see how it ends for most of them." } },
      choices = {
        { text = "And the future?", next = "see2" },
        { text = "Back to the matter at hand, then.", next = "BACK" },
      },
    },
    see2 = {
      lines = { { id = "s2_default", text = "The future is mist with shapes in it, and I've learned not to describe the shapes. A man who is told what's coming walks straight into it trying to get out of the way, and I've enough on my conscience already." } },
      choices = {
        { text = "You must have seen something of mine.", next = "see3" },
        { text = "Then I won't ask. Something else, Takar.", next = "BACK" },
      },
    },
    see3 = {
      lines = {
        { id = "s3_default", text = "I saw you arrive, and I saw you leave again on your own feet, which is more than I see for many who come this way. You'll have to be content with that, {class}, and so will I." },
        { id = "s3_lock", when = { class = "WARLOCK" }, text = "I saw you leave on your own feet, and something walking a step behind you that wasn't there when you came. You'll have to be content with that, warlock, because I've said more than I meant to already." },
      },
      choices = { { text = "On my own feet will do. What else is there?", next = "BACK" } },
    },
    tauren = {
      lines = { { id = "t_default", text = "They come to the edge of the firelight, look at me for a while, and go away again. I think they've decided a lone old man talking to the air is more likely holy than dangerous, and I've done nothing to correct them." } },
      choices = {
        { text = "Are you holy, or dangerous?", next = "tauren2" },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    tauren2 = {
      lines = { { id = "t2_default", text = "Neither, I'm afraid, only old and a little tired of looking. Their seers on the mesa at Thunder Bluff would understand me better than mine ever did, but I've never quite worked up the courage to walk there." } },
      choices = { { text = "Perhaps one day you'll see yourself go.", next = "BACK", fx = { affinity = 1 } } },
    },
    heart = {
      narr = "He tips the kettle and watches the steam as if it were writing something.",
      lines = { { id = "h2_default", text = "Long ago two elven lovers fought the Legion side by side, and they died within a breath of each other on the same ground. A tree grew where they fell, which the elves call the heartswood, and you'll find it in the ruins of Ordil'Aran in the north-west of Ashenvale." } },
      choices = {
        { text = "It seems a poor use for such a thing.", next = "heart2" },
        { text = "Ashenvale's a long walk. What guards the ruins?", next = "heart3" },
        { text = "I'll find it. Let me ask something else first.", next = "BACK" },
      },
    },
    heart2 = {
      big = true,
      lines = { { id = "h3_default", text = "I'm glad that it troubles you, because a warlock it didn't trouble is one I'd not have helped. The demon you're after feeds on exactly this, so see that you remain the one holding the bait." } },
      choices = {
        { text = "The lovers are long dead. Their tree can serve the living.", next = "BACK", reply = "That's very nearly what Gakin said, and he's lived a long while on that sort of sense. I only hope the tree sees it the same way.", fx = { align = { light = -1 } } },
        { text = "I'll take only what I need, and leave the rest of the tree.", next = "BACK", reply = "Few come back from Ordil'Aran better than they went, but that's how you'll do it. I've watched worse students take an axe to the whole trunk.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "I'll remember who holds the bait. Something else.", next = "BACK" },
      },
    },
    heart3 = {
      lines = { { id = "h4_default", text = "Nothing that loves you, I'm afraid, because the Legion left more than a tree behind in that part of the forest. Go carefully among the stones, and if the night elves ask your business, tell them the truth, since they'll know if you don't." } },
      choices = { { text = "The truth, then. What else should I know?", next = "BACK" } },
    },
    love = {
      lines = {
        { id = "lv_default", text = "Everything, which is why it works. A succubus doesn't want your blood or your soul to begin with; she wants to be wanted, and she'll take whatever you give her and call it her due." },
        { id = "lv_low", when = { class = "WARLOCK", maxLevel = 17 }, text = "Everything, though you'll not need to know it for a little while yet. A succubus wants to be wanted, and Gakin won't send you to me until he thinks you can be wanted and still say no." },
      },
      choices = {
        { text = "So the heartswood is a lure.", next = "love2" },
        { text = "I've no plans to be tempted by a demon.", next = "love2", fx = { trait = { proud = 1 } } },
        { text = "Back to the lessons, then.", next = "BACK" },
      },
    },
    love2 = {
      lines = { { id = "lv2_default", text = "It's a lure, and it's also a mirror, because she'll show you what you most want to see in it. I've watched a hundred students bind her, and the ones who fail aren't the weak ones, they're the lonely ones." } },
      choices = {
        { text = "And which am I, Takar?", next = "love3" },
        { text = "I'll keep that in mind. Something else.", next = "BACK" },
      },
    },
    love3 = {
      big = true,
      lines = {
        { id = "lv3_default", text = "That's for you to say, not me, and I'd rather you said it to me here than to her later. So tell me, what do you think you'll do when she asks for something you'd like to give?" },
        { id = "lv3_human", when = { race = "Human" }, text = "You're from Stormwind, and you've likely left someone there who doesn't write either. Tell me, what will you do when she wears that someone's face and asks you nicely?" },
      },
      choices = {
        { text = "Refuse her, every time, and make her hate me for it.", next = "BACK", reply = "Good, though she'll hate you either way, and it's better to be hated for the right reason. Gakin will be pleased, and you may tell him I said so.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Give her a little, so she works harder for more.", next = "BACK", reply = "Some do it that way, and a few even last. I've seen how it ends for the rest, though, so forgive me if I don't wish you luck with it.", fx = { align = { order = -1 } } },
        { text = "I don't know yet. That's honest, at least.", next = "BACK", reply = "It's honest, and it's the best answer I've heard this year. Keep not knowing a while longer, and keep looking hard at her.", fx = { trait = { cautious = 1 } } },
      },
    },
    craft = {
      lines = { { id = "c_default", text = "Enough to know that those who practise it rarely grow old, and that Gakin has managed to, which is why I trust his students more than most. He teaches them to be afraid at the proper moments." } },
      choices = {
        { text = "You've seen warlocks in the past, too.", next = "craft2" },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    craft2 = {
      lines = {
        { id = "c2_default", text = "I've seen Gul'dan in the water more than once, bent over his books while the orc clans burned for him, and I'd rather not see him again. Your art is the same art, and the only difference I can find is what each of you is willing to burn." },
        { id = "c2_orc", when = { race = "Orc" }, text = "I've seen Gul'dan in the water more than once, bent over his books while your clans burned for him, and I'd rather not see him again. I won't pretend to know what it's like to carry that blood, {class}, but I've seen what it cost." },
      },
      choices = {
        { text = "I'll burn nothing that isn't mine to burn.", next = "BACK", fx = { affinity = 1 } },
        { text = "Gul'dan was a fool. I'm not.", next = "BACK", reply = "He thought the same of the warlocks before him, I'm sorry to say. I've watched him think it.", fx = { trait = { proud = 1 } } },
      },
    },
    void = {
      lines = { { id = "vd_default", text = "No, it won't, because it can feel me looking at where it came from, and nothing out of the Void likes to be looked at. Give it a moment and it will drift back to you, sulking in the way they do." } },
      choices = { { text = "It sulks often enough. What else is there?", next = "BACK", fx = { trait = { witty = 1 } } } },
    },
    light = {
      big = true,
      lines = { { id = "li_default", text = "I help Gakin's students go about it carefully, which isn't quite the same thing. They'd do it anyway, you understand, and a warlock who knows what he's reaching for comes home more often than one who guesses." } },
      choices = {
        { text = "Then you're as guilty as they are.", next = "BACK", reply = "Perhaps I am, and I've seen the reckoning for it more than once, though I'll not tell you how it goes. I find I can live with it, which may be the worst thing about me.", fx = { align = { light = 1 } } },
        { text = "Better a careful warlock than a reckless one.", next = "BACK", reply = "That's my whole defence, and I'm relieved to hear it from someone with the Light on them. I'll sleep a little easier tonight.", fx = { affinity = 1, align = { light = -1 } } },
        { text = "I have another question for you, seer.", next = "BACK" },
      },
    },
    horde = {
      lines = { { id = "ho_default", text = "I am, and I chose to be, so there's no need to remind me. Your braves haven't harmed me yet, and I haven't given them a reason, and I'd like us both to go on that way." } },
      choices = {
        { text = "No one here will harm you, old man.", next = "BACK", fx = { affinity = 1 } },
        { text = "Then I'll leave you to your fire.", next = "END" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I was a man of Stormwind once, and I left when the seeing grew too loud. I'd rather not say more, and I know already that you won't press me." } },
    burning_legion = { { id = "tp_legion", text = "I've watched it come to this world in the water, once at the Well of Eternity and once at Hyjal, and either time was more than enough. Ask Gakin about it, since he looks at it from much closer than I'd care to." } },
    _none = { { id = "tp_none", text = "I haven't looked that way, {class}, and I'd rather not guess. Guessing is how seers get a bad name." } },
  },
}

-- Vrang Wildgore: weaponsmith, armorcrafter and trapper camped north-west of Dreadmist Peak; a bad leg.
P:NPC {
  key = "vrang", id = TODO_NPC("Vrang Wildgore"), name = "Vrang Wildgore", title = "Weaponsmith & Armorcrafter", gender = "male",
  bible = "bibles/missed.md", role = "questgiver", tier = "quest",
  communities = {}, temper = { "proud", "sore" }, values = { "self_reliance", "word" },
  notices = { "soldier" },
  impression = {
    first = "Vrang Wildgore keeps a camp north-west of Dreadmist Peak, where he sells arms and armor and sets his own traps for supper. His leg is bound and stiff, and it clearly galls him to ask anyone for anything.",
    third = "{name} met Vrang Wildgore, a smith and trapper camped north-west of Dreadmist Peak, laid up with a wounded leg.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You've come back, {class}, and I'm glad of it; there's few enough who'll bother with a lame old smith out here by the peak." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Look over the steel if you must, but I've nothing to say to you beyond the price of it." },
    { id = "g_default", text = "Hail, {class}. I'd stand to greet you properly, but this cursed leg has other ideas today." },
    { id = "g_war", when = { class = "WARRIOR" }, text = "Now there's a sword arm that looks as if it's been used. I may have steel worth your coin, and I may have work for you as well." },
    { id = "g_back", when = { metBefore = true }, text = "Come to stare again? The leg is no better, since I can see you looking at it." },
  },
  notice = {
    { id = "n_hunter", cat = "soldier", when = { class = "HUNTER" },
      text = "You've the look of one who knows a snare from a deadfall, I'd wager. My traps are strewn all over the valley below, so mind you don't step in them." },
  },
  start = "hello",
  nodes = {
    x4_scouts = {
      lines = {
        { id = "x4_scouts_1", text = "That the cult on Dreadmist Peak lights more fires every week, and that the Kolkar have started watching the peak too, which worries me more. When two enemies start watching the same thing, a third one usually comes out of it." },
      },
      choices = {
        { text = "What do the Kolkar want with the peak?", next = "x4_scouts2" },
        { text = "You hear more than you let on.", next = "BACK", reply = "A scout who talks is a scout who's guessing. I listen, and I keep my guesses to myself." },
        { text = "I'll keep clear of the peak. Something else.", next = "BACK" },
      },
    },
    x4_scouts2 = {
      lines = {
        { id = "x4_scouts2_1", text = "Nobody knows, and that's what worries me. Ak'Zeloth thinks the Blade may be buying them off, and Thun'grim thinks the Kolkar just want to burn the cultists out before the cultists burn them." },
      },
      choices = {
        { text = "Let them fight each other.", next = "BACK", reply = "The grunts at Far Watch say the same. I hope they're right." },
        { text = "Someone should warn the Crossroads.", next = "BACK", reply = "Someone has. Thork has too few grunts to do anything about it." },
      },
    },
    x4_lion = {
      lines = {
        { id = "x4_lion_1", text = "Of course I will, when I can walk without leaning on a stick. That patriarch owes me a hide, and his mate owes me a leg, and I've never yet let a debt go unpaid." },
      },
      choices = {
        { text = "Is it pride, or the hide?", next = "x4_lion2" },
        { text = "I'm a hunter. I could help you track him.", when = { class = "HUNTER" }, next = "x4_lion2" },
        { text = "Maybe let that one go. Something else.", next = "BACK" },
      },
    },
    x4_lion2 = {
      lines = {
        { id = "x4_lion2_1", text = "A little of both, if I'm honest. A hunter who leaves a beast that bested him goes out every morning a little less sure of himself, and in the Barrens that will kill you faster than any lion. Some say I should let it lie." },
      },
      choices = {
        { text = "Finish it. A debt left unpaid gnaws at you.", next = "BACK", reply = "That's how I see it. The lion would think the same, if lions thought.", fx = { align = { honor = 1 } } },
        { text = "Let it go. Pride isn't worth another leg.", next = "BACK", reply = "Maybe. My leg agrees with you. My pride doesn't.", fx = { align = { honor = -1 } } },
        { text = "That's your choice to make.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_tanner_done", when = { questDone = TODO_QUEST("The Hermit Tanner") },
          text = "The hides reached the ridge, so I've kept my word for another season, and I owe that to you. It doesn't sit easily with me, {class}, but I'll say it plainly all the same." },
        { id = "h_hides", when = { questActive = TODO_QUEST("Bruised Pride and Lion Hides") },
          text = "How goes the hunt? The matriarchs and patriarchs carry the best hides, and I need six of them without a spear hole through the middle." },
        { id = "h_default", text = "I'm Vrang Wildgore. I forge what I sell, I trap what I eat, and I've never owed anyone a thing, until a savannah lion opened my leg and made a liar of me." },
      },
      again = {
        { id = "h_again", text = "Sit, if you're staying, so I needn't look up." },
        { id = "h_again2", text = "Nowhere to run off to, as you can see, so put your questions, {class}." },
      },
      choices = {
        { text = "What happened to your leg?", next = "leg" },
        { text = "Why camp out here, away from the Crossroads?", next = "camp" },
        { text = "Who are the lion hides for?", next = "tanner" },
        { text = "What steel would you put in a warrior's hand?", next = "steel", when = { class = "WARRIOR" } },
        { text = "Who buys arms out here, so far from any town?", next = "w5_buyers" },
        { text = "What do the Far Watch scouts tell you when they come?", next = "x4_scouts" },
        { text = "Will you hunt that lion again, once the leg heals?", next = "x4_lion" },
        { text = "Rest that leg, Vrang.", next = "END" },
      },
    },
    w5_buyers = {
      lines = { { id = "w5_buyers_l", text = "Far Watch scouts, mostly, and the odd traveller who broke a blade on the Kolkar. Now and then young orcs come down from Dreadmist with a burned mark on the wrist, wanting axes, a lot of them. Those I send away." } },
      choices = {
        { text = "Even if they pay well?", next = "w5_buyers2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w5_buyers2 = {
      lines = { { id = "w5_buyers2_l", text = "They pay very well, and I could use the coin. This leg won't heal on its own, and a healer costs. But I know where those axes would go, and whose throats they'd be for. I've never owed anyone, and I won't owe the Burning Blade either." } },
      choices = {
        { text = "Turn them away. Your steel shouldn't arm traitors.", next = "BACK", reply = "Aye. A smith answers for his blades, even after they leave his hands.", fx = { align = { honor = 1 } } },
        { text = "Coin is coin. Let the Horde deal with traitors.", next = "BACK", reply = "Maybe that's wisdom. I still won't do it.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    leg = {
      lines = { { id = "l_default", text = "I went after a patriarch for his hide, and I was thinking about the hide and not about his mate. She came out of the grass on my blind side, and I got the worst of it before I got my axe round." } },
      choices = {
        { text = "It stings to ask a stranger for help, I'd guess.", next = "pride" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    pride = {
      lines = { { id = "p_default", text = "Aye, it hurts more than the leg does. But I have obligations, and an orc who lets his word fail to spare his pride has kept the wrong one of the two." } },
      choices = { { text = "That's the right one to keep. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    camp = {
      lines = { { id = "c_default", text = "The Crossroads has smiths enough, and walls, and too many people telling each other what to do. Out here there's game in the valley and nobody to answer to, though I'll grant the warlocks up on Dreadmist Peak are poor neighbours.", fx = { learn = { "burning_blade" } } } },
      choices = {
        { text = "What do you catch in your traps?", next = "traps" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    traps = {
      lines = { { id = "t_default", text = "Hares and prairie fowl, and now and then a young strider that should have known better. I can't walk the line with this leg, so whatever's been caught is sitting there for the hyenas unless somebody fetches it in." } },
      choices = { { text = "I have another question for you, Vrang.", next = "BACK" } },
    },
    tanner = {
      lines = { { id = "ta_default", text = "They go to a tanner I trade with, who cures them and sends me finished leather for my armor work. He's a hermit, and he lives alone on top of the ridge behind my camp, looking out over the Dry Hills." } },
      choices = {
        { text = "What sort of hermit?", next = "tanner2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    tanner2 = {
      lines = { { id = "ta2_default", text = "The sort whose looks will give you a start, so I'll warn you now and you needn't reach for your weapon. Whatever he seems to be, he's dealt honestly with me for years and he's a threat to nobody, and I'll swear to that." } },
      choices = {
        { text = "You trust him that far?", next = "tanner3" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    tanner3 = {
      lines = { { id = "ta3_default", text = "I trust anyone who has never come up short on a bargain, whatever face he wears. There are orcs in Orgrimmar I couldn't say as much for." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    steel = {
      lines = { { id = "s_default", text = "For this country, a broadsword and a good coat of scale. The quilboar jab low and the centaur strike from above, so you want something quick in the hand and something solid over the hips and thighs." } },
      choices = { { text = "Sound counsel. Something else.", next = "BACK" } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I learned the forge young and the snare younger. Between them I've never needed a village, and I mean to keep it so once this leg knits." } },
    burning_blade = { { id = "tp_bb", text = "Robed fools on Dreadmist Peak, chanting at night. They leave my camp alone, and I've an axe by the bed in case they stop." } },
    _none = { { id = "tp_none", text = "News doesn't climb up to my camp, {class}. Ask at the Crossroads, where they have more of it than they need." } },
  },
}

-- Lanti'gah: keeps Regthar Deathgate's bunker west of the Crossroads. (Orc peon per the wiki and the vanilla archive.)
P:NPC {
  key = "lantigah", id = TODO_NPC("Lanti'gah"), name = "Lanti'gah", gender = "male",
  bible = "bibles/missed.md", role = "soldier", tier = "service",
  communities = { "crossroads" }, temper = { "sharp", "grumbling" }, values = { "watchfulness", "mercy" },
  notices = { "soldier" },
  impression = {
    first = "Lanti'gah keeps Regthar Deathgate's bunker in order, a lean orc peon with a sharp tongue who walks the perimeter and complains about the pigs. No centaur has ever reached the door on his watch, and he will tell you so.",
    third = "{name} met Lanti'gah, the orc peon who keeps Regthar Deathgate's bunker and watches the Kolkar.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "You! Wipe your feet, but come in, friend. You're the only one who does." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Wipe your feet. This is a bunker." },
    { id = "g_default", text = "Wipe your feet, {class}. This is a bunker, I know, but somebody has to sweep it, and that somebody is me." },
    { id = "g_counter", when = { questActive = TODO_QUEST("Counterattack!") }, text = "Keep counting, {class}, you're only halfway there. The Kolkar got plenty more where those came from." },
    { id = "g_back", when = { metBefore = true }, text = "Ah, you be here, mon. Regthar's in a mood, so nothing has changed since you left." },
  },
  notice = {
    { id = "n_troll", cat = "soldier", when = { race = "Troll" },
      text = "A Darkspear, good. You lot laugh at my jokes, which is more than Regthar's grunts ever do." },
  },
  start = "hello",
  nodes = {
    x4_water = {
      lines = {
        { id = "x4_water_1", text = "From the Forgotten Pools, a long walk west with two buckets and a pig following me the whole way, because Grunta thinks the buckets are for her. The centaur water their horses there too, so I go before dawn and come back before they wake." },
      },
      choices = {
        { text = "Have you ever met them there?", next = "x4_water2" },
        { text = "A pig for an escort. That's something.", next = "BACK", reply = "He's a better guard than he looks, and he squeals long before anything gets close." },
        { text = "I'll leave you to the walk. Something else.", next = "BACK" },
      },
    },
    x4_water2 = {
      lines = {
        { id = "x4_water2_1", text = "Once, a young Kolkar watering his horse, and we looked at each other for a long time. Then he filled his skin and went, and I filled my buckets and went, and neither of us told anyone, until now." },
      },
      choices = {
        { text = "That took courage, on both sides.", next = "BACK", reply = "Or tiredness. It was very early, and neither of us wanted to fight before breakfast." },
        { text = "You should have warned Regthar.", next = "BACK", reply = "Warned him of what? A boy with a waterskin? He'd have charged the pools." },
      },
    },
    x4_fight = {
      lines = {
        { id = "x4_fight_1", text = "I hold the door with a cleaver and shout, which is all a peon is good for and more than most do. Regthar kills them, and I make sure nothing gets past him while he's busy killing." },
      },
      choices = {
        { text = "That's an important job.", next = "x4_fight2" },
        { text = "A peon with a cleaver is still a fighter.", next = "x4_fight2" },
        { text = "I'll leave the fighting to Regthar. Something else.", next = "BACK" },
      },
    },
    x4_fight2 = {
      lines = {
        { id = "x4_fight2_1", text = "Tell that to the songs, which only ever name the warrior. Do you think a peon who holds the door deserves the same honour as the warrior who charges?" },
      },
      choices = {
        { text = "He does. Every orc who stands is a warrior.", next = "BACK", reply = "Regthar says the same, when he's sober. Then he forgets my name again.", fx = { align = { honor = 1 } } },
        { text = "No. The charge is where the danger is.", next = "BACK", reply = "Fair. Then I'll stay safe behind my door and outlive him.", fx = { align = { honor = -1 } } },
        { text = "The songs don't matter. Doing it does.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "I'm Lanti'gah, and I keep this hole in the ground standing while Regthar goes out and shouts at centaur. I mind the stores, I walk the line at night, and I feed those pigs, which nobody thanks me for." } },
      again = {
        { id = "h_again", text = "Make it quick. I've a perimeter to walk." },
        { id = "h_again2", text = "One ear's on you, the other's on those pigs past the wire." },
      },
      choices = {
        { text = "A clean bunker keeps the soldiers healthy.", next = "BACK", reply = "Dat be de truth! Finally, someone who understands.", fx = { align = { order = 1 } } },
        { text = "A bunker doesn't need sweeping.", next = "BACK", reply = "Fine. Live in filth.", fx = { align = { order = -1 } } },
        { text = "What's wrong with the pigs?", next = "pigs" },
        { text = "How close do the Kolkar come?", next = "kolkar" },
        { text = "Regthar says you'd spare the centaur who run.", next = "spare" },
        { text = "How long have you been with Regthar?", next = "ystay" },
        { text = "Which pig opens the gate?", next = "ypig" },
        { text = "What do you think of the Kolkar khans?", next = "ykhans" },
        { text = "What do the Darkspear here do for fun?", next = "ytroll" },
        { text = "What's actually in the stores you guard?", next = "w5_stores" },
        { text = "Where does the bunker get its water?", next = "x4_water" },
        { text = "Do you fight, when the Kolkar come?", next = "x4_fight" },
        { text = "Keep the door shut, Lanti'gah.", next = "END" },
      },
    },
    w5_stores = {
      lines = { { id = "w5_stores_l", text = "Salt pork, which is why I hate the pigs, because I know how they end. Powder kegs, which is why nobody smokes in here. And a crate of Kolkar banners that Regthar keeps, one for every raid party he's broken. It's a big crate." } },
      choices = {
        { text = "Why does Regthar keep the banners?", next = "w5_stores2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w5_stores2 = {
      lines = { { id = "w5_stores2_l", text = "He says a warrior should remember every enemy who stood against him. I say they smell of horse and they take up room I could fill with salt. Some nights I want to burn the lot, and some nights I count them, and I'm proud of every one." } },
      choices = {
        { text = "Keep the banners. A beaten foe deserves to be remembered.", next = "BACK", reply = "Word for word what Regthar says. He'll like you.", fx = { align = { honor = 1 } } },
        { text = "Burn them. Trophies just feed old grudges.", next = "BACK", reply = "Don't let Regthar hear you. Though I'll admit I've thought it with a torch in my hand.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    pigs = {
      lines = { { id = "p_default", text = "They scream at dawn, they eat the stores if I turn my back, and one of them has learned to open the gate. Regthar says they feed his scouts, and that's true, but he don't have to sleep downwind." } },
      choices = { { text = "A pig that opens gates? Something else.", next = "BACK" } },
    },
    kolkar = {
      lines = { { id = "k_default", text = "Close enough that I hear their hooves when the wind is from the west. They come in out of the Forgotten Pools and down from the hills, and their khans keep sending them because a centaur would sooner die than be called slow.", fx = { learn = { "centaur" } } } },
      choices = {
        { text = "And none has reached the bunker?", next = "kolkar2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    kolkar2 = {
      lines = { { id = "k2_default", text = "Not one, and I'd like that written down somewhere. Regthar gets the songs because he kills them in daylight, but it's the night watch that keeps his bed from being trampled." } },
      choices = { { text = "I'll remember who keeps the night. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    spare = {
      lines = { { id = "s_default", text = "I said a beaten enemy who runs home tells the others what it cost, and a dead one tells nobody. Regthar calls that soft, but I spent my youth in a human camp, and I know what being beaten teaches you." } },
      choices = { { text = "It's a hard-won sort of soft. Something else.", next = "BACK" } },
    },
    ystay = {
      lines = {
        { id = "yystay_d", text = "He saved my life in the camps, when a guard had his boot on my neck. Regthar broke the man's arm and never once mentioned it afterwards. So I sweep his bunker and let him shout." },
      },
      choices = {
        { text = "That's a debt worth paying.", next = "BACK", reply = "Though I'd not say it within his hearing.", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    ypig = {
      lines = {
        { id = "yypig_d", text = "The spotted one, Grunta, and she's smarter than half the grunts. I've tried three locks and a rope, and every morning she's out among the stores, chewing the bread and looking proud." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ykhans = {
      lines = {
        { id = "yykhans_d", text = "The khans of the Kolkar fight each other as much as us, and their warriors die for whichever khan is loudest. I'd talk to them, if Regthar let me. A centaur who isn't fighting us is one less spear at the door." },
      },
      choices = {
        { text = "Talk to them. Peace is cheaper than war.", next = "BACK", reply = "Cheaper, aye, and quieter, which suits a sweeper.", fx = { align = { honor = 1 } } },
        { text = "Centaur only understand strength.", next = "BACK", reply = "Strength, and scars. Regthar's got plenty of both.", fx = { align = { honor = -1 } } },
      },
    },
    ytroll = {
      lines = {
        { id = "yytroll_v0", when = { race = "Troll" }, text = "Laughing at Regthar behind his back, mostly, which you'll do too once you've met him. Your lot have the right idea, mon, as you'd say." },
        { id = "yytroll_d", text = "Laughing at Regthar behind his back, mostly. You lot have the right idea about life, which is that it's short, so you might as well enjoy the joke." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },
  topics = {
    regthar = { { id = "ytp_regthar", text = "Regthar Deathgate is loud, proud and right more often than I'd like." } },
    pigs = { { id = "ytp_pigs", text = "They are the curse of my life, and they taste wonderful." } },
    background = { { id = "tp_bg", text = "I hauled stone in a human camp for years, and now I haul it for Regthar in a burrow. The work is the same, but at least the master is my own." } },
    centaur = { { id = "tp_ce", text = "Kolkar, all hooves and pride. They hate us for being here, and they'd hate each other if we left." } },
    _none = { { id = "tp_none", text = "That hasn't come past my door, and everything comes past my door. Ask Regthar, if you like being shouted at." } },
  },
}

-- Jorb: ogre bodyguard walking beside Lizzarik's cart, Crossroads to Ratchet.
P:NPC {
  key = "jorb", id = TODO_NPC("Jorb"), name = "Jorb", title = "Lizzarik's Bodyguard", gender = "male",
  bible = "bibles/missed.md", role = "guard", tier = "service",
  communities = { "ratchet" }, temper = { "slow", "placid" }, values = { "pay", "food" },
  notices = { "soldier" },
  impression = {
    first = "Jorb is the ogre who walks beside Lizzarik's cart on the road between the Crossroads and Ratchet. He carries no weapon because he has never needed one, and he watches the goblin's customers with the patience of a boulder.",
    third = "{name} met Jorb, the ogre who guards the weapon merchant Lizzarik on the Ratchet road.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Jorb likes you. You can talk to little boss. Jorb will smile." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Jorb is looking at you. Jorb does not like what he sees." },
    { id = "g_default", text = "You talk to little boss if you want to buy. Jorb only stands here and looks at you." },
    { id = "g_back", when = { metBefore = true }, text = "Jorb knows your face now. You did not steal last time, so Jorb likes you a little." },
    { id = "g_big", when = { race = { "Tauren", "Orc" } }, text = "You are big, for a small one. Jorb is still bigger, so you be nice to little boss." },
  },
  notice = {
    { id = "n_rogue", cat = "soldier", when = { class = "ROGUE" },
      text = "Jorb sees your hands, sneaky one. Keep them where Jorb sees them and nobody gets sat on." },
  },
  start = "hello",
  nodes = {
    x4_cart = {
      lines = {
        { id = "x4_cart_1", text = "Jorb does not know. Little boss says it is merchandise, and Jorb is not to look, and it is very heavy on the hills. Sometimes it clinks, and sometimes it sloshes, and once it growled." },
      },
      choices = {
        { text = "It growled?", next = "x4_cart2" },
        { text = "Merchandise usually clinks.", next = "BACK", reply = "Jorb's merchandise does not clink. Jorb's merchandise growls, sometimes, and Jorb does not ask." },
        { text = "Best not to look, Jorb. Something else.", next = "BACK" },
      },
    },
    x4_cart2 = {
      lines = {
        { id = "x4_cart2_1", text = "Once. Little boss said it was the wheels, and then he fed the wheels a piece of meat. Jorb thinks little boss was not telling Jorb the whole truth, but Jorb did not ask, because Jorb likes the job." },
      },
      choices = {
        { text = "Jorb is wise not to ask.", next = "BACK", reply = "Jorb thinks so. Jorb is paid to carry, not to wonder." },
        { text = "Ask him next time, Jorb.", next = "BACK", reply = "Jorb will think about it. Jorb thinks slowly, so it will be a long time." },
      },
    },
    x4_friends = {
      lines = {
        { id = "x4_friends_1", text = "There is a small orc who runs bread to the guard on the east road. Jorb waves at him, and the small orc waved back once, and now Jorb waves every time. Jorb thinks this makes them friends." },
      },
      choices = {
        { text = "That's Gruk. He says you waved at him.", next = "x4_friends2" },
        { text = "That's a good friend to have.", next = "x4_friends2" },
        { text = "Waving is a fine start, Jorb. Something else.", next = "BACK" },
      },
    },
    x4_friends2 = {
      lines = {
        { id = "x4_friends2_1", text = "Gruk. Jorb did not know the small one's name. Now Jorb can wave and say Gruk, and that will be better. Does the big traveller have friends on the road?" },
      },
      choices = {
        { text = "A few, and I'm glad of them.", next = "BACK", reply = "Good. Friends make the road shorter. Jorb has counted.", fx = { trait = { kind = 1 } } },
        { text = "None. I walk alone.", next = "BACK", reply = "Then Jorb will wave at you too, next time. Now you have one.", fx = { trait = { reserved = 1 } } },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "Me Jorb. Little boss Lizzarik sells the swords, and Jorb makes sure nobody takes a sword without giving the shiny first. It is easy work, because Jorb only has to stand close." } },
      again = {
        { id = "h_again", text = "You want to ask Jorb more? Jorb has time while the cart goes slow." },
        { id = "h_again2", text = "Ask. Jorb listens and walks." },
      },
      choices = {
        { text = "Jorb guards little boss well.", next = "BACK", reply = "Jorb does. Thank you.", fx = { align = { order = 1 } } },
        { text = "Jorb should find a better boss.", next = "BACK", reply = "Jorb does not like that. Go away.", fx = { align = { order = -1 } } },
        { text = "How does an ogre end up working for a goblin?", next = "why" },
        { text = "Have you ever had to fight for him?", next = "fight" },
        { text = "Where does an ogre come from, out here?", next = "from" },
        { text = "Is Jorb happy, walking the road?", next = "yhappy" },
        { text = "Do ogres ever come for you?", next = "yogres" },
        { text = "Does little boss ever cheat people?", next = "ycheat" },
        { text = "What do you do with thieves, Jorb?", next = "ysneaky" },
        { text = "What does Jorb think about, walking all day?", next = "w5_think" },
        { text = "What is in the cart, Jorb?", next = "x4_cart" },
        { text = "Does Jorb have any friends on the road?", next = "x4_friends" },
        { text = "Walk well, Jorb.", next = "END" },
      },
    },
    w5_think = {
      lines = { { id = "w5_think_l", text = "Jorb counts. Jorb counts the steps from the Crossroads to the goblin town by the water. It is many steps." } },
      choices = {
        { text = "How many steps is it?", next = "w5_think2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    w5_think2 = {
      lines = { { id = "w5_think2_l", text = "Jorb does not know. Jorb loses the count at the big hill, every time, because the cart squeaks and little boss talks. So Jorb starts again at the bottom. Jorb has never finished counting. Jorb thinks one day he will, and then he will know." } },
      choices = {
        { text = "I hope you finish someday, Jorb.", next = "BACK", reply = "Jorb hopes too. Then Jorb will count the way back." },
        { text = "Count out loud. Lizzarik can't talk over you then.", next = "BACK", reply = "Ha! Little boss would not like that. Jorb will try it tomorrow." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    why = {
      lines = { { id = "w_default", text = "Little boss pays every week and never hits Jorb, and there is meat at the end of the road. Ogre bosses hit a lot and pay nothing, so Jorb thinks the goblin way is smarter." } },
      choices = {
        { text = "Does he pay you fairly?", next = "pay" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    pay = {
      lines = { { id = "p_default", text = "Little boss says it is fair, and he says it very fast with a lot of numbers. Jorb cannot follow the numbers, but Jorb counts the coins after, and it is the same count every week, so maybe it is fair." } },
      choices = { { text = "Keep counting them, Jorb. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    fight = {
      lines = { { id = "f_default", text = "One time the horse-men came at the cart, and Jorb picked one up and threw him at the others. After that they went away, and little boss was happy until he saw the dent in his cart.", fx = { learn = { "centaur" } } } },
      choices = { { text = "A dent seems a fair price. Something else.", next = "BACK" } },
    },
    from = {
      lines = { { id = "fr_default", text = "Jorb came up from the hot sand in the south, where the goblins have a town with a wall around it. A goblin there told Jorb there was work on the Ratchet road, and Jorb walked until he found the cart." } },
      choices = { { text = "That's a long walk. Something else.", next = "BACK" } },
    },
    yhappy = {
      lines = {
        { id = "yyhappy_d", text = "Jorb is happy when the road is long and the sun is soft. Jorb is sad when it rains, because little boss shouts at the wheels, and the wheels do not listen." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    yogres = {
      lines = {
        { id = "yyogres_d", text = "Sometimes big ones from the south. They say Jorb is a goblin's dog. Jorb says Jorb eats better than them, and that makes them quiet and thinking." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    ycheat = {
      lines = {
        { id = "yycheat_d", text = "Little boss says nobody is cheated if nobody is sad after. Jorb does not know. A small one came back sad once and little boss gave him a coin. Jorb thinks that was good." },
      },
      choices = {
        { text = "Fair dealing matters. You should tell him so.", next = "BACK", reply = "Jorb will say it slow, so little boss hears it.", fx = { align = { honor = 1 } } },
        { text = "A trader's job is to make money, Jorb.", next = "BACK", reply = "Jorb hears this a lot. Jorb is not sure it is right.", fx = { align = { honor = -1 } } },
      },
    },
    ysneaky = {
      lines = {
        { id = "yysneaky_v0", when = { class = "ROGUE" }, text = "Jorb sees your hands, sneaky one. Jorb is slow to walk but fast to grab. Last sneaky one walks funny now." },
        { id = "yysneaky_d", text = "Jorb sees all the hands. Jorb is slow to walk but fast to grab. One sneaky one tried, and now that one walks funny. Jorb was not sorry." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    lizzarik = { { id = "ytp_lizzarik", text = "Little boss is small and loud and never hits Jorb. Jorb likes little boss." } },
    ratchet = { { id = "ytp_ratchet", text = "Ratchet has a lot of goblins and a lot of fish. Jorb likes the fish." } },
    background = { { id = "tp_bg", text = "Jorb was in the sand, and now Jorb is on the road. Jorb likes the road better because it has more shade and more meat." } },
    _none = { { id = "tp_none", text = "Jorb does not know that. Ask little boss, he knows everything and tells it fast." } },
  },
}

-- Pilot Wizzlecrank: climbs out of his shredder at the end of The Escape.
P:NPC {
  key = "pilot_wizzlecrank", id = TODO_NPC("Pilot Wizzlecrank"), name = "Pilot Wizzlecrank", gender = "male",
  bible = "bibles/missed.md", role = "worker", tier = "service",
  communities = { "ratchet" }, temper = { "jumpy", "fast" }, values = { "profit", "survival" },
  notices = { "craft" },
  impression = {
    first = "Pilot Wizzlecrank is a goblin who drove a Venture Company shredder at the Sludge Fen until he decided the company's secrets were worth more in Ratchet. He is out of the machine now and talking very quickly, with one eye on the road behind him.",
    third = "{name} met Pilot Wizzlecrank, a goblin shredder pilot who ran from the Venture Company with their plans.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Hey, pal! Easy, you're one of the good ones. I can relax around you." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Whoa, whoa, easy, pal. Keep your voice down." },
    { id = "g_default", text = "Whoa, whoa, easy, pal, I'm one of the good ones now, or good-adjacent anyway. Keep your voice down and we'll both live to see a payday." },
    { id = "g_escape", when = { questDone = TODO_QUEST("The Escape") }, text = "There's my escort! Listen, that was the best protection I never paid for, and I mean that as the highest compliment a goblin's got." },
    { id = "g_back", when = { metBefore = true }, text = "Hey, it's you, good, good. You see anybody in Venture Company colors behind you on the way here?" },
  },
  notice = {
    { id = "n_eng", cat = "craft", when = { profession = "Engineering" },
      text = "An engineer! Then you know what that shredder cost, and you know it about killed me to walk away from the thing." },
  },
  start = "hello",
  nodes = {
    x4_ratchet = {
      lines = {
        { id = "x4_ratchet_1", text = "Safe-ish, pal, as long as I stay where the bruisers can see me. Gazlowe don't love the Venture Company, but he don't love trouble neither, so he lets me sleep in the back of Sputtervalve's shop and pretends he don't know my name." },
      },
      choices = {
        { text = "Will the Company come looking?", next = "x4_ratchet2" },
        { text = "Gazlowe sounds like a fair boss.", next = "BACK", reply = "Fair as a goblin gets, pal. He don't ask where you came from, so long as you pay your dues." },
        { text = "Keep your head down, then. Something else.", next = "BACK" },
      },
    },
    x4_ratchet2 = {
      lines = {
        { id = "x4_ratchet2_1", text = "They already did, pal, a fella in a nice coat askin' at the docks about a pilot with a bad hat. The bruisers told him nobody by that description ever came through, and charged him for the information. Ratchet's the only town where your enemies pay your rent." },
      },
      choices = {
        { text = "I'll keep an eye out for the coat.", next = "BACK", reply = "You're a pal, pal. A real one, not the sales kind.", fx = { affinity = 1 } },
        { text = "You'll have to keep running eventually.", next = "BACK", reply = "Sure, sure, but runnin's cheaper with a head start." },
      },
    },
    x4_others = {
      lines = {
        { id = "x4_others_1", text = "A couple, sure, but they got families on Company payroll and debts with their names on 'em. If I make it out clean, maybe they'll try, and if I don't, well, they'll know not to." },
      },
      choices = {
        { text = "Could you help them leave?", next = "x4_others2" },
        { text = "Then you're their proof.", next = "x4_others2" },
        { text = "That's their choice. Something else.", next = "BACK" },
      },
    },
    x4_others2 = {
      lines = {
        { id = "x4_others2_1", text = "I'm a pilot, pal, not a hero. But Sputtervalve says the Union might find work for a goblin who knows how the Company's rigs work, and if there's work, there's a way out. Should I try and pull 'em out, you think?" },
      },
      choices = {
        { text = "Yes. You know what the Company does to them.", next = "BACK", reply = "Yeah, yeah, my conscience has been nagging me about that, and it's got a louder voice than I'd like.", fx = { align = { light = 1 } } },
        { text = "No. Look after yourself first.", next = "BACK", reply = "Now that's goblin sense. I hate how right it sounds.", fx = { align = { light = -1 } } },
        { text = "I'd ask them first.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "Wizzlecrank's the name, formerly of the Venture Company, shredder division, and currently between employers. I walked out of the Sludge Fen with their shredder plans in my head, and that's the kind of severance package they send people after you for.", fx = { learn = { "venture_company" } } } },
      again = {
        { id = "h_again", text = "Make it quick, friend, I'm on a schedule and the schedule is don't get caught." },
        { id = "h_again2", text = "Yeah, yeah, go on, I'm listening and watching the road." },
      },
      choices = {
        { text = "Turning your life around takes courage.", next = "BACK", reply = "Thanks, pal. It's harder than it looks.", fx = { align = { honor = 1 } } },
        { text = "Once a crook, always a crook.", next = "BACK", reply = "Hey, that's not fair, pal.", fx = { align = { honor = -1 } } },
        { text = "What turned you against the Venture Company?", next = "why" },
        { text = "What happens to the shredder?", next = "shredder" },
        { text = "Where do the plans go now?", next = "plans" },
        { text = "A shredder's a fine machine. Who built yours?", next = "built", when = { profession = "Engineering" } },
        { text = "What do they pour into the fen?", next = "ypour" },
        { text = "Will the Venture Company come after you?", next = "yafter" },
        { text = "What will you do now?", next = "ynext" },
        { text = "Should I join the Venture Company?", next = "ygob" },
        { text = "Is there anything you miss about the Company?", next = "w5_miss" },
        { text = "What's Ratchet like for a goblin who ran from the Company?", next = "x4_ratchet" },
        { text = "Are there other pilots who want out?", next = "x4_others" },
        { text = "Good luck, pilot.", next = "END" },
      },
    },
    w5_miss = {
      lines = { { id = "w5_miss_l", text = "The hat. It was a good hat, pal, regulation, with a little brass badge. And the shredder, if I'm honest. Thirty feet of steel, saws on both arms, and when you pull the lever she sings like a choir of very angry gears." } },
      choices = {
        { text = "You could build another shredder, couldn't you?", next = "w5_miss2" },
        { text = "I could help you build one. I know engines.", next = "BACK", when = { profession = "Engineering" }, reply = "Now you're talkin'! Get me a workshop in Ratchet, and we'll build one that cuts nothing but rope." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    w5_miss2 = {
      lines = { { id = "w5_miss2_l", text = "Sure, in about ten years and with somebody else's money. Sputtervalve says Ratchet's got a use for a goblin who knows the plans. Maybe they'll let me drive one again, for the good guys. Or the slightly better guys. I'm not fussy." } },
      choices = {
        { text = "For the slightly better guys, then.", next = "BACK", reply = "Ha! Now ya get it, pal. Low standards, high hopes." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    why = {
      lines = { { id = "w_default", text = "Scrip, pal. The company pays a pilot in scrip, bills him for fuel and docks him for every tree he doesn't cut. I ran the numbers and they stank. Way I figured it, those plans were worth more to somebody else than my whole career was to them." } },
      choices = {
        { text = "So it's only about the money.", next = "why2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    why2 = {
      lines = { { id = "w2_default", text = "It's always about the money, that's just honest bookkeeping. But I'll tell you for free that I've seen what they pour into that fen, and I wouldn't drink downstream of it for all the gold in Undermine." } },
      choices = { { text = "That's nearly a conscience. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    shredder = {
      lines = { { id = "s_default", text = "She stays where she stopped, sparks and sprockets, and it breaks my heart. The boiler's cooked and the left saw arm was never right, so I shut her down for good before the company could tow her home and put some other sap in the seat." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    plans = {
      lines = { { id = "p_default", text = "Straight to Sputtervalve in Ratchet, who's with the Tinkers' Union and pays cash on delivery. The Union's wanted a look inside a Venture Company shredder for years, and I'm about to become their favorite person, at very reasonable rates.", fx = { learn = { "steamwheedle" } } } },
      choices = { { text = "Let me take this another way, Wizzlecrank.", next = "BACK" } },
    },
    built = {
      lines = { { id = "b_default", text = "Company shop, lowest bidder, and you could tell. I rebuilt the pressure valves myself on my own time, which the company called unauthorized modification, and which I called not blowing up." } },
      choices = { { text = "I'd have done the same. Something else.", next = "BACK" } },
    },
    ypour = {
      lines = {
        { id = "yypour_d", text = "Sludge, pal, real sludge, from the drill pumps, all black and stinking. Fish float belly up for a mile, and the plants turn grey. The company calls it waste disposal. I call it a crime against the bottom line of the planet." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    yafter = {
      lines = {
        { id = "yyafter_d", text = "Sure they will, they'll send a contract killer with a clipboard. That's why I'm going to Ratchet and then onto the first boat to anywhere. I'd rather be poor and breathing than rich and floating in the fen." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    ynext = {
      lines = {
        { id = "yynext_d", text = "Find honest work, if there's such a thing. Maybe flying, maybe fixing, maybe running a little stall in Ratchet. Gazlowe might hire me, though he'll want a cut of my future." },
      },
      choices = {
        { text = "You did right exposing them. Be proud.", next = "BACK", reply = "Proud? I'm alive and solvent. That's the same thing for a goblin.", fx = { align = { honor = 1 } } },
        { text = "You sold secrets. That's just another kind of greed.", next = "BACK", reply = "Sure, pal, but it's greed with a conscience, and that's rare.", fx = { align = { honor = -1 } } },
      },
    },
    ygob = {
      lines = {
        { id = "yygob_v0", when = { race = "Goblin" }, text = "Goblin to goblin, pal, the Venture Company has the real money, sure. But they spend workers like coins, and one day you'd be the change." },
        { id = "yygob_d", text = "Goblin to goblin? I know you, pal. You're thinking the Venture Company's the only outfit with real money, and you're right. But they spend people like coins, and someday they'll spend you." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },
  topics = {
    sludge_fen = { { id = "ytp_sludge_fen", text = "The Sludge Fen used to be a pond. Now it's a crime scene with frogs." } },
    sputtervalve = { { id = "ytp_sputtervalve", text = "Sputtervalve pays cash, asks questions, and keeps his mouth shut. Rare combination." } },
    background = { { id = "tp_bg", text = "Six years cutting timber for the Venture Company and nothing to show for it but a cough. I'm in business for myself now, as of about an hour ago." } },
    venture_company = { { id = "tp_vc", text = "Worst outfit I ever worked for, and I've worked for my uncle. They'd strip the Barrens to bedrock and bill the bedrock." } },
    _none = { { id = "tp_none", text = "No idea, pal, and I'm not sticking around to find out. Ask in Ratchet, everybody there knows somethin'." } },
  },
}
