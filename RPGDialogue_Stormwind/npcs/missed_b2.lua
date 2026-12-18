-- Stormwind folk the roster scan found missing (part 2): Mage Quarter shopkeepers and the Blue
-- Recluse's innkeeper, the Schneider boy at Larson Clothiers, and Old Town's tradesfolk, tavernkeeper,
-- drill-master and patrolling officer. Voice: bibles/missed_b.md
local P = RPGDialogueAPI:Pack("rpgd.stormwind")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Steven Lohan: innkeeper behind the counter of the Blue Recluse.
P:NPC {
  key = "steven_lohan", id = TODO_NPC("Steven Lohan"), name = "Steven Lohan", title = "Innkeeper", gender = "male",
  bible = "bibles/missed_b.md", role = "innkeeper", tier = "service",
  communities = { "stormwind" }, temper = { "genial", "unflappable" }, values = { "hospitality" },
  notices = { "mage", "drink" },
  impression = {
    first = "Steven Lohan keeps the counter at the Blue Recluse and treats floating tankards and singed tablecloths as ordinary wear. Nothing a mage did in his common room made him so much as look up.",
    third = "{name} met Steven Lohan, innkeeper of the Blue Recluse in Stormwind's Mage Quarter.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "There's a friendly face! Your table's free, and I've asked Joachim to keep a glass polished for you." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Pay first, if you please. I've learned that much about you." },
    { id = "g_default", text = "Welcome to the Blue Recluse! Find a seat that's staying where it is, friend, and I'll see somebody brings you a drink." },
    { id = "g_back", when = { metBefore = true }, text = "Good to see you again. Your usual table's free, and so far today nobody has enchanted it." },
    { id = "g_night", when = { timeOfDay = "night" }, text = "A late one, is it? The apprentices are only now getting loud, so you've come at the lively hour." },
  },
  notice = {
    { id = "n_mage", cat = "mage", when = { class = "MAGE" },
      text = "One of the Sanctum's, are you? House rule for your people: conjure your own water if you must, but the tables stay on the floor." },
    { id = "n_drunk", cat = "drink", when = { drunk = true },
      text = "You've had a few already, I can see. Sit down before you fall down, and I'll have Angus send out some bread." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Steven Lohan, and I keep the Blue Recluse. Joachim pours, Angus cooks and thinks he's the reason anyone comes, and I count the mugs at closing to see how many have been turned into something else." },
      },
      again = {
        { id = "h_again", text = "Quick, friend, before somebody's chair starts floating again." },
        { id = "h_again2", text = "The counter's quiet for a moment. What can I do for you?" },
      },
      choices = {
        { text = "What's it like, keeping a tavern for mages?", next = "mages" },
        { text = "Angus thinks he's the reason people come?", next = "angus" },
        { text = "How did the Blue Recluse get its name?", next = "name" },
        { text = "Does Erich really bring in customers?", next = "x_erich" },
        { text = "Mages should pay for the damage they cause.", next = "x_stance" },
        { text = "A dwarf would want stronger ale than this.", next = "x_dwarf", when = { race = "Dwarf" } },
        { text = "Erich says mages leave strange tips.", next = "e3_tips" },
        { text = "What happens at closing time here?", next = "q7_close" },
        { text = "I'm starving, Steven.", next = "q7_eat" },
        { text = "I'll find a seat. Thanks.", next = "END" },
      },
    },
    mages = {
      lines = { { id = "m_default", text = "Much like any other tavern, only the brawls are quieter and a good deal stranger. Two apprentices fell out over a girl last month, and I had a sheep at the bar for the better part of a minute." } },
      choices = {
        { text = "What did you do with the sheep?", next = "sheep" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    sheep = {
      lines = { { id = "s_default", text = "I waited, friend, because it wears off, and then I charged him for the drink he'd knocked over while he had hooves. The masters at the Sanctum settle with me for the worst of it, and I've never had cause to complain of them." } },
      choices = { { text = "You're a patient man. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    angus = {
      lines = { { id = "a_default", text = "He does, and I'll admit he's not altogether wrong, because the man can cook. But he'd sooner throw a plate away than send it out with the sauce crooked, and it's me who pays for the plates." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    name = {
      lines = { { id = "n_default", text = "It had the name when it came to me, and the sign was already paid for. The apprentices each have a story about a blue spider in the cellar, and I let them tell it, because it keeps them out of the cellar." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    x_erich = {
      lines = {
        { id = "x_erich_l0", text = "He does, more than I'd admit to his face, friend, which is why I keep him on the lawns. He promises the moon and I serve them a stew, and somehow they come back for both." },
      },
      choices = {
        { text = "That job of his, was it your doing?", next = "x_erich2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    x_erich2 = {
      lines = {
        { id = "x_erich2_l0", text = "Erich lost his work at the docks when the shipwright went under, and he's my brother; what else would I do? A man needs somewhere to go every morning, even if it's only round in circles." },
      },
      choices = {
        { text = "That's kind of you.", next = "x_erich3" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    x_erich3 = {
      lines = {
        { id = "x_erich3_l0", text = "Don't say that to him either, because he'd make a speech of it on the lawns. Have a drink, and I'll pretend we never spoke." },
      },
      choices = {
        { text = "Your secret's safe. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    x_stance = {
      lines = {
        { id = "x_stance_l0", text = "They do pay, mostly, once they're back in their own shapes. The trick is getting the coin before the spell wears off and they remember they're angry." },
      },
      choices = {
        { text = "They break it, they pay for it. Simple as that.", next = "BACK", reply = "That's the rule on the board behind me, friend.", fx = { align = { order = 1 } } },
        { text = "Let them be. Young mages need room to make mistakes.", next = "BACK", reply = "Easy for you to say. You don't sweep up the feathers.", fx = { align = { order = -1 } } },
      },
    },
    x_dwarf = {
      lines = {
        { id = "x_dwarf_l0", text = "Then it's a good thing I keep a barrel of Thunderbrew in the back for those who ask. It costs me dear to get it down from Ironforge, and it's worth every copper." },
      },
      choices = {
        { text = "Pour me one. Something else.", next = "BACK" },
      },
    },
    e3_tips = {
      lines = {
        { id = "e3_tips_l0", text = "Strange is the word. I keep them in a jar under the counter, because I've learned not to spend anything that might still be enchanted. There's a copper in there that's warm to the touch, a button that hums on rainy days, and a coin from Dalaran nobody in the city will take." },
        { id = "e3_tips_l1", when = { class = "MAGE" }, text = "They do, and your colleagues are the worst for it, begging your pardon. I've a copper in a jar that's always warm, a button that hums on rainy days, and a Dalaran coin no merchant in the city will take, and I'd be glad if you'd tell me which of them is dangerous." },
      },
      choices = {
        { text = "Nobody will take the Dalaran coin?", next = "e3_tips2" },
        { text = "A humming button sounds harmless enough.", next = "BACK" },
      },
    },
    e3_tips2 = {
      lines = {
        { id = "e3_tips2_l0", text = "Superstition, mostly. It's stamped with the Kirin Tor's seal, and folk say Dalaran money carries the city's bad luck with it. An old mage offered me a gold for it once, which made me certain I should keep it." },
      },
      choices = {
        { text = "Wise of you. Something else.", next = "BACK" },
        { text = "Bad luck is just superstition.", next = "BACK" },
      },
    },
    q7_close = {
      lines = {
        { id = "q7_close_l0", text = "I count the mugs, Joachim counts the bottles, and Angus counts his grievances, and then we find out which apprentices are asleep under the benches. The masters at the Sanctum send someone round for the worst of them, usually with a lantern and a disappointed face." },
      },
      choices = {
        { text = "Does an archmage ever come in himself?", next = "q7_close2" },
        { text = "Counting grievances must take Angus a while.", next = "BACK", reply = "Till dawn, some nights, and he enjoys every one." },
      },
    },
    q7_close2 = {
      lines = {
        { id = "q7_close2_l0", text = "Archmage Malin, on the last night of the month, for one glass of Joachim's red and a silver left under it. No apprentice has ever stayed past closing on that night, and I've never had to ask a single one to leave." },
      },
      choices = {
        { text = "A useful sort of regular.", next = "BACK" },
        { text = "Malin knows his effect, I'd wager. Something else.", next = "BACK" },
      },
    },
    q7_eat = {
      lines = {
        { id = "q7_eat_l0", text = "You're in the right place, though you'll have to tell me how hungry, because Angus asks and he takes the answer personally. A bowl, a plate or the whole table?" },
      },
      choices = {
        { text = "A bowl's plenty, thanks.", next = "q7_eat2", reply = "A bowl, then, and I'll not tell him you said only." },
        { text = "The whole table, if he can manage it.", next = "q7_eat2", fx = { trait = { witty = 1 } }, reply = "He can, and he'll want to hear about it after." },
        { text = "Tell Angus a fellow cook is asking.", next = "q7_eat2", when = { profession = "Cooking" }, reply = "Oh, you've done it now, friend, he'll come out of the kitchen to watch you eat." },
      },
    },
    q7_eat2 = {
      lines = {
        { id = "q7_eat2_l0", text = "Angus has a mutton stew on tonight that he's been insulting for three hours, which means it's perfect. Take a seat by the window, away from the mages, because they argue over supper and things tend to fly." },
      },
      choices = {
        { text = "By the window, then.", next = "BACK" },
        { text = "Flying supper. Noted. One more question.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I've kept this counter a good many years, and I've learned not to be surprised by anything that floats." } },
    _none = { { id = "tp_none", text = "I couldn't say, friend. Ask around the tables; there's always somebody here who's read a book about it." } },
  },
}

-- Thurman Schneider: Rema's boy, apprenticed at Larson Clothiers; receives "Package for Thurman".
P:NPC {
  key = "thurman_schneider", id = TODO_NPC("Thurman Schneider"), name = "Thurman Schneider", gender = "male",
  bible = "bibles/missed_b.md", role = "child", tier = "quest",
  communities = { "stormwind" }, temper = { "restless", "cheeky" }, values = { "family" },
  notices = { "craft" },
  impression = {
    first = "Thurman Schneider is apprenticed at Larson Clothiers and would plainly rather be anywhere else, preferably somewhere with dragons. He has clever hands when he forgets to be bored.",
    third = "{name} met Thurman Schneider, the restless young apprentice at Larson Clothiers in the Mage Quarter.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Oh, it's you! Have you seen any dragons since you were here? Sit down and tell me, and I'll pretend I'm still hemming." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. I'm doing hems, and Mistress Larson's watching, so unless you need a robe, I can't really stop." },
    { id = "g_default", text = "Hello. Are you here for a robe, because Mistress Larson does the robes, and I only do the hems and get told off." },
    { id = "g_back", when = { metBefore = true }, text = "Oh, it's you again! Have you been anywhere good since, or just Stormwind?" },
    { id = "g_package", tags = { "news" }, when = { questActive = TODO_QUEST("Package for Thurman") }, text = "Is that from my mother? Oh no, it's my sewing kit, isn't it, and I'd only just told Mistress Larson I'd lost it." },
  },
  notice = {
    { id = "n_tailor", cat = "craft", when = { profession = "Tailoring" },
      text = "You sew too? But you've got a sword and everything, so why would you sew if nobody was making you?" },
  },
  start = "hello",
  nodes = {
    d6_hard = {
      lines = { { id = "d6_hard_a", text = "Buttonholes, which sounds like nothing until you've done forty of them and Mistress Larson has unpicked thirty-nine. The stitches have to be tight and even and all the same size, and my hands get bored halfway round and start doing it wrong on their own." } },
      choices = {
        { text = "I'm a tailor too. Why did she leave the fortieth?", next = "d6_hard2_g", when = { profession = "Tailoring" } },
        { text = "Why did she leave the fortieth?", next = "d6_hard2" },
        { text = "Let's leave buttonholes there.", next = "BACK" },
      },
    },
    d6_hard2 = {
      lines = {
        { id = "d6_hard2_a", text = "She said it was the only one that would survive a winter, and then she sewed it onto her own coat. I didn't know what to say, so I said nothing, and I've thought about it every day since, which is annoying." },
      },
      choices = {
        { text = "She's proud of you, Thurman.", next = "d6_hard3" },
        { text = "Ask me something else.", next = "BACK" },
      },
    },
    d6_hard2_g = {
      lines = {
        { id = "d6_hard2_tail", when = { profession = "Tailoring" }, text = "Does it? You're not just saying that, like my mother does? If someone who actually makes things says it gets better, then maybe I'll stop counting how many are left and start counting how many were good." },
      },
      choices = {
        { text = "She's proud of you, Thurman.", next = "d6_hard3" },
        { text = "Ask me something else.", next = "BACK" },
      },
    },
    d6_hard3 = {
      lines = { { id = "d6_hard3_a", text = "Don't tell Lisbeth, or she'll never stop saying it. If Mistress Larson's proud then I suppose I have to keep coming in, and keep threading, at least until a gryphon rider needs a coat mended." } },
      choices = {
        { text = "A gryphon rider will need one someday.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else, then?", next = "BACK" },
      },
    },
    d6_cust = {
      lines = { { id = "d6_cust_a", text = "Nobles' wives who want something nobody else has, and mages from the Quarter who want robes with pockets in places robes don't usually have pockets. One wizard wanted a pocket inside a pocket, for a smaller book, and he didn't laugh when I asked if he wanted a third." } },
      choices = {
        { text = "Mages never laugh about their pockets.", next = "BACK", reply = "Never! They want their pockets the way a squirrel wants its nuts, very seriously and in a great many places." },
        { text = "Do the nobles treat you well?", next = "d6_cust2" },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    d6_cust2 = {
      lines = { { id = "d6_cust2_a", text = "They don't look at me at all, which is better than being looked at, because when they look it's to say a hem is crooked. My mother says that's the job, and Lisbeth says the nobles pay for the shop, so I'm to be polite even to the ones who sniff." } },
      choices = {
        { text = "Good advice from your mother.", next = "BACK" },
        { text = "Ask me anything else.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_default", text = "I'm Thurman Schneider, and I'm Mistress Larson's apprentice, which means I thread needles all day. My mother has the tailor's shop on the canal, and she says I'm to learn the trade properly somewhere I can't talk my way out of it." },
        { id = "h_done", when = { questDone = TODO_QUEST("Package for Thurman") }, text = "You're the one who brought my kit, so now I've got to use it, and I haven't quite forgiven you. Mistress Larson says my stitching was straight today, though, so I suppose it isn't all your fault." },
      },
      again = {
        { id = "h_again", text = "Talk quietly, or she'll notice I've stopped." },
        { id = "h_again2", text = "Anything's better than hemming, so keep talking." },
      },
      choices = {
        { text = "You don't care for tailoring, then?", next = "tailoring" },
        { text = "Tell me about your family.", next = "family" },
        { text = "What would you rather be doing?", next = "rather" },
        { text = "Did you really lose that sewing kit?", next = "kit", when = { questDone = TODO_QUEST("Package for Thurman") } },
        { text = "What's the hardest thing she's taught you?", next = "d6_hard" },
        { text = "Who comes to Larson Clothiers to buy?", next = "d6_cust" },
        { text = "Where do the gryphons go when they fly over the shop?", next = "e3_gryphons" },
        { text = "Back to your hems, Thurman.", next = "END" },
      },
    },
    tailoring = {
      lines = { { id = "t_default", text = "It isn't that I'm bad at it, because I'm not, and even Mistress Larson says so when she thinks I can't hear. It's that every stitch is the same as the last one, and there are about a thousand of them in a robe." } },
      choices = {
        { text = "What's Mistress Larson like?", next = "larson" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    larson = {
      lines = { { id = "l_default", text = "She never shouts, which is worse, because she just looks at the seam and then looks at me. She did let me cut a whole sleeve by myself last week, though, and she only unpicked half of it." } },
      choices = { { text = "That sounds like praise. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    family = {
      lines = { { id = "f_default", text = "My mother is Rema Schneider, and my sister Lisbeth works in the canal shop with her and never does anything wrong, ever. They both say I've got the best hands in the family, and they only say it so I'll stay." } },
      choices = {
        { text = "Maybe they say it because it's true.", next = "truth" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    truth = {
      lines = { { id = "tr_default", text = "Lisbeth said so, and then she made me rethread her needle, so I don't know. I suppose I'd rather be good at it than bad at it, if I've got to do it anyway." } },
      choices = { { text = "That's a sensible way to see it. Something else.", next = "BACK" } },
    },
    rather = {
      lines = {
        { id = "r_default", text = "Anything with a gryphon in it! I watch them go over from the shop door, and I think that every one of those riders is going somewhere I've never been, and I'm in here with a pincushion." },
        { id = "r_mage", when = { class = "MAGE" }, text = "What you do! The mages come in for their robes and they can make fire in their hands, and I asked one to teach me and he said to finish his cuffs first." },
      },
      choices = { { text = "Somebody has to make the riders' cloaks. Something else.", next = "BACK", reply = "I never thought of that. I bet I could make a good one, too." } },
    },
    kit = {
      lines = { { id = "k_default", text = "I didn't lose it exactly, I just left it under my bed at home, on purpose, where I knew where it was. I thought she'd send me home if I had nothing to sew with, and my mother worked it out before the day was over." } },
      choices = { { text = "Mothers usually do. Something else.", next = "BACK" } },
    },
    e3_gryphons = {
      lines = {
        { id = "e3_gryphons_l0", text = "To the Dwarven District roost, I think, and then out to Lakeshire and Sentinel Hill and Ironforge, because I've asked every rider who comes in for a cloak. One of them said I could feed his gryphon one day if I finished my apprenticeship, and I'm holding him to it." },
      },
      choices = {
        { text = "Then you'd better finish the apprenticeship.", next = "e3_gryphons2" },
        { text = "Gryphons bite, you know.", next = "BACK" },
      },
    },
    e3_gryphons2 = {
      lines = {
        { id = "e3_gryphons2_l0", text = "Mistress Larson said the same, nearly word for word, when I told her about it. She said a rider needs a good cloak, and the best way to meet riders is to make the cloaks, which is either very clever or a trick." },
      },
      choices = {
        { text = "It's probably both. Something else.", next = "BACK" },
        { text = "Back to your hems, then.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I'm a Schneider, and Schneiders sew, and nobody asked me whether I wanted to." } },
    _none = { { id = "tp_none", text = "I don't know about that. I only know about hems, and I wish I didn't." } },
  },
}

-- Master Wood: stands outside the Command Center in Old Town; particular about manners.
P:NPC {
  key = "master_wood", id = TODO_NPC("Master Wood"), name = "Master Wood", gender = "male",
  bible = "bibles/missed_b.md", role = "citizen", tier = "service",
  communities = { "stormwind" }, temper = { "stern", "formal" }, values = { "courtesy", "discipline" },
  notices = { "soldier" },
  impression = {
    first = "Master Wood stands outside the Command Center in Old Town with his hands behind his back and judges everyone who passes by how they greet him. A salute earned me a nod, and I suspect rudeness would have earned me worse.",
    third = "{name} met Master Wood, a stern old master who keeps watch outside Stormwind's Command Center.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, good day to you. You've always shown proper manners at this door, and I've marked it." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Good day, though I use the phrase loosely. You may pass, since the door is open to all, but I've marked your manners and found them wanting." },
    { id = "g_default", text = "Good day to you. You may approach, provided you remember your manners while you do it." },
    { id = "g_back", when = { metBefore = true }, text = "Ah, and you greeted me properly this time, which I shall count as progress." },
  },
  notice = {
    { id = "n_soldier", cat = "soldier", when = { class = { "WARRIOR", "PALADIN" } },
      text = "You carry your weapon as though you know its weight. Good, for there are too many in this city who wear a sword the way they would wear a hat." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "I am Master Wood. The warriors of this city train behind that door, and I stand before it, where I can see what sort of person each of them is before they have picked anything up." },
      },
      again = {
        { id = "h_again", text = "You have another question. Ask it properly, and I will answer it." },
        { id = "h_again2", text = "Yes? Stand up straight when you speak to me." },
      },
      choices = {
        { text = "What can you tell from a greeting?", next = "greeting" },
        { text = "Are you one of the trainers here?", next = "trainer" },
        { text = "You must meet your share of rude folk.", next = "rude" },
        { text = "How long have you stood at this door?", next = "x_long" },
        { text = "Manners are a courtesy, not a duty.", next = "x_stance" },
        { text = "I'm a warrior. Judge my greeting.", next = "x_war", when = { class = "WARRIOR" } },
        { text = "Do you remember the names of those you've judged?", next = "e3_names" },
        { text = "I'll admit I nearly walked straight past you.", next = "q7_greet" },
        { text = "Tell me about the trainers inside.", next = "q7_tr" },
        { text = "Good day, Master Wood.", next = "END" },
      },
    },
    greeting = {
      lines = { { id = "greeting_default", text = "Nearly everything. One who bows to a stranger will listen to a teacher, and one who salutes will stand in a line, and one who cannot be troubled to do either will be a danger to whoever fights beside him." } },
      choices = {
        { text = "And one who shows off his muscles?", next = "flex" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    flex = {
      lines = { { id = "f_default", text = "I see three of those a day, and I am never impressed. Strength is the commonest thing in Old Town, and I have watched a great many strong young men carried home from Redridge by smaller ones who kept their heads." } },
      choices = { { text = "I'll remember that. Something else.", next = "BACK" } },
    },
    trainer = {
      lines = {
        { id = "t_default", text = "I was, for longer than you have been alive. The masters inside teach the blade and the shield now, and I teach the part that comes before those, to anyone with the sense to stop and learn it." },
        { id = "t_warrior", when = { class = "WARRIOR" }, text = "I was, and I taught some of those who will teach you. Go in and learn the blade from them, warrior, and when they have finished with you, come and show me that you still know how to bow." },
      },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    rude = {
      lines = { { id = "r_default", text = "Daily, and I answer every one of them in kind, so that they know how it feels. Most go away angry, and a few come back the next morning and try again properly, and those few are worth the trouble." } },
      choices = { { text = "A hard lesson, but a fair one. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    x_long = {
      lines = {
        { id = "x_long_l0", text = "Since before the city was rebuilt, when the trainers taught in a tent of canvas on the rubble. I saw the first stones of these walls laid, and I have seen what became of the men who laid them." },
      },
      choices = {
        { text = "The stonemasons?", next = "x_long2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    x_long2 = {
      lines = {
        { id = "x_long2_l0", text = "Yes, VanCleef's people, who were good workers and badly paid. Some of them trained here in the evenings, and I taught them to hold a blade, which I think of more often than I would like." },
      },
      choices = {
        { text = "Do you regret it?", next = "x_long3" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    x_long3 = {
      lines = {
        { id = "x_long3_l0", text = "I regret that their lords cheated them, and I regret what they chose to do about it. I do not regret teaching. A teacher cannot choose what his students become." },
      },
      choices = {
        { text = "A hard truth. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    x_stance = {
      lines = {
        { id = "x_stance_l0", text = "You may call it whatever you like, but a soldier who will not greet his betters will not obey them in the field either. Courtesy is the first drill." },
      },
      choices = {
        { text = "Respect must be earned, not demanded at a door.", next = "BACK", reply = "You will earn very little of mine, I suspect.", fx = { align = { order = -1 } } },
        { text = "Discipline starts with small things. You're right.", next = "BACK", reply = "Good. Now stand straighter while you agree with me.", fx = { align = { order = 1 } } },
      },
    },
    x_war = {
      lines = {
        { id = "x_war_l0", text = "Your stance is acceptable and your salute is late. Go inside, find Wu Shen, and tell him I said you need work on your footing." },
      },
      choices = {
        { text = "I'll tell him. Something else.", next = "BACK" },
      },
    },
    e3_names = {
      lines = {
        { id = "e3_names_l0", text = "Every one who came back to greet me properly the second time, and a few of those who never did. There is a list in the Command Center of those who trained here and fell, and I read it once a month, aloud, to whoever is in the yard." },
      },
      choices = {
        { text = "Is that why the recruits stand so straight?", next = "e3_names2" },
        { text = "That must be a long list now.", next = "BACK" },
      },
    },
    e3_names2 = {
      lines = {
        { id = "e3_names2_l0", text = "Partly, and partly because Wu Shen tells them I can see a slouch through a wall. I cannot, though I have never corrected him, for a lie that keeps a recruit's back straight is one I can forgive." },
      },
      choices = {
        { text = "A fair lie. Something else, Master Wood.", next = "BACK" },
        { text = "Truth should be enough, surely.", next = "BACK" },
      },
    },
    q7_greet = {
      lines = {
        { id = "q7_greet_l0", text = "Most do. Tell me, then, and be honest: when you saw an old man before this door, what did you take him for?" },
      },
      choices = {
        { text = "A doorman, I'm afraid.", next = "q7_greet2", reply = "An honest answer, and a common one." },
        { text = "A veteran, by the way you stand.", next = "q7_greet2", fx = { trait = { curious = 1 } }, reply = "Good eye. You look at a man's feet before his face, which is a soldier's habit." },
        { text = "A beggar who'd found a good step.", next = "q7_greet2", fx = { trait = { witty = 1 } }, reply = "I have been called worse, by better recruits." },
      },
    },
    q7_greet2 = {
      lines = {
        { id = "q7_greet2_l0", text = "Whatever you thought, you stopped and asked, and that is the lesson half the recruits never learn. A soldier who walks past what he doesn't understand will one day walk past an ambush in the same way." },
      },
      choices = {
        { text = "Stop and ask. I'll remember it.", next = "BACK" },
        { text = "A hard lesson, kindly given. I have another question.", next = "BACK" },
      },
    },
    q7_tr = {
      lines = {
        { id = "q7_tr_l0", text = "Wu Shen teaches the blade as though it were a dance he resents, and Ilsa Corbin teaches the shield as though it were a wall she built herself. Between them they make soldiers out of farm boys in a season, which is quicker than I ever managed." },
      },
      choices = {
        { text = "Do they listen to you?", next = "q7_tr2" },
        { text = "A dance and a wall. Fine teachers.", next = "BACK" },
      },
    },
    q7_tr2 = {
      lines = {
        { id = "q7_tr2_l0", text = "Ilsa disagrees with me on nearly everything, and she is right about half of it, which is a better proportion than most of my old students manage. Wu Shen agrees with everything I say and then does as he pleases, and his recruits live longer than mine did." },
      },
      choices = {
        { text = "Then they've learned from you after all.", next = "BACK" },
        { text = "Two good trainers is a blessing. Tell me something else.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I have taught in Old Town since this quarter was rebuilt, and I shall stand here until I cannot." } },
    _none = { { id = "tp_none", text = "I do not know, and I will not guess. Ask inside, and ask politely." } },
  },
}

-- Wilhelm Strang: mail armor at Limited Immunity, alongside Osric Strang's plate.
P:NPC {
  key = "wilhelm_strang", id = TODO_NPC("Wilhelm Strang"), name = "Wilhelm Strang", title = "Mail Armor Merchant", gender = "male",
  bible = "bibles/missed_b.md", role = "vendor", tier = "service",
  communities = { "stormwind" }, temper = { "patient", "plain-spoken" }, values = { "craft", "family" },
  notices = { "kit", "soldier" },
  impression = {
    first = "Wilhelm Strang sells mail at Limited Immunity and will run a hauberk through his hands link by link while he talks. He is the quieter of the two Strangs in the shop, and the more patient.",
    third = "{name} met Wilhelm Strang, the mail armour merchant at Limited Immunity in Old Town.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Good to see you back! I've a hauberk on the rack that'd sit on your shoulders like it was made for them." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. The mail's on the rack, and Osric's plate is across the way, if you'd rather bother him." },
    { id = "g_default", text = "Limited Immunity. The mail's with me and the plate's with Osric, and you're welcome to try the weight of either." },
    { id = "g_back", when = { metBefore = true }, text = "Good to see you back. Any broken links since last time, or have you been lucky?" },
  },
  notice = {
    { id = "n_hunter", cat = "kit", when = { class = "HUNTER", minLevel = 40 },
      text = "You've the shoulders for mail now, hunter. Most of your kind wait too long to change over, and they carry the scars to show for it." },
    { id = "n_cloth", cat = "kit", when = { class = { "MAGE", "PRIEST", "WARLOCK" } },
      text = "I've nothing you could wear and still lift your arms, I'm afraid. You're welcome to look, though, and it costs nothing." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Wilhelm Strang. Mail is my side of the family trade, and I'll tell you plainly it's the better half, because it bends where a body bends and you can mend it by a campfire with a pair of pliers." },
      },
      again = {
        { id = "h_again", text = "One link, two links... ask while I count, and if I stop talking, I've found a bad one." },
        { id = "h_again2", text = "The links will wait." },
      },
      choices = {
        { text = "A smith should never sell mail with a single weak link.", next = "BACK", reply = "Not a one, friend, and every coat here I've checked link by link.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Hide the rusted rings on the inside; nobody looks there.", next = "BACK", reply = "Somebody does, friend, and it's usually the orc with the axe.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Does Osric agree it's the better half?", next = "osric" },
        { text = "How do you judge good mail?", next = "judge" },
        { text = "Who buys mail these days?", next = "buyers" },
        { text = "How did the Strangs come to Limited Immunity?", next = "x_family" },
        { text = "Fine armour should go to whoever can pay for it.", next = "x_stance" },
        { text = "I'm a blacksmith. What do you look for in a link?", next = "x_smith", when = { profession = "Blacksmithing" } },
        { text = "Can I really mend mail by a campfire?", next = "e3_mend" },
        { text = "Who are your neighbours in Old Town?", next = "q7_nb" },
        { text = "What would you say I should wear?", next = "q7_wear" },
        { text = "Good day, Wilhelm.", next = "END" },
      },
    },
    osric = {
      lines = { { id = "o_default", text = "He does not, and we've had that argument at every family supper I can remember. He says plate stops what mail only slows, and I say a man in plate who falls in the canal stays there." } },
      choices = {
        { text = "Has anyone settled it?", next = "settled" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    settled = {
      lines = { { id = "s_default", text = "The customers settle it every day, by buying both. A good soldier wears mail under his plate at the joints, so the truth is that neither of us would eat without the other, and we both know it." } },
      choices = { { text = "That sounds like family. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    judge = {
      lines = { { id = "j_default", text = "Hold it up to the window and look for light where there shouldn't be any, and then pull it hard across your knee. Riveted links hold and butted ones open, and anybody selling you butted mail for a soldier's price is a thief." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    buyers = {
      lines = {
        { id = "b_default", text = "The Watch, the caravan guards on the Redridge road, and a good many dwarves, who won't wear anything they couldn't have forged themselves. I take that as a compliment when they buy from me anyway." },
        { id = "b_dwarf", when = { race = "Dwarf" }, text = "The Watch, the caravan guards, and your own people, who test every link with their teeth before they'll pay. I've not had one handed back yet, and I'm prouder of that than of anything else in the shop." },
      },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    x_family = {
      lines = {
        { id = "x_family_l0", text = "Our father was a smith in the old city before the orcs burned it, and he carried his tools out on his back. When the city went up again, Osric and I took the shop with his name over the door." },
      },
      choices = {
        { text = "What happened to your father?", next = "x_family2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    x_family2 = {
      lines = {
        { id = "x_family2_l0", text = "He forged for Lothar's army through the Second War and died in his bed after, which is more than most smiths of that war can say. He left one hauberk that neither of us will sell." },
      },
      choices = {
        { text = "Why not?", next = "x_family3" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    x_family3 = {
      lines = {
        { id = "x_family3_l0", text = "Not that one, friend. He made it for the Lion of Azeroth himself, and Lothar sent it back with a note saying it had turned three orc axes. The note hangs in the back room, and Osric reads it when he thinks I'm not looking." },
      },
      choices = {
        { text = "A fine legacy. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    x_stance = {
      lines = {
        { id = "x_stance_l0", text = "The shop needs coin, and the guard pays slowly. But I've turned away a man I was sure rode with the Defias, and Osric said I was a fool." },
      },
      choices = {
        { text = "You were right to refuse him.", next = "BACK", reply = "I'd do it again, though the purse was heavy.", fx = { align = { honor = 1 } } },
        { text = "Coin is coin. What he does with it isn't your affair.", next = "BACK", reply = "That's Osric's view, and he says it louder than you.", fx = { align = { honor = -1 } } },
      },
    },
    x_smith = {
      lines = {
        { id = "x_smith_l0", text = "That each ring is closed and riveted, not butted, and that the weave lies flat when you hang it. Butted mail is for parades, and you'd be surprised how many nobles wear it." },
      },
      choices = {
        { text = "I'll check my own work. Something else.", next = "BACK" },
      },
    },
    e3_mend = {
      lines = {
        { id = "e3_mend_l0", text = "You can, with round-nosed pliers, a bag of spare rings and a good deal of patience, and I sell all three except the patience. Open the broken ring, thread the new one through its four neighbours, close and pinch it, and you'll be wearing it again by morning." },
      },
      choices = {
        { text = "What if the whole coat is shredded?", next = "e3_mend2" },
        { text = "I'll buy the pliers and the rings.", next = "BACK" },
      },
    },
    e3_mend2 = {
      lines = {
        { id = "e3_mend2_l0", text = "Then bring it to me, and I'll tell you honestly whether it's worth mending or melting. A coat that's turned an orc's axe has done its job, and there's no shame in giving it a decent burial at the forge." },
      },
      choices = {
        { text = "A decent burial for armour. Something else.", next = "BACK" },
        { text = "I'd keep it, shredded or not.", next = "BACK" },
      },
    },
    q7_nb = {
      lines = {
        { id = "q7_nb_l0", text = "The Pig and Whistle on one side, which means my apprentices come back from lunch an hour late, and the Command Center across the way, which means half my customers come in straight from Master Wood's step, still standing far too straight." },
      },
      choices = {
        { text = "Do the Langstons buy mail from you?", next = "q7_nb2" },
        { text = "Customers standing straight are easier to fit.", next = "BACK", reply = "Much easier, and I've Master Wood to thank for that, though I'll not tell him." },
      },
    },
    q7_nb2 = {
      lines = {
        { id = "q7_nb2_l0", text = "Jenn Langston brings round the ale order and leaves with a regular's coat to be mended, since half the barracks owes the Pig and Whistle and pays in coats. I've mended more tavern debts than I can count, and I'm owed a drink for every one." },
      },
      choices = {
        { text = "A fair system, of a sort.", next = "BACK" },
        { text = "You should collect those drinks. Something else.", next = "BACK" },
      },
    },
    q7_wear = {
      lines = {
        { id = "q7_wear_l0", text = "Depends what you do with your hands. Tell me, what's on you now, under the road dust?" },
      },
      choices = {
        { text = "Cloth, and a spell or two.", next = "q7_wear2", when = { class = { "MAGE", "PRIEST", "WARLOCK" } }, reply = "Then I can't sell you anything, but I can tell you to stay behind someone who wears mail." },
        { text = "Leather, so I can move.", next = "q7_wear2", when = { class = { "ROGUE", "DRUID", "HUNTER" } }, reply = "Leather's honest, and it's quiet, which mail will never be." },
        { text = "Mail, mostly, and plate where I can.", next = "q7_wear2", when = { class = { "WARRIOR", "PALADIN" } }, reply = "Good, then you know the joints are where you die, and that's where my mail goes." },
        { text = "Whatever I could afford.", next = "q7_wear2", fx = { trait = { practical = 1 } }, reply = "Everybody's wearing the same, friend, whatever they tell you." },
      },
    },
    q7_wear2 = {
      lines = {
        { id = "q7_wear2_l0", text = "Whatever you wear, keep it dry, keep it oiled, and never sleep in it if you can help it. Armour you've slept in three nights running starts to think it's your skin, and it rubs like it, too." },
      },
      choices = {
        { text = "Dry, oiled and off at night. Noted.", next = "BACK" },
        { text = "I'll take that advice. One more question.", next = "BACK" },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "The Strangs have sold armour in Old Town for as long as I can remember, and I learned mail at the same bench Osric learned plate." } },
    rumors = { { id = "tp_rumors_x", text = "There's talk that the Defias have smiths of their own in the Deadmines. I'd like to see their work, if only to know what we're up against." } },
    _none = { { id = "tp_none", text = "I wouldn't know, I'm sorry. Osric might, and he'll tell you whether he does or not." } },
  },
}
