-- King Magni Bronzebeard. Voice: bibles/magni.md
-- Strong, stoic, carrying more grief than he lets the court see: a brother lost in Northrend,
-- a brother lost somewhere past the maps, a daughter in the hands of the Dark Iron.
local P = RPGDialogueAPI:Pack("rpgd.ironforge")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "magni", id = TODO_NPC("King Magni Bronzebeard"), name = "King Magni Bronzebeard",
  bible = "bibles/magni.md", role = "noble", tier = "major",
  communities = { "ironforge" }, temper = { "proud" }, values = { "brave", "honest", "lawful" },
  likesTone = "blunt", race = "Dwarf",
  notices = { "fel", "kin" },

  impression = {
    first = "Every inch a king, he hasn't forgotten how to be a dwarf.",
    third = "{name} stood before King Magni Bronzebeard in the High Seat of Ironforge.",
  },

  greetings = {
    { id = "g_overheard", when = { overheard = "ex_magni_archesonus" }, text = "Ye caught the bit about Uldaman, did ye? My brother's always findin' somethin', and I'm always the last tae read about it." },
    { id = "g_king", text = "Ye stand before the King of Ironforge. Speak up; the forges are loud." },
    { id = "g_dwarf", when = { race = "Dwarf" }, text = "One o' mine, by the look o' ye. Welcome home, whatever road ye've been walkin'." },
    { id = "g_hero", when = { minLevel = 50 }, text = "I know that face, an' so does every tavern from here tae Stormwind. Come, sit, an' tell me how the world's been treatin' ye." },
    { id = "g_incursion", when = { questDone = TODO_QUEST("Old Ironforge Incursion") },
      text = "There's the one who went down under my hall an' came back up again. Come in, come in." },
    { id = "g_away", when = { away = 14 }, text = "Ye've been gone from the mountain {away}, an' the forges kept singin' without ye. Welcome back tae Ironforge all the same." },
    { id = "g_away_long", when = { away = { min = 30, levels = 5 } }, text = "Ha! Ye've been away {away}, an' ye've come back carryin' yerself like a proper warrior o' the Alliance. Whatever ye've been fightin', I'd wager it fared worse than ye." },
    { id = "g_word_helped", when = { word = "helped" }, text = "My people tell me ye've been lendin' a hand about the city these past days. That's the sort o' news a king likes tae hear over his supper." },
    { id = "g_word_intim", when = { word = "intimidated" }, text = "I hear ye've been throwin' yer weight about among my folk. Ironforge doesnae take kindly tae bullies, friend, so mind yerself in my hall." },
  },

  notice = {
    { id = "n_warlock", cat = "fel", place = "before", when = { class = "WARLOCK" },
      text = "I know what ye are, an' so do my guards. Ye'll keep yer pets on a short chain while ye're in my hall, an' ye'll keep yer business short as well." },
    { id = "n_shaman", cat = "kin", when = { race = "Dwarf", class = "SHAMAN" },
      text = "A dwarf who speaks wi' the elements. My granddad swore the mountain had a voice. Maybe ye're just the first tae answer it." },
  },

  start = "hello",
  nodes = {
    opn_horde = {
      lines = {
        { id = "opn_horde_q", text = "The Regent's envoys tell me the orcs have a new warchief, this Thrall, who talks o' peace an' keeps tae his own corner o' Kalimdor. I fought his people when they burned Khaz Modan, so I'm no' the one tae ask. What d'ye make o' him?" },
      },
      choices = {
        { text = "He's kept his word so far. I'd give him the chance.", next = "opn_horde_r_trust", fx = { align = { light = 1 }, opinion = { warchief = "trust" } } },
        { text = "An orc's word lasts until he's hungry, Your Majesty.", next = "opn_horde_r_distrust", fx = { affinity = 1, align = { light = -1 }, trait = { stern = 1 }, opinion = { warchief = "distrust" } } },
        { text = "Watch him and keep the axes sharp. Both can be true.", next = "opn_horde_r_wary", fx = { trait = { practical = 1 }, opinion = { warchief = "wary" } } },
        { text = "They burned Khaz Modan. No treaty buys that back.", next = "opn_horde_r_hate", when = { race = "Dwarf" }, fx = { affinity = 1, align = { light = -1 }, opinion = { horde = "hate" } } },
        { text = "I came out of Lordaeron. I've worse enemies than orcs now.", next = "opn_horde_r", when = { origin = "human_lordaeron_refugee" }, fx = { opinion = { horde = "lesser_evil", scourge = "hate" } } },
        { text = "That's for kings to judge, not me.", next = "BACK" },
      },
    },
    opn_horde_r = {
      lines = {
        { id = "opn_horde_r_default", text = "Aye, the Plague's changed how we all reckon our enemies. I'll still keep an eye on the orcs, mind, but the walkin' dead come first." },
      },
      choices = {
        { text = "I had something else on my mind, Your Majesty.", next = "BACK" },
      },
    },
    opn_horde_r_trust = {
      lines = {
        { id = "opn_horde_r_trust", text = "Then I hope ye're right, an' I hope ye're there tae tell me so if ye're wrong. I've buried enough friends who trusted an orc's smile." },
      },
      choices = {
        { text = "I'd like to talk about something else, Your Majesty.", next = "BACK" },
      },
    },
    opn_horde_r_distrust = {
      lines = {
        { id = "opn_horde_r_distrust", text = "Ha! Ye'd do well in my Senate, though ye'd frighten half o' them. I'll no' argue wi' ye, for I've seen what hungry orcs do." },
      },
      choices = {
        { text = "Can we turn to something else, Your Majesty?", next = "BACK" },
      },
    },
    opn_horde_r_wary = {
      lines = {
        { id = "opn_horde_r_wary", text = "That's a soldier's answer, an' it's near enough the one I give the Regent. Peace is a fine thing tae have on the table, so long as the axe stays under it." },
      },
      choices = {
        { text = "I have another question for you, Your Majesty.", next = "BACK" },
      },
    },
    opn_horde_r_hate = {
      lines = {
        { id = "opn_horde_r_hate", text = "No, it doesnae, an' I'll no' insult the dead by pretendin' otherwise. But mind ye don't let the grudge do yer thinkin', or ye'll end up like the Dark Iron." },
      },
      choices = {
        { text = "I had something else on my mind, Your Majesty.", next = "BACK" },
      },
    },
    xpt_magni = {
      big = true,
      lines = { { id = "xpt_magni_default", text = "We think the same as we always have: a company's a clan ye choose, an' ye owe it what ye'd owe yer kin. My brothers an' I fought back tae back long before any o' us wore a crown, an' I'd still trust a band o' honest travellers over most o' the Senate." } },
      choices = {
        { text = "Then I'll stand by my company as I would by kin.", next = "BACK", reply = "Then ye're a dwarf at heart, whatever yer blood, an' I'll drink tae yer company the next time ye bring them through my gates.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Kin is kin. A company is just a contract that lasts.", next = "BACK", reply = "A contract, is it? Well, that's a cold way tae see it, but I've seen contracts outlast oaths, so I'll no' call ye wrong, only lonely.", fx = { align = { honor = -1 } } },
        { text = "Do you miss your brothers, Your Majesty?", next = "xpt_magni2" },
        { text = "I'll ask about something else.", next = "BACK" },
      },
    },
    xpt_magni2 = {
      lines = { { id = "xpt_magni2_default", text = "Every day, though in different ways, for Brann's off diggin' somewhere an' writes when he remembers, an' Muradin went north wi' Prince Arthas an' never came home. I keep a chair for each o' them at the table, an' some nights I catch myself waitin' for Muradin tae come in late an' complain about the ale." } },
      choices = {
        { text = "Perhaps one of them will come home yet, Your Majesty.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "When the throne lets me, which isnae often, for there's no air like the air above Kharanos an' no ram like an Amberstill ram. I've brought down a bear or two in my time, an' I'll tell ye about every one o' them if ye've an hour." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "When the throne lets me, which isnae often, for there's no air like the air above Kharanos. An' that's a fine {pet} ye have! Treat it well, for a beast that trusts ye is worth more than a mountain o' gold." },
      },
      choices = {
        { text = "I'd be honoured to hunt beside you someday, Your Majesty.", next = "BACK", reply = "Ha, I'd like that, I truly would, an' if the Senate ever gives me a week, I'll send for ye, an' we'll see whose arrow finds the bear first.", fx = { align = { honor = 1 } } },
        { text = "Royal hunts are for show. Real hunters go alone.", next = "BACK", reply = "Show? I'll have ye know I brought down a bear on a royal hunt wi' half my court watchin', an' it was the bear who put on the show, no' me.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Thievin' in my city, that's what they've been about, an' I'll no' have it, whatever good they think they're doin'. If ye want tae serve Ironforge from the shadows, go after the Dark Iron, for they've secrets in Shadowforge I'd like tae know, an' I'll forget yer friends' names for it." } },
      choices = {
        { text = "Then I'll serve the throne, Your Majesty, against the Dark Iron.", next = "BACK", reply = "Good, then we've a bargain, an' every Dark Iron secret ye bring me is one less reason for my guards tae ask what ye're doin' in my vaults.", fx = { align = { order = 1 } } },
        { text = "The Circle serves itself, Your Majesty. So do I.", next = "BACK", reply = "Then serve yerself well an' far from my treasury, rogue, because the throne has a long memory an' a longer reach than any circle.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "As guests who've earned their place, for the Mystic Ward has never been sharper an' the gnomes fight like dwarves twice their size. I'd only ask them tae stop blowin' holes in my walls when they practise." } },
      choices = {
        { text = "Ironforge's kindness deserves loyalty. I'll serve it well.", next = "BACK", reply = "Well said, an' the Mystic Ward will be glad of ye, so long as ye practise yer fire somewhere other than near my anvils.", fx = { align = { honor = 1 } } },
        { text = "Gnomes or dwarves, mages answer to their art first.", next = "BACK", reply = "Aye, I've heard that before, an' it's why there's a scorch mark on my study wall, but serve yer art well an' it'll serve Ironforge too.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    druid_q = {
      lines = { { id = "dq_default", text = "A great deal, I'd guess. Ye listen tae the forest an' we listen tae the mountain, an' the both of us know the world's older than any crown sittin' on it, mine included." } },
      choices = {
        { text = "The land comes before any crown, Your Majesty.", next = "BACK", reply = "The mountain would agree wi' ye, an' I'll no' quarrel, because I've felt its moods, an' I know it was here long before a Bronzebeard sat down.", fx = { align = { order = -1 } } },
        { text = "A strong crown is what keeps the land safe.", next = "BACK", reply = "Aye, an' that's the burden o' it, keepin' the land safe while the land itself doesnae care who wears the crown, but somebody must.", fx = { align = { order = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xcl_brd = {
      big = true,
      lines = { { id = "xcl_brd_default", text = "Then the Dark Iron have lost their emperor, an' I've lost the one enemy I could put a name tae. But naebody's brought my Moira through that gate yet, so maybe she's hurt, or maybe she's hidin' her face for shame, an' if it's shame she's a fool, for there's nothin' I wouldnae forgive her." } },
      choices = {
        { text = "I'll go back down and find her myself, Your Majesty.", next = "BACK", reply = "Ye'd do that? Then go wi' my blessin' an' my thanks, an' if ye find her, tell her that her father's door has never once been shut tae her.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I went down for Thaurissan, Your Majesty, not for a princess.", next = "BACK", reply = "Aye, I understand, an' I'll no' ask more of ye than ye've already given, but if ye hear her name down there, I'd take it kindly tae know.", fx = { align = { honor = -1 } } },
        { text = "What will you do if she won't come home?", next = "xcl_brd2" },
      },
    },
    xcl_brd2 = {
      lines = { { id = "xcl_brd2_default", text = "Then I'll go an' fetch her, crown or no crown, an' the Senate can shout at an empty throne for a week. She's a Bronzebeard, whatever happened tae her down there, an' Bronzebeards come home." } },
      choices = {
        { text = "Then I hope she comes home soon, Your Majesty.", next = "BACK" },
      },
    },
    xalt_magni = {
      big = true,
      lines = { { id = "xalt_magni_default", text = "{alt}, a {altrace} {altclass}, an' as fine a guest as this hall's had in a season. I'd guess ye're kin by the look o' ye, though that one earned my welcome wi' news from the road an' a pint shared, no' wi' a family name." } },
      choices = {
        { text = "Kin should stand together, Your Majesty. Blood comes first.", next = "BACK", reply = "Aye, an' that's how it's always been among dwarves, so I'm glad tae have the both o' ye under my roof an' at my table.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "A body's worth is in their deeds, not their family.", next = "BACK", reply = "Well said, an' that's a lesson the Senate could stand tae learn, but I'll still be glad tae see the both o' ye standin' together.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind, Your Majesty.", next = "BACK" },
      },
    },
    dd_mg_thaur = {
      lines = {
        { id = "dd_mg_thaur1", text = "They mean a dwarf king called up the Firelord himself tae win a war against his own kin, an' burned his whole country tae ash for it. Thaurissan's folly is the black mark on all our clans, Bronzebeard an' Wildhammer an' Dark Iron alike, an' I'd no' have any dwarf forget it." },
      },
      choices = {
        { text = "The Dark Irons must answer for that folly.", next = "BACK", reply = "Aye, they must, an' one day they will. But I'll no' pretend we Bronzebeards were blameless in the war that drove them tae it.", fx = { align = { light = -1 } } },
        { text = "Then remember it, and don't repeat it.", next = "BACK", reply = "Wisely said. A king who forgets history is a king who'll end up in a history book, as a warnin'.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "I'd like to talk about something else, Your Majesty.", next = "BACK" },
      },
    },
    hello = {
      narr = {
        { text = "He looks you over from boots to brow the way a smith looks over a fresh casting, and the forge glow below the throne steps flickers in the gold of his crown.", when = { race = "Dwarf" } },
        { text = "He sits forward on the High Seat with one great fist planted on his knee, and the glow of the Great Forge beyond the throne steps catches the gold in his crown." },
      },
      lines = {
        { id = "h_alt_kin", when = { alt = { kin = true }, metBefore = false },
          text = "Hold there, I've seen that face afore! A {altclass} called {alt} stood in this very hall, an' ye've the same jaw an' the same stubborn eyes, so ye'll be kin, or I'm no' a Bronzebeard." },
        { id = "h_alt_dwarf", when = { alt = { race = "Dwarf", notKin = true }, metBefore = false },
          text = "Ye're no' a dwarf, but ye walk intae my hall the way {alt} did, an' that one's as stout a {altclass} as Khaz Modan ever sent out. Ye wouldnae happen tae know each other?" },
        { id = "h_alt_back", when = { alt = { days = 30 }, metBefore = true }, cooldown = "5d",
          text = "{alt} was here no' long ago, drinkin' my health an' tellin' tales o' the road, an' I'll wager half o' them were about ye. Sit down, an' tell me which half were true." },
        { id = "o_warchief_trust", tags = { "news" }, when = { opinion = { topic = "warchief", stance = "trust" }, faction = "Alliance" },
          text = "Here's the one who'd give the orc warchief a fair hearin'. I've been chewin' on that since, an' I've still no' decided if ye're wise or soft." },
        { id = "o_senate_useless", tags = { "news" }, when = { gossip = { topic = "ironforge_senate", stance = "useless" } },
          text = "My senators tell me ye called them a room full o' talkers. I'll no' say ye're wrong, but I'll no' say it where they can hear me either." },
        { id = "h_pt_magni", tags = { "news" }, when = { party = { race = "Dwarf" }, race = { "Human", "NightElf", "Gnome" } },
          text = "Ye've one o' my own folk at yer side, I see, an' {companion} looks like they've kept ye out o' trouble more than once. That's how it should be; there's no' a road in Azeroth a dwarf cannae make shorter for a friend." },
        { id = "h_pt_magnikin", tags = { "news" }, when = { party = { kin = true }, race = "Dwarf" },
          text = "A company o' dwarves walkin' intae the Great Forge together! That's a sight tae warm an old king, an' it puts me in mind o' the days when the clans still marched as one." },
        { id = "h_cl_brd", tags = { "news" }, when = { cleared = "Blackrock Depths", faction = "Alliance" },
          text = "They tell me ye went down intae the Depths an' Thaurissan didnae come back up. I've waited a long while tae hear that, an' I've no' yet decided what I feel about it." },
        { id = "h_default", key = true, text = "Magni Bronzebeard, King o' Ironforge. We pledged our axes tae the Alliance after the Second War, an' we've no' regretted it, mostly." },
        { id = "h_grelin", when = { heardLine = "grelin.h_default" },
          text = "Ye've met the Whitebeard brothers, then. The Senate sends 'em to count trolls. I'd send an army, but the Senate likes countin'." },
        { id = "h_gnome", when = { race = "Gnome" },
          text = "Ah, our gnome friends. Mekkatorque's tram still runs, though I still dinnae understand how, an' ye're welcome in Ironforge as long as the mountain stands." },
        { id = "h_human", when = { race = "Human", minLevel = 20 },
          text = "Stormwind's sent ye north? Give the Regent my regards. An' tell him the Dark Iron are no' gettin' any friendlier." },
        { id = "h_skyborne", when = { race = "Skyborne" },
          text = "Elves from the sky, they tell me! The Explorers will want tae measure ye, so let them; they measure everythin' that holds still long enough." },
        { id = "h_incursion", tags = { "news" }, when = { questRecent = { TODO_QUEST("Old Ironforge Incursion"), days = 7 } },
          text = "Dark Irons diggin' under my own hall, an' ye brought me their commander's head. It was Farsen's eyes an' yer arm that did it, an' Ironforge owes ye both." },
        { id = "h_priest", when = { race = "Human", class = "PRIEST" },
          text = "A priest o' the Cathedral, under my mountain. Our own priests keep the Hall o' Mysteries under High Priest Rohan, an' they'll make ye welcome, an' they'll make ye tea." },
        { id = "h_hunter", when = { race = "Dwarf", class = "HUNTER" },
          text = "A dwarf wi' a rifle an' a beast at heel. The Mountaineers will try tae recruit ye. Make 'em buy the first round." },
        { id = "h_warm", when = { disposition = { min = 70 } },
          text = "Ah, there's a face I'm glad o'! Come up, come up, an' never mind the guards; they know a friend o' the throne when they see one." },
        { id = "h_cold", when = { disposition = { max = 34 } },
          text = "I'll hear ye, because a king hears everyone, but I'll no' pretend I'm pleased tae. Out wi' it." },
        { id = "h_druidcl", when = { class = "DRUID" },
          text = "A druid o' the Cenarion Circle in my throne room! Ye keep the old forests, I'm told, an' I keep the old stone, so we're no' so different as folk think." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" },
          text = "One o' the shadowy sort, in my own throne room. I've had my guards pull yer friends from the Hidden Circle out o' the Commons, so I'll be keepin' an eye on ye." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" },
          text = "A mage, an' welcome. Most o' the mages in my city are gnomes who came tae us wi' nothin' after Gnomeregan fell, an' I'll no' have it said Ironforge turned them away." },
        { id = "dd_thaurissan", when = { questDone = TODO_QUEST("The Smoldering Ruins of Thaurissan") },
          text = "Archesonus tells me ye've been up tae the ruins o' Thaurissan an' brought her back what she needed. She's my historian, an' a dry one, but when she speaks well o' somebody I listen." },
      },
      again = {
        { id = "h_again", text = "The court can wait; it's well used tae it. What's on yer mind?" },
        { id = "h_again2", text = "I've more ears than answers, but ye're welcome tae both." },
        { id = "h_again3", when = { race = "Dwarf" }, text = "Speak freely. A king hears enough 'Yes, my king' tae last him." },
      },
      choices = {
        { text = "What do the ruins of Thaurissan mean to you, Your Majesty?", next = "dd_mg_thaur", when = { questDone = TODO_QUEST("The Smoldering Ruins of Thaurissan") } },
        { text = "Do dwarves and druids really have anything in common, Your Majesty?", next = "druid_q", when = { class = "DRUID" } },
        { text = "What troubles Ironforge?", next = "troubles" },
        { text = "What has the Explorers' League found in Uldaman?", next = "uld_finds" },
        { text = "Tell me about your family.", next = "family" },
        { text = "What drew a king to digging up the past?", next = "league" },
        { text = "You gave the gnomes part of your city.", next = "gnomes" },
        { text = "How did the Light come to Ironforge?", next = "light", when = { class = { "PRIEST", "PALADIN" } } },
        { text = "I hear you've been going around the Senate, Your Majesty.", next = "senate",
          when = { any = { { heardLine = "grelin.h_default" }, { questDone = TODO_QUEST("The Reports") } } } },
        { text = "Farsen sends his regards, my king.", next = "incursion", when = { questDone = TODO_QUEST("Old Ironforge Incursion") } },
        { text = "I came out of Lordaeron, Your Majesty.", next = "terenas", when = { origin = "human_lordaeron_refugee" } },
        { text = "The mountain speaks to me, Your Majesty. Through the stone.", next = "shaman", when = { race = "Dwarf", class = "SHAMAN" } },
        { text = "I've come about what I carry, Your Majesty. Better you hear it from me.", next = "warlock", when = { class = "WARLOCK" } },
        { text = "I served in the Military Ward before I took the road.", next = "soldier", when = { race = "Dwarf", class = "WARRIOR" } },
        { text = "Darnassus sends its greetings, King Magni.", next = "kaldorei", when = { race = "NightElf" } },
        { text = "Why have your guards been arresting the Hidden Circle?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "How do you see the gnome mages in your city?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "Do you ever hunt in the high snows, Your Majesty?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "Thaurissan is dead, Your Majesty. I was there.", next = "xcl_brd", when = { cleared = "Blackrock Depths", faction = "Alliance" } },
        { text = "What does Ironforge think of the companies that pass through?", next = "xpt_magni", when = { party = true } },
        { text = "Has someone who looks like me been here, Your Majesty?", next = "xalt_magni", when = { alt = true } },
        { text = "I've come home to the mountain, my king.", next = "dw_hold", when = { race = "Dwarf" } },
        { text = "Will the Wildhammer ever stand with Ironforge again?", next = "dw_wild" },
        { text = "Stormwind hasn't forgotten what Ironforge gave in the Second War.", next = "hu_war", when = { race = "Human" } },
        { text = "Long live the king.", next = "END", fx = { affinity = 1 } },
      },
    },

    uld_finds = {
      lines = {
        { id = "uf_default", narr = "He leans back on the High Seat, and for once the scowl lifts from his brow.", text = "Tablets, carvings an' great stone keepers that walk when ye wake them, all buried deep under the Badlands. Magellas's lads swear the carvings show dwarves bein' shaped out o' the living rock by hands far older than ours." },
        { id = "uf_dwarf", when = { race = "Dwarf" }, narr = "He leans back on the High Seat, and for once the scowl lifts from his brow.", text = "Tablets, carvings an' stone keepers that wake an' walk, lad, all buried under the Badlands. The League swears the carvings show our own forefathers bein' shaped from the rock itself. Think on that next time ye curse a stubborn seam." },
      },
      choices = {
        { text = "Do you believe them?", next = "uld_believe" },
        { text = "Who made the keepers?", next = "uld_makers" },
        { text = "Some things are better left buried.", next = "uld_buried", fx = { align = { order = 1 } } },
        { text = "Dig deeper. The truth is worth any risk.", next = "uld_deeper", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    uld_believe = {
      lines = {
        { id = "ub_default", text = "I believe the stone doesnae lie, even when scholars do. My father taught me we came from the mountain, an' I took it for a pretty sayin'. Now I've a library full o' rubbings tellin' me he may have meant it plain." },
      },
      choices = {
        { text = "Does that trouble you?", next = "uld_trouble" },
        { text = "I'd like to hear about something else.", next = "BACK" },
      },
    },
    uld_trouble = {
      lines = {
        { id = "ut_default", text = "Trouble me? It keeps me up past the last bell, aye. If we were made for a purpose, then somebody had a reason, an' I'd dearly like tae know what it was before I'm laid in the Hall o' Explorers wi' the rest o' the old bones." },
      },
      choices = {
        { text = "Then I hope the League finds your answer.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    uld_makers = {
      lines = {
        { id = "um_default", text = "The League calls them the Titans, an' that's as much as anybody knows for certain. Whoever they were, they built tae last, for their keepers are still guardin' those halls after more years than the Bronzebeard line has kept a ledger." },
      },
      choices = {
        { text = "And the troggs in Uldaman?", next = "uld_troggs" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    uld_troggs = {
      lines = {
        { id = "utr_default", text = "Vermin, crawlin' up out o' the same deep places. The League thinks they're some failed work o' the same makers, an' if that's so, then I thank the stone every day it got us right an' left them as they are." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    uld_buried = {
      lines = {
        { id = "ubu_default", text = "Ye sound like my senators, an' they're no' always wrong. The Dark Iron dug too greedy once, an' look what came up tae meet them. Still, a king who's afraid o' his own history is a poor sort o' king." },
      },
      choices = {
        { text = "Then go carefully, Your Majesty.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    uld_deeper = {
      lines = {
        { id = "ude_default", narr = "He grins and slaps the arm of the throne.", text = "Ha! That's a Bronzebeard answer, that is. Go an' tell High Explorer Magellas at the Hall o' Explorers that the king says ye're tae be shown the rubbings, an' see if ye dinnae start dreamin' o' stone yerself." },
      },
      choices = {
        { text = "I'll do that, my king.", next = "BACK", fx = { affinity = 2 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    troubles = {
      lines = {
        { id = "t_default", text = "The Dark Iron, festerin' in the mountain, an' troll raids in Dun Morogh. An' on top o' that, the Alliance is askin' for more axes than I've got hands tae swing." },
      },
      choices = {
        { text = "And the Horde, Your Majesty? What of the orcs?", next = "opn_horde" },
        { text = "Tell me about the Dark Iron.", next = "dark" },
        { text = "Where have your axes gone, Your Majesty?", next = "reserve" },
        { text = "I'll lend mine.", next = "BACK", reply = "Then ye'll have the gratitude o' the King, an' I'll see the Ward knows yer name, because an axe offered freely is worth ten that are ordered.", fx = { affinity = 2, align = { honor = 1 } } },
        { text = "Keep your axes at home, Your Majesty, because Ironforge comes first.", next = "BACK", reply = "Some in the Senate say exactly that, an' maybe they're right, but I gave my word tae the Alliance, an' a Bronzebeard keeps his word.", fx = { align = { honor = -1 } } },
      },
    },
    dark = {
      lines = {
        { id = "dk_default", text = "They were our kin, once. Now they're at the great dam in Loch Modan, in Uldaman an' out in the Badlands, diggin' an' burnin' where they've no right tae be." },
      },
      choices = {
        { text = "How did the Dark Irons come to hate you so?", next = "dark_why" },
        { text = "I had something else on my mind.", next = "BACK", fx = { learn = { "dark_iron", "uldaman" } } },
      },
    },
    dark_why = {
      big = true,
      narr = "He jerks his chin toward the dark passage behind the throne, where the forge light gives out against the bare stone.",
      lines = {
        { id = "dw_default", text = "Madoran Bronzebeard broke their armies at our gates in the War o' the Three Hammers, an' they've never forgiven us for it. Some grudges outlive everyone who started them." },
      },
      choices = {
        { text = "Then it's time someone ended it.", next = "BACK", reply = "Aye, an' I'd like tae be the king who does it, but it takes two tae end a feud an' Thaurissan's heirs are bowin' tae a fire lord. Bring me a Dark Iron who'll talk instead o' fight, an' I'll listen.", fx = { affinity = 1, trait = { brave = 1 }, align = { honor = 1 } } },
        { text = "Grudges can be set down, too.", next = "BACK", reply = "Aye, they can, an' I'd set mine down tomorrow if the Dark Iron would, but they've no' shown the slightest sign o' wantin' tae.", fx = { align = { light = 1 }, trait = { kind = 1 } } },
        { text = "Some grudges are earned. Keep this one, and keep the gate shut.", next = "BACK", reply = "That's the Senate's answer, an' usually mine too, though I'd like tae think my grandchildren might one day open it for somethin' better.", fx = { align = { order = 1 }, trait = { stern = 1 } } },
      },
    },
    reserve = {
      lines = {
        { id = "rs_default", text = "At the Alliance's front, mostly. The Ironforge Reserve's been called up, so Loch Modan holds wi' half a garrison an' Captain Rugelfuss countin' troggs in his sleep." },
      },
      choices = {
        { text = "That's a great many soldiers to send away.", next = "reserve_why" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    reserve_why = {
      lines = {
        { id = "rw_default", text = "I gave my word after the Second War. The Alliance helped us take this mountain back. A dwarf who forgets that isnae worth his beard." },
      },
      choices = {
        { text = "Spoken like a king.", next = "BACK", reply = "Ha, flattery, is it? Well, it's the right kind, so I'll take it, an' I'll keep my word tae the Alliance as long as there's a beard on my chin.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Your own valleys bleed for it.", next = "BACK", reply = "Dinnae think I dinnae know it, for I hear every name read out from Dun Morogh tae the Wetlands. But a promise kept only when it's cheap isnae a promise, an' Ironforge keeps its word.", fx = { affinity = -1, trait = { stern = 1 }, align = { honor = -1 } } },
      },
    },

    family = {
      big = true,
      lines = {
        { id = "f_default", narr = "His hand closes hard around the arm of the throne, and he keeps his eyes on the forge glow below the steps.", text = "My brother Muradin went tae Northrend an' didnae come back, an' my daughter's in the hands o' the Dark Iron. I'll say no more about it than that in front o' the court." },
      },
      choices = {
        { text = "What happened to Muradin?", next = "muradin" },
        { text = "And your other brother, Brann?", next = "brann" },
        { text = "Then someone should bring her home.", next = "home", fx = { trait = { brave = 1 } } },
        { text = "I'm sorry, my king.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "There's no court here now, Your Majesty. Tell me of her.", tag = "Persuade", next = "family_moira",
          check = { pass = { any = { { disposition = { min = 68 } }, { race = "Dwarf" }, { class = { "PRIEST", "PALADIN" } } } } },
          fail = { next = "family_court", fx = { affinity = -1 } } },
      },
    },
    muradin = {
      lines = {
        { id = "mu_default", text = "He took the League's lads intae Northrend lookin' for a cursed blade, an' Arthas Menethil found him there. Muradin taught that boy tae swing a hammer, an' the boy came home wi' the blade an' without my brother, so whatever happened in that ice, I'll likely never hear it told true." },
      },
      choices = {
        { text = "What did you do, when you heard?", next = "blade" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    blade = {
      big = true,
      narr = "He turns his right hand over on his knee and runs a thumb across the old burn scars on his palm.",
      lines = {
        { id = "bl_default", key = true,
          text = "I went tae the Great Anvil wi' a crystal o' pure Light the Silver Hand had brought me, an' for three days I worked it intae a sword. Every blow I struck was for Muradin." },
      },
      choices = {
        { text = "Where is the sword now?", next = "blade_where" },
        { text = "The Light answers grief, Your Majesty. It answered yours.", next = "BACK",
          when = { class = { "PRIEST", "PALADIN" } }, fx = { affinity = 2, align = { light = 1 }, trait = { pious = 1 } } },
        { text = "Grief made that sword, Your Majesty, not the Light.", next = "BACK", reply = "Aye, maybe it did, an' I'll no' pretend the grief wasnae in every blow, but somethin' answered me at that anvil, an' it wasnae only sorrow.", when = { class = { "PRIEST", "PALADIN" } }, fx = { align = { light = -1 } } },
        { text = "Grief makes hard steel.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    blade_where = {
      lines = {
        { id = "bw_default", text = "Wi' Mograine o' the Silver Hand, last I knew, an' I've no' asked since. I'd rather think it's still doin' the work I made it for." },
      },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    brann = {
      lines = {
        { id = "br_default", text = "Off past the edge o' the maps, as ever, an' no word from him in months. The League keeps sayin' he always turns up, but I've stopped sayin' it back." },
      },
      choices = {
        { text = "High Explorer Magellas still keeps a chair for him.", next = "BACK", when = { heardLine = "magellas.h_brann" }, fx = { affinity = 2 } },
        { text = "He'll turn up.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "I'll keep an ear out on the road.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    home = {
      lines = {
        { id = "h2_default", text = "Aye, someone should. When ye're strong enough, come back an' say that tae me again, an' I'll be listenin'." },
        { id = "h2_ready", when = { minLevel = 50 },
          text = "Ye might be strong enough now. Others have gone intae Blackrock Mountain for her an' no' come back, so mind that, an' come tae me when ye mean it." },
      },
      choices = {
        { text = "I will.", next = "BACK", reply = "Good, then I'll hold ye tae it, an' when the day comes, ye'll find this King waitin' wi' an open door an' a full mug.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Perhaps she doesn't want bringing home, Your Majesty.", next = "BACK", reply = "Aye, I've thought it too, on the long nights, an' it's the hardest thought a father can have, but I'll still keep the door open for her.", fx = { affinity = -1, align = { honor = -1 } } },
      },
    },

    league = {
      lines = {
        { id = "lg_default", text = "Our miners broke intae halls older than Ironforge, carved in a hand nobody could read. A king who doesnae want tae know where his folk came from is just a man in a crown." },
      },
      choices = {
        { text = "What did the halls tell you?", next = "league_halls" },
        { text = "Mining must have paid better.", next = "league_cost" },
        { text = "Can we turn to something else?", next = "BACK", fx = { learn = { "explorers_league" } } },
      },
    },
    league_halls = {
      lines = {
        { id = "lh_default", text = "Nothin' yet that anyone'll swear to. High Explorer Magellas has his theories an' Royal Historian Archesonus has her doubts, an' if ye ask either one ye'll lose an afternoon." },
      },
      choices = { { text = "I'd like to talk about something else.", next = "BACK", fx = { learn = { "explorers_league" } } } },
    },
    league_cost = {
      lines = {
        { id = "lc_default", text = "It did, an' the Senate reminds me o' that every season. But ye cannae eat gold, an' ye cannae know yerself by it either." },
      },
      choices = {
        { text = "Wise words.", next = "BACK", fx = { affinity = 1 } },
        { text = "You can buy a lot of bread with it.", next = "BACK", fx = { trait = { witty = 1 } } },
      },
    },

    gnomes = {
      lines = {
        { id = "gn_default", text = "Their city was poisoned an' overrun, an' ours had room. That's the whole of it, an' anyone who tells ye otherwise wants somethin' from ye." },
      },
      choices = {
        { text = "Your people can't all have welcomed them.", next = "gnomes_mind" },
        { text = "And the tram?", next = "tram" },
        { text = "Can we turn to something else?", next = "BACK", fx = { learn = { "gnomeregan" } } },
      },
    },
    gnomes_mind = {
      lines = {
        { id = "gm_default", text = "Some grumbled, but dwarves grumble about the weather under a mountain. I've no' heard one complain about the tram, mind, an' that's a gnome's work." },
      },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    tram = {
      lines = {
        { id = "tr_default", text = "I asked Mekkatorque for a quicker road tae Stormwind after the war, an' he went under the mountains for it. I've ridden the thing twice, wi' my eyes shut both times." },
      },
      choices = {
        { text = "The King of Ironforge, afraid of a tram?", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    light = {
      lines = {
        { id = "li_default", text = "Up from the humans, after the Second War. The Silver Hand took some o' my folk intae its ranks, an' the Church's teachin' came wi' them, so now High Priest Rohan keeps a whole hall for it." },
      },
      choices = {
        { text = "You don't strike me as a dwarf who follows the Light.", next = "light_self" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    light_self = {
      lines = {
        { id = "ls_default", text = "Anvil first an' crown second, that's how I was made. But I've seen what the Light does in steel, once. I'd no' say a word against it." },
      },
      choices = {
        { text = "What did it do in steel?", next = "blade" },
        { text = "That sounds like faith to me.", next = "BACK", reply = "Maybe it is, an' a priest told me the same once, but I'll stick wi' callin' it respect, for a smith knows when somethin's bigger than his hammer.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Steel and sense have served you better than prayer.", next = "BACK", reply = "Aye, they have, an' I'll no' pretend otherwise, but I've seen too much in this world tae laugh at anyone's prayers, mine or yours.", fx = { align = { light = -1 } } },
      },
    },

    senate = {
      lines = {
        { id = "se_default", text = "The Senate likes reports an' I like trolls dead, so I signed Grelin Whitebeard's letter about the Frostmane m'self. Senator Redstone's been shoutin' about it ever since." },
      },
      choices = {
        { text = "Is the Senate wrong?", next = "senate_wrong" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    senate_wrong = {
      lines = {
        { id = "sw_default", text = "No. It's slow, but it's right more often than I'd like, an' a king needs somebody tae tell him no. I just dinnae need it tae take a month." },
      },
      choices = {
        { text = "That's fair.", next = "BACK", reply = "Glad ye see it, because there's a few in this hall who'd happily tell the Senate tae take the month an' then another for good measure.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "A king shouldn't wait on anyone.", next = "BACK", reply = "Ha, ye'd fit right in wi' my grandfather's court, an' look how well that served the Dark Iron. A king who answers tae no one ends up answerin' tae his own worst temper, an' I've a fair bit o' that already.", fx = { trait = { stern = 1 }, align = { order = -1 } } },
      },
    },

    incursion = {
      lines = {
        { id = "in_default", text = "Ha! Old Farsen saw Dark Iron tunnels from a hill in Dun Morogh before my own guards saw 'em under their boots. I'll be hearin' about that for years." },
      },
      choices = {
        { text = "I hope the breaches have been sealed.", next = "incursion_sealed" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    incursion_sealed = {
      lines = {
        { id = "is_default", text = "Sealed an' doubled, an' the lower halls are full o' guards who'd rather be at the Stonefire Tavern. They'll live, an' so will the rest of us, thanks tae ye, {name}." },
      },
      choices = { { text = "Can we turn to something else?", next = "BACK", fx = { affinity = 1, standing = { ironforge = 1 } } } },
    },

    terenas = {
      lines = {
        { id = "te_default", text = "Then ye've lost more than I have. Terenas was a good man, wise an' fair, an' word o' his death reached me at the Great Anvil, where I was workin' a sword for my brother. I've no' forgiven the hour." },
      },
      choices = {
        { text = "Thank you, Your Majesty.", next = "BACK", fx = { affinity = 2 } },
        { text = "At the anvil?", next = "blade" },
      },
    },
    family_moira = {
      big = true,
      lines = {
        { id = "fm_default", text = "When Lakeshire's envoys came beggin' for help against the Blackrock, it was Moira who stood up in the hall an' said she'd go. I signed the order that let her ride south wi' twenty guardsmen, because I was proud o' her for askin'." },
        { id = "fm_after", narr = "He stops, and for a long moment the only sound in the High Seat is the ring of hammers from the Great Forge.", text = "The Dark Iron took her on the road through the Steppes, an' not one o' the twenty came home. I've had that order read back tae me in my own head every night since, an' my hand's never once refused tae sign it." },
        { id = "fm_priest", when = { class = { "PRIEST", "PALADIN" } }, text = "Ye'll want tae tell me it's no' my fault, an' ye'd be kind tae. Pray for her instead, would ye, because I've run out o' words for it an' the Light might still have some." },
      },
      choices = {
        { text = "She went because she's your daughter, Majesty.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "Then we bring her home.", next = "home", fx = { trait = { brave = 1 } } },
      },
    },
    family_court = {
      lines = {
        { id = "fc_default", text = "There's always a court, {g:lad|lass}, even when there's naebody in it but the two of us an' the walls. I've said what I'll say about my daughter." },
        { id = "fc_default2", text = "Kindly meant, I'm sure, but a king's grief is no' a thing for passin' about the Great Forge. Leave it be." },
      },
      choices = {
        { text = "Forgive me, Your Majesty.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    shaman = {
      big = true,
      lines = {
        { id = "sh_default", text = "So my granddad wasnae mad after all, or else ye're both mad together. Some o' my court say it's Wildhammer superstition, an' the rest want tae know what the mountain thinks o' the Senate, so what does it say tae ye?" },
        { id = "sh_listener", when = { origin = "dwarf_stone_listener" },
          text = "I'm told ye were listenin' at the walls o' the deep halls since ye were a bairn, an' the miners called ye odd for it. The mountain's had a long time tae get a word in, so I'd like tae hear what it's been sayin'." },
      },
      choices = {
        { text = "It says the Dark Iron dig where they shouldn't.", next = "shaman_deep" },
        { text = "The elements are older than any king, Your Majesty.", next = "BACK", reply = "Older than kings, aye, an' they let us know it every time the mountain shakes, so I'll take that as their opinion o' the Senate as well.", fx = { align = { order = -1 }, affinity = -1 } },
        { text = "I serve Ironforge first, and the stone second.", next = "BACK", narr = "He slaps the arm of the throne hard enough that the nearest guard turns his head.", reply = "Good answer, an' a wise one tae give a king, though I'd wager the stone has its own thoughts about which comes first.", fx = { align = { order = 1 }, affinity = 2 } },
        { text = "Let me take this another way, Your Majesty.", next = "BACK" },
      },
    },
    shaman_deep = {
      lines = {
        { id = "shd_default", text = "Farsen says the same from his hill, an' he's a Wildhammer, so it's a rare day I find a Wildhammer an' a Bronzebeard agreein'. If the stone's tellin' ye where the breaches are, ye tell the guard captains before ye tell anyone else." },
      },
      choices = {
        { text = "I'll keep my ear to the stone for you.", next = "BACK", fx = { affinity = 2, standing = { ironforge = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    warlock = {
      big = true,
      narr = "He sits back on the throne and folds his arms across his beard, and the guards at the foot of the steps shift their grip on their axes.",
      lines = {
        { id = "wl_default", text = "Ye're honest enough tae say it tae my face, an' I'll grant ye that much. I've seen what fel did tae the orcs an' what it's done tae the Dark Iron's masters, an' I dinnae want it in my halls, so tell me why I should." },
        { id = "wl_gnome", when = { race = "Gnome" },
          text = "A gnome wi' fel on yer hands, under my mountain. Mekkatorque vouches for his people, every one, but I'd like tae hear why ye went lookin' for that kind o' power before I vouch for ye myself." },
      },
      choices = {
        { text = "Power is a tool. I hold the chain.", next = "BACK", reply = "A tool, is it? Well, the orcs thought the same, an' the Dark Iron too, so mind ye keep yer grip, because I'll be watchin' who holds who.", fx = { align = { light = -1 }, affinity = -2 } },
        { text = "I use it against the things that made it, Your Majesty.", next = "BACK", reply = "Better than most, an' it'll do for now, but if ye bring anythin' through that I dinnae like, I'll be the one dealin' wi' it.", fx = { align = { light = 1 }, affinity = 1 } },
        { text = "Who in your hall would watch me?", next = "warlock_watch" },
      },
    },
    warlock_watch = {
      lines = {
        { id = "ww_default", text = "High Priest Rohan, if he takes a likin' tae ye, an' my guards whether he does or no'. Dinnae take it hard; I've buried too many friends tae trust a thing because it's polite." },
      },
      choices = {
        { text = "Fair, Your Majesty.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    soldier = {
      lines = {
        { id = "so_default", text = "Then ye know what I ask o' the Reserve, an' ye know I ask too much o' it. Half the Ward's gone south tae the Alliance's wars an' the other half's guardin' the Span an' the loch, so a warrior on the road is one more axe I dinnae have at home." },
        { id = "so_ward", when = { origin = "dwarf_military_ward" },
          text = "I've seen yer name on a roster, I think, or yer da's. The Military Ward breeds good soldiers an' then I send them away from it, an' some nights I wonder whether it's a king's work or a fool's." },
      },
      choices = {
        { text = "The road needs axes too, Your Majesty.", next = "BACK", reply = "They do. The roads are where the trolls an' the Dark Iron strike first, so swing that axe wherever it's needed.", fx = { align = { order = -1 }, affinity = 1 } },
        { text = "Call me home and I'll come.", next = "BACK", reply = "Good, I'll remember that, an' I hope I never have tae send for ye, but it's a comfort tae know there's an axe I can count on.", fx = { align = { order = 1 }, affinity = 2, standing = { ironforge = 1 } } },
        { text = "Where's the line thinnest?", next = "reserve" },
      },
    },
    kaldorei = {
      lines = {
        { id = "ke_default", text = "Does it, now! Tell the Darnassians they're welcome under the mountain whenever they've had their fill o' trees, an' that my League's been diggin' in their Darkshore wi' every permission we could get. Mostly every permission." },
      },
      choices = {
        { text = "My people are wary of digging, Your Majesty.", next = "kaldorei_dig" },
        { text = "The Alliance is stronger with both our peoples.", next = "BACK", fx = { affinity = 2 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    kaldorei_dig = {
      lines = {
        { id = "kd_default", text = "I've heard, an' I've heard why. Ye've had your share o' things comin' up out o' the ground ye wish had stayed down, an' so have we, so I'll tell High Explorer Magellas tae ask twice before he digs once." },
      },
      choices = {
        { text = "Some things should stay buried, Your Majesty.", next = "BACK", reply = "Aye, some should, an' I've lost a few dwarves tae things they woke, but the League will dig carefully, an' Magellas will ask twice.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "Better to know what's down there, Your Majesty.", next = "BACK", reply = "That's the Explorers' League creed, right enough, an' I've lived by it, but I'll hear yer kin's fears before we dig any deeper.", fx = { align = { order = -1 }, trait = { curious = 1 } } },
      },
    },
    dw_hold = {
      narr = "He leans forward, and for a moment the king gives way to an old dwarf asking after a neighbour's family.",
      lines = {
        { id = "dwh_default", text = "Have ye, now? Then tell me which hold raised ye, for a king who doesnae know where his people's beards were grown has no business sittin' on this stone." },
      },
      choices = {
        { text = "The deep mines under the city, my king.", next = "dw_hold_deep" },
        { text = "Kharanos, where the ale's better than yours.", next = "dw_hold_kharanos" },
        { text = "Aerie Peak. My kin fly gryphons, not rams.", next = "dw_wild", when = { origin = { "dwarf_wildhammer_kin", "dwarf_wildhammer_shaman" } } },
        { text = "Alterac. The Stormpike snows raised me.", next = "dw_hold_stormpike", when = { origin = "dwarf_stormpike" } },
        { text = "The road raised me more than any hold.", next = "dw_hold_road" },
      },
    },
    dw_hold_deep = {
      lines = {
        { id = "dwhd_default", text = "Then ye're from the mountain's own heart, an' I'd wager ye could tell copper from tin by the smell before ye could walk. My father used tae say every king o' Ironforge should spend a winter in the deeps, an' he made me do it, an' I've never once regretted the blisters." },
      },
      choices = {
        { text = "A king with miner's hands. The deeps would like that.", next = "dw_clans", fx = { affinity = 1 } },
        { text = "Let me ask you about something else, my king.", next = "BACK" },
      },
    },
    dw_hold_kharanos = {
      lines = {
        { id = "dwhk_default", text = "Ha! I'll no' argue, for Ragnar Thunderbrew's stout has won more arguments in my Senate than I have. Kharanos is the front step o' the mountain, an' the folk there have kept the troggs an' the Frostmane off it longer than any wall I ever built." },
      },
      choices = {
        { text = "Then send Kharanos more mountaineers, my king.", next = "dw_clans", fx = { trait = { practical = 1 } } },
        { text = "Let's speak of something else, my king.", next = "BACK" },
      },
    },
    dw_hold_stormpike = {
      lines = {
        { id = "dwhs_default", text = "The Stormpikes, is it? Vanndar's folk have dug themselves intae the Alterac valleys wi' the Frostwolf orcs on the other side o' the ridge, an' every letter he sends asks for more rifles. Ye've a hard, cold clan behind ye, an' I'm proud o' every one o' them." },
      },
      choices = {
        { text = "They'd fight harder knowing their king said that.", next = "dw_clans", fx = { affinity = 1 } },
        { text = "Can we turn to something else, my king?", next = "BACK" },
      },
    },
    dw_hold_road = {
      lines = {
        { id = "dwhr_default", text = "Aye, there's a good many o' those now, dwarves born under the mountain an' raised under the open sky, an' I'll no' pretend I understand it. But ye still came home, an' that's the part o' bein' a dwarf that matters most." },
      },
      choices = {
        { text = "Tell me how the clans came to the mountain, my king.", next = "dw_clans" },
        { text = "Let me ask you about something else, my king.", next = "BACK" },
      },
    },
    dw_clans = {
      big = true,
      lines = {
        { id = "dwc_default", text = "Once there were three great clans under this mountain, Bronzebeard, Wildhammer an' Dark Iron, an' King Modimus Anvilmar held them together by sheer weight o' beard. When he died, the three of us couldnae agree on who'd sit here, an' we fought the War o' the Three Hammers over this very stone." },
        { id = "dwc_dwarf", when = { race = "Dwarf" }, text = "Ye'll have heard it at yer granddad's knee, but hear it from me: once there were three clans under this mountain, an' Modimus Anvilmar held them together. When he died, we fought the War o' the Three Hammers over this very stone, an' my grandsire's grandsire won it." },
      },
      choices = {
        { text = "The Bronzebeards won it fairly. The mountain is yours.", next = "dw_clans_won", fx = { align = { order = 1 } } },
        { text = "Winning meant driving your own kin out. That's no glory.", next = "dw_clans_cost", fx = { align = { order = -1 } } },
        { text = "What became of the clans who lost?", next = "dw_wild" },
      },
    },
    dw_clans_won = {
      lines = {
        { id = "dwcw_default", text = "Fairly, aye, by the law o' the old kings, an' I'll no' give this hall back tae anyone wi' a grudge an' a hammer. But I've read the old accounts, an' there wasnae much fairness in how it ended for the Dark Iron, only fire." },
      },
      choices = {
        { text = "Fire they called down themselves, my king.", next = "dd_mg_thaur" },
        { text = "Can we turn to something else, my king?", next = "BACK" },
      },
    },
    dw_clans_cost = {
      lines = {
        { id = "dwcc_default", text = "No, it wasnae, an' ye're braver than most o' my senators tae say so tae my face. We won the mountain an' lost two thirds o' our people tae exile an' hatred, an' we're still payin' for it in every Dark Iron raid on the Loch Modan roads." },
      },
      choices = {
        { text = "What became of the Wildhammer, my king?", next = "dw_wild" },
        { text = "I had something else on my mind, my king.", next = "BACK" },
      },
    },
    dw_wild = {
      big = true,
      lines = {
        { id = "dww_default", text = "The Wildhammer went north tae Grim Batol after the war an' made a hold o' it, until the Dark Iron sorceress Modgud brought a curse down on the place an' died at its gates. They left it tae the shadows an' took tae the Hinterlands an' Aerie Peak, an' they've ridden gryphons an' carried grudges up there ever since." },
        { id = "dww_kin", when = { origin = { "dwarf_wildhammer_kin", "dwarf_wildhammer_shaman" } }, text = "A Wildhammer cousin in my hall! Yer folk left Grim Batol after Modgud cursed it, an' took tae Aerie Peak an' the gryphons, an' they've looked down their noses at us from up there ever since. So tell me honestly, do they still call us the stone-bound up there, as if bein' under a roof were a sickness?" },
      },
      choices = {
        { text = "They flew with you against the Horde. That's kinship enough.", next = "dw_wild_war", fx = { align = { honor = 1 } } },
        { text = "Wildhammers serve the Wildhammer. Trust them only so far.", next = "dw_wild_wary", fx = { align = { honor = -1 } } },
        { text = "What happened to Grim Batol after that?", next = "dw_wild_batol" },
      },
    },
    dw_wild_war = {
      lines = {
        { id = "dwwar_default", text = "Aye, they did, an' I'll never forget the sky over Khaz Modan full o' Wildhammer gryphons when the Horde had my lads pinned. We'll never share a hall again, maybe, but when the drums beat, they come, an' that's more than many a sworn ally has done." },
      },
      choices = {
        { text = "I had something else on my mind, my king.", next = "BACK" },
      },
    },
    dw_wild_wary = {
      lines = {
        { id = "dwwwy_default", text = "Ye sound like Senator Redstone, an' he'd buy ye a drink for sayin' it. Mind, I've no quarrel wi' a dwarf who counts his allies carefully, so long as he doesnae forget whose gryphons pulled him out o' the fire." },
      },
      choices = {
        { text = "I had something else on my mind, my king.", next = "BACK" },
      },
    },
    dw_wild_batol = {
      lines = {
        { id = "dwwb_default", text = "It sat empty an' cursed for generations, an' in the Second War the Dragonmaw orcs took it an' chained the Dragonqueen herself beneath it tae breed their war mounts. The Alliance broke them in the end, but no dwarf I know will sleep a night inside those walls, an' I'll no' order one tae." },
      },
      choices = {
        { text = "Then let it stay a grave. Something else.", next = "BACK" },
      },
    },
    hu_war = {
      lines = {
        { id = "huw_default", text = "No, an' neither has Ironforge. The Horde burned Khaz Modan tae the roots o' the mountain, an' it was Lothar's Alliance that came up the roads an' helped us drive them out, so my people learned that day what a human's word is worth when it's given true." },
      },
      choices = {
        { text = "Stormwind will stand by Ironforge, as Ironforge stood by us.", next = "hu_war_now", fx = { align = { honor = 1 } } },
        { text = "Every kingdom looks to itself first. Ours included.", next = "hu_war_now", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind, Your Majesty.", next = "BACK" },
      },
    },
    hu_war_now = {
      lines = {
        { id = "hwn_default", text = "Well, I'll take that as honest, either way. I'll say this much: I liked yer king Varian, an' I'll keep on likin' him until somebody shows me where he's gone. The Regent does well enough wi' the boy an' the city, but a throne wi' a gap in it worries me, for I've a gap or two in my own house." },
      },
      choices = {
        { text = "I'd like to talk about something else, Your Majesty.", next = "BACK" },
      },
    },
  },

  persuade = {
    admire = {
      success = {
        { id = "s1", text = "Ha! Well, I'll no' pretend a king minds hearin' it, though I've a court full o' folk paid tae say the same. Ye said it like ye meant it, an' that I'll take." },
        { id = "s2", text = "That's kindly spoken, an' it sits better comin' from someone who's walked the roads than from a courtier. Ye've a good eye an' good manners both." },
        { id = "s3", when = { race = "Dwarf" }, text = "A kind word from one o' my own is worth more tae me than a chest o' Stormwind gold. Ye do yer clan credit." },
      },
      fail = {
        { id = "f1", text = "I've a hall full o' flatterers already, an' I didnae think ye were one o' them. Speak tae me plain or no' at all, for I've nae patience for honey." },
        { id = "f2", text = "Those are pretty words, an' I can smell the askin' behind them from here. If ye want somethin' from the throne, say so straight, the way a dwarf would." },
      },
    },
    taunt = {
      success = {
        { id = "s1", text = "Ha! By my beard, there's nae many will cheek the King tae his face in his own hall, an' fewer I'd thank for it. I've missed that since my brothers went off, so ye've earned a grin." },
        { id = "s2", text = "Ye've a bold tongue, an' I'd rather that than a bowed head any day o' the week. Come on, then, for I can give as good as I get." },
      },
      fail = {
        { id = "f1", text = "Mind yerself. I'll take a jest as well as any dwarf alive, but I'll no' be mocked in the High Seat wi' my guard lookin' on." },
        { id = "f2", text = "That wasnae cheek, that was plain disrespect, an' I know the difference well enough. A guest in Ironforge keeps a civil tongue, or finds the gates." },
      },
    },
    intimidate = {
      success = {
        { id = "s1", text = "Ye've iron in ye, I'll grant that, an' ye're no' wrong tae press me. A king who cannae be pushed on a hard matter is nae king worth the seat, so I'll hear ye out." },
        { id = "s2", text = "There's few who'd square up tae me like that, an' it's given me pause, I'll admit it. Very well, ye've made yer point, an' I'll no' pretend otherwise." },
      },
      fail = {
        { id = "f1", narr = "He rests one hand on the haft of his hammer and does not rise.", text = "I've stood against the Horde an' the Dark Iron both, an' I'm still sittin' here. Ye'll need a good deal more than a hard stare tae move the King o' Ironforge." },
        { id = "f2", text = "Threaten me in my own mountain again an' ye'll learn how deep it goes. I'll let it pass the once, because I'd like tae think ye're only foolish." },
      },
    },
  },
  confides = {
    { id = "cnf_1", text = "The Explorers' League keeps its best maps in a locked chest in Magellas's hall, no' on the walls where the visitors gawk. Ask him nicely, an' mention my name, an' he might let ye see the Badlands sheets." },
    { id = "cnf_2", text = "The Dark Iron have spies in the Forlorn Cavern, posin' as beggars an' tinkers. Rohan's priests have spotted a few, an' the guard's been told tae watch an' no' touch, for now." },
    { id = "cnf_3", text = "The tram tae Stormwind has a maintenance shaft halfway along, an' the gnomes who built it are the only ones who know where. If the tunnels ever flood or fall, that's the way out." },
  },
  topics = {
    regard = {
      { id = "rg_1", text = "I think ye're a fine friend tae Ironforge, {name}, an' I dinnae say that tae just anyone who climbs these steps. Ye've done what was needed an' never once asked for a statue." },
      { id = "rg_2", text = "Ye've the heart o' a dwarf, whatever yer blood, an' that's the best I can say o' anybody. Ye stand yer ground, an' ye drink like ye mean it." },
      { id = "rg_earned", when = { fondness = { best = "earned" } }, text = "Ye've done the mountain good turns that never reached the Senate's ledgers, an' I heard o' every one. A king remembers, {name}, even when his Senators dinnae." },
      { id = "rg_light", when = { alignment = { axis = "light", min = 30 } }, text = "There's the Light about ye, like a forge glow on a cold night, an' I've seen enough priests tae know it. Muradin had a bit o' that, though he'd have laughed tae hear me say so." },
      { id = "rg_honor", when = { alignment = { axis = "honor", max = -30 } }, text = "Ye've a twisty way about ye, I'll no' lie, an' I'm a plain dwarf who likes plain dealin'. Still, ye've never twisted against Ironforge, an' that's what counts at my table." },
    },
    confide = {
      { id = "cf_1", text = "I'm feared o' the tram, {name}, if ye can credit it. I ride it wi' my eyes shut an' my hand on my axe, an' I tell my guards I'm restin' my eyes." },
      { id = "cf_2", text = "The Senate argues every season that I'd have done better tae dig mines than dig for the past. They're no' wrong about the coin, but they're wrong about everythin' else." },
      { id = "cf_3", text = "I keep Moira's childhood room just as she left it, an' I go in there sometimes when the Senate's been long. I sit on her wee stool an' I cannae fit on it, an' I sit there anyway." },
    },
    trust = {
      { id = "tr_1", text = "Trust Mekkatorque, for he's carried more grief than any king should an' never once lied tae me about it. Trust High Priest Rohan wi' yer wounds an' yer secrets both." },
      { id = "tr_2", text = "Trust Magellas an' his Explorers, though they'll talk yer ear off about old stones. Trust the Senate tae argue, an' tae be right more often than I'd like." },
      { id = "tr_3", text = "Dinnae trust anyone wi' a Dark Iron's beard who claims tae have left Thaurissan's folk behind. Some have, {name}, but I've buried men who believed the wrong ones." },
    },
    watchout = {
      { id = "wo_1", text = "Watch the Dark Iron in the Searing Gorge an' the Burning Steppes, an' anywhere near Blackrock. They've fire in their blood an' worse in their halls." },
      { id = "wo_2", text = "Watch the troggs in Dun Morogh an' the Wetlands, for they're spillin' out o' the deep places faster than we can push 'em back. Where one trogg comes up, a dozen follow." },
      { id = "wo_3", text = "Watch the Frostmane in the snowy hills, {name}. They've cost my house more than a few sheep over the years, an' they'll take what they can from yours." },
    },
    worries = {
      { id = "wy_1", text = "Moira, always Moira. I lie awake wonderin' whether she's frightened or whether she's content, an' I cannae decide which would hurt worse." },
      { id = "wy_2", text = "I worry about the discs from Uldaman an' what they'll do tae my people if the truth gets out. A dwarf's pride is built on stone, an' I'll no' be the king who cracked it." },
      { id = "wy_3", text = "I worry that I've lost too many o' my kin tae count. Muradin in the north, Brann off diggin' somewhere, Moira under the mountain, an' I'm the one left mindin' the throne." },
    },
    hopes = {
      { id = "hp_1", text = "More than anythin', I want tae see Moira walk back through the gates o' Ironforge on her own two feet, wi' her head high. I'd trade every gem in the royal vaults for it an' count myself rich." },
      { id = "hp_2", text = "I hope the Explorers' League finds what we came from, an' that it makes us prouder an' no' smaller. That's a king's hope, {name}, an' a scholar's fear." },
      { id = "hp_3", text = "I'd like tae see Gnomeregan back in gnomish hands, an' Mekkatorque sat on his own throne again instead o' a borrowed stool in Tinker Town. He's earned it twice over." },
    },
    favor = {
      { id = "fv_1", text = "If ye ever get near Shadowforge City, listen for any word o' my daughter. Dinnae risk yer neck for it, {name}, but if ye hear anythin', bring it tae me first." },
      { id = "fv_2", text = "Look in on the gnomes in Tinker Town an' see they're treated right. Some o' my own folk grumble about the cost, an' I'd have them know their king doesnae." },
    },
    friendship = {
      { id = "fr_1", text = "Aye, an' more than a friend; ye're near enough kin tae the Bronzebeards now. I'd share my last keg wi' ye, an' that's no' a thing I say lightly." },
      { id = "fr_2", text = "With all my heart, {name}, an' I'll say it in front o' the whole Senate if ye like. A king's friend is a rare thing, an' I mean tae keep this one." },
      { id = "fr_light", when = { alignment = { axis = "light", min = 40 } }, text = "A friend, an' a shield-brother in the Light, as the old priests would say. Muradin would have liked ye, an' that's the best I can give." },
    },
    never_told = {
      { id = "nt_1", text = "I said hard words tae Moira the last time I saw her, {name}, about duty an' her place in this mountain. If she went tae the Dark Iron willin', it may be my words that drove her there." },
      { id = "nt_2", text = "I never wanted the crown, an' I envied Muradin his freedom every day he was alive. When he went north wi' the prince, I was jealous o' him, an' I've never told a soul." },
    },
    _gated = {
      { id = "gt1", text = "That's a matter I keep close, an' I'll no' open it tae someone I've barely shared a word wi'. Prove yerself a friend tae Ironforge first, an' then we'll see." },
      { id = "gt2", text = "Aye, I've thoughts on it, an' they're nae for a stranger's ears. A king learns early which doors stay shut, an' this is one o' them for now." },
    },
    knows = {
      { id = "tp_knows", text = "Every report from Dun Morogh tae the Badlands comes up these steps sooner or later, an' I read the lot. Ask me about any o' this." },
      { id = "tp_knows_warm", when = { disposition = { min = 70 } }, text = "For you, I'll set the Senate's papers aside a while. Ask me about any o' this, an' I'll gie ye a straight answer." },
    },
    background = { { id = "tp_bg", text = "Eldest o' three brothers, I was born tae the throne, an' I wasnae sure I'd make a decent king. Some mornings I'm still no' sure.", next = "family" } },
    advice = { { id = "tp_ad", text = "Keep yer word, keep yer axe sharp, an' keep the Senate waitin' just long enough tae be polite." } },
    dark_iron = { { id = "tp_dark_iron", text = "Thaurissan's get. I'll no' waste my breath cursin' them when I've a mountain tae hold against them.", next = "dark" } },
    gnomeregan = { { id = "tp_gnomeregan", text = "A good city, poisoned from inside. Mekkatorque blames himself for it, an' I'd take that off his shoulders if he'd let me." } },
    explorers_league = { { id = "tp_league", text = "The League was my idea, an' my best one. Ask High Explorer Magellas; he'll agree wi' me, at length." } },
    frostmane = { { id = "tp_frostmane", text = "The Frostmane trolls are Grelin Whitebeard's business, an' the Senate's, though they've cost the crown more than a few sheep." } },
    troggs = { { id = "tp_troggs", text = "Up from the deep places, into Gnomeregan first an' now our quarries. Somethin' woke them. I'd like tae know what before it wakes worse." } },
    defias = { { id = "tp_defias", text = "Stormwind's thieves? That's the humans' business, an' we've our own rot in the mountain tae deal with." } },
    westfall = { { id = "tp_westfall", text = "Farmland, isn't it? Never trust ground ye cannae dig a decent tunnel through." } },
    magni = { { id = "tp_magni", text = "Aye, that's me, an' I'll no' pretend tae be humble about it, for a king who cannae stand behind his own name has nae business wearin' a crown." } },
    thrall = { { id = "tp_thrall", text = "The orc lad who broke the internment camps an' took his people across the sea. I fought his kind through the whole Second War an' I've no' forgotten it, but I'll grant he's kept tae his side o' the water, mostly." }, { id = "tp_thrall2", when = { faction = "Horde" }, text = "Ye carry his colors intae my throne room an' expect a kind word? He's a canny leader, I'll give him that, an' he'll get nae more from me while his warriors raid our caravans in Ashenvale." } },
    scourge = { { id = "tp_scourge", text = "The plague that ate Lordaeron whole, an' it's still hungry. My brother Muradin went north wi' Prince Arthas an' never came home, so ye'll forgive me if I take the Scourge a wee bit personal." } },
    arthas = { { id = "tp_arthas", text = "I knew him as a lad, a fine golden prince wi' a hard swing, an' I'd have sworn by him. Now he's a traitor who murdered his own father an' rides wi' the dead, an' my brother was lost on his errand." } },
    bolvar = { { id = "tp_bolvar", text = "A solid man, Fordragon, an' he holds Stormwind together wi' both hands while the lad's too young tae hold it himself. I'd trust him wi' my back in a fight, which is more than I'll say for some o' that court." } },
    varian = { { id = "tp_varian", text = "Wrynn went off tae parley an' never arrived, an' Stormwind's been runnin' on a boy an' a regent ever since. I've sent my own riders askin', an' I've had nothin' back but shrugs." } },
    prestor = { { id = "tp_prestor", text = "The Lady Prestor has the ear o' the whole Stormwind court, an' the court's been mighty slow tae answer my letters since she arrived. Make o' that what ye like; I'm a dwarf, an' I just count the letters." } },
    wildhammer = { { id = "tp_wildhammer", text = "Cousins, stubborn as rams an' twice as loud, wi' their gryphons an' their tattoos up in the Hinterlands. We've had our quarrels since the War o' the Three Hammers, but when the orcs came they flew wi' us, an' that counts." } },
    grim_batol = { { id = "tp_grim_batol", text = "The Three Hammers war left Grim Batol cursed when the Dark Iron sorceress Modgud died at its gates. Then the Dragonmaw squatted in it, an' I'll no' send a dwarf back there for any gold." } },
    blackrock_depths = { { id = "tp_blackrock_depths", text = "Thaurissan's spawn sit in their burnin' city under the mountain, an' my daughter Moira's down there wi' them. Dagran took her, an' I'll have her back if I have tae dig through the whole Searing Gorge wi' my own hands." } },
    jaina = { { id = "tp_jaina", text = "Proudmoore's lass is a fine sorceress an' a braver soul than her father ever gave her credit for. She keeps Theramore open tae all comers, an' I'll trust her judgement on the orcs before I'll trust most." } },
    stromgarde = { { id = "tp_stromgarde", text = "Thoras Trollbane was a hard old wolf an' a good friend tae Ironforge, an' his kingdom deserved better than ogres an' bandits in its halls. I've sent what I can spare tae Refuge Pointe, though it's never enough." } },
    dalaran = { { id = "tp_dalaran", text = "I'll be glad tae see the wizards' city standin' again, though I'd be gladder still if they opened their gates a wee bit faster. Mages like their walls, an' I suppose after what Archimonde did tae them, ye cannae blame them." } },
    _none = { { id = "tp_none", text = "Ask the Explorers' League. They know a wee bit about everythin', an' they'll tell ye all of it." } },
    grievance = {
      { id = "gv_1", text = "Ye stand before the High Seat wi' nae respect for it, an' I've noticed. That's my grievance." },
      { id = "gv_wr", when = { grudge = { worst = "wronged" } }, text = "Ye spoke tae the King o' Ironforge like he was a brewmaster ye didnae like. I'm no' so proud I cannae laugh, but I'm no' laughin'." },
      { id = "gv_enemy", when = { grudge = "enemy" }, text = "Ye're Horde, standin' in my hall. Ironforge suffers that only while ye keep the peace inside its gates, an' ye've no' kept it." },
      { id = "gv_val", when = { grudge = "values" }, text = "I've heard what ye've been about, an' it's no' honest work. Ironforge keeps the law, an' so does its king." },
    },
    amends = {
      { id = "am_1", text = "Serve Ironforge well, an' let me hear of it. A king remembers good service longer than bad words." },
      { id = "am_wr", when = { grudge = "wronged" }, text = "Address the High Seat as it ought tae be addressed. Do that, an' I'll consider the matter closed." },
    },
    spite = {
      { id = "sp_1", text = "Ye're a disappointment, an' I've had my fill o' those in this hall. Off wi' ye." },
      { id = "sp_val", when = { grudge = { worst = "values" } }, text = "I think ye'd have sided wi' Thaurissan in the War o' the Three Hammers. I've no use for that sort in my city." },
    },
  },
  blurts = {
    { id = "bl_1", text = "Moira's in Shadowforge City wi' Thaurissan, an' I'd give the crown tae have her home. Every day I wonder if she went willin', an' I cannae bear the thought." },
    { id = "bl_2", text = "The Explorers' League found discs in Uldaman that say we were made from stone by the titans. I've no' told the city yet, for I dinnae know what it'll do tae them." },
    { id = "bl_3", text = "My brother Muradin went tae Northrend wi' Arthas an' never came home. I've sent men tae look, an' none o' them found him." },
  },
}
