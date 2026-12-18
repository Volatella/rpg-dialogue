-- Camp Mojache, more folk: Krueg Skullsplitter (Belgrom's Grimtotem bounty), Sage Korolusk (Elven Legends)
-- and Shyn (wind rider master). Voice: bibles/mojache_folk.md
local P = RPGDialogueAPI:Pack("rpgd.feralas")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Krueg Skullsplitter
---------------------------------------------------------------------------
P:NPC {
  key = "krueg", id = TODO_NPC("Krueg Skullsplitter"), name = "Krueg Skullsplitter",
  bible = "bibles/mojache_folk.md", role = "soldier", tier = "quest",
  communities = { "mojache" }, temper = { "fierce", "blunt" }, values = { "orders", "strength" },
  notices = { "race", "class", "kills" },

  impression = {
    first = "He wants Grimtotem horns in piles, and thinks the reason obvious.",
    third = "{name} met Krueg Skullsplitter, an orc at Camp Mojache collecting Belgrom Rockmaul's bounty on the Grimtotem.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back for more, and you still fight like an orc should. Good; I like a grunt who brings me horns." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Speak fast, and if you have no horns for me, don't speak at all." },
    { id = "g_hello", text = "Speak up, and speak fast. I have horns to count." },
    { id = "g_active", when = { questActive = TODO_QUEST("A Grim Discovery") }, text = "Bring me twenty Grimtotem horns, and don't bring me calves' nubs. I'll know." },
    { id = "g_done", when = { questDone = TODO_QUEST("A Grim Discovery") }, text = "Belgrom has your horns, and the Grimtotem have fewer heads. A good trade." },
  },

  notice = {
    { id = "n_kills", cat = "kills", when = { killed = { name = "Grimtotem", min = 25 } },
      text = "You've been at the Grimtotem already. Good; they don't scare you, and they should scare you a little." },
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "A tauren, hunting tauren. I don't envy you that, but Cairne himself has no love for the Grimtotem." },
  },

  start = "hello",
  nodes = {
    x8_fight = {
      lines = {
        { id = "x8_fight_1", text = "Like tauren who've decided to stop being gentle, which is worse than it sounds. They hit hard and slow, and they don't stop when they should, and their shaman call the earth up under your feet while the braves come at your front." },
        { id = "x8_fight_2", when = { class = "WARRIOR" }, text = "Like tauren who've stopped being gentle, warrior, which you'll feel the first time one hits your shield. They strike hard and slow and don't stop when they should, and their shaman call the earth up under your feet while you're busy." },
      },
      choices = {
        { text = "How do you beat them?", next = "x8_fight2" },
        { text = "Strength and earth together. That's a hard pairing.", next = "x8_fight2" },
        { text = "I'll learn on my own. Ask you something else.", next = "BACK" },
      },
    },
    x8_fight2 = {
      lines = {
        { id = "x8_fight2_1", text = "Kill the shaman first, always, and then the braves are only big. A tauren who has to come to you is slow, and a slow enemy is a dead one, so make them come. Don't stand still where the ground starts to shake." },
      },
      choices = {
        { text = "Shaman first. I'll remember.", next = "BACK" },
      },
    },
    x8_sleep = {
      lines = {
        { id = "x8_sleep_1", text = "Easier than they do among me, I think. The tauren here are polite, and they share their fire, but they look at the horns in my sack and then at their own, and I can't blame them for wondering where the line is." },
        { id = "x8_sleep_2", when = { race = "Tauren" }, text = "Easier than your people do with me here, and you can tell me if I'm wrong. They look at the horns in my sack and then touch their own, and I can't blame them for wondering where the line is." },
      },
      choices = {
        { text = "Where is the line, Krueg?", next = "x8_sleep2" },
        { text = "They have reason to wonder.", next = "x8_sleep2" },
      },
    },
    x8_sleep2 = {
      lines = {
        { id = "x8_sleep2_1", text = "The line is the Grimtotem, and only the Grimtotem, and I've told Hadoken that to his face. I hunt traitors, not tauren, and the day I forget the difference is the day Belgrom should send someone to hunt me." },
      },
      choices = {
        { text = "That's a fair line, if you keep it.", next = "BACK", reply = "I'll keep it. A grunt without a line is just an axe." },
      },
    },

    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Krueg Skullsplitter, sent from Orgrimmar by Belgrom Rockmaul. My orders were to watch Feralas and report, until somebody found tauren in the hills who weren't any friend of ours." },
        { id = "h_before", when = { questBefore = TODO_QUEST("A Grim Discovery") },
          text = "You came across tauren out in the hills? From the look of them, they're Grimtotem. Belgrom has an interest in their kind, and a bounty on them, so go back and bring me their horns, piles of them if you can." },
        { id = "h_active", when = { questActive = TODO_QUEST("A Grim Discovery") },
          text = "The Grimtotem are not to be trifled with or underestimated, {class}. Go in hard and come back with twenty horns, and let the rivers of Feralas carry the rest away." },
        { id = "h_recent", tags = { "news" }, when = { questRecent = { TODO_QUEST("A Grim Discovery"), days = 3 } },
          text = "That's a heavy sack. I'll send it to Orgrimmar with your name on it, and Belgrom can count them himself." },
        { id = "h_tauren", when = { race = "Tauren" },
          text = "I'll say this once, tauren: I've nothing against your people, only against the ones who'd see the Horde fall. If that sticks in your throat, take it up with the Grimtotem." },
        { id = "h_dd_ogres", tags = { "news" }, when = { questDone = TODO_QUEST("The Ogres of Feralas") }, text = "Rok Orhan says you broke the Gordunni outpost for her. Ogres are fine work, but don't forget there are tauren in those hills who need killing more." },
      },
      again = {
        { id = "h_again", text = "Out with it, {class}; I've horns to count and a report for Belgrom that won't write itself." },
        { id = "h_again2", text = "More questions? Fine, but make them good ones; I've a camp to guard." },
      },
      choices = {
        { text = "What's between Belgrom and the Grimtotem?", next = "belgrom" },
        { text = "Who are the Grimtotem?", next = "grimtotem" },
        { text = "Horns? Not heads or ears?", next = "horns" },
        { text = "How do the tauren here feel about this?", next = "camp" },
        { text = "Give me the bounty.", next = "BUSINESS" },
        { text = "Rok Orhan has me fighting ogres. Is that a problem?", next = "dd_ogres", when = { questDone = TODO_QUEST("The Ogres of Feralas") } },
        { text = "How did you come to serve Belgrom?", next = "w7_belgrom" },
        { text = "How do the Grimtotem fight?", next = "x8_fight" },
        { text = "Do you sleep easy among the tauren of Mojache?", next = "x8_sleep" },
        { text = "I'll go.", next = "END" },
      },
    },
    w7_belgrom = {
      lines = {
        { id = "w7_belgrom_l1", text = "He found me in the camps, a grunt with nothing left but my fists, and when Thrall broke us out, Belgrom said he needed orcs who could follow an order without arguing. I've followed his ever since." },
      },
      choices = {
        { text = "Do you ever argue?", next = "w7_belgrom2" },
        { text = "Following blindly is dangerous.", next = "w7_belgrom3" },
        { text = "Let me ask you about something else, Krueg.", next = "BACK" },
      },
    },
    w7_belgrom2 = {
      lines = {
        { id = "w7_belgrom2_l1", text = "Once, about sending me here instead of back to the Barrens. He let me speak, then sent me anyway, and he was right, because here I am with a sack of Grimtotem horns and a story for the Warchief." },
        { id = "w7_belgrom2_l2", when = { race = "Orc" }, text = "Once, and you know how that goes with an old warrior like Belgrom. He let me say my piece, then sent me anyway. Lok'tar, I respect him more for it; a leader who changes his orders for every grunt's grumble isn't a leader." },
      },
      choices = {
        { text = "He sounds like a good commander.", next = "BACK", reply = "He is. Hard, but good. Like a decent axe." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    w7_belgrom3 = {
      lines = {
        { id = "w7_belgrom3_l1", text = "Not blindly. I watch. But a Horde where every grunt argues every order is a Horde that loses, and I saw enough losing in the camps." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    dd_ogres = {
      lines = {
        { id = "dd_ogres_1", text = "No, and Rok Orhan is right to want them gone, because Belgrom sent us both. But an ogre is a beast who wants your food, and a Grimtotem is a traitor who smiles at you in Thunder Bluff and stabs you in Stonetalon, and I know which one I'd rather see dead." },
      },
      choices = {
        { text = "A traitor is worse than a beast. You're right.", next = "BACK", reply = "Good, then bring me horns as well as ogre ears, and we'll both be pleased.", fx = { align = { honor = 1 } } },
        { text = "Dead is dead. I'll kill whoever pays best.", next = "BACK", reply = "Hah! A mercenary's answer, but an honest one, and Belgrom's coin spends the same either way.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else, Krueg.", next = "BACK" },
      },
    },

    belgrom = {
      lines = { { id = "be_default", text = "He's never told me, and I've never asked twice. Belgrom has his reasons and his temper, and only a fool goes poking at either one." } },
      choices = {
        { text = "You must have a guess.", next = "belgrom_guess" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    belgrom_guess = {
      lines = { { id = "bg_default", text = "My guess is the Grimtotem spit on the Warchief's name once too often, and Belgrom took it personally. He takes most things personally; it's how he got where he is." } },
      choices = {
        { text = "That's a dangerous trait in a leader.", next = "belgrom_stance" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    belgrom_stance = {
      big = true,
      lines = { { id = "bs_default", text = "Maybe, but I'm a grunt, not a counsellor. Belgrom says hunt, so I hunt, and if he's wrong, the Warchief can tell him so." } },
      choices = {
        { text = "A soldier follows orders. That's how the Horde holds together.", next = "BACK", reply = "That's right, and that's why the Horde still stands, while the Alliance argues about every order they're given.", fx = { align = { order = 1 } } },
        { text = "A soldier should know why he kills.", next = "BACK", reply = "I know why. The Grimtotem killed our people, and that's reason enough for any grunt who's buried a friend.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    grimtotem = {
      lines = { { id = "gr_default", text = "A tauren tribe that never joined Cairne's people and never wanted the Horde. They think the land belongs to them alone, and they put spears in anyone who disagrees, orc or tauren." } },
      choices = {
        { text = "Where are they in Feralas?", next = "grimtotem_where" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    grimtotem_where = {
      lines = { { id = "gw_default", text = "Up in the north of the hills, in a compound of their own, caging beasts and chanting at the sky. You'll smell the smoke before you see them." } },
      choices = {
        { text = "I'll find them.", next = "BACK", fx = { trait = { brave = 1 }, learn = { "grimtotem" } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    horns = {
      lines = { { id = "ho_default", text = "Try faking a horn sometime. A tauren doesn't give his up while he's breathing. One horn, one Grimtotem. That's arithmetic even a grunt can do." } },
      choices = {
        { text = "That's grim, Krueg.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    camp = {
      lines = { { id = "ca_default", text = "They don't love it, and Hadoken Swiftstrider looks at my sacks like I've filled them with his cousins. But the Grimtotem have raided these braves too, and nobody here is sorry to see them fewer." } },
      choices = {
        { text = "Be gentle with the tauren here.", next = "BACK", fx = { affinity = -1, trait = { kind = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "The Grimtotem, the bounty, and my orders. That's all I need." } },
    background = { { id = "tp_bg", text = "Grunt of Orgrimmar, sent west by Belgrom Rockmaul to break Grimtotem horns. That's the whole story, and I like it that way.", next = "belgrom" } },
    grimtotem = { { id = "tp_grim", text = "The Grimtotem are traitors to their own kind, so bring me their horns." } },
    _none = { { id = "tp_none", text = "I don't know and I don't care, so bring me horns or bring me nothing." } },
  },
}

---------------------------------------------------------------------------
-- Sage Korolusk
---------------------------------------------------------------------------
P:NPC {
  key = "korolusk", id = TODO_NPC("Sage Korolusk"), name = "Sage Korolusk",
  bible = "bibles/mojache_folk.md", role = "scholar", tier = "quest",
  communities = { "mojache" }, temper = { "mild", "obsessive" }, values = { "lore", "patience" },
  notices = { "race", "class" },

  impression = {
    first = "He speaks of a lost elf like an old friend he mislaid.",
    third = "{name} met Sage Korolusk at Camp Mojache, who has followed the trail of the elven master Telmius Dreamseeker all the way to Dire Maul.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, you've come back! Mind the scrolls, and sit, because I've a great deal more to tell you about Eldre'Thalas." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. I'm rather in the middle of something, I'm afraid, so please don't knock over any of the piles." },
    { id = "g_hello", text = "Ah, a visitor! Mind the scrolls; that pile is Quel'Thalas, and that one is the Burning Steppes." },
    { id = "g_active", when = { questActive = TODO_QUEST("Elven Legends") }, text = "Any sign of Telmius in the halls? Even a footprint would do." },
    { id = "g_done", when = { questDone = TODO_QUEST("Elven Legends") }, text = "So the trail ends in Eldre'Thalas. I have been writing for days, and I may never stop." },
  },

  notice = {
    { id = "n_mage", cat = "class", when = { class = "MAGE" },
      text = "Ah, a student of the arcane, so you'll understand why an elven master's lost artifacts would be worth chasing across the sea." },
    { id = "n_b1", cat = "race", when = { race = "NightElf" },
      text = "A kaldorei, here! Forgive an old tauren's eagerness, but your people remember the Highborne, and I have ten thousand questions." },
    { id = "n_b2", cat = "class", when = { class = "DRUID" },
      text = "A druid of the herd will understand patience. I have followed one set of footprints for more winters than some braves have lived." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I am Sage Korolusk. For years I have followed the trail of an elven master named Telmius Dreamseeker, who fled the ruin of his homeland with ancient artifacts in his keeping, and the trail has led me here." },
        { id = "h_before", when = { questBefore = TODO_QUEST("Elven Legends") },
          text = "We followed him from the ruins of Quel'Thalas, through the Burning Steppes and across the sea to Feralas. I believe he sought sanctuary in Eldre'Thalas, which you call Dire Maul. Find him, alive or dead, for the knowledge he carried must not be lost." },
        { id = "h_active", when = { questActive = TODO_QUEST("Elven Legends") },
          text = "Search the halls of Dire Maul, {name}. If he died there, there will be something left of him, and if he lives, he will be very old and, I hope, very talkative." },
        { id = "h_recent", tags = { "news" }, when = { questRecent = { TODO_QUEST("Elven Legends"), days = 3 } },
          text = "Bones, and nothing more. Well, I suppose a journey this long was never going to end with tea. Thank you for looking, {name}, and for coming back to tell me." },
      },
      again = {
        { id = "h_again", text = "I have more answers than this camp has ears for." },
        { id = "h_again2", text = "More, more! I am only getting started." },
        { id = "h_again_b1", text = "There is more, I hope? My scrolls never ask me anything." },
      },
      choices = {
        { text = "What made you follow one elf so far?", next = "why" },
        { text = "What is Eldre'Thalas?", next = "eldre" },
        { text = "Did you travel alone?", next = "companion" },
        { text = "What do you hope to learn?", next = "learn" },
        { text = "I'll search Dire Maul for him.", next = "BUSINESS", when = { ["not"] = { questDone = TODO_QUEST("Elven Legends") } } },
        { text = "These scrolls came a long way with you.", next = "scrolls" },
        { text = "What sort of artifacts did Telmius carry?", next = "artifacts", when = { class = { "MAGE", "WARLOCK", "PRIEST" } } },
        { text = "What does the camp make of your search?", next = "camp", when = { race = "Tauren" } },
        { text = "Farewell, Sage.", next = "END" },
      },
    },

    why = {
      lines = { { id = "wh_default", text = "The artifacts he carried are older than my people's memory of the Earth Mother, and an old tauren would like to understand the world a little better before he joins her. Also, I am stubborn. My students call it patience, to my face." } },
      choices = {
        { text = "And what do they call it behind your back?", next = "why_back" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    why_back = {
      lines = { { id = "wb_default", text = "Something about an old kodo who won't stop walking. They are not wrong, though I prefer to think of it as a long pilgrimage." } },
      choices = {
        { text = "A good pilgrimage, then.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    eldre = {
      lines = { { id = "el_default", text = "A great elven city, older than any city now standing, broken in the war that shattered the world. The ogres squat in its courtyards, and older things haunt its halls, and somewhere in there my elf went to ground." } },
      choices = {
        { text = "Who built it?", next = "eldre_built" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    eldre_built = {
      lines = { { id = "eb_default", text = "The Highborne, the elves of the old queen's court, who loved magic more than their own people. Those who survived their own folly went east, and Telmius's ancestors among them, I believe." } },
      choices = {
        { text = "Fascinating.", next = "BACK", fx = { trait = { curious = 1 }, learn = { "highborne" } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    companion = {
      lines = { { id = "co_default", text = "For a time I travelled with a night elf scholar called Runethorn, who was hunting the same elf for her own reasons. We parted at the sea, politely, each sure the other would get there second." } },
      choices = {
        { text = "Who got there first?", next = "companion_race" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    companion_race = {
      big = true,
      lines = { { id = "cr_default", text = "That depends on who sends the faster adventurer, I suppose. I would gladly share what we find with Runethorn, but the Horde would rather I didn't, and the Horde feeds me." } },
      choices = {
        { text = "Knowledge belongs to everyone. Share it.", next = "BACK", reply = "That is my own heart speaking, and I am glad to hear it from you, though I must still answer to the Horde.", fx = { align = { order = -1 } } },
        { text = "Keep it for the Horde. That's your duty.", next = "BACK", reply = "You are right, and I will keep it, though the scholar in me will grieve every page I do not share.", fx = { align = { order = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    learn = {
      lines = { { id = "le_default", text = "How the elves bent magic to their will, and what it cost them. A people who understand that cost may avoid paying it twice, and the Horde has paid it once already." } },
      choices = {
        { text = "A wise reason.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    scrolls = {
      lines = {
        { id = "b_scrolls_default", text = "Every one of them, on my own back and on one long-suffering kodo. That pile I copied in the ruins of Quel'Thalas with ash still on the stones, and those I bought dearly from a goblin in the Burning Steppes." },
      },
      choices = {
        { text = "What did the goblin know of elves?", next = "scrolls_goblin" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    scrolls_goblin = {
      lines = {
        { id = "b_scrolls_goblin_default", text = "Nothing whatever, which is why he sold them so cheaply, if a tauren may call that price cheap. He had taken them from a camp he found abandoned, and I believe it was one of Telmius's own." },
      },
      choices = {
        { text = "So you were close behind him even then.", next = "scrolls_close" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    scrolls_close = {
      lines = {
        { id = "b_scrolls_close_default", text = "Close in miles, and years behind in time, which is the sorrow of all scholarship. The ashes of his fire were cold long before I was born, and still I knelt and felt them." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    artifacts = {
      lines = {
        { id = "b_artifacts_default", text = "Relics of the Highborne, I believe, carried east across the sea in the first exile and kept by his line ever after. I do not know what they do, and I would be a poor scholar if I pretended otherwise." },
      },
      choices = {
        { text = "Things like that are dangerous in the wrong hands.", next = "artifacts_danger" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    artifacts_danger = {
      lines = {
        { id = "b_artifacts_danger_default", text = "In anyone's hands, and I have thought on it often by this fire. I do not wish to wield them, only to read what is written on them, though I know that every fool who was ever burned by magic said the same." },
      },
      choices = {
        { text = "Then read them carefully, Sage.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    camp = {
      lines = {
        { id = "b_camp_default", text = "Rok Orhan thinks I am a waste of a tent, and says so. Witch Doctor Uzer'i is kinder, because he chases strange things himself, and Loorana sends bread whether I remember to eat it or not." },
      },
      choices = {
        { text = "A camp needs its thinkers too.", next = "BACK" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "I know elves, ruins, the old roads of the world, and one particular elf who refuses to be found." } },
    background = { { id = "tp_bg", text = "A sage of the tauren, too old to stop walking.", next = "why" } },
    highborne = { { id = "tp_high", text = "The Highborne were brilliant, proud and ruinous. I study them the way a sailor studies storms." } },
    dire_maul = { { id = "tp_b_dire_maul", text = "The ogres call it Dire Maul, and they have no notion what they are sitting on. I would give my best scrolls for one quiet afternoon in its library." } },
    earth_mother = { { id = "tp_b_earth_mother", text = "She made the tauren patient, and I thank her for it daily. A hasty people could never have followed this trail to its end." } },
    _none = { { id = "tp_none", text = "Hm. I have no notes on that, which is rare enough that I'll write it down." } },
  },
}

---------------------------------------------------------------------------
-- Shyn
---------------------------------------------------------------------------
P:NPC {
  key = "shyn", id = TODO_NPC("Shyn"), name = "Shyn",
  title = "Wind Rider Master",
  bible = "bibles/mojache_folk.md", role = "flightmaster", tier = "service",
  communities = { "mojache" }, temper = { "bright", "brisk" }, values = { "sky", "speed" },
  notices = { "race" },

  impression = {
    first = "She finished saddling before she finished her sentence.",
    third = "{name} met Shyn, the wind rider master of Camp Mojache.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "The sky's wet and the riders are happy, and you're here! Where to, friend?" },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Riders are fed. Pay and fly." },
    { id = "g_hello", text = "The riders are fed and the sky is wet, which is how they like it. Where to?" },
    { id = "g_back", when = { metBefore = true }, text = "Oh, look who's here! They remember you; this one tried to nibble your hair last time." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I'm Shyn, and these are the riders of Camp Mojache. They'll carry you to Thunder Bluff, Freewind, or wherever else the Horde has a perch." },
        { id = "h_dd_fall", when = { deathCause = "falling" }, text = "You fell to your death somewhere, I can see it in how tightly you grip the saddle straps. My riders don't drop anyone who holds on, so hold on, and you'll never have that trouble from the sky." },
      },
      again = { { id = "h_again", text = "Anything else before you fly? Ask quick, this one's starting to shake her wings and you'll want to be standing back." } },
      choices = {
        { text = "The wind riders bind the Horde together.", next = "BACK", reply = "They do. Without them, the camps would be very lonely.", fx = { align = { order = 1 } } },
        { text = "Wind riders are just beasts to carry cargo.", next = "BACK", reply = "Tell them that, and see how far they carry you.", fx = { align = { order = -1 } } },
        { text = "I need a flight.", next = "BUSINESS" },
        { text = "Is flying over Feralas dangerous?", next = "danger" },
        { text = "Do the riders like the rain?", next = "rain" },
        { text = "Where do your riders fly?", next = "routes" },
        { text = "How did you become a wind rider master?", next = "how" },
        { text = "Do you miss Mulgore?", next = "mulgore", when = { race = "Tauren" } },
        { text = "Your riders don't seem to like me.", next = "fk", when = { race = "Scourge" } },
        { text = "Could a hunter tame a wind rider?", next = "hunter", when = { class = "HUNTER" } },
        { text = "What do you name your riders?", next = "w7_names" },
        { text = "Farewell, Shyn.", next = "END" },
      },
    },
    w7_names = {
      lines = {
        { id = "w7_names_l1", text = "After the weather, mostly, since it rains so much here. That's Drizzle, and that's Downpour, and that grumpy one at the end is Mist, because she's never where you think she is." },
      },
      choices = {
        { text = "Which is your favourite?", next = "w7_names2" },
        { text = "Riders don't need names.", next = "w7_names3" },
        { text = "I had something else on my mind, Shyn.", next = "BACK" },
      },
    },
    w7_names2 = {
      lines = {
        { id = "w7_names2_l1", text = "Drizzle, though don't tell the others. She's the slowest flier I have, but she's never once dropped a passenger, and she brings me fish from Wildwind Lake as a present." },
        { id = "w7_names2_l2", when = { race = "Tauren" }, text = "Drizzle, and you'll understand why: she's slow and steady as a good kodo. My mother would have called her a herd-heart. She brings me fish from the lake, which no rider in Mulgore ever did." },
      },
      choices = {
        { text = "She sounds lovely.", next = "BACK", reply = "She is, though she smells of fish most days." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w7_names3 = {
      lines = {
        { id = "w7_names3_l1", text = "Everything that carries you deserves a name. You'd want one too, if you spent your life flying strangers over the Gordunni." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    danger = {
      lines = { { id = "da_default", text = "The Sentinels' hippogryphs sometimes come too close over the coast, and the riders want to fight them. I don't let them, but it takes a firm hand on the reins." } },
      choices = {
        { text = "Wind riders could fight, surely?", next = "danger_stance" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    danger_stance = {
      big = true,
      lines = { { id = "ds_default", text = "A wind rider is for carrying, not for killing, and a rider that fights carries no one home. Some of the braves say I'm too soft, and that the elves should learn to keep their beasts away from ours." } },
      choices = {
        { text = "You're right. Keep the peace in the sky.", next = "BACK", reply = "Wise words, friend. I have flown these clouds for twenty summers, and the riders who go looking for fights are the ones I end up singing for.", fx = { align = { light = 1 } } },
        { text = "The braves are right. Teach the elves a lesson.", next = "BACK", reply = "Perhaps they are, but it is my wind riders who would bleed for the lesson, and I will not give it.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    rain = {
      lines = { { id = "ra_default", text = "They love it! Mulgore's riders get dusty and cross, but these ones are always clean and always hungry. I've had to stop them diving into Wildwind Lake after fish." } },
      choices = {
        { text = "That sounds like fun.", next = "BACK", fx = { affinity = 1 } },
        { text = "Wind riders eat fish?", next = "rain_fish" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    rain_fish = {
      lines = { { id = "rf_default", text = "They eat anything that doesn't fly faster than they do, and in Wildwind Lake that's most things. I've pulled one out of the water by its tail with a whole fish in its mouth, very proud of itself and soaked to the bone." } },
      choices = {
        { text = "How do you dry off a wet wind rider?", next = "rain_care" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    rain_care = {
      lines = { { id = "rc_default", text = "You don't, you stand well back while it shakes and then you laugh, because there's nothing else to do. After that you check its wings for rot, because the Feralas damp gets into everything, feathers and saddles alike." } },
      choices = {
        { text = "I had something else on my mind, Shyn.", next = "BACK" },
        { text = "Farewell, Shyn.", next = "END" },
      },
    },
    routes = {
      lines = { { id = "ro_default", text = "North to Thunder Bluff, east over the canyons to Freewind, and onward from there to most of the Horde's perches. The flight over the Thousand Needles is the prettiest in Kalimdor, and I'll argue with anyone who says otherwise." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    how = {
      lines = { { id = "ho_default", text = "I climbed the tower in Thunder Bluff as a calf and wouldn't come down until Tal let me feed one. He let me feed one every day for six years, and then he handed me the reins and told me to go somewhere wetter." } },
      choices = {
        { text = "Tal taught you, then?", next = "how_tal" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    how_tal = {
      lines = { { id = "ht_default", text = "Tal taught half the wind rider masters in Kalimdor, though he'd tell you the riders taught us and he only watched. When I came to Feralas he sent the first three riders himself, and they're still the best in the roost." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    mulgore = {
      lines = { { id = "mu_default", text = "Only the open sky, because here the trees grow so tall it's like flying inside a lodge. But Mulgore never smelled like this after the rain, and I wouldn't trade it back." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    fk = {
      lines = { { id = "fk_default", text = "It's the smell, friend, no offence meant, and they'll have forgotten it by the time you land. Hold on tighter than you think you need to, because a nervous rider likes to roll once or twice to see whether you fall off." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    hunter = {
      lines = { { id = "hu_default", text = "Hunters ask me that every week, and the answer is still no! A wind rider carries the whole Horde, not one hunter, and it would pine if it could only fly for one of you." } },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "I know the winds of Feralas and every perch between here and Thunder Bluff." } },
    sentinels = { { id = "tp_se", text = "Their hippogryphs keep to the coast and we keep inland, and that way everyone stays dry and alive." } },
    dire_maul = { { id = "tp_dm", text = "The riders won't fly low over those old elven ruins. They know something we don't, and I trust them." } },
    advice = { { id = "tp_ad", text = "Lean into the turns, not away from them. Your rider knows what she's doing, and she'll sulk if you fight her." } },
    _none = { { id = "tp_none", text = "I don't know. I'm usually in the air when people talk about things like that." } },
  },
}
