-- Stormwind folk the roster scan found missing (part 3): Miss Danna and four of her pupils on their
-- tour, the boys of the streets and canals, and the Dwarven District's smith, hunter trainers and
-- the last of the Thistlenettle mining company. Voice: bibles/missed_b.md
local P = RPGDialogueAPI:Pack("rpgd.stormwind")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Miss Danna: school mistress leading her class from the Cathedral to the Keep to the Valley of Heroes.
P:NPC {
  key = "miss_danna", id = TODO_NPC("Miss Danna"), name = "Miss Danna", title = "School Mistress", gender = "female",
  bible = "bibles/missed_b.md", role = "scholar", tier = "service",
  communities = { "stormwind" }, temper = { "patient", "proper" }, values = { "learning", "loyal" },
  notices = { "paladin", "wonder" },
  impression = {
    first = "Miss Danna leads a string of schoolchildren through Stormwind and teaches the city's history at every corner, whether they are listening or not. She has the calm of someone who has been asked the same question a hundred times today.",
    third = "{name} met Miss Danna, the school mistress who walks her pupils around Stormwind's great sights.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Good day to you again. Children, say good day; this is the {class} I told you about." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Good day. Children, stay close to me, please, and do not wander off towards the {class}." },
    { id = "g_default", text = "Good day to you. Children, stand to one side, please, and let the {class} pass; we do not block the road." },
    { id = "g_back", when = { metBefore = true }, text = "Good day again. We have lost nobody since you last saw us, which I count a successful outing." },
  },
  notice = {
    { id = "n_holy", cat = "paladin", when = { class = { "PALADIN", "PRIEST" }, race = { "Human", "Dwarf" } },
      text = "Children, look here. This is one of those who train behind the Cathedral's walls, about whom we were speaking not an hour ago." },
    { id = "n_far", cat = "wonder", when = { race = { "NightElf", "Gnome" } },
      text = "Children, it is not polite to stare. Our allies have come a very long way to stand with Stormwind, and we shall be reading about their homelands next month." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "I am Miss Danna, and these are my pupils. We are walking to the Cathedral of Light, the gate of the Keep and the Valley of Heroes, so that they may see with their own eyes what they have only met in books." },
      },
      again = {
        { id = "h_again", text = "Was there something further? Twain, hands to yourself, please." },
        { id = "h_again2", text = "Yes? I can spare a moment while they catch their breath." },
      },
      choices = {
        { text = "What do you teach them at the Keep?", next = "keep" },
        { text = "Do they listen?", next = "listen" },
        { text = "Which of the sights do they like best?", next = "best" },
        { text = "How did you come to teach?", next = "x_teach" },
        { text = "Children shouldn't hear about the wars so young.", next = "x_stance" },
        { text = "I'm a priest. The Cathedral is a fine stop.", next = "x_priest", when = { class = "PRIEST" } },
        { text = "Have you ever lost a pupil on one of these walks?", next = "e3_lost" },
        { text = "Where do you hold lessons on ordinary days?", next = "q7_room" },
        { text = "Your pupils keep staring at me.", next = "q7_speak" },
        { text = "I won't keep your class, Miss Danna.", next = "END" },
      },
    },
    keep = {
      lines = { { id = "k_default", text = "I teach them that the old castle was destroyed by the Horde in the First War, and that the Keep was raised upon its ruins when our people came home. I want them to understand that every stone they walk on was laid by somebody who refused to give the city up." } },
      choices = {
        { text = "And what of the young king?", next = "king" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    king = {
      lines = { { id = "ki_default", text = "King Anduin is hardly older than my eldest pupils, and they know it, which makes him far more interesting to them than any dead hero. I tell them he does his lessons too, and I very much hope that is true." } },
      choices = { { text = "I expect Lord Bolvar sees to it. Something else.", next = "BACK" } },
    },
    listen = {
      lines = { { id = "l_default", text = "One in four, on a good day, and it is never the same one twice. Pat asks questions, Steven asks only about the Mage Tower, and I have learned that what a child seems to ignore at nine comes back to him at nineteen." } },
      choices = { { text = "Then it's worth the walking. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    best = {
      lines = {
        { id = "b_default", text = "The Valley of Heroes, always. They stand beneath the statues with their mouths open, and for a moment even Twain is silent, and then I tell them each to prepare a report on one of those heroes and the spell is broken." },
        { id = "b_hero", when = { minLevel = 40 }, text = "The Valley of Heroes, though I think today it may be you. They have been whispering about your armour since the bridge, and I should be grateful if you would look suitably heroic for a moment longer." },
      },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    x_teach = {
      lines = {
        { id = "x_teach_l0", text = "My own teacher died in the First War, when the Horde came over the hills to Goldshire. I was ten, and I decided someone ought to remember what she knew." },
      },
      choices = {
        { text = "You were in the First War?", next = "x_teach2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    x_teach2 = {
      lines = {
        { id = "x_teach2_l0", text = "As a child, yes, and we fled to Lordaeron on the refugee ships when the old city fell. I learned my letters in a camp in Southshore, from a priest who wrote them in the sand." },
      },
      choices = {
        { text = "And you came back.", next = "x_teach3" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    x_teach3 = {
      lines = {
        { id = "x_teach3_l0", text = "With the first families who rebuilt, yes, and I opened a schoolroom before the city had a roof on it. These children have never known Stormwind without walls, and I mean them to know why they matter." },
      },
      choices = {
        { text = "They're lucky to have you. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    x_stance = {
      lines = {
        { id = "x_stance_l0", text = "Some parents say so, and I do understand them. But the children see soldiers on every street and hear of Westfall at supper, and they need words for what they see." },
      },
      choices = {
        { text = "Teach them the truth. They'll need it.", next = "BACK", reply = "Gently, yes, but truthfully. That's my aim.", fx = { align = { light = -1 } } },
        { text = "Let them be children a while longer.", next = "BACK", reply = "I try to do both, and some days I manage it.", fx = { align = { light = 1 } } },
      },
    },
    x_priest = {
      lines = {
        { id = "x_priest_l0", text = "It's their favourite stop, because Brother Kristoff lets them ring the small bell. If you see us there, tell them something about the Light, because they'll listen to you before me." },
      },
      choices = {
        { text = "I'll be glad to. Something else.", next = "BACK" },
      },
    },
    e3_lost = {
      lines = {
        { id = "e3_lost_l0", text = "Once, for the better part of an hour, and it was Steven, whom I found halfway up the ramp of the Mage Tower asking an apprentice for lessons. Since then I count them at every corner, aloud, and the children have learned to answer to their numbers like recruits." },
      },
      choices = {
        { text = "Which number is Twain?", next = "e3_lost2" },
        { text = "Counting aloud sounds wise.", next = "BACK" },
      },
    },
    e3_lost2 = {
      lines = {
        { id = "e3_lost2_l0", text = "Seven, and he insists it is lucky, though I chose it because it falls just behind Pat, who reports everything he does. Teaching, you will find, is mostly a matter of where one places the children." },
      },
      choices = {
        { text = "Spoken like a general. Something else.", next = "BACK" },
        { text = "Poor Twain never stood a chance.", next = "BACK" },
      },
    },
    q7_room = {
      lines = {
        { id = "q7_room_l0", text = "In two rooms behind the Cathedral that the Church lends me, so long as the children are quiet during services, which they are, mostly. I have eleven slates, nine books and a map of the Eastern Kingdoms with Stormwind drawn rather larger than it truly is." },
      },
      choices = {
        { text = "An old map, then?", next = "q7_room2" },
        { text = "Nine books for a whole class is very few.", next = "BACK", reply = "Very few, so the children share them in pairs, which teaches them patience as well as letters." },
      },
    },
    q7_room2 = {
      lines = {
        { id = "q7_room2_l0", text = "Drawn before the Second War, so Lordaeron is still painted as a kingdom upon it. Pat asked me last week whether it still is one, and I found that I had to think a long while before I answered him." },
      },
      choices = {
        { text = "What did you tell him?", next = "BACK", reply = "I told him that the map shows what was, and that our part is to remember it honestly, which is not the same as pretending." },
        { text = "A hard question from a small boy. I'll ask another.", next = "BACK" },
      },
    },
    q7_speak = {
      lines = {
        { id = "q7_speak_l0", text = "You must forgive them, because you are more interesting than any statue. Would you tell them, in one sentence, where you come from? It would be worth a week of my lessons." },
      },
      choices = {
        { text = "From Ironforge, under the mountain.", next = "q7_speak2", when = { race = "Dwarf" }, reply = "Look, children, a real dwarf of Ironforge, and you may close your mouths now." },
        { text = "From Gnomeregan, once, before it fell.", next = "q7_speak2", when = { race = "Gnome" }, reply = "There, children, that is a sentence you will remember longer than anything I say today." },
        { text = "From Teldrassil, far across the sea.", next = "q7_speak2", when = { race = "NightElf" }, reply = "Across the sea, children, from a tree taller than the Cathedral, and that is not a story." },
        { text = "From a farm in Elwynn, like many of you.", next = "q7_speak2", when = { race = "Human" }, reply = "Do you hear that? Heroes come from farms, and so may you." },
        { text = "I'd rather not speak to a crowd.", next = "q7_speak2", fx = { trait = { reserved = 1 } }, reply = "Then a wave will do, and I shall tell them you are modest, which is a lesson in itself." },
      },
    },
    q7_speak2 = {
      lines = {
        { id = "q7_speak2_l0", text = "Thank you. Twain will pretend he wasn't listening and then tell his mother every word of it at supper, and that is how I know a lesson has worked." },
      },
      choices = {
        { text = "Then I'm glad to have helped.", next = "BACK" },
        { text = "Twain hears more than he lets on. One more thing.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I have taught Stormwind's children their letters and their history for many years, and I walk them round the city every season." } },
    advice = { { id = "tp_advice_x", text = "Answer a child's question honestly, and you'll find you have to know a great deal more than you thought." } },
    _none = { { id = "tp_none", text = "That, I fear, is outside my lessons. The royal library would be the place to enquire." } },
  },
}

-- Mikey: one of Miss Danna's pupils; tired of walking, tired of being poked.
P:NPC {
  key = "mikey_sw", id = TODO_NPC("Mikey"), name = "Mikey", gender = "male",
  bible = "bibles/missed_b.md", role = "child", tier = "service",
  communities = { "stormwind" }, temper = { "grumbling" }, values = { "fairness" },
  notices = { "wonder" },
  impression = {
    first = "Mikey trails at the back of Miss Danna's class and has a complaint ready about the walking, the lessons and the boy behind him. He cheered up at once when I asked what he thought.",
    third = "{name} met Mikey, a schoolboy on Miss Danna's tour of Stormwind.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Hello! You're nice, and you're not poking me, so you can walk with us if you like." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ugh, you. You're nearly as annoying as Twain, and he's very annoying." },
    { id = "g_default", text = "Hello. We've been walking forever, and Twain keeps poking me, and Miss Danna won't do anything about it." },
    { id = "g_back", when = { metBefore = true }, text = "Oh, hi! We're still walking, and he's still poking me." },
  },
  notice = {
    { id = "n_gnome", cat = "wonder", when = { race = "Gnome" },
      text = "You're not much bigger than me! Do you have to go to school too, or do gnomes already know everything?" },
  },
  start = "hello",
  nodes = {
    yhouse = {
      lines = {
        { id = "ymikeysw1", text = "It's in the Trade District, above my dad's shop, where he sells candles and lamp oil. It smells like wax all the time, and my mum says that's better than smelling like the canals, which is what Twain's house smells like." },
        { id = "ymikeysw2", when = { race = "Gnome" }, text = "Dad says gnomes make the best lamps, ones that don't even need oil. Is that true? He'd want to know." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    yfriend = {
      lines = {
        { id = "ymikeysw3", text = "Steven, because he wants to be a mage and he tells me about the Mage Tower. He says when he's a mage he'll turn Twain into something quiet. I'd like that, but I'd want him to be a toad, not a sheep." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ygrow = {
      lines = {
        { id = "ymikeysw4", text = "A guard, so I can tell people what to do. Then I'd tell Twain to stop poking people, and he'd have to, because guards are in charge. Dad says that's not what guards are for, though." },
      },
      choices = {
        { text = "What are guards for?", next = "yguards" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    yguards = {
      lines = {
        { id = "ymikeysw5", text = "Dad says they're for keeping everybody safe, even the ones who poke. I think the ones who poke should have to stand in the corner first. What do you think?" },
      },
      choices = {
        { text = "Guards should punish rule-breakers. Fair is fair.", next = "BACK", reply = "That's right! I'm going to tell Dad you agreed with me.", fx = { align = { order = 1 } } },
        { text = "Guards protect everyone, even the annoying ones.", next = "BACK", reply = "Hmm. That sounds like what Dad would say. I'll think about it.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I'm Mikey. We have to go and look at the Cathedral and the Keep and the statues, and then we have to write about them, which is the worst part." },
      },
      again = {
        { id = "h_again", text = "I'm not supposed to stop for long, so be quick." },
        { id = "h_again2", text = "Quick, before Miss Danna looks round!" },
      },
      choices = {
        { text = "Is Twain bothering you again?", next = "poke" },
        { text = "You don't like the tour?", next = "tour" },
        { text = "What will you write about for Miss Danna?", next = "x_write" },
        { text = "You should tell Twain to stop, yourself.", next = "x_stance" },
        { text = "What's your house like?", next = "yhouse" },
        { text = "Who's your best friend in class?", next = "yfriend" },
        { text = "What will you be when you grow up?", next = "ygrow" },
        { text = "What's the best thing your dad sells?", next = "e3_candle" },
        { text = "What would you eat, if you could?", next = "q7_food" },
        { text = "Sore feet? Try carrying armour all day.", next = "q7_heavy" },
        { text = "Chin up, Mikey. It's nearly over.", next = "END" },
      },
    },
    poke = {
      lines = { { id = "p_default", text = "Twain found a stick by the canal, and I'm always in front of him in the line. I told Miss Danna, and she said \"Twain, hands to yourself,\" and a stick isn't hands, so he didn't stop." } },
      choices = {
        { text = "Have you tried walking behind him?", next = "behind" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    behind = {
      lines = { { id = "b_default", text = "Oh! No, I haven't, and then I'd be the one at the back, wouldn't I? I'm going to find a stick as well, only don't tell Miss Danna it was your idea." } },
      choices = { { text = "It wasn't my idea. Something else.", next = "BACK" } },
    },
    tour = {
      lines = { { id = "t_default", text = "The statues are good, because one of them has a huge hammer, and the Keep's all right. But she talks at every single one, and my feet hurt, and we never go anywhere with food." } },
      choices = { { text = "Heroes get sore feet too. Something else.", next = "BACK", reply = "Do they? Nobody puts that in the history books." } },
    },
    x_write = {
      lines = {
        { id = "x_write_l0", text = "The hammer statue, because it's the biggest, and I'll say he hit a dragon with it. Miss Danna will say that's not true, but she said write what we liked." },
      },
      choices = {
        { text = "Clever. Something else.", next = "BACK" },
      },
    },
    x_stance = {
      lines = {
        { id = "x_stance_l0", text = "I did tell him, and he said make me. He's taller than me, only a bit." },
      },
      choices = {
        { text = "Stand up to him, Mikey. Bullies back down.", next = "BACK", reply = "All right, but if he pokes me again I'm telling you.", fx = { align = { honor = 1 } } },
        { text = "Just stay out of his way.", next = "BACK", reply = "I've been doing that, and it isn't working.", fx = { align = { honor = -1 } } },
      },
    },
    e3_candle = {
      lines = {
        { id = "e3_candle_l0", text = "The big beeswax ones that go in the Cathedral, because they smell like honey and they cost a whole silver each. I'm not allowed to touch them, but I'm allowed to sweep up the drips, and I keep the best drips in a tin." },
      },
      choices = {
        { text = "What do you do with the drips?", next = "e3_candle2" },
        { text = "A whole silver for a candle is a lot.", next = "BACK" },
      },
    },
    e3_candle2 = {
      lines = {
        { id = "e3_candle2_l0", text = "I melt them on the stove and make tiny candles for my room, only they never stay lit because the wicks are thread. Dad says I'll be a candlemaker one day, but I still think I'd rather be a guard." },
      },
      choices = {
        { text = "You could be both. Something else.", next = "BACK" },
        { text = "Use proper wick next time.", next = "BACK" },
      },
    },
    q7_food = {
      lines = {
        { id = "q7_food_l0", text = "Pie, from the baker near the Trade District gate, the one with the gravy that runs out when you bite it. Miss Danna says we'll eat at the Cathedral, but the brothers only have bread, and it's the hard kind." },
      },
      choices = {
        { text = "What's the best pie you've ever had?", next = "q7_food2" },
        { text = "Hard bread is good for your teeth, Mikey.", next = "BACK", reply = "The brothers say so, and their teeth don't look that good." },
      },
    },
    q7_food2 = {
      lines = {
        { id = "q7_food2_l0", text = "Pork and apple, on Dad's name day, and he bought me two and I was sick after the second one, but it was worth it. Mum says that's what Dad says about the tavern, and then they look at each other." },
      },
      choices = {
        { text = "Worth it is worth it, Mikey.", next = "BACK" },
        { text = "Maybe just the one pie next time.", next = "BACK" },
      },
    },
    q7_heavy = {
      lines = {
        { id = "q7_heavy_l0", text = "Is it really heavy? Do guards carry armour as heavy as yours, and do you get tired, or do you get used to it?" },
      },
      choices = {
        { text = "You get used to it, eventually.", next = "q7_heavy2", fx = { trait = { patient = 1 } }, reply = "Eventually is a long time, but I suppose I'll be big by then." },
        { text = "Every single day, and I never complain.", next = "q7_heavy2", fx = { trait = { witty = 1 } }, reply = "You're complaining a bit now, though, aren't you?" },
        { text = "I wear robes, so no.", next = "q7_heavy2", when = { class = { "MAGE", "PRIEST", "WARLOCK" } }, reply = "Robes! That's cheating, and I'm going to tell Steven." },
      },
    },
    q7_heavy2 = {
      lines = {
        { id = "q7_heavy2_l0", text = "Then I'm going to carry my schoolbag like it's armour, and I won't complain about my feet, at least not until the statues. If I'm going to be a guard I should start now, shouldn't I?" },
      },
      choices = {
        { text = "Start now. Stand tall, Mikey.", next = "BACK" },
        { text = "Start after lunch, perhaps. What else?", next = "BACK" },
      },
    },
  },
  topics = {
    twain = { { id = "ymikeysw6", text = "He pokes me with a stick. He says it's funny. It's not." } },
    steven = { { id = "ymikeysw7", text = "My best friend. He wants to be a mage." } },
    background = { { id = "tp_bg", text = "I'm in Miss Danna's class, and I'm the second fastest runner in it, when we're allowed to run." } },
    _none = { { id = "tp_none", text = "I don't know. We haven't done that one at school yet." } },
  },
}

-- Pat: Miss Danna's keenest pupil; asks about the paladins.
P:NPC {
  key = "pat_sw", id = TODO_NPC("Pat"), name = "Pat", gender = "female",
  bible = "bibles/missed_b.md", role = "child", tier = "service",
  communities = { "stormwind" }, temper = { "eager" }, values = { "learning" },
  notices = { "paladin" },
  impression = {
    first = "Pat walks at the front of Miss Danna's class and is the only one of them who wants the lesson to go on longer. She asked me three questions before I had answered the first.",
    third = "{name} met Pat, a curious schoolgirl on Miss Danna's tour of Stormwind.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "There you are! I've decided my report might be about you, if you tell me enough." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh. It's you. I don't want to ask you any questions today, thank you." },
    { id = "g_default", text = "Hello! Are you an adventurer, and have you been outside the walls, and did you see any gnolls?" },
    { id = "g_back", when = { metBefore = true }, text = "It's you! I thought of four more questions after you went away." },
  },
  notice = {
    { id = "n_paladin", cat = "paladin", when = { class = "PALADIN" },
      text = "You're a paladin, aren't you? Miss Danna says you train in the Cathedral, and I asked if it was true, and it is!" },
  },
  start = "hello",
  nodes = {
    d6_class = {
      lines = { { id = "d6_class_a", text = "Andi, who likes statues, and Geoff, who wants to hit everything with a stick, and Jimmy and Twain, who just want to go home. I'm the only one who's written down everything Miss Danna's said, so they'll all want to copy me later, and I'll let them, probably." } },
      choices = {
        { text = "What's Miss Danna like?", next = "d6_class2" },
        { text = "Make them ask nicely first.", next = "BACK", reply = "I will. Geoff will have to say please twice, because he laughed at my handwriting." },
        { text = "Ask me something else.", next = "BACK" },
      },
    },
    d6_class2 = {
      lines = { { id = "d6_class2_a", text = "She knows the name of every statue and every street, and she never says a question is silly, even Geoff's. She told us her own teacher died in the First War when the old city burned, and that's why she makes us learn it properly, so it's remembered by somebody." } },
      choices = {
        { text = "That's a good reason to teach.", next = "BACK", fx = { affinity = 1 } },
        { text = "What else are you curious about?", next = "BACK" },
      },
    },
    d6_grow = {
      lines = { { id = "d6_grow_a", text = "A scholar in the Royal Library, so I can read everything, or a priest, so I can find out what the Light really is. Miss Danna says I can be both, because the priests read all the time, but nobody's told me what the Light feels like yet." } },
      choices = {
        { text = "I'm a paladin. Ask me what the Light feels like.", next = "d6_grow2_g", when = { class = "PALADIN" } },
        { text = "Some say it feels like warmth.", next = "d6_grow2" },
        { text = "You'll find out one day.", next = "d6_grow2" },
      },
    },
    d6_grow2 = {
      lines = {
        { id = "d6_grow2_a", text = "Everybody says so, and it's either true or they're all copying each other. When I'm a priest I'll write it down properly, so the next girl who asks gets a real answer." },
      },
      choices = {
        { text = "Write it down well, Pat.", next = "BACK" },
        { text = "What else would you like to ask?", next = "BACK" },
      },
    },
    d6_grow2_g = {
      lines = {
        { id = "d6_grow2_pal", when = { class = "PALADIN" }, text = "Really? Is it warm, or bright, or is it like when you know the answer before the teacher finishes asking? Say it slowly so I can remember it for my report, because a real paladin's worth more than three statues." },
      },
      choices = {
        { text = "Write it down well, Pat.", next = "BACK" },
        { text = "What else would you like to ask?", next = "BACK" },
      },
    },

    pst_stockade = {
      lines = {
        { id = "pst_stockade_l", narr = "Her eyes go round, and she glances back to make sure Miss Danna isn't listening.", text = "Only from the bridge! Miss Danna won't take us any closer, because there was a riot in there and the guards still haven't got all of it back. My cousin says the prisoners are led by a man called Bazil Thredd, and he's got a hundred knives hidden in his beard. I don't think that's true, but I'd still like to see." },
      },
      choices = {
        { text = "Why do you want to see a prisoner?", next = "pst_see" },
        { text = "What do you think the prisoners did?", next = "pst_did" },
        { text = "Prisoners belong behind bars, Pat. That keeps everyone safe.", next = "pst_bars", fx = { align = { order = 1 } } },
        { text = "Some of those prisoners are just poor folk, Pat.", next = "pst_poor", fx = { align = { order = -1 } } },
        { text = "Let's talk about something else, Pat.", next = "BACK" },
      },
    },
    pst_see = {
      lines = { { id = "pst_see_l", text = "Everybody says prisoners are monsters, and I want to know if they look like monsters or just like people. Miss Danna says a good report needs a first-hand source. I think a prisoner would be a very first-hand source." } },
      choices = {
        { text = "That's a very good point.", next = "BACK", reply = "I know! I'm going to ask Miss Danna again tomorrow, but politely this time.", fx = { affinity = 1 } },
        { text = "I'd like to ask about something else.", next = "BACK" },
      },
    },
    pst_did = {
      lines = { { id = "pst_did_l", text = "Stealing, mostly, and fighting in taverns, and some of them were Defias. My mum says the Defias used to build things for the city, and then they didn't get paid, and then they got angry. I asked if that meant the city did something wrong first, and she told me to eat my supper." } },
      choices = {
        { text = "That was a fair question to ask.", next = "BACK", reply = "I thought so too! Grown-ups never like the fair questions.", fx = { affinity = 1 } },
        { text = "Let's talk about something different.", next = "BACK" },
      },
    },
    pst_bars = {
      lines = { { id = "pst_bars_l", text = "The guard on the bridge said that too, and he had a very big sword, so I suppose he knows. I'm still glad they get bread, though. Miss Danna says even prisoners get bread, and I think that's right." } },
      choices = {
        { text = "Bread is only fair.", next = "BACK", reply = "See? You're nice. I'm putting you in my report, probably.", fx = { affinity = 1 } },
        { text = "Something else, then.", next = "BACK" },
      },
    },
    pst_poor = {
      lines = { { id = "pst_poor_l", text = "That's nearly what my mum says! But then why are they in the Stockade and not in a house? If they're only poor, the city could give them a house instead, couldn't it? I'm going to put that in my report and see what Miss Danna does." } },
      choices = {
        { text = "I'd love to see her face.", next = "BACK", reply = "Me too! I'll tell you if she goes red.", fx = { affinity = 1 } },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I'm Pat, and I'm in Miss Danna's class. We're seeing the whole city today, and I've got to give a report on one of the heroes in the Valley, and I haven't decided which one." },
      },
      again = {
        { id = "h_again", text = "Can I ask you something now, or do you want another turn?" },
        { id = "h_again2", text = "I'll trade you a question for a question, that's fair." },
      },
      choices = {
        { text = "Have you ever seen the Stockade, Pat?", next = "pst_stockade" },
        { text = "Which heroes are you choosing between?", next = "heroes" },
        { text = "What have you liked best so far?", next = "best" },
        { text = "You ask a lot of questions, Pat.", next = "questions" },
        { text = "What would you ask a real hero?", next = "x_ask" },
        { text = "Heroes who never came back aren't worth a report.", next = "x_stance" },
        { text = "I've been to Ironforge. The gryphon riders are real.", next = "x_dwarf", when = { race = "Dwarf" } },
        { text = "Who else is in Miss Danna's class?", next = "d6_class" },
        { text = "What do you want to be when you're grown?", next = "d6_grow" },
        { text = "Do you write down everything you learn?", next = "e3_notes" },
        { text = "Good luck with your report.", next = "END" },
      },
    },
    heroes = {
      lines = { { id = "he_default", text = "Alleria Windrunner, because she has a bow and she's an elf, or Kurdran Wildhammer, because he rode a gryphon. Everybody else is going to pick the ones with swords, and I don't want mine to be the same." } },
      choices = {
        { text = "What happened to those heroes?", next = "happened" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    happened = {
      lines = { { id = "ha_default", text = "They went through the Dark Portal to stop the Horde on the other side, and they never came back, and nobody knows what became of them. Miss Danna says that's why they have statues, so that we remember them even without knowing the end." } },
      choices = { { text = "That's worth a good report. Something else.", next = "BACK" } },
    },
    best = {
      lines = {
        { id = "b_default", text = "The Cathedral, because the ceiling goes up so far you can't see the top properly. I asked if the paladins really train in there, and Miss Danna said the priests do as well, and they study great truths." },
        { id = "b_priest", when = { class = "PRIEST" }, text = "The Cathedral, where you come from! Is it true you study great truths in there, and are they written down, and could I read one?" },
      },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    questions = {
      lines = { { id = "q_default", text = "Miss Danna says that too, but she always answers them. I think if you don't ask, you just have to believe whatever Twain tells you, and Twain makes things up." } },
      choices = { { text = "Keep asking, then. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    x_ask = {
      lines = {
        { id = "x_ask_l0", text = "Whether they were scared, because everyone says heroes aren't scared, and I don't believe it. I'd be scared, and I'd still go." },
      },
      choices = {
        { text = "That's what makes a hero. Something else.", next = "BACK" },
      },
    },
    x_stance = {
      lines = {
        { id = "x_stance_l0", text = "Miss Danna says they're worth more, because they stopped the Horde from coming back. Twain says they're just lost." },
      },
      choices = {
        { text = "They gave everything. Write about them.", next = "BACK", reply = "I'm going to! Every one of them, in my best letters.", fx = { align = { honor = 1 } } },
        { text = "Choose someone who won and came home.", next = "BACK", reply = "Like who? Oh, I'll have to think.", fx = { align = { honor = -1 } } },
      },
    },
    x_dwarf = {
      lines = {
        { id = "x_dwarf_l0", text = "Really? Did you see the gryphons, like the one Kurdran rode, and do they bite? Tell me quickly before Miss Danna moves us on." },
      },
      choices = {
        { text = "They don't bite friends. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    e3_notes = {
      lines = {
        { id = "e3_notes_l0", text = "Yes, in a book Miss Danna gave me with a ribbon in it, and I'm on the fourth page of the Cathedral already. I write down what people tell me, and then I write down if I believe them, with a little mark." },
        { id = "e3_notes_l1", when = { class = "PRIEST" }, text = "Yes, and you'll be in it, because priests are my favourite thing to write about. I've got four pages on the Cathedral, and every one has a little mark next to what I don't believe yet, so you'll have to tell me true things." },
      },
      choices = {
        { text = "What gets a mark?", next = "e3_notes2" },
        { text = "That's a good habit for a scholar.", next = "BACK" },
      },
    },
    e3_notes2 = {
      lines = {
        { id = "e3_notes2_l0", text = "Twain's stories, all of them, and Justin's cousin's ones about the crocolisks, and one thing Brother Kristoff said about the bell being as old as the city. I'm going to ask in the Royal Library about the bell, because librarians have to tell you the truth." },
      },
      choices = {
        { text = "Ask Donyal Tovald; he'll know. Something else.", next = "BACK" },
        { text = "Librarians make mistakes too, Pat.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I'm in Miss Danna's class, and I've read the whole history primer twice already." } },
    _none = { { id = "tp_none", text = "I don't know that one. I'll ask Miss Danna and then I'll know." } },
  },
}

-- Steven: one of Miss Danna's pupils; only wants to see the Mage Tower.
P:NPC {
  key = "steven_sw", id = TODO_NPC("Steven"), name = "Steven", gender = "male",
  bible = "bibles/missed_b.md", role = "child", tier = "service",
  communities = { "stormwind" }, temper = { "dreamy" }, values = { "wonder" },
  notices = { "mage" },
  impression = {
    first = "Steven follows Miss Danna's class with his head turned toward the Mage Quarter, whichever way the rest of them are facing. He wants to see the tower, and nothing else in Stormwind will do.",
    third = "{name} met Steven, a schoolboy on Miss Danna's tour who dreams of the Mage Tower.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Hello again! You're the only person who understands about the Mage Tower." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Hmph. You never took me to see the tower, so I'm not talking to you." },
    { id = "g_default", text = "Hello. Do you know when we're going to see the sparkly Mage Tower, because Miss Danna won't say?" },
    { id = "g_back", when = { metBefore = true }, text = "Hello again. We still haven't been to the tower." },
  },
  notice = {
    { id = "n_mage", cat = "mage", when = { class = "MAGE" },
      text = "You're a mage! A real one! Have you been inside the tower, and is it sparkly on the inside as well?" },
  },
  start = "hello",
  nodes = {
    yfamily = {
      lines = {
        { id = "ystevensw1", text = "My mum's a baker and my dad's a carpenter, and they don't know anything about magic. They say I'll grow out of it, but I won't. My cousin goes to the Mage Quarter every week, and he says there's a door there that goes nowhere." },
        { id = "ystevensw2", when = { class = "MAGE" }, text = "Do you know my cousin Jerod? He's an apprentice in the Mage Quarter. Is he any good?" },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    yknow = {
      lines = {
        { id = "ystevensw3", text = "Only the ones in the Mage Quarter, and they're always busy. Once a mage made a light come out of his finger to read a map, and I followed him all the way to the canal before he noticed. He wasn't cross, he laughed." },
      },
      choices = {
        { text = "Would your parents let you study?", next = "yparents" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    yparents = {
      lines = {
        { id = "ystevensw4", text = "Mum says it costs too much, and Dad says I should learn a proper trade. Miss Danna says the mages take poor children if they're clever enough. Should I ask them myself?" },
      },
      choices = {
        { text = "Ask your parents first, and respect their answer.", next = "BACK", reply = "All right. I'll ask at supper, when Dad's in a good mood.", fx = { align = { order = 1 } } },
        { text = "Ask the mages. Your gift is yours to follow.", next = "BACK", reply = "I'm going to! Tomorrow, before school, if I'm brave.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I'm Steven. We've seen the Cathedral and we're going to see the Keep and the statues, but the tower isn't on the list, and it's the only one I wanted." },
      },
      again = {
        { id = "h_again", text = "Do you know anything else about the tower?" },
        { id = "h_again2", text = "Is it about the tower? Please let it be about the tower." },
      },
      choices = {
        { text = "What's so special about the Mage Tower?", next = "tower" },
        { text = "The Keep is worth seeing too.", next = "keep" },
        { text = "I've been inside. It's a long climb.", next = "inside", when = { class = "MAGE" } },
        { text = "What would you do first, as a mage?", next = "x_first" },
        { text = "Magic is dangerous. Maybe pick something else.", next = "x_stance" },
        { text = "What's your family like?", next = "yfamily" },
        { text = "Do you know any mages?", next = "yknow" },
        { text = "Have you tried any other spells besides the porridge?", next = "e3_spell" },
        { text = "Has Miss Danna taught you about Dalaran?", next = "q7_dal" },
        { text = "What's the best magic you've ever heard of?", next = "q7_fav" },
        { text = "I hope you see it one day, Steven.", next = "END" },
      },
    },
    tower = {
      lines = { { id = "t_default", text = "It glows at the top! And there's a green garden all round it, and you go up a ramp that winds and winds. My cousin says there's a door at the top that goes somewhere else completely, and I want to know where." } },
      choices = {
        { text = "Do you want to be a mage?", next = "mage" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    mage = {
      lines = { { id = "m_default", text = "Yes, more than anything. I tried to make my porridge warm again by staring at it very hard, and it didn't work, but I think that's because I didn't know the words." } },
      choices = { { text = "The words do help. Something else.", next = "BACK" } },
    },
    keep = {
      lines = { { id = "k_default", text = "It is, and it's better than the drawings in the book, I did say so. But the king's only a boy like us, and he doesn't glow, so it isn't the same." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    inside = {
      lines = { { id = "i_default", text = "You've been in! Then the door's real, isn't it, and my cousin wasn't fibbing? I'm going to tell Twain, and he'll have to say sorry." } },
      choices = { { text = "It's real enough. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    x_first = {
      lines = {
        { id = "x_first_l0", text = "Make my porridge warm, and then make it snow in the garden in summer, and then turn Twain into something quiet. Not a sheep, he'd like that too much." },
      },
      choices = {
        { text = "Sound plans. Something else.", next = "BACK" },
      },
    },
    x_stance = {
      lines = {
        { id = "x_stance_l0", text = "Everybody says that, but they don't say why, and the mages all seem fine. Mostly fine. One had no eyebrows." },
      },
      choices = {
        { text = "Study hard and it's the best calling there is.", next = "BACK", reply = "I will! I'll study harder than Pat even.", fx = { align = { order = -1 } } },
        { text = "Listen to the grown-ups. They know the danger.", next = "BACK", reply = "Oh. All right, but I'm still going to try.", fx = { align = { order = 1 } } },
      },
    },
    e3_spell = {
      lines = {
        { id = "e3_spell_l0", text = "I tried to make a candle light by pointing at it, like the mage with the light on his finger, and I pointed for so long my arm went to sleep. Mikey says it went a bit brighter, but I think he was only being nice." },
        { id = "e3_spell_l1", when = { class = "MAGE" }, text = "I tried to light a candle by pointing at it, the way you'd do it, I bet, and I pointed for so long my arm went to sleep. Is there a trick to it, or do you have to be a grown-up before the magic comes?" },
      },
      choices = {
        { text = "Magic needs study first, not pointing.", next = "e3_spell2" },
        { text = "Mikey's a good friend to say so.", next = "BACK" },
      },
    },
    e3_spell2 = {
      lines = {
        { id = "e3_spell2_l0", text = "My cousin Jerod says so, and he says the first year in the tower is all reading and no fire at all. I don't mind reading, so long as there's fire at the end of it." },
      },
      choices = {
        { text = "That's the right attitude. Something else.", next = "BACK" },
        { text = "There's always fire at the end, Steven.", next = "BACK" },
      },
    },
    q7_dal = {
      lines = {
        { id = "q7_dal_l0", text = "She did, a bit! It's a whole city in the north that was only mages, and something terrible happened to it, and now there's a big shield over it like a soap bubble and nobody can get in." },
      },
      choices = {
        { text = "What do you think is inside the bubble?", next = "q7_dal2", fx = { learn = { "dalaran" } } },
        { text = "The north's no place for a boy just now.", next = "BACK", reply = "I know, Miss Danna says that too, and so does Mum, and so does everybody." },
      },
    },
    q7_dal2 = {
      lines = {
        { id = "q7_dal2_l0", text = "Books, all the books in the world, and mages who've been reading them so long they've forgotten to come out. Jerod says the Kirin Tor are still in there, and one day I'm going to knock on the bubble and ask if they want an apprentice." },
      },
      choices = {
        { text = "Knock politely, then.", next = "BACK" },
        { text = "They'd be lucky to have you. Ask me something else.", next = "BACK" },
      },
    },
    q7_fav = {
      lines = {
        { id = "q7_fav_l0", text = "No, you tell me! What's the best spell you've ever seen? Tell me properly, all of it, every bit." },
      },
      choices = {
        { text = "Turning a man into a sheep.", next = "q7_fav2", when = { class = "MAGE" }, reply = "A sheep! Did he baa? Could he talk? I want to learn that one first, before the porridge." },
        { text = "The Light closing a wound.", next = "q7_fav2", when = { class = { "PRIEST", "PALADIN" } }, reply = "That's not even fire, but it's better, I think, because nobody gets hurt." },
        { text = "Turning myself into a bear.", next = "q7_fav2", when = { class = "DRUID" }, reply = "Yourself? Into a bear? Mikey will never believe me, so you'll have to show him." },
        { text = "A gnome's rocket boots. Close enough.", next = "q7_fav2", reply = "Gnomes don't count, Jerod says, but I think rocket boots count a bit." },
        { text = "A good stew on a cold night.", next = "q7_fav2", fx = { trait = { witty = 1 } }, reply = "That's not magic! Well, my mum's stew is, a little." },
      },
    },
    q7_fav2 = {
      lines = {
        { id = "q7_fav2_l0", text = "I'm going to write that in my report instead of the statues. Miss Danna will say it isn't history, but it's happening now, so it'll be history later." },
      },
      choices = {
        { text = "That's sound reasoning, Steven.", next = "BACK" },
        { text = "Put the statues in too, to be safe.", next = "BACK" },
      },
    },
  },
  topics = {
    tower = { { id = "ystevensw5", text = "The Mage Tower glows at the top. I'm going to live there one day." } },
    jerod = { { id = "ystevensw6", text = "My cousin, the apprentice. He says there's a door that goes nowhere." } },
    background = { { id = "tp_bg", text = "I'm in Miss Danna's class, and when I'm grown I'm going to live at the top of the tower." } },
    _none = { { id = "tp_none", text = "I don't know. Is it anything to do with mages?" } },
  },
}

-- Twain: the troublemaker of Miss Danna's class.
P:NPC {
  key = "twain_sw", id = TODO_NPC("Twain"), name = "Twain", gender = "male",
  bible = "bibles/missed_b.md", role = "child", tier = "service",
  communities = { "stormwind" }, temper = { "cheeky" }, values = { "mischief" },
  notices = { "kit" },
  impression = {
    first = "Twain walks at the back of Miss Danna's class with a stick and a grin and no interest whatever in history. He wanted to know what my weapon was for and whether he could hold it.",
    third = "{name} met Twain, the mischief-maker of Miss Danna's class.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "It's you! You're the best grown-up, because you don't tell Miss Danna on me." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh. It's you. I'm not going to ask to hold your weapon, so you needn't look like that." },
    { id = "g_default", text = "Hello! Is that a real weapon? Can I hold it, just for a bit, if I'm careful?" },
    { id = "g_back", when = { metBefore = true }, text = "It's you! I still haven't held it, you know." },
  },
  notice = {
    { id = "n_warrior", cat = "kit", when = { class = { "WARRIOR", "PALADIN", "HUNTER" } },
      text = "That's the best one I've seen all day, better than the guards' ones. I bet you've hit a hundred things with it." },
  },
  start = "hello",
  nodes = {
    ydad = {
      lines = {
        { id = "ytwainsw1", text = "He's a sailor on the trade ships, and he's gone for months at a time. When he's home he tells me about the pirates and the sea monsters, and then he leaves again. Mum says that's why I'm such a handful." },
        { id = "ytwainsw2", when = { class = "ROGUE" }, text = "Dad says pirates are only sailors who stopped caring about rules. You look like you know about that." },
      },
      choices = {
        { text = "Do you miss him?", next = "ymiss" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    ymiss = {
      lines = {
        { id = "ytwainsw3", text = "Yes, but I won't say it to anyone at school. Mikey's dad is always home, and that's why I poke him, I think. Is that bad, poking someone because you're jealous?" },
      },
      choices = {
        { text = "It's bad. Say sorry to Mikey.", next = "BACK", reply = "Fine. Maybe. I'll say it tomorrow, if I remember.", fx = { align = { light = 1 } } },
        { text = "It's natural. Just find a better way to show it.", next = "BACK", reply = "Like what? Maybe I'll show him my dad's shark tooth instead.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ybooty = {
      lines = {
        { id = "ytwainsw4", text = "It's a goblin town in Stranglethorn, and it's built in a mountain shaped like a skull. There are pirates and sharks, and goblins who sell everything. Justin's cousin says you can buy a parrot there that swears." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I'm Twain. Miss Danna's making us look at old buildings all day, and I asked her why we have to learn this stuff anyway, and she just said we were going to the next one." },
      },
      again = {
        { id = "h_again", text = "What? I wasn't doing anything." },
        { id = "h_again2", text = "Please ask me something, it's better than the lesson." },
      },
      choices = {
        { text = "Leave Mikey alone. What's he done to you?", next = "poke" },
        { text = "So why do you think you have to learn it?", next = "learn" },
        { text = "No, you can't hold it.", next = "hold" },
        { text = "What do you want to be, really?", next = "x_be" },
        { text = "Picking on Mikey isn't fair.", next = "x_stance" },
        { text = "What does your dad do?", next = "ydad" },
        { text = "What do you know about Booty Bay?", next = "ybooty" },
        { text = "Where did you find that stick?", next = "e3_stick" },
        { text = "What do you really think of Miss Danna?", next = "q7_danna" },
        { text = "You look like a boy spoiling for a fight.", next = "q7_fight" },
        { text = "Behave yourself, Twain.", next = "END" },
      },
    },
    poke = {
      lines = { { id = "p_default", text = "He squeaks. It's funny, and it's a very long walk. I only do it with the stick, so it doesn't count as hands, and Miss Danna only said hands." } },
      choices = {
        { text = "That's a clever excuse and a poor reason.", next = "excuse" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    excuse = {
      lines = { { id = "e_default", text = "My dad says that, nearly exactly. He says I'll end up a lawyer or in the Stockade, and I said I'd rather the Stockade, and he didn't laugh." } },
      choices = { { text = "I can see why. Something else.", next = "BACK" } },
    },
    learn = {
      lines = { { id = "l_default", text = "I don't know, so we can write reports about it, I suppose. The bit about the orcs knocking the whole castle down was good, though, and I wouldn't mind hearing how they did it." } },
      choices = { { text = "Then you were listening after all. Something else.", next = "BACK", reply = "Only to that bit! Don't tell her." } },
    },
    hold = {
      lines = { { id = "ho_default", text = "Everybody says that. One day I'll have my own, and it'll be bigger than yours, and I won't let anybody hold it either." } },
      choices = { { text = "That's fair. Something else.", next = "BACK" } },
    },
    x_be = {
      lines = {
        { id = "x_be_l0", text = "A sailor, on a ship to Booty Bay, where Justin's cousin says there are pirates and goblins and sharks. Nobody makes you learn about old buildings on a ship." },
      },
      choices = {
        { text = "They make you learn knots. Something else.", next = "BACK" },
      },
    },
    x_stance = {
      lines = {
        { id = "x_stance_l0", text = "It's only a stick, and he squeaks! Anyway he'd poke me if he had a stick first." },
      },
      choices = {
        { text = "Being bigger doesn't make it right. Stop it.", next = "BACK", reply = "Fine. I'll stop for now, but only because you said.", fx = { align = { light = 1 } } },
        { text = "Better him than you, I suppose.", next = "BACK", reply = "Exactly! See, the {class} gets it.", fx = { align = { light = -1 } } },
      },
    },
    e3_stick = {
      lines = {
        { id = "e3_stick_l0", text = "In the canal by the Trade District bridge, floating along like it was waiting for me. It's a good one, see, with a knot at the end like a mace, and I'm calling it Lothar." },
      },
      choices = {
        { text = "Lothar was a great man. Treat the stick with respect.", next = "e3_stick2" },
        { text = "It looks more like a soggy branch.", next = "BACK" },
      },
    },
    e3_stick2 = {
      lines = {
        { id = "e3_stick2_l0", text = "I only poke Mikey with the pointy end, never the Lothar end! Miss Danna says if I hit anything with it she'll throw it back in the canal, so it's mostly for show now." },
      },
      choices = {
        { text = "That's probably for the best. Something else.", next = "BACK" },
        { text = "Good. Mikey will thank you.", next = "BACK" },
      },
    },
    q7_danna = {
      lines = {
        { id = "q7_danna_l0", text = "She's all right, I suppose, for a teacher. She knows everybody's number and she never shouts, which is worse than shouting, because you can't tell when you're in trouble." },
      },
      choices = {
        { text = "She likes you more than you think.", next = "q7_danna2" },
        { text = "Not shouting is a teacher's best trick.", next = "BACK", reply = "It works on Pat. It doesn't work on me, mostly." },
      },
    },
    q7_danna2 = {
      lines = {
        { id = "q7_danna2_l0", text = "She does not, she gave me number seven. Only once, when Dad's ship was late, she let me sit at the front and look at the map of the sea all morning, and she didn't make me write anything, so maybe she's a bit all right." },
      },
      choices = {
        { text = "More than a bit, I'd say.", next = "BACK" },
        { text = "Don't tell her I said so. What else?", next = "BACK" },
      },
    },
    q7_fight = {
      lines = {
        { id = "q7_fight_l0", text = "I'm not! Well, a bit. Have you been in a real fight, with swords, and did you win?" },
      },
      choices = {
        { text = "Plenty, and I lost some of them.", next = "q7_fight2", fx = { trait = { stern = 1 } }, reply = "You lost some? Grown-ups never say that." },
        { text = "I always win, Twain.", next = "q7_fight2", fx = { trait = { witty = 1 } }, reply = "Nobody always wins. Dad says that about pirates." },
        { text = "I've fought the Defias in their own mine.", next = "q7_fight2", when = { minLevel = 20 }, fx = { trait = { brave = 1 } }, reply = "In their mine? With the ships and everything? Justin's cousin says there's a whole ship in there." },
      },
    },
    q7_fight2 = {
      lines = {
        { id = "q7_fight2_l0", text = "Dad says the ones who brag are the ones who lost, and the ones who say nothing are the ones to watch. You said something, so I'm still deciding about you." },
      },
      choices = {
        { text = "Take your time deciding.", next = "BACK" },
        { text = "Fair enough. Let me ask something else.", next = "BACK" },
      },
    },
  },
  topics = {
    booty_bay = { { id = "ytwainsw5", text = "A goblin town where you can buy a parrot that swears. I'm going one day." } },
    dad = { { id = "ytwainsw6", text = "He's a sailor on the trade ships. He brings me shark teeth." } },
    background = { { id = "tp_bg", text = "I'm in Miss Danna's class, and I've been sent to stand in the corner more times than anybody." } },
    _none = { { id = "tp_none", text = "Don't know. Ask Pat; she knows everything, and she'll tell you all of it." } },
  },
}

-- Roman: one of three boys fishing in the Canals with Justin and Brandon.
P:NPC {
  key = "roman_sw", id = TODO_NPC("Roman"), name = "Roman", gender = "male",
  bible = "bibles/missed_b.md", role = "child", tier = "service",
  communities = { "stormwind" }, temper = { "doubtful" }, values = { "friends" },
  notices = { "craft" },
  impression = {
    first = "Roman sits on the canal's edge with two other boys and a fishing line, and believes about half of what his friends tell him. He kept one eye on the water the whole time, just in case.",
    third = "{name} met Roman, a boy fishing in Stormwind's canals with his friends.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Oh, hello! You're good luck, I think, because the fish always bite a bit more when you're here." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh. It's you. Every time you come, the fish swim away, so please go somewhere else." },
    { id = "g_default", text = "Shh, not so loud! Justin says you'll scare the fish, and we've been here ages and haven't got one." },
    { id = "g_back", when = { metBefore = true }, text = "Hello again. No, we still haven't caught anything, so don't ask." },
  },
  notice = {
    { id = "n_fish", cat = "craft", when = { profession = "Fishing" },
      text = "You've got a proper rod! Can you tell Brandon he's holding his wrong, because he won't believe me." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "I'm Roman, and that's Justin and that's Brandon. We're fishing, only Justin keeps telling stories and Brandon keeps moving the line, so mostly we're just sitting." },
      },
      again = {
        { id = "h_again", text = "Keep your voice down, though." },
        { id = "h_again2", text = "Did you see something move just then? Never mind, what is it?" },
      },
      choices = {
        { text = "What are you hoping to catch?", next = "catch" },
        { text = "What sort of stories does Justin tell?", next = "stories" },
        { text = "I've heard there are crocolisks in the canals.", next = "crocs" },
        { text = "What's the biggest thing you've seen in the canal?", next = "x_big" },
        { text = "Justin's stories are just harmless fun.", next = "x_stance" },
        { text = "Rangers like me know crocolisks. Want to know the signs?", next = "x_hunt", when = { class = "HUNTER" } },
        { text = "Tell me about the shadow you saw under the water.", next = "e3_shadow" },
        { text = "What are you using for bait?", next = "q7_bait" },
        { text = "Mind if I sit with you a while?", next = "q7_you" },
        { text = "Good luck with the fish.", next = "END" },
      },
    },
    catch = {
      lines = { { id = "c_default", text = "Anything, really. Brandon wants a fish as long as his arm, and I'd be happy with a small one, so long as I catch it before he does." } },
      choices = { { text = "A small one still counts. Something else.", next = "BACK" } },
    },
    stories = {
      lines = { { id = "s_default", text = "Ones about the wars, with knights in them, and somebody always fights a hundred orcs by himself. I asked him how he knows, and he said his uncle told him, and his uncle sells onions." } },
      choices = {
        { text = "Do you believe them?", next = "believe" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    believe = {
      lines = {
        { id = "b_default", text = "Not the numbers. But I like hearing them, and it makes the fishing go quicker, so I don't say anything." },
        { id = "b_vet", when = { minLevel = 30 }, text = "Not the numbers. You look as if you've really fought things, though, so how many orcs can one person fight at once, honestly?" },
      },
      choices = { { text = "Fewer than a hundred. Something else.", next = "BACK", reply = "I knew it! I'm telling Justin." } },
    },
    crocs = {
      lines = { { id = "cr_default", text = "Justin told me that too! I asked why there'd be crocolisks in a canal, and he said somebody's pet got too big and they tipped it in. I don't believe him, but I'm not putting my feet in." } },
      choices = { { text = "That seems wise either way. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    x_big = {
      lines = {
        { id = "x_big_l0", text = "A boot, a whole one, with no foot in it, thank the Light. And once a sort of shadow under the water that went past the bridge and didn't come back." },
      },
      choices = {
        { text = "What do you think it was?", next = "x_big2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    x_big2 = {
      lines = {
        { id = "x_big2_l0", text = "A big fish, or Justin's crocolisk, or a log like Brandon says, only logs don't turn round. I haven't told them because Justin would never stop." },
      },
      choices = {
        { text = "Your secret's safe. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    x_stance = {
      lines = {
        { id = "x_stance_l0", text = "My mum says too many stories make you jumpy, and I am a bit jumpy. Maybe that's Justin's fault." },
      },
      choices = {
        { text = "They're only stories. Enjoy them.", next = "BACK", reply = "I'll try, but I'm still watching the water.", fx = { align = { order = -1 } } },
        { text = "Ask Justin for proof every time.", next = "BACK", reply = "I will! He'll hate that.", fx = { align = { order = 1 } } },
      },
    },
    x_hunt = {
      lines = {
        { id = "x_hunt_l0", text = "Yes, please! Is it bubbles, or a smell, or ripples that go the wrong way? Tell me, and I'll keep a proper watch." },
      },
      choices = {
        { text = "Ripples against the current. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    e3_shadow = {
      lines = {
        { id = "e3_shadow_l0", text = "It was by the grate under the Mage Quarter bridge, where the water goes dark, and it was as long as Brandon and twice as quiet. It went past, and then it came back, slower, as if it was having a look at us." },
        { id = "e3_shadow_l1", when = { class = "HUNTER" }, text = "It was by the grate under the Mage Quarter bridge, as long as Brandon and twice as quiet, and it came back slower the second time. You'd know, being a hunter, if that's how a thing moves when it's deciding whether you're dinner." },
      },
      choices = {
        { text = "Stay back from that grate, Roman.", next = "e3_shadow2" },
        { text = "It was probably a big carp.", next = "BACK" },
      },
    },
    e3_shadow2 = {
      lines = {
        { id = "e3_shadow2_l0", text = "I do now, and I made us move to this spot, only I said it was because the sun's better here. If it was a crocolisk, Justin will be right, and he'll be insufferable for a whole year." },
      },
      choices = {
        { text = "That's a fair price for safety. Something else.", next = "BACK" },
        { text = "Clever thinking. Keep your secret.", next = "BACK" },
      },
    },
    q7_bait = {
      lines = {
        { id = "q7_bait_l0", text = "Bread, mostly, rolled into little balls, only Brandon eats half of it. Justin says worms are better, but you have to dig for them in the Park, and the druids look at you." },
      },
      choices = {
        { text = "The druids don't mind a few worms, surely.", next = "q7_bait2" },
        { text = "Bait and lunch in one. Clever.", next = "BACK" },
      },
    },
    q7_bait2 = {
      lines = {
        { id = "q7_bait2_l0", text = "One of them told me the worms are part of the soil's song, and then she showed me where the fat ones are, under the big tree, so I think she only minds if you don't say thank you. I said thank you three times to be safe." },
      },
      choices = {
        { text = "Three times is plenty.", next = "BACK" },
        { text = "Always thank a druid. I'll ask you something else.", next = "BACK" },
      },
    },
    q7_you = {
      lines = {
        { id = "q7_you_l0", text = "You can, if you're quiet. Do you fish yourself, or do you only watch like everybody else does?" },
      },
      choices = {
        { text = "I do. Patience is the whole trick.", next = "q7_you2", when = { profession = "Fishing" }, fx = { trait = { patient = 1 } }, reply = "My grandad says that, and he catches loads." },
        { text = "Never. I haven't the patience.", next = "q7_you2", reply = "Me neither, really, I just like sitting." },
        { text = "Only when I'm hungry.", next = "q7_you2", fx = { trait = { practical = 1 } }, reply = "You'd starve here, because the canal fish are very clever." },
      },
    },
    q7_you2 = {
      lines = {
        { id = "q7_you2_l0", text = "My grandad says the fish come up to the top when it's about to rain, so I watch the sky as much as the water. Justin says that's why I never catch anything, but there's been no rain all week, so it isn't fair to judge." },
      },
      choices = {
        { text = "Wait for the rain, then.", next = "BACK" },
        { text = "Your grandad sounds like a wise man. What else?", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I live near the canals, and I fish with Justin and Brandon whenever we're let out." } },
    _none = { { id = "tp_none", text = "Dunno. Ask Justin; he'll make something up." } },
  },
}

-- William: the boy who took Donna's doll and runs the city with her on his heels.
P:NPC {
  key = "william_sw", id = TODO_NPC("William"), name = "William", gender = "male",
  bible = "bibles/missed_b.md", role = "child", tier = "service",
  communities = { "stormwind" }, temper = { "gleeful", "breathless" }, values = { "mischief" },
  notices = { "watch" },
  impression = {
    first = "William tears through the Trade District with a doll under his arm and a furious little girl behind him, and has no plan for what happens when he stops. He talked to me while jogging on the spot.",
    third = "{name} met William, a boy on the run through Stormwind with a stolen doll.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "It's you! Don't tell Donna which way I went, please, because you're on my side." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. You'll tell Donna where I am, I know you will, so I'm not stopping." },
    { id = "g_default", text = "Can't stop, can't stop! Is she behind me, and how far, because I'm not allowed to look round?" },
    { id = "g_back", when = { metBefore = true }, text = "Hide me, hide me! She's still after me, and I've been round the whole square twice." },
  },
  notice = {
    { id = "n_fast", cat = "watch", when = { class = { "ROGUE", "HUNTER" } },
      text = "You look like you can run fast. If she asks, I went the other way, all right?" },
  },
  start = "hello",
  nodes = {
    ygrown = {
      lines = {
        { id = "ywilliamsw1", text = "A runner for the king, with a message bag and a fast horse, and I'll be the fastest in the kingdom. Or a sailor, but I get seasick on the canal boats, so probably the runner." },
        { id = "ywilliamsw2", when = { class = "HUNTER" }, text = "Or a hunter, with a fast cat! Do you think a cat would let me ride it? Probably not, but I'd ask nicely." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    yfamily = {
      lines = {
        { id = "ywilliamsw3", text = "My mum works at the Pig and Whistle, and I live with her above the tavern. My dad was a soldier, but he died in the war. Mum says he was fast too, and that's where I get it from." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I'm William, and I've got Donna's doll, and she wants it back, so I'm running. I've been past the Cathedral and Old Town and the dwarves' bit, and she hasn't caught me once." },
      },
      again = {
        { id = "h_again", text = "Quick, what? She's getting closer, I can hear her." },
        { id = "h_again2", text = "Hurry up, I've got to go!" },
      },
      choices = {
        { text = "Did you really take her doll?", next = "why" },
        { text = "Give the doll back, William.", next = "giveback" },
        { text = "She looks faster than you think.", next = "faster" },
        { text = "Do you like Donna, then?", next = "x_like" },
        { text = "Stealing's stealing, William, even for a game.", next = "x_stance" },
        { text = "What will you do when you're grown?", next = "ygrown" },
        { text = "Want a tip on running corners?", next = "BACK", when = { class = "ROGUE" }, reply = "Yes! Quick, tell me, before she catches up. Oh, that's clever. I'm using that." },
        { text = "What about your family?", next = "yfamily" },
        { text = "Which corner is your favourite for losing Donna?", next = "e3_corners" },
        { text = "What's it like, living above the Pig and Whistle?", next = "q7_tav" },
        { text = "I bet I could outrun you.", next = "q7_race" },
        { text = "Run, then. She's coming.", next = "END" },
      },
    },
    why = {
      lines = { { id = "w_default", text = "She said I couldn't run as fast as her, and I said I could, and she said prove it. So I took Betsy, which is the doll, and now she has to chase me, and that proves it." } },
      choices = {
        { text = "And when you get tired?", next = "tired" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    tired = {
      lines = { { id = "t_default", text = "I didn't think about that part. I suppose I'll put Betsy on the fountain where she can find her, and then run home a different way, and say I won." } },
      choices = { { text = "That's nearly a plan. Something else.", next = "BACK" } },
    },
    giveback = {
      lines = {
        { id = "giveback_default", text = "I will, I will, I'm not keeping her! I don't even like dolls, and this one's got a funny eye. I just want Donna to say I'm faster first." },
        { id = "g_guardian", when = { class = { "PALADIN", "PRIEST" } }, text = "You sound like the brothers at the Cathedral, and they already told me twice. I'll give her back, I promise, as soon as Donna says I'm faster." },
      },
      choices = { { text = "See that you do. Something else.", next = "BACK" } },
    },
    faster = {
      lines = { { id = "f_default", text = "She is not! Well, she is on the straight bits, but I'm better at corners, and Stormwind's nearly all corners. Don't tell her about the corners." } },
      choices = { { text = "Your secret's safe. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    x_like = {
      lines = {
        { id = "x_like_l0", text = "No! Well, she's all right, for a girl who runs like a horse. Don't tell her I said that, or don't tell her the horse part." },
      },
      choices = {
        { text = "I won't. Something else.", next = "BACK" },
      },
    },
    x_stance = {
      lines = {
        { id = "x_stance_l0", text = "It's not stealing if I'm going to give it back, is it? I'm only borrowing her at a run." },
      },
      choices = {
        { text = "Give it back now and say sorry.", next = "BACK", reply = "Oh, fine, but she has to say I'm fast first.", fx = { align = { honor = 1 } } },
        { text = "Make her work for it. It's a fair race.", next = "BACK", reply = "Right! Got to go!", fx = { align = { honor = -1 } } },
      },
    },
    e3_corners = {
      lines = {
        { id = "e3_corners_l0", text = "The one by the Gilded Rose where the barrels are stacked, because I can duck behind them and she runs straight past. It worked twice, but the third time the innkeeper came out and told us both off, so it's spoiled now." },
      },
      choices = {
        { text = "Where will you go now that it's spoiled?", next = "e3_corners2" },
        { text = "You should stop running and say sorry.", next = "BACK" },
      },
    },
    e3_corners2 = {
      lines = {
        { id = "e3_corners2_l0", text = "Old Town, maybe, because the alleys there go every which way. Only my mum says not to go past the Slaughtered Lamb, and Old Town is right next to that, so I'd have to be quick." },
      },
      choices = {
        { text = "Listen to your mum. Something else.", next = "BACK" },
        { text = "Donna might wait for you there.", next = "BACK" },
      },
    },
    q7_tav = {
      lines = {
        { id = "q7_tav_l0", text = "Loud, every night till the ninth bell, and I can hear the soldiers singing through the floor. Jenn Langston gives me the heels of the bread, and David tells me the soldiers' stories again in the morning, only cleaner." },
      },
      choices = {
        { text = "Do the soldiers ever talk to you?", next = "q7_tav2" },
        { text = "Bread heels and stories. Not a bad bargain.", next = "BACK" },
      },
    },
    q7_tav2 = {
      lines = {
        { id = "q7_tav2_l0", text = "Some of them knew my dad, and they always go quiet when Mum says so. One of them gave me his old regiment button, and I keep it in my shoe so Donna can't take it, because fair's fair." },
      },
      choices = {
        { text = "Keep it safe, William.", next = "BACK" },
        { text = "Your dad's friends look out for you. Something else.", next = "BACK" },
      },
    },
    q7_race = {
      lines = {
        { id = "q7_race_l0", text = "You could not! All right, maybe you could, because you've got longer legs. Would you race me to the fountain and back, if Donna wasn't coming?" },
      },
      choices = {
        { text = "Any time, and I'd win.", next = "q7_race2", fx = { trait = { brave = 1 } }, reply = "You wouldn't, because of the corners, but I like that you said it." },
        { text = "I'd let you win, William.", next = "q7_race2", fx = { trait = { kind = 1 } }, reply = "That's not winning, that's just walking slowly, and Donna would know." },
        { text = "I'd not race. I'd take a shortcut.", next = "q7_race2", when = { class = "ROGUE" }, fx = { trait = { witty = 1 } }, reply = "That's cheating! Show me the shortcut, though." },
      },
    },
    q7_race2 = {
      lines = {
        { id = "q7_race2_l0", text = "Then when I've given Betsy back, which I will, we'll race properly, and Donna can be the judge. She's always fair, even when she's cross, which is most of the time." },
      },
      choices = {
        { text = "A fair judge is hard to find.", next = "BACK" },
        { text = "Give Betsy back first. One more question.", next = "BACK" },
      },
    },
  },
  topics = {
    donna = { { id = "ywilliamsw4", text = "She runs like a horse, but I'm better at corners." } },
    betsy = { { id = "ywilliamsw5", text = "Donna's doll. I'm only borrowing her at a run." } },
    background = { { id = "tp_bg", text = "I'm William, and I'm the fastest in the Trade District, whatever Donna says." } },
    _none = { { id = "tp_none", text = "Don't know, can't stop to think about it!" } },
  },
}

-- Morgg Stormshot: smith at the forges of the Dwarven District.
P:NPC {
  key = "morgg_stormshot", id = TODO_NPC("Morgg Stormshot"), name = "Morgg Stormshot", gender = "male",
  bible = "bibles/missed_b.md", role = "blacksmith", tier = "service",
  communities = { "stormwind" }, temper = { "hearty", "loud" }, values = { "craft", "clan" },
  notices = { "smith", "dwarf" },
  impression = {
    first = "Morgg Stormshot works a forge in the Dwarven District and talks over his own hammer without missing a stroke of either. He measures the whole of Stormwind against Ironforge, and it comes up short.",
    third = "{name} met Morgg Stormshot, a dwarven smith at the forges of Stormwind's Dwarven District.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "There's a face I'm glad tae see! Come in by the heat, {g:lad|lass}, for ye know good dwarven work when ye see it." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's yerself. The forge is hot an' so's my temper, so say what ye want an' be off." },
    { id = "g_default", text = "Watch yerself near the sparks, {g:lad|lass}! Stand over there where it's only warm, an' tell me what ye're after." },
    { id = "g_back", when = { metBefore = true }, text = "Back at the forge, are ye? I knew ye'd come round tae proper dwarven work in the end." },
  },
  notice = {
    { id = "n_smith", cat = "smith", when = { profession = "Blacksmithing" },
      text = "Those are a smith's forearms, an' a smith's burns on them. Good, then I'll not have tae explain why ye never quench in canal water." },
    { id = "n_dwarf", cat = "dwarf", when = { race = "Dwarf" },
      text = "A dwarf! By my beard, it's good tae hear boots that don't clatter. Ye'll find the ale's better on this side o' the city, too." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Morgg Stormshot, smith. King Magni sent a good many of us south tae help the humans arm themselves, an' I've been hammerin' in this district ever since, wi' the tram tae bring me decent coal." },
      },
      again = {
        { id = "h_again", text = "The iron's still got a minute in it, so ye've time." },
        { id = "h_again2", text = "Aye, go on, I can hammer an' listen." },
      },
      choices = {
        { text = "What do you make here?", next = "make" },
        { text = "How does this forge compare to Ironforge?", next = "ironforge" },
        { text = "Stormshot sounds like a gunner's name.", next = "name" },
        { text = "Who do ye sell the gun barrels to?", next = "x_who" },
        { text = "Dwarves should arm the humans for free, as allies.", next = "x_stance" },
        { text = "Ironforge sends its best, eh?", next = "x_dwarf", when = { race = "Dwarf" } },
        { text = "Ye said the tram brings yer coal?", next = "e3_tram" },
        { text = "What's the Stonefire Tavern like?", next = "q7_stone" },
        { text = "I've never fired a rifle in my life.", next = "q7_rifle", when = { ["not"] = { race = "Dwarf" } } },
        { text = "Keep your fire hot, Morgg.", next = "END" },
      },
    },
    make = {
      lines = { { id = "m_default", text = "Whatever the city's short of, an' these days that's everythin' wi' an edge on it. Horseshoes fer the cavalry in the mornin', gun barrels fer our own lads after noon, an' the odd hinge fer a human who canna find a smith o' his own." } },
      choices = {
        { text = "Gun barrels?", next = "barrels" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    barrels = {
      lines = {
        { id = "b_default", text = "Och, they're the hardest work in the shop. A barrel has tae be bored true or it bursts in yer face, an' I've nae wish tae explain that tae some {g:lad|lass}'s mother." },
        { id = "b_hunter", when = { class = "HUNTER" }, text = "Ye'll ken why they matter, carryin' what ye carry. Keep yer barrel clean an' dry, hunter, an' if it ever rings wrong when ye tap it, bring it tae a dwarf before ye fire it again." },
      },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    ironforge = {
      lines = { { id = "i_default", text = "Ha! There's nae comparin' it, {g:lad|lass}. The Great Forge runs on the mountain's own fire, an' here I've a bellows an' a chimney, but I'll say the humans gave us good stone tae build on an' never once complained about the noise." } },
      choices = { { text = "High praise, from a dwarf. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    name = {
      lines = { { id = "n_default", text = "It is one, aye. My kin were riflemen as far back as there've been rifles, an' I'm the one who decided he'd rather make the things than point them. Somebody has tae, or the rest o' them would be throwin' rocks." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    x_who = {
      lines = {
        { id = "x_who_l0", text = "The Stormwind rifle companies, mostly, an' a few hunters wi' more sense than coin. The army's slow tae pay, but they pay, an' they've ne'er sent one back." },
      },
      choices = {
        { text = "Is there much demand now?", next = "x_who2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    x_who2 = {
      lines = {
        { id = "x_who2_l0", text = "Aye, an' I cannae bore them fast enough, wi' Redridge burnin' an' the Westfall roads full o' masks. I've an apprentice comin' down from Kharanos next month, an' he'd better have strong arms." },
      },
      choices = {
        { text = "Will Ironforge send more smiths?", next = "x_who3" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    x_who3 = {
      lines = {
        { id = "x_who3_l0", text = "If King Magni asks it, aye, an' he's no' one tae let an ally go short. Dwarves remember who stood wi' us against the Horde." },
      },
      choices = {
        { text = "Good to hear. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    x_stance = {
      lines = {
        { id = "x_stance_l0", text = "Free? Ha! Ye'd have me feed my forge on gratitude. Magni sent us tae help, aye, but iron costs coin even in Ironforge." },
      },
      choices = {
        { text = "An ally gives what's needed, and settles later.", next = "BACK", reply = "A generous thought, an' my purse thanks ye for keepin' it tae yerself.", fx = { align = { light = 1 } } },
        { text = "Fair work deserves fair coin. Charge them.", next = "BACK", reply = "Ha! There's a dwarf in ye somewhere, whatever ye are.", fx = { align = { light = -1 } } },
      },
    },
    x_dwarf = {
      lines = {
        { id = "x_dwarf_l0", text = "Aye, the best that would come, {g:lad|lass}, an' the rest are drinkin' in the Stonefire. Ye'll find yer kin by the forge-smoke in this district." },
      },
      choices = {
        { text = "I'll look them up. Something else.", next = "BACK" },
      },
    },
    e3_tram = {
      lines = {
        { id = "e3_tram_l0", text = "Aye, crates o' good Dun Morogh coal, rattlin' under the harbor in the gnomes' contraption, an' I'll grant it's a marvel even if it does squeal like a stuck boar. Afore the tram I had tae buy human coal, which burns like wet sheep." },
      },
      choices = {
        { text = "And if the tram breaks down?", next = "e3_tram2" },
        { text = "Wet sheep. That's harsh on the humans, Morgg.", next = "BACK" },
      },
    },
    e3_tram2 = {
      lines = {
        { id = "e3_tram2_l0", text = "Then I shout at a gnome until it doesnae, which is how most things in this district get done. Last time it stopped for three days, an' I made horseshoes from scrap an' cursed every one o' them in Dwarvish." },
      },
      choices = {
        { text = "Cursed horseshoes. Lucky cavalry. Something else.", next = "BACK" },
        { text = "Shouting at gnomes seldom helps.", next = "BACK" },
      },
    },
    q7_stone = {
      lines = {
        { id = "q7_stone_l0", text = "Loud an' smoky, an' the only place in this city where the ale's poured by someone who kens what it is. The humans come in fer a look an' leave after one mug, which suits us fine, fer it leaves more room on the benches." },
      },
      choices = {
        { text = "What do the dwarves talk about in there?", next = "q7_stone2" },
        { text = "One mug is enough for most humans.", next = "BACK", reply = "True, but that's no fault o' the humans, only their bellies." },
      },
    },
    q7_stone2 = {
      lines = {
        { id = "q7_stone2_l0", text = "Home, mostly, an' the Dark Irons, an' there's a song about the War o' the Three Hammers that gets sung every night. It grows a verse longer every week, an' I've nae idea who keeps addin' them, but the Dark Irons come off worse in every one." },
      },
      choices = {
        { text = "I'd like to hear that song.", next = "BACK" },
        { text = "History's kinder to the singers. What else?", next = "BACK" },
      },
    },
    q7_rifle = {
      lines = {
        { id = "q7_rifle_l0", text = "Never? Then ye've missed the finest noise a dwarf ever made on purpose. Tell me true, would ye trust a gun, or are ye one o' them that prefers a stick wi' a string on it?" },
      },
      choices = {
        { text = "A gun's too loud for honest hunting.", next = "q7_rifle2", reply = "Too loud fer the deer, maybe, but the orcs never complain." },
        { text = "I'd try one, gladly.", next = "q7_rifle2", fx = { trait = { brave = 1 } }, reply = "Good on ye, an' stand well clear o' the smoke when ye do." },
        { text = "My bow has never once jammed.", next = "q7_rifle2", when = { class = "HUNTER" }, reply = "Nor has it ever knocked an ogre flat at a hundred paces, I'd wager." },
      },
    },
    q7_rifle2 = {
      lines = {
        { id = "q7_rifle2_l0", text = "A rifle's three parts: the barrel I make, the stock any carpenter can carve, an' the powder, which ye buy from a gnome an' keep far away from the forge. I learned that last part the loud way, an' my eyebrows have only lately grown back." },
      },
      choices = {
        { text = "Powder far from the forge. Noted.", next = "BACK" },
        { text = "Your eyebrows look fine, Morgg. Something else.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I'm Ironforge born an' Ironforge trained, an' I'll go home when the humans can make their own barrels." } },
    rumors = { { id = "tp_rumors_x", text = "They say the Dark Irons are stirrin' in the Burning Steppes, an' I'd no' be surprised if they're sellin' arms tae the Blackrock." } },
    _none = { { id = "tp_none", text = "I cannae tell ye that, {g:lad|lass}. Ask at the tavern; a dwarf'll know, or say he does." } },
  },
}
