-- Foreman Bertrand Ironbrow, who keeps Farholde's walls standing. Voice: bibles/ironbrow.md
-- A dwarf mason among horsemen: practical, proud of his stone, and rude about everyone else's.
local P = RPGDialogueAPI:Pack("rpgd.riverglades")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "ironbrow", id = TODO_NPC("Bertrand Ironbrow"), name = "Bertrand Ironbrow", title = "Foreman",
  bible = "bibles/ironbrow.md", role = "worker", tier = "service",
  communities = { "farholde", "brotherhood_horse" }, temper = { "gruff" }, values = { "practical", "proud" },
  notices = { "race", "craft" },
  impression = {
    first = "He grumbles about human building and has never thought of leaving.",
    third = "{name} met Foreman Bertrand Ironbrow, the dwarf who keeps the walls of Farholde Keep in repair.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "There's a face worth downin' tools for! Come and see the new wall, {g:lad|lass}; ye're one of the few who'll appreciate it." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ye've come back, have ye? Stand clear of my mortar, then, and keep yer opinions to yerself." },
    { id = "g_wall", text = "Don't lean on that, {g:lad|lass}, it's still setting. Lean on the old bit; it's held through worse than you." },
    { id = "g_back", when = { metBefore = true }, text = "Visitin' again? Grab a trowel if ye're staying, I've no use for spectators." },
    { id = "g_away", when = { away = 14 }, text = "Ye've been gone {away}, and I've repointed the whole north face in that time. Go and look; I'll wait." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "Ye've filled out since I first saw ye wandering round my scaffolds. Built solid now, like a good wall." },
    { id = "g_word_helped", when = { word = "helped" }, text = "Folk round the keep say ye've been pulling your weight. That's the only praise a mason gives, so take it." },
  },

  notice = {
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "A dwarf! Thank the Titans, somebody who knows what a proper footing looks like. Come and tell these horsemen their stables are sinking." },
    { id = "n_smith", cat = "craft", when = { any = { { profession = "Blacksmithing" }, { profession = "Mining" } } },
      text = "Ye've stone dust or forge soot on ye, I can't tell which. Either way, ye're welcome on my scaffold." },
  },

  start = "hello",
  nodes = {
    x8_stone = {
      lines = {
        { id = "x8_stone_1", text = "Up the river, where the bank turns tae grey rock, an' it's no' bad stone, either, for a country that's mostly mud an' opinions. The Brotherhood's horses haul it down on sledges, which they hate, an' I walk beside 'em tellin' 'em they're bein' useful, which they also hate." },
        { id = "x8_stone_2", when = { profession = "Mining" }, text = "Up the river, where the bank turns tae grey rock, an' ye'd like it, bein' a miner: a decent granite, wi' a seam o' something darker I've no' had time tae follow. The Brotherhood's horses haul it down on sledges, an' they complain the whole way." },
      },
      choices = {
        { text = "Do the cultists bother the quarry?", next = "x8_stone2" },
        { text = "Mud and opinions. That's Farholde in four words.", next = "BACK", reply = "Four words, an' every one o' them true." },
        { text = "Enough about rocks. I'll ask ye something else.", next = "BACK" },
      },
    },
    x8_stone2 = {
      lines = {
        { id = "x8_stone2_1", text = "They've tried, an' I lost a sledge an' a good cart tae the Hammer last spring. Now I don't cut a block without two riders sittin' on the ridge above me, an' Demar grumbles about the cost of it every time he signs the order." },
      },
      choices = {
        { text = "A cut block is worth two riders.", next = "BACK", reply = "I told him so, near enough, though I used louder words." },
      },
    },
    x8_build = {
      lines = {
        { id = "x8_build_1", text = "A proper seawall, first, along the water side where the keep's weakest, an' then a tower ye could see from the port, wi' a beacon on top so the riders could find their way home in the rain. An' a roof that doesnae leak, which in Farholde would be a wonder of the world." },
        { id = "x8_build_2", when = { race = "Dwarf" }, text = "A proper seawall, first, an' ye'll understand that, bein' one of us, because a dwarf knows the water's always the first enemy. Then a beacon tower, an' a roof that doesnae leak, which in this country would be counted a miracle." },
      },
      choices = {
        { text = "A beacon, of all things?", next = "x8_build2" },
        { text = "A dry roof sounds like the real prize.", next = "BACK", reply = "Ye'd think so, but a dry roof willnae bring a rider home in the rain." },
      },
    },
    x8_build2 = {
      lines = {
        { id = "x8_build2_1", text = "A hundred yards from the gate, that's where I've watched riders lose the road in the rain, wi' wounded across their saddles. A light on a tower would save more lives than any wall I'll ever lay, an' that's the truth of it." },
      },
      choices = {
        { text = "That's a mason with a soldier's heart.", next = "BACK", reply = "Don't tell the Brotherhood. They'll want me tae ride next.", fx = { affinity = 1 } },
      },
    },

    -- Deeds pass: the player has been thinning out the Twilight's Hammer.
    dd_quiet = {
      lines = { { id = "dq_default", text = "Noticed? I've had time tae point the mortar on the east wall properly, which I've been meanin' tae do for six years. It won't last, mind; the Hammer always comes back, so I'm buildin' while I can." } },
      choices = {
        { text = "Then build it higher. They'll be back.", next = "BACK", reply = "Aye, that's the plan, an' a dull one, but dull walls are the ones that stand.", fx = { align = { order = 1 } } },
        { text = "Walls won't end it. Someone should take the fight up the ridge.", next = "BACK", reply = "Ye'd need more riders than Demar's got, but I'll not argue if ye want tae try. I'll keep the wall up behind ye either way.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_key", when = { questDone = TODO_QUEST("Key Ingredients") },
          text = "Alphonse says ye brought him leather an' iron bars for that ogre key. Iron bars, out here, where I cannae get enough for a hinge! Next time ye find iron lyin' about, {g:lad|lass}, think of the wall." },
        { id = "h_dd_twilight", when = { killed = { name = "Twilight", min = 40 } },
          text = "There've been fewer raiders at the wall this month, an' I've gone a whole week without patchin' a breach. Demar says that's yer doin', so I'll thank ye with a wall that stays up." },
        { id = "h_default", key = true, text = "Bertrand Ironbrow, foreman. The Brotherhood ride out and fight, and I keep the walls up behind them, so there's somewhere to ride home to." },
        { id = "h_gnome", when = { race = "Gnome" },
          text = "A gnome! Don't touch the scaffolding, don't improve the scaffolding, and for pity's sake don't put a motor on the scaffolding." },
        { id = "h_warrior", when = { class = { "WARRIOR", "PALADIN" } },
          text = "A fighter. Ye'll be off to the Twilight's Shroud, the cult's fortress, with the rest of them, I expect, and I'll be here fixing whatever they knock down while ye're gone." },
        { id = "h_night", when = { timeOfDay = "night" },
          text = "Working late, aye. Mortar doesn't care if it's dark, and neither do the Hammer's raiders, so the wall gets done when the wall gets done." },
      },
      again = {
        { id = "h_again", text = "Talk while I work; I can do both." },
        { id = "h_again2", text = "The wall's listening too, and it's heard worse." },
      },
      choices = {
        { text = "The raiders have been quieter. You've noticed?", next = "dd_quiet", when = { killed = { name = "Twilight", min = 40 } } },
        { text = "How did a dwarf end up in Farholde?", next = "how" },
        { text = "These walls look sturdy enough.", next = "walls" },
        { text = "What happened during the siege?", next = "siege" },
        { text = "Ironforge would build it differently, wouldn't it?", next = "dwarf", when = { race = "Dwarf" } },
        { text = "Who helps you build all this?", next = "w9_help" },
        { text = "Where does a mason find good stone in this wet country?", next = "x8_stone" },
        { text = "If you had the coin, what would you build here?", next = "x8_build" },
        { text = "I'll let you work.", next = "END" },
      },
    },

    w9_help = {
      lines = { { id = "w9_help_d", text = "Thaddeus Brillyard, when he's no' busy wi' his own work, an' whatever soldiers the Commander lets me borrow on their rest days. Half o' them cannae tell mortar from porridge, but they carry stone well enough, an' I teach 'em the rest while they grumble." } },
      choices = {
        { text = "Are any of them any good?", next = "w9_help2" },
        { text = "Sounds like a hard school.", next = "BACK", reply = "Hard, aye, but a wall built by a soft school falls on ye." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    w9_help2 = {
      lines = { { id = "w9_help2_d", text = "One lass from the Brotherhood's stables has the hands for it, an' I've half a mind tae make her my apprentice when the war's done. Don't tell her yet, mind, for she'll get proud, an' a proud mason builds crooked walls." } },
      choices = {
        { text = "Your secret's safe.", next = "BACK", reply = "Good. Now grab that bucket, since ye're standin' about." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    how = {
      lines = { { id = "ho_default", text = "Same as Thaddeus Brillyard, our other dwarf, more or less: came for a job and stayed for the company, and the company keeps needing walls. Ironforge has a thousand masons; Farholde has me, and that's a better count for a craftsman." } },
      choices = {
        { text = "You must miss the mountain.", next = "how_miss" },
        { text = "Let me take this another way, Bertrand.", next = "BACK" },
      },
    },
    how_miss = {
      lines = { { id = "hm_default", text = "Every time it rains, which here is daily. But the Brotherhood treat me like one of their own, horse or no horse, and a dwarf could do a lot worse than be wanted." } },
      choices = {
        { text = "They're lucky to have you.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    walls = {
      lines = { { id = "wa_default", text = "They look it, but they were thrown up in a hurry by frightened folk who'd never laid a course in their lives. I've been replacing them a stone at a time for years, and I'm about halfway." } },
      choices = {
        { text = "What's the weakest point?", next = "walls_weak" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    walls_weak = {
      lines = { { id = "ww_default", text = "The water side, always has been. The gate gets the attention, but it's the shore where the trouble came last time, and I don't intend to let it come that way twice." } },
      choices = {
        { text = "Should the keep spend more on the shore, then?", next = "walls_spend" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    walls_spend = {
      big = true,
      lines = { { id = "ws_default", text = "Should, aye, but there's never enough of anything, and Demar would rather buy steel than stone. I can't say he's wrong, only that steel doesn't keep the water out." } },
      choices = {
        { text = "Walls first. A keep that stands can always fight.", next = "BACK", reply = "Aye, that's my thinkin' too, an' I'll tell Demar ye said so. A wall that stands today saves a funeral tomorrow.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Steel first. Take the fight to the enemy.", next = "BACK", reply = "Demar would buy ye a drink for that. I'll keep mixin' mortar wi' whatever's left over, then.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    siege = {
      lines = { { id = "si_default", text = "The Horde hammered the front gate, and while every eye was there, they came round by the water and burned the ships at the docks. Nobody got out and no word went for help, and we sat on half rations till the Brotherhood rode out and broke them." } },
      choices = {
        { text = "You must have been here for it.", next = "siege_here" },
        { text = "Let's speak of something else for a moment.", next = "BACK", fx = { learn = { "siege_of_farholde" } } },
      },
    },
    siege_here = {
      lines = { { id = "sh_default", text = "No, I came after, when they were still finding arrowheads in the mortar. That's how I got the job; the old walls told me everything that went wrong just by the way they'd cracked." } },
      choices = {
        { text = "And you've been fixing it ever since.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    dwarf = {
      lines = { { id = "dw_default", text = "Ironforge would dig the whole keep into a hill and laugh at the Horde from inside it. There's no hill here, only sand and stubbornness, so I build with what I've got." } },
      choices = {
        { text = "Sand and stubbornness. That's a dwarven motto.", next = "BACK", fx = { affinity = 2, trait = { witty = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "A mason from Dun Morogh who followed the work south. I'll not bore ye with the rest; it's mostly mortar." } },
    advice = { { id = "tp_ad", text = "Check your footing before ye build anything, a wall or a friendship or a plan. Everything falls from the bottom." } },
    siege_of_farholde = { { id = "tp_siege", text = "They came by the water when everyone watched the gate. I build the shore wall twice as thick now, and I'll not apologize for it." } },
    brotherhood_horse = { { id = "tp_brother", text = "Good folk, terrible builders. They ride better than they lay stone, and thank the Titans for that, or I'd be out of work." } },
    magni = { { id = "tp_magni", text = "King Magni's a fine king, and he'd want a dwarf to keep these walls standin' properly. Aye, I'm doin' it for him as much as for the humans." } },
    dark_iron = { { id = "tp_dark_iron", text = "The Dark Irons are a blight on the name of dwarf, and I'll hear no different. They're to the west, in their burnin' mountain, and they can stay there." } },
    wildhammer = { { id = "tp_wildhammer", text = "The Wildhammer are a bit wild for my taste, but they're dwarves, and that counts for somethin'. They'd make better neighbors than the Dark Irons, at any rate." } },
    second_war = { { id = "tp_second_war", text = "The old war cracked these walls, and I read the whole story in the stones when I came. A crack will teach ye more than any book will, if ye know how to look." } },
    gnomeregan = { { id = "tp_gnomeregan", text = "Gnomeregan's lost, and every gnome in the world wants to improve my scaffoldin' because of it. I'll thank them to keep their hands off." } },
    _none = { { id = "tp_none", text = "No idea, {g:lad|lass}. Ask Ashe Amberhall; she knows everything and says it twice as fast as anyone." } },
  },
}
