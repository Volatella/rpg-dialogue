-- Orgrimmar folk the roster scan found unwritten, part two: the Valley of Honor's forge and
-- weapon racks. Okothos Ironrager and Ox of the Mithril Order, Shayis Steelfury, Saru's
-- apprentices Snarl and Ug'thok, Tumi, and Shoma and Zendo'jian. Voice: bibles/missed_b.md
local P = RPGDialogueAPI:Pack("rpgd.orgrimmar")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Okothos Ironrager: master armorsmith, Valley of Honor.
P:NPC {
  key = "okothos", id = TODO_NPC("Okothos Ironrager"), name = "Okothos Ironrager", gender = "male",
  bible = "bibles/missed_b.md", role = "smith", tier = "quest",
  communities = { "orgrimmar" }, temper = { "stern", "exacting" }, values = { "proud", "diligent" },
  notices = { "profession", "class" },
  impression = {
    first = "Okothos Ironrager is the master armorsmith of the Valley of Honor, a broad orc who tests a breastplate by striking it with his own fist. He has little to say to anyone who has not yet sweated over an anvil.",
    third = "{name} met Okothos Ironrager, the master armorsmith in Orgrimmar's Valley of Honor.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You come back to my forge, and I am not sorry to see it. Stand by the quench and talk, {class}, while the metal rests." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Not now, I am mid-heat, and I do not stop for those who have given me no reason to, so be quick about it." },
    { id = "g_default", text = "Stand clear of the quench, {class}. I am Okothos Ironrager, and I do not stop a heat to make talk." },
    { id = "g_back", when = { metBefore = true }, text = "You return. Show me your hands, and I will know whether you have been working or only wandering." },
    { id = "g_smith", when = { profession = "Blacksmithing" }, text = "You have a smith's burns on your forearms. Good, because then you and I have something to speak about." },
  },
  notice = {
    { id = "n_plate", cat = "class", when = { class = "WARRIOR" },
      text = "That armor of yours has turned blows, and I can see where. Whoever forged it was competent, and no more than that." },
  },
  start = "hello",
  nodes = {
    x4_dent = {
      lines = {
        { id = "x4_dent_1", text = "Everything the warrior will not. A dent high on the left means a shield was dropped too soon, and a cut along the ribs means someone was fighting a taller foe, and a hole in the back means he ran or was abandoned." },
      },
      choices = {
        { text = "Do you tell the warriors what you see?", next = "x4_dent2" },
        { text = "Armor is a better witness than a soldier.", next = "BACK", reply = "It is. Armor never forgets a blow, and it never boasts about one either." },
        { text = "I'll keep my shield up. Something else.", next = "BACK" },
      },
    },
    x4_dent2 = {
      lines = {
        { id = "x4_dent2_1", text = "I tell the ones who will listen. The rest I let learn it from the next blow, because a smith cannot fight for anyone. Your armor will come back to me one day, {class}, and I will read it the same way." },
      },
      choices = {
        { text = "Then I'll give it something worth reading.", next = "BACK", reply = "Good. Bring me dents on the front.", fx = { trait = { brave = 1 } } },
        { text = "I'd rather it came back clean.", next = "BACK", reply = "Clean means you are not fighting. Either way, bring it.", fx = { trait = { cautious = 1 } } },
      },
    },
    x4_kiro = {
      lines = {
        { id = "x4_kiro_1", text = "She does, and she sends warriors into battle wearing straps and pride and very little else. Her leather is good and her stitching is better, I will grant her that, but a harness turns no blade." },
      },
      choices = {
        { text = "Some say harness is the true orcish way.", next = "x4_kiro2" },
        { text = "You two must argue often.", next = "x4_kiro2" },
        { text = "I'll wear what keeps me alive. Something else.", next = "BACK" },
      },
    },
    x4_kiro2 = {
      lines = {
        { id = "x4_kiro2_1", text = "Some say it, because our grandfathers marched in harness and nothing else. They also died young, {class}, which the songs leave out. Do you think a warrior shames his ancestors by wearing plate?" },
      },
      choices = {
        { text = "No. The ancestors would want us alive.", next = "BACK", reply = "That is my whole craft in one breath. Tell it to Kiro, if you dare.", fx = { align = { honor = -1 } } },
        { text = "Yes. Their way should be kept.", next = "BACK", reply = "Then go to Kiro, and come back to me when the first arrow finds you.", fx = { align = { honor = 1 } } },
        { text = "Neither. It's a matter of the fight.", next = "BACK" },
      },
    },
    w2proud = {
      lines = { { id = "w2pr_default", text = "A breastplate I made for a Warsong outrider four winters past. She has worn it through every season in Ashenvale since, and it came back to me last month with eleven arrowheads in it and not one of them through." } },
      choices = {
        { text = "What did she say when she brought it back?", next = "w2proud2" },
        { text = "Eleven arrows. The elves must hate that plate.", next = "BACK", reply = "I hope they do. Every arrow that stopped there was one that did not find her." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    w2proud2 = {
      lines = {
        { id = "w2pr2_smith", when = { profession = "Blacksmithing" }, text = "She asked me to mend it and not to polish out the marks, and I did as she asked. You will understand this one day, smith: a warrior who wants her dents kept has trusted your work with her life, and that is the only praise worth having." },
        { id = "w2pr2_default", text = "She asked me to mend it and not to polish out the marks, and I did as she asked. A warrior who wants her dents kept has trusted your work with her life, and that is the only praise I care for." },
      },
      choices = { { text = "That is praise worth earning.", next = "BACK" }, { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_quest", when = { questActive = TODO_QUEST("The Art of the Armorsmith") }, text = "You know what I asked of you, smith. Bring me the pieces finished and true, and do not bring them until you would wear them into battle yourself." },
        { id = "h_done", when = { questDone = TODO_QUEST("The Art of the Armorsmith") }, text = "Armorsmith. You have earned that word from me, and I do not hand it out twice in a season." },
        { id = "h_default", text = "A weapon wins one fight, and armor brings the warrior home to fight the next ten. That is my craft, and I teach it only to smiths who have already proven they can be taught." },
      },
      again = {
        { id = "h_again", text = "The iron is cooling while you think. Speak." },
        { id = "h_again2", text = "Make it worth the lost heat, {class}." },
      },
      choices = {
        { text = "What makes armor good?", next = "good" },
        { text = "Who do you take as a student?", next = "student" },
        { text = "Who is the tauren beside you?", next = "ox" },
        { text = "A good axe ends the fight sooner.", next = "axe" },
        { text = "I am a smith. Will you teach me?", next = "teach", when = { profession = "Blacksmithing" } },
        { text = "Which piece of your work are you proudest of?", next = "w2proud" },
        { text = "What do the dents tell you when armor comes back?", next = "x4_dent" },
        { text = "Kiro sells harnesses just down the valley.", next = "x4_kiro" },
        { text = "I'll let you work.", next = "END" },
      },
    },
    good = {
      lines = { { id = "gd_default", text = "It must turn the blow, and it must let the arm rise and the knee bend, and most smiths can manage only one of those. I have seen warriors die inside fine plate because they could not lift a shield in it." } },
      choices = {
        { text = "How do you test it?", next = "test" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    test = {
      lines = { { id = "ts_default", text = "I hit it, and then I wear it and have Snarl or Ug'thok hit me. Saru complains that I bruise his apprentices' knuckles, but those two have learned more about plate from punching it than from any lesson." } },
      choices = {
        { text = "And if it fails?", next = "fails" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    fails = {
      lines = { { id = "fl_default", text = "Then it goes back into the fire and I begin again, and nobody outside this forge ever sees it. An armorsmith's shame is not a cracked plate, {class}; his shame is a cracked plate that he sold." } },
      choices = { { text = "A hard rule, and a good one. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    student = {
      lines = { { id = "st_default", text = "A smith who has already made mail and plate that held, and who is seasoned enough to know what a battlefield does to it. I do not take beginners, because Saru is there for beginners and he is better at patience than I am." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    ox = {
      lines = { { id = "ox_default", text = "That is Ox, of the Mithril Order. His brotherhood keeps the oldest ways of the armorer's craft, and the smiths I send to him come back knowing things I cannot teach from this anvil." } },
      choices = {
        { text = "You trust a tauren with orc smiths?", next = "trust" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    trust = {
      lines = {
        { id = "tr_tauren", when = { race = "Tauren" }, text = "I trust his work, and that is the only trust a smith needs. Your people forged little before they met us, {class}, and Ox has outlearned half the orcs in this valley since." },
        { id = "tr_default", text = "I trust his work, which is the only trust that matters at a forge. The Mithril Order does not care what horns or tusks a smith has, only whether the plate holds." },
      },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    axe = {
      lines = { { id = "ax_default", text = "So the weaponsmiths tell me, loudly and often. Go and count the old warriors in this city, {class}, and then ask each of them whether it was his axe or his breastplate that let him grow old." } },
      choices = {
        { text = "The breastplate. I take your point.", next = "BACK" },
        { text = "An old warrior was a good one first. Something else.", next = "BACK", reply = "Hm. That is true as well, and I will not argue it." },
      },
    },
    teach = {
      lines = {
        { id = "te_done", when = { questDone = TODO_QUEST("The Art of the Armorsmith") }, text = "I have taught you already, armorsmith, and the rest you must learn from the blows your work takes. Go and speak with Ox when you are ready for the Order's road." },
        { id = "te_default", text = "When you are an artisan of the hammer and have the seasons behind you, come to me and I will set you a test in steel. Until then, make everything Saru asks of you, and make it twice." },
      },
      choices = { { text = "I will. Something else.", next = "BACK" } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I have made armor for the Horde since before it had a city to make it in. The work has not changed, only the anvil." } },
    _none = { { id = "tp_none", text = "I know iron, steel and mithril, {class}. Ask me about those, or ask someone else." } },
  },
}

-- Ox: tauren of the Mithril Order, stands by Okothos in the Valley of Honor.
P:NPC {
  key = "ox_mithril", id = TODO_NPC("Ox"), name = "Ox", title = "The Mithril Order", gender = "male",
  bible = "bibles/missed_b.md", role = "smith", tier = "quest",
  communities = { "orgrimmar" }, temper = { "calm", "gentle" }, values = { "patient", "diligent" },
  notices = { "profession", "race" },
  impression = {
    first = "Ox is a great tauren who stands beside the armorers' forge in the Valley of Honor, patient as a kodo among all the orcish clamour. He wears the mark of the Mithril Order and speaks of metal the way his people speak of the land.",
    third = "{name} met Ox of the Mithril Order, at the forge in the Valley of Honor.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "The forge is warmer for your coming back, friend. Sit by the heat a while, and tell me of the metal you have worked since." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You return. The Order is patient, but its patience is not endless, {class}. Say your business and I will hear it." },
    { id = "g_default", text = "Be welcome at the forge, {class}. I am called Ox, and I speak here for the Mithril Order." },
    { id = "g_back", when = { metBefore = true }, text = "The winds have carried you back to this valley. Sit, if the heat does not trouble you." },
    { id = "g_tauren", when = { race = "Tauren" }, text = "It is good to see another of the tribes among so much stone and iron. May the Earth Mother warm your path here." },
  },
  notice = {
    { id = "n_smith", cat = "profession", when = { profession = "Blacksmithing" },
      text = "You carry the smell of coal smoke, young smith. The Order always has an eye for those who shape metal with care." },
  },
  start = "hello",
  nodes = {
    w2forge = {
      lines = {
        { id = "w2fg_tauren", when = { race = "Tauren" }, text = "You have heard the elders say that the forge wounds the land, I think. I believe the Earth Mother gave us the stone and the ore as she gave us the grass, and asks only that we take what we need and waste none of it." },
        { id = "w2fg_default", text = "Some of the elders in Thunder Bluff say the forge wounds the land. I believe the Earth Mother gave us the ore as she gave us the grass, and asks only that we take what we need and waste none of it." },
      },
      choices = {
        { text = "And do the orcs here waste much?", next = "w2forge2" },
        { text = "Fire and iron seem far from the plains.", next = "BACK", reply = "Farther than you know, friend, but the Earth Mother gave us iron too, and she hates waste." },
        { text = "Let me take this another way, Ox.", next = "BACK" },
      },
    },
    w2forge2 = {
      lines = { { id = "w2fg2_default", text = "They waste less than you would think, because the camps taught them the price of iron. I have watched Okothos melt down a single bent rivet to use again, and I thought then that he and the Earth Mother would understand each other well." } },
      choices = { { text = "A good thought to hold.", next = "BACK" }, { text = "Let me take this in another direction.", next = "BACK" } },
    },
    ox_okothos = {
      lines = { { id = "ox_okothos_l", text = "He does, and the forge answers him as a herd answers its strongest bull. Okothos Ironrager is the finest armorsmith in Orgrimmar, and the Order sent me to stand beside him so that his best students would not have to search for us." } },
      choices = {
        { text = "Does he welcome the Order?", next = "ox_okothos2" },
        { text = "So you wait for his students.", next = "BACK", reply = "I do, and he sends me the best of them without a word. I take that as praise." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    ox_okothos2 = {
      lines = { { id = "ox_okothos2_l", text = "He tolerates us, as a tired bull tolerates a calf at his flank. When a student has learned all he can give, he sends them to me without a word, and I take that silence for the highest praise an orc can give." } },
      choices = {
        { text = "An orc's silence says a great deal.", next = "BACK" },
        { text = "Let me ask you about something else, Ox.", next = "BACK" },
      },
    },
    ox_mithril = {
      lines = { { id = "ox_mithril_l", text = "That it is the most patient of metals, and so it suits a tauren well. Mithril will not be rushed and will not be bullied, and a smith who forces it gets a brittle plate and a lesson." } },
      choices = {
        { text = "Where is mithril found?", next = "ox_mithril2" },
        { text = "Patience seems to be the root of every craft.", next = "BACK", reply = "It is, friend, and the Order teaches it before it ever teaches the hammer." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    ox_mithril2 = {
      lines = { { id = "ox_mithril2_l", text = "In the deep places of the world, far from Durotar, in the Badlands and the hills of the eastern kingdoms and the mountains of Feralas. A smith of the Order must travel to find it, which is part of the teaching, for the road shapes a smith as surely as the hammer." } },
      choices = {
        { text = "Then I'll walk that road one day.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    oxs_song = {
      lines = {
        { id = "oxs_song_l", narr = "He rests his hammer on the anvil's horn and hums a low note before he answers.", text = "This one does, though the orcs here think I am talking to myself. The orcs taught me the hammer, but the songs I brought with me from Mulgore, the slow ones our hunters sing as they walk behind the herds. Iron listens better to a song than to a curse, and the beat of it keeps my arm honest." },
      },
      choices = {
        { text = "Which song do you sing most?", next = "oxs_which" },
        { text = "What do the orc smiths make of it?", next = "oxs_orcs" },
        { text = "A craft should honor the songs of those who came before.", next = "oxs_keep", fx = { align = { honor = 1 } } },
        { text = "A smith owes nothing to old songs, only to the metal.", next = "oxs_metal", fx = { align = { honor = -1 } } },
        { text = "Let me ask about something else, Ox.", next = "BACK" },
      },
    },
    oxs_which = {
      lines = { { id = "oxs_which_l", text = "The song of the long walk, which tells of the herds crossing the plains in the days before our people had a home. It has more verses than any anvil needs, so I sing ten for a breastplate and all of them for a helm. If you hear me stop in the middle, it means the metal has cracked." } },
      choices = {
        { text = "I'll listen for the ending, then.", next = "BACK", reply = "Often, I think. Okothos does not let a cracked piece leave this fire.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    oxs_orcs = {
      lines = { { id = "oxs_orcs_l", text = "At first they laughed, and one of them asked whether my hammer was too shy to work in silence. Then he saw my rivets hold where his did not. Now two of the young ones hum along when they think I cannot hear, though they still get the words wrong." } },
      choices = {
        { text = "Sounds like you've started a new tradition.", next = "BACK", reply = "Perhaps. The Earth Mother is glad when old things find new homes.", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    oxs_keep = {
      lines = { { id = "oxs_keep_l", text = "I believe so. Every verse was carried by someone who walked before me, and when I sing it over the fire, they stand at the anvil with me. A smith who forgets where his songs came from soon forgets where his ore came from, and then he begins to waste it." } },
      choices = {
        { text = "Then sing on, Ox.", next = "BACK", reply = "I will. The fire is patient, and so are the old ones.", fx = { affinity = 1 } },
        { text = "I'd rather speak of something else.", next = "BACK" },
      },
    },
    oxs_metal = {
      lines = { { id = "oxs_metal_l", text = "There is truth in that, and Okothos would say the same with fewer words. The metal does not care whether I sing. But I care, and a smith who cares works more carefully, so in the end the song serves the metal after all." } },
      choices = {
        { text = "That's a fair answer.", next = "BACK", reply = "It is the only kind I try to give, {class}.", fx = { affinity = 1 } },
        { text = "Let me ask you something different.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_quest", when = { questActive = TODO_QUEST("Booty Bay or Bust!") }, text = "You carry my insignia, and it will speak for you in Booty Bay. Seek McGavan there, and be patient with him, because he tests every smith who comes." },
        { id = "h_default", text = "The Mithril Order is an old fellowship of armorers, and we care for the craft more than for the banners above it. I wait here for smiths whom Okothos has finished with, and I send the worthy ones onward." },
      },
      again = {
        { id = "h_again", text = "The fire will burn the same whether we hurry or not, {class}." },
        { id = "h_again2", text = "Patience is what a forge teaches, and I have learned mine." },
      },
      choices = {
        { text = "Do tauren smiths sing while they work?", next = "oxs_song" },
        { text = "What is the Mithril Order?", next = "order" },
        { text = "How did a tauren come to smithing?", next = "tauren" },
        { text = "It's a strange place for one of your people.", next = "place" },
        { text = "I am an armorsmith. Where do you send us?", next = "send", when = { profession = "Blacksmithing" } },
        { text = "Okothos works his forge harder than any orc here.", next = "ox_okothos" },
        { text = "What does a tauren smith think of mithril?", next = "ox_mithril" },
        { text = "What does the Earth Mother make of a forge?", next = "w2forge" },
        { text = "Walk with the Earth Mother, Ox.", next = "END" },
      },
    },
    order = {
      lines = { { id = "or_default", text = "We are smiths who gave ourselves to one metal, the true silver that the old ones called mithril. It is light as a hide shield and harder than steel, and it forgives nothing in the hand that works it." } },
      choices = {
        { text = "Who leads the Order?", next = "leads" },
        { text = "Does the Order serve the Horde?", next = "serve" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    leads = {
      lines = { { id = "ld_default", text = "Our eldest is Galvan, whom smiths call the Ancient, and he keeps his anvil far to the south in the jungles of Stranglethorn. Few reach him, and fewer still are shown what he knows." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    serve = {
      lines = { { id = "sv_default", text = "The Order serves the craft, and its smiths serve whom they will. McGavan in Booty Bay is a human, and he and I have traded letters about tempering for many seasons without one harsh word between us." } },
      choices = {
        { text = "A craft should stand above the war.", next = "BACK", reply = "So I believe, though I do not say it loudly in this valley." },
        { text = "I would not share secrets with a human.", next = "BACK", reply = "Many here feel as you do. The metal does not, and I listen to the metal." },
      },
    },
    tauren = {
      lines = { { id = "ta_default", text = "My people shaped wood, horn and hide for more generations than we can count, and we shaped little metal until the orcs came to Mulgore. I watched one of them draw a blade out of red stone, and I thought it was the Earth Mother giving up a secret." } },
      choices = {
        { text = "And you have followed it ever since?", next = "follow" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    follow = {
      lines = { { id = "fo_default", text = "As a hunter follows a herd across the plains, without hurry and without turning aside. Ore is a gift from under the grass, {class}, and I try to waste none of what the land has given up." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    place = {
      lines = { { id = "pl_default", text = "It is loud, and there is no grass, and the sky is a narrow strip between the cliffs. But the best armorsmith of the Horde works at this fire, and a smith goes where the good anvils are, as a herd goes where the water is." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    send = {
      lines = { { id = "sd_default", text = "To Booty Bay first, to McGavan, who will set you a task of his own. When you can work mithril as easily as iron, there is also Trenton Lighthammer in Gadgetzan, and beyond him the Ancient himself." } },
      choices = { { text = "That is a long road. Something else.", next = "BACK", reply = "All the good ones are. Walk it steadily and it will not seem so." } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I was born under the open sky of Mulgore, and I came to Orgrimmar for its forges. The Order gave me a calling there." } },
    _none = { { id = "tp_none", text = "That lies outside what I know, {class}. I would not send you down a wrong trail by guessing." } },
  },
}

-- Shayis Steelfury: armorsmith at the Valley of Honor forge.
P:NPC {
  key = "shayis", id = TODO_NPC("Shayis Steelfury"), name = "Shayis Steelfury", gender = "female",
  bible = "bibles/missed_b.md", role = "trainer", tier = "service",
  communities = { "orgrimmar" }, temper = { "brisk", "fierce" }, values = { "proud", "diligent" },
  notices = { "profession" },
  impression = {
    first = "Shayis Steelfury works the armorers' side of the forge in the Valley of Honor, and she swings a hammer as though the plate had insulted her family. She talks in the gaps between blows and expects to be heard over them.",
    third = "{name} met Shayis Steelfury, an armorsmith at the forge in the Valley of Honor.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Talk while I work, friend. I like the company, and this plate won't finish itself." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Talk if you must, {class}. I'll keep hammering, and I won't be listening very closely." },
    { id = "g_default", text = "Talk while I work, {class}, because this plate will not wait and neither will the grunt who ordered it." },
    { id = "g_back", when = { metBefore = true }, text = "Oh, it's you. Hand me those tongs if you mean to stand there." },
  },
  notice = {
    { id = "n_smith", cat = "profession", when = { profession = "Blacksmithing" },
      text = "You hold yourself like someone who has swung a hammer all day. What do you make, blades or plate?" },
  },
  start = "hello",
  nodes = {
    x4_tumi = {
      lines = {
        { id = "x4_tumi_1", text = "Some of it, along with her father's work and her sister's, so that every piece on her racks comes out of this one fire. Tumi tells me what the customers complain about, and I pretend not to listen, and then I change it." },
      },
      choices = {
        { text = "What do they complain about most?", next = "x4_tumi2" },
        { text = "You listen more than you admit.", next = "BACK", reply = "Don't spread it around. A smith who listens gets asked for things." },
        { text = "I'll go and see her racks. Something else.", next = "BACK" },
      },
    },
    x4_tumi2 = {
      lines = {
        { id = "x4_tumi2_1", text = "The weight, always, and the straps rubbing at the neck. I used to think that was weakness, but a grunt who spends the march adjusting his collar is not watching the trees, so now I line every collar with felt." },
      },
      choices = {
        { text = "That's a small thing that saves lives.", next = "BACK", reply = "Most things that save lives are small. The big ones only get songs." },
        { text = "A grunt should bear a little discomfort.", next = "BACK", reply = "He should, and he will, but he should not have to bear it from my work." },
      },
    },
    x4_ash = {
      lines = {
        { id = "x4_ash_1", text = "Arrows in the plate, cuts from those moon blades the Sentinels throw, and once a breastplate with an owl's talon marks across it. The night elves fight from above and behind, so I have started making the back plates as thick as the front." },
      },
      choices = {
        { text = "Does that slow the warriors down?", next = "x4_ash2" },
        { text = "The elves must fight dirty.", next = "BACK", reply = "From the trees and in the dark, which they'd call fighting well. I just make the plate thicker." },
        { text = "Let's leave Ashenvale to the Warsong.", next = "BACK" },
      },
    },
    x4_ash2 = {
      lines = {
        { id = "x4_ash2_1", text = "A little, and they curse me for it on the march, and then they come home alive and curse me in person. Some grunts say we should not be fighting the elves at all, and some say the forest is ours by the blood we have spilled in it." },
      },
      choices = {
        { text = "The Horde needs that timber, whatever it costs.", next = "BACK", reply = "The Warsong would cheer you. I only make sure they come back to say it.", fx = { align = { honor = -1 } } },
        { text = "We wronged the elves there. We should make peace.", next = "BACK", reply = "Say that near the Warsong and you will need my thickest plate.", fx = { align = { honor = 1 } } },
        { text = "I'll leave that to the Warchief.", next = "BACK" },
      },
    },
    w2arm = {
      lines = { { id = "w2ar_default", text = "I don't, so I swap hands. Saru made me strike left-handed for a whole summer when I was young, until I could set a rivet with either fist, and I cursed him for every day of it." } },
      choices = {
        { text = "Was he right to make you?", next = "w2arm2" },
        { text = "A whole summer sounds cruel.", next = "BACK", reply = "It was, and it worked, which I find even harder to forgive." },
        { text = "I'd like to talk about something else, Shayis.", next = "BACK" },
      },
    },
    w2arm2 = {
      lines = {
        { id = "w2ar2_warrior", when = { class = "WARRIOR" }, text = "Annoyingly, yes. You should try it yourself, warrior, because the day your sword arm is cut you'll want the other one to remember what it's doing. I've seen grunts die for never having learned." },
        { id = "w2ar2_default", text = "Annoyingly, yes. When I burned my right hand on a quench two years ago, I worked the rest of the season left-handed and nobody at the forge could tell, and I'll not say thank you to him for it." },
      },
      choices = { { text = "Some lessons only pay later.", next = "BACK" }, { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I am Shayis Steelfury, and I make armor, and I show others how when they have the arm for it. The name is known at this forge, so I have to work twice as hard to deserve it." },
      },
      again = {
        { id = "h_again", text = "Keep it short, the metal is hot." },
        { id = "h_again2", text = "Between the hammer strokes, {class}, I can hear you." },
      },
      choices = {
        { text = "Steelfury, like Saru?", next = "saru" },
        { text = "What are you forging?", next = "forging" },
        { text = "Armor or weapons: which is the truer craft?", next = "truer" },
        { text = "I smith as well. What should I practise?", next = "practise", when = { profession = "Blacksmithing" } },
        { text = "Who taught you to smith?", next = "y_teach" },
        { text = "What do you fear at the forge?", next = "y_fear" },
        { text = "Who is Kelgruk to you?", next = "y_kelgruk" },
        { text = "How do you keep your arm from tiring?", next = "w2arm" },
        { text = "Does Tumi sell what you make here?", next = "x4_tumi" },
        { text = "What comes back to you from Ashenvale?", next = "x4_ash" },
        { text = "Strength and honor, Shayis.", next = "END" },
      },
    },
    saru = {
      lines = { { id = "sa_default", text = "We are kin, and that is as much as you need to know of it. Saru teaches every peon who can lift a hammer, and I take the ones who are still standing when he has finished with them." } },
      choices = {
        { text = "Is it hard, sharing a forge with kin?", next = "kin" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    kin = {
      lines = { { id = "kn_default", text = "It is loud, and nobody is polite, and when your work is poor you hear about it at the forge and again over the evening meal. I would not trade it, because nobody will tell you the truth about your welds like your own blood." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    forging = {
      lines = { { id = "fg_default", text = "A set of shoulder plates for a raider who rides out to the Barrens tomorrow. Wolf riders need the left side heavier than the right, since that is the side the centaur spears come from." } },
      choices = { { text = "I hadn't thought of that. Something else.", next = "BACK" } },
    },
    truer = {
      lines = { { id = "tr_default", text = "Kelgruk across the way would say weapons, and he is wrong, and I tell him so every morning. Any fool can sharpen a bar of iron, but armor has to fit a living body that twists and breathes and falls off wolves." } },
      choices = {
        { text = "Armor, then. You've convinced me.", next = "BACK" },
        { text = "I'd still rather have the axe. Something else.", next = "BACK", reply = "Then go and stand with Kelgruk, and see who mends your dents." },
      },
    },
    practise = {
      lines = { { id = "pr_default", text = "Rivets. Everyone wants to hammer out a grand breastplate, and nobody wants to set two hundred rivets straight, and it is the rivets that give way in battle. When yours are all even, come and show me." } },
      choices = { { text = "Rivets it is. Something else.", next = "BACK" } },
    },
    y_teach = {
      lines = {
        { id = "y_teach_d", text = "Saru, when I was too small to hold the tongs. He made me sweep the forge for a year before I touched a hammer. I hated him for it. Now I make my own apprentices sweep." },
        { id = "y_teach_orc", when = { race = "Orc" }, text = "Saru, when I was small, as some elder of your clan probably taught you something you hated. A year of sweeping before a hammer. Now my apprentices sweep." },
      },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    y_fear = {
      lines = { { id = "y_fear_d", text = "A plate that splits. I made one once, in a hurry, for a grunt riding to Ashenvale. He came back with a night elf arrow in his ribs, through my plate. I have never hurried since." } },
      choices = {
        { text = "Did you tell him it was your fault?", next = "y_fault" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    y_fault = {
      lines = { { id = "y_fault_d", text = "Saru said to keep quiet, that it would ruin the Steelfury name. I told the grunt anyway. Was Saru wrong, or was I?" } },
      choices = {
        { text = "You were right. Honesty first.", next = "BACK", reply = "Good. I would do it again.", fx = { align = { honor = 1 } } },
        { text = "Saru was right. The name matters.", next = "BACK", reply = "Hm. Then you and he would get along.", fx = { align = { honor = -1 } } },
      },
    },
    y_kelgruk = {
      lines = { { id = "y_kelgruk_d", text = "Kelgruk Bloodaxe makes the blades across the way, and we have argued every morning for six years. If he ever agrees with me, I will check him for fever." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "A Steelfury at the forge, like the rest of my blood. I make armor, and I make it to be struck." } },
    saru_steelfury = { { id = "y_tp_saru", text = "Saru is the best smith in Orgrimmar and the worst at saying so. I say it for him." } },
    ashenvale = { { id = "y_tp_ash", text = "Ashenvale is where my plate gets tested. The elves shoot well." } },
    _none = { { id = "tp_none", text = "I have no idea, {class}, and no time to find out. Ask someone who is not holding hot iron." } },
  },
}

-- Snarl: apprentice blacksmith under Saru Steelfury.
P:NPC {
  key = "snarl_apprentice", id = TODO_NPC("Snarl"), name = "Snarl", title = "Apprentice Blacksmith", gender = "male",
  bible = "bibles/missed_b.md", role = "apprentice", tier = "service",
  communities = { "orgrimmar" }, temper = { "surly" }, values = { "proud", "diligent" },
  notices = { "profession", "class" },
  impression = {
    first = "Snarl is one of Saru Steelfury's apprentices, a young orc with a scowl that explains his name and forearms dotted with spark burns. He works the bellows as if he bore them a grudge.",
    third = "{name} met Snarl, an apprentice blacksmith at Saru Steelfury's forge.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Oh, it's you. I'll fetch the master, or I'll help you myself. You're all right." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Master's at the big anvil. If you want me, you'll have to wait, because I'm busy." },
    { id = "g_default", text = "If you want the master, he is at the big anvil. If you want me, be quick, because the fire dies when I stop." },
    { id = "g_back", when = { metBefore = true }, text = "You again. I am still on the bellows, in case you wondered." },
  },
  notice = {
    { id = "n_smith", cat = "profession", when = { profession = "Blacksmithing" },
      text = "Another smith. Then you remember what the bellows are like, and you will not laugh." },
  },
  start = "hello",
  nodes = {
    w2pleased = {
      lines = { { id = "w2pl_default", text = "Nothing, which is how you know. When the work is bad he shouts and when it is good he says nothing at all and walks away, and once, only once, he tapped my hinge with his hammer and grunted." } },
      choices = {
        { text = "What did the grunt mean?", next = "w2pleased2" },
        { text = "That sounds like a hard way to learn.", next = "BACK", reply = "It is the only way the master teaches, so I have stopped wishing for another." },
        { text = "Let's speak of something else, Snarl.", next = "BACK" },
      },
    },
    w2pleased2 = {
      lines = { { id = "w2pl2_default", text = "Ug'thok says it meant nothing, and he says it loudly because the master has never grunted at one of his. I kept the hinge, and it is on the door of my mother's house in the Drag now, so I can look at it every night." } },
      choices = { { text = "Then it meant something.", next = "BACK", fx = { affinity = 1 } }, { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I am Snarl, apprentice to Saru Steelfury. I pump the bellows, I haul the coal and I hold the iron while he strikes it, and one day I will be the one who strikes." },
      },
      again = {
        { id = "h_again", text = "The fire is hungry, so say it and let me feed it." },
        { id = "h_again2", text = "My arms need a rest anyway." },
      },
      choices = {
        { text = "How did you earn a name like Snarl?", next = "name" },
        { text = "When will Saru let you forge?", next = "forge" },
        { text = "You and Ug'thok seem to compete.", next = "ugthok" },
        { text = "I've done my time on the bellows too.", next = "bellows", when = { profession = "Blacksmithing" } },
        { text = "Where were you raised, Snarl?", next = "y_raised" },
        { text = "What do you dream of forging?", next = "y_dream" },
        { text = "Those are a lot of burns on your arms.", next = "y_burn" },
        { text = "How is the nail count now?", next = "y_sixtyone" },
        { text = "What does Saru do when he's pleased?", next = "w2pleased" },
        { text = "Back to the bellows, then.", next = "END" },
      },
    },
    name = {
      lines = { { id = "nm_default", text = "My mother says I made that face the day I was born and have not stopped since. The master says a smith who scowls at his own work will always find the flaw in it, so I keep the face." } },
      choices = { { text = "It suits the trade. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    forge = {
      lines = { { id = "fg_default", text = "He lets me make nails, hinges and wolf shoes, and he throws half of them back in the scrap. He says that when I can make a hundred nails that he cannot tell apart, he will hand me a blade to draw out." } },
      choices = {
        { text = "How many are you up to?", next = "count" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    count = {
      lines = { { id = "ct_default", text = "Sixty-one, and then the sixty-second came out bent, and he made me start the count again from nothing. I was angry for three days, and then I saw that the bent one would have split a board." } },
      choices = { { text = "Then he was right. Something else.", next = "BACK" } },
    },
    ugthok = {
      lines = { { id = "ug_default", text = "Ug'thok thinks he will be given a hammer of his own before I am, and he is wrong. He has the stronger arm, I will grant him that, but I have the better eye, and the master knows it." } },
      choices = {
        { text = "A forge needs both.", next = "BACK", reply = "That is what the master says. He says it to stop us fighting, I think." },
        { text = "My coin is on you. Something else.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    bellows = {
      lines = { { id = "bl_default", text = "You know your shoulders never forget it. Does it end, {class}? Tell me truly that there comes a day when someone younger takes the handle." } },
      choices = {
        { text = "It ends. Then you miss it, a little.", next = "BACK", reply = "Hm. I do not believe the second part, but I am glad of the first." },
        { text = "A smith is never really done with bellows.", next = "BACK", reply = "Bah. I should not have asked." },
      },
    },
    y_raised = {
      lines = {
        { id = "y_raised_d", text = "Here, in the Drag, the year the walls went up. My father hauled stone for the Warchief and my mother cooked for the haulers. I am the first of my blood to hold anything but a shovel." },
        { id = "y_raised_orc", when = { race = "Orc" }, text = "Here in the Drag, like plenty of young orcs. My father hauled stone and my mother cooked for the haulers. I will be the first of my blood to forge a blade." },
      },
      choices = {
        { text = "Your parents must be proud.", next = "y_proud" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    y_proud = {
      lines = { { id = "y_proud_d", text = "My father says a hauler's son should not get above himself. My mother says nothing and brings me food at the forge. I think she is the proud one." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    y_dream = {
      lines = { { id = "y_dream_d", text = "An axe for a Kor'kron guard. Every orc in the city would see my work beside the Warchief. Ug'thok says that is vanity, and that a smith should want only to make good iron." } },
      choices = {
        { text = "Ug'thok is right. Make good iron.", next = "BACK", reply = "Bah. He would say that. But perhaps.", fx = { align = { honor = 1 } } },
        { text = "Aim high. Glory drives good work.", next = "BACK", reply = "Ha! I knew someone would understand.", fx = { align = { honor = -1 } } },
      },
    },
    y_burn = {
      lines = { { id = "y_burn_d", text = "These? Sparks from the first year, when I stood too close and too proud. Saru says each one is a lesson. I have a great many lessons." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    y_sixtyone = {
      lines = { { id = "y_sixtyone_d", text = "I am at forty this time. The master watches every one now, and he has not thrown one back in a week. I do not trust it. He is waiting for me to get careless." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I was raised in Orgrimmar, and I am apprenticed to Saru Steelfury. It is not glory yet, but it will be." } },
    saru_steelfury = { { id = "y_tp_saru", text = "Saru Steelfury is the best smith in Orgrimmar, and he knows it, and he makes sure I know it." } },
    the_drag = { { id = "y_tp_drag", text = "I grew up in the Drag. It smells of tanning and it is never quiet, and I love it." } },
    _none = { { id = "tp_none", text = "I am an apprentice. Nobody tells me anything except to pump harder." } },
  },
}

-- Ug'thok: apprentice blacksmith under Saru Steelfury.
P:NPC {
  key = "ugthok", id = TODO_NPC("Ug'thok"), name = "Ug'thok", title = "Apprentice Blacksmith", gender = "male",
  bible = "bibles/missed_b.md", role = "apprentice", tier = "quest",
  communities = { "orgrimmar" }, temper = { "eager", "boastful" }, values = { "proud", "strong" },
  notices = { "class", "profession" },
  impression = {
    first = "Ug'thok is the bigger of Saru Steelfury's two apprentices, and he swings the sledge with more joy than aim. He loves axes above everything else that comes off an anvil and will tell anyone so.",
    third = "{name} met Ug'thok, an apprentice blacksmith at Saru Steelfury's forge who dreams of axes.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You are back! Come and see, I made an axe yesterday that sings when you swing it, and I saved it to show you first." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ug'thok remembers you! Stand back from the anvil, because Ug'thok is swinging the big hammer, and today he does not much mind where it lands." },
    { id = "g_default", text = "Ho, {class}! Ug'thok, apprentice smith. Stand back a pace, because I am swinging the big hammer today." },
    { id = "g_back", when = { metBefore = true }, text = "You are back! Come and look at this edge, and tell me it is not the best you have seen." },
  },
  notice = {
    { id = "n_axe", cat = "class", when = { class = { "WARRIOR", "SHAMAN", "HUNTER" } },
      text = "You look like one who knows a good axe from a bad one. I will want your opinion before you go." },
  },
  start = "hello",
  nodes = {
    w2mark = {
      lines = { { id = "w2mk_default", text = "A wolf's tooth, cut deep into the haft just below the head. I carved the stamp myself from a tooth my grandfather pulled out of a Stormwind horse, though he said it was a wolf's, and nobody can prove otherwise." } },
      choices = {
        { text = "Has Saru let you use it yet?", next = "w2mark2" },
        { text = "A horse's tooth? That's funny.", next = "BACK", reply = "It made me laugh too, but it's mine, and I'm keeping it." },
        { text = "I'd like to talk about something else, Ug'thok.", next = "BACK" },
      },
    },
    w2mark2 = {
      lines = {
        { id = "w2mk2_orc", when = { race = "Orc" }, text = "Not yet! He says a mark is a promise to every grunt who carries the axe, and that I can make it when I can keep it. You're an orc, so you know a promise in iron is worth ten in words." },
        { id = "w2mk2_default", text = "Not yet! He says a mark is a promise to every grunt who carries the axe, and I may make it when I can keep it. So I keep the stamp in my belt pouch and touch it for luck before every heat." },
      },
      choices = { { text = "You'll use it soon enough.", next = "BACK" }, { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    ug_arm = {
      lines = { { id = "ug_arm_l", text = "Like lead, but I would not tell the master that, because he would make me strike for another hour to teach my arm a lesson. A smith's arm is like a grunt's, it only gets strong if you use it until it hurts." } },
      choices = {
        { text = "Then keep swinging, Ug'thok.", next = "ug_arm2" },
        { text = "You'll hurt yourself working like that.", next = "ug_arm2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    ug_arm2 = {
      lines = { { id = "ug_arm2_l", text = "Snarl says the same, but he says it while sitting down with a cup of water. I mean to have the strongest arm in the Valley of Honor by the summer, and then I will make the axe I drew." } },
      choices = {
        { text = "I'll look for that axe.", next = "BACK" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    ug_shayis = {
      lines = { { id = "ug_shayis_l", text = "She is the master's kin, and she sees everything that comes off this anvil, and she tells me what is wrong with it before the master does. I think she does it to save me from his shouting, though she would never say so." } },
      choices = {
        { text = "So she's kinder than she looks.", next = "BACK", reply = "Much kinder, though please don't tell her I said so." },
        { text = "Do you listen to her?", next = "ug_shayis2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    ug_shayis2 = {
      lines = { { id = "ug_shayis2_l", text = "I listen to her more than to the master, because she explains things, and he only shouts that they are wrong. One day I will make an axe she cannot find a fault in, and that will be the day I know I am a smith." } },
      choices = {
        { text = "Good luck with that day.", next = "BACK" },
        { text = "Let me take this another way, Ug'thok.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_quest", when = { questActive = TODO_QUEST("This Is Spinal Axe") }, text = "Have you got what I asked for? I cannot finish the axe without it, and the master will not let me near the good steel until I show him I am serious." },
        { id = "h_done", when = { questDone = TODO_QUEST("This Is Spinal Axe") }, text = "There is the one who helped me with my axe! The master looked at it for a long time and did not throw it in the scrap, and from him that is praise." },
        { id = "h_default", text = "I am Ug'thok, and I work for Saru Steelfury, and one day every grunt in Orgrimmar will carry an axe with my mark on it. For now I strike where the master points and I try not to hit his thumb." },
      },
      again = {
        { id = "h_again", text = "If it's about axes, I know axes." },
        { id = "h_again2", text = "My arm needs a rest anyway, {class}, so ask your next one." },
      },
      choices = {
        { text = "Axes, of all things?", next = "axes" },
        { text = "What is Saru like as a master?", next = "saru" },
        { text = "Snarl says he has the better eye.", next = "snarl" },
        { text = "A sword is the finer weapon.", next = "sword" },
        { text = "Let me see this edge of yours.", next = "edge", when = { class = { "WARRIOR", "SHAMAN", "HUNTER" } } },
        { text = "Your arm looks tired already.", next = "ug_arm" },
        { text = "What is Shayis Steelfury like?", next = "ug_shayis" },
        { text = "What will your smith's mark look like?", next = "w2mark" },
        { text = "Swing true, Ug'thok.", next = "END" },
      },
    },
    axes = {
      lines = { { id = "ax_default", text = "Axes, for honesty. A sword has a point and two edges and a dozen clever tricks. An axe has one thing to say and says it once, which is how an orc should speak." } },
      choices = {
        { text = "What kind do you mean to make?", next = "kind" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    kind = {
      lines = { { id = "kd_default", text = "A great one, two-handed, with a blade as wide as my chest and a spike on the back for armor. I have drawn it in the ash a hundred times, and Snarl says it will be too heavy to lift, but Snarl has arms like a troll's." } },
      choices = {
        { text = "Has Saru seen the drawing?", next = "drawing" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    drawing = {
      lines = { { id = "dr_default", text = "He looked at it and said, 'Make a hatchet that does not fall off its handle, and then we will talk.' So I have made eleven hatchets, and none has fallen off its handle since the fourth." } },
      choices = { { text = "That is progress. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    saru = {
      lines = { { id = "sa_default", text = "He shouts, and he is right, and those two together are hard to bear on a hot day. But he was making blades for the Horde when I was a whelp, and when he says a weld is bad it is bad, even when I cannot yet see why." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    snarl = {
      lines = { { id = "sn_default", text = "Ha! Snarl has the better frown, and that is all. I grant that his nails are straighter than mine, but nobody ever won a battle with a straight nail." } },
      choices = {
        { text = "Someone has to hold the axe head on.", next = "BACK", reply = "Hm. Do not tell him you said that, or I will never hear the end of it." },
        { text = "You two will make a fine forge together. Something else.", next = "BACK" },
      },
    },
    sword = {
      lines = { { id = "sw_default", text = "That is human talk, {class}, or elf talk, and I will forgive it because you are a guest at this forge. Go and ask Kelgruk Bloodaxe which he would carry, and mind the name before you ask." } },
      choices = { { text = "Fairly answered. Something else.", next = "BACK" } },
    },
    edge = {
      lines = { { id = "ed_default", text = "Here, run your thumb along it, carefully. I ground it myself on the big wheel, and the master said only that it was 'not blunt', which I have decided to take as a kindness." } },
      choices = {
        { text = "It's a good edge. Keep at it.", next = "BACK", reply = "I knew it! I will tell Snarl a seasoned fighter said so.", fx = { affinity = 1 } },
        { text = "It's uneven near the heel.", next = "BACK", reply = "Is it? Hold it to the light. Bah, you are right, and now I cannot stop seeing it." },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I am apprenticed to Saru Steelfury in the Valley of Honor. I haul, I strike, and I dream of axes." } },
    _none = { { id = "tp_none", text = "I do not know that, {class}. I know hammers and I am learning axes, and the rest can wait." } },
  },
}

-- Tumi: heavy armor merchant by her father's forge, Valley of Honor.
P:NPC {
  key = "tumi", id = TODO_NPC("Tumi"), name = "Tumi", title = "Heavy Armor Merchant", gender = "female",
  bible = "bibles/missed_b.md", role = "vendor", tier = "service",
  communities = { "orgrimmar" }, temper = { "confident", "blunt" }, values = { "proud", "loyal" },
  notices = { "class" },
  impression = {
    first = "Tumi sells mail and plate beside the forge in the Valley of Honor, within earshot of her father's hammer. She can tell from across the yard whether a customer is able to carry what they are asking for.",
    third = "{name} met Tumi, the heavy armor merchant by the Steelfury forge in the Valley of Honor.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Mail on the left, plate on the right, friend, and a fair price on both for you." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Mail on the left, plate on the right. Pick one, and don't waste my time." },
    { id = "g_default", text = "Mail on the left and plate on the right, {class}, and all of it made within a spear's throw of where you stand." },
    { id = "g_back", when = { metBefore = true }, text = "You are back, and that dent is new. Tell me what did it, and I will tell you what would have stopped it." },
  },
  notice = {
    { id = "n_heavy", cat = "class", when = { class = { "WARRIOR", "SHAMAN" } },
      text = "You have the shoulders for my wares. Most who stop here only want to look at them." },
    { id = "n_light", cat = "class", when = { class = { "MAGE", "PRIEST", "WARLOCK" } },
      text = "You would fall over in anything I sell, {class}, and I say that with respect." },
  },
  start = "hello",
  nodes = {
    x4_mine = {
      lines = {
        { id = "x4_mine_1", text = "Honestly? It has seen more fighting than mending, and the straps at the shoulder are older than the rest of it. Somebody patched the left side who did not know what they were doing, and I would not trust that patch past one more battle." },
      },
      choices = {
        { text = "Can it be saved?", next = "x4_mine2" },
        { text = "I'm a warrior. Tell me straight what I need.", when = { class = "WARRIOR" }, next = "x4_mine2" },
        { text = "I'll worry about it later. Something else.", next = "BACK" },
      },
    },
    x4_mine2 = {
      lines = {
        { id = "x4_mine2_1", text = "Most of it can, if you take it to a smith before it fails and not after. Replace the straps first, because a breastplate that slips is worse than none, and then let my father look at that patch, if you can stand his opinion of it." },
      },
      choices = {
        { text = "I'll bring it to Saru.", next = "BACK", reply = "Good. Bring patience, too, because he will tell you everything wrong with it." },
        { text = "You're as blunt as your father.", next = "BACK", reply = "Blunter, he says, and he means it as praise." },
      },
    },
    x4_dead = {
      lines = {
        { id = "x4_dead_1", text = "Lots come, and they want it padded, because there is less of them inside it than there was when they were alive. A Forsaken warrior in orc plate rattles like a sack of tools unless I stuff the gaps with felt." },
      },
      choices = {
        { text = "Do they mind being reminded of it?", next = "x4_dead2" },
        { text = "That must be odd work.", next = "x4_dead2" },
        { text = "I'll not ask more about rattling. Something else.", next = "BACK" },
      },
    },
    x4_dead2 = {
      lines = {
        { id = "x4_dead2_1", text = "One of them laughed at me when I apologised, and told me he had stopped minding much of anything the day he died. He tips well, too, which my father says proves the dead have better manners than the living." },
      },
      choices = {
        { text = "The Forsaken are good allies.", next = "BACK", reply = "They pay on time, they never complain about the heat, and they do not sweat into the leather. I have no complaints." },
        { text = "I'd rather they kept their distance.", next = "BACK", reply = "Many orcs would, but their coin is the same colour as yours." },
      },
    },
    w2envy = {
      lines = { { id = "w2en_default", text = "Dwarven plate, though I'll deny I said so. The Warsong brought back a breastplate from Ashenvale made in Ironforge, and it was heavier than ours but sat on the body like it grew there, and my father spent a whole night taking it apart." } },
      choices = {
        { text = "What did he learn from it?", next = "w2envy2" },
        { text = "The dwarves have had a long time to practise.", next = "BACK", reply = "They have, and my father hates how good they've become at it." },
        { text = "Let's speak of something else, Tumi.", next = "BACK" },
      },
    },
    w2envy2 = {
      lines = { { id = "w2en2_default", text = "That the dwarves curve the plate at the hip so the weight rides on the belt and not the shoulders. He swore at it for an hour, and then he started doing it himself, and now the grunts say our plate is lighter than it used to be." } },
      choices = { { text = "Good smiths steal good ideas.", next = "BACK" }, { text = "Can we turn to something else?", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I am Tumi. My father, Saru, makes a good part of what hangs here and my sister Sumi sells the smiths their supplies, so if it is iron and it is in this valley, a Steelfury has had a hand on it." },
      },
      again = {
        { id = "h_again", text = "Stand up straight while you talk, {class}, so I can see how that chest piece sits." },
        { id = "h_again2", text = "Talk away; I can polish at the same time." },
      },
      choices = {
        { text = "You didn't take up the hammer yourself?", next = "hammer" },
        { text = "What sells best?", next = "sells" },
        { text = "A family of smiths must be loud.", next = "family" },
        { text = "What would you put on a warrior?", next = "warrior", when = { class = "WARRIOR" } },
        { text = "Do you and Sumi get on?", next = "y_sumi" },
        { text = "What's the worst sale you've made?", next = "y_worst" },
        { text = "How do you make buyers prove themselves?", next = "y_proof" },
        { text = "Is there any Alliance armor you envy?", next = "w2envy" },
        { text = "What do you make of the armor I'm wearing?", next = "x4_mine" },
        { text = "Do the Forsaken buy plate from you?", next = "x4_dead" },
        { text = "Good trading, Tumi.", next = "END" },
      },
    },
    hammer = {
      lines = { { id = "hm_default", text = "I can make a serviceable chain shirt, and my father would tell you so if you pressed him. But somebody in the family had to be able to talk to a customer without shouting, and Sumi and I drew that duty." } },
      choices = {
        { text = "Does Saru shout at customers?", next = "shouts" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    shouts = {
      lines = { { id = "sh_default", text = "Only at the ones who say his prices are high. He once chased a goblin halfway to the Drag with a pair of tongs, and since then I have done the selling and he has kept to the anvil." } },
      choices = { { text = "A wise arrangement. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    sells = {
      lines = { { id = "sl_default", text = "Mail, by a long way, because the young shamans and hunters grow into it and every grunt on the walls wears it. Plate is for those who have fought long enough to earn the weight, and there are fewer of those than there are boasters." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    family = {
      lines = { { id = "fm_default", text = "You cannot imagine it. We argue about tempering over the evening meal, and the neighbours have learned to tell from the hammering whether the day went well." } },
      choices = { { text = "It sounds like a strong house. Something else.", next = "BACK" } },
    },
    warrior = {
      lines = { { id = "wr_default", text = "Whatever is heaviest that still lets you raise your arms over your head, and I will have you prove it before you pay. Then go to Okothos if you ever want something made to your own measure, because nobody in Kalimdor fits plate better." } },
      choices = { { text = "I'll remember the name. Something else.", next = "BACK" } },
    },
    y_sumi = {
      lines = {
        { id = "y_sumi_d", text = "Like two hammers on one anvil, {class}. She thinks I flatter customers and I think she frightens them. Our father pretends not to hear, which is a skill he learned from our mother." },
        { id = "y_sumi_orc", when = { race = "Orc" }, text = "Like two hammers on one anvil. You know how orc sisters are. She thinks I flatter customers, I think she frightens them, and our father pretends not to hear." },
      },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    y_worst = {
      lines = { { id = "y_worst_d", text = "Plate to a young warrior who could barely lift it. He begged, and he paid, and he fell at the Crossroads a week later because he could not raise his shield fast enough." } },
      choices = {
        { text = "That wasn't your fault.", next = "y_fault" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_fault = {
      lines = { { id = "y_fault_d", text = "My father says the customer chooses. I say a seller should refuse when she knows better. Who is right, {class}?" } },
      choices = {
        { text = "You are. Refuse when you know better.", next = "BACK", reply = "Then I will keep refusing, and Father can grumble.", fx = { align = { order = -1 } } },
        { text = "Your father. Warriors make their own choices.", next = "BACK", reply = "Hm. He would like you.", fx = { align = { order = 1 } } },
      },
    },
    y_proof = {
      lines = { { id = "y_proof_d", text = "Lift your arms over your head, turn twice, and draw your weapon. If you can do that in my plate without groaning, it is yours. Most groan." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "Saru Steelfury's daughter, and Sumi's sister. I sell what the family forge and its neighbours make." } },
    saru_steelfury = { { id = "y_tp_saru", text = "My father, Saru. His hammer wakes the valley, and his temper keeps it awake." } },
    sumi = { { id = "y_tp_sumi", text = "Sumi sells to the smiths. Do not haggle with her. I mean that kindly." } },
    _none = { { id = "tp_none", text = "I could not tell you. Ask my father, if you can get a word in between hammer blows." } },
  },
}

-- Shoma: weapon vendor, Arms of Legend, Valley of Honor.
P:NPC {
  key = "shoma", id = TODO_NPC("Shoma"), name = "Shoma", title = "Weapon Vendor", gender = "male",
  bible = "bibles/missed_b.md", role = "vendor", tier = "service",
  communities = { "orgrimmar" }, temper = { "grave" }, values = { "proud", "martial" },
  notices = { "class" },
  impression = {
    first = "Shoma sells weapons at Arms of Legend in the Valley of Honor, and he handles each one as if it had a name he ought to remember. He is slow to speak and slower to sell to anyone he judges unready.",
    third = "{name} met Shoma, a weapon vendor at Arms of Legend in the Valley of Honor.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Throm-ka, friend. These are Arms of Legend, and you're worthy of them." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Throm-ka, {class}. These are Arms of Legend. Whether you're worthy, I'll decide." },
    { id = "g_default", text = "Throm-ka, {class}. These are Arms of Legend, though the legend is for you to make and not for me to sell." },
    { id = "g_back", when = { metBefore = true }, text = "You return to my racks. Has your weapon earned a name yet?" },
  },
  notice = {
    { id = "n_warrior", cat = "class", when = { class = "WARRIOR" },
      text = "You wear your weapon where your hand falls without thought. A true warrior, then, and welcome." },
  },
  start = "hello",
  nodes = {
    x4_pit = {
      lines = {
        { id = "x4_pit_1", text = "The guards built a ring of stakes behind the camp and made us fight there on feast days, and they shouted the odds while we bled. Thrall himself was trained for the arenas at Durnholde, they say, which is why every pit fighter followed him so gladly." },
      },
      choices = {
        { text = "Did you ever lose a fight there?", next = "x4_pit2" },
        { text = "The guards made beasts of you for sport.", next = "BACK", reply = "They did, and some of us learned to fight like beasts because of it." },
        { text = "I'll not ask you to remember more. Something else.", next = "BACK" },
      },
    },
    x4_pit2 = {
      lines = {
        { id = "x4_pit2_1", text = "Twice, and I was beaten so badly they did not bother to put me back in the pens. What I learned there is why I sell weapons as I do, because a weapon in the wrong hand is a wager on someone's death, and I will not make that bet for anyone." },
      },
      choices = {
        { text = "That's a hard lesson to carry.", next = "BACK", reply = "I would rather carry it than forget it." },
        { text = "Then you choose who you arm well.", next = "BACK", reply = "I try. Some days I am wrong, and someone pays for it." },
      },
    },
    x4_return = {
      lines = {
        { id = "x4_return_1", text = "More often than I would like, after Ashenvale and the Barrens. A mother brings back her son's axe and asks me to sell it to someone who will use it well, and I do not take coin for that sale." },
      },
      choices = {
        { text = "Should a fallen warrior's weapon pass to another?", next = "x4_return2" },
        { text = "That's a heavy duty for a merchant.", next = "BACK", reply = "It is heavier than any blade on my racks, and I carry it gladly." },
        { text = "Let's speak of lighter things.", next = "BACK" },
      },
    },
    x4_return2 = {
      lines = {
        { id = "x4_return2_1", text = "Some clans bury the weapon with the warrior, and some pass it down, and they argue about it at every funeral. What do you say, {class}?" },
      },
      choices = {
        { text = "Pass it on. Let it keep fighting for the Horde.", next = "BACK", reply = "That is my own choice, mostly. A good axe should not rust in the dirt.", fx = { align = { honor = -1 } } },
        { text = "Bury it with them. It's theirs in death.", next = "BACK", reply = "The old way, and a proud one. I sell fewer axes for it, but I understand it.", fx = { align = { honor = 1 } } },
        { text = "I'd let the family decide.", next = "BACK" },
      },
    },
    w2gift = {
      lines = { { id = "w2gf_default", text = "Once. A boy from Matron Battlewail's house came every day for a season to look at one plain axe on my rack, and when he was sent to the Valley of Trials, I gave it to him and told him the price was to come back alive." } },
      choices = {
        { text = "Did he come back?", next = "w2gift2" },
        { text = "That was a kind thing to do.", next = "BACK", reply = "Kind, or a good wager. He has paid me back in stories every winter since." },
        { text = "Let me ask you about something else, Shoma.", next = "BACK" },
      },
    },
    w2gift2 = {
      lines = { { id = "w2gf2_default", text = "He did, and he has paid me every winter since, with the tale of whatever that axe has killed. It is a grunt's axe still, but it has more of a legend in it now than half the blades I sell." } },
      choices = { { text = "That is a legend worth selling.", next = "BACK" }, { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I am Shoma. I sell blades and hafted arms here, and Zendo'jian sells beside me, and between an orc and a troll there is no weapon the Horde carries that we cannot speak for." },
      },
      again = {
        { id = "h_again", text = "A weapon is chosen slowly, {class}, and so are my answers." },
        { id = "h_again2", text = "Yes, {class}? I am listening." },
      },
      choices = {
        { text = "Isn't Arms of Legend a bold name for a shop?", next = "legend" },
        { text = "How do you work alongside a troll?", next = "zendo" },
        { text = "A weapon is only a tool.", next = "tool" },
        { text = "How should a warrior choose a weapon?", next = "choose", when = { class = "WARRIOR" } },
        { text = "You said you wore chains.", next = "y_chains" },
        { text = "Do you sell to anyone who asks?", next = "y_sell" },
        { text = "Tell me of Gorehowl.", next = "y_gorehowl" },
        { text = "Have you ever given a weapon away?", next = "w2gift" },
        { text = "You fought in the pits for wagers. Tell me of it.", next = "x4_pit" },
        { text = "Do warriors' families ever bring weapons back to you?", next = "x4_return" },
        { text = "Lok'tar, Shoma.", next = "END" },
      },
    },
    legend = {
      lines = { { id = "lg_default", text = "Ask any orc child for the names: Gorehowl, the Doomhammer. Those weapons were plain iron once. It was the hands that carried them which made them more." } },
      choices = {
        { text = "Have you seen either of them?", next = "seen" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    seen = {
      lines = { { id = "sn_default", text = "I have seen the Doomhammer on the Warchief's back, as anyone may who waits long enough outside Grommash Hold. Gorehowl I saw once, in Hellscream's hands in Ashenvale, and I have not forgotten the sound it made.", fx = { learn = { "warsong" } } } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    zendo = {
      lines = { { id = "zn_default", text = "Easily, now. He laughs too much and he throws things I would rather he did not throw indoors, but he knows a spear better than any orc I have met, and I have told him so exactly once." } },
      choices = { { text = "Once is enough for a troll. Something else.", next = "BACK" } },
    },
    tool = {
      lines = { { id = "tl_default", text = "A hammer for nails is a tool, {class}. A weapon is what stands between your people and chains, and I have worn chains, so I will not hear it spoken of lightly." } },
      choices = {
        { text = "I meant no insult. You're right.", next = "BACK", fx = { affinity = 1 } },
        { text = "It's the arm that matters, not the iron. Something else.", next = "BACK", reply = "On that we agree, and it is why I sell to some and not to others." },
      },
    },
    choose = {
      lines = { { id = "ch_default", text = "Hold it out at arm's length and count to fifty. If the point has dropped, it is too heavy for you today, and you should come back for it when it is not." } },
      choices = { { text = "A plain test. Something else.", next = "BACK" } },
    },
    y_chains = {
      lines = {
        { id = "y_chains_d", text = "Eleven years in the camp at Durnholde's shadow, {class}. I fought in the pits for the guards' wagers. When Thrall came, I broke my chains on the head of the guard who held the key." },
        { id = "y_chains_orc", when = { race = "Orc" }, text = "Eleven years in the camps, as your parents may have known. I fought in the pits for wagers, and when Thrall came, I broke my chains on the guard who held the key." },
      },
      choices = {
        { text = "Do you regret killing him?", next = "y_regret" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_regret = {
      lines = { { id = "y_regret_d", text = "No. But I remember his face, and I wonder if he had children who wait for him still. Should a warrior remember the faces of those he kills?" } },
      choices = {
        { text = "Yes. It keeps a warrior honest.", next = "BACK", reply = "So I believe. I keep each one.", fx = { align = { honor = 1 } } },
        { text = "No. A warrior moves on.", next = "BACK", reply = "Perhaps that is easier. It is not my way.", fx = { align = { honor = -1 } } },
      },
    },
    y_sell = {
      lines = { { id = "y_sell_d", text = "No. I have refused grunts who beat peons and goblins who sell to the Burning Blade. A weapon carries something of its seller, and I will not carry their shame." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    y_gorehowl = {
      lines = { { id = "y_gorehowl_d", text = "Gorehowl was Grom Hellscream's axe. It howled when he swung it, they say, and the whole army howled with it. I heard it once, from far off. I have never forgotten the sound." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I fought under the Warchief, and now I arm those who fight after me. I count it the same service." } },
    warsong = { { id = "tp_ws", text = "Hellscream's clan. They cut the forests of Ashenvale still, and they do not forget him." } },
    grom_hellscream = { { id = "y_tp_grom", text = "Grom freed us from the demons by killing one. No weapon in my racks will ever do as much." } },
    internment = { { id = "y_tp_camps", text = "Eleven years of chains taught me what a weapon is for. Freedom, and nothing less." } },
    _none = { { id = "tp_none", text = "That is beyond me, {class}. I know weapons and those who bear them." } },
  },
}

-- Zendo'jian: troll weapon vendor, Arms of Legend, Valley of Honor.
P:NPC {
  key = "zendojian", id = TODO_NPC("Zendo'jian"), name = "Zendo'jian", title = "Weapon Vendor", gender = "male",
  bible = "bibles/missed_b.md", role = "vendor", tier = "service",
  communities = { "orgrimmar" }, temper = { "laughing", "sly" }, values = { "cunning" },
  notices = { "class", "race" },
  impression = {
    first = "Zendo'jian sells weapons at Arms of Legend beside the orc Shoma, and he spins a throwing axe on one finger while he talks. He grins at every customer as if he already knows what they will buy.",
    third = "{name} met Zendo'jian, the Darkspear weapon vendor at Arms of Legend.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Hey, friend! Come see, Zendo'jian save the good stuff for you!" },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Hey, {class}. Zendo'jian got stuff. Not the good stuff for you, though." },
    { id = "g_default", text = "Hey, {class}, come see what Zendo'jian has for ya. Shoma got the heavy ones, and I got the ones dat fly." },
    { id = "g_back", when = { metBefore = true }, text = "Ha, you be back! Either ya lost what I sold you or ya threw it and didn't go fetch it." },
    { id = "g_troll", when = { race = "Troll" }, text = "A Darkspear at my rack! Good, mon, now I can talk spears with someone who won't ask why it not be an axe." },
  },
  notice = {
    { id = "n_hunter", cat = "class", when = { class = { "HUNTER", "ROGUE" } },
      text = "Ya got a thrower's wrist, mon, I can see it from here. Come closer and I'll show you something with good balance." },
  },
  start = "hello",
  nodes = {
    x4_spin = {
      lines = {
        { id = "x4_spin_1", text = "Ha! It be all in de balance, mon, and in not caring too much if you lose a finger. On de islands de young hunters spun axes at de fire to show off for de girls, and de ones who kept all ten fingers usually got the girl." },
      },
      choices = {
        { text = "Did you keep all ten?", next = "x4_spin2" },
        { text = "That's a strange way to court.", next = "x4_spin2" },
        { text = "I'll keep my fingers, thanks. Something else.", next = "BACK" },
      },
    },
    x4_spin2 = {
      lines = {
        { id = "x4_spin2_1", text = "Nine and a half, mon, and I still got no wife, so you see how dat worked out. Shoma says it be a fool's trick, but he tried it once behind de shop and I heard him swearin' for a good while after." },
      },
      choices = {
        { text = "I'm a troll too, and I can spin one better.", when = { race = "Troll" }, next = "BACK", reply = "Den come back and show me, cousin, and we'll see who keeps more fingers.", fx = { affinity = 1 } },
        { text = "Shoma swearing? I'd pay to see that.", next = "BACK", reply = "It be worth more dan anything on dis rack, mon, I promise ya." },
        { text = "A fool's trick, but a fine one.", next = "BACK", reply = "Most good tricks be foolish, mon. Dat's what makes dem good." },
      },
    },
    x4_isles = {
      lines = {
        { id = "x4_isles_1", text = "Dat be de plan, mon. Zalazane still sits on de isles with his hexed trolls, and Vol'jin waits at Sen'jin Village gathering strength, and every Darkspear in dis city sends coin home to help." },
      },
      choices = {
        { text = "Do you send coin home too?", next = "x4_isles2" },
        { text = "Won't the Horde help you take them back?", next = "x4_isles2" },
        { text = "Let's leave the isles for now. Something else.", next = "BACK" },
      },
    },
    x4_isles2 = {
      lines = {
        { id = "x4_isles2_1", text = "Every month, mon, a share of every axe I sell. De Horde got bigger troubles, and Vol'jin be too proud to ask, so it be de Darkspear's fight for now. Should de Warchief send grunts to help, you think?" },
      },
      choices = {
        { text = "Yes. Thrall owes the Darkspear for the islands.", next = "BACK", reply = "Dat's what my uncle said. Den again, my uncle said a lot of things.", fx = { align = { honor = 1 } } },
        { text = "No. The Darkspear should win back their own home.", next = "BACK", reply = "Vol'jin would agree wit' you, mon, and so would every proud troll on dis rack.", fx = { align = { honor = -1 } } },
        { text = "That's for the Warchief and Vol'jin.", next = "BACK" },
      },
    },
    w2target = {
      lines = {
        { id = "w2tg_troll", when = { race = "Troll" }, text = "You know already, cousin, it be a murloc face painted on a post. I painted dis one behind de shop with Zalazane's hat on it, an' every axe dat lands in his eye be a little prayer for de Echo Isles." },
        { id = "w2tg_default", text = "A post behind de shop, mon, wit' a murloc face painted on it. Every Darkspear throws at murlocs first, 'cause dey come up out of de surf at Sen'jin every night like dey own de beach." },
      },
      choices = {
        { text = "Does Shoma mind the noise?", next = "w2target2" },
        { text = "I'd like to try a throw myself.", next = "BACK", reply = "Step up to de line, mon, an' mind de handle. Shoma already used up de funny miss." },
        { text = "I have another question for you, Zendo'jian.", next = "BACK" },
      },
    },
    w2target2 = {
      lines = { { id = "w2tg2_default", text = "Shoma mind everything, mon, but he come out an' watch when he think I don't see him. Last week he threw one himself an' hit de post with de handle, an' I never laughed so hard in my whole life." } },
      choices = { { text = "Don't tell him I heard that.", next = "BACK" }, { text = "Let me ask you about something else.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I be Zendo'jian, of the Darkspear. The orcs make a fine axe, I give them dat, but they think a weapon has to stay in your hand, and a troll knows better." },
      },
      again = {
        { id = "h_again", text = "Got all day, mon, and so does de rack." },
        { id = "h_again2", text = "Another one, {class}? I got answers all day, ya." },
      },
      choices = {
        { text = "Why throw a perfectly good weapon away?", next = "throw" },
        { text = "What's it like selling beside Shoma?", next = "shoma" },
        { text = "Orcs seem to prefer their axes.", next = "orcs" },
        { text = "Teach me something about throwing.", next = "lesson", when = { class = { "HUNTER", "ROGUE", "WARRIOR" } } },
        { text = "What made you leave the Echo Isles?", next = "y_left" },
        { text = "What worries a Darkspear in this city?", next = "y_worry" },
        { text = "What happened to your uncle with nine axes?", next = "y_uncle" },
        { text = "What do you practise throwing at?", next = "w2target" },
        { text = "Show me how you spin that axe on one finger.", next = "x4_spin" },
        { text = "Will the Darkspear ever take back the Echo Isles?", next = "x4_isles" },
        { text = "Stay sharp, Zendo'jian.", next = "END" },
      },
    },
    throw = {
      lines = { { id = "th_default", text = "Good weapon? Ha! On de islands we hunted raptors with spears, mon, and nobody wanted to be close enough to use a sword on a raptor. De one ya throw it at stops walking toward you, and that's worth an axe any day." } },
      choices = {
        { text = "And if you miss?", next = "miss" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    miss = {
      lines = { { id = "ms_default", text = "Then ya carry a second one, and a third, and ya learn to run backwards. My old uncle carried nine, and he swore the ninth was only for luck." } },
      choices = { { text = "A patient hunter. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    shoma = {
      lines = { { id = "so_default", text = "He be serious as a gravestone, dat one. He told me once that I know spears better than any orc, and then he looked like it hurt him, so I remind him of it every few days to keep him humble." } },
      choices = { { text = "He did mention that. Something else.", next = "BACK" } },
    },
    orcs = {
      lines = {
        { id = "or_orc", when = { race = "Orc" }, text = "Ya do, and no offence meant, you swing them well. I just like to watch an orc's face the first time a little troll knife goes past his ear and into the post." },
        { id = "or_default", text = "Always, and they swing them well, I'm not saying otherwise. But I've sold more throwing axes to orcs dis year than last, so somebody in this valley is learning from the Darkspear." },
      },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    lesson = {
      lines = { { id = "ls_default", text = "Don't throw with your arm, throw with your hip, and let go a breath sooner than feels right. Go and ask Hanashi about it too, because he teach it proper and I only be showin' off." } },
      choices = { { text = "Hip, not arm. Something else.", next = "BACK" } },
    },
    y_left = {
      lines = {
        { id = "y_left_d", text = "Zalazane, mon. When he started bindin' our people with his voodoo, my uncle told me to go to Orgrimmar and make coin, and not to come back till de isles be ours again." },
        { id = "y_left_tr", when = { race = "Troll" }, text = "Same as plenty of us, mon. Zalazane started bindin' minds, and my uncle sent me to Orgrimmar. You know de story. We all be waitin' to go home." },
      },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    y_worry = {
      lines = { { id = "y_worry_d", text = "Dat some orcs still look at a troll like a pet, mon. Shoma don't, but some of dem in de Drag do. One spat at my rack last week. Should I have fought him?" } },
      choices = {
        { text = "Yes. Respect must be defended.", next = "BACK", reply = "Ha! You got a troll's blood in you, mon.", fx = { align = { honor = 1 } } },
        { text = "No. Let it go. Keep the peace.", next = "BACK", reply = "Ya, dat be what Shoma said too.", fx = { align = { honor = -1 } } },
      },
    },
    y_uncle = {
      lines = { { id = "y_uncle_d", text = "My uncle carried nine axes and threw dem all in one fight against de murlocs. He died fetchin' de ninth one, mon. De family say he would have laughed about it." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "Darkspear, from the Echo Isles, and I hunted before I sold. Now I sell to the hunters and tell dem they be doin' it wrong." } },
    echo_isles = { { id = "y_tp_ei", text = "De Echo Isles be home, mon. Zalazane be sittin' on it like a fat crab." } },
    shoma = { { id = "y_tp_shoma", text = "Shoma be a good orc. Serious as stone, but good." } },
    _none = { { id = "tp_none", text = "Don't know dat one, mon. If it can't be thrown or stabbed with, it's not my business." } },
  },
}
