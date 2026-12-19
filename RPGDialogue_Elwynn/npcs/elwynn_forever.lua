-- Elwynn Forest folk who exist only in World of Warcraft: Forever: Blixie Fitzwink (Tower of Azora),
-- Josephine Carson (Goldshire hunters), Nordun Steadysight (Goldshire, guns and bows), Kelsey Fargo
-- (Echo Ridge Mine), Nancy Songflower and Riley Peltskinner (Northshire's junior trainers),
-- Tordrin Sternblade (Northshire hunters) and Ormin Pelford (below Eastvale).
-- Voices: bibles/elwynn_forever.md
local P = RPGDialogueAPI:Pack("rpgd.elwynn")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Blixie Fitzwink: gnome servant of Theocritus, robbed by gnolls on the road.
---------------------------------------------------------------------------
P:NPC {
  key = "blixie", id = TODO_NPC("Blixie Fitzwink"), name = "Blixie Fitzwink",
  bible = "bibles/elwynn_forever.md", role = "questgiver", tier = "quest",
  communities = {}, temper = { "anxious" }, values = { "loyal", "curious" },
  notices = { "class", "race" },
  impression = {
    first = "She fears her master's punishment more than she feared the gnolls.",
    third = "{name} met Blixie Fitzwink, a gnome servant of the Tower of Azora who lost her master's parcel to gnolls.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Oh, it's my rescuer! Every time you come by, I feel a little braver about the road, and the Master's been in a better mood too." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh. It's you. I'm still jumping at every rustle, and frankly, you're not doing much to calm my nerves, so please be quick." },
    { id = "g_default", text = "Oh! Oh, you're not a gnoll, thank goodness. Sorry, I'm still jumping at every rustle in the bushes." },
    { id = "g_back", when = { metBefore = true }, text = "Hello again! I'm still here, as you can see, and not yet turned into anything with feathers." },
    { id = "g_active", when = { questActive = TODO_QUEST("Stolen Enchanting Supplies") }, text = "Did you find the supplies? Please say you found at least some of them, because the Master counts everything twice." },
    { id = "g_done", when = { questDone = TODO_QUEST("Stolen Enchanting Supplies") }, text = "It's my rescuer! Every time the Master opens one of those jars I think of you and say a little thank you." },
  },

  notice = {
    { id = "n_mage", cat = "class", when = { class = "MAGE" },
      text = "Oh no, a mage! Please don't polymorph me, I've had a very long day and I've only just stopped feeling like a sheep from the last time." },
    { id = "n_gnome", cat = "race", when = { race = "Gnome" },
      text = "Another gnome, out here among all these trees! It's lovely to talk to someone at a sensible height for once." },
  },

  start = "hello",
  nodes = {
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true, when = { ["not"] = { questDone = TODO_QUEST("Stolen Enchanting Supplies") } }, text = "I'm Blixie Fitzwink, in service to Master Theocritus of the tower just up the hill. I'm usually inside sweeping up after his experiments, but today I'm out here having the worst afternoon of my life." },
        { id = "h_before", when = { questBefore = TODO_QUEST("Stolen Enchanting Supplies") },
          text = "The Master sent me down for a parcel of enchanting supplies, and on the way back a whole pack of gnolls jumped out at me. I dropped everything and ran, and I'm not proud of it, but I'm not a gnoll's supper either." },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("Stolen Enchanting Supplies") },
          text = "The gnolls dragged the supplies off to their camps around Stone Cairn Lake. Five pieces, all told, and the Master knows exactly how many there should be." },
        { id = "h_recent", tags = { "news" }, when = { questRecent = { TODO_QUEST("Stolen Enchanting Supplies"), days = 3 } },
          text = "I carried the parcel up to the top floor and the Master didn't even look up from his book, which is the nicest thing he's done all week. No mopping duty for Blixie!" },
        { id = "h_done", when = { questDone = TODO_QUEST("Stolen Enchanting Supplies") },
          text = "Everything's back on the shelves where it belongs, and I've started taking the long way round the lake, past the farms, where there are fewer bushes for gnolls to hide in." },
        { id = "h_gnome", when = { race = "Gnome" },
          text = "You'll understand better than anyone why a gnome takes work in a human wizard's tower. When your own city's full of poison and troggs, a damp tower in Elwynn feels like a palace." },
      },
      again = {
        { id = "h_again", text = "I'm in no hurry to go back up those stairs, I'll tell you that." },
        { id = "h_again2", text = "Talking takes my mind off the gnolls, so please, keep going!" },
      },
      choices = {
        { text = "What happened to your supplies?", next = "ambush" },
        { text = "What sort of work keeps you busy, Blixie?", next = "experiments" },
        { text = "What's it like, serving Theocritus?", next = "master" },
        { text = "Is it true there are gnomes working out here?", next = "gnomes" },
        { text = "I'll find your supplies.", next = "BUSINESS", when = { questBefore = TODO_QUEST("Stolen Enchanting Supplies") } },
        { text = "I've got your supplies here.", next = "BUSINESS", when = { questActive = TODO_QUEST("Stolen Enchanting Supplies") } },
        { text = "Mind the bushes, Blixie.", next = "END" },
      },
    },

    ambush = {
      lines = {
        { id = "am_default", text = "I was nearly home with the parcel tucked under my arm when they came out of the brush, four or five of them, snarling and waving clubs. I threw the whole thing in the air and ran the other way, and they were so busy squabbling over it that nobody chased me." },
      },
      choices = {
        { text = "Why would gnolls want enchanting supplies?", next = "ambush_why" },
        { text = "You did right to run.", next = "ambush_ran" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ambush_why = {
      lines = {
        { id = "aw_default", text = "They don't, I'm sure of it! They can't read a label and they'd eat the dust if you let them. They just grab anything that shines or rattles and carry it back to their camps, and some of those jars rattle beautifully." },
        { id = "aw_done", when = { questDone = TODO_QUEST("Stolen Enchanting Supplies") }, text = "They didn't, as it turned out; you found the jars thrown about their camps like toys. I hope one of them licked the arcane dust and spent the night hiccuping sparks." },
      },
      choices = {
        { text = "Gnolls are getting bolder all over Elwynn.", next = "gnolls" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    gnolls = {
      lines = {
        { id = "gn_default", text = "They are! The farmers say they used to keep to the hills, and now they're down by the lake and the road like they own it. With the soldiers off in Westfall and Redridge, there's nobody left to tell them otherwise." },
      },
      choices = {
        { text = "Stormwind should send soldiers back to guard its roads.", next = "BACK", reply = "Oh, I'd like that very much, and so would every farmer between here and the lake. Somebody ought to write to the King, though I suppose the King is ten years old and busy.", fx = { align = { order = 1 } } },
        { text = "Folk out here should arm themselves, not wait for Stormwind.", next = "BACK", reply = "Arm themselves with what, though? Pitchforks against gnolls is roughly forty percent better than nothing, by my count, but I wouldn't want to be the one holding the fork.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    ambush_ran = {
      lines = {
        { id = "ar_default", text = "I keep telling myself the same thing! A gnome against five gnolls isn't a battle, it's a snack. Still, I keep thinking a braver servant would have held on to the parcel." },
      },
      choices = {
        { text = "A braver servant would be dead. You're alive.", next = "BACK", reply = "Oh, what a kind way of putting it, and I'm going to write it down so I can read it to myself later. Alive is good, alive I can work with!", fx = { affinity = 2, align = { honor = -1 } } },
        { text = "You were trusted with it. You should have held on.", next = "BACK", reply = "I know, I know, and you needn't say it twice because I've said it to myself about a hundred times since. Master Theocritus will say it too, only louder and with sparks.", fx = { affinity = -1, align = { honor = 1 } } },
      },
    },

    experiments = {
      lines = {
        { id = "ex_default", text = "The Master's apprentices practise polymorphing each other, and then something goes wrong, and then there's a sheep in the library who used to be called Edmund. Cleaning up after the sheep is the Master's favourite punishment, and I am in trouble rather a lot." },
      },
      choices = {
        { text = "That's a cruel punishment.", next = "experiments_cruel" },
        { text = "Does it ever wear off wrong?", next = "experiments_wrong" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    experiments_cruel = {
      lines = {
        { id = "ec_default", text = "Oh, it's not cruel exactly, it's just very, very messy. Sheep can't hold their dinners in, and neither can frogs, and a pig once got into the flour store and there was no saving the flour." },
      },
      choices = {
        { text = "A master who'd punish you that way doesn't deserve you.", next = "BACK", reply = "Oh, he doesn't punish me, not on purpose, it's just that the mess has to go somewhere and I'm the one with the mop. Still, it's nice of you to take my side.", fx = { align = { order = -1 } } },
        { text = "Mistakes cost something. That's how the tower runs.", next = "BACK", reply = "That's exactly what Master Theocritus says, almost word for word, and he usually says it while I'm mopping. I suppose you'd fit right in at the tower.", fx = { align = { order = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    experiments_wrong = {
      lines = {
        { id = "ew_default", text = "Not that I've seen, though one fellow came back with a craving for clover that lasted a week. The Master says it's perfectly safe, and he says it in the voice he uses when he isn't really listening." },
        { id = "ew_mage", when = { class = "MAGE" }, text = "You'd know better than me, I suppose! Does it hurt, being the sheep? Edmund says it doesn't, but he also keeps sniffing at the hedges." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    master = {
      lines = {
        { id = "ms_default", text = "He's very clever and very busy, and he forgets we're there until something needs fetching or scrubbing. He watches something far off through his instruments, an old enemy of his, I think, but he doesn't talk to servants about it." },
      },
      choices = {
        { text = "What enemy is he watching?", next = "master_enemy" },
        { text = "Is he kind to you?", next = "master_kind" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    master_enemy = {
      lines = {
        { id = "me_default", text = "I only hear bits through the door, mind. There's a wizard out in Redridge who went bad, Morganth, and the Master says keeping an eye on him is his duty. I keep my eyes on the floor, which is safer." },
      },
      choices = {
        { text = "I might pay this Morganth a visit someday.", next = "BACK", fx = { learn = { "morganth" } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    master_kind = {
      lines = {
        { id = "mk_default", text = "Kind in his way, I suppose. He's never raised his voice, and he once gave me a whole afternoon off because I'd stopped a fire in the alchemy room. He just never asks where any of us came from, and I've stopped expecting him to." },
      },
      choices = {
        { text = "Then you should ask more of him.", next = "BACK" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    gnomes = {
      lines = {
        { id = "gs_default", text = "There's a few of us at the tower, all gnomes. After Gnomeregan, a lot of us went looking for work wherever there was a roof and a wage, and a wizard's tower is about as close to home as Elwynn gets.", fx = { learn = { "gnomeregan" } } },
        { id = "gs_gnome", when = { race = "Gnome" }, text = "You know how it was. Most of us ran to Ironforge, the rest scattered wherever the roads went, and I ended up here, sweeping a human's floors and missing the noise of real machines." },
      },
      choices = {
        { text = "Will you go back when Gnomeregan is retaken?", next = "gnomes_back" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    gnomes_back = {
      lines = {
        { id = "gb_default", text = "When, you say, and not if. I like that. I think I'd go back the very day they open the gates, even if it meant scrubbing the whole city clean with my own toothbrush." },
      },
      choices = {
        { text = "Gnomeregan will be yours again. I'm sure of it.", next = "BACK", reply = "Oh, you've got me all misty now, and gnomes don't do misty, we do steam. When the gates open, I'll save you a spot on the first tram down.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Some places are lost for good. Make your home here.", next = "BACK", reply = "That's kind of you to say, but a gnome without Gnomeregan is like a cog without a gear. I'll make do here, and I'll keep the toothbrush ready all the same.", fx = { align = { light = -1 } } },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "It was Gnomeregan first, then the road, then the tower, and I've been a servant here long enough to know which stairs creak." } },
    advice = { { id = "tp_ad", text = "If you ever carry anything for a wizard, hold on tighter than I did, and take the long way round the lake." } },
    _none = { { id = "tp_none", text = "Oh, I wouldn't know about that. Ask the Master, if you can get him to look up from his books, which you can't." } },
  },
}

---------------------------------------------------------------------------
-- Josephine Carson: Goldshire's hunter trainer, sharp with anyone who isn't a hunter.
---------------------------------------------------------------------------
P:NPC {
  key = "josephine_carson", id = TODO_NPC("Josephine Carson"), name = "Josephine Carson", title = "Hunter Trainer",
  bible = "bibles/elwynn_forever.md", role = "trainer", tier = "quest",
  communities = { "goldshire" }, temper = { "sharp" }, values = { "practical", "proud" },
  notices = { "pet", "class" },
  impression = {
    first = "She judges people by how they'd handle a bow, and says so.",
    third = "{name} met Josephine Carson, Goldshire's sharp-tongued hunter trainer.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, my favourite hunter's back! Come in, and let's see how well you've been drawing that bow since you left." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back at the range, are you? If you're here to learn, learn, and if you're here to waste my time, you know where the door is." },
    { id = "g_hunter", when = { class = "HUNTER" }, text = "Greetings, hunter. Come to learn, or come to show me what you've already learned?" },
    { id = "g_other", when = { ["not"] = { class = "HUNTER" } }, text = "Sorry, you don't look like you could fully draw a longbow, nor load a musket. I teach real hunters." },
    { id = "g_tame", when = { class = "HUNTER", questActive = TODO_QUEST("Taming the Beast") }, text = "Well? Did the beast take the rod, or did it take a piece of you?" },
    { id = "g_pet", when = { class = "HUNTER", pet = { type = "Beast" } }, text = "There's {pet}, and there's you. Let me see which of you is better fed." },
  },

  notice = {
    { id = "n_pet", cat = "pet", when = { pet = { type = "Beast" } },
      text = "Your {pet} looks healthy and sure of itself. That's your doing, and I'll say it once, so enjoy it." },
    { id = "n_dwarf", cat = "class", when = { class = "HUNTER", race = "Dwarf" },
      text = "A dwarf hunter. Your folk taught this kingdom's hunters to shoot straight, so there's little I can show you about a rifle." },
  },

  start = "hello",
  nodes = {
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true, text = "I'm Josephine Carson, and I teach hunters, which is to say people who can read a track, keep a beast's trust and hit what they aim at. If that's not you, I'm not sure what I can do for you." },
        { id = "h_hunter", when = { class = "HUNTER" },
          text = "Hunting in Elwynn's no small thing anymore, with wolves on every hillside and gnolls in the hills. I'll make sure you're ready for both, and for whatever's waiting past Goldshire." },
        { id = "h_tame_before", when = { class = "HUNTER", questBefore = TODO_QUEST("Taming the Beast") },
          text = "You're ready to take a beast of your own, I think, or near enough. There's a way to do it, and it starts with a rod and a long, quiet wait." },
        { id = "h_tame_active", tags = { "news" }, when = { class = "HUNTER", questActive = TODO_QUEST("Taming the Beast") },
          text = "Use the rod, hold your nerve, and don't let the creature see you're afraid of it. Once it settles, you'll feel it, and then send it off and come back to me." },
        { id = "h_training", tags = { "news" }, when = { class = "HUNTER", questDone = TODO_QUEST("Taming the Beast") },
          text = "You've tamed three beasts now, each harder than the last, and you're still in one piece. The next lesson is about keeping one, and that one's called Training the Beast." },
      },
      again = {
        { id = "h_again", text = "Be quick about it; I've a pupil coming at the hour." },
        { id = "h_again2", text = "Say it like you'd loose an arrow, then: once, and straight." },
      },
      choices = {
        { text = "What makes someone a real hunter?", next = "real" },
        { text = "Tell me about taming a beast.", next = "taming", when = { class = "HUNTER" } },
        { text = "You're hard on people who aren't hunters, aren't you?", next = "hard", when = { ["not"] = { class = "HUNTER" } } },
        { text = "What hunts in Elwynn these days?", next = "elwynn" },
        { text = "How did you come to teach in Goldshire?", next = "goldshire" },
        { text = "What do you think of my {pet}?", next = "pet", when = { class = "HUNTER", pet = { type = "Beast" } } },
        { text = "I'd like to train.", next = "BUSINESS", when = { class = "HUNTER" } },
        { text = "What comes after the taming, Josephine?", next = "hp", when = { class = "HUNTER", minLevel = 10 } },
        { text = "Folk in Goldshire think a human hunter is odd.", next = "hp_rare", when = { race = "Human", class = "HUNTER" } },
        { text = "My people have hunted with beasts for ages.", next = "hp_elf", when = { race = "NightElf" } },
        { text = "A dwarf taught me my first shot.", next = "hp_dwarf", when = { race = "Dwarf", class = "HUNTER" } },
        { text = "I'll leave you to it.", next = "END" },
      },
    },
    hp = {
      hub = true,
      lines = {
        { id = "hp_default", text = "The keeping, which is harder. You feed the beast, you mend it, you don't let it die for your mistakes, and over the seasons it decides you're worth staying with. Meanwhile you learn your aspects, your traps and, at thirty, how to drop and play dead, which you'll hate until the day it saves you." },
        { id = "hp_high", when = { minLevel = 40 }, text = "You're past most of what I teach, by the look of that mail. I'll answer what I can, but the road you're on now runs past Goldshire by a long way." },
      },
      again = { { id = "hp_again", text = "Quickly now, if there's more. My next pupil won't wait." } },
      choices = {
        { text = "How do I keep my beast from leaving?", next = "hp_loyal" },
        { text = "Which aspect should I use?", next = "hp_aspect" },
        { text = "When do I put on mail?", next = "hp_mail", when = { minLevel = 30 } },
        { text = "What's at the very end of the road?", next = "hp_end", when = { minLevel = 50 } },
        { text = "I'd like to talk about something else, Josephine.", next = "hello" },
      },
    },
    hp_loyal = {
      lines = { { id = "hpl_default", text = "Feed it what it likes, before it asks, and bring it back from the dead as rarely as you can manage. A beast's trust grows slowly and drains quickly, and if you let it go hungry too long it'll simply leave, and you'll deserve it." } },
      choices = {
        { text = "My beast's needs come before mine.", next = "BACK", reply = "Good. You'd be amazed how many say that and then eat the last of the meat themselves.", fx = { align = { light = 1 } } },
        { text = "It's a beast. It can learn to wait.", next = "BACK", reply = "Oh, it'll learn. Then it can learn to leave, and I won't tame you another.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hp_aspect = {
      lines = { { id = "hpa_default", text = "The Hawk when you're shooting, which is always, and the Monkey when something's on you and you can't get away. The Cheetah comes at twenty, and it's lovely on the road from here to Stormwind, but if you forget to drop it before a fight you'll be dazed and on your back in the dirt." } },
      choices = {
        { text = "I'll stay in the Hawk and hit hard.", next = "BACK", reply = "Most do, and most of them are fine, until they aren't.", fx = { align = { order = -1 } } },
        { text = "I'll switch as the fight changes.", next = "BACK", reply = "The harder habit and the better one, so practise it on wolves first.", fx = { align = { order = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hp_mail = {
      lines = { { id = "hpm_default", text = "At forty, and not a day sooner, for you can't wear it properly until then. You'll feel slow for a week and then you'll feel safe, and the gnolls in Redridge will learn that their spears don't go through any more." } },
      choices = {
        { text = "I'll be counting the days.", next = "BACK", reply = "So did I, and I still have the leather, for luck." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hp_end = {
      big = true,
      lines = { { id = "hpe_default", text = "The Beaststalker mail, if the stories are right, pulled off the dead in Scholomance and Stratholme and Blackrock Spire. And there's a bow, Rhok'delar, that an ancient in Felwood grows for a hunter who earns it, though nobody in Goldshire has ever seen it and I'd like to." } },
      choices = {
        { text = "Then I'll be the first in Goldshire to carry it.", next = "BACK", reply = "Bring it to the inn and let Farley see it, and I'll buy every round that night.", fx = { trait = { brave = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hp_rare = {
      lines = { { id = "hpr_default", text = "Let them think it. Humans have hunted Elwynn since there was an Elwynn, but always with a dog and a bow and a lord's permission, never with a beast at our side the way the dwarves and the elves do it. We're new to it, so we'll have to be better at it, which suits me fine." } },
      choices = {
        { text = "Then we'll prove them wrong.", next = "BACK", reply = "We will, one wolf at a time.", fx = { align = { honor = 1 } } },
        { text = "I don't care what they think.", next = "BACK", reply = "Good, for they'll go on thinking it until you come back with a bear.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hp_elf = {
      lines = { { id = "hpe2_default", text = "So I hear, and I'll admit I'm curious how a Kaldorei hunter sees our forest. Elwynn's tame next to yours, I expect, but the wolves have been bolder since the war took the woodsmen, and they've learned to fear nothing on two legs." } },
      choices = {
        { text = "Then I'll teach them to fear again.", next = "BACK", reply = "Gently, I hope. They're only hungry.", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hp_dwarf = {
      lines = { { id = "hpd_default", text = "Most of us learned from a dwarf one way or another; Tordrin up at Northshire's teaching half my pupils before they reach me. You'll have learned to shoot well and talk loudly, so I'll teach you to be quiet in a forest." } },
      choices = {
        { text = "Quiet, I can manage.", next = "BACK", reply = "We'll see. Every lodger who promised me quiet is still snoring through my floorboards.", fx = { trait = { witty = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    real = {
      lines = {
        { id = "re_default", text = "Patience first, then eyes, then aim, and most people have it backwards. Any fool can loose an arrow, but a hunter knows where the deer will be before it does, and lets it walk there." },
        { id = "re_hunter", when = { class = "HUNTER" }, text = "You know already, or you'd not be wearing that quiver. Patience first, then eyes, then aim, and the beast at your side keeps you honest about all three." },
      },
      choices = {
        { text = "And the beast? Where does it fit?", next = "real_beast" },
        { text = "A hunter feeds people. That's what makes one real.", next = "real_feed", fx = { align = { light = 1 } } },
        { text = "A hunter kills cleanly. Nothing more to it.", next = "real_feed", fx = { align = { light = -1 } } },
      },
    },
    real_beast = {
      lines = {
        { id = "rb_default", text = "Beside you, never behind you and never in front. A beast that leads will get you killed and a beast that trails behind will leave you, but one that walks beside you will die for you, so you'd better be worth it." },
      },
      choices = {
        { text = "That's a heavy thing to owe an animal.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    real_feed = {
      lines = {
        { id = "rf_default", text = "Both, and don't let anyone tell you otherwise. The meat on the Lion's Pride's table came off a hunter's line, and the wolf that didn't take a farmer's lamb this spring was a hunter's work as well." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    taming = {
      lines = {
        { id = "ta_default", text = "There are three to learn on, each one harder than the last, and you tame them, feel them settle, and let them go again. It's a lesson, not a collection, so don't get attached to the first thing with fur." },
        { id = "ta_done", when = { questDone = TODO_QUEST("Taming the Beast") }, text = "You've done it three times now, and you've learned how a beast's will bends without breaking. Keeping one is the next thing, and that's a longer lesson than the taming." },
      },
      choices = {
        { text = "You let them go again? That seems a waste.", next = "taming_go" },
        { text = "What if it turns on me?", next = "taming_turn" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    taming_go = {
      lines = {
        { id = "tg_default", text = "Chosen, not grabbed; that's how a hunter's first beast should come to her. Taming three teaches your hands what to do, so that when you find the one you mean to keep, you'll not fumble it." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    taming_turn = {
      lines = {
        { id = "tt_default", text = "Ah, it bit, did it? Every hunter I know has a scar from that lesson, and I've two. You'll have learned something the hard way, as most of us do." },
      },
      choices = {
        { text = "I'll take the risk. Fear never trained anything.", next = "BACK", reply = "Brave words, and I've heard them from every recruit who ever lost a finger. Go on, then, but don't come crying to me with your arm in a sling.", fx = { align = { order = -1 } } },
        { text = "I'll go carefully and do it your way.", next = "BACK", reply = "Good, that's the most sense I've heard at this door all week. Watch the beast's ears and tail before you move, and you'll keep all your fingers.", fx = { affinity = 1, align = { order = 1 } } },
      },
    },

    hard = {
      lines = {
        { id = "hd_default", text = "Farmhands and tavern boys, every week, wanting to be hunters for an afternoon. They waste my time and frighten the animals. If you've another trainer, go and see them; they'll teach you better than I would." },
      },
      choices = {
        { text = "That's rude to people who only want to learn.", next = "hard_rude" },
        { text = "Fair. Your time is your own.", next = "BACK" },
      },
    },
    hard_rude = {
      lines = {
        { id = "hr_default", text = "Rude, maybe, and I'll not apologise. Hunting badly gets people hurt, and a little rudeness at my door costs nobody anything but their pride." },
      },
      choices = {
        { text = "Being plain with people is a kindness.", next = "BACK", reply = "Finally, somebody who understands. I'd sooner hurt a recruit's feelings than watch a boar open up their leg because I was too polite to correct them.", fx = { align = { honor = 1 } } },
        { text = "A little courtesy would cost you nothing either.", next = "BACK", reply = "Courtesy is cheap, I grant you. Still, I've buried a few people who were treated too gently. You'll get my courtesy when you've earned my respect, and not before.", fx = { affinity = -1, align = { honor = -1 } } },
      },
    },

    elwynn = {
      lines = {
        { id = "el_default", text = "Wolves, mostly, prowlers and timber wolves both, and they've grown bold since the patrols thinned out. There are boars in the woods, bears up north and gnolls in the west hills who'd hunt you back if they got the chance." },
      },
      choices = {
        { text = "What's made the wolves so bold?", next = "elwynn_wolves" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    elwynn_wolves = {
      lines = {
        { id = "ew_default", text = "Nobody's culling them. The soldiers went off to Westfall and Redridge and the farmers can't spare the time, so the packs get bigger every season. Marshal Dughan posts bounties, and the bounties don't stop them." },
      },
      choices = {
        { text = "Then I'll thin the packs myself.", next = "BACK" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    goldshire = {
      lines = {
        { id = "gs_default", text = "I grew up on the edge of the forest, shooting rabbits for the pot, and I never wanted to do anything else. When Goldshire needed someone to teach the young hunters coming through, I was the one standing nearest with a bow." },
      },
      choices = {
        { text = "Do you miss hunting for yourself?", next = "goldshire_miss" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    goldshire_miss = {
      lines = {
        { id = "gm_default", text = "Every day there's sun on the hills, but I'd rather put a hundred hunters into the world than take a hundred deer out of it, and that's the trade I made." },
      },
      choices = {
        { text = "That's a good trade.", next = "BACK", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    pet = {
      lines = {
        { id = "pt_default", text = "Good weight, bright eyes, and it watches me without fear or fuss. You've been feeding {pet} properly, and I can tell you've not been too proud to let it rest." },
      },
      choices = {
        { text = "{pet} has saved my life more than once.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I was born at the forest's edge and raised on rabbit stew, and I've been teaching hunters in Goldshire since I was old enough to be listened to." } },
    advice = { { id = "tp_ad", text = "Let the animal come to you, because most hunters who go home empty went chasing." } },
    _none = { { id = "tp_none", text = "That's no business of a hunter's, so it's no business of mine. Ask at the inn." } },
  },
}

---------------------------------------------------------------------------
-- Nordun Steadysight: a dwarf selling guns, bows and shot in Goldshire.
---------------------------------------------------------------------------
P:NPC {
  key = "nordun", id = TODO_NPC("Nordun Steadysight"), name = "Nordun Steadysight", title = "Traveling Ranged Weapon Salesman",
  bible = "bibles/elwynn_forever.md", role = "vendor", tier = "service",
  communities = { "goldshire" }, temper = { "jovial" }, values = { "proud", "practical" },
  notices = { "class", "race" },
  impression = {
    first = "He talks about a blunderbuss the way other men talk about sweethearts.",
    third = "{name} met Nordun Steadysight, a dwarf selling guns and bows on the road through Goldshire.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "There's my favourite customer! Come an' look; I've a fine Ironforge barrel I've been keepin' for someone who'd appreciate it." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "I'll sell ye shot, since that's my trade, but I'll nae pretend I'm glad o' the company." },
    { id = "g_default", text = "Bows, guns, arrows an' shot! Step up, friend, an' have a look at somethin' that'll keep the wolves honest." },
    { id = "g_back", when = { metBefore = true }, text = "Back again! Run out o' shot already? That's the sign of a busy {class}, that is." },
    { id = "g_hunter", when = { class = "HUNTER" }, text = "Ah, a hunter! Now there's a customer who knows the difference between a good barrel an' a bad one." },
  },

  notice = {
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "Ah, one o' my own! Ye'll know Ironforge steel when ye see it, so I'll not insult ye with the sales talk." },
    { id = "n_hunter", cat = "class", when = { class = "HUNTER", race = "Human" },
      text = "A human hunter, an' a young one at that. When I was a lad your folk hardly ever kept a beast at their side, an' now look at ye all." },
  },

  start = "hello",
  nodes = {
    d6_dry3 = {
      lines = { { id = "d6_dry3_a", text = "A bowyer out at Eastvale, Rallic Finn, who fletches better than any dwarf I know, an' I'll deny I said it. I take the bullets from the mountain an' the arrows from the forest, an' that way I've a friend in both an' an argument with neither." } },
      choices = {
        { text = "Wise of you to keep both friends.", next = "BACK" },
        { text = "On to something else, Nordun.", next = "BACK" },
      },
    },
    d6_ale = {
      lines = { { id = "d6_ale_a", text = "Thin as a gnome's excuse, friend, an' served cold besides, as if the cold might hide it. The Lion's Pride pours a decent enough mug for humans, but I've had a Thunderbrew stout that could stand a spoon up, an' that's what I measure by." } },
      choices = {
        { text = "Humans have their own fine brews.", next = "d6_ale2" },
        { text = "You must ration what you brought from home.", next = "d6_ale2" },
        { text = "Let's leave the ale be.", next = "BACK" },
      },
    },
    d6_ale2 = {
      lines = { { id = "d6_ale2_a", text = "Two barrels came down with me on the cart, an' there's half of one left, so aye, I ration it like a miser. Mind, the innkeeper's taken to askin' me for a taste, so I reckon Goldshire's ale may improve yet, if I'm here long enough." } },
      choices = {
        { text = "A dwarf improving the local ale. Good.", next = "BACK", fx = { affinity = 1 } },
        { text = "Ask ye something else, then.", next = "BACK" },
      },
    },
    d6_dry = {
      lines = { { id = "d6_dry_a", text = "Oil, an' a wax cloth, an' never leavin' the powder where the dew can find it. Elwynn's a damp wee forest of a mornin', an' I've seen a human hunter's blunderbuss go off sideways for want of a dry flask." } },
      choices = {
        { text = "Can a warrior make use of a gun?", next = "d6_dry2_g", when = { class = "WARRIOR" } },
        { text = "What about bows in the damp?", next = "d6_dry2" },
        { text = "Sideways? Was anyone hurt?", next = "d6_dry2" },
      },
    },
    d6_dry2 = {
      lines = {
        { id = "d6_dry2_a", text = "A bow's worse, if ye ask me, for the string goes slack an' the wood swells, an' then ye're shootin' at a wolf an' hittin' a fence. The fellow with the blunderbuss lost his eyebrows an' his pride, an' then he bought a bow off me, which I'll admit I didn't argue." },
      },
      choices = {
        { text = "Then I'll take care with my powder.", next = "BACK" },
        { text = "Where do your arrows come from?", next = "d6_dry3" },
        { text = "Can we turn to something else, Nordun?", next = "BACK" },
      },
    },
    d6_dry2_g = {
      lines = {
        { id = "d6_dry2_war", when = { class = "WARRIOR" }, text = "Ye can, an' ye should, for pullin' a beast off yer friends before it reaches 'em. Ye'll not be the best shot in the valley, but a gun doesn't care who's holdin' it, an' a wolf that's been shot comes runnin' at the one who did it." },
      },
      choices = {
        { text = "Then I'll take care with my powder.", next = "BACK" },
        { text = "Where do your arrows come from?", next = "d6_dry3" },
        { text = "Can we turn to something else, Nordun?", next = "BACK" },
      },
    },

    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true, text = "Nordun Steadysight, travellin' salesman, at yer service! Bows from the shortbow up, a blunderbuss or two, an' enough arrows an' shot to see ye clear to Westfall and back." },
        { id = "h_hunter", when = { class = "HUNTER" },
          text = "Now then, a hunter needs three things: a good weapon, plenty o' ammunition, an' somewhere to keep it. I sell all three, which is a fine coincidence." },
        { id = "h_dwarf", when = { race = "Dwarf" },
          text = "Ye've come a long way from the mountain an' so have I. Elwynn's a pleasant place, but the ale's thin an' nobody knows how to clean a barrel." },
      },
      again = {
        { id = "h_again", text = "Anythin' else I can do ye for?" },
        { id = "h_again2", text = "Aye? What else, friend?" },
      },
      choices = {
        { text = "A gun should be sold with honest powder and an honest word.", next = "BACK", reply = "Now that's the dwarven way! Bad powder's killed more hunters than the wolves ever did.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Mix sand in the powder; humans won't know the difference.", next = "BACK", reply = "Sand in me powder? By my beard, ye'd have half o' Goldshire blowin' its own thumbs off!", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Gun or bow: which should I carry?", next = "gunbow" },
        { text = "You sell out here instead of in Ironforge?", next = "road" },
        { text = "Who buys guns in Goldshire?", next = "buyers" },
        { text = "Let me see your wares.", next = "BUSINESS" },
        { text = "What's wrong with Elwynn's ale, then?", next = "d6_ale" },
        { text = "How do you keep a gun dry out here?", next = "d6_dry" },
        { text = "You travel with a cart, then?", next = "e3_cart" },
        { text = "Not today, Nordun.", next = "END" },
      },
    },

    gunbow = {
      lines = {
        { id = "gb_default", text = "Well, I'm a dwarf, so ye know what I'll say: a gun makes a noise that tells every wolf in the valley ye mean business, an' a blunderbuss'll stop a boar in its tracks. A bow's quieter, mind, an' cheaper to feed." },
        { id = "gb_nelf", when = { race = "NightElf" }, text = "Oh, I know what yer people think o' guns. Noisy, smoky, an' all that. But I'll wager ye a silver ye'd come round to a blunderbuss if ye ever fired one." },
      },
      choices = {
        { text = "A bow is the honest weapon. Guns are for show.", next = "gunbow_argue", fx = { align = { order = -1 } } },
        { text = "A gun is the future. Bows belong to the past.", next = "gunbow_argue", fx = { align = { order = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    gunbow_argue = {
      lines = {
        { id = "ga_default", text = "Ha! Ye'll start a brawl sayin' that in any tavern from here to Thelsamar. I sell both, so I'll love ye whichever way ye choose, as long as ye pay." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    road = {
      lines = {
        { id = "ro_default", text = "Look around ye, lad: every young fighter headin' south or west comes through this crossroads, an' most of 'em have never held a proper weapon. Ironforge has a gunsmith on every corner, an' Goldshire has me." },
      },
      choices = {
        { text = "Do you miss the mountain?", next = "road_miss" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    road_miss = {
      lines = {
        { id = "rm_default", text = "I miss the Stonefire Tavern an' the sound o' the Great Forge, aye. But the sun's warm down here, an' the coin's good, an' my brothers back home would only make me sweep the shop." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    buyers = {
      lines = {
        { id = "bu_default", text = "Hunters, mostly, an' farmers with wolves at the fence. I've had a few nervous types with red scarves in their pockets askin' for shot, too, an' I sent them off without sellin' a thing." },
      },
      choices = {
        { text = "You did right turning the Defias away.", next = "buyers_defias", fx = { learn = { "defias" } } },
        { text = "Coin is coin. Why turn them away?", next = "buyers_defias" },
      },
    },
    buyers_defias = {
      lines = {
        { id = "bd_default", text = "I'd do it again tomorrow. A dwarf has his limits, an' pointin' my own guns at the folk who buy 'em is past mine. Business is business, but I'll not arm bandits." },
      },
      choices = {
        { text = "Some of them are just hungry men.", next = "BACK", reply = "Hungry men can buy bread, an' I'll not sell a hungry man a rifle so he can rob the baker. Pity's fine, but it doesnae belong behind a trigger.", fx = { align = { light = 1 } } },
        { text = "Bandits are bandits. You chose well.", next = "BACK", reply = "Aye, I'll sleep sound on that, so long as nobody tells me otherwise. A gun's an honest tool in honest hands, an' that's the only kind I sell to.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    e3_cart = {
      lines = {
        { id = "e3_cart_l0", text = "Aye, a wee cart an' a mule called Brannigan who has opinions about the road, an' all o' them involve stoppin'. We come down frae Ironforge through the Loch an' the Wetlands passes, an' I'll no' pretend I didnae weep wi' joy when I first saw the Elwynn grass." },
      },
      choices = {
        { text = "Wouldn't the tram be quicker?", next = "e3_cart2" },
        { text = "A mule with opinions sounds like a dwarf.", next = "BACK" },
      },
    },
    e3_cart2 = {
      lines = {
        { id = "e3_cart2_l0", text = "Have ye ever tried tae get a mule on a gnomish tram, friend? Brannigan took one look at the platform an' sat down, an' three gnomes wi' a winch couldnae shift him, so we walked, an' I'd walk again." },
      },
      choices = {
        { text = "Brannigan has good sense. Something else.", next = "BACK" },
        { text = "Next time, leave the mule.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "Ironforge born, raised in a gunsmith's shop, an' on the road with a cart o' barrels since I could grow a proper beard." } },
    advice = { { id = "tp_ad", text = "Keep yer powder dry an' yer arrows straight. The rest is just aimin'." } },
    _none = { { id = "tp_none", text = "Couldnae tell ye, friend. Ask me about a barrel an' I'll talk till sundown." } },
  },
}

---------------------------------------------------------------------------
-- Kelsey Fargo: junior mining trainer at Echo Ridge, fed up with kobolds.
---------------------------------------------------------------------------
P:NPC {
  key = "kelsey_fargo", id = TODO_NPC("Kelsey Fargo"), name = "Kelsey Fargo", title = "Junior Mining Trainer",
  bible = "bibles/elwynn_forever.md", role = "trainer", tier = "quest",
  communities = { "northshire" }, temper = { "brisk" }, values = { "hardworking", "practical" },
  notices = { "craft", "race" },
  impression = {
    first = "She is far more interested in the rock than in people.",
    third = "{name} met Kelsey Fargo, a junior mining trainer cursing the kobolds at Echo Ridge Mine.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back down the mine, and still no kobolds on your heels. Come in and look at this vein I've found, for you're the only one who'd appreciate it." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Blast these kobolds, and blast you too, for you're about as useful as they are, getting in the way of my work." },
    { id = "g_default", text = "Blast these kobolds. I can't get any work done with them running back and forth, getting in my way." },
    { id = "g_back", when = { metBefore = true }, text = "Back, and still no kobolds on your heels, which makes you better company than most." },
    { id = "g_miner", when = { profession = "Mining" }, text = "There's a miner, I can see it in your knuckles. Come to learn something new?" },
  },

  notice = {
    { id = "n_miner", cat = "craft", when = { profession = "Mining" },
      text = "Your pick's been used, and properly, by the look of the edge. You'd be amazed how many come to me with a pick still shiny from the shop." },
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "A dwarf at my mine! Go on, look at the seam and tell me what I'm doing wrong. Every dwarf who comes by does." },
  },

  start = "hello",
  nodes = {
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true, text = "I'm Kelsey Fargo, the junior mining trainer here, and I'd be a senior one by now if I could get into my own mine. Would you like to learn about mining, or do you just need new tools?" },
        { id = "h_consult", tags = { "news" }, when = { questActive = TODO_QUEST("Mining Consultant") },
          text = "Somebody sent you to consult, did they? Good, because I've been wanting a second pair of hands out here for weeks." },
        { id = "h_big_before", when = { questDone = TODO_QUEST("Mining Consultant"), questBefore = TODO_QUEST("The Big Picture") },
          text = "Now you've seen the mine up close, I've a bigger job in mind for you, if you're willing. It's about the whole ridge and not just one seam." },
        { id = "h_big_active", tags = { "news" }, when = { questActive = TODO_QUEST("The Big Picture") },
          text = "How's that job I gave you coming along? Don't rush it; I want it right, not quick." },
        { id = "h_big_done", when = { questDone = TODO_QUEST("The Big Picture") },
          text = "Thanks to you I can see the whole of it now, the ridge and the seams and where the kobolds are tunnelling. That's the first proper plan this mine has had in a year." },
      },
      again = {
        { id = "h_again", text = "I've a seam waiting, kobolds permitting, so let's have it." },
        { id = "h_again2", text = "Talk away, though I'm watching the tunnel too." },
      },
      choices = {
        { text = "What's the trouble with the kobolds?", next = "kobolds" },
        { text = "What's worth digging in Echo Ridge?", next = "ore" },
        { text = "How does someone become a mining trainer?", next = "trade" },
        { text = "What's this bigger job of yours?", next = "big", when = { questDone = TODO_QUEST("Mining Consultant") } },
        { text = "Teach me something about mining.", next = "BUSINESS" },
        { text = "What's the best seam you've ever found?", next = "e3_seam" },
        { text = "What does the rock of Echo Ridge tell you?", next = "q7_rock" },
        { text = "The Abbey sent me up here, I think.", next = "q7_rec" },
        { text = "Good luck with your kobolds.", next = "END" },
      },
    },

    kobolds = {
      lines = {
        { id = "ko_default", text = "They're everywhere inside, and they've taken to the tunnels like they own them. Some of them dig, some of them guard the ones who dig, and they all yell about candles if you get near." },
        { id = "ko_done", when = { questDone = TODO_QUEST("Investigate Echo Ridge") }, text = "You've been inside, so you've seen them, hundreds of the little rats with candles on their heads. The Abbey sends recruits, and the recruits come out bloodied, and still the kobolds keep digging." },
      },
      choices = {
        { text = "Why do they want the mine so badly?", next = "kobolds_why" },
        { text = "Can't the Abbey clear them out?", next = "kobolds_abbey" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    kobolds_why = {
      lines = {
        { id = "kw_default", text = "I wish I knew. They pick at the walls like they're after something, but they've no idea what copper's worth. If you ask me, they just like being underground and hate anybody else being there." },
      },
      choices = {
        { text = "Then they've as much right to the dark as anyone.", next = "BACK", reply = "Rights? They've been trying to cave in my head with a rusty pick all spring. They can have the dark when they give me back my mine.", fx = { align = { light = 1 } } },
        { text = "Vermin don't get rights. Clear them out.", next = "BACK", reply = "Now that's talk I can get behind. Bring me a few dozen candles off their heads and I'll call it a fair start on the job.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    kobolds_abbey = {
      lines = {
        { id = "ka_default", text = "They try. Marshal McBride sends new recruits up every day, and they kill a few and the rest come back the next morning. It's like bailing out a boat with a spoon.", fx = { learn = { "kobolds" } } },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    ore = {
      lines = {
        { id = "or_default", text = "Copper, good copper, and the odd vein of tin if you know where to look. It's not Ironforge, but it's honest stone, and Stormwind's smiths need every bar they can get." },
        { id = "or_miner", when = { profession = "Mining" }, text = "Copper, mostly, in green streaks you'll learn to spot from across a cave. Bring it out, smelt it, and you'll have bars for any smith in Elwynn, and enough left for your own pocket." },
      },
      choices = {
        { text = "Who buys the copper?", next = "ore_buy" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    ore_buy = {
      lines = {
        { id = "ob_default", text = "Smiths in Goldshire and Stormwind, and the Abbey's own smith in a pinch. Stormwind's still rebuilding, and a city that size eats metal like a furnace eats coal." },
      },
      choices = {
        { text = "Then miners should be well paid.", next = "BACK" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    trade = {
      lines = {
        { id = "tr_default", text = "You dig until your back gives out and then you teach others to dig. I'm not that old yet, but I've done enough of it to call myself a junior trainer, and the kobolds keep me from doing any more." },
      },
      choices = {
        { text = "Would you rather be digging than teaching?", next = "trade_rather" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    trade_rather = {
      lines = {
        { id = "tra_default", text = "Every day. Teaching's good work, but there's nothing like the sound of a pick biting into a fresh seam. One day I'll have this mine back and I'll do both." },
      },
      choices = {
        { text = "Teaching others matters more than digging yourself.", next = "BACK", reply = "So I tell myself every time a new apprentice swings a pick into their own foot. Still, somebody's got to show them how before they lose a toe.", fx = { align = { order = 1 } } },
        { text = "Go dig, then. Let someone else teach.", next = "BACK", reply = "Ha, if only it were that easy! There's nobody else who'll teach out here with kobolds at the door, so it's me or nobody, and I'll not leave them to nobody.", fx = { align = { order = -1 } } },
      },
    },

    big = {
      lines = {
        { id = "bg_default", text = "I can't plan anything for this mine while I'm only seeing it a tunnel at a time. I need someone to look at all of it for me, and you've already shown you can keep your head in there." },
        { id = "bg_done", when = { questDone = TODO_QUEST("The Big Picture") }, text = "You did it already, and I've got it all laid out now. When the kobolds are gone, I'll know exactly where to start digging." },
      },
      choices = {
        { text = "Couldn't you do it yourself?", next = "big_why" },
        { text = "I'll do it.", next = "BUSINESS", when = { questBefore = TODO_QUEST("The Big Picture") } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    big_why = {
      lines = {
        { id = "bw_default", text = "Ever been hit on the knee with a pick by a kobold with a candle on its head? I have, just past the first bend, and I limped for a week. I know rock, not fighting, so I'd sooner pay someone who knows the other thing." },
      },
      choices = {
        { text = "Then I'll do the fighting for you.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    e3_seam = {
      lines = {
        { id = "e3_seam_l0", text = "A ribbon of tin as thick as my wrist, three bends past the main shaft at Echo Ridge, right before the kobolds came pouring in. I marked it with chalk and a little cairn, and I'd give a year's pay to know whether they've dug it out or just knocked my cairn over." },
        { id = "e3_seam_l1", when = { profession = "Mining" }, text = "A ribbon of tin as thick as my wrist, three bends past the main shaft, and you'd have wept at it, being a miner. I marked it with chalk and a cairn before the kobolds came, and if you get that far in, I'd love to know if it's still there." },
      },
      choices = {
        { text = "I'll look for your cairn if I'm inside.", next = "e3_seam2" },
        { text = "Kobolds don't care much for tin, surely.", next = "BACK" },
      },
    },
    e3_seam2 = {
      lines = {
        { id = "e3_seam2_l0", text = "Would you? Look for three flat stones stacked by the wall, with a white K scratched on the top one. If it's still there, then so's my seam, and I'll start sleeping again." },
      },
      choices = {
        { text = "Three stones and a K. Something else.", next = "BACK" },
        { text = "I'll make no promises.", next = "BACK" },
      },
    },
    q7_rock = {
      lines = {
        { id = "q7_rock_l0", text = "That it was laid down slowly, layer on layer, under water once, because there are little shell-prints in the grey bands if you look close. The copper comes up through it in green veins like roots, and wherever two veins cross you'll find tin." },
      },
      choices = {
        { text = "Do the kobolds follow the veins?", next = "q7_rock2" },
        { text = "Shells, this far from the sea?", next = "BACK", reply = "Long before there was a sea where the sea is now, or so the Explorers' League would tell you." },
      },
    },
    q7_rock2 = {
      lines = {
        { id = "q7_rock2_l0", text = "Not a bit of it, which is how I know they're not miners, only burrowers with picks. They dig straight for wherever it's dark and warm, and they've passed by better ore than I've seen all year without so much as scratching it." },
      },
      choices = {
        { text = "Then the good seams may still be there.", next = "BACK" },
        { text = "Burrowers with picks. I'll remember that. Something else.", next = "BACK" },
      },
    },
    q7_rec = {
      lines = {
        { id = "q7_rec_l0", text = "Did they? Then tell me true, are you one of Marshal McBride's new recruits, or only passing through Northshire?" },
      },
      choices = {
        { text = "A recruit, fresh from the Abbey.", next = "q7_rec2", when = { maxLevel = 10 }, reply = "A recruit! You'll be up and down that ridge all week, so you may as well learn it properly." },
        { text = "A miner, looking for honest stone.", next = "q7_rec2", when = { profession = "Mining" }, reply = "A miner! Oh, thank the stone, somebody who knows which end of the pick goes in." },
        { text = "Passing through, nothing more.", next = "q7_rec2", reply = "Nobody passes through Northshire, they only think they do." },
      },
    },
    q7_rec2 = {
      lines = {
        { id = "q7_rec2_l0", text = "Either way, if you go into the ridge, count the bends as you go and chalk the walls, because the tunnels all look alike by candlelight. The kobolds move their candles about, and I'm certain they do it to fool us." },
      },
      choices = {
        { text = "Chalk the walls and count the bends.", next = "BACK" },
        { text = "Candles moved to fool us? Clever little rats. One more thing.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "My father mined the hills above Goldshire, and I had a pick in my hands before I had boots that fit." } },
    advice = { { id = "tp_ad", text = "Mine the vein, not the wall. You'll save your arms and your temper." } },
    _none = { { id = "tp_none", text = "If it's not in the rock, I don't know about it. Ask somebody who sees daylight more than I do." } },
  },
}

---------------------------------------------------------------------------
-- Nancy Songflower: Northshire's junior herbalism trainer.
---------------------------------------------------------------------------
P:NPC {
  key = "nancy_songflower", id = TODO_NPC("Nancy Songflower"), name = "Nancy Songflower", title = "Junior Herbalism Trainer",
  bible = "bibles/elwynn_forever.md", role = "trainer", tier = "service",
  communities = { "northshire" }, temper = { "cheerful" }, values = { "kind", "curious" },
  notices = { "craft" },
  impression = {
    first = "She is cheerful company, as long as you don't step on anything.",
    third = "{name} met Nancy Songflower, Northshire's cheerful junior herbalism trainer.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Welcome back! The peacebloom by the vineyard's flowering, and I've been waiting to show you the best patch." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Don't crush the peacebloom, and say what you need. I'll teach you, but I'll not be cheerful about it today." },
    { id = "g_default", text = "Hello there! Mind the peacebloom by your boot, please; it's only just come up." },
    { id = "g_back", when = { metBefore = true }, text = "Hello, dear! The silverleaf's coming in nicely by the vineyard, if you've been looking." },
    { id = "g_herb", when = { profession = "Herbalism" }, text = "An herbalist! I can smell the earthroot on your gloves from here." },
  },

  notice = {
    { id = "n_herb", cat = "craft", when = { profession = "Herbalism" },
      text = "You've been picking, I can tell, and you've left the roots in, and most beginners tear them up whole." },
    { id = "n_alch", cat = "craft", when = { profession = "Alchemy", ["not"] = { profession = "Herbalism" } },
      text = "An alchemist who doesn't pick their own herbs? You'll pay double at every market from here to Stormwind, you know." },
  },

  start = "hello",
  nodes = {
    d6_vine = {
      lines = { { id = "d6_vine_a", text = "Oh, lovely things, peacebloom along the rows and silverleaf by the stones, but I don't go up there now. Milly Osworth's grapes are up there, and the bandits have been camping among the vines and eating them, and she's beside herself about it." } },
      choices = {
        { text = "Who's Milly Osworth?", next = "d6_vine2" },
        { text = "Bandits eating grapes. That's almost funny.", next = "BACK", reply = "It would be, dear, if they weren't Milly Osworth's grapes. She makes the Abbey's wine, and she asks every new recruit on the road to go and fetch her harvest back." },
        { text = "Let's talk about other things.", next = "BACK" },
      },
    },
    d6_vine2 = {
      lines = { { id = "d6_vine2_a", text = "She keeps the Abbey's vineyard and makes the wine the brothers aren't supposed to like as much as they do. She stands by the road with her hands on her hips and asks every new recruit to go and fetch her harvest back, and somebody always does." } },
      choices = {
        { text = "Maybe I'll be the one who does.", next = "d6_vine3" },
        { text = "Can't the guards clear them out?", next = "d6_vine3" },
      },
    },
    d6_vine3 = {
      lines = { { id = "d6_vine3_a", text = "Deputy Willem says the bandits are thick as weeds up there and his men are needed at the mine, so it falls to the young ones. If you do go, bring me back a sprig of the silverleaf by the far wall, would you? It's the best in the valley, and I haven't seen it since spring." } },
      choices = {
        { text = "I'll bring you a sprig if I can.", next = "BACK", fx = { learn = { "defias" } } },
        { text = "I had something else on my mind, Nancy.", next = "BACK" },
      },
    },
    d6_abbey = {
      lines = { { id = "d6_abbey_a", text = "Poultices, mostly, for the recruits who come back from the kobold mine with cuts all over them. The priests can heal a wound with the Light, but they say it's kinder to save the Light for the bad ones and use a bit of peacebloom for the rest." } },
      choices = {
        { text = "I heal with the Light. Why bother with herbs?", next = "d6_abbey2_g", when = { class = "PRIEST" } },
        { text = "How do you make a poultice?", next = "d6_abbey2" },
        { text = "So the herbs spare the priests' strength.", next = "sa_spare" },
      },
    },
    sa_spare = {
      lines = {
        { id = "sa_spare_a", text = "That's it exactly, and it spares their pride a little too, since none of them likes to admit a scraped knee tires them. I don't mind, because peacebloom grows along every road in Elwynn and it costs nobody a prayer." },
      },
      choices = { { text = "A sensible arrangement.", next = "BACK" } },
    },
    d6_abbey2 = {
      lines = {
        { id = "d6_abbey2_a", text = "You crush the peacebloom with a little earthroot and a drop of water, and you wrap it in clean linen, and you tell the recruit to stop picking at it. That last part's the hardest, and none of them ever listen." },
      },
      choices = {
        { text = "Do the brothers ever come to you for teaching?", next = "d6_abbey3" },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    d6_abbey2_g = {
      lines = {
        { id = "d6_abbey2_priest", when = { class = "PRIEST" }, text = "You get tired, dear, even if you won't say so. Brother Paxton says a priest who's spent all his Light on scraped knees has nothing left when someone's really hurt, so a bit of peacebloom does for the knees, and you keep yourself for the rest." },
      },
      choices = {
        { text = "Do the brothers ever come to you for teaching?", next = "d6_abbey3" },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    d6_abbey3 = {
      lines = { { id = "d6_abbey3_a", text = "The young novices do, when Brother Sammuel lets them out of the training yard, and I show them which leaf is which. One of them ate a whole handful of mageroyal to see what would happen, and nothing did, except he was very sorry about it afterwards." } },
      choices = {
        { text = "Some lessons are learned the hard way.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this another way, then.", next = "BACK" },
      },
    },

    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true, text = "I'm Nancy Songflower, and I teach the young ones how to pick herbs without ripping up the whole hillside. Northshire's a lovely place to learn, too, with peacebloom and silverleaf all over the valley." },
        { id = "h_druid", when = { class = "DRUID" },
          text = "Oh, are you a druid? I've always wanted to ask one of your kind whether the plants really talk to you, or whether that's just a story the Brothers tell." },
      },
      again = {
        { id = "h_again", text = "I'm happy to chat while I sort these, so stay a while." },
        { id = "h_again2", text = "Oh, ask away. I do love a question." },
      },
      choices = {
        { text = "Learn each herb by hand; there's no faster honest way.", next = "BACK", reply = "There isn't, and that's the joy of it! Every patch teaches you something new.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "I'd just buy herbs from someone else and claim I picked them.", next = "BACK", reply = "Oh, you could, but then you'd never know silverleaf from a weed, would you?", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "What grows here in Northshire?", next = "herbs" },
        { text = "How do I pick without ruining the plant?", next = "picking" },
        { text = "Do the plants really talk to you?", next = "druid", when = { class = "DRUID" } },
        { text = "Teach me herbalism.", next = "BUSINESS" },
        { text = "Does anything grow up by the vineyard?", next = "d6_vine" },
        { text = "What do the Abbey's priests want herbs for?", next = "d6_abbey" },
        { text = "Do bees bother your herbs much?", next = "e3_bees" },
        { text = "Good day, Nancy.", next = "END" },
      },
    },

    herbs = {
      lines = {
        { id = "hb_default", text = "Peacebloom, with the little white petals, and silverleaf, which shines when the light catches it. Earthroot grows under the trees, if you dig a little, and the Brothers use all three for their salves." },
      },
      choices = {
        { text = "Do the Brothers buy from you?", next = "herbs_brothers" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    herbs_brothers = {
      lines = {
        { id = "hbb_default", text = "Sometimes, when the recruits come back from the kobold mine all scraped up. I'd rather they pick their own, mind, because the ones I pick I'd sooner keep for myself." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    picking = {
      lines = {
        { id = "pk_default", text = "Take the leaves and the flowers and leave the root in the ground, and it'll come back next spring. Rip it all up and you'll have one harvest and then nothing but mud." },
      },
      choices = {
        { text = "Leave the root in, always.", next = "picking_root", fx = { align = { light = 1 } }, reply = "That's easy enough to say standing in my garden with me watching." },
        { text = "I take what I need. The land is wide.", next = "picking_root", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    picking_root = {
      lines = {
        { id = "pr_default", text = "Well, you'll do as you like when you're out of my sight, I expect, but the valley remembers who looked after it. So do I, for that matter." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    druid = {
      lines = {
        { id = "dr_default", text = "I knew it! Well, perhaps not talk, but they must say something to you. I only ever hear the wind and the bees, and the wolves on the ridge when I'm out too late." },
      },
      choices = {
        { text = "They speak, if you listen with patience.", next = "BACK", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    e3_bees = {
      lines = {
        { id = "e3_bees_l0", text = "Bother them? The bees are the best friends my peacebloom has, and there's a hive in the old oak by the Abbey road that I'd protect with my life. Brother Neals keeps telling me it's a nuisance near the gardens, and I keep telling him he'll have no apples without it." },
      },
      choices = {
        { text = "Who's winning that argument?", next = "e3_bees2" },
        { text = "Bees can sting, mind.", next = "BACK" },
      },
    },
    e3_bees2 = {
      lines = {
        { id = "e3_bees2_l0", text = "The bees, dear, because Brother Neals got stung twice trying to move the hive and now he only argues from the far side of the path. The apples have never been better, and he's never once thanked them." },
      },
      choices = {
        { text = "Good for the bees. Something else.", next = "BACK" },
        { text = "Poor Brother Neals.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I was born in Goldshire, trained under an herbalist in Stormwind and sent back here to teach the beginners." } },
    advice = { { id = "tp_ad", text = "Leave the roots in, and the valley will thank you." } },
    _none = { { id = "tp_none", text = "Oh, I wouldn't know, I'm afraid! Ask me about a flower and I'll talk your ears off." } },
  },
}

---------------------------------------------------------------------------
-- Riley Peltskinner: Northshire's junior skinning trainer, of Eagan's family.
---------------------------------------------------------------------------
P:NPC {
  key = "riley_peltskinner", id = TODO_NPC("Riley Peltskinner"), name = "Riley Peltskinner", title = "Junior Skinning Trainer",
  bible = "bibles/elwynn_forever.md", role = "trainer", tier = "service",
  communities = { "northshire" }, temper = { "steady" }, values = { "practical", "loyal" },
  notices = { "craft" },
  impression = {
    first = "She is plain-spoken, and smells faintly of salt and hides.",
    third = "{name} met Riley Peltskinner, Northshire's junior skinning trainer.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Good, you're back. Let's see those wolf pelts; I'll wager your cuts are cleaner than last time." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back for more skinning? I'll teach you the knife, since it's my duty, but don't expect a chat." },
    { id = "g_default", text = "Care to learn how to gather leather from slain beasts? Or do you need some new tools?" },
    { id = "g_back", when = { metBefore = true }, text = "You've been busy with the wolves, by the look of your sleeves." },
    { id = "g_skin", when = { profession = "Skinning" }, text = "A skinner! Show me your knife, let's see if you've been keeping it sharp." },
  },

  notice = {
    { id = "n_skin", cat = "craft", when = { profession = "Skinning" },
      text = "That's clean work on those pelts you're carrying. Somebody's been teaching you right." },
    { id = "n_lw", cat = "craft", when = { profession = "Leatherworking", ["not"] = { profession = "Skinning" } },
      text = "A leatherworker who doesn't skin? You'll spend a fortune on hides, and too many of them will come to you badly cut." },
  },

  start = "hello",
  nodes = {
    d6_sell = {
      lines = { { id = "d6_sell_a", text = "Down to Goldshire in a cart, mostly, to the armourers and the traders at the inn. The rest go to the Abbey, for boots for the recruits, and the brothers pay in bread and blessings, which I've never once complained about." } },
      choices = {
        { text = "My hides keep tearing at the belly. Why?", next = "d6_sell2_g", when = { profession = "Skinning" } },
        { text = "Do you ever sell in Stormwind?", next = "d6_sell2" },
        { text = "Bread and blessings is a fair price.", next = "sa_bread" },
      },
    },
    sa_bread = {
      lines = {
        { id = "sa_bread_a", text = "Fair and then some. I'd not trade it for silver. The brothers set my arm one winter when a wolf got the better of me, and they never asked a copper for it, so boots for their recruits is the least I can do." },
      },
      choices = { { text = "That's a good trade.", next = "BACK" } },
    },
    d6_sell2 = {
      lines = {
        { id = "d6_sell2_a", text = "Once a season, when there's enough to make the trip worth it, and the city tanners pay better than Goldshire does. But it's a long walk with a heavy cart and the city's loud, so I don't hurry back." },
      },
      choices = {
        { text = "What do the city tanners want most?", next = "d6_sell3" },
        { text = "Ask you something else.", next = "BACK" },
      },
    },
    d6_sell2_g = {
      lines = {
        { id = "d6_sell2_skin", when = { profession = "Skinning" }, text = "You're cutting too deep where the hide's thinnest, that's all. The belly wants a shallow blade and a slow hand, and if you pull while you cut, it'll tear every time, so let the knife do the work." },
      },
      choices = {
        { text = "What do the city tanners want most?", next = "d6_sell3" },
        { text = "Ask you something else.", next = "BACK" },
      },
    },
    d6_sell3 = {
      lines = { { id = "d6_sell3_a", text = "Clean wolf hides with no holes in them, which is why I'm hard on the young ones about the knife. A tanner in the city will pay double for a hide that's whole, and he'll know at a glance whether you rushed it." } },
      choices = {
        { text = "Then I'll take my time with the knife.", next = "BACK", fx = { affinity = 1 } },
        { text = "I had something else on my mind, Riley.", next = "BACK" },
      },
    },
    d6_bold = {
      lines = { { id = "d6_bold_a", text = "Bolder by the week, and Eagan says it's because they've come over from across the border where they've had no one to fear. A wolf that isn't afraid of people is a wolf that comes to the door, and we've had two at ours this month." } },
      choices = {
        { text = "What did you do about the ones at the door?", next = "d6_bold2" },
        { text = "Hungry beasts make bold beasts.", next = "BACK", reply = "They do, and two came to our door this month. Eagan shot one and I skinned it, which is how the Peltskinners deal with most things." },
        { text = "Let's move on.", next = "BACK" },
      },
    },
    d6_bold2 = {
      lines = { { id = "d6_bold2_a", text = "Eagan shot one and I skinned it, which is how the Peltskinners deal with most things. The other ran off into the trees toward the kobold mine, and I'll not follow it there, because the kobolds are worse than the wolves." } },
      choices = {
        { text = "What's wrong with the kobold mine?", next = "d6_bold3" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    d6_bold3 = {
      lines = { { id = "d6_bold3_a", text = "It's full of them, with candles on their heads and picks in their hands, and they've driven the miners out. Deputy Willem sends the recruits in to thin them, and the recruits come back with candle wax in their hair and no idea what they've been fighting for." } },
      choices = {
        { text = "Candles on their heads. I've heard the saying.", next = "BACK", fx = { learn = { "kobolds" } } },
        { text = "Ask you something else, Riley.", next = "BACK" },
      },
    },

    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true, text = "I'm Riley Peltskinner. The Peltskinners have been skinning and tanning in this valley longer than anyone remembers, and Eagan's the one you'll hear about, but I'm the one with the patience to teach the young ones." },
        { id = "h_wolves", when = { questDone = TODO_QUEST("Wolves Across the Border") },
          text = "Eagan says you cleared out a good few of those wolves for him. That's meat for his table and hides for mine, so I'm grateful too." },
      },
      again = {
        { id = "h_again", text = "I'm scraping while we talk, so stand upwind." },
        { id = "h_again2", text = "Well, then? Ask your question, and stand upwind of the hides." },
      },
      choices = {
        { text = "A good skinner wastes nothing from a beast he's killed.", next = "BACK", reply = "Nothing at all. That's respect for the wolf and sense for your purse.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Take the best patch of hide and leave the rest to rot.", next = "BACK", reply = "And leave the kobolds a feast? No, friend. Learn the whole hide, or don't learn at all.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "How are you and Eagan related?", next = "eagan" },
        { text = "What makes a good skinner?", next = "craft" },
        { text = "What's worth skinning in Northshire?", next = "beasts" },
        { text = "Train me.", next = "BUSINESS" },
        { text = "Where do your hides go, once they're tanned?", next = "d6_sell" },
        { text = "The wolves here are bolder than they should be.", next = "d6_bold" },
        { text = "Show me how you keep your knife.", next = "e3_knife" },
        { text = "Take care, Riley.", next = "END" },
      },
    },

    eagan = {
      lines = {
        { id = "eg_default", text = "We're Peltskinners, the both of us, and that's all the family history anybody needs in Northshire. Eagan does the hunting and the worrying, and I do the teaching and the salting." },
      },
      choices = {
        { text = "Eagan seems to worry a lot about the wolves.", next = "eagan_wolves" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    eagan_wolves = {
      lines = {
        { id = "ew_default", text = "Eagan's right to worry. They've come down from across the border and they're not afraid of people anymore, so the young recruits get bitten and I get the hides." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    craft = {
      lines = {
        { id = "cr_default", text = "A sharp knife and a steady hand, and respect for the beast. You cut slowly along the grain, and you don't waste anything, because the animal didn't have a choice about giving it up." },
      },
      choices = {
        { text = "Respect for the beast. I like that.", next = "craft_respect", fx = { align = { light = 1 } }, reply = "Glad to hear it, though there's plenty who'll tell you a dead wolf doesn't care how you cut it." },
        { text = "A dead wolf doesn't care how you cut it.", next = "craft_respect", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    craft_respect = {
      lines = {
        { id = "crr_default", text = "Respect for the beast is only half of it. The buyers in Goldshire care, and so do I. A hide with knife holes in it is worth half as much as a clean one, so respect pays as well." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    beasts = {
      lines = {
        { id = "bs_default", text = "Wolves, mostly, and the odd boar if you go out past the vineyard. The young wolves give you light leather, which is fine for a beginner, and the older ones a bit thicker." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    e3_knife = {
      lines = {
        { id = "e3_knife_l0", text = "A whetstone every evening, oil every week, and never in the dirt, not even for a moment. My mother cut herself on a dull blade when I was a girl, and she said a sharp knife is the only kind that listens to you." },
        { id = "e3_knife_l1", when = { profession = "Skinning" }, text = "Let's have yours first. A whetstone every evening and oil every week, and never in the dirt, because a dull blade slips and a slipping blade cuts the skinner before the hide." },
      },
      choices = {
        { text = "Did your mother teach you the trade?", next = "e3_knife2" },
        { text = "I'll sharpen mine tonight.", next = "BACK" },
      },
    },
    e3_knife2 = {
      lines = {
        { id = "e3_knife2_l0", text = "She did, and her father before her, which is how the Peltskinners got the name. She'd stand behind me with a willow switch and tap my wrist every time I cut against the grain, and I still feel it when I do." },
      },
      choices = {
        { text = "A hard teacher. Something else.", next = "BACK" },
        { text = "That's harsh for a child.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "Born a Peltskinner in Northshire, and I've had a skinning knife in my hand since I was old enough to be trusted with one." } },
    advice = { { id = "tp_ad", text = "Keep your knife sharp and your salt dry. Everything else comes with practice." } },
    _none = { { id = "tp_none", text = "Not my business, that. Ask Eagan; he worries about everything, so he's bound to have an opinion." } },
  },
}

---------------------------------------------------------------------------
-- Tordrin Sternblade: dwarf hunter trainer in Northshire, teaching the human recruits.
---------------------------------------------------------------------------
P:NPC {
  key = "tordrin", id = TODO_NPC("Tordrin Sternblade"), name = "Tordrin Sternblade", title = "Hunter Trainer",
  bible = "bibles/elwynn_forever.md", role = "trainer", tier = "quest",
  communities = { "northshire" }, temper = { "gruff" }, values = { "practical", "loyal" },
  notices = { "class", "pet", "race" },
  impression = {
    first = "He speaks of kobolds with contempt and grudging respect for their nerve.",
    third = "{name} met Tordrin Sternblade, the dwarf who trains the hunters at Northshire Abbey.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, it's you, an' I'm right glad. Come in, an' tell me how many kobolds ye've chased off since I saw ye last." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Wot kin I do fer ye? Speak up, an' be quick, for I've had a kobold yellin' in me ear all mornin', an' ye're no' much better." },
    { id = "g_hunter", when = { class = "HUNTER" }, text = "Wot kin I do fer ye? Speak up, {g:lad|lass}, I've had a kobold yellin' in me ear all mornin'." },
    { id = "g_other", when = { ["not"] = { class = "HUNTER" } }, text = "Wot kin I do fer ye? I'm no use to ye unless ye've a bow on yer back, mind." },
    { id = "g_letter", when = { questActive = TODO_QUEST("A Scribbled Letter") }, text = "Got a letter fer me, have ye? Hand it over, an' let's see if I can read the scrawl." },
    { id = "g_hunting", when = { questActive = TODO_QUEST("Shhh! We're Hunting Kobolds") }, text = "Shhh! Quiet, now! Ye'll never sneak up on a kobold makin' that much noise." },
  },

  notice = {
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "A dwarf! Well, there's a sight fer sore eyes. It's all humans up here, an' none o' them can hold their drink." },
    { id = "n_pet", cat = "pet", when = { class = "HUNTER", pet = { type = "Beast" } },
      text = "That's a fine beast ye've got there. {pet}, is it? Feed it right an' it'll never let ye down." },
  },

  start = "hello",
  nodes = {
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true, text = "I'm Tordrin Sternblade, hunter o' Ironforge, teachin' the young ones here how to track an' shoot an' keep their heads. The Abbey's got its priests an' its warriors, an' now it's got me." },
        { id = "h_letter", tags = { "news" }, when = { questRecent = { TODO_QUEST("A Scribbled Letter"), days = 1 } },
          text = "So ye've come to learn the hunter's way, an' brought a scrap o' paper to prove it. Good! There's no better teacher than a kobold that bites, an' Northshire's full o' them." },
        { id = "h_before", when = { class = "HUNTER", questBefore = TODO_QUEST("Shhh! We're Hunting Kobolds") },
          text = "First lesson's a quiet one. Ye don't charge in, ye don't shout, ye find yer quarry an' ye let it lead ye. An' the quarry, as it happens, is kobolds." },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("Shhh! We're Hunting Kobolds") },
          text = "Keep low an' keep quiet. A kobold'll yell for its friends the moment it sees ye, so let it go about its business an' watch where it goes." },
        { id = "h_follow", tags = { "news" }, when = { questRecent = { TODO_QUEST("Follow That Kobold!"), days = 3 } },
          text = "Ye followed the wee rat all the way an' it never saw ye. That's the first thing a hunter learns, an' the last thing most forget." },
        { id = "h_dwarf", when = { race = "Dwarf" },
          text = "Ye'll be wonderin' what a dwarf's doin' teachin' humans in Elwynn. Ironforge has hunters to spare, an' Stormwind asked nicely, so here I am." },
      },
      again = {
        { id = "h_again", text = "Aye? Wot else?" },
        { id = "h_again2", text = "Spit it out, then, but keep it quiet, mind." },
      },
      choices = {
        { text = "What brings a dwarf to Northshire?", next = "dwarf" },
        { text = "What's the use of hunting kobolds quietly?", next = "quiet" },
        { text = "What's the first thing a hunter learns?", next = "lesson" },
        { text = "What do you make of the kobolds?", next = "kobolds" },
        { text = "What do you think of my {pet}?", next = "pet", when = { class = "HUNTER", pet = { type = "Beast" } } },
        { text = "I seek training in the ways of the Hunter.", next = "BUSINESS", when = { class = "HUNTER" } },
        { text = "Where does the road go after Northshire for a hunter?", next = "hp", when = { class = "HUNTER" } },
        { text = "Not many humans become hunters, do they?", next = "hp_rare", when = { race = "Human", class = "HUNTER" } },
        { text = "I'll let you get on.", next = "END" },
      },
    },
    hp = {
      hub = true,
      lines = {
        { id = "hp_default", text = "Down tae Goldshire, an' Josephine Carson, who'll set ye tae tame yer first beasts once ye've ten seasons on ye. Before then ye learn the Monkey an' the Serpent Sting an' how tae track, an' ye learn 'em on kobolds, for there's nothin' in Northshire that won't teach ye somethin'." },
        { id = "hp_tamed", when = { questDone = TODO_QUEST("Taming the Beast") }, text = "Ye've been tae Josephine an' come back wi' a beast, I see, an' a fine one. The road's long from here, but ye've the start o' it right." },
      },
      again = { { id = "hp_again", text = "Aye? Wot else? Quietly." } },
      choices = {
        { text = "What should I learn first?", next = "hp_first" },
        { text = "Why does a hunter need a beast?", next = "hp_why" },
        { text = "Can we turn to something else, Tordrin?", next = "hello" },
      },
    },
    hp_first = {
      lines = { { id = "hpf_default", text = "The Aspect o' the Monkey, so the wolves miss ye more than they hit, an' a Serpent Sting on every kobold ye shoot, for it keeps 'em bleedin' while ye reload. An' Track Beasts, all the time, even when ye think there's nothin' tae track." } },
      choices = {
        { text = "I'll learn them all here.", next = "BACK", reply = "Good, an' come back an' show me.", fx = { trait = { cautious = 1 } } },
        { text = "I'd rather learn by doing.", next = "BACK", reply = "Then do, an' come back when ye've bitten off more than ye can chew.", fx = { trait = { brave = 1 } } },
      },
    },
    hp_why = {
      lines = { { id = "hpw_default", text = "Ye cannae shoot an' be bitten at the same time, can ye? A beast takes the bitin' for ye. In return ye feed it an' mend it an' never leave it behind; that's the bargain, an' the ones who break it dinnae stay hunters long." } },
      choices = {
        { text = "That's a fair bargain. I'll keep it.", next = "BACK", reply = "Aye, I believe ye will.", fx = { align = { light = 1 } } },
        { text = "Sounds like the beast gets the worse end.", next = "BACK", reply = "Sometimes it does, an' that's why ye owe it so much.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hp_rare = {
      lines = { { id = "hpr_default", text = "Not many, no, which is why the Abbey sent for a dwarf. Humans have hunted wi' bows for ages, but keepin' a beast at yer side was always a dwarf's an' an elf's way, an' now Stormwind wants its own, so here ye are an' here I am." } },
      choices = {
        { text = "Then I'll be one of the first.", next = "BACK", reply = "Ye will, an' one day ye'll be teachin' the next lot.", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    dwarf = {
      lines = {
        { id = "dw_default", text = "Stormwind's always been short o' good hunters, an' Ironforge has more than it can feed. So when the Abbey asked, a few of us came down from the mountain to teach, an' I drew Northshire." },
        { id = "dw_human", when = { race = "Human" }, text = "Your folk were never much for huntin' with beasts. Swords an' horses an' knights, aye, but not a bow an' a bear at yer side. That's changin', an' I'd sooner teach ye meself than leave it to some fool who'll get ye mauled." },
      },
      choices = {
        { text = "Do you miss the mountain?", next = "dwarf_miss" },
        { text = "What do you think of humans?", next = "dwarf_humans" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    dwarf_miss = {
      lines = {
        { id = "dm_default", text = "Aye, every night when the sun goes down an' there's no forge-light to read by. Dun Morogh's cold an' clean, an' Elwynn's warm an' wet, an' I've not been dry since I came." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    dwarf_humans = {
      lines = {
        { id = "dh_default", text = "Good folk, mostly, if a bit soft an' loud. They pray more than they drink, which is backwards, but they stood with us in the war, an' a dwarf doesnae forget that." },
      },
      choices = {
        { text = "Humans and dwarves should stand together always.", next = "BACK", reply = "Aye, that's my thinkin' too, an' it's why I'm out here teachin' human lads to shoot straight. Ironforge an' Stormwind are stronger together, an' the Horde knows it.", fx = { align = { order = 1 } } },
        { text = "Every people should look after their own first.", next = "BACK", reply = "Nae, friend, that's how ye lose wars. If the Alliance had looked after its own first, there'd be orcs drinkin' in Ironforge right now, an' I'd rather not picture it.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    quiet = {
      lines = {
        { id = "qu_default", text = "Think on it, lad. A kobold that sees ye will yell, an' a kobold that yells brings twenty more. But one that doesnae see ye will walk straight back to its friends, an' show ye exactly where they're hidin'." },
      },
      choices = {
        { text = "So we follow it home.", next = "quiet_follow" },
        { text = "Wouldn't it be simpler just to kill it?", next = "quiet_kill" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    quiet_follow = {
      lines = {
        { id = "qf_default", text = "That's the whole lesson, right there. Patience gets ye more than an arrow ever will, an' if ye can follow a kobold without bein' seen, ye can follow anythin'." },
      },
      choices = {
        { text = "Patience wins the hunt.", next = "BACK", reply = "Ye're learnin' faster than most of the lads I get, an' that's the truth. Keep that in yer head an' ye'll come home from more hunts than ye don't.", fx = { align = { order = 1 } } },
        { text = "Patience is fine. Speed wins more.", next = "BACK", reply = "Speed gets ye a fine view o' the beast's backside as it runs off. Come back an' tell me that after ye've chased a stag through a whole forest.", fx = { align = { order = -1 } } },
      },
    },
    quiet_kill = {
      lines = {
        { id = "qk_default", text = "Then ye've got one dead kobold an' no idea where the rest are. Kill the first rat ye see an' the nest stays full; follow it home an' ye can clear the lot." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    lesson = {
      lines = {
        { id = "le_default", text = "To keep quiet an' watch. Then to shoot straight, then to tame a beast an' keep it. But the watchin' comes first, an' it's the hardest, because every young hunter wants to loose an arrow." },
        { id = "le_tame", when = { class = "HUNTER", minLevel = 10 }, text = "Ye're past the first lessons now. Ye'll want a beast o' yer own next, an' there's a trainer in Goldshire who'll see to that: Josephine Carson, sharp as a knife an' twice as pointed." },
      },
      choices = {
        { text = "Tell me about Josephine Carson.", next = "josephine", when = { class = "HUNTER" } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    josephine = {
      lines = {
        { id = "jo_default", text = "Good hunter, an' a better teacher, but she's no patience for fools. If ye go to her, go knowin' what ye're about, or she'll send ye packin' with yer ears ringin'." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    kobolds = {
      lines = {
        { id = "ko_default", text = "Vermin, but clever vermin. They've candles on their heads an' no sense in them, but they dig like miners an' they'll defend a tunnel to the last rat. I've seen worse foes, but not many more stubborn.", fx = { learn = { "kobolds" } } },
      },
      choices = {
        { text = "They're only trying to survive, same as us.", next = "BACK", reply = "True enough, an' so's a wolf, but I'll still not let a wolf into the pen. They chose to fight for that mine, an' the miners have bairns to feed.", fx = { align = { light = 1 } } },
        { text = "Vermin is vermin. Clear them out.", next = "BACK", reply = "That's the job, but don't go in thinkin' it'll be easy. Clever vermin have killed better hunters than ye, so mind yer back in them tunnels.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    pet = {
      lines = {
        { id = "pt_default", text = "{pet}'s got a good eye an' a steady way o' standin'. Treat it right, feed it well, an' never leave it behind, an' it'll stand between ye an' the worst the world can throw." },
      },
      choices = {
        { text = "I won't let {pet} down.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "Born in Dun Morogh, hunted rams an' bears in the snow, an' came down to Elwynn when Stormwind asked fer teachers." } },
    advice = { { id = "tp_ad", text = "Watch first, shoot second. An' feed yer beast before ye feed yerself." } },
    _none = { { id = "tp_none", text = "Couldnae tell ye. Ask one o' the Brothers; they know everythin' an' they'll tell ye twice." } },
  },
}

---------------------------------------------------------------------------
-- Ormin Pelford: lost a wagonload of supplies in the river below Eastvale.
---------------------------------------------------------------------------
P:NPC {
  key = "ormin", id = TODO_NPC("Ormin Pelford"), name = "Ormin Pelford",
  bible = "bibles/elwynn_forever.md", role = "questgiver", tier = "quest",
  communities = { "eastvale" }, temper = { "anxious" }, values = { "hardworking", "honest" },
  notices = { "class" },
  impression = {
    first = "He is apologetic about everything, even the weather.",
    third = "{name} met Ormin Pelford, who lost the Eastvale logging camp's tools in the river.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "It's you! Oh, thank goodness, for you're the only good news I've had in weeks, and you always are." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh. It's you. I'm still working out how to tell the camp about the tools, so if you could leave me to it, I'd be grateful." },
    { id = "g_default", when = { ["not"] = { questDone = TODO_QUEST("Downstream") } }, text = "Oh, hello. Don't mind me, I'm only standing here working out how to tell the camp I've lost their tools." },
    { id = "g_back", when = { metBefore = true }, text = "Thank the Light, it's you! Please tell me you've come with good news, I've had none all week." },
    { id = "g_active", when = { questActive = TODO_QUEST("Downstream") }, text = "Did you find the supplies? I've been watching the river all day, in case anything else floats past." },
    { id = "g_done", when = { questDone = TODO_QUEST("Downstream") }, text = "There's the hero of the riverbank! Still damp, or have you dried out yet?" },
  },

  notice = {
    { id = "n_shaman", cat = "class", when = { class = "SHAMAN" },
      text = "You're a shaman, aren't you? I don't suppose you could ask the river nicely to give my things back." },
  },

  start = "hello",
  nodes = {
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true, when = { ["not"] = { questDone = TODO_QUEST("Downstream") } }, text = "I'm Ormin Pelford, and I haul supplies from the trading post to Eastvale's logging camp, and I've done it a hundred times without a scratch. Today the wagon tipped, and everything went into the river." },
        { id = "h_before", when = { questBefore = TODO_QUEST("Downstream") },
          text = "By the time I'd got the wagon upright, the axe and the saw and the toolbox were already floating off downstream. Between the murlocs and the wolves down there, I don't stand a chance of getting them back on my own." },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("Downstream") },
          text = "An axe, a saw and a toolbox, all waterlogged by now, I expect. Follow the river down and watch for murlocs, they'll have pulled anything shiny out of the water." },
        { id = "h_recent", tags = { "news" }, when = { questRecent = { TODO_QUEST("Downstream"), days = 3 } },
          text = "You look a bit damp. Sorry about that, but the camp's got its tools back and nobody's any the wiser. I owe you, and I won't forget it." },
        { id = "h_done", when = { questDone = TODO_QUEST("Downstream") },
          text = "I've tied everything down twice since then, and I take the ford slow now. The loggers laugh at me, but they've not lost a saw since." },
      },
      again = {
        { id = "h_again", text = "I'm in no hurry to face the camp, so stay and talk." },
        { id = "h_again2", text = "Sorry, it's better than standing here staring at the water. What is it?" },
      },
      choices = {
        { text = "How did the wagon tip over?", next = "wagon" },
        { text = "What's down the river?", next = "river" },
        { text = "Tell me about the logging camp.", next = "camp" },
        { text = "What's this trading post?", next = "post" },
        { text = "I'll find your supplies.", next = "BUSINESS", when = { questBefore = TODO_QUEST("Downstream") } },
        { text = "I've brought back your tools.", next = "BUSINESS", when = { questActive = TODO_QUEST("Downstream") } },
        { text = "What's your horse called?", next = "e3_horse" },
        { text = "Is there no bridge over the river?", next = "q7_ford" },
        { text = "You apologise a great deal, Ormin.", next = "q7_sorry" },
        { text = "Good luck with the camp.", next = "END" },
      },
    },

    wagon = {
      lines = {
        { id = "wg_default", text = "The ford was higher than I've ever seen it, and the horse shied at something in the water. I pulled the wrong way, the wheel caught a rock, and over she went, me and all." },
      },
      choices = {
        { text = "Something in the water?", next = "wagon_water" },
        { text = "Accidents happen. It's not your fault.", next = "wagon_fault", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "You should own up to the camp before they find out.", next = "wagon_fault", fx = { align = { honor = 1 } } },
      },
    },
    wagon_water = {
      lines = {
        { id = "ww_default", text = "A murloc, I'm almost sure, though I only saw a flash of green and heard that awful gurgling noise. They've come up the river from the lake, the camp says, and they're getting bolder.", fx = { learn = { "murlocs_east" } } },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    wagon_fault = {
      lines = {
        { id = "wf_default", text = "Maybe you're right, and maybe the camp would understand. But a hauler who loses his load doesn't keep his work for long, and I've a family in Goldshire who like to eat." },
      },
      choices = {
        { text = "Then let's get it back before anyone notices.", next = "BACK" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    river = {
      lines = {
        { id = "rv_default", text = "Murlocs in the shallows and wolves along the banks, and not much else besides reeds and mud. A man with a wagon and a bad back stands no chance, but you seem like the hardy sort." },
      },
      choices = {
        { text = "What's driving the murlocs upriver?", next = "river_murlocs" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    river_murlocs = {
      lines = {
        { id = "rm_default", text = "Nobody knows. The farmers say they've always been in the lake, but they never came this far before. Some say they've been pushed out by something worse, and I don't like to think what." },
      },
      choices = {
        { text = "Someone should drive them back to the lake.", next = "BACK", reply = "I'd be grateful, truly, and so would my horse. Every crossing past that river feels like I'm daring them to come up out of the reeds.", fx = { align = { light = -1 } } },
        { text = "Leave them be. They were here first.", next = "BACK", reply = "Here first or not, they spooked my horse and cost the camp its tools. It's easy to be generous when it's somebody else's saw at the bottom of the river.", fx = { align = { light = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    camp = {
      lines = {
        { id = "cp_default", text = "Eastvale's loggers cut the timber Stormwind's been rebuilding with since the war, and it's hard work. They go through axes and saws like bread, and they rely on me to bring new ones.", fx = { learn = { "eastvale" } } },
      },
      choices = {
        { text = "Will they be angry with you?", next = "camp_angry" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    camp_angry = {
      lines = {
        { id = "ca_default", text = "Not angry, exactly, but they'll never let me forget it. Loggers have long memories for a laugh, and I'll be Ormin the Swimmer for the rest of my days." },
        { id = "ca_done", when = { questDone = TODO_QUEST("Downstream") }, text = "They never found out, thanks to you. Well, the axe still had a bit of river weed on it, but I told them I'd been cleaning it." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    post = {
      lines = {
        { id = "po_default", text = "It's where I pick up the camp's supplies, a good ride from here. It's always busy, with traders and wagons coming and going, and I've never had a problem there. It's the road back that's the trouble." },
      },
      choices = {
        { text = "Is the road dangerous?", next = "post_road" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    post_road = {
      lines = {
        { id = "pr_default", text = "Worse every season. There's wolves and gnolls, and the odd fellow in a red bandana watching from the trees. I keep my head down and my horse moving, and most days that's enough." },
      },
      choices = {
        { text = "Stormwind should patrol these roads.", next = "BACK", reply = "I'll say so to anybody who'll listen. A few more guards on the road would do more good than all the posters in Goldshire.", fx = { align = { order = 1 } } },
        { text = "Carry a weapon. Don't wait for the guard.", next = "BACK", reply = "I've a cudgel under the seat for that very reason, though I've never had the stomach to swing it. Still, maybe the next fellow in a bandana won't know that.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    e3_horse = {
      lines = {
        { id = "e3_horse_l0", text = "Bluebell, and she's the gentlest mare in Elwynn until something green comes out of the water, and then she's the fastest. She's in the paddock behind the trading post resting her nerves, and frankly mine could do with a rest too." },
      },
      choices = {
        { text = "You can't blame her for a murloc.", next = "e3_horse2" },
        { text = "Bluebell's a lovely name.", next = "BACK" },
      },
    },
    e3_horse2 = {
      lines = {
        { id = "e3_horse2_l0", text = "I don't, not one bit, and I've told her so, and brought her an apple to prove it. Only the loggers will want to know why the load's late, and I can hardly tell them the horse saw a fish." },
      },
      choices = {
        { text = "Tell them the truth anyway. Something else.", next = "BACK" },
        { text = "The loggers would laugh, I'd wager.", next = "BACK" },
      },
    },
    q7_ford = {
      lines = {
        { id = "q7_ford_l0", text = "There was a footbridge, but it washed out last spring, and a wagon wouldn't have fitted on it anyway. Stormwind keeps promising a stone bridge, and every year the clerk says the masons are wanted elsewhere." },
      },
      choices = {
        { text = "Where have the masons gone?", next = "q7_ford2" },
        { text = "A ford's a poor road for a heavy wagon.", next = "BACK", reply = "A poor one, and I've the wet boots to prove it." },
      },
    },
    q7_ford2 = {
      lines = {
        { id = "q7_ford2_l0", text = "West, mostly, the ones who were never paid for the city, and they're not building anything there but trouble. So the ford it is, and I take it slow, and I've stopped asking the clerk." },
      },
      choices = {
        { text = "The kingdom pays for what it cheated.", next = "BACK" },
        { text = "Slow and steady at the ford, then. Something else.", next = "BACK" },
      },
    },
    q7_sorry = {
      lines = {
        { id = "q7_sorry_l0", text = "Do I? Sorry. That is, I'm sorry for saying sorry; my mother says I came out of the cradle apologising to the midwife." },
      },
      choices = {
        { text = "Does it ever help you?", next = "q7_sorry2" },
        { text = "You've nothing to apologise for, really.", next = "BACK", reply = "That's kind of you, and I'm sorry I made you say it." },
      },
    },
    q7_sorry2 = {
      lines = {
        { id = "q7_sorry2_l0", text = "The loggers say it's why they trust me with the saws, because a man who's sorry for the rain would never cheat you on a count. I'd rather be trusted than brave, I think, though I'd like to manage both one day." },
      },
      choices = {
        { text = "You might manage both sooner than you think.", next = "BACK" },
        { text = "Trusted is a good thing to be. I've another question.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I'm Goldshire born and a hauler by trade, and this week I'm a man with a very wet wagon." } },
    advice = { { id = "tp_ad", text = "Take the ford slow, and tie your load down twice. I learned that the hard way." } },
    _none = { { id = "tp_none", text = "Oh, I wouldn't know about that. Ask at the logging camp; they know everything that happens along this road." } },
  },
}
