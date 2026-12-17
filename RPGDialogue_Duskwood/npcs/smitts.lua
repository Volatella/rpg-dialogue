-- Tavernkeep Smitts, the Scarlet Raven Tavern. Voice: bibles/smitts.md
-- Pours drinks, collects local lore, and has never let the Stalvan murders go.
local P = RPGDialogueAPI:Pack("rpgd.duskwood")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "smitts", id = TODO_NPC("Tavernkeep Smitts"), name = "Tavernkeep Smitts",
  bible = "bibles/smitts.md", role = "innkeeper", tier = "major",
  communities = { "darkshire" }, temper = { "steady" }, values = { "curious", "generous" },
  notices = { "drink", "lore" },

  impression = {
    first = "He keeps the warmest room in Duskwood and admits that's not much.",
    third = "{name} drank at the Scarlet Raven, where Tavernkeep Smitts pours and listens and remembers what the town would rather forget.",
  },

  greetings = {
    { id = "g_op_worgen_cursed", when = { opinion = { topic = "worgen", stance = "cursed" } }, text = "You're the one who thinks the worgen are cursed men. A watcher sat there last night and said the same, sober as a judge, and the whole room went quiet." },
    { id = "g_raven", text = "Welcome to the Scarlet Raven, friend, the warmest room in Duskwood, which isn't saying much." },
    { id = "g_back", when = { metBefore = true }, text = "Back in out of the fog, are you? Your stool's free." },
    { id = "g_home", when = { homeInn = { "Darkshire", "Scarlet Raven Tavern" } }, text = "Home from the woods! Put your boots by the fire and they'll be dry by midnight." },
    { id = "g_indoors", when = { timeOfDay = "night" }, text = "In you come, and shut the door behind you. It's best to stay indoors these nights." },
    { id = "g_away", when = { away = 14 }, text = "Gone {away} and back in out of the fog! Your stool's still free, friend, and the fire's as warm as it ever gets in Duskwood." },
    { id = "g_away_long", when = { away = 60 }, text = "Well, I'd nearly written you into the book of folk who walked into the woods and didn't come back, after {away}. I'm glad to cross that line out." },
    { id = "g_word_pleased", when = { word = "pleased" }, text = "Somebody in town has been speaking warmly of you by my fire, and warm words are rare enough in Darkshire that I remember them." },
    { id = "g_word_deceived", when = { word = "deceived" }, text = "There's talk round the tables that someone swallowed a story of yours whole. I collect stories, friend, so I'll be listening closely to mine." },
  },

  notice = {
    { id = "n_drunk", cat = "drink", when = { drunk = { min = 2 } },
      text = "You've had a few, and that's fine, but stay inside tonight. The last drunk who went walking in Duskwood came back as a ghoul, or rather, he didn't come back at all." },
    { id = "n_book", cat = "lore", when = { bookRead = "The Seven Kingdoms" },
      text = "You read; I can tell, because you looked at my shelf before you looked at my bottles. That's rare in here." },
  },

  start = "hello",
  nodes = {
    op_worgen = {
      lines = {
        { id = "op_worgen_a", text = "Depends how much they've had. Sober, they say wolves, big ones, out of the east woods. Drunk, they say the worgen were men once, cursed by something old, and that's why they howl like they're grieving. You've met them in the trees, so what are they to you?" },
      },
      choices = {
        { text = "Beasts. Whatever they were, kill them before they kill you.", next = "op_worgen_1", fx = { opinion = { worgen = "beasts" }, align = { light = -1 }, trait = { stern = 1 } } },
        { text = "Cursed men. Somebody should be trying to cure them.", next = "op_worgen_2", fx = { opinion = { worgen = "cursed" }, align = { light = 1 }, trait = { kind = 1 } } },
        { text = "Cursed or not, they're a threat. Pity them from behind a wall.", next = "op_worgen_3", fx = { opinion = { worgen = "cursed" }, trait = { cautious = 1 }, affinity = 1 } },
        { text = "My people woke something in those woods. The Scythe was ours.", next = "op_worgen_4", when = { race = "NightElf" }, fx = { opinion = { worgen = "cursed", night_elves = "responsible" }, affinity = 2 } },
        { text = "I'd rather not think about them, Smitts.", next = "BACK" },
      },
    },
    op_worgen_1 = {
      lines = { { id = "op_worgen_r1", text = "That's the sober answer, and it's kept a lot of watchers alive. Have a drink anyway; you'll need one if you ever hear them up close." } },
      choices = { { text = "I'd like to talk about something else, Smitts.", next = "BACK" } },
    },
    op_worgen_2 = {
      lines = { { id = "op_worgen_r2", text = "The drunk ones say so, and I've always liked the drunk ones better. If anybody ever finds a cure, I'll pour for them free until the barrel's dry." } },
      choices = { { text = "Let me ask you about something else, Smitts.", next = "BACK" } },
    },
    op_worgen_3 = {
      lines = { { id = "op_worgen_r3", text = "Behind a wall and a stout door, and a lamp in the window. You'd make a fine Darkshire citizen; you've already got the habits." } },
      choices = { { text = "I have another question for you, Smitts.", next = "BACK" } },
    },
    op_worgen_4 = {
      lines = { { id = "op_worgen_r4", text = "Was it, now? Then you're the first to stand at my bar and own a piece of it. Sit down; that one's worth a whole evening, and I'll not charge you for the listening." } },
      choices = { { text = "Can we turn to something else, Smitts?", next = "BACK" } },
    },
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "It wants to forget the dead, the worgen and the missing, and I write them all down so it can't." } },
      choices = {
        { text = "Keep the room warm, Smitts. People need it.", next = "BACK", reply = "I will, as long as there's wood for the fire and ale in the cellar. It's not much of a light in this wood, but it's what we have.", fx = { align = { honor = 1 } } },
        { text = "Forget it all, Smitts. Remembering only hurts you.", next = "BACK", reply = "Maybe it does, but forgetting is how this town lets things happen twice. Someone has to keep the names, and I'm stubborn enough.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "The ones who didn't come back, mostly, and the ones who might not tomorrow. I keep a record of every name, because somebody should, and a warrior who drinks with them might keep a few names off my list." } },
      choices = {
        { text = "Then I'll patrol with them, and keep your list short.", next = "BACK", reply = "Then I'll raise a cup tonight and drink to an empty list. That'd be a sight worth seeing in this tavern.", fx = { align = { light = 1 } } },
        { text = "I drink to forget, Smitts. Not to remember.", next = "BACK", reply = "You're in the wrong town for that, friend. Duskwood remembers whether you want it to or not.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind, Smitts.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Every night, and I've heard of worgs as big as a cart and spiders that could swallow a horse whole. Some of those tales are true, mind, which is the worst part of keeping a tavern in Duskwood." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Every night, and some of the tales of cart-sized worgs and horse-swallowing spiders are true, which is the worst part. Your {pet} looks steadier than most of my customers, {class}, and it doesn't ask for credit, which makes it my favourite already." },
      },
      choices = {
        { text = "I'll tell only what's true. The town's frightened enough.", next = "BACK", reply = "A hunter who doesn't stretch the tale, the rarest thing that's ever sat at my bar. The regulars will be disappointed.", fx = { align = { honor = 1 } } },
        { text = "A good tale's worth a drink, true or not.", next = "BACK", reply = "Ha, you'll fit in at my bar, then, and I'll start the bidding. Just don't tell them the spider was any bigger than a horse.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else, Smitts.", next = "BACK" },
      },
    },
    xmage = {
      lines = { { id = "xma_default", text = "Not much, since the last one through here asked about Karazhan and went up the pass, and nobody's seen him since. Drink your juice and don't follow him, and you'll be my favourite sort of mage." } },
      choices = {
        { text = "I'll not chase ghosts without good reason.", next = "BACK", reply = "Good, then you'll live to be my favourite sort of mage. That pass has eaten wiser heads than yours.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Karazhan's secrets are worth the risk.", next = "BACK", reply = "They were worth it to the last one, too, and we never found his boots. I'll put your name next to his, just in case.", fx = { align = { order = -1 } } },
        { text = "What's the darkest story in your record, Smitts?", next = "murders" },
      },
    },
    xlock = {
      lines = { { id = "xlo_default", text = "Morbent Fel's name gets whispered at the bar more nights than not, and I pour a little faster when it does. If you're asking because you mean to stop him, I'll tell you what I hear, and if you're asking for another reason, I'll pour you a juice." } },
      choices = {
        { text = "To stop him. Fel's work ends here.", next = "BACK", reply = "Then I'll tell you everything I've heard, and pour it neat. Fel's name has been spoken too long at this bar.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "To learn from him, before he's gone.", next = "BACK", reply = "I'll pour you a juice, then, and I'll not say another word. Some knowledge stays in Duskwood for good reason.", fx = { align = { light = -1 } } },
        { text = "What rumours are going round?", next = "rumors" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "I want an answer, and I've stopped being sure that's the same thing. Haggard, who ran the Guard back then, thought justice would let us both sleep, but whoever did it is long gone, and I still don't sleep." } },
      choices = {
        { text = "Then I'll find you the truth and face whoever it names.", next = "BACK", reply = "Do that, and I'll know whether I've been right all these years or just stubborn. Either way, I'll owe you.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Some truths are better left buried, Smitts.", next = "BACK", reply = "Maybe, but they've been buried long enough and I still don't sleep. I'd rather know, whatever it costs me.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else, Smitts?", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Who went in and who came back, and what they said they saw, even when it makes no sense. Someday somebody in Stormwind will want to know how this wood went wrong, and I mean to have the answer in my book." } },
      choices = {
        { text = "Keep writing. Someone must remember what happened here.", next = "BACK", reply = "I will, as long as I've ink and breath. Someday someone will read it and understand what we went through.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Some things are better forgotten, Smitts.", next = "BACK", reply = "They are, for those who can manage it. I can't, so I write it down instead and pour the drinks.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "A paladin. Sit, and I'll tell you about the murders, because I've told everyone else and none of them carried a hammer." },
        { id = "h_default", text = "The name's Smitts. I pour, I listen, and I keep a record of what this town would rather forget, because somebody should." },
        { id = "h_haggard", key = true, when = { heardLine = "haggard.h_raven" },
          text = "Haggard asked after me, did he, the old goat? He and his lads used to fill that corner every night, so tell him I still keep his mug." },
        { id = "h_inquire", tags = { "news" }, when = { questActive = TODO_QUEST("Inquire at the Inn") },
          text = "A shadowy figure writing in a book, in my tavern? I remember him, all right: a jumpy fellow who left in a hurry and never paid." },
        { id = "h_shadowy", when = { questActive = TODO_QUEST("Finding the Shadowy Figure") },
          text = "He went to Raven Hill, last I heard. Nobody goes to Raven Hill on purpose, which is probably why he did." },
        { id = "h_stalvan", when = { questActive = TODO_QUEST("The Legend of Stalvan") },
          text = "Those are the mud-stained pages from the murders, in a hand I could never match to anyone. Haggard and I spent a whole season on them, so if you can finish it, finish it." },
        { id = "h_juice", when = { questActive = TODO_QUEST("Zombie Juice") },
          text = "Zombie juice, for the hermit? That's strong stuff, and I wouldn't drink it myself, but he swears it's for his garden." },
        { id = "h_rot", when = { questActive = TODO_QUEST("Gather Rot Blossoms") },
          text = "Rot blossoms grow inside the skulls of the walking dead. Don't ask me how I know that; I read it, I swear I read it." },
        { id = "h_skyborne", when = { race = "Skyborne" },
          text = "You're the first of the sky people to sit at my bar. Tell me something true about your folk and I'll write it in my book, though only what you'd not mind me knowing." },
        { id = "h_priest", when = { class = "PRIEST" },
          text = "Sit near the fire, {g:Brother|Sister}. My regulars talk easier when someone's listening who isn't me." },
        { id = "h_case", when = { metBefore = true }, text = "I spent the night with my old notes again. There's never anything new in them, but I read them anyway, same as every night." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "A warrior. I'll pour you something, but you'll drink it with your back to the wall like everyone else in here, because that's how Darkshire drinks." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "A hunter, and your beast is welcome by the fire, so long as it doesn't drink from the bucket under the bar, because that's for washing." },
        { id = "h_druidcl", when = { race = "NightElf", class = "DRUID", faction = "Alliance" }, text = "A druid. I'll write you down, if you don't mind, because I note everyone who walks in out of that forest, and a night elf is a first." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "A shaman. I pour, listen, and remember what Darkshire wants to forget. Your spirits must do the same." },
      },
      again = {
        { id = "h_again", text = "Can I do more for you? I've a long memory and a short queue." },
        { id = "h_again2", text = "The fog's bad for trade, so I've time." },
        { id = "h_again3", when = { timeOfDay = "night" }, text = "Ask away, since nobody's leaving before dawn anyway." },
      },
      choices = {
        { text = "Why do you stay in Darkshire, with all its dangers?", next = "sm_stay" },
        { text = "A drink, please.", next = "BUSINESS" },
        { text = "What does this town want to forget?", next = "murders" },
        { text = "Heard anything?", next = "rumors" },
        { text = "Who drinks here these days?", next = "regulars" },
        { text = "I found your jumpy writer.", next = "jitters", when = { questDone = TODO_QUEST("Finding the Shadowy Figure") } },
        { text = "Your regulars look like they could use a blessing.", next = "priest", when = { class = "PRIEST" } },
        { text = "Was it Mistmantle? Be honest with me.", next = "suspect", when = { topicKnown = "stalvan" } },
        { text = "That juice you sent the hermit...", next = "juice", when = { questDone = TODO_QUEST("Juice Delivery") } },
        { text = "People tell barkeeps things. Tell me what they don't say.", next = "rogue", when = { class = "ROGUE" } },
        { text = "You serve dwarven stout here, I hope.", next = "dwarf", when = { race = "Dwarf" } },
        { text = "A gnome in Darkshire must turn a few heads.", next = "gnome", when = { race = "Gnome" } },
        { text = "What does Darkshire make of mages, Smitts?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "What do the Watch talk about over a drink, Smitts?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "I'd wager hunters tell tall tales in here, Smitts.", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "People talk to you, Smitts. Any of them talk about necromancers?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "You still want justice for those murders, I'd wager.", next = "xapala", when = { class = "PALADIN" } },
        { text = "What do you write down about the forest, Smitts?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "What does Darkshire want to forget, Smitts?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Just warming up.", next = "END" },
      },
    },

    sm_stay = {
      lines = {
        { id = "sms_default", narr = "He sets down the mug he was polishing and looks out the window at the dark trees.", text = "Folk have asked me that every year since the forest turned. Truth is, the Raven's the only warm light some of these people see between dusk and dawn. If I bolt the door and run for Goldshire, who keeps the fire going for the Night Watch?" },
      },
      choices = {
        { text = "Have you ever thought about leaving?", next = "sm_st_leave" },
        { text = "What keeps the town together?", next = "sm_st_town" },
        { text = "Someone has to hold the line. Good on you.", next = "sm_st_hold", fx = { align = { order = 1 } } },
        { text = "No tavern's worth dying for. You should go.", next = "sm_st_go", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    sm_st_leave = {
      lines = {
        { id = "smsl_default", text = "Once. The winter the worgen came right up to the bridge. I had the cart packed and the barrels loaded. Then the Watch came in half frozen, and I unloaded the barrels and poured them each a mug on the house. Never packed the cart again." },
      },
      choices = {
        { text = "That's a fine thing you did.", next = "BACK", reply = "Fine or foolish. Either way, the ale was getting warm.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    sm_st_town = {
      lines = {
        { id = "smst_default", text = "Stubbornness, mostly, and Commander Althea's lamps on every corner. Darkshire's folk are too proud to let a forest chase them off. Mind you, the mayor's no help. He's been afraid of his own shadow since before it was fashionable." },
      },
      choices = {
        { text = "Stubbornness counts for a lot.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    sm_st_hold = {
      lines = {
        { id = "smsh_default", text = "Aye, and that's how I see it too, though I hold it with a tap and a rag instead of a sword. Have a mug on me, friend. Folk who understand are rarer than good cheese around here." },
      },
      choices = {
        { text = "I'll take that mug.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    sm_st_go = {
      lines = {
        { id = "smsg_default", narr = "He chuckles, but there's no humor in it.", text = "You sound like my sister in Stormwind. She writes every month and says the same thing. And every month I write back that the Raven's still open. I suppose that's my answer to you, too." },
      },
      choices = {
        { text = "Then stay safe, Smitts.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    murders = {
      big = true,
      lines = {
        { id = "m_default", key = true,
          text = "A visiting noble family was murdered, years back, when Haggard still ran the Guard. We found pages in the mud but could never tie them to anyone, and it's never sat right with me." },
      },
      choices = {
        { text = "I'll find out who did it.", next = "BACK", fx = { affinity = 2, learn = { "stalvan" }, trait = { curious = 1 } } },
        { text = "Some things stay buried.", next = "buried" },
        { text = "What was on the pages?", next = "murders_pages" },
        { text = "Haggard must have been quite a man, then.", next = "murders_haggard" },
      },
    },
    buried = {
      lines = { { id = "b_default", text = "Not in Duskwood they don't. Nothing stays buried in Duskwood, and that's rather the problem." } },
      choices = { { text = "Fair point.", next = "BACK" } },
    },
    murders_pages = {
      lines = {
        { id = "mp_default", text = "A man's hand, neat and schooled and careful with its letters, going on about tears and blood. We showed it round half the county and nobody knew it." },
      },
      choices = {
        { text = "Schooled. Sounds like a teacher's hand.", next = "murders_teacher" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    murders_teacher = {
      lines = {
        { id = "mt_default", text = "Haggard wondered the same. A clerk could settle it, because Daltry has every signature this town ever put to paper, but nobody thought to ask him then." },
      },
      choices = {
        { text = "Then I'll ask him now.", next = "BACK", fx = { affinity = 2, trait = { curious = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    murders_haggard = {
      lines = {
        { id = "mh_default", text = "Sharp as a tack and twice as stubborn. Last I heard his eyes were going, which is a hard thing for a man who looked at everything." },
      },
      choices = {
        { text = "He still asks after you.", next = "BACK", when = { heardLine = "haggard.h_raven" }, fx = { affinity = 2 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    rumors = {
      lines = {
        { id = "r_default", text = "There are lights at Manor Mistmantle again, the mayor's written another letter, and somebody up at Raven Hill has been buying black thread by the dozen spools." },
      },
      choices = {
        { text = "And the worgen? What do the regulars say about them?", next = "op_worgen" },
        { text = "Thread?", next = "rumors_thread", fx = { trait = { curious = 1 } } },
        { text = "Lights at the manor?", next = "rumors_manor" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    rumors_thread = {
      lines = {
        { id = "rt_default", text = "It's the hermit past the cemetery, a polite old fellow. He's had thread from Madame Eva and asked me about a liquor nobody drinks, but I'm sure it's nothing." },
      },
      choices = {
        { text = "You don't sound sure.", next = "BACK", fx = { trait = { skeptical = 1 }, learn = { "raven_hill" } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    rumors_manor = {
      lines = {
        { id = "rm_default", text = "Manor Mistmantle, north of town, has stood empty for years, and still somebody lights a candle there. The Watch won't go near it after dark, and neither will you, if you've any sense.",
          fx = { learn = { "stalvan" } } },
      },
      choices = {
        { text = "Who lived there?", next = "BACK", fx = { trait = { curious = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    regulars = {
      lines = {
        { id = "rg_default", text = "Watchers after a shift, mostly, who drink slow and say little. Grual feeds them, and Trelayne puts the ones who can't walk home upstairs." },
      },
      choices = {
        { text = "And strangers?", next = "regulars_strangers" },
        { text = "Let me take this in another direction.", next = "BACK", fx = { learn = { "night_watch" } } },
      },
    },
    regulars_strangers = {
      lines = {
        { id = "rs_default", text = "Fewer every year. The last one worth remembering took a room for a few nights, wrote at that end of the bar till dawn, and left owing me." },
      },
      choices = {
        { text = "Where did he go?", next = "strangers_west" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    strangers_west = {
      lines = {
        { id = "sw_default", text = "West, muttering that something was hunting him, and there's nothing west of here but Raven Hill and the graves. I hope he found a roof." },
      },
      choices = {
        { text = "I hope so too.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "Can we turn to something else?", next = "BACK", fx = { learn = { "raven_hill" } } },
      },
    },

    jitters = {
      lines = {
        { id = "jt_default", text = "He's alive? Good! Tell him his tab can wait, and tell him I said so, because he won't believe it from anyone else." },
      },
      choices = {
        { text = "He's sorry he left owing you.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    priest = {
      lines = {
        { id = "pr_default", text = "They could. Look at them. Bless the room if you like, but quietly, because some of them lost friends up at Raven Hill and haven't said a word since." },
      },
      choices = {
        { text = "I'll say a prayer for Raven Hill's dead.", next = "BACK", reply = "Do that, and keep it short and kind, because they've had their fill of long speeches. I'll put a bowl of stew in front of each of them afterward, and maybe between the two they'll sleep.", fx = { affinity = 2, standing = { darkshire = 1 }, align = { light = 1 } } },
        { text = "They don't need prayers; they need Raven Hill burned clean.", next = "BACK", reply = "Burned clean, maybe, and I'd hand you the torch myself. But mind these folk tonight, they're not ready to hear it.", fx = { align = { light = -1 } } },
        { text = "Who did they lose?", next = "priest_lost" },
      },
    },
    priest_lost = {
      lines = {
        { id = "pl_default", text = "Watchers, some to the ordinary dead and some to the knight who walks the cemetery. After a while they stop saying the names, and that's when I start to worry.",
          fx = { learn = { "ladimore" } } },
      },
      choices = {
        { text = "Then I'll say the names for them.", next = "BACK", reply = "That'd be a kindness, and I'll not forget it. Say them softly, though, so they can join in when they're ready.", fx = { affinity = 2, align = { light = 1 }, trait = { kind = 1 } } },
        { text = "Let them forget the names, because remembering won't help them fight.", next = "BACK", reply = "Maybe it helps them fight, but it won't help them live with themselves after. I'll keep the names for them.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    suspect = {
      lines = {
        { id = "su_default", text = "Between us, I've thought it, and so did Haggard, but thinking's cheap. A court wants a hand that matches, and we never had one." },
      },
      choices = {
        { text = "Then let's find one.", next = "BACK", fx = { affinity = 1, trait = { curious = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    juice = {
      lines = {
        { id = "ju_default", text = "I said that juice could wake the dead, but it was a joke. Tell me it was only a joke." },
        { id = "ju_after", when = { questDone = TODO_QUEST("Translation to Ello") },
          text = "I brewed part of that thing, me, and the bit about waking the dead was meant as a joke. I've stopped making the stuff." },
      },
      choices = {
        { text = "You couldn't have known.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "I'm not sure it was.", next = "BACK", fx = { trait = { skeptical = 1 } } },
      },
    },
    rogue = {
      big = true,
      lines = { { id = "ro_default", text = "That's a trade question, and I'll give you a trade answer: the regulars all talk about the wolves and none of them talk about the Mistmantle manor. Haggard said that was the first thing a sharp eye should notice." } },
      choices = {
        { text = "Then I'll go and look at the manor.", next = "rumors_manor" },
        { text = "Secrets are coin. I'd sell yours to the highest bidder.", next = "BACK", reply = "Then I'll keep my secrets behind the bar where they belong. You're welcome to drink, friend, just not to listen.", fx = { affinity = -1, align = { honor = -1 } } },
        { text = "I'll keep what you tell me to myself.", next = "BACK", reply = "Wise. There's more where that came from, and I'll trust you as far as the door. Watch the Mistmantle manor, like Haggard said.", fx = { affinity = 2, align = { honor = 1 } } },
      },
    },
    dwarf = {
      lines = { { id = "dw_default", text = "When the road's open, yes, and the road's open about one week in three. A dwarf from Menethil swore my last barrel was brewed in a swamp, so I've taken to calling it the Duskwood dark." } },
      choices = {
        { text = "Pour me the Duskwood dark, then.", next = "BUSINESS", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    gnome = {
      lines = { { id = "gn_default", text = "Herble up the hill gets stared at for the first month, and then folk start bringing him their broken lanterns. You'll find Darkshire grows used to anyone who's useful after dark." } },
      choices = {
        { text = "I'm very useful after dark.", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } },
        { text = "Who else drinks here, then?", next = "regulars" },
      },
    },
  },

  persuade = {
    admire = {
      success = {
        { id = "s1", text = "Well, that's a kindness, friend, and kindness comes through that door about as often as sunlight does. I'll put it in my book, on a page with better company than most." },
        { id = "s2", text = "You're good to say so. I only keep a fire and a barrel going, but in Duskwood that counts for a fair bit, and I'm glad someone thinks so." },
      },
      fail = {
        { id = "f1", text = "I've poured for a lot of travellers who thought a sweet word would open my book for them. It stays under the bar, friend, however nicely you ask." },
        { id = "f2", text = "That's pleasant enough, but I listen for a living, and it didn't ring true. Have a drink and try me again with something you mean." },
      },
    },
    taunt = {
      success = {
        { id = "s1", text = "Ha! Aye, it's the warmest room in Duskwood and it still smells of wet wool and fear, I know it well. It's been too long since anyone in here had the heart to joke." },
        { id = "s2", text = "That's cheek, and I'll take cheek gladly over another night of folk staring into their mugs. You'll do well in Darkshire, friend, if you can still laugh after dark." },
      },
      fail = {
        { id = "f1", text = "Folk in this room have buried family this year, and they come here to forget it. If you want to mock something, there's a whole forest outside that's earned it." },
        { id = "f2", text = "I've heard sharper from drunks I was carrying to the door. Keep it civil in the Raven, or drink in the fog." },
      },
    },
    intimidate = {
      success = {
        { id = "s1", text = "All right, friend, steady. I've seen enough bad nights to know when a body means business, so tell me what you want and I'll not make it hard." },
        { id = "s2", text = "There's no call for that under my roof. I'm only a tavernkeep, and I'll not get my head broken over a question, so ask it." },
      },
      fail = {
        { id = "f1", text = "Friend, I've listened to the things that howl outside these shutters every night for years. You're a deal less frightening than the dark, and you're in here with the Watch." },
        { id = "f2", text = "Half the Night Watch is at those tables behind you, and they've been spoiling for something they can actually hit. I'd sit down, if I were you." },
      },
    },
  },
  confides = {
    { id = "cnf_1", text = "Abercrombie on Raven Hill buys zombie juice from me by the crate, and he pays in old Stormwind coin from before the First War. Where a hermit gets that sort of money, I'd dearly like to know." },
    { id = "cnf_2", text = "Jitters, the nervous fellow by the road, was at Raven Hill the night something went badly wrong, and he's never told the Watch what he saw. Buy him a drink and ask gently, and he might tell you." },
    { id = "cnf_3", text = "Marshal Haggard, out by Eastvale in Elwynn, kept his own notes on the old Mistmantle case, separate from the Watch's records. If you ever want to read what we couldn't prove, start with him." },
  },
  topics = {
    regard = {
      { id = "rg_1", text = "I think you're a good listener, friend, and that's the rarest thing that walks through my door. Most folk want to talk at a barkeep; you talk with one." },
      { id = "rg_2", text = "I think you've got a sharp eye for detail, the kind I'd have liked when I was chasing old cases. You notice what's out of place, and in Duskwood that keeps you alive." },
      { id = "rg_earned", when = { fondness = { best = "earned" } }, text = "You've done this town a dozen good turns and never asked for a free round, which in my trade is practically sainthood. I keep a list, friend, and you're near the top." },
      { id = "rg_light", when = { alignment = { axis = "light", min = 30 } }, text = "You bring a bit of warmth in with you, friend, and in Duskwood that's no small thing. The regulars sit up straighter when you come in, and they don't do that for the Watch." },
      { id = "rg_shadow", when = { alignment = { axis = "light", max = -30 } }, text = "You've a darkness about you, friend, and in a town this close to Raven Hill, folk notice it. I don't hold it against you, but I'd be lying if I said I hadn't noticed too." },
    },
    confide = {
      { id = "cf_1", text = "The Scarlet Raven was my father's, and before that it was a coaching house on the Brightwood road. There's a painted sign in the cellar from those days, and some nights I go down and look at it." },
      { id = "cf_2", text = "Haggard and I spent a whole season on the Mistmantle murders, and we came close, closer than the records show. The pages wouldn't match, and without them we had nothing a magistrate would hear." },
      { id = "cf_3", text = "Grual's stew is half of what keeps this town going, and he's never once had all the proper ingredients. Don't ask what's in it, friend; it's better that way, for both of us." },
    },
    trust = {
      { id = "tr_1", text = "Trust Commander Althea with your life, friend, and Lord Ello with your letters, though not with your patience. They're both honest, in their different ways." },
      { id = "tr_2", text = "Trust Marshal Haggard out in Elwynn, an old friend who never once lied to me about a case. And trust Trelayne with your bed and your boots; she's never lost either." },
      { id = "tr_3", text = "Trust what the regulars tell you after the second drink, friend, not the first. The first is for show, and the second is for the truth." },
    },
    watchout = {
      { id = "wo_1", text = "Watch the Mistmantle manor north of town, friend. Nobody from the Watch goes there after dark, and I'm one of the few who knows why." },
      { id = "wo_2", text = "Watch the hermit on Raven Hill, however friendly he seems. A man who buys that much zombie juice is either very thirsty or very busy, and I don't like either answer." },
      { id = "wo_3", text = "Watch the road past the Brightwood Grove, friend. The worgen have been bolder there this season, and they've stopped running from torches." },
    },
    worries = {
      { id = "wy_1", text = "I worry that the case will die with me, friend, and with Haggard, and nobody will ever know what happened in that manor. Some truths deserve to be told, even late." },
      { id = "wy_2", text = "I worry about Jitters, who's never paid his tab and never will. He's a broken man, and I keep a stool for him because nobody else will." },
      { id = "wy_3", text = "I worry that the Scarlet Raven will be the last warm room in Duskwood one day. It nearly is now, and I'm not sure I'm the man to keep the fire going." },
    },
    hopes = {
      { id = "hp_1", text = "I hope to close the Mistmantle case before I'm too old to remember the details. Just to write the last line in the ledger, friend, and put it to rest." },
      { id = "hp_2", text = "I hope Darkshire sees a proper harvest festival again, with lanterns in the square and nobody looking over their shoulder at the trees. I'd pour for free that night, if I could afford it." },
      { id = "hp_3", text = "I'd like to write a history of Duskwood, from the Brightwood days to now. I've the notes for it in a dozen boxes, and the regulars think I'm mad." },
    },
    favor = {
      { id = "fv_1", text = "If you're ever out by Eastvale, look in on Marshal Haggard and tell him Smitts still has the file open. He'll know what I mean, and it'll do the old man good." },
      { id = "fv_2", text = "If you find any old papers or letters in the manors and ruins round here, bring them by before you burn them for kindling. You'd be amazed what an old letter can tell you." },
    },
    friendship = {
      { id = "fr_1", text = "I do, friend, and there's a stool by the fire with your name on it whenever you're in town. That's not a promise I make lightly; there are only so many stools." },
      { id = "fr_2", text = "Aye, you're a friend, and a good one. In this town, friends are the ones who come back, and you've always come back." },
      { id = "fr_light", when = { alignment = { axis = "light", min = 40 } }, text = "A friend, and a light in Duskwood, which is a rare thing to have walk through the door. I'll keep a candle in the window for you." },
    },
    never_told = {
      { id = "nt_1", text = "Haggard and I had a name, back then, a name we both believed, and we couldn't prove it. I've never said it aloud, friend, and I won't until the pages are found." },
      { id = "nt_2", text = "I nearly gave up the Raven after my wife passed and went back to Stormwind to clerk. I stayed because the regulars kept coming in, and I couldn't bear to tell them to leave." },
    },
    _gated = {
      { id = "gt1", text = "That one's in my book, and my book's not open to folk I've only just met. Come by a few more nights." },
      { id = "gt2", text = "I know a thing or two about that, and I'm keeping it behind the bar for now. I only tell what I know to those I've come to trust." },
    },
    knows = {
      { id = "tp_knows", text = "Everyone who comes through Darkshire ends up at my bar sooner or later, and they all have a story. Ask me about any of this." },
    },
    background = { { id = "tp_bg", text = "I keep the Scarlet Raven, and a book of everything Darkshire would rather forget. The beer's the easy part." } },
    advice = { { id = "tp_ad", text = "Stay indoors after dark. It's the oldest rule in Darkshire, and the only one everybody keeps." } },
    rumors = {
      { id = "tp_rumors_next", text = "Lights at the manor, thread at Raven Hill and the mayor's eleventh letter; pick one and I'll tell you more.", next = "rumors" },
      { id = "tp_rumors", text = "The fog's thicker, the Watch is thinner, and Grual swears the crab's fresh, and one of those is a lie." },
    },
    stalvan = { { id = "tp_stalvan", text = "That'd be a tutor named Mistmantle, and the manor up the road was his. Don't go there at night." } },
    night_watch = { { id = "tp_watch", text = "They drink here after their shifts, quietly, and you learn to read a watcher's night by just how quietly." } },
    worgen = { { id = "tp_worgen", text = "There's howling past midnight, every night. The regulars stopped flinching years ago, but newcomers never do." } },
    lions_pride = { { id = "tp_inn", text = "Farley's place in Goldshire? I hear the ale's good, and he's certainly got the easier crowd." } },
    ladimore = { { id = "tp_ladimore", text = "He was a knight of this town, before the war, and what walks the cemetery now is what's left of him. I don't talk about it at the bar." } },
    embalmer = { { id = "tp_embalmer", text = "It's a story we told children to keep them out of the graveyard. It worked on me, but it didn't work on the hermit." } },
    _none = { { id = "tp_none", text = "That's not in my book, and my book's thick, so try Daltry at the Town Hall." } },
    raven_hill = { { id = "tp_raven_hill", text = "Raven Hill was a fine village once, with a stone church and a cemetery so peaceful folk picnicked in it. I've the old drawings in my book, and nobody believes me when I show them." } },
    dark_riders = { { id = "tp_dark_riders", text = "The Dark Riders turned up in the same years the dead started walking, and I don't think that's coincidence. I've a page on them in my book, and it's all questions." } },
    scourge = { { id = "tp_scourge", text = "Travellers from the north drink here on their way to Stormwind, and each of them carries a story about the Scourge he can't finish. I write them down after they've gone; it seems the decent thing." } },
    varian = { { id = "tp_varian", text = "When the king went missing, the Watch stopped expecting the army and I stopped expecting good news. I pour the same beer either way." } },
    prestor = { { id = "tp_prestor", text = "Lady Prestor's name comes up in my tavern more than you'd expect for a town this far from court, and never fondly. I only pour and listen." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "The Faire won't come to Darkshire, and I don't blame them, but I've a copy of their song sheet behind the bar. On a bad night, Hann plays it on a spoon." } },
    booty_bay = { { id = "tp_booty_bay", text = "A Booty Bay captain once told me their rum is distilled from bad decisions. I bought a barrel to see if he was right, and he was." } },
    holy_light = { { id = "tp_holy_light", text = "The Light keeps Darkshire going as much as the Watch does, and the chapel lamp has never once gone out in all my years here. I check it every night on my way home." } },
    grievance = {
      { id = "gv_1", text = "I pour for everyone, friend, and I listen to everyone. I've heard enough about you to keep my distance." },
      { id = "gv_town", when = { grudge = "town" }, text = "The watchers drink here every night, and your name comes up more than I'd like. None of it's kindly said." },
      { id = "gv_val", when = { grudge = "values" }, text = "You've a way of looking at my regulars as if they were in your road. This room's all some of them have left." },
    },
    amends = {
      { id = "am_1", text = "Sit quietly, pay for your drink, and don't make trouble in my room. Do that long enough and folk forget." },
      { id = "am_town", when = { grudge = "town" }, text = "Stand a night with the Watch, and they'll speak for you at the bar. In Darkshire, that's how a name gets mended." },
    },
    spite = {
      { id = "sp_1", text = "I think you're the kind of tale I'd rather not tell, friend. Drink up and go." },
      { id = "sp_val", when = { grudge = { worst = "values" } }, text = "I think you'd have done well in Stalvan's day. You've his way of smiling at people you don't care for." },
    },
  },
  blurts = {
    { id = "bl_1", text = "The hermit up on Raven Hill buys zombie juice by the crate. He says it's for his garden, and I've stopped believing him." },
    { id = "bl_2", text = "Stalvan Mistmantle's old manor stands empty north of town, and nobody from the Watch will go near it after dark. They say his diary's still in the house somewhere." },
  },
}
