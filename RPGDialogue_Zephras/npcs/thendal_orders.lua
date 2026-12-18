-- Thendal Village, Zephras Isle: the two orders' voices in the grove.
-- Ventaari Brightwish of the Windshapers and Falorne Fallwind of the High Order.
-- Voice and sources: bibles/zephras.md (facts from warcraft.wiki.gg).
local P = RPGDialogueAPI:Pack("rpgd.zephras")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Ventaari Brightwish: Windshaper in Thendal Village. Teaches skysight; the
-- Windshapers' oath to the spirits; warns High Order youths off.
---------------------------------------------------------------------------
P:NPC {
  key = "zep_ventaari", id = TODO_NPC("Ventaari Brightwish"), name = "Ventaari Brightwish", title = "Windshapers",
  bible = "bibles/zephras.md", role = "questgiver", tier = "quest",
  communities = { "zephras_isle" }, temper = { "sharp", "proud" }, values = { "devout", "loyal" },
  notices = { "kin", "race", "class", "origin" },

  impression = {
    first = "She reads a stranger's aura before their face.",
    third = "{name} met Ventaari Brightwish, a Windshaper of Thendal Village who teaches skysight and distrusts the High Order.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Winds guide you, friend, and welcome back. Come closer; I can read you well enough now, and I like what I see." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Winds guide you, I suppose. Stand where I can see you, and say what you came to say." },
    { id = "g_winds", text = "Winds guide you. Come closer; I can't read you from over there." },
    { id = "g_ho", when = { race = "Skyborne", faction = "Alliance" }, text = "Ah, the High Order's youngest. Say what you've come to say." },
    { id = "g_ws", when = { race = "Skyborne", faction = "Horde" }, text = "Winds guide you, {g:brother|sister} of the order. What do you need of me?" },
  },

  notice = {
    { id = "n_highborne", cat = "kin", when = { race = "Skyborne", faction = "Alliance" },
      text = "I can tell from your aura that your line runs back to the Highborne, yes? Mind yourself, then, because once you're beyond the grove you'll find very little common ground between your order and mine." },
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "One of the tauren of Mulgore! Grand Skyseer Ayessa speaks well of your people's welcome, and I'd hoped to meet one of you before I was much older." },
    { id = "n_peace", cat = "origin", when = { origin = "skyborne_peacekeeper" },
      text = "You stand like a Peacekeeper, feet apart and one eye on the road. Your kind kept the High Order's apprentices off our stones more than once, and I never thanked any of you for it." },
    { id = "n_troll", cat = "race", when = { race = "Troll" },
      text = "Your people speak with the spirits too, I'm told, and with a good deal less ceremony than mine. I should like to hear how you do it someday." },
    { id = "n_shaman", cat = "class", when = { class = "SHAMAN", ["not"] = { race = "Skyborne" } },
      text = "The elements cling to you like a cloak. You've no idea how rare that has become up here, have you?" },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Ventaari Brightwish of the Windshapers. Our people owe the spirits of the wind everything, and my order has sworn to repay that debt, so if you've come to learn, I'll teach you, and if you've come to mock, you'll find the door." },
        { id = "h_skysight", tags = { "news" }, when = { questActive = TODO_QUEST("The Gift of Skysight") },
          text = "Go to the standing stones northeast of the village and find the convergence of the elements there. Use your skysight in its presence and you'll feel the difference at once." },
        { id = "h_skydone", tags = { "news" }, when = { questDone = TODO_QUEST("The Gift of Skysight") },
          text = "You've touched the convergence, then. Skysight grows the way a muscle does, so use it often, and listen for anything the spirits might be saying back." },
        { id = "h_ho", when = { race = "Skyborne", faction = "Alliance" },
          text = "I'll offer you a single warning, High Order, and then we needn't speak of it again. Outside the grove, the divisions between our orders run deep enough to turn into violence, so do not cross the Windshapers." },
        { id = "h_forsaken", when = { race = "Scourge" },
          text = "You carry death about with you, and the winds around you go very still. I'll speak with you, since the Horde has been good to my order, though I'll be standing upwind, if it's all the same to you." },
        { id = "h_orc", when = { race = "Orc" },
          text = "An orc, and one who walked through the grove without starting a fight, and the High Order's apprentices can rarely manage that much. Winds guide you." },
        { id = "h_wsorigin", when = { origin = "skyborne_windshaper" },
          text = "I remember your face from the trials, pale as cloud after the sapta and still standing. The winds that sheltered us are gone, but an oath sworn to the absent is still an oath, and you swore it well." },
      },
      again = {
        { id = "h_again", text = "While the grove is quiet, there's time for more." },
        { id = "h_again2", text = "I'm listening, which is more than the spirits do these days." },
      },
      choices = {
        { text = "How do things stand on Zephras?", next = "state" },
        { text = "What do the Windshapers want?", next = "order" },
        { text = "What is skysight?", next = "skysight" },
        { text = "You're warning me off the Windshapers?", next = "xwarn", when = { race = "Skyborne", faction = "Alliance" } },
        { text = "Your shamans must differ from mine.", next = "xshaman", when = { class = "SHAMAN", ["not"] = { race = "Skyborne" } } },
        { text = "My people have welcomed yours in Mulgore.", next = "xmulgore", when = { race = "Tauren" } },
        { text = "I drank the sapta, Ventaari. The winds still don't answer me.", next = "xsapta", when = { origin = "skyborne_windshaper" } },
        { text = "I wore the grey robes once, Ventaari. I walk with the Windshapers now.", next = "xorig_aketh", when = { origin = "skyborne_former_alaketh" } },
        { text = "Winds guide you, Ventaari.", next = "END" },
      },
    },
    xorig_aketh = {
      lines = {
        { id = "xak_default", text = "I know what you wore, because your aura still carries a little of that chill, and I'll not pretend it doesn't trouble me. But the Windshapers took you in, and I'll honor that. Tell me truly, what made you turn from Lorthuna?" },
      },
      choices = {
        { text = "I saw what her beacon would cost us all.", next = "BACK", fx = { affinity = 1 } },
        { text = "She promised answers and only ever gave orders.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    state = {
      lines = {
        { id = "st_default", text = "Zephras is in decline, I'm sorry to say. The wind spirits who brought our ancestors to Skywall thousands of years ago are gone, and with them went much of the magic we'd leaned on for millennia, and the island itself grows less steady every season." },
      },
      choices = {
        { text = "What of the other islands?", next = "islands" },
        { text = "Less steady how?", next = "unsteady" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    islands = {
      lines = {
        { id = "is_default", text = "Silent. The few Windshapers who still hold the gift of skysight have reached out to our kin on the other islands, again and again, and nobody has answered." },
      },
      choices = {
        { text = "Someone must be left out there.", next = "islands_left" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    islands_left = {
      big = true,
      lines = {
        { id = "il_default", text = "Many of us fear we're all that remains of the shen'dorei, and I've stopped telling them they're wrong. I'll keep listening as long as I have breath, because silence isn't proof, but some nights it feels very much like an answer." },
      },
      choices = {
        { text = "Silence isn't proof. Keep listening.", next = "BACK", reply = "I will, child, and it's good to hear the young say it. Winds keep you.", fx = { affinity = 2, align = { light = 1 }, trait = { kind = 1 } } },
        { text = "Mourn them, then. Hope is a poor shelter.", next = "BACK", reply = "Hope is the only shelter we've had for ten thousand years, child. I'll not tear it down tonight.", fx = { align = { light = -1 }, trait = { stern = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    unsteady = {
      lines = {
        { id = "un_default", text = "The pylons the spirits left us waver, the beasts go strange, and here and there the ground simply breaks away into the sky. Without the spirits to guide us, we're blind to whatever is happening across Skywall, and blindness frightens me more than any cliff." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    order = {
      lines = {
        { id = "or_default", text = "To make things as they were before. Our people will always owe the spirits a debt for sheltering us, and the Windshapers have sworn an oath to repay it, whatever it takes to call them home." },
      },
      choices = {
        { text = "And the High Order wants something else?", next = "highorder" },
        { text = "Calling a spirit home can't be simple.", next = "callhome" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    highorder = {
      big = true,
      lines = {
        { id = "ho_default", text = "The High Order are short-sighted and arrogant, exactly like their Highborne forebears. They want to master the magic of this place and bend it to their will, which is the very path that drove us out of Kalimdor, and I fear their confidence has long since outrun their competence." },
        { id = "ho_alliance", when = { race = "Skyborne", faction = "Alliance" },
          text = "Your order wants to master this realm and bend it, as your Highborne forebears wanted to master theirs. That path drove us out of Kalimdor once, and I fear your elders' confidence has long since outrun their competence." },
      },
      choices = {
        { text = "You're right. Mastery is what drove us from Kalimdor.", next = "BACK", reply = "I'm glad someone listens, and gladder that it's you. Winds keep you from the highlands.", fx = { opinion = { zep_high_order = "arrogant", zep_windshapers = "trust" }, affinity = 2, align = { order = -1 }, learn = { "two_orders" } } },
        { text = "Waiting for absent spirits is worse than any arrogance.", next = "BACK", reply = "Waiting is not the same as doing nothing, initiate. We keep the stones and the oath, and that's work.", fx = { opinion = { zep_windshapers = "foolish" }, affinity = -2, align = { order = 1 }, learn = { "two_orders" } } },
        { text = "I have another question for you.", next = "BACK", fx = { learn = { "two_orders" } } },
      },
    },
    callhome = {
      lines = {
        { id = "ch_default", text = "We don't know yet, and I'll not pretend we do. Some of us believe the shamans below the clouds, the ones who call themselves the Earthen Ring, know far more of the elemental planes than we've ever learned, and Ayessa Dawnsinger means to find out." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    skysight = {
      lines = {
        { id = "sk_default", text = "A gift some of us carry, to see past this world and hear the spirits that move behind it. You can draw on it anywhere, but it's far stronger where the elements converge, and the spirits drawn to such places sometimes let slip a little wisdom." },
        { id = "sk_outsider", when = { ["not"] = { race = "Skyborne" } },
          text = "A gift some shen'dorei carry, to see past this world and hear the spirits behind it. I doubt you have it, traveller, though your shamans may have something like it under another name." },
      },
      choices = {
        { text = "A gift like that could fade, I'd guess.", next = "skysight_fade" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    skysight_fade = {
      lines = {
        { id = "sf_default", text = "It is fading, in our people as a whole; fewer of us are born with it, and those who are hear less than our grandparents did. That's why I make every youngster with a spark of it exercise it, because our gifts may be what keeps us alive." },
      },
      choices = {
        { text = "Then I'll practise it.", next = "BACK", fx = { affinity = 1, trait = { pious = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xwarn = {
      big = true,
      lines = {
        { id = "xw_default", text = "Have you seen the highland stones lately? Your order's apprentices keep trampling them, and patience is running thin on both sides. I'd rather warn you now, in the grove, than hear your name in a list of the dead later." },
      },
      choices = {
        { text = "I'll respect your sacred places. You have my word.", next = "BACK", reply = "Wiser than your order, and I'm grateful. Winds keep you on the highland paths.", fx = { affinity = 2, align = { honor = 1 } } },
        { text = "I'll go where my order needs me, warning or not.", next = "BACK", reply = "Then go carefully, and know that I warned you. I'd still rather not hear your name.", fx = { affinity = -1, align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xshaman = {
      lines = {
        { id = "xs_default", text = "We learn all four elements, though the wind was always our first love, and our initiates take enchanted sapta at the sacred sites to attune themselves. Yours, I think, still hear the spirits answer, and ours have been speaking into silence for years." },
      },
      choices = {
        { text = "The spirits may answer you again.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xmulgore = {
      lines = {
        { id = "xm_default", text = "So I've heard, and I'm grateful beyond what I can say well. If my order's people are ever lost on your plains, I hope your kind will point them toward the Earthen Ring's camp." },
      },
      choices = {
        { text = "We'll look after them.", next = "BACK", fx = { affinity = 2 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xsapta = {
      big = true,
      lines = {
        { id = "xsa_default", text = "Nor me, initiate, nor anyone who's taken the sapta these last years, and I won't tell you otherwise to make you feel better. We drink it so the spirits will know us when they come home, not so they'll answer today, so tell me, do you still mean to keep the oath with nobody listening?" },
      },
      choices = {
        { text = "I do. A debt doesn't lapse because the creditor's gone.", next = "BACK", reply = "Spoken with the heart of a Windshaper, initiate. The spirits will know you when they return.", fx = { affinity = 3, align = { honor = 1 }, trait = { pious = 1 } } },
        { text = "I'll honor them, but I won't wait on them forever.", next = "BACK", reply = "That's honest, and I'll respect it, though it grieves me. Keep the oath as long as you can.", fx = { affinity = -1, align = { honor = -1 }, trait = { stern = 1 } } },
        { text = "Did anyone ever hear an answer after the sapta?", next = "xsapta_heard" },
      },
    },
    xsapta_heard = {
      lines = {
        { id = "xsh_default", text = "Once, an old Windshaper told me, a breath of wind that smelled of rain on the highlands, and nothing after it. He spent the rest of his life listening for a second breath, and I've never been certain whether that was faith or grief, though I suspect the spirits can't tell the difference either." },
      },
      choices = {
        { text = "Then I'll keep listening for the second breath.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "I know the Windshapers' mind, and the spirits' silence. Ask about either." } },
    advice = { { id = "tp_ad", text = "Exercise your gifts, and never trust anyone who says the spirits don't matter." } },
    two_orders = { { id = "tp_orders", text = "We would bring the spirits home. They would replace them. Only one of those is gratitude.", next = "highorder" } },
    al_aketh = { { id = "tp_aketh", text = "They looked across Skywall, saw Al'Akir's might, and knelt to it. That isn't faith; it's fear in grey robes." } },
    highborne = { { id = "tp_highborne", text = "The High Order is arrogant in exactly the way our Highborne ancestors were, and they wear it proudly. I can read it in their auras, and it looks like an old wound." } },
    the_elements = { { id = "tp_the_elements", text = "We owe the spirits our lands, our lives and our gifts, and we've done very little to deserve them. The Windshapers mean to pay that debt, whatever it costs us." } },
    earth_mother = { { id = "tp_earth_mother", text = "The tauren of the Earthen Ring speak to the elements as partners, and they call the earth their mother. I think we have much to learn from them, and very little to teach." } },
    dalaran = { { id = "tp_dalaran", text = "The High Order looks to the Kirin Tor in Dalaran for teaching, as if human wizards could give back what the Highborne lost. They'll learn power there, and very little wisdom." } },
    elune = { { id = "tp_elune", text = "Our cousins pray to the moon, and I don't scorn them, but the spirits of the air raised us. I'll owe the moon when the moon has done as much." } },
    _none = { { id = "tp_none", text = "The winds don't speak of it, and neither will I." } },
  },
}

---------------------------------------------------------------------------
-- Falorne Fallwind: High Order in Thendal Village. Teaches the young to read
-- the ley lines; scorns the Windshapers; warns Windshaper youths off.
---------------------------------------------------------------------------
P:NPC {
  key = "zep_falorne", id = TODO_NPC("Falorne Fallwind"), name = "Falorne Fallwind", title = "High Order",
  bible = "bibles/zephras.md", role = "questgiver", tier = "quest",
  communities = { "zephras_isle" }, temper = { "proud", "sharp" }, values = { "ambitious", "curious" },
  notices = { "kin", "race", "class" },

  impression = {
    first = "He says the word power with real affection.",
    third = "{name} met Falorne Fallwind, a High Order mage of Thendal Village who teaches the young to draw on ley lines.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, welcome back! The High Order has noted your progress, and I must say I'm rather pleased with it." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you again. Mind the books, and say what you want, because I have reading to do." },
    { id = "g_default", text = "Greetings. Mind the books; they're older than you are." },
    { id = "g_ho", when = { race = "Skyborne", faction = "Alliance" }, text = "Well met, fellow initiate. The High Order has been watching your progress." },
    { id = "g_ws", when = { race = "Skyborne", faction = "Horde" }, text = "Ah. A Windshaper, in my corner of the grove. Greetings, I suppose." },
    { id = "g_peace", when = { origin = "skyborne_peacekeeper" }, text = "A Peacekeeper in the grove, is it? If you've come about the standing stones again, I'll have you know my apprentices were reading, not trampling." },
  },

  notice = {
    { id = "n_human", cat = "race", when = { race = "Human" },
      text = "A human! Are you one of the Kirin Tor's? It was their magi who saw us through the High Order's keyhole and looked back, and I've longed to meet one in person ever since." },
    { id = "n_gnome", cat = "race", when = { race = "Gnome" },
      text = "Remarkable. I'd heard the Kirin Tor counted gnomes among their scholars, and I confess I didn't believe it until this moment." },
    { id = "n_nelf", cat = "race", when = { race = "NightElf" },
      text = "Kaldorei. Your ancestors and mine shared a city once, though mine were the ones in the towers, and I suspect yours had something to say about that." },
    { id = "n_lock", cat = "class", when = { class = "WARLOCK" },
      text = "That's fel you're carrying, isn't it? Prince Tortheldrin's sort of power. I'm curious, which you'll find is a dangerous thing for a mage to be." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Falorne Fallwind, of the High Order. Zephras is in great danger, and I'll not soften it for you, but the High Order is committed to rising to the challenge, and I teach anyone with the spark to help." },
        { id = "h_leylines", tags = { "news" }, when = { questActive = TODO_QUEST("Reading the Leylines") },
          text = "There's a ley line at the standing stones northeast of the village. Stand over it, reach down and draw its energy in; it's your birthright, so take it." },
        { id = "h_leydone", tags = { "news" }, when = { questDone = TODO_QUEST("Reading the Leylines") },
          text = "You felt it, didn't you? That's the first step, and there are ley lines all over Zephras now, each one an unknown waiting to be made known." },
        { id = "h_ws", when = { race = "Skyborne", faction = "Horde" },
          text = "Your order and mine have little in common, as I'm sure you know, and beyond the grove that rivalry turns to bloodshed often enough. Keep to your own business and out of the High Order's way once you leave Thendal, because you won't hear this warning from me twice." },
        { id = "h_mage", when = { class = "MAGE", ["not"] = { race = "Skyborne" } },
          text = "A mage from the mainland! Tell me everything, or no, tell me one thing at a time, slowly, so I can write it down." },
        { id = "h_priest", when = { class = "PRIEST" },
          text = "You're a priest, but not one of Lorthuna's, by the look of you. You'll find we're a suspicious lot about robes and prayers up here, but I'm a scholar, so I'm suspicious of everything equally." },
        { id = "h_dwarf", when = { race = "Dwarf" },
          text = "A dwarf! I'm told your people dig up old things and study them, which makes us colleagues of a sort. Do you have any notion how deep your ley lines run?" },
        { id = "h_hoorigin", when = { origin = "skyborne_high_order" },
          text = "Your family is one of the old lines, the ones that kept the magisters' books through every drift of the isles. I've wanted a look at those books for years, and I'd settle for knowing which pages your elders say are missing." },
      },
      again = {
        { id = "h_again", text = "Something more? Knowledge never waits politely." },
        { id = "h_again2", text = "Every question is a step, even the foolish ones." },
      },
      choices = {
        { text = "How bad is the danger to Zephras?", next = "danger" },
        { text = "What does the High Order seek?", next = "order" },
        { text = "Tell me about the ley lines.", next = "leylines" },
        { text = "Why warn me away from your order?", next = "xwarn", when = { race = "Skyborne", faction = "Horde" } },
        { text = "How did your order find the Kirin Tor?", next = "keyhole", when = { faction = "Alliance" } },
        { text = "What I carry seems to interest you, mage.", next = "xlock", when = { class = "WARLOCK" } },
        { text = "My family's books have gaps. I'm going below to fill them.", next = "xbooks", when = { origin = "skyborne_high_order" } },
        { text = "My spells come harder each year, Falorne. I want to know why.", next = "xorig_lumin", when = { origin = "skyborne_luminarian_scholar" } },
        { text = "Farewell, Falorne.", next = "END" },
      },
    },
    xorig_lumin = {
      lines = {
        { id = "xlu_default", text = "So do mine, and so does every magister's, though most of us would sooner die than say it aloud. You've studied Luminarian, I hear, and he never lacked for power. Do you think his craft holds the answer, or are you only hoping it does?" },
      },
      choices = {
        { text = "His craft holds the answer. I'm sure of it.", next = "BACK", fx = { trait = { curious = 1 } } },
        { text = "Hoping, but hope has to start somewhere.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else, Falorne?", next = "BACK" },
      },
    },
    danger = {
      lines = {
        { id = "da_default", text = "The wind spirits who brought us here abandoned us, and left us exposed in a realm that was never ours to begin with. Our people once lived across several island sanctuaries in this corner of Skywall, and now we can't even say for certain that anyone remains outside this one." },
      },
      choices = {
        { text = "Abandoned? Others say they vanished.", next = "abandoned" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    abandoned = {
      big = true,
      lines = {
        { id = "ab_default", text = "Vanished, abandoned, I see little difference from where we stand. The spirits wouldn't even speak of Al'Akir when we asked, and the High Order always said we ought to understand what powers we were living among, while the Windshapers trusted them to tell us what we needed. Well, they didn't." },
      },
      choices = {
        { text = "You were right. Trust without knowledge was folly.", next = "BACK", reply = "At last, someone with sense on this island! Come by the High Order's tower, and I'll show you what we've already pieced together.", fx = { affinity = 2, align = { honor = -1 } } },
        { text = "They sheltered us for millennia. They earned that trust.", next = "BACK", reply = "Earned it, and then walked away from it, which tells you how much our trust was worth to them. I'll not mourn that.", fx = { affinity = -1, align = { honor = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    order = {
      lines = {
        { id = "or_default", text = "To reclaim what we were. Magic can achieve almost anything, but ten thousand years of stagnation have cost us most of what our Highborne ancestors knew, and the High Order means to win it back and become the masters of our own fate again." },
      },
      choices = {
        { text = "What do the Windshapers say to that?", next = "windshapers" },
        { text = "Mastery is what ruined Eldre'Thalas.", next = "eldrethalas" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    windshapers = {
      big = true,
      lines = {
        { id = "ws_default", text = "That we're reckless and arrogant, which is rich, because they'll entertain no idea about this crisis but their own. Frankly, kneeling to uncaring spirits isn't so very different from what the Al'Aketh do, so tell me, which of us is the arrogant one?" },
      },
      choices = {
        { text = "Fair point. Self-reliance beats waiting on spirits.", next = "BACK", reply = "Of course it does, and I'm glad you see it. The High Order will welcome you.", fx = { opinion = { zep_high_order = "trust", zep_windshapers = "foolish" }, affinity = 2, align = { order = 1 }, learn = { "two_orders" } } },
        { text = "Comparing them to the Al'Aketh is beneath you.", next = "BACK", reply = "Beneath me, perhaps, but not beneath the truth. Think on it, youngster.", fx = { opinion = { zep_windshapers = "respect" }, affinity = -2, align = { order = -1 }, learn = { "two_orders" } } },
        { text = "Let me take this in another direction.", next = "BACK", fx = { learn = { "two_orders" } } },
      },
    },
    eldrethalas = {
      lines = {
        { id = "el_default", text = "No, Tortheldrin ruined Eldre'Thalas, by reaching into the Nether for power that wasn't his. Our ancestors were magisters too, the ones who refused him, and that's precisely why we ought to be trusted with the arcane rather than frightened of it." },
      },
      choices = {
        { text = "I'll think on that.", next = "BACK", fx = { trait = { curious = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    leylines = {
      lines = {
        { id = "le_default", text = "Here in the elemental plane we draw much of our arcane strength from ley lines running beneath the ground. Lately they've begun breaking through the surface, which gives us far more direct access, and I find that very exciting." },
      },
      choices = {
        { text = "Does anyone know what's making them break through?", next = "leylines_why" },
        { text = "It can't be safe to draw on them.", next = "leylines_safe" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    leylines_why = {
      lines = {
        { id = "lw_default", text = "Nobody knows, and the not knowing is the best part. The Windshapers call them scars on the land and want to heal them shut, which is like finding a well in a drought and filling it in." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    leylines_safe = {
      big = true,
      lines = {
        { id = "ls_default", text = "Safe enough, for anyone of our blood, and the benefits range from the profound to the subtle. If we're to survive these times, we must be relentless in our search for knowledge, and for power, and I won't apologise for the second word." },
      },
      choices = {
        { text = "Power serves the people, or it serves nothing.", next = "BACK", reply = "A pretty sentiment, and true enough as far as it goes. But the people won't be served by power we refused to take.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Power is its own reason. Take what you can.", next = "BACK", reply = "Careful, youngster. That's the road Tortheldrin walked, and even I won't follow it to the end.", fx = { align = { light = -1 }, trait = { ambitious = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    keyhole = {
      lines = {
        { id = "kh_default", text = "Our magisters worked out a sort of keyhole between the planes, a spell for looking in on Azeroth from Skywall. The Kirin Tor noticed us looking, looked back, and agreed to receive us as guests, and Supreme Magister Evengale has been calling for explorers ever since." },
      },
      choices = {
        { text = "What does he want explorers for?", next = "explorers" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    explorers = {
      lines = {
        { id = "ex_default", text = "To find the lost knowledge of our ancestors on Azeroth and bring it home. Elaadrin believes Highborne magic can do everything the spirits did to hold our settlements up, without our having to beg anyone for it ever again." },
      },
      choices = {
        { text = "I hope he's right.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xwarn = {
      big = true,
      lines = {
        { id = "xw_default", text = "People have already died over it in the highlands. Windshaper novices keep trying to heal the ley lines shut, and the High Order regards them as treasures. I won't add a promising youngster to the count, even one of yours." },
      },
      choices = {
        { text = "I'll keep clear of your order's work. I've no wish to fight.", next = "BACK", reply = "Wise. Most of your order won't live as long as you, and I'll be glad of it. Keep away from the highland lines.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "If your people harm the land, I'll stand in their way.", next = "BACK", reply = "Then stand, and see how long the Windshapers' good intentions hold against a living ley line. I'll not warn you twice.", fx = { affinity = -2, align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xl_default", text = "Interest me? It terrifies me, and those are not always different things. Our ancestors bled to stop Tortheldrin drinking from the Nether, so tell me plainly, what makes you so sure you won't end the way he meant to?" },
      },
      choices = {
        { text = "Discipline. What I bind serves me, never the reverse.", next = "BACK", reply = "Discipline, is it? Tortheldrin had plenty of that, I'm told, right up until he didn't. I'll watch you closely.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I'm not sure. That's what makes it worth doing.", next = "BACK", reply = "That's an honest answer, and a frightening one. Keep your distance from my students.", fx = { align = { order = -1 }, trait = { brave = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xbooks = {
      big = true,
      lines = {
        { id = "xb_default", text = "Good, because every old line has the same complaint: a spell that stops halfway down the page, a ward with no key, a history that skips a century. The Kirin Tor's libraries may hold the other halves, so when you find them, will you bring them home to the Order, or keep them for your family?" },
      },
      choices = {
        { text = "To the Order, where everyone can learn from them.", next = "BACK", reply = "Good, that's what the Order needs, and what our forebears would have wanted. Bring them home.", fx = { affinity = 2, align = { order = 1 }, trait = { generous = 1 } } },
        { text = "My line kept them alive. My line keeps what I find.", next = "BACK", reply = "No better than the line that hid them, then. I'd hoped for more from you.", fx = { affinity = -1, align = { order = -1 }, trait = { ambitious = 1 } } },
        { text = "Which gaps worry you most?", next = "xbooks_gap" },
      },
    },
    xbooks_gap = {
      lines = {
        { id = "xbg_default", text = "The anchoring spells, without question. Our ancestors must have understood how the spirits held the isles aloft, at least a little, and somewhere between Eldre'Thalas and here that understanding fell out of the books, which is a gap we're now paying for one broken cliff at a time." },
      },
      choices = {
        { text = "Then I'll look for the anchoring spells first.", next = "BACK", fx = { affinity = 1, trait = { curious = 1 }, learn = { "two_orders" } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "I know the ley lines, the High Order's purpose and the Windshapers' faults. Ask." } },
    advice = { { id = "tp_ad", text = "Make the unknown known. Everything else is waiting to die politely." } },
    two_orders = { { id = "tp_orders", text = "One order reaches for knowledge, the other waits for spirits. History will judge which was wise.", next = "windshapers" } },
    al_aketh = { { id = "tp_aketh", text = "They kneel to a Windlord they've never met. At least the Windshapers' spirits once lived next door." } },
    highborne = { { id = "tp_highborne", text = "We are Highborne, and it's time we stopped apologizing for it. Knowledge and power, child, that is our birthright, and the Windshapers would have us beg for it instead." } },
    dalaran = { { id = "tp_dalaran", text = "The Kirin Tor of Dalaran keep the greatest library of arcane study left in the world, and they've offered to share it. I can think of no finer place for a young mage of the High Order." } },
    kirin_tor = { { id = "tp_kirin_tor", text = "Archmage Ansirem of the Kirin Tor showed us what a disciplined mage can do against wild elements. The Windshapers called it arrogance, and I called it competence." } },
    the_elements = { { id = "tp_the_elements", text = "The Windshapers kneel to spirits who left us without a word. I'd rather stand on my own feet and master the winds than plead with them." } },
    queen_azshara = { { id = "tp_queen_azshara", text = "Azshara was a queen of extraordinary power, and her mistake was trusting the wrong allies, not the pursuit of power itself. The Windshapers will never admit there is a difference." } },
    _none = { { id = "tp_none", text = "An interesting question, which I can't answer, which makes it more interesting still." } },
  },
}

---------------------------------------------------------------------------
-- Akeri Duskblade: rogue trainer in the Thendal watchtower. "A shady fellow"
-- who teaches the quieter arts; keeps an eye on the Al'Aketh; argues with Ren.
---------------------------------------------------------------------------
P:NPC {
  key = "zep_akeri", id = TODO_NPC("Akeri Duskblade"), name = "Akeri Duskblade", title = "Rogue Trainer",
  bible = "bibles/zephras.md", role = "trainer", tier = "quest",
  communities = { "zephras_isle" }, temper = { "dry", "wry" }, values = { "cunning", "survival" },
  notices = { "class", "race", "origin" },

  impression = {
    first = "He was there in the corner before you noticed the corner.",
    third = "{name} met Akeri Duskblade, Thendal Village's rogue trainer, who keeps to the darkest corner of the watchtower and watches the Al'Aketh from it.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "There you are. I heard you on the stair and was glad of it, which doesn't happen often." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back so soon? I heard you coming two steps off, which tells me you've not been practising." },
    { id = "g_default", text = "You'd be surprised how many people walk straight past me. You didn't, which is a start." },
    { id = "g_rogue", when = { class = "ROGUE" }, text = "There you are. I heard you on the third step, which is two steps later than most." },
    { id = "g_ho", when = { race = "Skyborne", faction = "Alliance" }, text = "High Order robes in my corner? Mind the hem; shadows snag on bright cloth." },
  },

  notice = {
    { id = "n_warrior", cat = "class", when = { class = "WARRIOR" },
      text = "One of Ren's, by the way you plant your feet and face the door. Don't let her tell you a fight has to be loud to be won." },
    { id = "n_runner", cat = "origin", when = { origin = "skyborne_windstone_runner" },
      text = "I know that walk, light on the heels with a heavy pack that isn't there. The Council of Elders never did learn who was carrying their windstones about, did they?" },
    { id = "n_go", cat = "origin", when = { origin = "skyborne_go_between" },
      text = "You listen the way a go-between listens, to what people leave out. That's half of what I teach, and you've already learned it the hard way." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "ak_h_default", key = true, text = "Akeri Duskblade. I teach the quieter arts here in the watchtower, which mostly means teaching young people to stop announcing themselves before they've even arrived." },
        { id = "ak_h_active", tags = { "news" }, when = { questActive = TODO_QUEST("At Home in the Shadows") },
          text = "You read my note, then, and you found me, which puts you ahead of half the village. Burn the note if you haven't already, because nobody else needs to know what I write to you." },
        { id = "ak_h_done", tags = { "news" }, when = { questDone = TODO_QUEST("At Home in the Shadows") },
          text = "You very nearly reached me without my hearing you. Nearly won't keep your throat whole once you're past the grove, so we'll keep at it until nearly becomes never." },
        { id = "ak_h_ws", when = { race = "Skyborne", faction = "Horde" },
          text = "Windshaper or High Order, the shadows don't care which robes you wear, and frankly neither do I. What I care about is whether you can stand still without fidgeting." },
      },
      again = {
        { id = "ak_h_again", text = "Something else? Ask quietly; Ren has ears like a hawk." },
        { id = "ak_h_again2", text = "You won't see me leave, at any rate, so take your time." },
        { id = "ak_h_again3", text = "Still here? Good. Patience is the first thing I'd have taught you anyway." },
      },
      choices = {
        { text = "What are the quieter arts, exactly?", next = "arts" },
        { text = "Ren says you two disagree about almost everything.", next = "ren" },
        { text = "A watchtower, in a village this peaceful?", next = "watch" },
        { text = "Train me, Akeri.", next = "BUSINESS", when = { class = "ROGUE" } },
        { text = "I ran windstones once, past the Council's counting.", next = "xrunner", when = { origin = "skyborne_windstone_runner" } },
        { text = "I carried words between the two orders for years.", next = "xgo", when = { origin = "skyborne_go_between" } },
        { text = "I'll leave you to your corner, Akeri.", next = "END" },
      },
    },
    arts = {
      lines = {
        { id = "ak_ar_default", text = "Moving without being heard, seeing without being seen, and ending a fight before the other fellow knows there was one. Ren calls it cheating, and I call it coming home alive." },
        { id = "ak_ar_rogue", when = { class = "ROGUE" },
          text = "You know already, or you wouldn't be standing where the light's worst. It's moving without being heard and ending a fight before the other fellow knows there was one, and the rest is only practice." },
      },
      choices = {
        { text = "That sounds like cheating with better manners.", next = "arts2" },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    arts2 = {
      big = true,
      lines = {
        { id = "ak_a2_default", text = "Of course it is, and that's what manners are for. So tell me, when you've a choice between a fair fight and a living one, which do you take?" },
      },
      choices = {
        { text = "The fair one. A dishonest win isn't worth having.", next = "BACK", reply = "Ren's favourite pupil, I see. I'll remember you fondly at the funeral.", fx = { align = { honor = 1 }, trait = { brave = 1 } } },
        { text = "The living one. The dead don't care how fair it was.", next = "BACK", reply = "There, you see, you already know the first lesson. The second is not saying it where Ren can hear.", fx = { affinity = 1, align = { honor = -1 }, trait = { cautious = 1 } } },
        { text = "That depends entirely on who's watching.", next = "BACK", reply = "Now that's the answer of someone I could teach. Nobody should be watching, if you've done it right.", fx = { trait = { witty = 1 } } },
      },
    },
    ren = {
      lines = {
        { id = "ak_rn_default", text = "She's right, which I'd never tell her to her face. She thinks a fight nobody sees teaches nobody anything, and I think the best lessons are the ones the other side never gets to learn." },
      },
      choices = {
        { text = "Then why share a tower with her?", next = "ren2" },
        { text = "Fair enough. Something else.", next = "BACK" },
      },
    },
    ren2 = {
      lines = {
        { id = "ak_r2_default", text = "Years of arguing every day, which in this village is about as near as anyone comes to friendship. She keeps her young warriors too busy to wander into my corner, and she's the only one in Thendal who'd notice if I went missing." },
      },
      choices = {
        { text = "Your secret's safe with me.", next = "BACK", reply = "Of course it is. Nobody would believe you.", fx = { affinity = 1 } },
        { text = "Back to my questions, then.", next = "BACK" },
      },
    },
    watch = {
      lines = {
        { id = "ak_wa_default", text = "Peaceful isn't the word I'd use, friend. The Al'Aketh have been watching this village from afar for some time now, and somebody ought to be watching them back." },
      },
      choices = {
        { text = "What have you seen of them?", next = "watch2", fx = { learn = { "al_aketh" } } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    watch2 = {
      big = true,
      lines = {
        { id = "ak_w2_default", text = "Grey robes on the hill paths at dusk, and people who stand very still and stare at the sky as though it owed them money. Riling the sprites by the standing stones was a step further than they've gone before, and I don't care for where the steps are leading." },
      },
      choices = {
        { text = "Then strike at them first, before they grow bolder.", next = "BACK", reply = "Bold, and not entirely wrong. Just make sure you know which of them is holding the knife.", fx = { align = { light = -1 }, trait = { brave = 1 } } },
        { text = "Most of them are only frightened. Watch, don't strike.", next = "BACK", reply = "Kinder than I'd have put it, but that's what I'm doing. Frightened people are very easy to read.", fx = { affinity = 1, align = { light = 1 }, trait = { kind = 1 } } },
        { text = "What do they want with Thendal?", next = "watch3" },
      },
    },
    watch3 = {
      lines = {
        { id = "ak_w3_default", text = "Followers, mostly, because a cult always wants more of those. They kneel to Al'Akir as the true lord of Skywall, and frightened youngsters with no spirits left to talk to make the easiest converts there are." },
        { id = "ak_w3_aketh", when = { origin = "skyborne_former_alaketh" },
          text = "You'd know that better than I would, I think, and don't look so surprised that I know it. They want followers, and frightened youngsters with no spirits left to talk to are the easiest converts there are." },
      },
      choices = {
        { text = "Then I'll keep my eyes open on the hill paths.", next = "BACK", fx = { affinity = 1, trait = { cautious = 1 } } },
        { text = "I've heard enough of cults for one day.", next = "BACK" },
      },
    },
    xrunner = {
      lines = {
        { id = "ak_xr_default", text = "I'd guessed as much, and I'll not ask who was buying. The Council of Elders never caught you, and I'd keep it that way, because windstones only grow dearer as the pylons fail." },
      },
      choices = {
        { text = "I only carried them. I never asked what for.", next = "BACK", reply = "The wisest thing a runner can say, and the least true. Keep saying it.", fx = { affinity = 1, trait = { cautious = 1 }, learn = { "windstones" } } },
        { text = "Let's leave that road behind us.", next = "BACK" },
      },
    },
    xgo = {
      lines = {
        { id = "ak_xg_default", text = "You know this trade better than half the people I've trained, because carrying words between those two orders takes more nerve than carrying a knife. Did either side ever tell you the whole truth?" },
      },
      choices = {
        { text = "Never. Both hid more than they said.", next = "BACK", reply = "Good, you were paying attention. That's worth more than any blade I could sell you.", fx = { affinity = 1, trait = { skeptical = 1 }, learn = { "two_orders" } } },
        { text = "Sometimes, when they were frightened enough.", next = "BACK", reply = "Fear's an honest sort of liar. Remember that one.", fx = { trait = { witty = 1 }, learn = { "two_orders" } } },
      },
    },
  },

  topics = {
    knows = { { id = "ak_tp_knows", text = "I know who walks the hill paths after dark, and who'd rather I didn't. Ask, and I'll decide how much to tell you." } },
    advice = { { id = "ak_tp_ad", text = "Never stand in a doorway, never sit with your back to one, and never tell anyone the third thing." } },
    al_aketh = { { id = "ak_tp_aketh", text = "Grey robes, shaved heads and a great deal of staring at the sky. They're watching Thendal, and I'm watching them, and so far I'm better at it.", next = "watch" } },
    two_orders = { { id = "ak_tp_orders", text = "Both orders would like you to believe the other is lying, and both are right more often than they'd care to hear." } },
    windstones = { { id = "ak_tp_wind", text = "A windstone is worth whatever the person holding it is willing to lose, and lately people are willing to lose a great deal." } },
    highborne = { { id = "ak_tp_highborne", text = "Our ancestors left Eldre'Thalas rather than kneel to a prince, and I've always admired anyone who knows when to leave a room." } },
    _none = { { id = "ak_tp_none", text = "If I knew, I'd charge you for it, and since I'm not charging, you can draw your own conclusions." } },
  },
}

---------------------------------------------------------------------------
-- Dorii Brightwhisper: High Order mage trainer, ground floor of the great
-- tree among her books. The arcane has waned; she means to recover it.
---------------------------------------------------------------------------
P:NPC {
  key = "zep_dorii", id = TODO_NPC("Dorii Brightwhisper"), name = "Dorii Brightwhisper", title = "Mage Trainer",
  bible = "bibles/zephras.md", role = "trainer", tier = "quest",
  communities = { "zephras_isle" }, temper = { "measured", "fussy" }, values = { "knowledge", "curious" },
  notices = { "class", "race", "origin" },

  impression = {
    first = "She keeps a finger in one book while she talks about another.",
    third = "{name} met Dorii Brightwhisper of the High Order, Thendal Village's mage trainer, who keeps the old books in the great tree and means to recover what her people have forgotten.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, my favourite visitor returns! Come in, and you may even lean on the third shelf, just this once." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Good day. Mind the stack by your foot, and please don't touch anything; you've disturbed my order before." },
    { id = "g_default", text = "Good day. Mind the stack by your foot; it is in an order, even if it doesn't look like one." },
    { id = "g_mage", when = { class = "MAGE" }, text = "Ah, my student. Come in, and please don't lean on the third shelf." },
    { id = "g_ws", when = { race = "Skyborne", faction = "Horde" }, text = "A Windshaper among my books? Come in, then; a book has never yet asked its reader which order they belong to." },
  },

  notice = {
    { id = "n_highorder", cat = "origin", when = { origin = "skyborne_high_order" },
      text = "You look at my shelves the way your family must have looked at theirs, counting what's there and grieving what isn't. Your line kept its books through every drift of the isles, and I'd very much like to know which ones." },
    { id = "n_lumin", cat = "origin", when = { origin = "skyborne_luminarian_scholar" },
      text = "You've read Luminarian, I can tell, because you're squinting at my notes as though they've got the magesmith wrong. They may have, and I'd welcome a correction from someone who's actually studied the work." },
    { id = "n_lock", cat = "class", when = { class = "WARLOCK" },
      text = "Whatever that is you're carrying, it's the very thing our ancestors fled Eldre'Thalas to escape. Keep it well away from my books, if you please." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "do_h_default", key = true, text = "I'm Dorii Brightwhisper of the High Order, and I teach the arcane here in Thendal. The power of the arcane has waned among our people over the millennia, so half my work is finding out what we've forgotten, and the other half is stopping my students from setting fire to what's left." },
        { id = "do_h_active", tags = { "news" }, when = { questActive = TODO_QUEST("A Student of the Arcane") },
          text = "You've looked into my recall crystal, I hope, and not simply carried it about in your pocket. Stand in the light a moment and let me have a proper look at you." },
        { id = "do_h_done", tags = { "news" }, when = { questDone = TODO_QUEST("A Student of the Arcane") },
          text = "You'll make a fine mage, I think, provided you read a great deal more than you cast for the first few years. Come back whenever you're ready for your next lesson." },
        { id = "do_h_ws", when = { race = "Skyborne", faction = "Horde" },
          text = "You're welcome to read here, Windshaper, whatever Falorne may say about it. I would only ask that you not lecture me about the spirits while you turn my pages." },
      },
      again = {
        { id = "do_h_again", text = "Another question? Good; questions are the only thing in here that don't gather dust." },
        { id = "do_h_again2", text = "I'm listening. I can read and listen at once, whatever my apprentices claim." },
      },
      choices = {
        { text = "What have our people forgotten?", next = "lost" },
        { text = "Some of these books look older than the village.", next = "books" },
        { text = "I heard your apprentices once tried to drain the stones.", next = "drain" },
        { text = "Do you and Falorne agree about the Windshapers?", next = "orders" },
        { text = "I'm ready for my next lesson.", next = "BUSINESS", when = { class = "MAGE" } },
        { text = "My spells feel wrong near the ley lines.", next = "xley", when = { class = "MAGE" } },
        { text = "I'll let you get back to your reading.", next = "END" },
      },
    },
    lost = {
      lines = {
        { id = "do_lo_default", text = "Nearly everything that mattered, if I'm to be honest. Our ancestors carried what books they could out of Eldre'Thalas, and over long ages among the clouds, with the spirits doing the hard work for us, whole branches of study simply fell out of use." },
      },
      choices = {
        { text = "Which loss troubles you most?", next = "lost2" },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    lost2 = {
      lines = {
        { id = "do_l2_default", text = "The reasons, more than the spells. We can still cast a good many of the old workings, but hardly anyone alive can tell you why half of them work, and a mage who doesn't know why is only reciting." },
      },
      choices = {
        { text = "Then what's a student to do about it?", next = "lost3" },
        { text = "Another question, if I may.", next = "BACK" },
      },
    },
    lost3 = {
      lines = {
        { id = "do_l3_default", text = "Ask why, every single time, and write down the answer when you find one, because the next student will need it. Tell me, if you found a working nobody understood, would you study it first, or cast it to see?" },
      },
      choices = {
        { text = "I'd study it first, properly, before I cast a word.", next = "BACK", reply = "Good. That is the right answer, and also the dull one, which is how you can tell.", fx = { affinity = 2, trait = { cautious = 1 } } },
        { text = "I'd cast it. Some things are only learned by doing.", next = "BACK", reply = "So said both of the apprentices with singed eyebrows. Do take notes before the smoke clears.", fx = { affinity = -1, trait = { brave = 1 } } },
      },
    },
    books = {
      lines = {
        { id = "do_bo_default", text = "Older than the village, and a few are older than Zephras as a home to us, which is why I'd thank you not to lean on that pile. The great tree keeps them dry, and the High Order keeps them from going the way of everything else we've lost." },
      },
      choices = {
        { text = "May I read some of them?", next = "books2" },
        { text = "I'll keep my elbows to myself. Something else.", next = "BACK" },
      },
    },
    books2 = {
      lines = {
        { id = "do_b2_default", text = "You may, once you've learned to turn a page without tearing it, which is harder than it sounds with paper this old. Begin with the primers on the bottom shelf, and don't let the illuminated ones tempt you, because the pretty books always have the dangerous footnotes." },
      },
      choices = {
        { text = "The bottom shelf it is.", next = "BACK", fx = { affinity = 1, trait = { curious = 1 } } },
        { text = "Back to my questions, then.", next = "BACK" },
      },
    },
    drain = {
      lines = {
        { id = "do_dr_default", text = "Dalia told you that, I suppose, and Dalia is right, which I find very tiresome. Two of my apprentices decided a windstone was simply a jar of magic waiting to be opened, and they learned otherwise in front of half the village." },
      },
      choices = {
        { text = "What became of them?", next = "drain2" },
        { text = "Let's leave your apprentices in peace.", next = "BACK" },
      },
    },
    drain2 = {
      lines = {
        { id = "do_d2_default", text = "Singed eyebrows, a cracked stone and a week of copying texts by candlelight, which is the punishment I'd have wanted at their age, though they didn't thank me for it. The stones are bound up with the isle's magic in ways we don't fully understand, and I won't have my students experimenting on the ground we stand on." },
      },
      choices = {
        { text = "That seems a fair punishment.", next = "BACK", fx = { affinity = 1, learn = { "windstones" } } },
        { text = "I'd like to ask about something else.", next = "BACK", fx = { learn = { "windstones" } } },
      },
    },
    orders = {
      big = true,
      lines = {
        { id = "do_or_default", text = "Falorne and I agree about the goal and almost nothing about the manners. The Windshapers are mistaken to wait on spirits who've gone silent, but I would rather prove them wrong in a book than in a quarrel at the standing stones." },
        { id = "do_or_ws", when = { race = "Skyborne", faction = "Horde" },
          text = "Falorne and I agree about the goal and almost nothing about the manners. I think your order is mistaken to wait on spirits who've gone silent, but I would rather prove it in a book than in a quarrel at the standing stones." },
      },
      choices = {
        { text = "The High Order is right. We should master our own magic.", next = "BACK", reply = "We should, and carefully, which is the part Falorne tends to skip. Read first, then master.", fx = { affinity = 1, align = { order = 1 }, learn = { "two_orders" } } },
        { text = "The Windshapers may be right. The spirits could yet return.", next = "BACK", reply = "They may, and I'll write it down most gladly if they do. Until then, I'll keep reading.", fx = { align = { order = -1 }, learn = { "two_orders" } } },
        { text = "Enough of the orders. Something else.", next = "BACK", fx = { learn = { "two_orders" } } },
      },
    },
    xley = {
      lines = {
        { id = "do_xl_default", text = "You've noticed it, then, and good for you, because most students blame themselves. The ley lines are breaking through the surface of the isle here and there, and casting near one is like trying to write a letter while someone keeps shaking the desk." },
        { id = "do_xl_lumin", when = { origin = "skyborne_luminarian_scholar" },
          text = "You'd know it better than most, having studied Luminarian, because the magesmith's work assumed a steady isle beneath it. The ley lines are breaking through the surface here and there, and casting near one is like writing a letter while someone shakes the desk." },
      },
      choices = {
        { text = "Can the ley lines be steadied?", next = "xley2" },
        { text = "I'll mind the desk. Something else.", next = "BACK" },
      },
    },
    xley2 = {
      lines = {
        { id = "do_x2_default", text = "Perhaps, if we understood them better, which is precisely why Falorne has the young ones out reading them. I'll tell you what I tell all my students: write down everything strange you feel when you cast, because one day those notes may matter more than the spell." },
      },
      choices = {
        { text = "I'll keep notes, then.", next = "BACK", fx = { affinity = 1, trait = { curious = 1 } } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "do_tp_knows", text = "I know the arcane, what's left of the old books, and which of my apprentices not to stand beside. Ask about any of the three." } },
    advice = { { id = "do_tp_ad", text = "Read twice, cast once, and never trust a spell you can't explain to a child." } },
    two_orders = { { id = "do_tp_orders", text = "The High Order means to recover what our people lost, and the Windshapers mean to wait for it to be handed back. I know which I'd rather put my name to.", next = "orders" } },
    highborne = { { id = "do_tp_highborne", text = "The Highborne were brilliant and reckless in equal measure, and the High Order has inherited the brilliance. I spend most of my days making sure we haven't inherited the rest." } },
    windstones = { { id = "do_tp_wind", text = "A windstone isn't a jar of magic waiting to be opened, whatever my apprentices once thought. It's a piece of the isle's own working, and I'd sooner crack a book than crack one of those.", next = "drain" } },
    dalaran = { { id = "do_tp_dalaran", text = "The Kirin Tor keep libraries I'd give a great deal to see, and Falorne speaks of them constantly. I'd settle for knowing what's missing from my own shelves first." } },
    _none = { { id = "do_tp_none", text = "I haven't read anything on that, which is rare enough that I'll make a note of it." } },
  },
}

---------------------------------------------------------------------------
-- Xyton Silverwind: druid trainer, ground floor of the great tree. Keeper of
-- druidic lore; few druids among the Skyborne; the ursera and the balance.
---------------------------------------------------------------------------
P:NPC {
  key = "zep_xyton", id = TODO_NPC("Xyton Silverwind"), name = "Xyton Silverwind", title = "Druid Trainer",
  bible = "bibles/zephras.md", role = "trainer", tier = "quest",
  communities = { "zephras_isle" }, temper = { "warm", "patient" }, values = { "kind", "patience" },
  notices = { "class", "race", "origin" },

  impression = {
    first = "There are fresh claw marks on his arm, and he doesn't seem to mind them.",
    third = "{name} met Xyton Silverwind, Thendal Village's druid trainer, one of the few druids among the Skyborne, who tries to keep the isle's beasts and its people in balance.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, you've come back to me, friend. Sit among the roots and tell me what the forest said to you today." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You return. Mind the roots as you come in, and mind your words while you're here." },
    { id = "g_default", text = "Well met, friend. Mind the roots as you come in; they were here long before the floor was." },
    { id = "g_druid", when = { class = "DRUID" }, text = "Ah, you've come back to me. Sit, and tell me what the forest said to you today." },
    { id = "g_outsider", when = { ["not"] = { race = "Skyborne" } }, text = "A guest from below the clouds, here among the roots. Be welcome, and be easy." },
  },

  notice = {
    { id = "n_nightclaw", cat = "origin", when = { origin = "skyborne_nightclaw" },
      text = "You move like someone who learned in Shadowgale, quiet and a little wary of being seen. The Nightclaw keep their own counsel, and I won't ask you to break it." },
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "Your companion looks well fed and well loved, which tells me more about you than anything you're likely to say." },
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "One of the tauren, and you walked in under the great tree as gently as a deer. Your people know the land the way mine once knew the wind, I think." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "xy_h_default", key = true, text = "I'm Xyton Silverwind, and I keep what druidic lore our people still have. Everything that lives on this isle is woven together like one great tapestry, and a druid's work is to keep any single thread from pulling the rest apart." },
        { id = "xy_h_active", tags = { "news" }, when = { questActive = TODO_QUEST("A Student of Nature") },
          text = "You found my parchment, then, and read it before you came, which is more than most do. Come and sit, because I'd like to know who you are before I teach you anything." },
        { id = "xy_h_done", tags = { "news" }, when = { questDone = TODO_QUEST("A Student of Nature") },
          text = "You've set your feet on the path of the fang, the claw, the feather and the branch. It isn't an easy road, but you won't walk it alone while I'm here to walk beside you." },
        { id = "xy_h_druid", when = { class = "DRUID", ["not"] = { race = "Skyborne" } },
          text = "A druid from below the clouds, and I'd hoped one of you might find your way up here someday. There are few enough of us on Zephras that I'm glad of any company on the path." },
      },
      again = {
        { id = "xy_h_again", text = "There's no hurry under this tree." },
        { id = "xy_h_again2", text = "The roots and I have all afternoon, friend." },
      },
      choices = {
        { text = "Why are there so few druids among our people?", next = "few", when = { race = "Skyborne" } },
        { text = "Are there really so few druids among the Skyborne?", next = "few", when = { ["not"] = { race = "Skyborne" } } },
        { text = "The fang, the claw, the feather and the branch?", next = "forms" },
        { text = "Valreaa says you tried to calm the ursera.", next = "ursera" },
        { text = "Teach me the next step, Xyton.", next = "BUSINESS", when = { class = "DRUID" } },
        { text = "I learned among the Cenarion Circle's druids.", next = "xcircle", when = { origin = "skyborne_circle_student" } },
        { text = "My people have walked the druid's path a long time.", next = "xbelow", when = { class = "DRUID", ["not"] = { race = "Skyborne" } } },
        { text = "Be well, Xyton.", next = "END" },
      },
    },
    few = {
      lines = {
        { id = "xy_fe_default", text = "When did you last kneel and listen to a root? Most of us forgot the earth beneath our feet was alive, we leaned on the wind spirits for so long. The Windshapers listen to the sky and the High Order reads its books, and very few think to listen lower." },
      },
      choices = {
        { text = "Then how did you come to it?", next = "few2" },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    few2 = {
      lines = {
        { id = "xy_f2_default", text = "Slowly, and mostly by being stubborn. I spent years watching the vuldren graze and the hawks hunt before anything in the forest decided I was worth answering, and I'd tell any student to expect the same." },
      },
      choices = {
        { text = "And which order claims you, then?", next = "few3" },
        { text = "Another question, if you don't mind.", next = "BACK" },
      },
    },
    few3 = {
      big = true,
      lines = {
        { id = "xy_f3_default", text = "Neither, if I can help it, and both, when either needs me. The forest doesn't care about robes, though I've been asked to choose more than once, so tell me, what would you say to someone who asked it of you?" },
      },
      choices = {
        { text = "I'd choose. A people needs someone to lead it.", next = "BACK", reply = "That's fair, and I won't think less of you for it. Only don't let your order choose your friends.", fx = { align = { order = 1 }, trait = { stern = 1 } } },
        { text = "I'd refuse. No order owns the forest, or me.", next = "BACK", reply = "It took me years to learn that. Be gentle with the ones who do choose.", fx = { affinity = 2, align = { order = -1 }, trait = { kind = 1 } } },
        { text = "I'd change the subject, as I'm doing now.", next = "BACK", reply = "Ha! A druid's answer if ever I heard one.", fx = { trait = { witty = 1 } } },
      },
    },
    forms = {
      lines = {
        { id = "xy_fo_default", text = "It's only the old way of naming all that lives, the beasts that hunt and the birds that fly and the green things that take root. A druid learns from each of them in turn, and I've found the branch the hardest teacher by far, because it never hurries." },
      },
      choices = {
        { text = "The branch is the hardest? I'd have guessed otherwise.", next = "forms2" },
        { text = "I'd like to ask about something else.", next = "BACK" },
      },
    },
    forms2 = {
      lines = {
        { id = "xy_o2_default", text = "Patience, and young druids never bring any with them. A tree can't run from a storm or chase its supper, so it must bear whatever comes. You'll learn it too, I expect, after the forest has made you wait a few times." },
        { id = "xy_o2_nightclaw", when = { origin = "skyborne_nightclaw" },
          text = "A tree can't run from a storm, so it must be patient with whatever comes. The Nightclaw understood that better than anyone, I think, which is why they've never once hurried to tell the rest of us anything." },
      },
      choices = {
        { text = "I'll try to be patient, then.", next = "BACK", fx = { affinity = 1, trait = { patient = 1 } } },
        { text = "Back to what I wanted to ask.", next = "BACK" },
      },
    },
    ursera = {
      lines = {
        { id = "xy_ur_default", text = "Valreaa is kind to call it trying. I went out to the den to speak with them and came back with these marks on my arm, because a starving beast has no room in its head for any voice but its hunger's." },
      },
      choices = {
        { text = "They're starving? What's gone wrong?", next = "ursera2" },
        { text = "Those marks look painful. Something else.", next = "BACK" },
      },
    },
    ursera2 = {
      lines = {
        { id = "xy_u2_default", text = "The isle is crumbling at its edges, and the vuldren in the grove have gone uneasy, as though they can feel its magic slipping out of balance. When the land grows thin, the beasts go hungry, and the hungriest come looking near the village." },
      },
      choices = {
        { text = "So the village and the den are both hungry.", next = "ursera3" },
        { text = "That's grim. Let's talk of other things.", next = "BACK" },
      },
    },
    ursera3 = {
      big = true,
      lines = {
        { id = "xy_u3_default", text = "Both of them, yes, and both with young to feed. Rangers have to keep the children safe and I don't fault them for it, but tell me, when the village and the den go hungry together, whose side should a druid take?" },
        { id = "xy_u3_druid", when = { class = "DRUID" },
          text = "Both of them, yes, and both with young to feed. You'll be asked this question yourself one day, so you may as well answer it now: when the village and the den go hungry together, whose side does a druid take?" },
      },
      choices = {
        { text = "The village's. Our children come before any beast.", next = "BACK", reply = "Most would say the same, and I can't call it wrong. Only remember the beasts didn't break the isle.", fx = { align = { light = -1 }, trait = { stern = 1 } } },
        { text = "The beasts'. They never asked the isle to crumble.", next = "BACK", reply = "You've a gentle heart, and Valreaa would sigh at you. I'm glad of you all the same.", fx = { affinity = 2, align = { light = 1 }, trait = { kind = 1 } } },
        { text = "Neither. A druid keeps the balance, not a side.", next = "BACK", reply = "That's the answer I give, and I've the claw marks to show how hard it is to keep.", fx = { affinity = 1, trait = { patient = 1 } } },
      },
    },
    xcircle = {
      lines = {
        { id = "xy_xc_default", text = "Our cousins who pray to the moon taught you, and I envy you such teachers. Keep what they gave you, but listen for the wind and the stone here as well, because this isle has its own voice and doesn't speak Darnassian." },
      },
      choices = {
        { text = "I'll listen for both, Xyton.", next = "BACK", fx = { affinity = 1, learn = { "cenarion_circle" } } },
        { text = "Let me ask about something else.", next = "BACK", fx = { learn = { "cenarion_circle" } } },
      },
    },
    xbelow = {
      lines = {
        { id = "xy_xb_default", text = "Your people have tended that path for a long while, and mine are only beginning to learn it. Tell me, do the forests below the clouds speak as plainly as I've heard they do?" },
      },
      choices = {
        { text = "They speak, if you're patient enough to listen.", next = "BACK", reply = "I'd hoped so, and feared it. Patience is what we have least of.", fx = { affinity = 2, trait = { patient = 1 } } },
        { text = "Plainer than this place. Your isle mumbles.", next = "BACK", reply = "I'll grant you that, and lately it mumbles in its sleep.", fx = { affinity = 1, trait = { witty = 1 } } },
      },
    },
  },

  topics = {
    knows = { { id = "xy_tp_knows", text = "I know the beasts of this isle and the green things that feed them, and a little of how to listen to both. Ask, friend." } },
    advice = { { id = "xy_tp_ad", text = "Watch an animal for a whole day before you decide what it is. Most of them will surprise you, and so will most people." } },
    two_orders = { { id = "xy_tp_orders", text = "The Windshapers want the sky back and the High Order want the books back. I'd settle for the ground staying where it is." } },
    the_elements = { { id = "xy_tp_elements", text = "The wind went quiet, but the soil didn't, nor the rain, nor the roots. I wish more of our people would notice what's still talking." } },
    elune = { { id = "xy_tp_elune", text = "Our cousins below the clouds pray to the moon, and they've kept the druid's way far longer than we have. I'll not argue with anyone who's walked a path ten thousand years." } },
    al_aketh = { { id = "xy_tp_aketh", text = "They riled the sprites by the standing stones, and the sprites only answer what they feel. Whatever the cult wants, it's feeling a great deal of anger to get it." } },
    _none = { { id = "xy_tp_none", text = "The forest hasn't told me about that, and I've learned not to put words in its mouth." } },
  },
}
