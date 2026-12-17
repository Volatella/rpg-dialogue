-- Adair Gilroy, Librarian, Mage Quarter, Stormwind. Voice: bibles/gilroy.md
-- Sells scrolls (Strength, Intellect, Stamina, Spirit, Agility, Protection). A librarian whose
-- stock is meant to be read once and crumble: the joke he has made peace with, mostly.
local P = RPGDialogueAPI:Pack("rpgd.stormwind")

P:NPC {
  key = "gilroy", id = 1316, name = "Adair Gilroy", title = "Librarian",
  bible = "bibles/gilroy.md", role = "vendor", tier = "major",
  communities = { "stormwind" }, temper = { "fussy", "warm" }, values = { "learning", "patience" },
  likesTone = "polite",
  notices = { "arcane", "learning", "light" },

  impression = {
    first = "His scrolls are all meant to be read once and crumble.",
    third = "{name} met Adair Gilroy, the Mage Quarter's scroll-seller, who copies every scroll he sells by hand and mourns each one a little.",
  },

  greetings = {
    { id = "g_default", text = "Mind the shelves, please, and mind the ink; it's still wet on the top row." },
    { id = "g_back", when = { metBefore = true }, text = "Ah, you again. Come in. You've the look of someone who's run through their last scroll and felt the lack." },
    { id = "g_mage", when = { class = "MAGE" }, text = "A mage, and not an apprentice by the look of you. Good; you'll know not to read a scroll of Intellect aloud in a crowded room." },
    { id = "g_warrior", when = { class = "WARRIOR" }, text = "A warrior. You'll want Strength or Protection, I expect, and you'll want me to skip the reading lesson. I won't." },
    { id = "g_away", when = { away = 14, metBefore = true }, text = "Gone {away}. I'd begun to wonder if you'd found a cheaper scribe, and then I remembered there isn't one." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You've come on well since last time. I can see it in how you stand; the scrolls won't do as much for you now, and I'm glad of it." },
    { id = "g_word_pleased", when = { word = "pleased" }, text = "The Sanctum's apprentices say you've been decent to them. They gossip worse than the Lamb's regulars, but this once I believe them." },
    { id = "g_word_angered", when = { word = "angered" }, text = "I've heard about you from the Sanctum steps. I'll sell you scrolls all the same, because ink doesn't care who buys it, but I'll watch my shelves." },
  },

  notice = {
    { id = "n_dalaran", cat = "arcane", when = { origin = "human_dalaran_stray" },
      text = "You've a Dalaran way of holding your hands. Were you up north before the gates closed? I copied in the Violet Citadel's lower stacks, once, a lifetime ago." },
    { id = "n_mq", cat = "learning", when = { origin = "human_mage_quarter" },
      text = "You grew up in the Quarter, didn't you? I'd swear I sold your mother a scroll of Stamina the winter the canals froze." },
    { id = "n_gnome", cat = "arcane", when = { race = "Gnome", class = "MAGE" },
      text = "A gnomish mage. Your people annotate in the margins in a hand so small I need a lens, and I'll confess I've stolen a few of the better notes." },
    { id = "n_priest", cat = "light", when = { class = "PRIEST" },
      text = "A priest. The Cathedral orders scrolls of Spirit by the dozen and then sends me sermons on the dangers of relying on them." },
  },

  start = "hello",
  nodes = {
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true, text = "Adair Gilroy, librarian. I know, I know: a librarian whose books turn to dust when they're read. Sit down and I'll explain why that's not as mad as it sounds." },
        { id = "h_mage", when = { class = "MAGE" }, text = "A colleague, more or less. You write your spells into your head, and I write mine onto paper for people who can't. Between us we cover most of Stormwind." },
        { id = "h_warlock", when = { class = "WARLOCK" }, text = "You've come up from the Lamb's cellar, haven't you? I can smell the sulphur. I'll sell to you, but please don't touch the vellum with those fingers." },
        { id = "h_rogue", when = { class = "ROGUE" }, text = "A rogue, in a shop full of small, valuable, pocket-sized things. I'll keep both eyes open while we talk, if it's all the same to you." },
        { id = "h_paladin", when = { class = "PALADIN" }, text = "A paladin. You've the Light to lean on, so you'll want my scrolls less than most, but the Silver Hand used to buy Protection by the crate before the war." },
        { id = "h_druid", when = { class = "DRUID" }, text = "A druid. Your people keep their learning in trees and songs, I'm told. I keep mine on paper, and I envy you the trees on a damp day." },
        { id = "h_dwarf", when = { race = "Dwarf" }, text = "A dwarf. Your Explorers' League sends me rubbings from Uldaman with notes like 'whit's this say?' and nothing else, and I love them for it." },
        { id = "h_nelf", when = { race = "NightElf" }, text = "One of the kaldorei. I'd give a year's takings for an hour in your libraries, if you keep any, and I'd give more to know how old your oldest book is." },
        { id = "h_young", when = { maxLevel = 12 }, text = "You're new to the road, I think. Buy one scroll, not five, and learn what it feels like before you rely on it." },
        { id = "h_dalaran_word", tags = { "news" }, when = { minLevel = 30 },
          text = "There's talk Dalaran will open its gates again once the rebuilding's done. If it does, I'll close the shop for a month and go and stand in the Citadel's library till they throw me out." },
      },
      again = {
        { id = "h_again", text = "I've a page drying, so I've a minute." },
        { id = "h_again2", text = "Questions are the only thing in here that don't crumble, so let's have another." },
        { id = "h_again3", text = "The ink's in no hurry, and nor am I." },
      },
      choices = {
        { text = "Do you have a favorite book, Master Gilroy?", next = "gi_fav" },
        { text = "Why call yourself a librarian if you sell everything?", next = "librarian" },
        { text = "How does a scroll actually work?", next = "scrolls" },
        { text = "Where did you learn your trade?", next = "dalaran" },
        { text = "What's the Mage Quarter like to live in?", next = "quarter" },
        { text = "I knew the Citadel too, before the gates closed.", next = "xdalaran", when = { origin = "human_dalaran_stray" } },
        { text = "Would you copy a text the Church wouldn't want copied?", next = "xwarlock", when = { class = "WARLOCK" } },
        { text = "Let me see your scrolls.", next = "BUSINESS" },
        { text = "Good day, Adair.", next = "END" },
      },
    },

    gi_fav = {
      lines = {
        { id = "gif_default", narr = "His face lights up, and he forgets the scroll he was rolling.", text = "Oh, you mustn't ask a librarian that unless you have an afternoon to spare. But if I must choose, it is an old traveler's account of Lordaeron's northern roads, written before the wars. Every inn, every bridge, every kind of bread. Half those places are gone now." },
      },
      choices = {
        { text = "Of all your books, that's the one you keep?", next = "gi_fav_why" },
        { text = "Could I read it?", next = "gi_fav_read" },
        { text = "Some books are too precious to lend to just anyone.", next = "gi_fav_guard", fx = { align = { order = 1 } } },
        { text = "A book nobody reads might as well be ash.", next = "gi_fav_share", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    gi_fav_why = {
      lines = {
        { id = "gifw_default", text = "Nobody writes down what the baker in Andorhal put in his rye. Kings get their histories written, but ordinary things are the first to vanish when a kingdom falls, and this is a record of them." },
      },
      choices = {
        { text = "Now somebody remembers.", next = "BACK", reply = "Yes. I suppose that is why I keep it on the top shelf, where the damp can't get it.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    gi_fav_read = {
      lines = {
        { id = "gifr_default", text = "Here, at this table, with clean hands, and only if you promise not to lick your fingers to turn the pages. I have seen grown paladins do it. I will never recover." },
      },
      choices = {
        { text = "I promise, Master Gilroy.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    gi_fav_guard = {
      lines = {
        { id = "gifg_default", text = "I am glad someone understands. The Royal Library lends to anyone with a seal, and I have seen what comes back. Coffee rings. Pressed flowers. Once, a slice of ham used as a bookmark." },
      },
      choices = {
        { text = "That's a crime against scholarship.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    gi_fav_share = {
      lines = {
        { id = "gifs_default", narr = "He opens his mouth to argue, then closes it again.", text = "That is exactly what my old master in Dalaran used to say, and I hated it then as much as I do now. You may be right, which is very annoying of you." },
      },
      choices = {
        { text = "Then lend it to someone, now and then.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    librarian = {
      lines = {
        { id = "l_default", text = "A library is a place where knowledge waits for someone to need it. Mine just waits a shorter time, and then it's used, and then it's gone, and I make another." },
      },
      choices = {
        { text = "Doesn't it bother you, watching your work crumble?", next = "librarian_crumble" },
        { text = "Do you know Milton Sheaf at the Royal Library?", next = "milton" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    librarian_crumble = {
      lines = {
        { id = "lc_default", text = "Every single time. A good scroll takes me an evening, and a guardsman reads it in the time it takes to sneeze, and then it's ash on his boots. But he walked home that night, so I've decided it was a fair trade." },
      },
      choices = {
        { text = "Knowledge should be kept, Adair, not spent.", next = "librarian_kept", fx = { align = { order = 1 } } },
        { text = "Knowledge that's never used is just paper.", next = "librarian_used", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    librarian_kept = {
      lines = {
        { id = "lk_default", text = "Milton would agree with you, and he'd buy you an ale for saying it. I keep a master copy of every scroll I've ever written, locked up behind the counter, so I'm not quite the vandal I pretend to be." },
      },
      choices = {
        { text = "May I see the master copies?", next = "masters" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    librarian_used = {
      lines = {
        { id = "lu_default", text = "That's very nearly what I tell myself at midnight with cramp in my hand. It sounds better coming from someone else, so thank you." },
      },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    masters = {
      lines = {
        { id = "ms_default", text = "You may not, I'm afraid. Not because I don't trust you, though I don't, but because the masters aren't sealed. Read one and it works just like any other, and then I've lost my only copy." },
        { id = "ms_rogue", when = { class = "ROGUE" }, text = "No, and I'll be moving the box tonight, now that you know there's a box. Nothing personal; it's the profession, not the face." },
      },
      choices = {
        { text = "Fair. I'd rather they stayed safe.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    milton = {
      lines = {
        { id = "mi_default", text = "Milton! Of course. We take supper together on the last day of the month and argue till the inn throws us out. He thinks I'm a butcher of books, and I think he's a jailer of them." },
      },
      choices = {
        { text = "Who's right?", next = "milton_right" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    milton_right = {
      lines = {
        { id = "mr_default", text = "Neither, which is why the suppers have gone on for nineteen years. He came to me once for a scroll of Protection of his own, sheepish as a boy, the night the Defias were rumoured in the Keep. I've never let him forget it." },
      },
      choices = {
        { text = "Milton's right. Books belong on shelves.", next = "BACK", reply = "He'll be delighted to hear it, and insufferable at supper. Do me the kindness of not telling him which of us you sided with.", fx = { align = { order = 1 } } },
        { text = "You're right. Learning is for living people.", next = "BACK", reply = "Thank you, and I'll quote you at Milton next week, though he'll only say the living ought to read more carefully before they cast.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    scrolls = {
      lines = {
        { id = "s_default", text = "It's a spell, written out whole and then held, the way you'd hold a breath. The reading lets it go. The trick is in the holding: a careless hand and the spell leaks out before anyone reads it, and you're left with a very expensive bookmark." },
        { id = "s_mage", when = { class = "MAGE" }, text = "You know the theory better than I do. I'm a copyist, not a theorist: I write the shape of the spell and seal it, and I've sealed perhaps twenty thousand without once understanding why it works." },
      },
      choices = {
        { text = "Which scroll should I buy?", next = "scrolls_which" },
        { text = "Can anyone write one?", next = "scrolls_anyone" },
        { text = "Has one ever gone wrong?", next = "scrolls_wrong" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    scrolls_which = {
      lines = {
        { id = "sw_default", text = "That depends what's going to hurt you. Stamina for the long fights, Protection when something's hitting hard, Spirit if you need to keep going after. Intellect for casters, Strength and Agility for the rest." },
        { id = "sw_warrior", when = { class = "WARRIOR" }, text = "Strength, and Protection when you're the one at the front, which you always are. Stamina if the healer's young. Don't bother with Intellect; I mean that kindly." },
        { id = "sw_rogue", when = { class = "ROGUE" }, text = "Agility, obviously. Protection if you're the sort who gets caught, and you'd better hope you aren't." },
        { id = "sw_caster", when = { class = { "MAGE", "WARLOCK", "PRIEST" } }, text = "Intellect, of course, and Spirit if you're slow to recover between fights. Stamina too, frankly; I've buried more clever people than strong ones." },
      },
      choices = {
        { text = "Then I'll see what you have.", next = "BUSINESS" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    scrolls_anyone = {
      lines = {
        { id = "sa_default", text = "Anyone with a steady hand, a good eye and fifteen years of practice. The Sanctum tried to teach it to apprentices once, to save money. We lost three good tables and an eyebrow." },
      },
      choices = {
        { text = "Then the craft should stay with trained masters.", next = "scrolls_guild", fx = { align = { order = 1 } } },
        { text = "Then teach more people. Fifteen years is too long.", next = "scrolls_guild", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    scrolls_guild = {
      lines = {
        { id = "sg_default", text = "I've an apprentice now, as it happens, a girl from Old Town called Wenna. Her letters are crooked and her seals are perfect, which is the right way round, and I didn't have the heart to send her back to her father's fish stall." },
      },
      choices = {
        { text = "She's lucky to have you.", next = "BACK", fx = { affinity = 1 } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    scrolls_wrong = {
      lines = {
        { id = "swr_default", text = "Once, badly. Years ago I sold a scroll of Strength to a dockhand who read it upside down. He went home stronger and noticeably stupider for the afternoon, and he married the woman he proposed to in that state. They're very happy, last I heard." },
      },
      choices = {
        { text = "That's a fine story. Is it true?", next = "scrolls_true" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    scrolls_true = {
      lines = {
        { id = "st_default", text = "Every word but the upside down. He read it right way up; he was simply that sort of man already. I tell it the other way because it's better for business." },
      },
      choices = {
        { text = "A good lie never hurt anyone.", next = "BACK", reply = "I wouldn't go so far as that, but a good story has sold more Intellect scrolls than any honest description ever has, and the scrolls do work.", fx = { align = { honor = -1 } } },
        { text = "You shouldn't tell customers stories like that.", next = "BACK", reply = "Perhaps not, and my mother would agree with you. But nobody ever bought a scroll of Intellect because it was described accurately.", fx = { align = { honor = 1 } } },
      },
    },

    dalaran = {
      lines = {
        { id = "d_default", text = "In Dalaran, in the lower stacks of the Violet Citadel, copying out lesson-scrolls for apprentices who never once said thank you. I came south after the Second War with a satchel of ink and a letter from a master who's dead now." },
      },
      choices = {
        { text = "What brought you away from Dalaran?", next = "dalaran_why" },
        { text = "What was the Citadel's library like?", next = "dalaran_library" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    dalaran_why = {
      lines = {
        { id = "dw_default", text = "Ink, mostly. Stormwind was rebuilding and had no one to write for it, and Dalaran had more scribes than it had ink. I meant to stay two years. That was a long time ago, and the city kept needing scrolls." },
      },
      choices = {
        { text = "Stormwind's lucky you stayed.", next = "BACK", fx = { affinity = 1 } },
        { text = "Do you ever regret it?", next = "dalaran_regret" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    dalaran_regret = {
      lines = {
        { id = "dr_default", text = "When I heard what happened there, the plague in the north, the walls, the gates closing, I regretted only that I couldn't do anything. Then I went back to work, because Stormwind still needed Stamina scrolls, and I've never been good at grieving any other way." },
      },
      choices = {
        { text = "Work is a good way to grieve.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    dalaran_library = {
      lines = {
        { id = "dl_default", text = "Enormous, and cold, and run by a woman who could hear a page turned wrong from three floors up. I loved it the way you love a stern aunt. They kept books there that would make Milton weep, and a few that ought to have been burned." },
      },
      choices = {
        { text = "Every book deserves keeping, even dangerous ones.", next = "dalaran_danger", fx = { align = { light = -1 } } },
        { text = "Some knowledge should be burned, and rightly.", next = "dalaran_danger", fx = { align = { light = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    dalaran_danger = {
      lines = {
        { id = "dd_default", text = "I've gone back and forth on that all my life. I've copied things I wish I hadn't understood, and I've seen books burned that would have saved lives. I suppose that's why I settled on scrolls. They burn themselves, and nobody has to decide." },
      },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },

    quarter = {
      lines = {
        { id = "q_default", text = "Noisy, for a district full of quiet people. Someone's always testing something, the cobbles are scorched outside the Sanctum, and the Lamb downstairs keeps hours no decent tavern should." },
      },
      choices = {
        { text = "What goes on in the Slaughtered Lamb?", next = "lamb" },
        { text = "Who are your neighbours?", next = "neighbours" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    lamb = {
      lines = {
        { id = "la_default", text = "Drinking, upstairs. Downstairs, things the Sanctum pretends not to know about and the guards are paid not to ask about. I sold their master a scroll once and he paid in coins so cold they frosted my counter." },
        { id = "la_warlock", when = { class = "WARLOCK" }, text = "You'd know better than I would. I only hear the singing on the bad nights, and I don't think it's singing." },
      },
      choices = {
        { text = "The city should shut that cellar down.", next = "lamb_shut", fx = { align = { light = 1 } } },
        { text = "Better they're watched in the city than hidden outside it.", next = "lamb_shut", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    lamb_shut = {
      lines = {
        { id = "ls_default", text = "Perhaps. I'm only a scribe; I sell paper to anyone who can read and doesn't threaten me. But I've started sealing my door with a scroll of my own at night, and I'd not have done that ten years ago." },
      },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    neighbours = {
      lines = {
        { id = "n_default", text = "Mages in towers, alchemists who think a window is something you open after the explosion, and a cat that belongs to nobody and eats with everybody. The cat's the only one I trust." },
      },
      choices = {
        { text = "Does the cat have a name?", next = "cat" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    cat = {
      lines = {
        { id = "c_default", text = "Several. The alchemists call him Ash, the Sanctum calls him Familiar, the guards call him the Captain, and I call him Footnote, because he's always at the bottom of things." },
      },
      choices = {
        { text = "Footnote is the best name.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    xdalaran = {
      lines = {
        { id = "xd_default", text = "Did you? Then you'll remember the smell of the lower stacks, old paper and wet stone and somebody's tea gone cold. I've not smelled it in years, and I'd give a month's takings to." },
      },
      choices = {
        { text = "I miss it too. We'll go back when the gates open.", next = "xdalaran_back", fx = { affinity = 2 } },
        { text = "I don't miss it. The Kirin Tor kept too many secrets.", next = "xdalaran_secrets", fx = { align = { order = -1 } } },
        { text = "The Kirin Tor kept order. We owe them that.", next = "xdalaran_secrets", fx = { align = { order = 1 } } },
      },
    },
    xdalaran_back = {
      lines = { { id = "xdb_default", text = "We will. And when we do, you'll show me where they put the new stacks, and I'll pretend I'm not crying." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    xdalaran_secrets = {
      lines = { { id = "xds_default", text = "They kept secrets, and they kept order, and I've never been sure where one stopped and the other started. A scribe sees the pages, not the hands that lock them away." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },

    xwarlock = {
      lines = {
        { id = "xw_default", text = "No. Not for any price. A scroll holds a spell, and I've no wish to hold one of yours in my hands for a whole evening while I seal it. Buy your Intellect like everybody else." },
      },
      choices = {
        { text = "That's wise of you. Some things shouldn't be copied.", next = "BACK", reply = "Precisely, and I'm glad someone in this Quarter understands it. Go to the trainer for your Intellect, and leave my wax and quills clean.", fx = { align = { light = 1 } } },
        { text = "Your loss. Power's only dangerous in weak hands.", next = "BACK", reply = "Forgive me if I'm not willing to bet my own hands on yours being the strong ones. Good evening.", fx = { affinity = -1, align = { light = -1 } } },
      },
    },
  },

  persuade = {
    admire = {
      success = {
        { id = "s1", text = "Oh, well, that's very kind, and nobody compliments a copyist; they only complain when the ink runs. I shall be insufferable to Milton about it at supper." },
        { id = "s2", text = "You've an eye for a clean hand, then, and that's rarer than you'd think in a quarter full of mages. Thank you; I'll rule my lines straighter all afternoon for it." },
      },
      fail = {
        { id = "f1", text = "That's laid on rather thick, like ink from a pen that wants trimming. I sell scrolls that crumble when they're read, friend, so let's not call it literature." },
        { id = "f2", text = "Hm. The last person who praised my shelves that warmly had a scroll of Agility up his sleeve when he left. I'll thank you and keep counting, if it's all the same to you." },
      },
    },
    taunt = {
      success = {
        { id = "s1", text = "Ha! Well, yes, I do sell books that fall to dust the moment anyone reads them, and I've made the same joke myself for nineteen years. You may stay, since you're funnier than the cat." },
        { id = "s2", text = "That's impudent, and quite fair. I came south from Dalaran for two years and I'm still here blotting my cuffs, so I can hardly object to being laughed at." },
      },
      fail = {
        { id = "f1", text = "I'll thank you not to sneer at honest copying in my own shop. Every one of those scrolls took an evening and a steady hand, which is more than your wit did." },
        { id = "f2", text = "Mind the shelves, mind the ink, and mind your tongue, please, in that order. I've turned apprentice mages out of this shop for less." },
      },
    },
    intimidate = {
      success = {
        { id = "s1", text = "Goodness, there's no need to loom, and please don't lean on the counter, because the top row's still wet. Yes, all right, you shall have what you came about." },
        { id = "s2", narr = "He moves the inkwell out of your reach before he answers.", text = "Very well, very well, you've made your point. I'm a scribe and not a soldier, and I'd rather give way than see a month's copying knocked to the floor." },
      },
      fail = {
        { id = "f1", text = "I trained in the lower stacks of the Violet Citadel, where the books themselves bite. You'll have to do a good deal better than a scowl." },
        { id = "f2", text = "Every scroll behind this counter does something unpleasant if I read it aloud, and I read very quickly. Do stop that, and we'll say no more about it." },
      },
    },
  },
  blurts = {
    { id = "bl1", text = "The warlocks of this city meet in the cellar under the Slaughtered Lamb in the Mage Quarter, and the guards know perfectly well. I've sold them parchment, Light forgive me." },
    { id = "bl2", text = "I left Dalaran because a Kirin Tor magister wanted copies of books he had no business reading. I didn't make them, and I wasn't welcome after that." },
  },
  confides = {
    { id = "cnf_1", text = "The Royal Library lets anyone read its public shelves, but Milton Sheaf keeps the good histories behind his desk for people who ask politely and twice. Ask him about the Second War rolls and watch him light up." },
    { id = "cnf_2", text = "The man who sells cheap scrolls by the canal bridge copies mine badly and seals them with candle wax, and half of them do nothing at all when read. Buy from him only if you enjoy disappointment." },
    { id = "cnf_3", text = "The Slaughtered Lamb's cellar has a second stair that comes up behind the tavern, into the alley by the Mage Quarter's wall. I've seen robed folk use it at midnight, and none of them ever look happy." },
  },
  topics = {
    regard = {
      { id = "rg_1", text = "You're a careful reader, {name}, which is the highest compliment I know how to pay. You take things in properly instead of skimming for the exciting bits." },
      { id = "rg_2", text = "You're good company, the sort I'd invite to supper with Milton if I were brave enough to subject you to him. He'd like you, and he'd lecture you for three hours." },
      { id = "rg_tone", when = { fondness = "tone", tone = "polite" }, text = "You're gentle with old men and old paper, and you'd be amazed how rare that is. I've had customers handle my scrolls like dishrags." },
      { id = "rg_light", when = { alignment = { axis = "light", min = 30 } }, text = "There's a steadiness in you that I associate with the Cathedral's better priests. I find I can write more neatly when you're in the shop, which is absurd, but true." },
      { id = "rg_shadow", when = { alignment = { axis = "light", max = -30 } }, text = "I like you, though I'll admit you smell faintly of the Lamb's cellar some days. I'll say no more about it, because you've never once asked me to copy anything I shouldn't." },
    },
    confide = {
      { id = "cf_1", text = "I keep an unsealed master copy of every scroll I've ever sold, locked behind the counter. If the shop ever burned, that box is the only thing I'd carry out, and possibly the cat." },
      { id = "cf_2", text = "My apprentice Wenna writes the most crooked letters I've ever seen, but her seals are perfect, and a scroll lives or dies by its seal. I've never told her she's better at it than I am." },
      { id = "cf_3", text = "I came south from Dalaran just after the Second War meaning to stay two years, and here I am. I still keep my travelling case packed under the bed, though I couldn't tell you what for." },
    },
    trust = {
      { id = "tr_1", text = "Trust Milton Sheaf with any fact and any book, though not with your afternoon. He has never once told me something untrue, even when I wanted him to." },
      { id = "tr_2", text = "Trust Mazen up at the Academy; he frets, but he's honest to the bone and keeps dangerous books out of dangerous hands. Some of the magisters, I'd trust less." },
      { id = "tr_3", text = "Trust anyone who apologises to a book when they drop it. I've never been wrong about that sort yet." },
    },
    watchout = {
      { id = "wo_1", text = "Watch for anyone selling enchanted texts cheap in the Mage Quarter. A real one costs a scribe weeks, so a cheap one is either false or stolen, and the stolen ones sometimes bite." },
      { id = "wo_2", text = "Watch the Slaughtered Lamb, {name}. I seal my own door with a scroll every night because of what's in that cellar, and I'm not a nervous man by nature." },
      { id = "wo_mage", when = { class = "MAGE" }, text = "If a magister ever asks you to fetch a book from Dalaran's sealed stacks, refuse. I did, once, and it cost me a career, but it was still the right answer." },
    },
    worries = {
      { id = "wy_1", text = "I worry my eyes are going, {name}. Copying is fine work, and lately the letters swim a bit by candlelight, and I haven't told Wenna." },
      { id = "wy_2", text = "I worry that the Academy will close its doors to common folk, the way Dalaran did. Learning locked away goes sour, and I've seen what it turns into." },
      { id = "wy_3", text = "I worry I've sold scrolls of Strength to men who went off to die in Westfall feeling brave for an hour. A scroll can't make anyone clever, and I wish it could." },
    },
    hopes = {
      { id = "hp_1", text = "I hope to see Dalaran open its gates again and let an old scribe walk the Violet Citadel's stacks one more time. I'd only want an afternoon." },
      { id = "hp_2", text = "I hope Wenna takes over the shop one day and does it better than I did. She will, too, once she learns to write in a straight line." },
      { id = "hp_3", text = "I'd like to write a book of my own, one that doesn't crumble when it's read. I've started it four times, and I keep getting distracted by orders." },
    },
    favor = {
      { id = "fv_1", text = "If you find an old book in your travels, don't sell it to a junk merchant; bring it here and let me look. Most are worthless, but now and then one is priceless." },
      { id = "fv_2", text = "Look in on Milton Sheaf at the Library if you pass, and tell him Adair sends his regards and still maintains he's wrong about the Second War dates. It'll make his week." },
    },
    friendship = {
      { id = "fr_1", text = "Of course, {name}, and I don't have many. I have Milton, who argues, and Wenna, who's paid, and the cat, who's indifferent, and now you." },
      { id = "fr_2", text = "Of course I do. Friends are like good parchment, slow to come by and worth looking after properly, and I mean to look after this one." },
      { id = "fr_light", when = { alignment = { axis = "light", min = 40 } }, text = "A friend, and a good one, the sort the Light would approve of, if it bothered with scribes. I've written your name in the margin of my prayer book, which I don't do lightly." },
    },
    never_told = {
      { id = "nt_1", text = "I did make one copy of that forbidden book in Dalaran, for myself, before I refused the magister. I burned it on the road south, unread, and I've never known whether that was wisdom or cowardice." },
      { id = "nt_2", text = "The dockhand in my Strength scroll story lifted one barrel, not a cart, and then he dropped it on his foot. I've told it the grand way so often that you're the first to hear the truth." },
    },
    grievance = {
      { id = "gv1", text = "I copy every scroll by hand, and I don't care to copy them for you. I'm sorry, but that's the plain truth of it." },
      { id = "gv_tone", when = { grudge = "tone" }, text = "You snapped at me as if I were a servant slow with your boots. I'm a scribe, and I take my time because the ink demands it." },
      { id = "gv_wronged", when = { grudge = "wronged" }, text = "You read a scroll aloud in my shop and laughed when it crumbled. That was a week of my work, and you thought it was a joke." },
      { id = "gv_values", when = { grudge = "values" }, text = "You treat learning like a pocketful of tricks, to be used and thrown away. I can't abide that, even in a customer." },
    },
    amends = {
      { id = "am1", text = "Buy a scroll, read it properly, and come back and tell me what it taught you. I'd like that very much." },
      { id = "am_tone", when = { grudge = "tone" }, text = "Speak to me gently, the way you'd handle an old book. I'm a little brittle these days, like most of my stock." },
    },
    spite = {
      { id = "sp1", text = "I think you're the sort who reads the last page first and wonders why nothing makes sense. Please, go and do it somewhere else." },
      { id = "sp_values", when = { grudge = { worst = "values" } }, text = "I think you've never once copied anything out by hand in your life, and it shows in everything you do." },
    },
    _gated = {
      { id = "gt1", text = "That's a story for people I've shared a pot of tea with, and we've not got that far. Stay and talk a while when you next come for scrolls, and we'll see." },
      { id = "gt2", text = "I'd rather not go into that with someone I barely know. It's nothing against you; I'm as careful with my words as I am with my ink." },
    },
    background = { { id = "tp_bg", text = "A scribe from Dalaran's lower stacks who came south to write for a city that had no one. I've been writing ever since." } },
    advice = { { id = "tp_ad", text = "Read the whole scroll before you need it, not while something's chewing on you." } },
    _none = { { id = "tp_none", text = "Not a subject I've copied, I'm afraid. Milton Sheaf at the Royal Library might know, if you can stand the history lesson." } },
  },
}
