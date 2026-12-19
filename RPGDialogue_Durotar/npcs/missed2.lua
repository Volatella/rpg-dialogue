-- Durotar folk the roster scan found missing, part two: Rokar Bladeshadow and his farmhand Harroc (the
-- farm east of Razorwind Canyon), Javnir Nashak (the Harvest Festival, outside Orgrimmar's gates), and
-- Sen'jin Village's K'waii (general goods), Miao'zan (alchemy), Mishiki (herbalism), Trayexir (weapons),
-- Zansoa (fishing supplies) and Lau'Tiki (fishing, on Darkspear Strand). Voices: bibles/missed.md
local P = RPGDialogueAPI:Pack("rpgd.durotar")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Rokar Bladeshadow: aged farmer east of Razorwind Canyon; crops, not pigs.
P:NPC {
  key = "rokar_bladeshadow", id = TODO_NPC("Rokar Bladeshadow"), name = "Rokar Bladeshadow", gender = "male",
  bible = "bibles/missed.md", role = "farmer", tier = "service",
  communities = { "razor_hill" }, temper = { "weathered", "wry" }, values = { "land", "quiet" },
  notices = { "stealth" },
  impression = {
    first = "Rokar Bladeshadow is an old orc with a small house and a patch of crops east of Razorwind Canyon, on one of the few farms in Durotar that keeps no pigs. He moves slowly among his rows, and he hears a footstep long before he turns to look.",
    third = "{name} met Rokar Bladeshadow, an aged orc who farms a small plot east of Razorwind Canyon.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Step lightly in the rows, friend, though you always do. Come and see what grew this season." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Mind the rows. Two seasons of work. Don't ruin them." },
    { id = "g_default", text = "Keep off the rows, {class}. It took me two seasons to coax anything green out of this dirt, and I'll not have it trampled in an afternoon." },
    { id = "g_rogue", when = { class = "ROGUE" }, text = "You walk on the outside of your feet, young one. I know who teaches that, and I know you didn't come here for vegetables." },
    { id = "g_back", when = { metBefore = true }, text = "Good, you kept to the path this time. Harroc could learn from you." },
  },
  notice = {
    { id = "n_stealth", cat = "stealth", when = { stealthed = true },
      text = "You may as well stand up straight. My eyes are going, but my ears were trained by better than you." },
  },
  start = "hello",
  nodes = {
    x4_buy = {
      lines = {
        { id = "x4_buy_1", text = "Jark in Razor Hill, when the turnips come up big enough to be worth his while, and the caravans that stop on the road for water. It isn't much, but it pays for seed and a little more, and nobody had to die for it." },
      },
      choices = {
        { text = "Does Jark pay you fairly?", next = "x4_buy2" },
        { text = "That's a better trade than most.", next = "BACK", reply = "Better than most, and I've made worse ones to stay fed. A turnip never asked me to kill anybody." },
        { text = "I'll buy some, if you sell. Something else.", next = "BACK" },
      },
    },
    x4_buy2 = {
      lines = {
        { id = "x4_buy2_1", text = "Fairly enough, and he complains about goblins the whole time, which is a fair price for a fair price. I have been paid in worse ways for worse work, {class}." },
      },
      choices = {
        { text = "Then this is the better life.", next = "BACK", reply = "It is. I only wish I had found it sooner." },
        { text = "You don't sound like you miss the old work.", next = "BACK", reply = "I don't. I miss the young orc who did it, a little, before he learned what it cost." },
      },
    },
    x4_ears = {
      lines = {
        { id = "x4_ears_1", text = "I spent many years listening for footsteps in the dark, and the habit stays. I knew you were coming before you came round the house, and I knew which foot you favour." },
      },
      choices = {
        { text = "Which foot do I favour?", next = "x4_ears2" },
        { text = "That must keep you from sleeping.", next = "BACK", reply = "Sleep comes when it wants to. I've learned to wake quickly instead." },
        { text = "I'll walk more carefully, then. Something else.", next = "BACK" },
      },
    },
    x4_ears2 = {
      lines = {
        { id = "x4_ears2_1", text = "The right, and you put your weight on the outside of it, like someone who has been running more than walking. A rogue would walk that way if he had been taught badly, and a hunter if he had been taught well." },
      },
      choices = {
        { text = "I'm a rogue, and I was taught well enough.", when = { class = "ROGUE" }, next = "BACK", reply = "Your teacher was in a hurry. Walk softer, and listen more." },
        { text = "I'll take that as a compliment.", next = "BACK", reply = "Take it as advice. Compliments are for the young." },
        { text = "You frighten me a little, old one.", next = "BACK", reply = "Good. Then you'll remember it." },
      },
    },
    w2first = {
      lines = { { id = "w2fs_default", text = "Turnips, from seed I traded off a Mulgore caravan. Every one of them came up the size of a pebble and as hard as one, and I ate them anyway, all winter, because I had planted them myself." } },
      choices = {
        { text = "What made the second season better?", next = "w2first2" },
        { text = "A winter of pebbles. That's devotion.", next = "BACK", reply = "Devotion, or stubbornness. In Durotar the two look much the same." },
        { text = "I have another question for you, Rokar.", next = "BACK" },
      },
    },
    w2first2 = {
      lines = {
        { id = "w2fs2_herb", when = { profession = "Herbalism" }, text = "Listening, the same as you do when you gather. I watched which weeds grew best and where, and I planted beside them, because a weed that thrives in Durotar knows more about this soil than any farmer." },
        { id = "w2fs2_default", text = "Listening. I watched which weeds grew best and where, and planted beside them, because a weed that thrives in Durotar knows more about this soil than any farmer ever will." },
      },
      choices = { { text = "Wisdom from weeds.", next = "BACK" }, { text = "Let me take this in another direction.", next = "BACK" } },
    },
    hello = {
      lines = { { id = "h_default", text = "I am Rokar Bladeshadow, and these days I'm a farmer, whatever the name suggests. I grow what this red ground will give me, and Harroc does the digging that my back won't do anymore." } },
      again = {
        { id = "h_again", text = "Mind where you stand while you think of it. That row's onions, and they've had a hard enough year." },
        { id = "h_again2", text = "The weeds will wait, {class}, though not for long." },
      },
      choices = {
        { text = "Farming this dirt takes real strength.", next = "BACK", reply = "More than any battle I fought, and I fought plenty.", fx = { align = { honor = 1 } } },
        { text = "Farming is no work for a warrior.", next = "BACK", reply = "I was a warrior. Now I'm a farmer. Mind the rows.", fx = { align = { honor = -1 } } },
        { text = "Every other farm I've passed keeps pigs.", next = "pigs" },
        { text = "Bladeshadow isn't a farmer's name.", next = "name" },
        { text = "Is it safe out here, so far from Razor Hill?", next = "safe" },
        { text = "What made you put down the blade?", next = "ywhy" },
        { text = "What do you think of Harroc?", next = "yharroc" },
        { text = "You were in the old Horde?", next = "yold", when = { race = "Orc" } },
        { text = "What was the first thing you planted here?", next = "w2first" },
        { text = "Who buys what you grow?", next = "x4_buy" },
        { text = "Your hearing is sharp for an old orc.", next = "x4_ears" },
        { text = "May your harvest be good, Rokar.", next = "END" },
      },
    },
    pigs = {
      lines = { { id = "p_default", text = "Pigs eat anything, and Durotar offers little else. I wanted to know whether this land could be made to grow something, the way the land we came from once did before we ruined it." } },
      choices = {
        { text = "Durotar reminds you of Draenor?", next = "draenor" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    draenor = {
      lines = { { id = "d_default", text = "The red rock does, and the way the wind smells before it rains. I watched one world turn to ash under our feet, {class}, and I mean to spend what years I have left putting something into the ground and not taking it out." } },
      choices = { { text = "That's a good use of the years. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    name = {
      lines = { { id = "n_default", text = "I earned it a long time ago doing work I don't describe to strangers. A few of the young ones from Orgrimmar still find their way out here to ask me questions, and I answer some of them." } },
      choices = {
        { text = "What do you tell the ones you answer?", next = "name2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    name2 = {
      lines = { { id = "n2_default", text = "That a blade in the dark is a tool, like a hoe, and that the orc who comes to love it has already cut himself. Then I hand them a hoe, and most of them leave before the row is finished." } },
      choices = { { text = "Let me ask you about something else, Rokar.", next = "BACK" } },
    },
    safe = {
      lines = { { id = "s_default", text = "Safe enough for an orc who listens. The harpies keep to Razorwind Canyon and the thunder lizards are too stupid to hold a grudge, so it's only the crocolisks along the river that Harroc has to be warned about, and I warn him weekly." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    ywhy = {
      lines = {
        { id = "yywhy_d", text = "The blood drank me as I drank it, {class}; I had used it too long and too well. When Thrall freed us, I made a promise to the ancestors. I grow things now. It is penance and peace both." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    yharroc = {
      lines = {
        { id = "yyharroc_d", text = "He is a good boy and a hard worker, and he wants to be a grunt. I do not stop him. I only tell him that every grunt needs a farmer at his back. He will decide, in time." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    yold = {
      lines = {
        { id = "yyold_d", text = "I was. I followed Blackhand through the Dark Portal and burned villages in Azeroth, and I am not proud of it. The demon blood made me something else. It took many years to remember who I was." },
      },
      choices = {
        { text = "The demon blood was to blame, not you.", next = "BACK", reply = "Some say so. I am not sure the ancestors agree.", fx = { align = { light = 1 } } },
        { text = "You chose those deeds. Carry them.", next = "BACK", reply = "Every day, in every furrow.", fx = { align = { light = -1 } } },
      },
    },
  },
  topics = {
    pigs = { { id = "ytp_pigs", text = "I keep no pigs. In the old Horde, I saw what the hungry do to pigs, and to each other." } },
    thrall = { { id = "ytp_thrall", text = "Thrall gave us back our souls. I will never forget that." } },
    harroc = { { id = "ytp_harroc", text = "Harroc digs well. He will make a good farmer, or a good grunt, whichever he chooses." } },
    background = { { id = "tp_bg", text = "I did the Horde's quiet work for many years, and now I grow its vegetables. I find I'm better company for it." } },
    _none = { { id = "tp_none", text = "That's news from the road, {class}, and I gave up the road. Ask in Razor Hill." } },
  },
}

-- Harroc: Rokar's farmhand.
P:NPC {
  key = "harroc", id = TODO_NPC("Harroc"), name = "Harroc", gender = "male",
  bible = "bibles/missed.md", role = "farmer", tier = "service",
  communities = { "razor_hill" }, temper = { "earnest", "restless" }, values = { "work", "respect" },
  notices = { "soldier" },
  impression = {
    first = "Harroc works the garden behind Rokar Bladeshadow's house, a broad young orc with dirt to the elbows. He digs as if the ground had insulted him, and he looks up every time someone armed walks past.",
    third = "{name} met Harroc, the farmhand who works Rokar Bladeshadow's garden.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Hail, friend! Rokar's at the front, but I'll talk with you gladly." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Hail. Rokar's at the front. Go talk to him." },
    { id = "g_default", text = "Hail, {class}. If you're looking for the old one, he's at the front, and if you're looking for work, there's a second shovel." },
    { id = "g_war", when = { class = "WARRIOR" }, text = "That's a real axe you've got. I swing a hoe all day and tell myself it's the same motion, and it isn't." },
    { id = "g_back", when = { metBefore = true }, text = "Look at that, a visitor twice! Nobody comes back out here, except the lizards." },
  },
  notice = {
    { id = "n_soldier", cat = "soldier", when = { class = { "HUNTER", "SHAMAN" } },
      text = "You've been past Razor Hill, by the dust on you. Tell me something about it, would you, because Rokar only talks about soil." },
  },
  start = "hello",
  nodes = {
    x4_harpy = {
      lines = {
        { id = "x4_harpy_1", text = "Throw stones at them, and shout, and Rokar comes out with a stick and doesn't say anything at all, and somehow that's what scares them off. They want the seeds, mostly, and the shiny things, and once they took a whole bucket." },
      },
      choices = {
        { text = "How does Rokar scare them without a word?", next = "x4_harpy2" },
        { text = "A stick against harpies? Bold.", next = "BACK", reply = "Bold, or foolish. With Rokar I have never been able to tell which." },
        { text = "I'll keep an eye out for them. Something else.", next = "BACK" },
      },
    },
    x4_harpy2 = {
      lines = {
        { id = "x4_harpy2_1", text = "I don't know. He just stands there looking at them, and they look back, and then they fly off screaming. I asked him once what he does, and he said he remembers what he used to be, and they can tell." },
      },
      choices = {
        { text = "He was something fearsome once.", next = "BACK", reply = "Maybe once. I've only ever seen him plant turnips." },
        { text = "Maybe you'll learn that look one day.", next = "BACK", reply = "I hope not. I don't think it's a good thing to remember." },
      },
    },
    x4_city = {
      lines = {
        { id = "x4_city_1", text = "Once, with Rokar, to buy seed in the Drag. It was so loud I couldn't hear myself think, and everyone was in a hurry, and a goblin sold me a hat I didn't need. What is it like to live there?" },
      },
      choices = {
        { text = "Loud and alive. You'd come to love it.", next = "x4_city2", fx = { trait = { charming = 1 } } },
        { text = "Crowded. You're better off out here.", next = "x4_city2", fx = { trait = { kind = 1 } } },
        { text = "I'm a farmer myself. I'd rather be here too.", when = { profession = "Herbalism" }, next = "x4_city2" },
      },
    },
    x4_city2 = {
      lines = {
        { id = "x4_city2_1", text = "The city for the young, the land for the patient. Well, I'm still young enough to want the city, and patient enough to stay here until I know why." },
      },
      choices = {
        { text = "That's wiser than you think.", next = "BACK", reply = "Rokar says that too. I'm starting to think he's right." },
        { text = "Go when you're ready.", next = "BACK", reply = "I will. But not before the turnips come in." },
      },
    },
    w2dug = {
      lines = { { id = "w2dg_default", text = "A centaur arrowhead, black stone, older than anything I know of, and a boar's skull with a human knife still stuck in it. Rokar looked at the knife a long time and then told me to throw it in the river." } },
      choices = {
        { text = "Did you throw it in?", next = "w2dug2" },
        { text = "Why would Rokar care about an old knife?", next = "w2dug2" },
        { text = "Let me ask you about something else, Harroc.", next = "BACK" },
      },
    },
    w2dug2 = {
      lines = { { id = "w2dg2_default", text = "Straight into the fire, and I didn't ask why, because he had the look he gets when someone mentions the old Horde. I kept the arrowhead, though. It's on a string round my neck, for luck, and so far it's working." } },
      choices = { { text = "Wise not to ask.", next = "BACK" }, { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    hello = {
      lines = { { id = "h_default", text = "I'm Harroc, and I dig for Rokar Bladeshadow. He says what goes where and I put it there, and between us we've grown more green in this patch than you'll see between here and the river." } },
      again = {
        { id = "h_again", text = "I can dig and listen at once, so ask away." },
        { id = "h_again2", text = "Talking keeps my mind off how many rows are left, and Rokar never says a word while he hoes. Ask!" },
      },
      choices = {
        { text = "Digging the fields is honest work.", next = "BACK", reply = "Honest, though I'd rather fight sometimes.", fx = { align = { honor = 1 } } },
        { text = "You should be fighting, not digging.", next = "BACK", reply = "Maybe. But Rokar needs me here.", fx = { align = { honor = -1 } } },
        { text = "What grows in ground like this?", next = "grow" },
        { text = "You'd rather be a grunt, I think.", next = "grunt" },
        { text = "What's Rokar like to work for?", next = "rokar" },
        { text = "Where did you grow up?", next = "ygrew" },
        { text = "Will you ever join the grunts?", next = "yjoin" },
        { text = "What does Rokar teach you?", next = "yteach" },
        { text = "Show me how to dig.", next = "ydig" },
        { text = "What's the oddest thing you've dug up?", next = "w2dug" },
        { text = "What do you do when the harpies come down from the canyon?", next = "x4_harpy" },
        { text = "Have you ever been to Orgrimmar?", next = "x4_city" },
        { text = "Keep digging, Harroc.", next = "END" },
      },
    },
    grow = {
      lines = { { id = "grow_default", text = "Tough things, with roots that go down a long way looking for water. We haul every bucket up from the Southfury ourselves, and Rokar makes me pour it at dusk so the sun doesn't drink it before the roots do." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    grunt = {
      lines = { { id = "gr_default", text = "I thought so when I came here. I asked Rokar to teach me to fight, since everyone says he was something fearsome once, and he handed me this shovel and said to come back when the row was straight." } },
      choices = {
        { text = "Is the row straight yet?", next = "grunt2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    grunt2 = {
      lines = { { id = "gr2_default", text = "It's been straight for a year, and I haven't asked again. I think that may have been the lesson, though he'd never admit he was teaching one." } },
      choices = { { text = "It sounds like one to me. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    rokar = {
      lines = { { id = "r_default", text = "He's quiet, and fair, and he hears everything. I dropped a bucket behind the house once, and he called out which bucket it was before I'd picked it up." } },
      choices = { { text = "I had something else on my mind, Harroc.", next = "BACK" } },
    },
    ygrew = {
      lines = {
        { id = "yygrew_d", text = "In the camps, mostly, though I was small when Thrall freed us. I remember the walls, and the cold, and my mother singing. Then I remember Durotar, and the sun, and that's better." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    yjoin = {
      lines = {
        { id = "yyjoin_d", text = "I want to, but Rokar says the Horde needs farmers as much as fighters. He says a full belly wins more wars than a sharp axe. Some days I believe him. Some days I want the axe." },
      },
      choices = {
        { text = "Rokar's right. Farming is honourable work.", next = "BACK", reply = "I'll tell him you said so. He'll pretend he isn't pleased.", fx = { align = { honor = 1 } } },
        { text = "Follow your heart. Be a grunt.", next = "BACK", reply = "Maybe one day. But I'll finish this row first.", fx = { align = { honor = -1 } } },
      },
    },
    yteach = {
      lines = {
        { id = "yyteach_d", text = "To be patient, and to listen to the ground, and to keep quiet when I'm angry. He was a warrior once, but he never talks about it. I think he's tired of fighting." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ydig = {
      lines = {
        { id = "yydig_v0", when = { profession = "Herbalism" }, text = "You know plants? Then dig here, gently. Rokar says the roots tell you how deep. Don't think about anything else. That's the trick." },
        { id = "yydig_d", text = "You want to dig? Here, take the hoe. No, the other way. That's it. Now dig, and don't think about anything else. That's how Rokar says to do it." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },
  topics = {
    durotar = { { id = "ytp_durotar", text = "Durotar is red and dry, but things grow, if you're stubborn enough." } },
    camps = { { id = "ytp_camps", text = "The camps were bad. I don't remember much. Rokar says that's lucky." } },
    background = { { id = "tp_bg", text = "I was born in a camp and I remember very little of it, which Rokar says is a gift. This farm is the first place I've had a job to do." } },
    _none = { { id = "tp_none", text = "I don't hear much out here, {class}. Rokar might know, if you ask him while he's weeding." } },
  },
}

-- Javnir Nashak: Harvest Festival, outside the gates of Orgrimmar.
P:NPC {
  key = "javnir_nashak", id = TODO_NPC("Javnir Nashak"), name = "Javnir Nashak", gender = "male",
  bible = "bibles/missed.md", role = "questgiver", tier = "quest",
  communities = { "orgrimmar" }, temper = { "solemn", "generous" }, values = { "remembrance", "honor" },
  notices = { "soldier" },
  impression = {
    first = "Javnir Nashak stands beside the feast tables outside the gates of Orgrimmar when the Harvest Festival comes round. He sees that every traveller eats, and he asks each of them to spare a thought for the dead who made the meal possible.",
    third = "{name} met Javnir Nashak, who keeps the Harvest Festival outside Orgrimmar and honors Grom Hellscream.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Blood of my blood, you have come back to the tables! Sit and eat, {class}, because I kept the best of the roast for you." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back at the festival tables? They are open to all, so eat if you must, but do not expect much talk from me." },
    { id = "g_default", text = "Throm-ka, {class}. It is the time of the Harvest Festival, so sit and eat before you tell me your business." },
    { id = "g_orc", when = { race = "Orc" }, text = "Blood of my blood, come and eat. Our people went hungry for so many years that a full table is a kind of victory, and it should be shared." },
    { id = "g_back", when = { metBefore = true }, text = "You've returned to the tables, and you're welcome at them. The feast lasts as long as the festival does." },
  },
  notice = {
    { id = "n_tauren", cat = "soldier", when = { race = "Tauren" },
      text = "A child of the Earth Mother at an orcish feast. Your people taught us how to give thanks for a harvest, so in a way these are your tables too." },
  },
  start = "hello",
  nodes = {
    jr_others = {
      lines = {
        { id = "jr_others_l", narr = "He sets a full cup at the end of the table and does not drink from it.", text = "My brother Durgash, who held a ridge on Mount Hyjal so that our wounded could be carried down. No song names him and no monument stands for him, so I set this cup at the end of the table each year. Every orc at this feast carries a Durgash of their own, {class}." },
      },
      choices = {
        { text = "What was your brother like?", next = "jr_ot_brother" },
        { text = "Does anyone else set out a cup?", next = "jr_ot_cups" },
        { text = "Every grunt who fell deserves the same honor as Grom.", next = "jr_ot_all", fx = { align = { honor = 1 } } },
        { text = "The songs are for heroes. Most of the dead are simply dead.", next = "jr_ot_heroes", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else, Javnir.", next = "BACK" },
      },
    },
    jr_ot_brother = {
      lines = { { id = "jr_ot_brother_l", text = "Loud, and terrible at the drums, and always the first to share his water in the camps. He used to say he would be a farmer when the Horde was free, and then laugh at himself for saying it. I think of him every time the grain comes up from the Barrens." } },
      choices = {
        { text = "He'd be glad of this harvest.", next = "BACK", reply = "Glad, and he would eat more than his share of it.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    jr_ot_cups = {
      lines = { { id = "jr_ot_cups_l", text = "More every year. At the first festival there was only mine, and last year there were thirty cups at the end of the table, and a tauren set one down for a son lost to the centaur. Nobody asked them to, and nobody asked me either." } },
      choices = {
        { text = "That's a remembrance worth keeping.", next = "BACK", reply = "It keeps itself now, which is the best kind." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    jr_ot_all = {
      lines = { { id = "jr_ot_all_l", text = "Yes, though Grom would bellow at me for saying it at his own feast. He fought for the grunts beside him, not for his statue. A Horde that remembers only its chieftains will forget why the chieftains needed grunts at all." } },
      choices = {
        { text = "Then I'll remember Durgash too.", next = "BACK", reply = "Then raise your cup to him before you eat. That is all I ask.", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    jr_ot_heroes = {
      lines = { { id = "jr_ot_heroes_l", text = "Perhaps the songs are, but the feast is not. The dead do not care what we sing about them, {class}. We remember them for the living, so the young know what was paid for this table, and it was not paid by heroes alone." } },
      choices = {
        { text = "Fair. I spoke too quickly.", next = "BACK", reply = "You spoke honestly, and that's no crime at a feast. Eat." },
        { text = "There's something else I'd like to ask.", next = "BACK" },
      },
    },
    w2dish = {
      lines = { { id = "w2ds_default", text = "Roast boar glazed with Mulgore honey, which the tauren bring up the road every year in great clay jars. The first year, the grunts didn't know what honey was, and now they queue for it before the fireworks start." } },
      choices = {
        { text = "Honey on boar sounds strange.", next = "w2dish2" },
        { text = "Who roasts the boar?", next = "w2dish2" },
        { text = "Let me take this another way, Javnir.", next = "BACK" },
      },
    },
    w2dish2 = {
      lines = {
        { id = "w2ds2_orc", when = { race = "Orc" }, text = "Strange is the point, blood of my blood. We ate grey mush in the camps for years, and now there's honey from our allies on our own meat. Taste it, and tell me that isn't a victory." },
        { id = "w2ds2_default", text = "It is strange, and that's the point. Orcs ate grey mush in the camps for years, and now there's honey from our allies on our own meat. Taste it, and tell me that isn't a victory." },
      },
      choices = { { text = "It sounds like one.", next = "BACK" }, { text = "Can we turn to something else?", next = "BACK" } },
    },
    jn_table = {
      lines = { { id = "jn_table_l", text = "The Barrens send grain, Mulgore sends meat and bread, and the Darkspear bring fish up from Sen'jin. Durotar itself gives us cactus and boar, and we eat those first, so the land knows we're grateful." } },
      choices = {
        { text = "The Horde feeds itself together.", next = "jn_table2" },
        { text = "Cactus is hardly a feast.", next = "jn_table2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    jn_table2 = {
      lines = { { id = "jn_table2_l", text = "It isn't always easy, but it's ours, and it was hard won. On Draenor we raided for our food, and in the camps we begged for it, so a feast we grew ourselves tastes better than any banquet I could describe." } },
      choices = {
        { text = "The Horde should feed itself, and never raid again.", next = "BACK", reply = "The Warchief hopes the same, and so do I. A full harvest is a quieter victory than any battle, and a longer one.", fx = { align = { light = 1 } } },
        { text = "If the harvest fails, the Horde takes what it needs.", next = "BACK", reply = "There speaks the old Horde, and some days I fear you're right. Let's pray to the spirits the harvest never fails.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    jn_kin = {
      lines = { { id = "jn_kin_l", text = "More of them every year. The tauren bring their drums and the Darkspear bring their dances, and last year the Forsaken sent a cask of something I'd rather not describe." } },
      choices = {
        { text = "Did anyone drink it?", next = "jn_kin2" },
        { text = "The Forsaken have strange gifts.", next = "BACK", reply = "Strange, and they smell worse than they look. The tauren drums were a kinder gift." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    jn_kin2 = {
      lines = { { id = "jn_kin2_l", text = "One grunt did, on a dare, and he spoke to his ancestors for two days without a shaman's help. Next year I'll keep that cask further from the fire, and further from the grunts." } },
      choices = {
        { text = "A wise precaution.", next = "BACK" },
        { text = "Can we turn to something else, Javnir?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_done", when = { questDone = TODO_QUEST("Honoring a Hero") },
          text = "You carried the tribute to Grom's monument and came back to tell me, and the festival is richer for it. Eat with us now, because you've earned your place at this table twice over." },
        { id = "h_active", when = { questActive = TODO_QUEST("Honoring a Hero") },
          text = "Have you been to the monument yet? The ground there still carries the Legion's taint, so go carefully, but go while the festival lasts." },
        { id = "h_default", text = "I am Javnir Nashak. For these few days we feast on what the year has given us, and we remember the heroes whose blood bought us a land to harvest in. Help yourself to the tables, and I've fireworks as well, for those who like their thanks loud." },
      },
      again = {
        { id = "h_again", text = "The feast will keep, {class}, so what more would you know?" },
        { id = "h_again2", text = "Eat while you talk; there's plenty." },
      },
      choices = {
        { text = "Who else do you remember at the feast, besides Grom?", next = "jr_others" },
        { text = "Which hero does the Horde remember here?", next = "grom" },
        { text = "Orcs holding a harvest feast seems a new thing.", next = "feast" },
        { text = "Fireworks, at a remembrance?", next = "fireworks" },
        { text = "I've stood at Grom's monument.", next = "stood", when = { questDone = TODO_QUEST("Honoring a Hero") } },
        { text = "The table holds more than Durotar could grow.", next = "jn_table" },
        { text = "Do the tauren and trolls join the feast?", next = "jn_kin" },
        { text = "What dish do you look forward to most at the feast?", next = "w2dish" },
        { text = "I'll eat, and remember. Farewell.", next = "END" },
      },
    },
    grom = {
      lines = { { id = "grom_default", text = "Too many to name, but Grom Hellscream before all of them. He was the first of us to drink the demon's blood and the one who ended the curse, when he stood alone against Mannoroth in the canyon and killed him." } },
      choices = {
        { text = "The first to fall and the one who freed you?", next = "grom2" },
        { text = "Where is his monument?", next = "monument" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    grom2 = {
      lines = { { id = "g2_default", text = "Both, and we don't pretend otherwise. The Warchief has said that our curse began and ended with Grom, and I think that is why we honor him above orcs with cleaner hands, because he paid back everything he owed and then paid more." } },
      choices = {
        { text = "Did you know him?", next = "grom3" },
        { text = "I had something else on my mind, Javnir.", next = "BACK" },
      },
    },
    grom3 = {
      lines = { { id = "g3_default", text = "I saw him once, across a camp, and I was too young and too frightened to speak to him. I've wished since then that I had, so now I send others to his monument to say what I didn't." } },
      choices = { { text = "Then I'm glad you send them. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    monument = {
      lines = { { id = "m_default", text = "It stands in Demon Fall Canyon, in the south of Ashenvale, on the spot where he died. I give a tribute to those willing to carry it there and lay it at the base, and I ask only that they come back and tell me it was done." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    feast = {
      lines = { { id = "f_default", text = "It is new, and I'm not ashamed of that. On Draenor we raided for what we ate, and in the camps we ate what we were thrown, so a year in which orcs planted, tended and gathered is a thing no orc alive has seen before." } },
      choices = { { text = "Then it's worth a feast. Something else.", next = "BACK" } },
    },
    fireworks = {
      lines = { { id = "fw_default", text = "The dead of the Horde were not quiet people, {class}, and they would not thank us for a quiet remembrance. Let the sky crack a little, so they know we haven't forgotten how to make noise." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    stood = {
      lines = { { id = "st_default", text = "You've felt how still it is there, even with the demons' leavings in the rocks around it. I'm told the stillness is his, and that the canyon has never dared to be loud since." } },
      choices = { { text = "It was still. Something else.", next = "BACK" } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I keep the festival tables each year, and for the rest of it I'm one more orc of Orgrimmar. This is the part of my year worth speaking of." } },
    _none = { { id = "tp_none", text = "That is talk for another season, {class}. This one is for feasting and for the dead." } },
  },
}
