-- Elwynn folk a roster scan found missing, part one: the six children who march out of Goldshire's
-- northernmost house (Aaron, Cameron, Dana, John, Jose, Lisa), Bo's friends Joshua and Mark, Markus in
-- Clara Charles's garden, Merissa Stilwell and Dane Winslow at Northshire, Donni Anthania and her cats,
-- and Jason Mathers on the Crystal Lake pier. Voice: bibles/missed.md
local P = RPGDialogueAPI:Pack("rpgd.elwynn")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Aaron: one of the six marching children; keeps the rules and counts the steps.
P:NPC {
  key = "aaron", id = TODO_NPC("Aaron"), name = "Aaron", gender = "male",
  bible = "bibles/missed.md", role = "child", tier = "service", communities = { "goldshire" },
  temper = { "serious" }, values = { "order" }, notices = { "soldier" },
  impression = {
    first = "Aaron marches at the front corner of a ring of Goldshire children and counts his steps under his breath. He told me the rules of the game twice, in case I'd missed one.",
    third = "{name} met Aaron, one of the six children who march together out of Goldshire.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Hi! I've counted every step since you left, and I didn't lose my place once!" },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Go away. You're not allowed to walk with us, and those are the rules." },
    { id = "g_default", text = "You have to walk beside us if you want to talk, because we aren't allowed to stop until Cameron says so." },
    { id = "g_back", when = { metBefore = true }, text = "It's you again! I've counted four thousand steps since you last came by, and I only lost my place once." },
  },
  notice = {
    { id = "n_soldier", cat = "soldier", when = { class = { "WARRIOR", "PALADIN" } },
      text = "You march like a real soldier, with your shoulders back. Lisa never does, and I keep telling her so." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = { { id = "h_default", text = "I'm Aaron, and I keep the front corner. We're the King's guard, you see, and Cameron is the king, so he walks in the middle and the rest of us walk all around him." } },
      again = {
        { id = "h_again", text = "I can talk and count at the same time, mostly." },
        { id = "h_again2", text = "Keep walking while you ask, please." },
      },
      choices = {
        { text = "What are the rules of this game?", next = "rules" },
        { text = "Where does the guard march to?", next = "march" },
        { text = "You take your post very seriously.", next = "serious" },
        { text = "Who taught you to march like that?", next = "ytaught" },
        { text = "Do the six of you ever quarrel?", next = "yquarrel" },
        { text = "I served in the real guard once.", next = "yguard", when = { class = { "WARRIOR", "PALADIN" } } },
        { text = "How many steps is it from Goldshire to Stormwind?", next = "e3_steps" },
        { text = "Tell me about Brother Neals' grapes.", next = "q7_neals" },
        { text = "You'd like a real guard's rule, I'll bet.", next = "q7_rule" },
        { text = "March on, guardsman.", next = "END" },
      },
    },
    rules = {
      lines = { { id = "r_default", text = "Nobody leaves their corner, nobody walks in front of the king, and nobody stops unless the king stops first. I made up the third rule myself, after John sat down in the road and we lost him for a whole hour." } },
      choices = {
        { text = "What happens to a guard who breaks one?", next = "breaks" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    breaks = {
      lines = { { id = "b_default", text = "He has to walk at the back for a whole day, where the dust is, and that's usually Jose because he keeps stopping to pick things up. He doesn't seem to mind it, which rather spoils the punishment." } },
      choices = { { text = "A fair sentence. Something else.", next = "BACK" } },
    },
    march = {
      lines = { { id = "m_default", text = "We go up to Northshire to see the abbey, and then all the way to the gates of Stormwind, and then home to Goldshire before supper. It's eleven thousand steps if nobody dawdles, and somebody always dawdles." } },
      choices = { { text = "That's a long patrol. Something else.", next = "BACK" } },
    },
    serious = {
      lines = { { id = "s_default", text = "Somebody has to, because Dana wants to be king and Jose wants to look at beetles. When I'm grown I'm going to join the real guard at Goldshire, and Marshal Dughan won't have to tell me anything twice." } },
      choices = { { text = "He'll be lucky to have you. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    ytaught = {
      lines = {
        { id = "yt_default", text = "Nobody taught me, I watched. The guards outside the Lion's Pride change over at sunset, and they stamp twice and turn, so I practised it behind the inn until I had it right. Marshal Dughan saw me once and nodded, and that counts." },
        { id = "yt_human", when = { race = "Human" }, text = "I watched the Goldshire guards change over at sunset, the same as you must have seen a hundred times. They stamp twice and turn, and I practised it behind the inn until Marshal Dughan nodded at me." },
      },
      choices = {
        { text = "You really want to be a guard, don't you?", next = "ywhy" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ywhy = {
      narr = "He loses his count and has to look at his boots to find it again.",
      lines = { { id = "yw_default", text = "My father was in the King's army, and he went away when I was small and didn't come back. Mother says he kept his post right to the end, so I want to keep mine, even if it's only a corner of a game." } },
      choices = {
        { text = "Then you honour him every step.", next = "BACK", reply = "Every step, I hope. Don't tell the others, please.", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    yquarrel = {
      lines = { { id = "yq_default", text = "All the time, mostly about the rules. Dana says a guard ought to be allowed to leave her corner if she sees a wolf, and I say a guard who leaves her corner isn't guarding anything. Which of us is right, do you think?" } },
      choices = {
        { text = "You are. A post is a post.", next = "yquarrel2", reply = "I knew it! I'm going to tell her a grown-up said so.", fx = { align = { order = 1 } } },
        { text = "Dana is. Sometimes you must break ranks.", next = "yquarrel2", reply = "Oh. Well, I suppose she does see the wolves first.", fx = { align = { order = -1 } } },
      },
    },
    yquarrel2 = {
      lines = { { id = "yq2_default", text = "Either way, we always make friends again by the Northshire gate, because Brother Neals won't give out grapes to children who are sulking. That's the real rule, and it works better than mine." } },
      choices = { { text = "Grapes keep the peace. Something else.", next = "BACK" } },
    },
    yguard = {
      lines = { { id = "yg_default", text = "Did you really? Then you can tell me if I'm doing it properly. I keep my eyes front and my shoulders back, and I never scratch my nose, even when it itches dreadfully, which is nearly always." } },
      choices = { { text = "You'd pass inspection. Something else.", next = "BACK", reply = "I'm going to remember you said that forever.", fx = { affinity = 1 } } },
    },
    e3_steps = {
      lines = {
        { id = "e3_steps_l0", text = "Eleven thousand and forty, if you go by the road and don't stop at the bridge, but I've only done it right twice. Jose always makes us stop for a beetle, and then I have to start the count again from wherever we are, which makes it wrong." },
      },
      choices = {
        { text = "Why not count from where you stopped?", next = "e3_steps2" },
        { text = "Eleven thousand is a great many steps.", next = "BACK" },
      },
    },
    e3_steps2 = {
      lines = {
        { id = "e3_steps2_l0", text = "Then it's two counts, and two counts aren't one walk, they're two walks, and that's not what I'm measuring! Cameron says I'm too fussy for a guard, but the real guards count their paces on patrol; I've watched them." },
      },
      choices = {
        { text = "You're right; they do. Something else.", next = "BACK" },
        { text = "You might be a little fussy, Aaron.", next = "BACK" },
      },
    },
    q7_neals = {
      lines = {
        { id = "q7_neals_l0", text = "Brother Neals keeps the vines behind the abbey, and he gives us one grape each if nobody's sulking, which is the only time all six of us agree on anything. He says the grapes are for the abbey's wine and we're stealing from the Light, but he says it while he's handing them out." },
      },
      choices = {
        { text = "Has anything happened at the vineyard lately?", next = "q7_neals2" },
        { text = "One grape each is a fair ration.", next = "BACK" },
      },
    },
    q7_neals2 = {
      lines = {
        { id = "q7_neals2_l0", text = "Last week there were men in red masks in the rows, and Milly Osworth had to leave her baskets and run. Brother Neals gave us raisins instead, and nobody sulked about it, because we were all a bit frightened." },
      },
      choices = {
        { text = "Stay out of the vineyard for now, Aaron.", next = "BACK", fx = { learn = { "defias" } } },
        { text = "Raisins in a crisis. Sensible. Something else.", next = "BACK" },
      },
    },
    q7_rule = {
      lines = {
        { id = "q7_rule_l0", text = "Yes! What's the most important rule a real guard has? Tell me, and I'll add it to the slate." },
      },
      choices = {
        { text = "Never leave your post.", next = "q7_rule2", reply = "I knew it! That's my rule already, so I was right all along." },
        { text = "Look out for the guard beside you.", next = "q7_rule2", fx = { trait = { kind = 1 } }, reply = "Oh. That's a good one, and I hadn't thought of it, which is annoying." },
        { text = "Keep your shield up, always.", next = "q7_rule2", when = { class = { "WARRIOR", "PALADIN" } }, reply = "We haven't got shields, but I'll use the lid off Missus Hargrove's pot." },
        { text = "Know when to run.", next = "q7_rule2", fx = { trait = { cautious = 1 } }, reply = "That's Dana's rule, and now she'll say a real soldier agreed with her." },
      },
    },
    q7_rule2 = {
      lines = {
        { id = "q7_rule2_l0", text = "I'll write it under number four, and then Jose will rub it off with his sleeve, and I'll write it again. That's how you know a rule's important, when you have to keep writing it." },
      },
      choices = {
        { text = "Keep writing it, Aaron.", next = "BACK" },
        { text = "A good test of a rule. I've another question.", next = "BACK" },
      },
    },
  },
  topics = {
    dughan = { { id = "yt_dughan", text = "Marshal Dughan is the most important man in Goldshire, and he never slouches, not even when he sits down." } },
    stormwind = { { id = "yt_sw", text = "The gate at Stormwind has a guard on each side, and I've counted the bricks between them. There are forty-one." } },
    background = { { id = "tp_bg", text = "I live in the big house at the north end of Goldshire, upstairs with the others. We march nearly every day." } },
    _none = { { id = "tp_none", text = "I don't know about that, and I've lost count now, so I'll have to start again from the last tree." } },
  },
}

-- Cameron: the child in the middle of the ring; the "king" of the game.
P:NPC {
  key = "cameron", id = TODO_NPC("Cameron"), name = "Cameron", gender = "male",
  bible = "bibles/missed.md", role = "child", tier = "service", communities = { "goldshire" },
  temper = { "bossy" }, values = { "proud" }, notices = { "status" },
  impression = {
    first = "Cameron walks in the middle of five other Goldshire children as though the road had been laid for him. He granted me permission to speak before I'd asked for it.",
    third = "{name} met Cameron, the boy who walks in the middle of Goldshire's marching children.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You may approach the king! You're my favourite grown-up, but you mustn't tell my mum." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "The king says you're banished, so I'm not playing with you today." },
    { id = "g_default", text = "You may approach the king, but you mustn't step inside the ring, because the guards get upset." },
    { id = "g_back", when = { metBefore = true }, text = "I remember you! You were very polite last time, so you may approach the king again." },
  },
  notice = {
    { id = "n_mage", cat = "status", when = { class = "MAGE" },
      text = "A wizard! Every king has a court wizard, and I haven't got one yet. Would you like to be mine, just as far as the bridge?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = { { id = "h_default", text = "I'm Cameron, and I'm the king today, the same as every day. The others are my royal guard, and they walk all around me so nothing can get at me, not even wolves." } },
      again = {
        { id = "h_again", text = "The king will hear one more question, and then we really must get on." },
        { id = "h_again2", text = "The king will hear another question now." },
      },
      choices = {
        { text = "How did you come to be king?", next = "king" },
        { text = "Where is Your Majesty bound?", next = "bound" },
        { text = "Stormwind already has a king, you know.", next = "anduin" },
        { text = "What does a king worry about?", next = "yworry" },
        { text = "What laws has the king made?", next = "ylaws" },
        { text = "I'm a noble of Stormwind, you know.", next = "ynoble", when = { race = "Human" } },
        { text = "Does the king have a crown?", next = "e3_crown" },
        { text = "Does the king collect taxes?", next = "q7_tax" },
        { text = "Your guard looks a little thin, Majesty.", next = "q7_join" },
        { text = "By your leave, Majesty.", next = "END" },
      },
    },
    king = {
      lines = { { id = "k_default", text = "I thought of the game, so I got to choose, and I chose king. Dana says we should take turns, but a real king doesn't take turns, and I told her so." } },
      choices = {
        { text = "What did Dana say to that?", next = "dana" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    dana = {
      lines = { { id = "d_default", text = "She said a real king doesn't need five friends to keep the wolves off, which wasn't very loyal of her. I let her keep her corner anyway, because she's the best of us at spotting things in the trees." } },
      choices = { { text = "A merciful king. Something else.", next = "BACK" } },
    },
    bound = {
      lines = { { id = "b_default", text = "To Northshire, to inspect the abbey, and then to Stormwind to inspect the gates. The guards at the gate salute us sometimes, and once one of them bowed, though Aaron says he was only picking up his glove." } },
      choices = { { text = "I'm sure it was a bow. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    anduin = {
      lines = { { id = "a_default", text = "I know, and he's a boy the same as me, which is why I thought of it. If he ever wants to come and march with us he can be king and I'll be the marshal, and I've already decided that." } },
      choices = { { text = "That's generous of you. Something else.", next = "BACK" } },
    },
    yworry = {
      narr = "He glances over his shoulder at the ring of children, then lowers his voice.",
      lines = { { id = "ywo_default", text = "That one day the others won't want to play any more. Dana's getting bored of being a guard, and Aaron's going to join the real guard when he's older, and then I'll be a king with nobody around him at all." } },
      choices = {
        { text = "Then let Dana have a turn as king.", next = "yturn" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    yturn = {
      lines = { { id = "ytu_default", text = "But if I let her, she might be better at it than me, and then everyone will want her to stay king. Should a king share his crown, or keep it?" } },
      choices = {
        { text = "Share it. A good king lets others lead.", next = "BACK", reply = "Hmm. Maybe on Sundays, then. Only on Sundays.", fx = { align = { order = -1 } } },
        { text = "Keep it. A king must stay a king.", next = "BACK", reply = "I knew it! I'll tell Dana you said so.", fx = { align = { order = 1 } } },
      },
    },
    ylaws = {
      lines = {
        { id = "yl_default", text = "Everyone has to wash before supper, nobody is allowed to be sent to bed early, and on market days the king gets the first sweet. Lisa says the second law isn't a proper law because nobody can make grown-ups obey it." },
        { id = "yl_child", when = { race = "Gnome" }, text = "Everyone washes before supper, nobody is sent to bed early, and the king gets the first sweet. I'd make you the royal inventor, if you want it, because gnomes are the cleverest people in the whole kingdom." },
      },
      choices = {
        { text = "Who enforces them?", next = "yenforce" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    yenforce = {
      lines = { { id = "ye_default", text = "Aaron does, mostly, because he likes rules better than anybody. He wrote them on a slate and hung it on our bedpost, but Jose rubbed half of it off with his sleeve while he was looking for a beetle." } },
      choices = { { text = "A setback for the crown. Something else.", next = "BACK" } },
    },
    ynoble = {
      lines = { { id = "yn_default", text = "Are you really? Then you must bow, because nobles bow to kings, but I'll bow back, because you're taller. That seems fair, and fair is the most important thing a king can be, Mother says." } },
      choices = { { text = "Your Majesty. Something else.", next = "BACK", reply = "Thank you, {g:my lord|my lady}. You may go about your business.", fx = { affinity = 1 } } },
    },
    e3_crown = {
      lines = {
        { id = "e3_crown_l0", text = "A crown of oak leaves that Lisa makes for me every morning, and it falls apart by supper, so it's a new crown every day. Dana says a real king has a gold one, but a gold one wouldn't smell nice like this one does." },
      },
      choices = {
        { text = "Kings with gold crowns have heavy heads.", next = "e3_crown2" },
        { text = "It suits you, Your Majesty.", next = "BACK" },
      },
    },
    e3_crown2 = {
      lines = {
        { id = "e3_crown2_l0", text = "That's very wise, and I'm going to say it to Dana exactly like that. Then I'll have said something wise, and she'll have to admit I'm a proper king." },
      },
      choices = {
        { text = "She might at that. Something else.", next = "BACK" },
        { text = "Or she'll want the leaf crown too.", next = "BACK" },
      },
    },
    q7_tax = {
      lines = {
        { id = "q7_tax_l0", text = "One pebble a day from each guard, and I keep them in a sock, and on market days I give them all back so everybody can buy a sweet. Lisa says that isn't how real taxes work, because real taxes never come back." },
      },
      choices = {
        { text = "What does your mother say about taxes?", next = "q7_tax2" },
        { text = "A king who returns his taxes is a rare king.", next = "BACK" },
      },
    },
    q7_tax2 = {
      lines = {
        { id = "q7_tax2_l0", text = "She says the real king's taxes go to build walls and pay soldiers, and that the nobles take some on the way, but she says it very quietly. So I've made a law that nobody in my kingdom is allowed to take pebbles on the way." },
      },
      choices = {
        { text = "A wise law, Majesty.", next = "BACK" },
        { text = "The House of Nobles won't like it. Something else.", next = "BACK" },
      },
    },
    q7_join = {
      lines = {
        { id = "q7_join_l0", text = "Thin as a twig, now that Bo won't play any more. Would you join the royal guard? You'd have to take the back corner, because all the others are taken." },
      },
      choices = {
        { text = "I'd be honoured, Majesty.", next = "q7_join2", fx = { trait = { kind = 1 } }, reply = "Then kneel, but not in the puddle, and I'll do the sword part with a stick." },
        { text = "Only if I can be king on Tuesdays.", next = "q7_join2", fx = { trait = { witty = 1 } }, reply = "Tuesdays! Dana will want Wednesdays, and then there'll be no king left at all." },
        { text = "I've a king of my own to serve, Majesty.", next = "q7_join2", when = { race = { "Dwarf", "Gnome", "NightElf" } }, reply = "Oh, a foreign ambassador! That's even better, so you may stand wherever you like." },
      },
    },
    q7_join2 = {
      lines = {
        { id = "q7_join2_l0", text = "The pay is one sweet on market days, and you'll have to fight Jose for it, because Jose thinks sweets are his right. You may also be asked to guard the crown when Lisa's making a new one, which is a very great honour." },
      },
      choices = {
        { text = "I accept the honour.", next = "BACK" },
        { text = "One sweet and a crown to guard. Generous. Something else.", next = "BACK" },
      },
    },
  },
  topics = {
    anduin = { { id = "yt_anduin", text = "King Anduin is only a boy, like me. I think we'd get on, if he ever came to Goldshire." } },
    goldshire = { { id = "yt_gold", text = "Goldshire is my kingdom, from the inn to the smithy, and the pond counts too." } },
    background = { { id = "tp_bg", text = "I live upstairs in the big house in Goldshire with the others. I'm in the middle because it was my game first." } },
    _none = { { id = "tp_none", text = "The king doesn't know about that. You could ask Lisa, because she knows everybody's business on this road." } },
  },
}

-- Dana: one of the six; sharp-eyed, and thinks she'd make a better king.
P:NPC {
  key = "dana_goldshire", id = TODO_NPC("Dana"), name = "Dana", gender = "female",
  bible = "bibles/missed.md", role = "child", tier = "service", communities = { "goldshire" },
  temper = { "bold" }, values = { "brave" }, notices = { "wonder" },
  impression = {
    first = "Dana keeps her corner of the children's ring with her eyes on the trees, and she saw me long before the others did. She thinks the game needs a new king, and she has a candidate in mind.",
    third = "{name} met Dana, the sharpest-eyed of the six children who march out of Goldshire.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "I saw you first again, from way back at the bend! You're my favourite, but don't tell the others." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "I saw you coming, so I told everyone to walk faster. I'm not playing with you today." },
    { id = "g_default", text = "I saw you coming from all the way back at the bend, before anybody else did. I always see things first." },
    { id = "g_back", when = { metBefore = true }, text = "I spotted you first again! Cameron didn't even look up." },
  },
  notice = {
    { id = "n_hunter", cat = "wonder", when = { class = "HUNTER" },
      text = "You're a hunter, aren't you? I can tell by the way you look at the trees and not the road, because that's how I do it too." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = { { id = "h_default", text = "I'm Dana, and I'm the lookout, though Cameron calls it being a guard. I watch the left side of the road for wolves and kobolds, and I haven't missed one yet." } },
      again = {
        { id = "h_again", text = "I can listen and keep watch at the same time, so ask." },
        { id = "h_again2", text = "Quickly, because there's something moving by that stump." },
      },
      choices = {
        { text = "What have you spotted on the road?", next = "spotted" },
        { text = "Cameron says he's the king.", next = "king" },
        { text = "You've good eyes for a lookout.", next = "eyes" },
        { text = "What's the scariest thing you've seen?", next = "yscary" },
        { text = "What will you be when you grow up?", next = "ygrow" },
        { text = "I'm an elf of Teldrassil, little lookout.", next = "yelf", when = { race = "NightElf" } },
        { text = "Tell me about the nine gryphons you counted.", next = "e3_gryphons" },
        { text = "Who would you make king instead of Cameron?", next = "q7_cand" },
        { text = "What do you see by that stump, Dana?", next = "q7_look" },
        { text = "Keep watching, Dana.", next = "END" },
      },
    },
    spotted = {
      lines = { { id = "s_default", text = "Mostly wolves, and they stay back in the trees if we all keep together. Once I saw a kobold with a candle on its head near the road to Northshire, and it ran away before I could show anyone." } },
      choices = {
        { text = "Did the others believe you?", next = "believe" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    believe = {
      lines = { { id = "b_default", text = "Lisa did, and John said I made it up, but then the guard at the abbey told us there's a whole mine full of them. John walked a great deal closer to the middle after that." } },
      choices = { { text = "Then you were right. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    king = {
      lines = { { id = "k_default", text = "He's king because he said so first, and that isn't how you get to be king. I'd be a better one, because I'd let everybody have a turn in the middle, even Jose." } },
      choices = { { text = "Queen Dana has a ring to it. Something else.", next = "BACK" } },
    },
    eyes = {
      lines = { { id = "e_default", text = "Thank you! When we get to Stormwind I look up for the gryphons coming in over the walls, and I've counted nine in one afternoon. I want to ride one when I'm big enough to hold on." } },
      choices = { { text = "Hold on tight when you do. Something else.", next = "BACK" } },
    },
    yscary = {
      narr = "She stops scanning the trees for a moment and looks straight at you.",
      lines = { { id = "ysc_default", text = "A man in a red mask, standing very still in the trees near the Jasperlode road, watching us go past. I didn't tell the others because they'd have run, and if you run, the wolves chase you, so I just kept walking and kept watching him." } },
      choices = {
        { text = "You should tell Marshal Dughan.", next = "ytell" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    ytell = {
      lines = { { id = "yte_default", text = "But then he'd stop us marching to Northshire, and the march is the best part of everybody's day. Should I tell him, even if it means the game stops?" } },
      choices = {
        { text = "Tell him. Safety matters more than games.", next = "BACK", reply = "All right. I'll tell him, but only about the man.", fx = { align = { order = 1 } } },
        { text = "Keep watching yourself. You saw him first.", next = "BACK", reply = "I'll watch so hard he'll feel it, then.", fx = { align = { order = -1 } } },
      },
    },
    ygrow = {
      lines = {
        { id = "yg_default", text = "A ranger, like the ones Mother says used to walk the borders of Lordaeron, the ones with the long bows who could see a deer at a mile. I practise on the gryphons, because if you can follow a gryphon you can follow anything." },
        { id = "yg_hunter", when = { class = "HUNTER" }, text = "I'm a hunter, like you! I practise on the gryphons over Stormwind, because if you can follow a gryphon you can follow anything. Will you tell me how you learned?" },
      },
      choices = {
        { text = "Who could teach you?", next = "yteach" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    yteach = {
      lines = { { id = "ytc_default", text = "There's a hunter trainer in Goldshire's inn who looked at my sling and laughed, but not unkindly. He said come back when I'm taller than the bar, and I measure myself against it every week." } },
      choices = { { text = "You'll be taller soon. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    yelf = {
      lines = { { id = "ye_default", text = "From the giant tree over the sea? I've heard your Sentinels can see in the dark, so you'd be a much better lookout than me, but please don't tell Cameron, because he'll make you join the game." } },
      choices = { { text = "Your secret is safe. Something else.", next = "BACK" } },
    },
    e3_gryphons = {
      lines = {
        { id = "e3_gryphons_l0", text = "They come in over the walls from the east, mostly, and they land at the top of the big tower in the Dwarven District. One of them had a rider with a red beard who waved at me, and I waved back, and Cameron didn't see because he was being king." },
      },
      choices = {
        { text = "That was probably a Wildhammer from the Hinterlands.", next = "e3_gryphons2" },
        { text = "Nine in one day is a fine count.", next = "BACK" },
      },
    },
    e3_gryphons2 = {
      lines = {
        { id = "e3_gryphons2_l0", text = "A Wildhammer! Mother told me about them, they've got tattoos and they live up in the mountains with the gryphons. I'm going to tell Lisa I was waved at by a Wildhammer, and she'll tell everybody on the road." },
      },
      choices = {
        { text = "I expect she will. Something else.", next = "BACK" },
        { text = "It might have been an Ironforge dwarf.", next = "BACK" },
      },
    },
    q7_cand = {
      lines = {
        { id = "q7_cand_l0", text = "Lisa, because she makes the crowns, and anyone who makes the crowns ought to get to wear one. She'd let everybody have a turn in the middle, too, because she's nice to everyone." },
      },
      choices = {
        { text = "Does Lisa want to be king?", next = "q7_cand2" },
        { text = "A crown-maker king. Sound reasoning.", next = "BACK" },
      },
    },
    q7_cand2 = {
      lines = {
        { id = "q7_cand2_l0", text = "She says not, she says a crown-maker shouldn't wear her own crowns or she'd never stop fiddling with the leaves. I'm going to ask the others at the Northshire gate, while everybody's eating grapes and too busy to argue." },
      },
      choices = {
        { text = "Clever timing, lookout.", next = "BACK" },
        { text = "Cameron won't like it. Something else, Dana.", next = "BACK" },
      },
    },
    q7_look = {
      lines = {
        { id = "q7_look_l0", text = "I asked you first! You've got grown-up eyes, so you look and tell me what's there, and then I'll tell you if you're right." },
      },
      choices = {
        { text = "A rabbit, I think.", next = "q7_look2", reply = "I thought so too, but rabbits don't usually sit that still." },
        { text = "Wolf tracks, an hour old.", next = "q7_look2", when = { class = "HUNTER" }, fx = { trait = { curious = 1 } }, reply = "An hour old? How do you know? I want to know everything about how you know." },
        { text = "Nothing at all. Just a stump.", next = "q7_look2", reply = "John always says that, and John's always wrong." },
      },
    },
    q7_look2 = {
      lines = {
        { id = "q7_look2_l0", text = "Mother says the trick to watching is to look at the edges of things and not the middle, because things that hide always hide at the edges. I've been practising on the trees, and I'm getting good, but you're still better." },
      },
      choices = {
        { text = "Keep practising, Dana.", next = "BACK" },
        { text = "Look at the edges. I'll remember. Something else?", next = "BACK" },
      },
    },
  },
  topics = {
    hogger = { { id = "yt_hogger", text = "Hogger lives past the Stonefield farm. I've never seen him, but I've seen where the gnolls dragged things." } },
    defias = { { id = "yt_defias", text = "The red masks hide in the woods by the Jasperlode road. I've seen one, and he saw me back." } },
    background = { { id = "tp_bg", text = "I live in Goldshire with the others, in the big house at the north end. I'm the lookout." } },
    _none = { { id = "tp_none", text = "I haven't seen anything like that, and I'd have seen it if it came down this road." } },
  },
}

-- John: one of the six; footsore, hungry and sure the others walk too far.
P:NPC {
  key = "john_goldshire", id = TODO_NPC("John"), name = "John", gender = "male",
  bible = "bibles/missed.md", role = "child", tier = "service", communities = { "goldshire" },
  temper = { "grumbling" }, values = { "comfort" }, notices = { "food" },
  impression = {
    first = "John trails half a step behind his corner of the children's ring and sighs whenever the road tilts uphill. He asked whether I had anything to eat before he asked my name.",
    third = "{name} met John, the most footsore of the six children who march out of Goldshire.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Oh, it's you! Have you got anything to eat? You're nicer than the others, so you might." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Go away. My feet hurt enough without you here as well." },
    { id = "g_default", text = "Have you come from Goldshire? Is it far behind us? It feels like it's ever so far behind us." },
    { id = "g_back", when = { metBefore = true }, text = "Oh, it's you. We're still walking, in case you wondered, because we're always still walking." },
  },
  notice = {
    { id = "n_cook", cat = "food", when = { profession = "Cooking" },
      text = "You smell like a kitchen, in a good way. I don't suppose you're carrying a pie about, are you?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = { { id = "h_default", text = "I'm John, and my feet hurt. We've walked to Northshire and now we're walking to Stormwind, and nobody will tell me why we can't just play in the square like Bo and his friends do." } },
      again = {
        { id = "h_again", text = "Was there something else? Ask slowly, so I've a reason to walk slowly." },
        { id = "h_again2", text = "I don't mind talking, since it's better than counting steps." },
      },
      choices = {
        { text = "Couldn't you stay behind in Goldshire?", next = "stay" },
        { text = "What's the best part of the walk?", next = "best" },
        { text = "You look ready to drop, lad.", next = "drop" },
        { text = "Who are your mother and father?", next = "yfamily" },
        { text = "What would you rather do than walk?", next = "yrather" },
        { text = "Want some food, lad? I'm a cook.", next = "ycook", when = { profession = "Cooking" } },
        { text = "Are your shoes the trouble, John?", next = "e3_shoes" },
        { text = "Why don't you play in the square, like Bo?", next = "q7_bo" },
        { text = "If you could bake anything, what would it be?", next = "q7_bake" },
        { text = "Keep your chin up, John.", next = "END" },
      },
    },
    stay = {
      lines = { { id = "s_default", text = "I tried that once, and it was worse, because there was nobody to play with and I kept wondering what they were seeing without me. So I go, and I complain, and Aaron says that's allowed as long as I keep my corner." } },
      choices = { { text = "A sensible bargain. Something else.", next = "BACK" } },
    },
    best = {
      lines = { { id = "b_default", text = "Coming home, when you can see the inn and smell the supper. Sometimes Innkeeper Farley's cooking drifts right across the square, and then even Cameron walks faster." } },
      choices = {
        { text = "What's your favourite supper?", next = "supper" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    supper = {
      lines = { { id = "su_default", text = "Boar ribs, the sticky kind, though we only get them when a hunter's had a good day at the Stonefield farm. I think about them from about the second mile onward, if I'm honest." } },
      choices = { { text = "Now I'm hungry too. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    drop = {
      lines = { { id = "d_default", text = "I am, but I shan't, because the last time I sat down in the road Aaron made a rule about it. It's named after me, he says, which is the only thing I've ever had named after me." } },
      choices = { { text = "That's fame of a sort. Something else.", next = "BACK" } },
    },
    yfamily = {
      narr = "He kicks a pebble ahead of him and watches it roll into the grass.",
      lines = { { id = "yf_default", text = "My father carries sacks at the mill outside Stormwind, and Mother does washing for the inn. They're both tired all the time, which is probably where I get it from, so when I complain about my feet Mother says I come by it honestly." } },
      choices = {
        { text = "Do they mind you marching all day?", next = "ymind" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ymind = {
      lines = { { id = "ym_default", text = "Mother says it keeps me out from under her feet, and Father says it'll make a soldier of me. I don't want to be a soldier, I want to be a baker, but you can't say that to Aaron without him looking at you as if you'd fallen in a ditch." } },
      choices = {
        { text = "Be a baker. Follow your own heart.", next = "BACK", reply = "Really? Then I'll start with sticky buns, for you.", fx = { align = { order = -1 } } },
        { text = "Listen to your father. Duty comes first.", next = "BACK", reply = "Oh. I suppose soldiers eat buns too, though.", fx = { align = { order = 1 } } },
      },
    },
    yrather = {
      lines = { { id = "yr_default", text = "Sit by the pond and watch the fish, or lie under the big tree by the Maclure farm and count clouds instead of steps. Clouds don't need counting, either, which is what makes them so restful." } },
      choices = {
        { text = "Why don't you, then?", next = "ywhy" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ywhy = {
      lines = { { id = "ywh_default", text = "It's worse to miss out on a thing than to be tired from it, I've found. Everybody would go without me, and then they'd talk about the walk at supper and I wouldn't know what they meant." } },
      choices = { { text = "That's wise of you, John. Something else.", next = "BACK" } },
    },
    ycook = {
      lines = { { id = "yc_default", text = "Do you mean it? I'd ever so like something, but Aaron says guards don't eat on the march. Could you leave it by the big house door, and I'll find it later? Nobody makes a rule about doors." } },
      choices = { { text = "I'll think on it. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    e3_shoes = {
      lines = {
        { id = "e3_shoes_l0", text = "They used to be my cousin's, and before that they were somebody else's, so they're the shape of two other people's feet and not mine. Mother says I'll grow into them, but I think they'll wear out before I do." },
      },
      choices = {
        { text = "Stuff the toes with straw; it helps.", next = "e3_shoes2" },
        { text = "Shoes from a cousin are still shoes.", next = "BACK" },
      },
    },
    e3_shoes2 = {
      lines = {
        { id = "e3_shoes2_l0", text = "Straw? I'll try that tonight, and if it works I'll tell Aaron, so he can make a rule that everybody has to. Then it'll be John's Rule, and it'll be a nice one this time." },
      },
      choices = {
        { text = "A better rule. Something else.", next = "BACK" },
        { text = "Don't tell Aaron. He'll count the straws.", next = "BACK" },
      },
    },
    q7_bo = {
      lines = {
        { id = "q7_bo_l0", text = "Bo's mother can see the square from her window, and Aaron would never let me hear the end of it anyway. Bo and his friends play knucklebones by the well and never walk anywhere, and they think we're mad." },
      },
      choices = {
        { text = "And are you mad?", next = "q7_bo2" },
        { text = "Knucklebones sounds very restful.", next = "BACK" },
      },
    },
    q7_bo2 = {
      lines = {
        { id = "q7_bo2_l0", text = "A bit, but my mother's at the inn washing sheets and can't see anything but sheets, so I may as well walk. When I'm grown I'm going to live right by the square and never walk to Northshire again in my life." },
      },
      choices = {
        { text = "That's a fine ambition, John.", next = "BACK" },
        { text = "I'll hold you to that. Something else?", next = "BACK" },
      },
    },
    q7_bake = {
      lines = {
        { id = "q7_bake_l0", text = "Honey bread, the kind the inn's cook makes on feast days, only more of it, so everybody gets the crust. Nobody should have to share a crust, because it's the best bit." },
      },
      choices = {
        { text = "Have you asked the cook to teach you?", next = "q7_bake2" },
        { text = "A crust for everyone. Sensible baking.", next = "BACK" },
      },
    },
    q7_bake2 = {
      lines = {
        { id = "q7_bake2_l0", text = "She said when I'm tall enough to reach the big table, so I stand on a crate in the doorway to watch, and she pretends she hasn't seen me. Yesterday she left a bowl of dough where I could reach it, and she didn't say anything at all." },
      },
      choices = {
        { text = "She's teaching you already.", next = "BACK" },
        { text = "Mind you don't eat all the dough. Something else?", next = "BACK" },
      },
    },
  },
  topics = {
    hogger = { { id = "yt_hogger", text = "I don't want to meet Hogger, ever, and I've told Dana that if she goes looking for him, she's going without me." } },
    farley = { { id = "yt_farley", text = "Innkeeper Farley's kitchen smells best on Wednesdays, when he does the pies. I've checked every day to be sure." } },
    northshire = { { id = "yt_north", text = "Northshire is uphill all the way there, and somehow uphill on the way back too, which isn't fair." } },
    background = { { id = "tp_bg", text = "I live in Goldshire, upstairs in the big house, when I'm allowed to stay in it. Mostly I'm out here walking." } },
    _none = { { id = "tp_none", text = "I don't know anything about that, and I'm too tired to guess." } },
  },
}

-- Jose: one of the six; laughs easily and fills his pockets along the road.
P:NPC {
  key = "jose_goldshire", id = TODO_NPC("Jose"), name = "Jose", gender = "male",
  bible = "bibles/missed.md", role = "child", tier = "service", communities = { "goldshire" },
  temper = { "merry" }, values = { "curious" }, notices = { "wonder" },
  impression = {
    first = "Jose giggles his way along the road with his pockets bulging, and darts out of the children's ring whenever something shiny catches his eye. He showed me a beetle as if it were a crown jewel.",
    third = "{name} met Jose, the laughing collector among the six children who march out of Goldshire.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You came back! I saved you something from my pocket, but I can't remember which pocket." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "I'm not showing you anything from my pockets today, and I'm not playing with you either." },
    { id = "g_default", text = "Hello! Do you want to see what I found? It's in this pocket, or it might be in the other one." },
    { id = "g_back", when = { metBefore = true }, text = "You came back! I've found three new things since you went, and one of them is still alive." },
  },
  notice = {
    { id = "n_herb", cat = "wonder", when = { profession = "Herbalism" },
      text = "You pick things up off the ground as well! I can tell by your fingers, because mine go green just the same." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = { { id = "h_default", text = "I'm Jose! I'm supposed to be guarding the king, but there's such a lot on the ground between here and Stormwind, and nobody else ever looks down." } },
      again = {
        { id = "h_again", text = "I've got more pockets if you want to see more things!" },
        { id = "h_again2", text = "Another one! I like questions!" },
      },
      choices = {
        { text = "What have you found today?", next = "found" },
        { text = "Aaron says you walk at the back.", next = "back" },
        { text = "You laugh a good deal, Jose.", next = "laugh" },
        { text = "What's the rarest thing you've ever found?", next = "yrare" },
        { text = "Do your parents mind the collection?", next = "yparents" },
        { text = "I'm a gnome. We collect things too.", next = "ygnome", when = { race = "Gnome" } },
        { text = "Show me the green and purple beetle.", next = "e3_beetle" },
        { text = "Where's the best place to find things?", next = "q7_spot" },
        { text = "What's in my pockets, do you think?", next = "q7_pock" },
        { text = "Mind the beetles, Jose.", next = "END" },
      },
    },
    found = {
      lines = { { id = "f_default", text = "A feather, a bent nail, a river stone with a stripe right round it, and a beetle that's green on top and purple underneath. The beetle's the best one, but he keeps walking out of my pocket." } },
      choices = {
        { text = "Where do you keep it all?", next = "keep" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    keep = {
      lines = { { id = "k_default", text = "In a box under my bed, upstairs in the big house. Lisa says it smells, and it does a little, but that's only because of the mushroom, and I'm not throwing the mushroom away." } },
      choices = { { text = "Every collection has one mushroom. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    back = {
      lines = { { id = "b_default", text = "That's my punishment for leaving my corner, only it's the best place to be! You can see what everyone else kicked up and didn't notice, and nobody tells you to hurry." } },
      choices = { { text = "Don't tell Aaron that. Something else.", next = "BACK" } },
    },
    laugh = {
      lines = { { id = "l_default", text = "Everything's funny if you look at it properly, like John's face when the road goes uphill. He sighs like a great big bellows, and then I laugh, and then he sighs at me for laughing." } },
      choices = { { text = "Poor John. Something else.", next = "BACK" } },
    },
    yrare = {
      narr = "He lowers his voice and pats a pocket that clinks.",
      lines = { { id = "yra_default", text = "A coin with a lion on it, only the lion's wrong, it's got a crown with spikes. I found it by the old graveyard near Northshire, and Aaron says it might be from Lordaeron, from before the war, from somebody who isn't alive any more." } },
      choices = {
        { text = "Maybe you should give it back to the graveyard.", next = "ycoin" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    ycoin = {
      lines = { { id = "yco_default", text = "Give it back? But nobody's looking after it there, and I'd look after it properly. Is it stealing if the person it belonged to isn't here any more?" } },
      choices = {
        { text = "Keep it safe. That honours them too.", next = "BACK", reply = "I will! I'll polish it every Sunday.", fx = { align = { honor = -1 } } },
        { text = "Put it back. It belongs to the dead.", next = "BACK", reply = "Oh. All right, but I'm saying sorry to it first.", fx = { align = { honor = 1 } } },
      },
    },
    yparents = {
      lines = { { id = "ypa_default", text = "I live with my aunt in the big house, because my mother's in Stormwind sewing for a lady, and she sends for me in the winter. Auntie doesn't mind the box as long as it stays under the bed and nothing in it climbs out at night." } },
      choices = {
        { text = "Does anything climb out?", next = "yclimb" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    yclimb = {
      lines = { { id = "ycl_default", text = "Only once, a frog, and it was a very small frog, and it was Lisa who screamed, not Auntie. Cameron made a law about frogs after that, but I don't think it applies to toads, so I'm being careful about which I pick up." } },
      choices = { { text = "A sound legal mind. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    ygnome = {
      lines = { { id = "ygn_default", text = "Do you? What sort of things? Cogs and springs and little bits of brass? If you've got a spare cog I'd trade you my striped stone for it, and that's a very good trade, because the stripe goes all the way round." } },
      choices = { { text = "A generous offer. Something else.", next = "BACK" } },
    },
    e3_beetle = {
      lines = {
        { id = "e3_beetle_l0", text = "Here, look, but gently, because he's asleep, I think, or he's thinking. When you turn him to the light he goes blue, and then green again, and nobody else has ever found one like him in the whole of Goldshire." },
      },
      choices = {
        { text = "You should let him go before he gets hungry.", next = "e3_beetle2" },
        { text = "He's a handsome beetle, Jose.", next = "BACK" },
      },
    },
    e3_beetle2 = {
      lines = {
        { id = "e3_beetle2_l0", text = "Oh. I didn't think about him being hungry. I'll put him back by the bridge where I found him, then, and I'll visit him tomorrow, if he'll stay there." },
      },
      choices = {
        { text = "That's kind. Something else.", next = "BACK" },
        { text = "Beetles rarely stay put.", next = "BACK" },
      },
    },
    q7_spot = {
      lines = {
        { id = "q7_spot_l0", text = "The ditches by the Goldshire road, right after it rains, because the rain washes everything up from underneath. I've found three arrowheads that way, black iron ones, and they're nothing like the ones the hunters use." },
      },
      choices = {
        { text = "Do you know whose they were?", next = "q7_spot2" },
        { text = "Mind your fingers on those, Jose.", next = "BACK" },
      },
    },
    q7_spot2 = {
      lines = {
        { id = "q7_spot2_l0", text = "Aaron says they're from the First War, when the orcs came through Elwynn and burned everything, and that I shouldn't keep them. I do, though, only in a different box, a quiet one, because they feel sad." },
      },
      choices = {
        { text = "A quiet box sounds right for them.", next = "BACK" },
        { text = "They're history, Jose. Ask me something else?", next = "BACK" },
      },
    },
    q7_pock = {
      lines = {
        { id = "q7_pock_l0", text = "Ooh, let me guess! Something heavy, something that smells, and something you've forgotten you had, because everybody's got one of those. Go on, tell me if I'm right!" },
      },
      choices = {
        { text = "Copper ore from the Fargodeep, mostly.", next = "q7_pock2", when = { profession = "Mining" }, reply = "Ore! Real ore! That's the heavy one, so I was right about the first part." },
        { text = "Herbs, and they do smell.", next = "q7_pock2", when = { profession = "Herbalism" }, reply = "I knew it, I could smell you from the road, in a nice way." },
        { text = "Nothing but crumbs, I'm afraid.", next = "q7_pock2", reply = "Crumbs count! Crumbs are what you forgot you had." },
        { text = "That's my business, little magpie.", next = "q7_pock2", when = { class = "ROGUE" }, fx = { trait = { witty = 1 } }, reply = "A magpie! I like that, I'm going to be called Magpie now." },
      },
    },
    q7_pock2 = {
      lines = {
        { id = "q7_pock2_l0", text = "Everybody's pockets are a sort of collection, only most people don't look after theirs properly. If you ever find a beetle that goes blue in the light, you'll know where to bring it." },
      },
      choices = {
        { text = "I'll keep an eye out.", next = "BACK" },
        { text = "Your collection is safe from me. One more thing?", next = "BACK" },
      },
    },
  },
  topics = {
    hogger = { { id = "yt_hogger", text = "If somebody killed Hogger, I'd like one of his teeth for the box. Just a small one, I'm not greedy." } },
    beetles = { { id = "yt_beetle", text = "The best beetles live under the logs by the Stonefield fence. The purple ones bite, but only a bit." } },
    northshire = { { id = "yt_north", text = "Northshire has the best stones, round the back of the abbey where the monks don't sweep." } },
    background = { { id = "tp_bg", text = "I live in Goldshire with the others, and I've got the bed by the window, and the box under it." } },
    _none = { { id = "tp_none", text = "I don't know that one! Is it something you can find on the ground?" } },
  },
}

-- Lisa: one of the six; knows every face on the road and what they're about.
P:NPC {
  key = "lisa_goldshire", id = TODO_NPC("Lisa"), name = "Lisa", gender = "female",
  bible = "bibles/missed.md", role = "child", tier = "service", communities = { "goldshire" },
  temper = { "chatty" }, values = { "friendly" }, notices = { "stranger" },
  impression = {
    first = "Lisa waves at everyone the marching children pass, and most of them wave back by name. She told me more about the Goldshire road in a minute than a guard would in an hour.",
    third = "{name} met Lisa, who knows every face on the road among the six children who march out of Goldshire.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "It's you! I told everybody on the road you'd come back, and nobody believed me!" },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You're mean, and I'm telling Guard Thomas all about you." },
    { id = "g_default", text = "Hello! I haven't seen you on this road before, and I know nearly everybody on this road." },
    { id = "g_back", when = { metBefore = true }, text = "Hello again! I told Guard Thomas about you, and he said he thinks he knows who I mean." },
  },
  notice = {
    { id = "n_elf", cat = "stranger", when = { race = "NightElf" },
      text = "You're one of the elves from over the sea! Your ears are even longer than people said, and I think they're lovely." },
    { id = "n_dwarf", cat = "stranger", when = { race = { "Dwarf", "Gnome" } },
      text = "You've come all the way from the mountains, haven't you? Smith Argus says the best hammers come from there." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = { { id = "h_default", text = "I'm Lisa. We march to Northshire and Stormwind and back, and I say hello to everybody on the way, because it's rude not to and because they tell you things." } },
      again = {
        { id = "h_again", text = "Me? I know lots! What do you want to hear?" },
        { id = "h_again2", text = "Anybody at all, I know everybody." },
      },
      choices = {
        { text = "Who do you meet on the road?", next = "who" },
        { text = "What have people told you lately?", next = "told" },
        { text = "You must be the friendly one.", next = "friendly" },
        { text = "What's the biggest secret you know?", next = "ysecret" },
        { text = "Who looks after you all?", next = "ywho" },
        { text = "I came over the sea from Darnassus.", next = "ydarn", when = { race = "NightElf" } },
        { text = "What's Guard Thomas like?", next = "e3_thomas" },
        { text = "You make Cameron's crown every morning, I hear.", next = "q7_crown" },
        { text = "You haven't asked where I'm going.", next = "q7_hello" },
        { text = "Goodbye, Lisa.", next = "END" },
      },
    },
    who = {
      lines = { { id = "w_default", text = "Guard Thomas at the east bridge when we go that far, and the wagon man by the crossroads, and the brothers at the abbey. Brother Neals gave us each a grape once, and Cameron said it was tribute." } },
      choices = {
        { text = "Who's the nicest of them?", next = "nicest" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    nicest = {
      lines = { { id = "n_default", text = "The guards at the Stormwind gate, because they pretend we're a real patrol and ask for our report. I always give it, and I always say the road is safe, even when Dana's seen a wolf." } },
      choices = { { text = "A good report. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    told = {
      lines = { { id = "t_default", text = "That there are bandits in red masks in the woods, and that a great big gnoll called Hogger lives down past the Stonefield farm. We aren't allowed to march that way, and I don't want to, whatever Dana says." } },
      choices = { { text = "Stay well away from him. Something else.", next = "BACK" } },
    },
    friendly = {
      lines = { { id = "f_default", text = "Somebody has to be, because Aaron's counting and Cameron's being grand and John's cross about his feet. If nobody waved, people would think we were a very strange lot of children." } },
      choices = { { text = "Nobody could think that. Something else.", next = "BACK" } },
    },
    ysecret = {
      narr = "She checks that Cameron isn't listening, then leans close.",
      lines = { { id = "yse_default", text = "That the man who sells the wagon goods at the crossroads isn't from Elwynn at all, he's from Westfall, and he left because his farm was taken by the red masks. He told me not to tell anyone, but you aren't anyone, you're a hero." } },
      choices = {
        { text = "You shouldn't share what he told you.", next = "yshare" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    yshare = {
      lines = { { id = "ysh_default", text = "But if everybody knew, people would be kind to him, wouldn't they? Isn't it better to tell a sad secret so people can help?" } },
      choices = {
        { text = "A promise is a promise. Keep it.", next = "BACK", reply = "All right. I promise I'll keep it from now on.", fx = { align = { honor = 1 } } },
        { text = "Telling it might help him. Tell kindly.", next = "BACK", reply = "Me too! I'll only tell the nice people.", fx = { align = { honor = -1 } } },
      },
    },
    ywho = {
      lines = { { id = "ywh_default", text = "Missus Hargrove upstairs in the big house, mostly, and all the mothers take turns besides. When the six of us come home dusty she lines us up by the pump and scrubs us one at a time, and Cameron goes last because he's the king." } },
      choices = {
        { text = "Is she kind to you?", next = "ykind" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ykind = {
      lines = { { id = "yk_default", text = "Ever so kind, though she pretends she isn't. She lost her own boy to the fever two winters ago, so she says she's got six now to make up the number, and she's very strict about bedtimes." } },
      choices = { { text = "You're lucky to have her. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    ydarn = {
      lines = { { id = "yd_default", text = "Across the whole sea! Is it true your trees are so big you live inside them? Dana wants to go and see, but I want to go and say hello to everybody, because I bet nobody there has heard of Goldshire." } },
      choices = { { text = "Some have, now. Something else.", next = "BACK" } },
    },
    e3_thomas = {
      lines = {
        { id = "e3_thomas_l0", text = "He's ever so tall and he's got a moustache like a broom, and he guards the bridge in the east where the river goes under. He lets us cross if we give him the password, and the password's \"Lisa says hello\", which I made up." },
      },
      choices = {
        { text = "Has he ever told you anything about the road?", next = "e3_thomas2" },
        { text = "That's a fine password.", next = "BACK" },
      },
    },
    e3_thomas2 = {
      lines = {
        { id = "e3_thomas2_l0", text = "He told me there are more gnolls in the woods than last year, and that I should keep the others on the road, and not go near the Jasperlode. I told Cameron, and Cameron made it a royal law." },
      },
      choices = {
        { text = "A good law. Something else.", next = "BACK" },
        { text = "Listen to Guard Thomas, Lisa.", next = "BACK" },
      },
    },
    q7_crown = {
      lines = {
        { id = "q7_crown_l0", text = "Every morning, from the oak by the pump, before anyone's awake. I put one acorn in it for luck, and Cameron never notices, so the luck's working." },
      },
      choices = {
        { text = "Dana thinks you should be king yourself.", next = "q7_crown2" },
        { text = "An acorn for luck. That's sweet of you.", next = "BACK" },
      },
    },
    q7_crown2 = {
      lines = {
        { id = "q7_crown2_l0", text = "She says that every week, and every week I say no, because if I wore the crowns I'd never stop fiddling with the leaves. I'd rather make the king than be one, and that's a secret, so don't tell Cameron." },
      },
      choices = {
        { text = "A kingmaker, then.", next = "BACK" },
        { text = "Your secret's safe. Something else, Lisa?", next = "BACK" },
      },
    },
    q7_hello = {
      lines = {
        { id = "q7_hello_l0", text = "No, I haven't, and I always ask, so I can say hello properly next time. Where are you going?" },
      },
      choices = {
        { text = "To Westfall, to help the farmers.", next = "q7_hello2", fx = { trait = { kind = 1 } }, reply = "Westfall! Then you can say hello to the wagon man's farm for him, if it's still there." },
        { text = "Up to the abbey, to train.", next = "q7_hello2", when = { maxLevel = 10 }, reply = "Brother Neals is there! Tell him Lisa says hello, and he'll know who you mean." },
        { text = "Home to Ironforge, someday.", next = "q7_hello2", when = { race = "Dwarf" }, reply = "Under a mountain! Say hello to the mountain from Goldshire." },
        { text = "Wherever the road goes.", next = "q7_hello2", reply = "That's everywhere, so you'll need a lot of hellos." },
      },
    },
    q7_hello2 = {
      lines = {
        { id = "q7_hello2_l0", text = "I'll tell Guard Thomas, so he'll look out for you on the bridge. He says I'm the best messenger in Elwynn because I never forget a name, and I never do, except Jose's beetles, because there are too many." },
      },
      choices = {
        { text = "Thank you, Lisa.", next = "BACK" },
        { text = "The best messenger in Elwynn. I've another question.", next = "BACK" },
      },
    },
  },
  topics = {
    stormwind = { { id = "yt_sw", text = "The gate guards at Stormwind always ask for our report, and I always give it properly." } },
    goldshire = { { id = "yt_gold", text = "Everybody in Goldshire waves at us, except the smith, who's always busy, and he still nods." } },
    background = { { id = "tp_bg", text = "I live in the big house in Goldshire with the others, and I walk on the right-hand corner at the back." } },
    _none = { { id = "tp_none", text = "Nobody's told me about that yet, but I'll ask at the gate when we get there." } },
  },
}

-- Joshua: plays behind the Goldshire smithy with Bo and Mark; the doubter of the three.
P:NPC {
  key = "joshua_goldshire", id = TODO_NPC("Joshua"), name = "Joshua", gender = "male",
  bible = "bibles/missed.md", role = "child", tier = "service", communities = { "goldshire" },
  temper = { "doubting" }, values = { "clever" }, notices = { "kit" },
  impression = {
    first = "Joshua plays behind Goldshire's forge with two other boys and believes nothing until he's seen it. He looked me over for some time before deciding I was probably a real adventurer.",
    third = "{name} met Joshua, a Goldshire boy who plays behind the smithy with Bo and Mark.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "It's you! I told Bo you were real, and this time I believed it myself." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Go away. I've decided I don't like you, real or not." },
    { id = "g_default", text = "Are you a real adventurer, or do you only dress like one? Bo says every one of you is real, but Bo believes anything." },
    { id = "g_back", when = { metBefore = true }, text = "It's you. I've decided you're real, so you needn't prove it again." },
  },
  notice = {
    { id = "n_kit", cat = "kit", when = { minLevel = 20 },
      text = "That's proper gear, that is, with real dents in it. You didn't get those in Elwynn." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = { { id = "h_default", text = "I'm Joshua. Me and Bo and Mark play back here behind the forge, where it's warm and where Smith Argus can only see us if he turns right round." } },
      again = {
        { id = "h_again", text = "Fine, but I've still got questions for you after, mind." },
        { id = "h_again2", text = "Your turn, then." },
      },
      choices = {
        { text = "What do you three play at?", next = "play" },
        { text = "Bo told me you didn't believe him.", next = "believe" },
        { text = "I could show you something real.", next = "show", when = { class = { "MAGE", "WARLOCK", "PRIEST", "DRUID", "SHAMAN" } } },
        { text = "What do you want to be when you're grown?", next = "ygrown" },
        { text = "Have you ever seen a real Defias?", next = "ydefias" },
        { text = "I'm a dwarf, lad, and quite real.", next = "ydwarf", when = { race = "Dwarf" } },
        { text = "Have you ever seen the big library in Stormwind?", next = "e3_library" },
        { text = "What's Smith Argus like, up close?", next = "q7_argus" },
        { text = "You said you had questions for me.", next = "q7_q" },
        { text = "Stay out of the smith's way.", next = "END" },
      },
    },
    play = {
      lines = { { id = "p_default", text = "Guards and Defias, mostly, and nobody wants to be the Defias, so we draw straws. Mark's got a red kerchief his mother doesn't know about, and whoever loses has to wear it." } },
      choices = {
        { text = "Who wins, the guards or the Defias?", next = "wins" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    wins = {
      lines = { { id = "w_default", text = "The guards are supposed to, but Mark's too quick when he's the bandit, and he gets clean away to the pond every time. I've told Bo we need a fourth so we can surround him properly." } },
      choices = { { text = "Sound tactics. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    believe = {
      lines = { { id = "b_default", text = "Well, he says a lot of things. He said he saw a bear that talked, and he said Hogger was as tall as the inn, and you can't believe all of it, can you?" } },
      choices = { { text = "Some of it might be true. Something else.", next = "BACK" } },
    },
    show = {
      lines = { { id = "s_default", text = "Real magic? Go on, then, but do it small, because Argus threw a bucket of water at the last person who made sparks near his coal. I'll believe it when I've seen it." } },
      choices = {
        { text = "[Cup a small glow in your palm] There, and nowhere near the coal.", next = "BACK", reply = "It's real, and it doesn't even flicker! Bo said magic was all tricks and mirrors. Wait till I tell him he's wrong.", fx = { affinity = 1 } },
        { text = "Small it is. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    ygrown = {
      lines = {
        { id = "ygr_default", text = "A scholar, in the big library in Stormwind, where they write down everything that's true and nothing that isn't. I'd sort out all the stories Bo tells and put the true ones on one shelf and the rubbish on another." },
        { id = "ygr_mage", when = { class = "MAGE" }, text = "A wizard, maybe, like you, because wizards have to know what's true or their spells go wrong. Or a scholar in the Stormwind library, sorting Bo's stories into true ones and rubbish." },
      },
      choices = {
        { text = "Which shelf would be fuller?", next = "yshelf" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    yshelf = {
      lines = { { id = "ysh_default", text = "The rubbish shelf, easily, though I'll admit the bit about Hogger turned out truer than I thought. Bo says that proves everything he says is true, and I say it proves he got lucky once." } },
      choices = { { text = "A fair verdict. Something else.", next = "BACK" } },
    },
    ydefias = {
      narr = "He goes suddenly quiet and picks at the edge of the smithy's wall.",
      lines = { { id = "yd_default", text = "My uncle joined them. He was a stonemason in Stormwind, and the nobles never paid the masons what they were owed, so he went to Westfall angry and never came back. Father says he's a thief now, and we aren't to say his name." } },
      choices = {
        { text = "The nobles wronged him. He had cause.", next = "yuncle", reply = "So do I, only I can't say it at home.", fx = { align = { order = -1 } } },
        { text = "Being cheated doesn't make thieving right.", next = "yuncle", reply = "No, I suppose it doesn't, and Father would box my ears for thinking otherwise.", fx = { align = { order = 1 } } },
      },
    },
    yuncle = {
      lines = { { id = "yu_default", text = "That's why I always play the guard, and never the bandit if I can help it. If I'm a guard, maybe it means I won't turn out like him. That's not a silly thing to think, is it?" } },
      choices = { { text = "Not silly at all. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    ydwarf = {
      lines = { { id = "ydw_default", text = "You are, aren't you? Bo said dwarves can drink a whole barrel of ale and still walk straight, and I said that was rubbish. Don't tell me if it's true, though, because I'll never hear the end of it." } },
      choices = { { text = "My lips are sealed. Something else.", next = "BACK" } },
    },
    e3_library = {
      lines = {
        { id = "e3_library_l0", text = "Only through the doors, once, when Mother took me to the Keep on business. There were more books than I could count, and a man in a long coat who looked at me as if I might steal one, so I put my hands behind my back." },
      },
      choices = {
        { text = "That would be Donyal Tovald, I'd guess.", next = "e3_library2" },
        { text = "Libraries are like that with children.", next = "BACK" },
      },
    },
    e3_library2 = {
      lines = {
        { id = "e3_library2_l0", text = "Is that his name? I'm going to write to him and ask if he needs a helper, because I'd be good at telling which books are true. Mother says he'll want somebody older, but I'll be older soon." },
      },
      choices = {
        { text = "Write to him. Something else.", next = "BACK" },
        { text = "Grow a little first, Joshua.", next = "BACK" },
      },
    },
    q7_argus = {
      lines = {
        { id = "q7_argus_l0", text = "Grumpy, but he lets us stand by the forge in winter if we work the bellows, and he only throws water when somebody touches the coal. He says his best apprentice went to the dwarves in Stormwind, and he says it like it hurts." },
      },
      choices = {
        { text = "That would be Dane Lindgren.", next = "q7_argus2" },
        { text = "Grumpy smiths are the warm ones.", next = "BACK" },
      },
    },
    q7_argus2 = {
      lines = {
        { id = "q7_argus2_l0", text = "That's him! Dane writes to Argus every month, and Argus reads the letters out loud to the horses in the stable when he thinks nobody's there. I've heard him, and I've never told, and I'm only telling you because you already knew Dane." },
      },
      choices = {
        { text = "Your secret's safe.", next = "BACK" },
        { text = "Argus is prouder than he lets on. Something else?", next = "BACK" },
      },
    },
    q7_q = {
      lines = {
        { id = "q7_q_l0", text = "I do. Have you actually seen Hogger? Bo says he's as tall as the inn, and I need to know which shelf to put it on." },
      },
      choices = {
        { text = "I've fought him. He's big, but not inn-big.", next = "q7_q2", when = { minLevel = 10 }, fx = { trait = { brave = 1 } }, reply = "Not inn-big! I knew it, I knew Bo was making it bigger." },
        { text = "Never, and I'd rather not.", next = "q7_q2", fx = { trait = { cautious = 1 } }, reply = "That's the most sensible thing a grown-up's said to me all week." },
        { text = "Taller than the inn, and he breathes fire.", next = "q7_q2", fx = { trait = { witty = 1 } }, reply = "He does not! You're as bad as Bo, you are." },
      },
    },
    q7_q2 = {
      lines = {
        { id = "q7_q2_l0", text = "Now I have to decide which shelf, and that's the hardest part of being a scholar, because people look so honest when they say things. I'm putting it on a third shelf, for things I'm still deciding about." },
      },
      choices = {
        { text = "A third shelf is wise.", next = "BACK" },
        { text = "The deciding shelf. I like it. One more thing?", next = "BACK" },
      },
    },
  },
  topics = {
    argus = { { id = "yt_argus", text = "Smith Argus pretends he doesn't see us behind the forge, but he leaves the side door open in winter so we're warm." } },
    defias = { { id = "yt_defias", text = "The Defias are only angry masons who turned bad. That's the truth, whatever the songs say." } },
    background = { { id = "tp_bg", text = "I've always lived in Goldshire. We play behind the smithy most days, till somebody's mother calls." } },
    _none = { { id = "tp_none", text = "I don't know that, and I'm not going to pretend I do, like some people." } },
  },
}

-- Mark: plays behind the Goldshire smithy with Bo and Joshua; quick, cheeky, always in trouble with Argus.
P:NPC {
  key = "mark_goldshire", id = TODO_NPC("Mark"), name = "Mark", gender = "male",
  bible = "bibles/missed.md", role = "child", tier = "service", communities = { "goldshire" },
  temper = { "cheeky" }, values = { "fun" }, notices = { "wonder" },
  impression = {
    first = "Mark is the fastest of the three boys behind Goldshire's forge, and by the smith's shouting he is also the one who gets blamed. He grinned the whole time we spoke, as if he'd just got away with something.",
    third = "{name} met Mark, the quick, cheeky Goldshire boy who plays behind the smithy with Bo and Joshua.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "It's you! Stand right there, would you, so Argus can't see me." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh. It's you. Mum says I'm not to talk to you, and Argus would agree with her." },
    { id = "g_default", text = "I didn't do it! Oh, you're not Argus. Hello, then." },
    { id = "g_back", when = { metBefore = true }, text = "Hello again! Is Argus looking this way? Stand just there, would you, so he can't see me." },
  },
  notice = {
    { id = "n_pet", cat = "wonder", when = { class = "HUNTER" },
      text = "Do you have an animal that follows you about? I had a lamb once for a whole afternoon, till Argus found it by the forge." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = { { id = "h_default", text = "I'm Mark! I'm the fastest runner in Goldshire, faster than Bo and loads faster than Joshua, and I can get from the forge to the pond before Argus has finished saying my name." } },
      again = {
        { id = "h_again", text = "Quick, before somebody's it!" },
        { id = "h_again2", text = "Anything! Try me with anything!" },
      },
      choices = {
        { text = "The smith seems to shout at you a lot.", next = "argus" },
        { text = "Bo says you laugh at his sword practice.", next = "bo" },
        { text = "I heard something about a lamb.", next = "lamb" },
        { text = "Have you ever run farther than the pond?", next = "yfar" },
        { text = "What are you afraid of?", next = "yafraid" },
        { text = "I'm a rogue. I know about running.", next = "yrogue", when = { class = "ROGUE" } },
        { text = "You said the gnolls took the Maclure sheep.", next = "e3_sheep" },
        { text = "Where did you get that red kerchief?", next = "q7_kerch" },
        { text = "Where's the best hiding place in Goldshire?", next = "q7_hide" },
        { text = "Run along, Mark.", next = "END" },
      },
    },
    argus = {
      lines = { { id = "a_default", text = "It's not fair! I'm only the quickest, so I get there first whenever something falls over, and then it looks like it was me." } },
      choices = {
        { text = "And was it you?", next = "wasit" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    wasit = {
      lines = { { id = "w_default", text = "Sometimes, but not the time with the horseshoes, and that's the one he's still cross about. That was Joshua, and I never told, so you mustn't either." } },
      choices = { { text = "Your secret's safe. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    bo = {
      lines = { { id = "b_default", text = "Only because he holds his stick like he's sweeping the step! He's getting better, though, and I'd never say so to him, because then he'd stop trying to show me." } },
      choices = { { text = "That's kinder than it sounds. Something else.", next = "BACK" } },
    },
    lamb = {
      lines = { { id = "l_default", text = "It followed me from the Maclure fence, honest, and I only wanted it to get warm by the forge. Argus said no more animals near the coals ever again, so now it's a rule, and it's my fault it's a rule." } },
      choices = { { text = "A warm lamb is a fair cause. Something else.", next = "BACK" } },
    },
    yfar = {
      lines = { { id = "yfa_default", text = "Once all the way to the Eastvale logging camp, to see if I could, and I could! But it was dark when I got back, and Mother was standing at the door with her arms folded, and that was the slowest walk home I've ever done." } },
      choices = {
        { text = "Was she very angry?", next = "yangry" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    yangry = {
      lines = { { id = "yan_default", text = "She wasn't angry, she was crying, which was worse. She said the woods are full of wolves and red masks now, and that I'm all she's got since Father went to fight the orcs. I still want to run to Stormwind one day, though. Should I?" } },
      choices = {
        { text = "Stay close. Your mother needs you.", next = "BACK", reply = "Yeah. I'll wait till I'm bigger, then.", fx = { align = { honor = 1 } } },
        { text = "Run while you're young. Tell her first.", next = "BACK", reply = "I'll leave her a note! A big one.", fx = { align = { honor = -1 } } },
      },
    },
    yafraid = {
      narr = "He stops bouncing on his toes for the first time since you arrived.",
      lines = { { id = "yaf_default", text = "Being slow, I suppose, because the slow ones get caught. Not in games, I mean really. When the gnolls took the Maclure sheep, the slow ones were the ones that went, and I've thought about that ever since." } },
      choices = {
        { text = "Speed isn't everything, Mark.", next = "yspeed" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    yspeed = {
      lines = { { id = "ysp_default", text = "Clever matters more than quick, maybe. But clever didn't save the sheep either, did it? I'll keep running, just in case." } },
      choices = { { text = "Fair enough. Something else.", next = "BACK" } },
    },
    yrogue = {
      lines = {
        { id = "yro_default", text = "You do? Then you know the trick is never to run in a straight line, because that's what the grown-ups expect. Go round the water trough, under the cart, and you're gone before they've turned." },
        { id = "yro_halfling", when = { race = "Gnome" }, text = "You must be quick, being so small! The trick is never to run in a straight line, so go round the trough and under the cart, and you're gone before anyone's turned." },
      },
      choices = { { text = "I'll remember that. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    e3_sheep = {
      lines = {
        { id = "e3_sheep_l0", text = "Three of them, from the far field, in the night, and they left the fence knocked flat and the gate wide open. I ran over in the morning because I heard the shouting, and old Maclure was standing in the field with his hat in his hands." },
      },
      choices = {
        { text = "Did anyone go after the gnolls?", next = "e3_sheep2" },
        { text = "That's a sad sight, Mark.", next = "BACK" },
      },
    },
    e3_sheep2 = {
      lines = {
        { id = "e3_sheep2_l0", text = "A guard from Goldshire, and two of the Maclure boys with pitchforks, but they came back without the sheep. I asked if I could go next time, because I'm fastest, and everybody said no very loudly." },
      },
      choices = {
        { text = "They were right. Something else.", next = "BACK" },
        { text = "Be fast for other reasons, Mark.", next = "BACK" },
      },
    },
    q7_kerch = {
      lines = {
        { id = "q7_kerch_l0", text = "I found it caught on a bramble by the Jasperlode road, and Joshua says it's a real one, a proper Defias one. That's why nobody wants to wear it, and why we draw straws." },
      },
      choices = {
        { text = "You should hand it in, Mark.", next = "q7_kerch2", fx = { learn = { "defias" } } },
        { text = "A real bandana makes a better game.", next = "BACK", reply = "I said so! Joshua says it's bad luck." },
      },
    },
    q7_kerch2 = {
      lines = {
        { id = "q7_kerch2_l0", text = "There's a lady at the Eastvale camp who pays for them, Sara Timberlain, because she sews things out of the red cloth. Only I'd have to walk to Eastvale again, and you know what happened last time I did that." },
      },
      choices = {
        { text = "Maybe ask an adventurer to take it.", next = "BACK" },
        { text = "Your mother would want you home. Something else?", next = "BACK" },
      },
    },
    q7_hide = {
      lines = {
        { id = "q7_hide_l0", text = "Not the cellar under the Lion's Pride, because there are people down there in robes who light purple candles and tell me to go away. So now it's the hayloft over the stable, where you can see the whole square and nobody looks up." },
      },
      choices = {
        { text = "Robed people with purple candles?", next = "q7_hide2" },
        { text = "Nobody ever looks up. Good spot.", next = "BACK" },
      },
    },
    q7_hide2 = {
      lines = {
        { id = "q7_hide2_l0", text = "Innkeeper Farley says they're scholars and they pay their rent, but scholars don't smell like burnt hair, do they? I've stopped going down there even on dares, and I'm the bravest one." },
      },
      choices = {
        { text = "Stay out of that cellar, Mark.", next = "BACK" },
        { text = "They're my own sort. They'll do you no harm.", next = "BACK", when = { class = "WARLOCK" }, reply = "Your sort? Then why do they look at me like I'm a candle?" },
      },
    },
  },
  topics = {
    argus = { { id = "yt_argus", text = "Argus shouts the loudest of anyone in Goldshire, but he's never actually caught me." } },
    pond = { { id = "yt_pond", text = "The pond by the road is the finish line, always. Everybody knows that." } },
    background = { { id = "tp_bg", text = "I live in Goldshire, and I play behind the smithy with Bo and Joshua. I'm the fast one." } },
    _none = { { id = "tp_none", text = "Don't know! Ask Joshua, he likes knowing things." } },
  },
}

-- Markus: the boy in Clara Charles's garden, digging for treasure in the cabbages.
P:NPC {
  key = "markus", id = TODO_NPC("Markus"), name = "Markus", gender = "male",
  bible = "bibles/missed.md", role = "child", tier = "service", communities = {},
  temper = { "eager" }, values = { "brave" }, notices = { "kit" },
  impression = {
    first = "Markus digs in the garden outside Clara Charles's farmhouse with a wooden spoon and enormous purpose. He is quite certain there is treasure under the cabbages, and he asked what I'd found under mine.",
    third = "{name} met Markus, the boy who plays in the garden of Clara Charles's farm.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Hello again! I dug up a real treasure in the cabbages, and you're the only one I'll show." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "I'm not playing with you today, and you have to stay out of the cabbages." },
    { id = "g_default", text = "Mind the cabbages! Well, mind the ones that are left, because I've had to move a few." },
    { id = "g_back", when = { metBefore = true }, text = "You're back! I played at being you all week, and I beat four gnolls, but they were fence posts really." },
  },
  notice = {
    { id = "n_miner", cat = "kit", when = { profession = "Mining" },
      text = "Is that a real pick? I've only got a spoon, and it bends when I hit a stone." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = { { id = "h_default", text = "I'm Markus, and this is my dig. There's treasure under here somewhere, because farms always have treasure buried on them, and I've only got this row and the next one left to try." } },
      again = {
        { id = "h_again", text = "Did you want something else? I can dig and talk." },
        { id = "h_again2", text = "One more, and then I've got to get back to it." },
      },
      choices = {
        { text = "What have you dug up so far?", next = "dug" },
        { text = "What does Clara say about the cabbages?", next = "clara" },
        { text = "What will you do with the treasure?", next = "treasure" },
        { text = "What makes you think the treasure is here?", next = "ywhy" },
        { text = "Where are your parents, Markus?", next = "yparents" },
        { text = "I'm a miner. Want a tip?", next = "ytip", when = { profession = "Mining" } },
        { text = "That's a very small shovel you've got there.", next = "e3_spoon" },
        { text = "Do the gnolls bother Clara's farm?", next = "q7_fence" },
        { text = "I've dug up a thing or two in my time.", next = "q7_mine" },
        { text = "Good digging, Markus.", next = "END" },
      },
    },
    dug = {
      lines = { { id = "d_default", text = "A button, some worms, half a horseshoe and a stone that looks a bit like a tooth. I'm keeping the tooth one, in case it's off a dragon." } },
      choices = {
        { text = "It might well be a dragon's.", next = "dragon" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    dragon = {
      lines = { { id = "dr_default", text = "I said so! Clara says it's only flint, but she didn't look at it properly, and she's never seen a dragon either, so she can't know." } },
      choices = { { text = "Keep it somewhere safe. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    clara = {
      lines = { { id = "c_default", text = "She says I'm to put every one back the way I found it, with the roots down. I do try, but they don't stand up as well afterwards, and I think the cabbages are just being difficult." } },
      choices = { { text = "Cabbages are like that. Something else.", next = "BACK" } },
    },
    treasure = {
      lines = { { id = "t_default", text = "Buy a real sword and a horse from the stables at Eastvale, and go and be an adventurer like you. I'd leave some for Clara as well, for a new fence, because the gnolls keep looking at ours." } },
      choices = { { text = "That's a good plan. Something else.", next = "BACK" } },
    },
    ywhy = {
      lines = { { id = "ywy_default", text = "Treasure, that's why! Clara's grandfather was here before the orcs came, in the First War, and Clara says he buried the family silver so they wouldn't get it. Nobody ever found it again, since he forgot which row, and that's practically a treasure map!" } },
      choices = {
        { text = "If you find it, it's Clara's, though.", next = "ysilver" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ysilver = {
      lines = { { id = "ysi_default", text = "But I'd be the one who found it, after all this digging. Shouldn't the finder get some, or is that greedy?" } },
      choices = {
        { text = "It's hers. Give it all back.", next = "BACK", reply = "All right. But she'd better let me hold it first.", fx = { align = { honor = 1 } } },
        { text = "A finder's share is fair enough.", next = "BACK", reply = "I'll tell her that! Just a little share.", fx = { align = { honor = -1 } } },
      },
    },
    yparents = {
      narr = "His spoon stops halfway into the soil.",
      lines = { { id = "ypa_default", text = "My dad went to Westfall to work a farm there, and then the farms went bad, and nobody's heard from him since the harvest. Clara's my mum's cousin, so I stay here, and I dig, because if I find the silver he won't have to work anywhere." } },
      choices = {
        { text = "Has anyone looked for him?", next = "ylooked" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    ylooked = {
      lines = { { id = "ylo_default", text = "Clara wrote to Sentinel Hill, where the People's Militia is, and they wrote back that they'd keep an eye out. I think that means no, but I'm not supposed to say so, so I just dig faster instead." } },
      choices = { { text = "Keep hoping, Markus. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    ytip = {
      lines = {
        { id = "yti_default", text = "A real miner's tip? Yes, please! Is it about where to dig, or how to dig, because I'm all right at the how, it's the where that's giving me trouble." },
        { id = "yti_dwarf", when = { race = "Dwarf" }, text = "A real dwarf miner! Is it about where to dig or how? I'm all right at the how, but the where is giving me trouble, and dwarves always know the where." },
      },
      choices = { { text = "Dig near the old fence posts. Something else.", next = "BACK", reply = "Fence posts! Of course! Why didn't I think of that?" } },
    },
    e3_spoon = {
      lines = {
        { id = "e3_spoon_l0", text = "A spoon's slower, but it's careful, and treasure needs careful digging so you don't scratch the gold. Besides, Clara won't let me have the spade, not after the time I dug up the onions by mistake." },
      },
      choices = {
        { text = "A trowel would be better than a spoon.", next = "e3_spoon2" },
        { text = "Careful digging is wise.", next = "BACK" },
      },
    },
    e3_spoon2 = {
      lines = {
        { id = "e3_spoon2_l0", text = "A trowel! I'll ask Clara for one, and I'll promise to dig only in the corner where the cabbages already gave up. If I find the silver, I'll give her the first piece and say it was the trowel's idea." },
      },
      choices = {
        { text = "That's fair dealing. Something else.", next = "BACK" },
        { text = "Clara might still say no.", next = "BACK" },
      },
    },
    q7_fence = {
      lines = {
        { id = "q7_fence_l0", text = "They come to the edge of the wheat at dusk and sniff, and then they go back into the trees, and Clara keeps a lamp lit in the window all night. She says they're Hogger's lot, and that the Marshal has a poster up in Goldshire with a price on him." },
      },
      choices = {
        { text = "Do you know what the poster says?", next = "q7_fence2", fx = { learn = { "hogger" } } },
        { text = "A lamp in the window helps.", next = "BACK" },
      },
    },
    q7_fence2 = {
      lines = {
        { id = "q7_fence2_l0", text = "Wanted, in great big letters, and a drawing that Clara says doesn't look a bit like him, because he's uglier. If an adventurer collects it, I'm going to ask them to spend some on Clara's fence." },
      },
      choices = {
        { text = "A fine use for a bounty.", next = "BACK" },
        { text = "I'll mention it to whoever collects. Something else?", next = "BACK" },
      },
    },
    q7_mine = {
      lines = {
        { id = "q7_mine_l0", text = "Have you? Real treasure? What was it, and where?" },
      },
      choices = {
        { text = "Copper ore, out of the Fargodeep.", next = "q7_mine2", when = { profession = "Mining" }, reply = "Copper! That's nearly gold, if you squint." },
        { text = "A bandit's purse, off a bandit.", next = "q7_mine2", fx = { trait = { witty = 1 } }, reply = "That's not digging, that's fighting, but I suppose it counts." },
        { text = "Only roots and worms, like you.", next = "q7_mine2", fx = { trait = { kind = 1 } }, reply = "Then we're the same sort of treasure hunter, and that's nice." },
      },
    },
    q7_mine2 = {
      lines = {
        { id = "q7_mine2_l0", text = "Then I'm doing it right, because treasure hunters always find rubbish first and treasure last. Clara says that's true of most things, and then she sighs and goes inside." },
      },
      choices = {
        { text = "Rubbish first, treasure last. Keep at it.", next = "BACK" },
        { text = "Clara sounds wise. Ask me something else?", next = "BACK" },
      },
    },
  },
  topics = {
    clara = { { id = "yt_clara", text = "Clara pretends to be cross about the cabbages, but she saves me the burnt ends of the bread, which are the best bits." } },
    westfall = { { id = "yt_west", text = "Westfall is where my dad went. Everyone says it's gone bad there, but nobody says how." } },
    background = { { id = "tp_bg", text = "I live here on the farm with Clara. The garden's mine to play in, as long as I'm careful, and I'm nearly always careful." } },
    _none = { { id = "tp_none", text = "I don't know. Is it buried? I could look for it after this row." } },
  },
}

-- Merissa Stilwell: greets new arrivals at Northshire Abbey.
P:NPC {
  key = "merissa_stilwell", id = TODO_NPC("Merissa Stilwell"), name = "Merissa Stilwell", gender = "female",
  bible = "bibles/missed.md", role = "citizen", tier = "service", communities = { "northshire" },
  temper = { "warm" }, values = { "kind", "hopeful" }, notices = { "newcomer" },
  impression = {
    first = "Merissa Stilwell stands near Northshire Abbey with a smile for every recruit who comes up the road, and she remembers the ones who look frightened. She made the valley feel a good deal less like a muster ground.",
    third = "{name} met Merissa Stilwell, who welcomes new arrivals at Northshire.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Welcome back, friend! Northshire always feels a little brighter when you come down the path." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh. It's you. Welcome to Northshire, I suppose, though I'll ask you to be quick about it." },
    { id = "g_default", text = "Welcome to Northshire, {class}! You've picked a fine morning to arrive, kobolds notwithstanding." },
    { id = "g_back", when = { metBefore = true }, text = "It's good to see you again, {name}. The valley's been quieter since you started lending a hand." },
    { id = "g_voucher", when = { questActive = TODO_QUEST("Welcome!") }, text = "Ah, you've a voucher with you, I see! Let me have a look at it, and welcome to Northshire." },
  },
  notice = {
    { id = "n_new", cat = "newcomer", when = { maxLevel = 5 },
      text = "You've the look of someone on their first day, and there's no shame in it. Everyone the abbey ever sent out started just where you're standing." },
    { id = "n_old", cat = "newcomer", when = { minLevel = 30 },
      text = "You're a long way past needing a welcome, by the look of you, but you shall have one all the same." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = { { id = "h_default", text = "I'm Merissa Stilwell. The brothers train the recruits and Marshal McBride sets them to work, and I see to it that somebody says a kind word to them first." } },
      again = {
        { id = "h_again", text = "Is there anything else I can tell you about the valley?" },
        { id = "h_again2", text = "There's time enough, {class}, so don't hurry." },
      },
      choices = {
        { text = "Does Northshire really need a welcomer?", next = "why" },
        { text = "What should a newcomer know?", next = "know" },
        { text = "I've seen the name Stilwell before.", next = "name", when = { minLevel = 10 } },
        { text = "Who were you before you came here?", next = "ybefore" },
        { text = "Does anything about the valley worry you?", next = "yworry" },
        { text = "I'm not from Elwynn at all.", next = "yfar", when = { race = { "Dwarf", "Gnome", "NightElf" } } },
        { text = "Do the recruits write to you, after they leave?", next = "e3_letters" },
        { text = "What's Brother Sammuel like?", next = "q7_sam" },
        { text = "Were you frightened, your first day here?", next = "q7_fear" },
        { text = "Thank you for the welcome.", next = "END" },
      },
    },
    why = {
      lines = { { id = "w_default", text = "Imagine it: you've never held a blade, and the first thing you hear is a marshal shouting about vermin. That's most of them, farm lads and shop girls. A friendly face costs nothing, and I think it sends them out a little braver." } },
      choices = {
        { text = "Do they all come back?", next = "comeback" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    comeback = {
      lines = { { id = "cb_default", text = "Not all of them, and I won't pretend otherwise. The ones who do come back stop here to tell me where they've been, and that's the part of my day I'd not trade for anything." } },
      choices = { { text = "Then I'll stop by with my own news.", next = "BACK", reply = "I'd like that very much, and I shall hold you to it.", fx = { affinity = 1 } } },
    },
    know = {
      lines = { { id = "k_default", text = "That Marshal McBride is in the abbey hall and has work for anyone willing, and that Brother Danil sells bread enough to see you through it. Keep clear of the vineyards to the east until you've found your feet, because the Defias have made themselves at home there." } },
      choices = { { text = "Sound advice. Something else.", next = "BACK" } },
    },
    name = {
      lines = { { id = "n_default", text = "I shouldn't wonder, for there are Stilwells scattered right across the kingdom, and a stubborn lot we are. I'm the one who stayed in Elwynn, where the trees are green and the worst of our troubles carries a candle on its head." } },
      choices = { { text = "A wise choice. Something else.", next = "BACK" } },
    },
    ybefore = {
      lines = { { id = "ybe_default", text = "A schoolteacher's daughter from Goldshire, and then a schoolteacher myself, until the Defias trouble emptied half the classroom. The abbey needed someone to meet the recruits, and Brother Sammuel thought I'd the right sort of voice for it." } },
      choices = {
        { text = "What emptied the classroom?", next = "yempty" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    yempty = {
      narr = "She smooths the front of her dress, slowly, twice.",
      lines = { { id = "yem_default", text = "Families moved into Stormwind for the walls, or went east to Lakeshire, and a few of the older boys went to Westfall to join the masons' grievance. One of them was mine, a clever lad named Tobin, and I've wondered since whether I taught him to be angry." } },
      choices = {
        { text = "You taught him to think. That's no crime.", next = "BACK", reply = "Thank you, {name}. I shall try to believe that.", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    yworry = {
      lines = { { id = "ywo_default", text = "That we send them out too soon. A recruit kills a few kobolds and the Marshal hands him a letter for Goldshire, and the next I hear, he's in Westfall facing men with real swords. Should we hold them longer, do you think, or trust them to grow?" } },
      choices = {
        { text = "Hold them longer. Training saves lives.", next = "yworry2", reply = "I'll say so to Marshal McBride, though he'll sigh at me.", fx = { align = { order = 1 } } },
        { text = "Let them go. The road is the teacher.", next = "yworry2", reply = "Perhaps you're right. You came through it, after all.", fx = { align = { order = -1 } } },
      },
    },
    yworry2 = {
      lines = { { id = "yw2_default", text = "Either way, I say the same to every one of them as they leave: keep your boots dry, eat when you can, and write to your mother. It isn't much, but it's what I've got to give." } },
      choices = { { text = "It's more than most give. Something else.", next = "BACK" } },
    },
    yfar = {
      lines = {
        { id = "yf_default", text = "So I see, and you're no less welcome for it. We've had a dwarf or two come up from Dun Morogh to study with the brothers, and a gnome who took the abbey bell apart to see how it rang. It still rings, mostly." },
        { id = "yf_elf", when = { race = "NightElf" }, text = "So I see, and you're very welcome. You're the first of your people I've greeted at the abbey, and I hope you'll forgive me if I stare at Elwynn's oaks a little differently now." },
      },
      choices = { { text = "Thank you, Merissa. Something else.", next = "BACK" } },
    },
    e3_letters = {
      lines = {
        { id = "e3_letters_l0", text = "A few, and I keep every letter in a box under my cot at the abbey. One lad wrote from Lakeshire to say he'd been made a corporal, and another wrote from Sentinel Hill, very short, only to say his boots were still dry." },
      },
      choices = {
        { text = "Do you write back?", next = "e3_letters2" },
        { text = "Dry boots. That's a good report.", next = "BACK" },
      },
    },
    e3_letters2 = {
      lines = {
        { id = "e3_letters2_l0", text = "Always, and I tell them what's new in the valley, which is mostly kobolds and weather. A recruit far from home wants to hear that the place he left is still there, even if the news is dull." },
      },
      choices = {
        { text = "That's a kindness. Something else.", next = "BACK" },
        { text = "They should write home instead.", next = "BACK" },
      },
    },
    q7_sam = {
      lines = {
        { id = "q7_sam_l0", text = "Gentle in the chapel and stern on the training ground, as if the Light had given him two faces and told him to use both. He lifts each recruit's sword to feel the balance, and tells them which ones to trade in at Goldshire." },
      },
      choices = {
        { text = "Was he always a priest?", next = "q7_sam2" },
        { text = "Two faces, both honest. A good teacher.", next = "BACK" },
      },
    },
    q7_sam2 = {
      lines = {
        { id = "q7_sam2_l0", text = "He was a soldier first, before the Light found him, and he still stands like one. When the kobolds came down out of Echo Ridge one night last month, he was on the abbey steps in his nightshirt with a mace before the bell had finished ringing." },
      },
      choices = {
        { text = "A soldier's habits die hard.", next = "BACK" },
        { text = "I'd have liked to see that. Something else, Merissa?", next = "BACK" },
      },
    },
    q7_fear = {
      lines = {
        { id = "q7_fear_l0", text = "Terribly, though I'd been a teacher and thought nothing could frighten me after a room of nine-year-olds. And you, when you came up this road, were you frightened?" },
      },
      choices = {
        { text = "Yes. I still am, a little.", next = "q7_fear2", fx = { trait = { kind = 1 } }, reply = "Thank you for saying so. Most of them won't, and I can see it anyway." },
        { text = "Not at all.", next = "q7_fear2", fx = { trait = { brave = 1 } }, reply = "Either very brave or very new, and I hope it's the first." },
        { text = "I was too tired to be frightened.", next = "q7_fear2", when = { race = { "Dwarf", "Gnome", "NightElf" } }, reply = "A long road behind you, then, and a strange one. You've done well to get here." },
      },
    },
    q7_fear2 = {
      lines = {
        { id = "q7_fear2_l0", text = "I tell every recruit that the fear is only the body paying attention, and that a soldier who isn't frightened at all is one I worry about. Keep a little of it with you; it's kept more of my letter-writers alive than courage has." },
      },
      choices = {
        { text = "I'll keep a little of it.", next = "BACK" },
        { text = "Good advice, Merissa. I've another question.", next = "BACK" },
      },
    },
  },
  topics = {
    mcbride = { { id = "yt_mcb", text = "Marshal McBride is a good man with a loud voice, and he'd be lost without the brothers to soften it." } },
    defias = { { id = "yt_def", text = "The Defias were masons once, and some were my pupils' fathers. I'd sooner not speak ill of all of them." } },
    background = { { id = "tp_bg", text = "I'm an Elwynn woman, and I greet those who come to the abbey to begin. It's small work, and I'm fond of it." } },
    _none = { { id = "tp_none", text = "I'm afraid that's beyond me, dear. One of the brothers in the library might know." } },
  },
}
