-- Nori Pridedrift, wandering Coldridge Valley with his Scalding Mornbrew. Voice: bibles/nori_pridedrift.md
-- Always running late, always short of mugs, always sure his brew is the best thing in the valley.
local P = RPGDialogueAPI:Pack("rpgd.ironforge")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "nori_pridedrift", id = TODO_NPC("Nori Pridedrift"), name = "Nori Pridedrift",
  bible = "bibles/nori_pridedrift.md", role = "questgiver", tier = "quest",
  communities = { "coldridge" }, temper = { "flustered" }, values = { "craft", "friendly" },
  notices = { "speed", "cold" },

  impression = {
    first = "He worries about his mugs more than his customers.",
    third = "{name} met Nori Pridedrift, who carries hot Scalding Mornbrew around Coldridge Valley and counts every one of his mugs.",
  },

  greetings = {
    { id = "dp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, it's you! Have a cup o' mornbrew, it's scaldin', just how ye like it!" },
    { id = "dp_cold", when = { metBefore = true, disposition = { max = 34 } }, text = "Och, it's yerself. Mind the pot, an' mind yerself." },
    { id = "g_brew", text = "Mind the pot, it's scaldin'! That's the whole point o' mornbrew, mind." },
    { id = "g_back", when = { metBefore = true }, text = "There ye are! I don't suppose ye've seen a stray mug lyin' about, have ye?" },
    { id = "g_run", when = { questActive = TODO_QUEST("Scalding Mornbrew Delivery") }, text = "Why are ye still standin' here? It's goin' cold, run!" },
    { id = "g_mug", when = { questActive = TODO_QUEST("Bring Back the Mug") }, text = "Ye've got my mug? Oh, bless ye, I'm down tae three." },
    { id = "g_away", when = { away = 14 }, text = "Gone {away}, an' I've lost two mugs in that time. I'm no' sayin' it's yer doin', but I'm no' sayin' it isn't." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "Ye ran my brew tae Durnan when ye were green as a sprout, an' now look at ye. I'd let ye carry the whole pot." },
    { id = "g_word_pleased", when = { word = "pleased" }, text = "Folk over their mornbrew have been sayin' kind things about ye. That's the best place fer news, over a hot cup." },
    { id = "g_word_lie", when = { word = "caughtLying" }, text = "They tell me ye told somebody a tale that didn't hold. Just don't tell me ye returned a mug when ye didn't." },
  },

  notice = {
    { id = "n_fast", cat = "speed", when = { class = { "ROGUE", "HUNTER" } },
      text = "Ye've got quick feet, I can see it. Quick feet beat strong arms in my trade, for mornbrew's no good cold." },
    { id = "n_cold", cat = "cold", when = { race = { "Gnome", "Human", "NightElf" } },
      text = "Ye're shiverin'. A cup o' mornbrew would sort that, if I had one tae spare, which I don't, but I will tomorrow." },
  },

  start = "hello",
  nodes = {
    q4_recruits = {
      lines = {
        { id = "q4_recruits_l", text = "Every one, for they all come stumblin' out o' Anvilmar half asleep, an' the smell o' the pot finds them before Sten Stoutarm does. Dwarves an' gnomes both, these days, an' the gnomes always ask what's in it before they drink, while the dwarves ask after." },
      },
      choices = {
        { text = "And what kind of recruit am I?", next = "q4_recruits2" },
        { text = "The gnomes have the right idea.", next = "BACK", reply = "Aye, they do, an' they still drink it. Sten says the ones who rush off wi'out a hot cup are the ones he has tae send search parties for." },
        { text = "I'll leave the recruits to Sten. Something else.", next = "BACK" },
      },
    },
    q4_recruits2 = {
      lines = {
        { id = "q4_recruits2_l", text = "Ye're the kind that stops tae talk tae the brew-dwarf, which means ye'll either do well or get lost lookin' for the troll caves. Sten says the ones who rush off wi'out a hot cup are the ones he has tae send search parties for, an' I believe him." },
        { id = "q4_recruits2_low", when = { maxLevel = 6 }, text = "Ye're a fresh one, I'd wager, wi' the snow still meltin' off yer boots an' Anvilmar's dust on yer sleeves. Have a cup before ye go up the valley, for Sten sends search parties for the ones who rush off cold." },
      },
      choices = {
        { text = "Then I'll take my time.", next = "BACK", reply = "Good. The troggs aren't goin' anywhere, more's the pity." },
        { text = "I've been lost already, twice.", next = "BACK", reply = "Only twice? Then ye're ahead o' most, an' ye've earned yer cup.", fx = { affinity = 1 } },
      },
    },
    q4_hot = {
      lines = {
        { id = "q4_hot_l", text = "Wool, an' speed, an' a wee bit o' cheatin'. I wrap every mug in a scrap o' boar felt before it leaves the pot, an' I run, which is why ye'll never see me walk anywhere in this valley." },
      },
      choices = {
        { text = "What's the cheating part?", next = "q4_hot2" },
        { text = "I did wonder why you were always out of breath.", next = "BACK", reply = "Now ye know. I brew it hotter than it ought tae be, too, so it's merely scaldin' by the time it gets where it's goin'." },
        { text = "Wool and running. Fair. Another question, Nori.", next = "BACK" },
      },
    },
    q4_hot2 = {
      lines = {
        { id = "q4_hot2_l", text = "I brew it hotter than it ought tae be, so it's merely scaldin' by the time it gets where it's goin'. Durnan says the first sip takes the skin off his tongue, an' he's said it every mornin' for years, an' he's never once asked me tae change it." },
      },
      choices = {
        { text = "That's not cheating, that's craft.", next = "BACK", reply = "Craft! I like that better. I'll tell Durnan it's craft next time he complains.", fx = { affinity = 1 } },
        { text = "Poor Durnan's tongue.", next = "BACK", reply = "His tongue's tougher than his boots by now, an' twice as old." },
      },
    },
    w2_water = {
      lines = {
        { id = "w2_water_l0", text = "From the spring above Anvilmar, an' I'll no' use anythin' else. Snow-water's too flat, an' the stream by the troll caves tastes o' troll, which I'll no' describe tae ye." },
      },
      choices = {
        { text = "You walk to the spring every morning?", next = "w2_water_walk" },
        { text = "Water's water.", next = "BACK" },
      },
    },
    w2_water_walk = {
      lines = {
        { id = "w2_water_walk_l0", text = "Every mornin' before dawn, wi' two buckets an' a lantern. The recruits think I'm daft, but they line up for the brew all the same, so I reckon I'm daft in a useful way." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Nori Pridedrift, an' this is Scalding Mornbrew, the finest thing tae happen tae a cold mornin' since fire. Everyone in the valley drinks it, an' everyone in the valley wants it now." },
        { id = "h_before", when = { questBefore = TODO_QUEST("Scalding Mornbrew Delivery") },
          text = "Gah, I was meant tae have this cup tae Durnan Furcutter in Anvilmar ages ago, but Grelin up by the troll caves wanted his first. Ye look fast; d'ye think ye could get it there before it cools?" },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("Scalding Mornbrew Delivery") },
          text = "Anvilmar's northeast, dug intae the mountain, an' Durnan's inside. Don't stop tae fight anythin', for Durnan didn't order it chilly." },
        { id = "h_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("Bring Back the Mug"), days = 3 } },
          text = "My mug, home safe! Ye've no idea how many o' these walk off wi' recruits who swear they'll bring them back." },
        { id = "h_dwarf", when = { race = "Dwarf" },
          text = "A dwarf who knows the cold! Ye'll appreciate a proper mornbrew, then, an' no' just drink it tae stay alive." },
      },
      again = {
        { id = "h_again", text = "Quick, now, what is it? The pot's waitin'." },
        { id = "h_again2", text = "I've a minute before somebody shouts fer a cup, so let's have it." },
      },
      choices = {
        { text = "What's in Scalding Mornbrew?", next = "brew" },
        { text = "You keep a close eye on those mugs, don't you?", next = "mugs" },
        { text = "You must have a few regular customers.", next = "customers" },
        { text = "Couldn't a mage just warm the cup?", next = "mage", when = { class = "MAGE" } },
        { text = "I can run it for you.", next = "BUSINESS" },
        { text = "Where do you get your water for the mornbrew?", next = "w2_water" },
        { text = "You must see every new recruit who comes through Anvilmar.", next = "q4_recruits" },
        { text = "How do you keep the brew hot out in this snow?", next = "q4_hot" },
        { text = "I'll let you get on, Nori.", next = "END" },
      },
    },
    brew = {
      lines = { { id = "b_default", text = "Now that's a family secret, an' I'll take it tae my grave. I'll tell ye this much: it's hot, it's dark, an' it'll make yer beard stand up straight." },
      },
      choices = {
        { text = "Then what makes it better than ale in the morning?", next = "brew_ale" },
        { text = "I don't have a beard.", next = "BACK", fx = { trait = { witty = 1 }, affinity = 1 } },
      },
    },
    brew_ale = {
      lines = { { id = "ba_default", text = "Ale in the mornin' makes a dwarf sleepy by noon, an' mornbrew keeps him swingin' an axe till supper. The Thunderbrews down in Kharanos don't like me sayin' it, so I say it quietly." },
      },
      choices = {
        { text = "The Thunderbrews must see you as a rival.", next = "brew_rival" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    brew_rival = {
      big = true,
      lines = { { id = "br_default", text = "A rival, me? I sell a few cups in a cold valley, an' they've a whole distillery. But I'll admit I'd love tae see a mornbrew stall in Kharanos one day, right next tae their door." },
      },
      choices = {
        { text = "Go for it. A good brew earns its place anywhere.", next = "BACK", reply = "Och, ye're kind tae say it, an' maybe one day I will, if I can ever get the mornin' brew tae Coldridge before it's cold, never mind Kharanos.", fx = { align = { order = -1 }, affinity = 1 } },
        { text = "Mind your own valley, Nori, because Kharanos is their ground.", next = "BACK", reply = "Aye, aye, ye're right, an' the Thunderbrews would have my mugs in the snow by noon, but a dwarf can dream o' a wee stall while he's pourin'.", fx = { align = { order = 1 } } },
        { text = "Can we turn to something else, Nori?", next = "BACK" },
      },
    },
    mugs = {
      lines = { { id = "m_default", text = "Every one I lose is a cup I cannae sell, an' I've only a handful. The recruits wander off wi' them up the hills, an' the troggs don't return anythin'." },
      },
      choices = {
        { text = "Surely cheaper cups would do?", next = "mugs_cheap" },
        { text = "I'll bring back any I find.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    mugs_cheap = {
      lines = { { id = "mc_default", text = "Cheaper cups crack when the brew goes in, for it's that hot. These were made in Ironforge tae take the heat, an' I paid more fer them than fer the pot." },
      },
      choices = { { text = "Let me ask you about something else, then.", next = "BACK" } },
    },
    customers = {
      lines = { { id = "c_default", text = "Durnan in Anvilmar, every mornin' without fail, an' Grelin out by the troll caves, for he says it keeps him awake through the watch. Sten Stoutarm drinks it standin' up at his post, which I take as a compliment." },
      },
      choices = {
        { text = "So Grelin drinks it on watch.", next = "customers_grelin" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    customers_grelin = {
      lines = { { id = "cg_default", text = "Aye, an' that's why I'm always late fer Durnan, for Grelin's on the way an' he's no' a patient dwarf before his cup. Don't tell Durnan I put Grelin first." },
      },
      choices = { { text = "I had something else on my mind.", next = "BACK", fx = { affinity = 1 } } },
    },
    mage = {
      lines = { { id = "mg_default", text = "Ye'd think so, but every mage who's tried has boiled it dry or frozen it solid. Mornbrew wants tae be scalding, no' magicked." },
      },
      choices = {
        { text = "Then I'll leave it to the pot.", next = "BACK", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },

  topics = {
    regard = {
      { id = "dp_rg", text = "Ye've been a real friend tae old Nori, an' I'd share my last cup o' mornbrew with ye." },
    },
    grievance = {
      { id = "dp_gv", text = "Ye've been rude tae me, an' I've got enough trouble keepin' the pot from spillin'." },
    },
    background = { { id = "tp_bg", text = "I make mornbrew an' I carry it round the valley before it goes cold. That's the whole of me, near enough." } },
    advice = { { id = "tp_ad", text = "Drink it hot an' bring back the mug. That's all I ask of anybody." } },
    booty_bay = { { id = "tp_booty_bay", text = "Booty Bay sends up coffee beans now an' then, an' they're bitter as a pirate's heart. I put them in the brew anyway, an' nobody's noticed." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "The Faire sells hot cocoa that's mostly water, an' I'd be ashamed tae serve it. Come by my stand an' I'll show ye what a hot drink should be." } },
    everlook = { { id = "tp_everlook", text = "Everlook should have the best hot drinks in the world, bein' that cold, but the goblins water everythin' down. I'd open a stand there if I could stand the goblins." } },
    _none = { { id = "tp_none", text = "No idea, friend, but ask me again after a cup. Everythin's clearer after a cup." } },
  },
}
