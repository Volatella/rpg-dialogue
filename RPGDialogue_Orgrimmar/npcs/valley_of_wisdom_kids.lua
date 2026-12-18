-- The children who play behind Grommash Hold in the Valley of Wisdom (Forever):
-- Migi (Thatog's son), Mogra, Puk, Brog and Thra.
-- Quests: Meal Appeal (Thatog), Favorite Food (Migi's turn-in), Rocks to Rests (Thra).
-- Voice: bibles/valley_of_wisdom_kids.md
local P = RPGDialogueAPI:Pack("rpgd.orgrimmar")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Migi: Thatog's son, who skips lunch for the game.
---------------------------------------------------------------------------
P:NPC {
  key = "migi", id = TODO_NPC("Migi"), name = "Migi",
  bible = "bibles/valley_of_wisdom_kids.md", role = "child", tier = "quest",
  communities = { "orgrimmar" }, temper = { "eager" }, values = { "brave", "generous" },
  notices = { "wonder", "kin", "hunger" },

  impression = {
    first = "He forgets to eat and finds his father's worrying very funny.",
    third = "{name} met Migi, Thatog's son, who plays behind Grommash Hold with his friends.",
  },

  barks = {
    { id = "b_game", text = "No, no, that's my wolf rider, Puk, and you can't take him, he's on the hill!" },
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "It's you! Do you want to play? You can be the Horde this time, because you've been really good, and nobody's ever good." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, you. Don't step on the Barrens, all right? I'm busy, and you didn't play properly last time anyway." },
    { id = "g_default", text = "Shh! Don't step there, that's the Barrens! All right, you can talk, but stand on that side." },
    { id = "g_back", when = { metBefore = true }, text = "It's you again! Did you come to play? You can be the Alliance, nobody ever wants to be the Alliance." },
    { id = "g_food", when = { questActive = TODO_QUEST("Favorite Food") }, text = "What's that smell? Is that Borstan's? Is that for one of us?" },
    { id = "g_done", when = { questDone = TODO_QUEST("Favorite Food") }, text = "Hey, it's the lunch bringer! I go to Borstan's every day now, honest, you can ask him." },
  },

  notice = {
    { id = "n_sky", cat = "wonder", when = { race = "Skyborne" },
      text = "Whoa, are you one of the elves from the sky? Mogra says you can float down off things, so can you float off the Hold, please, just once?" },
    { id = "n_tauren", cat = "wonder", when = { race = "Tauren" },
      text = "You're so big you'd squash the whole Barrens in one step! Please don't, I spent all morning on the crossroads." },
    { id = "n_pet", cat = "wonder", when = { pet = { type = "Beast" } },
      text = "Is that your {pet}? Can it be in the game? We need a real wolf, ours is just a rock with a face." },
  },

  start = "hello",
  nodes = {
    mi_grow = {
      lines = { { id = "mi_grow_l", text = "A wolf rider, like Kildar's riders, and I'm going to have the biggest wolf in Orgrimmar and he'll be called Bonecruncher. Mogra says she's going to be the warlord, but there can only be one, so I told her she can be my second." } },
      choices = {
        { text = "The Horde has room for more than one warlord.", next = "mi_grow2" },
        { text = "Bonecruncher is a fine name.", next = "mi_grow2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    mi_grow2 = {
      lines = { { id = "mi_grow2_l", text = "Mogra said so too, and then she hit me with a stick, so maybe she's right. Father says I have to learn a trade first anyway, and I said riding is a trade, and he said not the way I do it." } },
      choices = {
        { text = "Your father has a point.", next = "mi_grow3" },
        { text = "I had something else on my mind, Migi.", next = "BACK" },
      },
    },
    mi_grow3 = {
      lines = { { id = "mi_grow3_l", text = "He always has a point, that's what's annoying. But Borstan said he wanted to be a hunter and ended up cooking, and he's happy, so maybe it doesn't matter what you start as." } },
      choices = {
        { text = "That's wise of you to notice.", next = "BACK" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    mi_rock = {
      lines = { { id = "mi_rock_l", text = "It is a throne! It's the war chief's throne, and the war chief has to sit on it and give orders, and nobody else can sit there, not even if they're tired. Thra found it behind the hold and we all carried it, even Puk." } },
      choices = {
        { text = "Does the real Warchief have a throne like that?", next = "mi_rock2" },
        { text = "That sounds like hard work.", next = "BACK", reply = "It was! It took all of us, and Puk mostly sat on it." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    mi_rock2 = {
      lines = { { id = "mi_rock2_l", text = "The real Warchief has a big chair in Grommash Hold, I saw it once through the door, but the guards made me go away. Our rock is better, I think, because we carried it ourselves and he probably didn't." } },
      choices = {
        { text = "I think you're right.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    mi_shaman = {
      lines = { { id = "mi_shaman_l", text = "A real shaman? Puk would go mad, he always wants to be the shaman and nobody lets him heal properly. Can you make lightning come out of your hands, or is that only in stories?" } },
      choices = {
        { text = "It's real, but I'll not show you here.", next = "BACK" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    mgh_hold = {
      lines = {
        { id = "mgh_hold_l", narr = "He glances at the great doors of the Hold and drops his voice to a very loud whisper.", text = "Once! Only once, and only a little way. Puk dared me, so I went in behind a grunt with a big shield, and I saw the throne and all the banners, and then a guard picked me up by my belt and carried me out like a sack of turnips." },
      },
      choices = {
        { text = "Did you see Thrall himself?", next = "mgh_thrall" },
        { text = "What did your father say about it?", next = "mgh_father" },
        { text = "The guards are right. Children don't belong in the Hold.", next = "mgh_rules", fx = { align = { order = 1 } } },
        { text = "Good for you. A brave orc goes where he's dared.", next = "mgh_dare", fx = { align = { order = -1 } } },
        { text = "Let me ask you something else, Migi.", next = "BACK" },
      },
    },
    mgh_thrall = {
      lines = { { id = "mgh_thrall_l", text = "Maybe! There was somebody really big talking to the shamans by the fire, and he had a hammer bigger than me, and he looked right at me and he didn't even look angry. Mogra says it was only a guard, but Mogra wasn't there, so she doesn't get to say." } },
      choices = {
        { text = "If he had a hammer like that, it may well have been him.", next = "BACK", reply = "I knew it! I'm telling Mogra you said so, and she has to believe a grown-up.", fx = { affinity = 1 } },
        { text = "I'll let you get back to your war.", next = "BACK" },
      },
    },
    mgh_father = {
      lines = { { id = "mgh_father_l", text = "He didn't say anything for a really long time, which is worse than shouting. Then he said that when I'm grown I can walk in through the front like a proper warrior, and until then I have to earn it by eating my lunch. I don't think those two things go together, but I said yes anyway." } },
      choices = {
        { text = "Your father sounds wise. Eat your lunch, warrior.", next = "BACK", reply = "Everybody says that! All right, I'll eat it, but only because warriors have to be strong.", fx = { affinity = 1 } },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    mgh_rules = {
      lines = { { id = "mgh_rules_l", text = "The guard said nearly the same words. But how am I supposed to know what it's like inside if nobody lets me look? I wasn't going to steal the throne, I only wanted to see it." } },
      choices = {
        { text = "One day you'll walk in as a warrior, and they'll welcome you.", next = "BACK", reply = "Do you really think so? I'll stand up very straight, and I won't even look at the guard who carried me.", fx = { affinity = 1 } },
        { text = "Go on, then, back to your game.", next = "BACK" },
      },
    },
    mgh_dare = {
      lines = { { id = "mgh_dare_l", text = "I said that! Puk didn't even get past the doors, so I'm braver than him, and that means I get to be war chief in the game for a whole week. Don't tell my father you said that, though, all right?" } },
      choices = {
        { text = "Your secret is safe with me, war chief.", next = "BACK", reply = "Lok'tar! You can be my second in command, and that means you guard the Barrens.", fx = { affinity = 1 } },
        { text = "I'd better let you get back to winning.", next = "BACK" },
      },
    },
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true,
          text = "I'm Migi, and this is the war, and I'm winning, mostly. Mogra says she's winning but that's because she makes up rules when she's losing." },
        { id = "h_food", tags = { "news" }, when = { questActive = TODO_QUEST("Favorite Food") },
          text = "Borstan's Meats? Is that for one of us? Oh, it's for me! It smells really good, and my father sent you, didn't he?" },
        { id = "h_recent", tags = { "news" }, when = { questRecent = { TODO_QUEST("Favorite Food"), days = 3 } },
          text = "I can tell what Borstan's making from the road now, just by the smell, and today it's the sweetglaze again! We stop the game at midday and all eat together, it was Mogra's rule but I thought of it first." },
        { id = "h_rocks", tags = { "news" }, when = { questDone = TODO_QUEST("Rocks to Rests") },
          text = "We've got real seats now, look! Thra put the flattest rock at the top and said that's the war chief's, and I sat on it first, so I'm the war chief." },
        { id = "h_orc", when = { race = "Orc" },
          text = "I'm Migi, and this is the war, and you can be on my side because you're an orc. Puk's an orc too, but he keeps losing, so maybe don't stand near him." },
      },
      again = {
        { id = "h_again", text = "What? Hurry, it's my turn soon!" },
        { id = "h_again2", text = "All right, one more question, and then you have to watch me win." },
      },
      choices = {
        { text = "Have you ever been inside Grommash Hold?", next = "mgh_hold" },
        { text = "What game are you playing?", next = "game" },
        { text = "Have you eaten today, Migi?", next = "lunch" },
        { text = "Who are your friends?", next = "friends" },
        { text = "Your father worries about you, you know.", next = "father" },
        { text = "Here's your lunch from Borstan.", next = "BUSINESS", when = { questActive = TODO_QUEST("Favorite Food") } },
        { text = "What do you want to be when you grow up?", next = "mi_grow" },
        { text = "That flat rock looks like a fine throne.", next = "mi_rock" },
        { text = "I'm a shaman. Puk might like to meet a real one.", next = "mi_shaman", when = { class = "SHAMAN" } },
        { text = "Good luck with the war, Migi.", next = "END" },
      },
    },
    game = {
      lines = {
        { id = "gm_default", text = "It's the war! These figures are the Horde and those are the Alliance, and we take turns moving them, and if you get to the other side's rock you win. Thra made up most of it, but I made up the part with the wolves." },
      },
      choices = {
        { text = "Who usually wins?", next = "game_win" },
        { text = "Can I play?", next = "game_play" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    game_win = {
      lines = {
        { id = "gw_default", text = "Me, or Mogra, depending who you ask. Puk never wins, because he always wants to be the shaman and the shaman can't fight, he just heals everybody, and that takes all his turns." },
      },
      choices = {
        { text = "Healing everyone sounds like a good way to win, actually.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    game_play = {
      big = true,
      lines = {
        { id = "gp_default", text = "All right, but you have to be the Alliance, and you have to lose at the end, because the Horde always wins. Mogra says that's not fair but it's my rule. Do you want to win or be fair?" },
      },
      choices = {
        { text = "A game's only fun if anyone can win, Migi.", next = "BACK", reply = "Mogra says that too, and now you're saying it. All right, but if the Alliance wins, I'm not playing anymore.", fx = { align = { honor = 1 } } },
        { text = "I'll lose on purpose. Just don't tell Mogra.", next = "BACK", reply = "I won't tell, I promise! You're the best Alliance anybody ever played, honest.", fx = { align = { honor = -1 }, affinity = 1 } },
        { text = "Maybe another time.", next = "BACK" },
      },
    },
    lunch = {
      lines = {
        { id = "lu_default", text = "I'm not hungry, honest, I'll eat when I get home. Father says I'm supposed to go to Borstan's at midday but then I'd lose my turn, and Mogra would move my wolves." },
        { id = "lu_done", when = { questDone = TODO_QUEST("Favorite Food") }, text = "Yes! I had the sweetglaze with the crumbs on top, and then I had Puk's crumbs because he was busy healing. I go every day now, you can tell my father." },
      },
      choices = {
        { text = "A war chief who doesn't eat can't lead.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    friends = {
      lines = {
        { id = "fr_default", text = "That's Mogra, she's the boss, and that's Puk, and Thra and Brog are over there arguing about the rocks. We're the best war band in the whole Valley of Wisdom." },
      },
      choices = {
        { text = "The best? Are there others?", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    father = {
      lines = {
        { id = "fa_default", text = "He worries about everything, like whether I've eaten and whether it's going to rain and whether the guards are watching us. He was in the camps when he was young, and he says I don't know how lucky I am, which is what fathers always say." },
      },
      choices = {
        { text = "He's right, Migi. Listen to him sometimes.", next = "BACK", fx = { trait = { stern = 1 } } },
        { text = "He loves you. That's why he worries.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I'm Migi and I live by the armory with my father, and I'm going to be a warrior, or maybe a wolf rider, or both." } },
    advice = { { id = "tp_ad", text = "Always keep one wolf back to guard your rock. Mogra taught me that, but don't tell her I said so." } },
    _none = { { id = "tp_none", text = "I don't know about that. Ask Mogra, she knows everything, or she says she does." } },
  },
}

---------------------------------------------------------------------------
-- Mogra: the girl who runs the game.
---------------------------------------------------------------------------
P:NPC {
  key = "mogra", id = TODO_NPC("Mogra"), name = "Mogra",
  bible = "bibles/valley_of_wisdom_kids.md", role = "child", tier = "service",
  communities = { "orgrimmar" }, temper = { "sharp", "proud" }, values = { "brave", "cunning" },
  notices = { "wonder", "class" },

  impression = {
    first = "She had picked my side of the game before I spoke.",
    third = "{name} met Mogra, the girl who bosses the children's game behind Grommash Hold.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "You're standing in Ashenvale, friend. But I'll let you stay there." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "You're standing in Ashenvale. Move one step left. Now." },
    { id = "g_default", text = "You're standing in Ashenvale. Move one step left, please, and then you can talk to me." },
    { id = "g_back", when = { metBefore = true }, text = "You came back. Good, because I need someone to tell Migi he can't make up rules in the middle of a turn." },
    { id = "g_rocks", when = { questDone = TODO_QUEST("Rocks to Rests") }, text = "You're the one who carried the rocks! I told Thra you would, and Thra said you'd never, so I win that too." },
  },

  notice = {
    { id = "n_war", cat = "class", when = { class = "WARRIOR" },
      text = "You're a real warrior, aren't you? Then tell Migi you can't charge across the Barrens in one turn, because he never listens to me." },
    { id = "n_shaman", cat = "class", when = { class = "SHAMAN" },
      text = "Are you a shaman like the Warchief? Puk always wants to be the shaman, so if you tell him a shaman fights too, maybe he'll stop healing everybody." },
    { id = "n_sky", cat = "wonder", when = { race = "Skyborne" },
      text = "I knew it, you're one of the sky elves! I told everybody the elves from the sky came to see the Warchief, and Brog said I made it up." },
  },

  start = "hello",
  nodes = {
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true,
          text = "I'm Mogra, and I'm in charge of the war today, and tomorrow, and probably every day. I have to be, or Migi would just put all his wolves in one pile and call it a charge." },
        { id = "h_rocks", tags = { "news" }, when = { questDone = TODO_QUEST("Rocks to Rests") },
          text = "Now that we've got rocks to sit on, nobody has to sit in the dirt, and I can see the whole board from my rock. I made Thra give me the one with the flat side." },
        { id = "h_troll", when = { race = "Troll" },
          text = "I'm Mogra, and I'm in charge of the war. Are you a Darkspear? We don't have any trolls in the game yet, and I think we should, but Migi says trolls would just hide in the jungle." },
      },
      again = {
        { id = "h_again", text = "Yes? Quickly, it's nearly my turn." },
        { id = "h_again2", text = "I can talk and plan at the same time, you know. Grown-ups always think I can't." },
      },
      choices = {
        { text = "How do you win this game?", next = "rules" },
        { text = "Who decided you were in charge?", next = "charge" },
        { text = "Do you want to be a warrior when you're grown?", next = "grown" },
        { text = "Who else plays the game?", next = "players" },
        { text = "Why is this patch Ashenvale?", next = "board" },
        { text = "When I was your age, we were in the camps.", next = "camps", when = { race = "Orc" } },
        { text = "Shamans fight too, you know.", next = "shaman", when = { class = "SHAMAN" } },
        { text = "Good luck, general.", next = "END" },
      },
    },
    rules = {
      lines = {
        { id = "ru_default", text = "You move your figures across the board and try to reach the other side's rock, and if two figures meet, you roll a pebble. Migi says wolves get two pebbles, and I say that's only if they've eaten, which is a rule I made because of Migi." },
      },
      choices = {
        { text = "That's a clever rule.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    charge = {
      big = true,
      lines = {
        { id = "ch_default", text = "I'm the best at it! And I'm the only one who remembers all the rules. Brog says that's not why, he says I just shout loudest. Is it better to be the best or the loudest?" },
      },
      choices = {
        { text = "The best. Lead because you're good at it.", next = "BACK", reply = "The best, I knew it! I'm going to tell Brog you said so, and he'll have to stop shouting.", fx = { align = { order = 1 } } },
        { text = "The loudest. Whoever takes charge, gets it.", next = "BACK", reply = "Then I'll shout even louder, and nobody will ever take my place. Thanks!", fx = { align = { order = -1 }, trait = { witty = 1 } } },
        { text = "Both, I think, in your case.", next = "BACK", fx = { trait = { witty = 1 } } },
      },
    },
    grown = {
      lines = {
        { id = "gr_default", text = "No, I'm going to be the one who tells the warriors where to go. My mother says the Warchief has orcs who only plan, and they're the cleverest in the whole Horde, so that's what I'll be." },
      },
      choices = {
        { text = "The Horde will be lucky to have you.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    players = {
      lines = { { id = "pl_default", text = "Migi plays wolves, Puk plays the shaman, Thra plays whatever I tell her, and Brog plays the night elves because nobody else will. I play the general, which means I get to tell all of them what to do, and they mostly listen." } },
      choices = {
        { text = "Mostly?", next = "players_migi" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    players_migi = {
      lines = { { id = "pm_default", text = "Migi never listens. Yesterday he charged all his wolves across the whole Barrens at once, and they all got eaten by Brog's trees, and then he said the trees weren't allowed to move." } },
      choices = {
        { text = "Can trees move in your game?", next = "players_trees" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    players_trees = {
      lines = { { id = "pt_default", text = "Brog says the night elves have trees that walk, real ones, and his uncle saw one in Ashenvale. I don't believe it, but I let him have one walking tree, because otherwise the game's too easy and I'd win every time." } },
      choices = {
        { text = "Brog's uncle is right. Some trees walk.", next = "BACK", fx = { trait = { honest = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    board = {
      lines = { { id = "bo_default", text = "That's where the real war is! My uncle's in Ashenvale with the Warsong, cutting down trees for the Horde. The scratch in the dirt is the river, and the pebbles are the night elves, and they're always hiding." } },
      choices = {
        { text = "What does your uncle say about it?", next = "board_uncle" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    board_uncle = {
      lines = { { id = "bu_default", fx = { learn = { "warsong" } }, text = "He says the night elves shoot from the trees and never come out to fight properly, and that the forest is so dark you can't see the sky. He sent me a feather from one of their arrows, and I keep it under my rock." } },
      choices = {
        { text = "What do you think of the night elves, Mogra?", next = "board_elves" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    board_elves = {
      big = true,
      lines = { { id = "be_default", text = "Brog says the night elves were there first and they're only protecting their trees, and that's why he plays them. But we need the wood to build things, so who's right?" } },
      choices = {
        { text = "Brog. It's their forest, and we're taking it.", next = "BACK", fx = { align = { light = 1 } } },
        { text = "You. The Horde needs the wood to survive.", next = "BACK", fx = { affinity = 1, align = { light = -1 } } },
        { text = "That's for grown-ups to sort out.", next = "BACK", fx = { affinity = -1 } },
      },
    },
    camps = {
      lines = { { id = "ca_default", text = "My mother says that too, and then she goes quiet and doesn't finish. Is it true there were walls and humans, and nobody was allowed to fight, not even the warriors?" } },
      choices = {
        { text = "It's true. Thrall freed us.", next = "camps_thrall" },
        { text = "I'd rather not talk about it.", next = "BACK", fx = { trait = { stern = 1 } } },
      },
    },
    camps_thrall = {
      lines = { { id = "ct_default", fx = { learn = { "internment" } }, text = "I know that part! The Warchief broke the walls and everybody came out, and that's why nobody's allowed to put an orc in a cage ever again. When I'm a general, I'm going to make sure of it." } },
      choices = {
        { text = "See that you do, general.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    shaman = {
      lines = { { id = "sh_default", text = "Really? Then can you tell Puk, because he only ever heals and never throws lightning, and I need him to throw lightning at Brog's tree. If a real shaman says so, he'll have to listen." } },
      choices = {
        { text = "A good shaman knows when to heal, too.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "I'll tell him. Lightning wins wars.", next = "BACK", fx = { affinity = 1 } },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I'm Mogra. I live near the Valley of Wisdom and I'm the best at the war, and that's all you need to know." } },
    advice = { { id = "tp_ad", text = "Never put all your figures in one place. Migi does, and Migi always loses." } },
    warsong = { { id = "tp_warsong", next = "board_uncle", text = "My uncle's with the Warsong in Ashenvale. They're the bravest of all, and they cut down the biggest trees." } },
    thrall = { { id = "tp_thrall", text = "The Warchief is the best general in the whole world, but I'll be second best, and then first when he's old." } },
    _none = { { id = "tp_none", text = "That's not part of the game, so I don't care about it." } },
  },
}

---------------------------------------------------------------------------
-- Puk: the quiet one who always plays the shaman.
---------------------------------------------------------------------------
P:NPC {
  key = "puk", id = TODO_NPC("Puk"), name = "Puk",
  bible = "bibles/valley_of_wisdom_kids.md", role = "child", tier = "service",
  communities = { "orgrimmar" }, temper = { "gentle" }, values = { "kind", "patient" },
  notices = { "wonder", "class" },

  impression = {
    first = "He always plays the shaman and spends his turns healing the others.",
    third = "{name} met Puk, a gentle orc boy who plays the shaman in the children's game behind Grommash Hold.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Hello, friend! I'm healing the wolf riders, but you can sit beside me." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Hello. I'm healing the wolf riders. Please don't distract me." },
    { id = "g_default", text = "Hello. I'm healing the wolf riders, so I can't move, but I can talk." },
    { id = "g_back", when = { metBefore = true }, text = "Oh, hello again. Migi lost his whole army just now, so I'm busy, but I'm glad you came back." },
  },

  notice = {
    { id = "n_shaman", cat = "class", when = { class = "SHAMAN" }, place = "before",
      text = "You're a real shaman, aren't you? I can tell by the totems. Can you hear the spirits right now, here, behind the Hold?" },
    { id = "n_sky", cat = "wonder", when = { race = "Skyborne", class = "SHAMAN" },
      text = "Do the spirits of the sky talk differently from the ones down here? I always wondered whether the wind has its own voice." },
    { id = "n_druid", cat = "class", when = { class = "DRUID" },
      text = "Can you really turn into a bear? I'd turn into a bear if I could, and then Mogra would let me win." },
  },

  start = "hello",
  nodes = {
    w2game = {
      lines = { { id = "w2gm_default", text = "A leaf and a song. I put the leaf on the wound and sing the song my grandmother hums when she's cooking, and then they're better, except Migi, who always says he needs a second leaf." } },
      choices = {
        { text = "Does Migi really need the second leaf?", next = "w2game2" },
        { text = "That sounds like real healing to me.", next = "BACK", reply = "Really? I'll tell Migi, and then he'll want three leaves." },
        { text = "I have another question for you, Puk.", next = "BACK" },
      },
    },
    w2game2 = {
      lines = {
        { id = "w2gm2_shaman", when = { class = "SHAMAN" }, text = "No, he just likes the song. Is that how it is when you heal people for real? Do some of them only pretend to be hurt so you'll sing to them?" },
        { id = "w2gm2_default", text = "No, he just likes the song, I think. I don't mind, because a shaman shouldn't be stingy with leaves. There are lots of leaves." },
      },
      choices = { { text = "Keep singing, Puk.", next = "BACK" }, { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true,
          text = "I'm Puk. I'm always the shaman in the game, because the shaman keeps everybody alive, and Migi and Mogra are always nearly dead." },
        { id = "h_rocks", tags = { "news" }, when = { questDone = TODO_QUEST("Rocks to Rests") },
          text = "Thanks for the rocks. Mine's the round one by the wall, and it stays warm all afternoon, so I can sit and heal people for ages without my legs going to sleep." },
        { id = "h_shaman", when = { class = "SHAMAN" },
          text = "I'm Puk, and I'm going to be a shaman like you when I'm grown. In the game I'm already one, but I can only heal pretend wounds." },
      },
      again = {
        { id = "h_again", text = "Do you want to ask me something else? I don't mind." },
        { id = "h_again2", text = "Yes? I'm still listening, between turns." },
      },
      choices = {
        { text = "Why do you always play the shaman?", next = "shaman" },
        { text = "Don't you want to win sometimes?", next = "win" },
        { text = "What do you think of Migi and Mogra?", next = "friends" },
        { text = "Tell me about your grandmother.", next = "grandma" },
        { text = "Have you ever watched a real healer work?", next = "healers" },
        { text = "Do you want to see a real totem, Puk?", next = "totem", when = { class = "SHAMAN" } },
        { text = "Could you heal someone like me?", next = "undead", when = { race = "Scourge" } },
        { text = "What do you heal them with, in the game?", next = "w2game" },
        { text = "Take care of them, healer.", next = "END" },
      },
    },
    shaman = {
      lines = {
        { id = "sh_default", text = "My grandmother says the Warchief listened to the spirits until they listened back. He's a shaman, and he didn't win by hitting people the hardest. I think that's the best thing anyone can do." },
      },
      choices = {
        { text = "Do you hear the spirits, Puk?", next = "spirits" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    spirits = {
      lines = {
        { id = "sp_default", text = "Sometimes I think the wind says things when it comes over the Hold, but Brog says it's only wind. I'm going to ask the shamans in the Valley of Wisdom when I'm old enough, and they'll tell me who's right." },
        { id = "sp_shaman", when = { class = "SHAMAN" }, text = "Sometimes I think the wind says things when it comes over the Hold. You'd know, wouldn't you? You don't have to tell me, but you could nod if Brog's wrong." },
      },
      choices = {
        { text = "Keep listening. You'll hear it in time.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    win = {
      big = true,
      lines = {
        { id = "wi_default", text = "Sometimes, but if I stopped healing, everybody would lose their figures and the game would be over too soon. Mogra says healers never win wars, but my grandmother says nobody wins wars without them. Who's right?" },
      },
      choices = {
        { text = "Your grandmother. Keeping people alive matters most.", next = "BACK", reply = "I knew it! I'm going to tell Mogra right now, and she'll have to let me keep healing.", fx = { align = { light = 1 }, affinity = 1 } },
        { text = "Mogra. Sometimes you have to fight to win.", next = "BACK", reply = "Maybe, but if I stop healing, nobody's left to fight. I'll ask my grandmother again.", fx = { align = { light = -1 } } },
        { text = "I think you already know.", next = "BACK", fx = { trait = { witty = 1 } } },
      },
    },
    friends = {
      lines = {
        { id = "fr_default", text = "Migi is my best friend, even though he eats my crumbs, and Mogra is the cleverest person in Orgrimmar, but don't tell her because she'd be unbearable. Thra and Brog are nice too, mostly." },
      },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    grandma = {
      lines = { { id = "gm_default", text = "She's very old and she tells the best stories, but only at night, because she says stories are for when the work's done. She was in the camps, before the Warchief came, and she looked after the sick orcs there." } },
      choices = {
        { text = "What did she tell you about the camps?", next = "grandma_camps" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    grandma_camps = {
      lines = { { id = "gc_default", fx = { learn = { "internment" } }, text = "She says everybody was tired all the time, and sad, and nobody knew why, and the shamans had all forgotten how to talk to the spirits. Then the Warchief came, and he remembered, and she says that's when she knew things would be all right." } },
      choices = {
        { text = "How could the shamans have forgotten?", next = "grandma_lesson" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    grandma_lesson = {
      lines = { { id = "gl_default", text = "She says a long time ago the orcs did something bad with dark magic, and the spirits stopped listening, and it took a long time to say sorry. That's why I want to be a shaman, so I can keep saying sorry until they've forgiven us all the way." } },
      choices = {
        { text = "That's a good reason, Puk.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    healers = {
      lines = { { id = "he_default", text = "Once, in the Valley of Wisdom, when a grunt came back from the Barrens with a big cut on his arm. The shaman put her hands on it and said something to the water spirits, and the cut closed up, and I wasn't even scared." } },
      choices = {
        { text = "And you've been practicing ever since?", next = "healers_stick" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    healers_stick = {
      lines = { { id = "hs_default", text = "I made a totem out of a stick and some feathers, and I put it next to my rock in the game. It doesn't do anything yet, but Migi says his wolves feel better when it's there, and I think that counts." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    totem = {
      lines = { { id = "to_default", text = "Yes, please! Can I touch it? I won't break it, I promise, and I'll tell Mogra I saw a real one, and then she'll have to let me use my totem in the game properly." } },
      choices = {
        { text = "Go on. Gently, though.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "Totems aren't toys, Puk.", next = "BACK", fx = { trait = { stern = 1 } } },
      },
    },
    undead = {
      lines = { { id = "ud_default", text = "I don't know if pretend healing works on Forsaken. My grandmother says the Forsaken are hurt in a way that doesn't close, but I could try, if you sit by my rock and don't mind waiting a turn." } },
      choices = {
        { text = "I'll wait my turn. Thank you, Puk.", next = "BACK", fx = { affinity = 1 } },
        { text = "Some wounds can't be healed, child.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I'm Puk. I live with my grandmother near the Valley of Wisdom, and I play the war with my friends every day." } },
    advice = { { id = "tp_ad", text = "Heal your friends first, even if they're being rude. My grandmother says that's the hard part." } },
    thrall = { { id = "tp_thrall", next = "grandma_camps", text = "The Warchief is a shaman, like I'm going to be. My grandmother says he remembered what everybody else forgot." } },
    internment = { { id = "tp_intern", text = "My grandmother was in the camps. She doesn't like talking about it, except at night, and only a little." } },
    _none = { { id = "tp_none", text = "I don't know about that. Maybe the shamans in the valley know." } },
  },
}

---------------------------------------------------------------------------
-- Brog: the boy who plays the night elves because nobody else will.
---------------------------------------------------------------------------
P:NPC {
  key = "brog_kid", id = TODO_NPC("Brog"), name = "Brog",
  bible = "bibles/valley_of_wisdom_kids.md", role = "child", tier = "service",
  communities = { "orgrimmar" }, temper = { "stubborn", "earnest" }, values = { "fair", "honest" },
  notices = { "class", "wonder" },

  impression = {
    first = "He argues for the losing side of every game on purpose.",
    third = "{name} met Brog, the orc boy who plays the night elves in the children's game behind Grommash Hold.",
  },

  barks = {
    { id = "br_b_tree", text = "My tree can move one space, Migi, Mogra said so yesterday, and you can't say it can't just because it's eating your wolves!" },
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You came back! You can be on my side this time, because I'm the night elves again and they need all the help they can get." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. Don't step on the forest, and don't tell me who's winning, because I already know it isn't me." },
    { id = "br_g_default", text = "Careful, that pebble's a night elf, and she's hiding, so you're not supposed to see her." },
    { id = "br_g_back", when = { metBefore = true }, text = "You came back! Good, because I still say the war chief's rock is too tall, and nobody else will agree with me." },
    { id = "br_g_rocks", when = { questActive = TODO_QUEST("Rocks to Rests") }, text = "Are you getting rocks for Thra? Get some low ones, please, because the tall ones fall over when Migi leans on them." },
    { id = "br_g_done", when = { questDone = TODO_QUEST("Rocks to Rests") }, text = "You're the one who carried all the rocks! I got the one with the crack in it, but I don't mind, because it's where my tree stands." },
  },

  notice = {
    { id = "br_n_druid", cat = "class", when = { class = "DRUID" },
      text = "Are you a druid? The night elves have druids, my uncle says, so you must know whether trees can really walk, and if they can, you have to tell Mogra." },
    { id = "br_n_sky", cat = "wonder", when = { race = "Skyborne" },
      text = "Oh, so Mogra didn't make you up after all, and now I have to say sorry to her, which I hate doing." },
  },

  start = "br_hello",
  nodes = {
    br_hello = {
      hub = true,
      lines = {
        { id = "br_h_default", key = true,
          text = "I'm Brog, and I play the night elves, because somebody has to, and everybody else wants to be the Horde. They're losing right now, but that's only because Mogra keeps changing the rules about trees." },
        { id = "br_h_rocks", tags = { "news" }, when = { questDone = TODO_QUEST("Rocks to Rests") },
          text = "We've got real seats now, and a table for the figures, so nobody can kick the board over by accident, which Migi did twice. Thra said you carried every one of them yourself, and I believe her, because you look strong enough." },
        { id = "br_h_tauren", when = { race = "Tauren" },
          text = "I'm Brog, and I play the night elves. Are you a tauren? My uncle says your people are friends with the trees too, so you'd probably be on my side if you played." },
      },
      again = {
        { id = "br_h_again", text = "My elves are hiding, so I've got time for another question." },
        { id = "br_h_again2", text = "Nobody's moving till Migi finishes arguing, so you can ask whatever you want." },
      },
      choices = {
        { text = "You chose to play the night elves?", next = "br_elves" },
        { text = "Migi says you and Thra argue about the rocks.", next = "br_rocks" },
        { text = "Do trees really walk, Brog?", next = "br_trees" },
        { text = "Puk says the wind talks to him.", next = "br_wind" },
        { text = "Is that a bracelet you're braiding?", next = "br_bracelet" },
        { text = "I'm a druid. Some trees do walk.", next = "br_druid", when = { class = "DRUID" } },
        { text = "I've fought night elves in Ashenvale myself.", next = "br_fought", when = { faction = "Horde", minLevel = 20 } },
        { text = "Play fair, Brog.", next = "END" },
      },
    },
    br_elves = {
      lines = { { id = "br_el_l", text = "Nobody else would, and a war's no good with only one side, so I said I'd do it. Then I started to like them. They hide in the trees and wait, and they're cleverer than Migi's wolves, which isn't hard." } },
      choices = {
        { text = "Don't the others tease you for it?", next = "br_elves2" },
        { text = "Somebody has to be the enemy.", next = "br_elves2" },
        { text = "I have another question for you, Brog.", next = "BACK" },
      },
    },
    br_elves2 = {
      lines = { { id = "br_el2_l", text = "Migi calls me a tree-hugger, and Mogra says I'm a traitor when she's losing, but she gave me a walking tree, so she can't mean it. Is it wrong, do you think, for an orc to play the other side?" } },
      choices = {
        { text = "An orc should fight for the Horde, even in games.", next = "br_elves3", reply = "Migi says so too, and he's not usually right about things, but you sound like you mean it.", fx = { align = { order = 1 } } },
        { text = "It's your game. Play whoever you like.", next = "br_elves3", reply = "Ha, I knew it! I'm going to tell Mogra a real grown-up agrees with me.", fx = { align = { order = -1 } } },
        { text = "Why does it matter so much to you?", next = "br_elves3" },
      },
    },
    br_elves3 = {
      lines = { { id = "br_el3_l", text = "Both our uncles are in Ashenvale, mine and Mogra's, and they tell it differently, and I want to know which one's true. My uncle says the night elves were only protecting their trees, and that the forest was theirs first. He says it very quietly, so I think he means it." } },
      choices = {
        { text = "Your uncle sounds like a thoughtful orc.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else, then.", next = "BACK" },
      },
    },
    br_rocks = {
      lines = { { id = "br_ro_l", text = "Thra wants the war chief's rock to be the tallest, so the war chief can see the whole board, but I say the night elves need a rock too, for their moon pool. She says the night elves don't get furniture, and I say that's not fair, and then we argue till Mogra shouts." } },
      choices = {
        { text = "A moon pool?", next = "br_rocks2" },
        { text = "The night elves deserve a rock too.", next = "br_rocks2", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    br_rocks2 = {
      lines = {
        { id = "br_ro2_l", text = "My uncle says they have pools of water that shine at night, and they pray to the moon in them, so I use a puddle when it rains and a flat stone when it doesn't. Thra says flat stones are for the war chief, so we need more rocks, and that's the whole argument." },
        { id = "br_ro2_done", when = { questDone = TODO_QUEST("Rocks to Rests") }, text = "My uncle says they have pools that shine at night, so I used a puddle, but now I've got one of your flat rocks with a dip in the top, and it holds water. Thra says it's a waste of a good seat, but she let me keep it anyway." },
      },
      choices = {
        { text = "Thra seems to win most arguments.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "Let me ask you about something else, Brog.", next = "BACK" },
      },
    },
    br_trees = {
      lines = { { id = "br_tr_l", text = "My uncle says he saw one in Ashenvale, a tree as big as Grommash Hold that pulled its roots up and walked off, and three grunts ran away. Mogra doesn't believe it, but I do, because my uncle never tells stories, he hardly even talks." } },
      choices = {
        { text = "Does your uncle come home often?", next = "br_trees2" },
        { text = "Some things are true even if nobody believes them.", next = "BACK", reply = "That's what my uncle says, very quietly, when Mogra's uncle isn't there." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    br_trees2 = {
      lines = { { id = "br_tr2_l", text = "Only when the Warsong send him back for a rest, and then he sleeps a lot and doesn't want to play. He made me a little tree out of bark, though, and that's the one in the game that ate all Migi's wolves." } },
      choices = {
        { text = "A gift from Ashenvale. Keep it safe.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    br_wind = {
      lines = { { id = "br_wi_l", text = "Puk says that, but I've stood behind the Hold all afternoon and the wind only ever says whoosh. I don't tell him so too often, though, because he gets quiet and then he heals everybody but me." } },
      choices = {
        { text = "The shamans say the elements do speak.", next = "br_wind2" },
        { text = "You're right not to believe everything.", next = "br_wind2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    br_wind2 = {
      lines = {
        { id = "br_wi2_l", text = "Maybe they do, for shamans, but I'm not a shaman, so it's only wind to me, and that's all right. Puk can listen to the wind and I'll listen to my uncle, and we'll see which one's more use." },
        { id = "br_wi2_sh", when = { class = "SHAMAN" }, text = "You're a shaman, so you'd know, wouldn't you? Don't tell Puk I asked, but does it really talk, or does it just sort of feel like it does?" },
      },
      choices = {
        { text = "Be kind to Puk about it.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    br_bracelet = {
      lines = {
        { id = "br_bc_l", text = "It's a friendship bracelet, and I'm not telling who it's for, so you can stop looking. Thra says everybody should make one, and mine's got the best knots, because Mogra's come undone if you breathe on them." },
        { id = "br_bc_done", when = { questDone = TODO_QUEST("Rocks to Rests") }, text = "Thra said we should each make one for whoever carried the rocks, so we did. Whose did you pick? You don't have to say if it wasn't mine, but mine had the best knots." },
      },
      choices = {
        { text = "Who taught you to braid?", next = "br_bracelet2" },
        { text = "The knots do look strong.", next = "br_bracelet2", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    br_bracelet2 = {
      lines = { { id = "br_bc2_l", text = "My mother, with the leftover leather from her mending, but you mustn't tell Migi, because he says braiding is for babies. He's got one on his own arm that Thra made him, and he never takes it off, so he can't really mean it." } },
      choices = {
        { text = "Your secret's safe, Brog.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you, then.", next = "BACK" },
      },
    },
    br_druid = {
      lines = { { id = "br_dr_l", text = "I knew it, I knew they did! Would you tell Mogra, please, so she stops saying my uncle made it up? She'll believe you, because you're a druid and you're big." } },
      choices = {
        { text = "I'll tell her. The ancients are real.", next = "BACK", fx = { affinity = 2 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    br_fought = {
      lines = { { id = "br_fo_l", text = "You did? Did they hide in the trees and wait, like I do with mine? My uncle says they come out of nowhere, and you never see them till it's too late, and then they're gone again." } },
      choices = {
        { text = "They do. They fight hard for their forest.", next = "BACK", fx = { trait = { honest = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "br_tp_bg", text = "I'm Brog, I live in the Valley of Wisdom with my mother, and my uncle's in Ashenvale with the Warsong." } },
    advice = { { id = "br_tp_ad", text = "Hide your figures and wait, because the ones who charge first always lose first. Migi never learns that." } },
    warsong = { { id = "br_tp_ws", next = "br_trees", text = "My uncle's with the Warsong, same as Mogra's, but he tells it quieter than she does." } },
    _none = { { id = "br_tp_none", text = "I don't know about that, and I'm not going to pretend I do, like Mogra." } },
  },
}

---------------------------------------------------------------------------
-- Thra: the girl with the ideas, who wants rocks to sit on (Rocks to Rests).
---------------------------------------------------------------------------
P:NPC {
  key = "thra", id = TODO_NPC("Thra"), name = "Thra",
  bible = "bibles/valley_of_wisdom_kids.md", role = "child", tier = "quest",
  communities = { "orgrimmar" }, temper = { "cheerful", "eager" }, values = { "clever", "generous" },
  notices = { "class", "race" },

  impression = {
    first = "She had a job ready for me before I'd finished smiling at the game.",
    third = "{name} met Thra, the orc girl who thought up the children's war game behind Grommash Hold.",
  },

  barks = {
    { id = "th_b_rock", text = "Brog, the night elves don't get a rock, they've got the whole forest to sit in!" },
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You're back! Good, because Brog's cheating again and I need somebody grown up to tell him so, and you're the only one who listens." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. I'm busy running the game, so if you're not going to help, please stand somewhere that isn't the Barrens." },
    { id = "th_g_default", text = "Hey, you! I saw you smile at our game, so you've got time, I can tell." },
    { id = "th_g_back", when = { metBefore = true }, text = "Hey, you came back! I had another idea while you were gone, and it's a good one, honest." },
    { id = "th_g_active", when = { questActive = TODO_QUEST("Rocks to Rests") }, text = "Did you find the smooth ones out the front of the Hold? Flat on one side is best, if you can." },
    { id = "th_g_ready", when = { questReady = TODO_QUEST("Rocks to Rests") }, text = "How are you even holding all of those? Put them down, put them down, before you drop one on Puk!" },
    { id = "th_g_done", when = { questDone = TODO_QUEST("Rocks to Rests") }, text = "It's so nice not to sit in the dirt all day! Come and see where we put them." },
  },

  notice = {
    { id = "th_n_tauren", cat = "race", when = { race = "Tauren" },
      text = "You're a tauren, so you could carry three rocks at once, probably, or four, or one really big one for a table." },
    { id = "th_n_warrior", cat = "class", when = { class = "WARRIOR" },
      text = "You've got the arms for carrying, haven't you? Warriors always do, Mogra says, though she's never carried anything heavier than an opinion." },
  },

  start = "th_hello",
  nodes = {
    th_hello = {
      hub = true,
      lines = {
        { id = "th_h_default", key = true,
          text = "I'm Thra, and I made up the war, mostly, and the rules, and where the Barrens go, though Mogra says she did. This spot behind the Hold is perfect for the figures, but we've nothing to sit on except the dirt, and that's what stinks." },
        { id = "th_h_active", tags = { "news" }, when = { questActive = TODO_QUEST("Rocks to Rests") },
          text = "The rocks are out the front of Grommash Hold, the smooth ones, and medium-sized, so we can push them about ourselves once they're here. Don't bring any with sharp bits, because Migi will sit on one and cry, and then pretend he didn't." },
        { id = "th_h_done", tags = { "news" }, when = { questDone = TODO_QUEST("Rocks to Rests") },
          text = "Look at it now! We scooted the rocks round right where we wanted them, and the war chief's throne is at the top, and the flat one in the middle is the table for the figures. It's the best war camp in all of Orgrimmar, and you built it." },
        { id = "th_h_orc", when = { race = "Orc" },
          text = "I'm Thra, and I made up the war, mostly, and you're an orc, so you'd be good at it. We've a perfect spot behind the Hold for the figures, but nothing to sit on except the dirt, and it's horrible." },
      },
      again = {
        { id = "th_h_again", text = "I've got lots more ideas if you want one!" },
        { id = "th_h_again2", text = "What is it? Quick, before Mogra changes something." },
      },
      choices = {
        { text = "What do you need?", next = "th_need", when = { questBefore = TODO_QUEST("Rocks to Rests") } },
        { text = "I'll find you some rocks.", next = "BUSINESS", when = { questBefore = TODO_QUEST("Rocks to Rests") } },
        { text = "Here are your rocks, Thra.", next = "BUSINESS", when = { questReady = TODO_QUEST("Rocks to Rests") } },
        { text = "Migi says you found the war chief's throne.", next = "th_throne" },
        { text = "Mogra says you play whatever she tells you.", next = "th_mogra" },
        { text = "How did you think up the game?", next = "th_game" },
        { text = "Whose idea were the bracelets?", next = "th_bracelet", when = { questDone = TODO_QUEST("Rocks to Rests") } },
        { text = "I could carry more than any of you.", next = "th_strong", when = { race = { "Tauren", "Orc" } } },
        { text = "Good luck with your war, Thra.", next = "END" },
      },
    },
    th_need = {
      lines = { { id = "th_ne_l", text = "Rocks! Medium ones, smooth enough to sit on when we need a rest, and maybe a flat one for a table, so the figures don't get trodden into the Barrens. There are lots out the front of Grommash Hold, but they're too heavy for us, and Puk tried and nearly squashed his foot." },
      },
      choices = {
        { text = "Couldn't you just sit in the dirt?", next = "th_need2" },
        { text = "How many rocks do you need?", next = "th_need2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    th_need2 = {
      lines = { { id = "th_ne2_l", text = "Have you sat in it at midday? It's cold in the morning and hot in the afternoon, and Mogra sits on the map by accident and rubs out Ashenvale. Eight would do it, I think: one each, and a table, and the throne, and a spare, since Brog will want one for his night elves." } },
      choices = {
        { text = "Children ought to learn to make do.", next = "th_need3", reply = "Making do is what we've been doing, and look at Migi's knees.", fx = { align = { order = 1 } } },
        { text = "A good camp needs good seats. Fair enough.", next = "th_need3", reply = "That's exactly what I said! You understand war camps.", fx = { align = { order = -1 } } },
        { text = "Brog gets a spare one? How come?", next = "th_need3" },
      },
    },
    th_need3 = {
      lines = { { id = "th_ne3_l", text = "He says the night elves need a rock for their moon pool, and I say they've got a whole forest, but he won't stop, and he's nice really, so he can have the spare. Just don't tell him I said he's nice, because then he'll want two." } },
      choices = {
        { text = "I'll fetch your rocks.", next = "BUSINESS", when = { questBefore = TODO_QUEST("Rocks to Rests") } },
        { text = "Let me take this another way, Thra.", next = "BACK" },
      },
    },
    th_throne = {
      lines = { { id = "th_th_l", text = "I did! It was round the back of the Hold under some old crates, and it's got a flat top like a real seat, so I said that's the war chief's, and everybody had to help carry it. Migi said he found it first, but he was eating at the time, so he can't have." } },
      choices = {
        { text = "Who gets to sit on it?", next = "th_throne2" },
        { text = "A throne for a war chief. Very proper.", next = "th_throne2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    th_throne2 = {
      lines = { { id = "th_th2_l", text = "Whoever's war chief that day, and that's meant to take turns, but Migi sits on it whenever nobody's looking, so we made a rule that you have to be sitting there when the game starts. Now he comes really early, which is the only time he's ever early for anything." } },
      choices = {
        { text = "Does the real Warchief share his seat?", next = "th_throne3" },
        { text = "I had something else on my mind, Thra.", next = "BACK" },
      },
    },
    th_throne3 = {
      lines = { { id = "th_th3_l", text = "I don't think anybody else sits in it, but Thrall listens to everybody, my father says, even peons, so it's sort of like sharing. I made the throne rock low enough that you can talk to whoever's on it without shouting." } },
      choices = {
        { text = "That's wiser than you know.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    th_mogra = {
      lines = { { id = "th_mo_l", text = "She says that, but I make up the rules and she just remembers them and shouts them louder, which isn't the same thing at all. I let her be general because she likes it so much, and because she's the only one Migi listens to when he starts charging." } },
      choices = {
        { text = "Shouldn't the one who made the game lead it?", next = "th_mogra2" },
        { text = "You let her? Clever.", next = "th_mogra2", fx = { trait = { witty = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    th_mogra2 = {
      big = true,
      lines = { { id = "th_mo2_l", text = "Brog says that too, and he says I should make a rule that the one with the ideas is in charge. But Mogra's better at telling people what to do, and I'm better at thinking of things, so isn't it best if we both do what we're good at?" } },
      choices = {
        { text = "Yes. Each to their own strength, like a good warband.", next = "BACK", reply = "Right! Mogra can shout, and I'll think, and Migi can charge, and Puk can heal everybody.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "No. Whoever has the ideas should hold the reins.", next = "BACK", reply = "Maybe, but if I said so, Mogra would shout for a week. I'll keep it as a secret rule.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    th_game = {
      lines = { { id = "th_ga_l", text = "From listening to the grunts by the Hold, when they talk about the Barrens and Ashenvale and the Crossroads, and I drew it all in the dirt so we'd know where everything goes. Migi did the wolves and Brog wanted night elves, so I made up hiding, and then it just kept growing." } },
      choices = {
        { text = "What happens when somebody wins?", next = "th_game2" },
        { text = "You should be a strategist one day.", next = "BACK", reply = "That's what Brog says, but I'd rather be the one who makes the rules." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    th_game2 = {
      lines = { { id = "th_ga2_l", text = "Then we stop and eat, because that's Migi's favourite rule, and then we start again with the sides swapped, which is my rule, so nobody's always the Alliance. Except Brog, because Brog always wants the night elves no matter what." } },
      choices = {
        { text = "Swapping sides is a fair rule.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else, then.", next = "BACK" },
      },
    },
    th_bracelet = {
      lines = { { id = "th_bc_l", text = "Mine, of course! You carried all those rocks, so I said we should each make you something, and a bracelet was all we could think of that didn't cost anything. Brog's has the best knots, but don't tell him I said so, because he'll be insufferable." } },
      choices = {
        { text = "I'll wear it gladly, Thra.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    th_strong = {
      lines = {
        { id = "th_st_l", text = "I knew it, I could tell the minute I saw you! Grunts always carry things two at a time just to show off, and I bet you could do it with rocks." },
        { id = "th_st_tauren", when = { race = "Tauren" }, text = "I knew it, you're the biggest person who's ever stopped to watch our game! You could carry the whole throne rock under one arm, I bet, and Migi on the other." },
      },
      choices = {
        { text = "Show me where you want them.", next = "BUSINESS", when = { questBefore = TODO_QUEST("Rocks to Rests") } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "th_tp_bg", text = "I'm Thra, I live in the Valley of Wisdom, and I make up games, and I'm the best at it, whatever Mogra says." } },
    advice = { { id = "th_tp_ad", text = "If you want people to do something, make it a rule and give it a good name, and then they'll do it." } },
    _none = { { id = "th_tp_none", text = "I don't know about that, but I could make up a game about it, if you want." } },
  },
}
