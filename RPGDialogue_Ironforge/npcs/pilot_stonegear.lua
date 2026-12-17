-- Pilot Stonegear ("Stone"), Steelgrill's Depot, beside his siege engine Trollplow. Voice: bibles/pilot_stonegear.md
-- Ironforge Siege Brigade. Thinks about cannons first and comfort second; argues engines with Bellowfiz.
local P = RPGDialogueAPI:Pack("rpgd.ironforge")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "pilot_stonegear", id = TODO_NPC("Pilot Stonegear"), name = "Pilot Stonegear",
  bible = "bibles/pilot_stonegear.md", role = "soldier", tier = "quest",
  communities = { "dunmorogh" }, temper = { "brash" }, values = { "brave", "craft" },
  notices = { "soldier", "craft" },

  impression = {
    first = "He would sooner talk about Trollplow's cannon than anything alive.",
    third = "{name} met Pilot Stonegear of the Ironforge Siege Brigade, who loves his siege engine Trollplow and its cannon above all things.",
  },

  greetings = {
    { id = "dp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "Ha! It's you! Hop on, and I'll give ye a ride on Trollplow, treads an' all!" },
    { id = "dp_cold", when = { metBefore = true, disposition = { max = 34 } }, text = "Mind the treads, and mind yer business." },
    { id = "g_depot", text = "Mind the treads, {g:lad|lass}! Trollplow doesn't stop fer pedestrians." },
    { id = "g_back", when = { metBefore = true }, text = "Ha! Back fer more, are ye? Good; I like a face that comes back." },
    { id = "g_den", when = { questActive = TODO_QUEST("The Grizzled Den") }, text = "Been tae the Grizzled Den yet? Those wendigos are fierce, so bring me their manes an' keep yer own hide in one piece." },
    { id = "g_ore", when = { questActive = TODO_QUEST("Search for Incendicite") }, text = "Where's that ore? Trollplow's cannon is waitin', an' so am I." },
    { id = "g_away", when = { away = 14 }, text = "Gone {away}, an' I've had naught but Pilot Bellowfiz's engine talk tae listen to. Thank the mountain ye're back." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "Ye've grown some grit since I first sent ye after wendigos. I said I'd see great things from ye, an' I'm startin' tae." },
    { id = "g_word_pleased", when = { word = "pleased" }, text = "They tell me ye've been makin' friends round Kharanos. Good, but don't let it soften ye." },
    { id = "g_word_intim", when = { word = "intimidated" }, text = "Word is ye've been leanin' on folk. Try leanin' on Trollplow an' see who gives first." },
  },

  notice = {
    { id = "n_soldier", cat = "soldier", when = { class = { "WARRIOR", "PALADIN" } },
      text = "Now there's someone wi' a soldier's stance. Ye'd do all right in the Brigade, if ye didn't mind the noise." },
    { id = "n_miner", cat = "craft", when = { profession = "Mining" },
      text = "Ye've ore dust on yer boots, which means ye can work a vein. I may have use fer that." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Pilot Stonegear, Ironforge Siege Brigade, an' this beauty is Trollplow. Drivin' a siege engine isn't fer everyone, for it takes an iron grip an' nerves o' steel, an' I've got both." },
        { id = "h_before", when = { questBefore = TODO_QUEST("The Grizzled Den") },
          text = "How's yer mettle, then? I want tae make Trollplow a bit cosier inside, an' a rug o' wendigo manes from the Grizzled Den west o' Kharanos would do it nicely." },
        { id = "h_den_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("The Grizzled Den"), days = 3 } },
          text = "Those manes make a fine rug on Trollplow's deck, an' my feet haven't been this warm since the Second War. Ye've grit, I'll say that." },
        { id = "h_search", tags = { "news" }, when = { questActive = TODO_QUEST("Stonegear's Search") },
          text = "Ye're here about my search, eh? Good tae see blood that burns at the thought o' adventure. I've heard rumours of a rare ore called incendicite, an' I want it." },
        { id = "h_ore_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("Search for Incendicite"), days = 5 } },
          text = "Incendicite! I've found a lad brave enough tae try smeltin' it, an' let's hope he doesn't blow himself up before he gets it right." },
        { id = "h_gnome", when = { race = "Gnome" },
          text = "A gnome! Ye'll be wantin' tae tell me how tae improve Trollplow's engine, then. Save it fer Pilot Bellowfiz; he's the one who cares about engines." },
        { id = "dd_jetsteam", when = { questDone = TODO_QUEST("Stocking Jetsteam") },
          text = "Bellowfiz says ye stocked his flier for that long trip o' his. Eleven hundred miles in a gnome's contraption, mind, an' I'd sooner drive Trollplow through a mountain." },
      },
      again = {
        { id = "h_again", text = "Trollplow's listenin' too, so make it a good one." },
        { id = "h_again2", text = "Make it quick, mind; I've a cannon tae polish." },
      },
      choices = {
        { text = "Tell me about Trollplow.", next = "trollplow" },
        { text = "Do you get on with Pilot Bellowfiz?", next = "fizzer" },
        { text = "What's the Siege Brigade doing out here?", next = "brigade" },
        { text = "This incendicite doesn't look entirely safe.", next = "incendicite", when = { questDone = TODO_QUEST("Stonegear's Search") } },
        { text = "I know my way around a mine.", next = "miner", when = { profession = "Mining" } },
        { text = "Got any work for me?", next = "BUSINESS" },
        { text = "Did the Siege Brigade fight in the Second War?", next = "sw_brigade" },
        { text = "Mind the treads, Stone.", next = "END" },
      },
    },
    trollplow = {
      lines = { { id = "t_default", text = "She's a steam-driven siege engine wi' a cannon on the front that could knock a troll back tae his grandmother's hut. She's no' pretty, an' she's no' quiet, but she's never failed me." },
      },
      choices = {
        { text = "How did she earn the name Trollplow?", next = "trollplow_name" },
        { text = "So you'd take cannon over armour.", next = "trollplow_armour" },
      },
    },
    trollplow_name = {
      lines = { { id = "tn_default", text = "Watch the Frostmane the next time she comes up the road, an' ye'll see why. One look at her an' they scatter like snow off a roof, for they know what she does tae them." },
      },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK", fx = { affinity = 1 } } },
    },
    trollplow_armour = {
      lines = { { id = "ta_default", text = "No! Armour an' cannon both, an' that's where Bellowfiz an' I part ways. Some fools are strippin' armour off their engines tae make them lighter, an' I call that nonsense." },
      },
      choices = {
        { text = "Speed wins fights, so lighter is smarter.", next = "trollplow_debate" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    trollplow_debate = {
      big = true,
      lines = { { id = "td_default", text = "Speed wins races, {g:lad|lass}, no' fights. When the shells start flyin', I want plate between me an' the enemy, no' a lighter engine an' a prayer." },
      },
      choices = {
        { text = "You're right. Stand firm and let them break on you.", next = "BACK", reply = "Now ye're talkin', {g:lad|lass}, an' Trollplow would agree if she could talk, which she nearly can when the cannon's loaded.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "I'd still rather outrun trouble than stand in it.", next = "BACK", reply = "Ha, then ye'll never ride in Trollplow, an' that's yer loss, but run fast, because the shells always run faster.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    fizzer = {
      lines = { { id = "f_default", text = "Bellowfiz? He thinks a good steam engine is the finest sound in the world, an' I say it's a Crater Cannon goin' off. We've had the same argument fer years, an' neither o' us has won it yet." },
      },
      choices = {
        { text = "You two sound like friends, all the same.", next = "fizzer_friends" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    fizzer_friends = {
      lines = { { id = "ff_default", text = "Don't tell him, but aye. There's nobody I'd sooner have drivin' beside me when the trolls come down the hill, even if he talks about carburettors the whole way." },
      },
      choices = { { text = "Your secret's safe.", next = "BACK", fx = { affinity = 1 } } },
    },
    brigade = {
      lines = { { id = "b_default", text = "Keepin' the roads clear o' Frostmane an' troggs, an' keepin' the engines ready in case Ironforge needs them in a hurry. Most o' the army's spread thin, so the Brigade does what it can from here." },
      },
      choices = {
        { text = "Spread thin how?", next = "brigade_thin" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    brigade_thin = {
      lines = { { id = "bt_default", text = "Loch Modan, the Wetlands, Gnomeregan's doorstep, an' everywhere the Dark Irons are pokin' their heads up. There's more trouble than dwarves, an' that's the truth o' it." },
      },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    incendicite = {
      lines = { { id = "i_default", text = "Safe? It's volatile stuff, an' it'll take yer eyebrows off if ye smelt it wrong. But done right, it'd make cannon shells that hit like a hammer from the Great Forge itself." },
      },
      choices = {
        { text = "Worth the risk, then.", next = "BACK", fx = { trait = { brave = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    miner = {
      lines = { { id = "mi_default", text = "Do ye, now? Then ye'll know what I mean when I say there's ore in the Wetlands I'd give my left boot fer. Ask me about it when ye're ready fer a trip." },
      },
      choices = { { text = "I'd like to talk about something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    sw_brigade = {
      lines = {
        { id = "swb_default", text = "Fight in it? We were half the reason the Horde never broke the gates o' Ironforge! The old brigade had cannon on the walls an' demolition squads in the passes, an' when the Alliance came up the road, our lads blew the orcs' bridges out from under them faster than they could build new ones." },
        { id = "swb_gnome", when = { race = "Gnome" }, text = "Aye, an' yer folk with us, for the gnomes built the flyin' machines an' we built everythin' that rolled or blew up. The Horde never broke the gates o' Ironforge, an' I'd say a fair share o' the credit goes tae dwarven blackpowder an' gnomish cleverness, in that order." },
      },
      choices = {
        { text = "And now the Brigade guards Dun Morogh against troggs.", next = "sw_brigade_now" },
        { text = "Let me take this another way, Stone.", next = "BACK", fx = { learn = { "second_war" } } },
      },
    },
    sw_brigade_now = {
      lines = {
        { id = "swbn_default", text = "Troggs an' Frostmane, aye, an' it's a comedown, I'll no' pretend otherwise. But a siege engine at Steelgrill's Depot means no troll war band comes down the valley road while Kharanos sleeps, an' there's honour in that, even if there's no' much glory." },
      },
      choices = {
        { text = "Quiet work keeps people alive.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this another way, Stone.", next = "BACK" },
      },
    },
  },

  topics = {
    regard = {
      { id = "dp_rg", text = "Ye've got guts, {g:lad|lass}, an' I like guts. Trollplow likes ye too, I can tell." },
    },
    grievance = {
      { id = "dp_gv", text = "Ye've been a pain in my treads, an' Trollplow doesn't stop fer pains." },
    },
    background = { { id = "tp_bg", text = "Siege Brigade, since I was old enough tae lift a shell. Trollplow's my third engine an' my favourite." } },
    advice = { { id = "tp_ad", text = "Nerves o' steel an' an iron grip. If ye've got one, work on the other." } },
    gnomeregan = { { id = "tp_gnomeregan", text = "The Trollplow was built from parts we salvaged from Gnomeregan, an' I'd love tae drive her back intae the city an' see what the troggs make o' her. She's got a big enough cannon fer it." } },
    frostmane = { { id = "tp_frostmane", text = "The Frostmane hear the Trollplow comin' an' scatter, an' that's fine sport, but the best sport's when they dinnae scatter fast enough." } },
    second_war = { { id = "tp_second_war", text = "My grandfather drove a steam tank in the Second War an' told me about it every night. The Trollplow's no' as big, but she's got more heart." } },
    _none = { { id = "tp_none", text = "No idea. Ask me about cannons an' I'll talk till the sun goes down." } },
  },
}
