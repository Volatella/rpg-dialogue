-- More of Thelsamar: Ghak Healtouch the healer, Torren Squarejaw of the Explorers' League,
-- Bailor Stonehand the old weaponsmith, and Brock Stoneseeker the mining trainer.
-- Voices: bibles/thelsamar_folk.md
local P = RPGDialogueAPI:Pack("rpgd.lochmodan")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Ghak Healtouch: Thelsamar's healer, who wants Badlands reagents for his remedies.
P:NPC {
  key = "lm_ghak", id = TODO_NPC("Ghak Healtouch"), name = "Ghak Healtouch",
  bible = "bibles/thelsamar_folk.md", role = "questgiver", tier = "quest",
  communities = { "thelsamar" }, temper = { "gruff", "warm" }, values = { "kind", "practical" },
  notices = { "weary", "kit", "priest" },

  impression = {
    first = "He scolds every patient and then treats them gently.",
    third = "{name} met Ghak Healtouch, the gruff healer of Thelsamar, who brews his remedies from things most folk would rather not touch.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Still in one piece, which pleases me no end. Sit down, friend, an' let me see ye properly." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Sit down before ye fall down. I'll treat ye, as I treat everyone, but I'll no' be gentle about it today." },
    { id = "g_default", text = "Sit down before ye fall down. I'm Ghak Healtouch, an' if ye're bleedin', bleed on the floor an' no' the bandages, for they're clean." },
    { id = "g_back", when = { metBefore = true }, text = "There ye are, an' still in one piece, I see. That's more than I can say for most o' my regulars." },
    { id = "g_away", when = { away = 14 }, text = "Ye've been gone {away} an' there's no' a scratch on ye that I can see. Either ye're careful or ye've been seein' another healer, an' I'll no' ask which." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "Ye've toughened up since last time, I can see it in how ye stand. Good, for the Badlands take soft folk apart." },
    { id = "g_word_helped", when = { word = "helped" }, text = "Half my patients this month mentioned ye kindly, which is rare, for my patients mostly complain." },
  },

  notice = {
    { id = "n_weary", cat = "weary", when = { durability = { max = 0.25 } },
      text = "Look at the state o' ye! Yer armour's in ribbons an' I'll wager the skin underneath isnae much better, so sit still an' let me look." },
    { id = "n_priest", cat = "priest", when = { class = "PRIEST" },
      text = "Ye're a priest, eh? Ye'll mend a wound faster than me wi' a prayer, but I'll wager my poultice smells more honest." },
    { id = "n_kit", cat = "kit", when = { class = { "WARRIOR", "ROGUE" }, minLevel = 30 },
      text = "Ye've the scars o' someone who's been past the Badlands gate, I'd say. I can tell a gorge cut from a trogg bite at ten paces." },
  },

  start = "hello",
  nodes = {
    dd_gh_deaths = {
      lines = {
        { id = "dd_gh_deaths1", text = "Tire o' it? It's my trade, an' ye're steady custom. But I've a book o' Mountaineers' names that stopped comin' back, so I'd rather ye kept wanderin' in here grumblin' than no' at all." },
      },
      choices = {
        { text = "I'll try to be more careful out there.", next = "BACK", reply = "Try harder than ye have been, then, an' take a friend. Two can drag one home.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Careful never killed a trogg, Ghak.", next = "BACK", reply = "It's kept a fair few dwarves alive tae kill the next one, though. Off wi' ye, then.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I'm Ghak Healtouch, an' I keep Thelsamar's miners an' Mountaineers stitched together. Trogg bites, kobold burns, ogre bruises an' the odd fool who sat on a blastpowder barrel wi' a pipe lit, I've seen them all this year." },
        { id = "h_reagent_before", when = { questBefore = TODO_QUEST("Badlands Reagent Run"), minLevel = 33 },
          text = "Ye've the look o' someone who could cross intae the Badlands an' come back. My shelves are near empty o' the things I cannae find on this side o' the mountains, so I could use a pair o' sturdy hands." },
        { id = "h_reagent_active", tags = { "news" }, when = { questActive = TODO_QUEST("Badlands Reagent Run") },
          text = "Have ye got them yet? Buzzard gizzards, mind, an' fresh ones, for a dried gizzard's worth less than the bird's opinion o' ye." },
        { id = "h_reagent_done", when = { questRecent = { TODO_QUEST("Badlands Reagent Run"), days = 3 } },
          text = "My pots are bubblin' again, thanks tae you! The whole shop stinks like a tanner's cellar, which means the remedies are workin'." },
        { id = "h_low", when = { maxLevel = 15 },
          text = "Ye're green yet, so here's free advice: dinnae fight troggs in pairs, dinnae drink the loch water an' dinnae eat Vidra's sausages on an empty stomach." },
        { id = "h_dwarf", when = { race = "Dwarf" },
          text = "A dwarf, an' a sturdy one. Yer kind heals fast an' complains slow, which makes ye my favourite patients." },
        { id = "h_gnome", when = { race = "Gnome" },
          text = "A gnome! Ye'll no' need tae mind yer head on my shelves, at least, though ye might need a stool tae reach the cot, ha!" },
        { id = "h_human", when = { race = "Human" },
          text = "A human, is it? Ye bleed easier than a dwarf, so I'll go gentler wi' the needle." },
        { id = "dd_deaths", when = { deaths = { min = 5 } },
          text = "I've heard yer name from the spirit healer's side o' things more than once, an' that's no' a list ye want tae top. Sit down an' let me look at ye, for the second-hand stories are never good." },
        { id = "dd_drown", when = { deathCause = "drowning" },
          text = "Somebody told me ye went under in the loch an' didnae come up. The loch's deeper than it looks, an' the cold takes yer breath long before the water does." },
      },
      again = {
        { id = "h_again", text = "Talk fast, for there's a miner in the back wi' a pick through his boot." },
        { id = "h_again2", text = "Anythin' more? Hold still while ye think, I'm lookin' at that cut on yer arm." },
      },
      choices = {
        { text = "Do you ever tire of patching me up, Ghak?", next = "dd_gh_deaths", when = { deaths = { min = 5 } } },
        { text = "What do you need from the Badlands?", next = "reagents" },
        { text = "Who do you treat most often?", next = "patients" },
        { text = "How did you learn healing?", next = "learn" },
        { text = "What's the worst wound you've seen this year?", next = "worst" },
        { text = "I could pray over your patients.", next = "xpriest", when = { class = { "PRIEST", "PALADIN" } } },
        { text = "I brew potions myself. Want to compare notes?", next = "xalch", when = { profession = { name = "Alchemy", min = 1 } } },
        { text = "Good day, Ghak.", next = "END" },
      },
    },

    reagents = {
      lines = {
        { id = "rg_default", text = "Gizzards from the buzzards that circle the Badlands, an' a few other bits that only grow or crawl where it's hot an' dry. Ground right, they make a paste that draws poison out o' a wound faster than anythin' that grows by the loch." },
        { id = "rg_low", when = { maxLevel = 30 },
          text = "Things from the Badlands, past the Valley o' Kings an' through the southern gate, an' I'll no' send ye there yet. Come back when ye've a few more scars, an' I'll tell ye what I need." },
      },
      choices = {
        { text = "Won't the herbs that grow here do?", next = "reagents_why" },
        { text = "Is the Badlands that dangerous?", next = "badlands" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    reagents_why = {
      lines = {
        { id = "rw_default", text = "Ever seen a trogg bite fester? It's like nothin' natural. The loch's herbs are fine for a cough or a bruise, but somethin' in the deep ground gets intae the wound, an' it takes somethin' just as stubborn tae draw it back out." },
      },
      choices = {
        { text = "Something in the deep ground?", next = "reagents_deep" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    reagents_deep = {
      lines = {
        { id = "rd_default", text = "Dinnae ask me what, for I'm a healer an' no' a scholar. All I know is the bites from the excavation troggs go green faster than the ones from the Valley, an' the League's diggers are the ones who come tae me sweatin' an' seein' things." },
      },
      choices = { { text = "I have another question for you.", next = "BACK", fx = { learn = { "troggs" } } } },
    },
    badlands = {
      lines = {
        { id = "bl_default", text = "It's dry as a dead dwarf's tankard an' twice as unfriendly. There's ogres, Dark Irons, buzzards that'll eat ye before ye've finished dyin' an' dragons in the far east, if the rumours have it right." },
      },
      choices = {
        { text = "And you'd send me there for gizzards?", next = "badlands_send" },
        { text = "Let's speak of something else for a moment.", next = "BACK", fx = { learn = { "dark_iron" } } },
      },
    },
    badlands_send = {
      big = true,
      lines = {
        { id = "bs_default", text = "I'd send ye there for the miner who'd lose his leg without them. That's the trade, friend: somebody bleeds in the Badlands so somebody else doesnae bleed out in Thelsamar." },
      },
      choices = {
        { text = "That's a fair trade. I'll bleed for them.", next = "BACK", reply = "Fair, aye, an' brave wi' it. Bring me the reagents, an' there'll be a miner who walks home on two legs because o' ye.", fx = { align = { light = 1 }, affinity = 1 } },
        { text = "Only if I'm paid for it. Nobody bleeds for free.", next = "BACK", reply = "Paid, eh? I'll pay what I can, which isnae much, an' the miner'll thank ye if ye let him. That's the only coin I've got.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    patients = {
      lines = {
        { id = "pt_default", text = "Diggers from Ironband's camp, mostly, an' the Mountaineers off the Valley o' Kings. The diggers come in scared an' the Mountaineers come in laughin', an' I'm no' sure which worries me more." },
      },
      choices = {
        { text = "How can the Mountaineers laugh, after all that?", next = "patients_laugh" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    patients_laugh = {
      lines = {
        { id = "pl_default", text = "Laughin' is how they stay Mountaineers. One who stops has seen too much. Captain Rugelfuss sends me the ones who've gone quiet, an' I give them a cot an' a bottle an' let them sleep." },
        { id = "pl_warm", when = { disposition = { min = 65 } },
          text = "They're Mountaineers, what else would they do? I'll tell ye a thing, though: the bottle I give the quiet ones is cold tea. They sleep just the same, an' they wake up wi'out a sore head." },
      },
      choices = {
        { text = "That's a kind lie, Ghak.", next = "BACK", fx = { affinity = 1 }, when = { disposition = { min = 65 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    learn = {
      lines = {
        { id = "ln_default", text = "From my mother, who mended the dam crews when the Stonewrought was new, an' from the Second War, when there were more wounded on the loch than there were healers. Ye learn quick when the alternative is buryin' them." },
      },
      choices = {
        { text = "You were here when the orcs came?", next = "learn_war" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    learn_war = {
      big = true,
      lines = {
        { id = "lw_default", text = "Aye, a young fool wi' a bag o' bandages. The Horde came over the hills an' took the loch, an' their catapults are still lyin' on the bottom where we sank them. I mended dwarves an' I mended a few orcs, for a wound doesnae wear a banner." },
        { id = "lw_horde", when = { faction = "Horde" },
          text = "Aye, an' I mended some o' your sort too, for a wound doesnae wear a banner. Dinnae make me regret tellin' ye that." },
      },
      choices = {
        { text = "Healing the enemy is the mark of a good healer.", next = "BACK", reply = "I didnae believe that when I was learnin'. I believe it now, mostly.", fx = { align = { honor = 1 } } },
        { text = "Every orc you mended killed dwarves later.", next = "BACK", reply = "Aye, some o' them did, an' I've thought about that every night since. But a healer doesnae choose who bleeds.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    worst = {
      lines = {
        { id = "ws_default", text = "A Mountaineer brought down from the north ridge wi' an ogre's club print on his chest, clear as a seal on a letter. He lived, mind, an' he's back on the ridge, which proves the Mountaineers are harder than my good sense." },
      },
      choices = {
        { text = "The Mo'grosh are that strong?", next = "worst_ogres" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    worst_ogres = {
      lines = {
        { id = "wo_default", text = "Strong enough tae fold plate like parchment. If Magistrate Bluntnose hires ye tae go after them, come see me first, an' come see me after, if ye can still walk." },
      },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },

    xpriest = {
      big = true,
      lines = {
        { id = "xp_default", text = "Ye could, an' I'll no' stop ye, for the Light's welcome in here as long as it doesnae knock my bottles over. I'll say this, though: a prayer's no good on a wound that's still dirty." },
      },
      choices = {
        { text = "The Light and your salves together, then.", next = "BACK", reply = "Together, aye, an' I'll no' argue wi' a priest who knows a salve's worth. Ye'll do well in this town.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "The Light doesn't need your salves, Ghak.", next = "BACK", reply = "Maybe no', but the miner wi' a hole in his leg does. Keep yer prayers, an' I'll keep my bottles, an' we'll both be busy.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xalch = {
      lines = {
        { id = "xa_default", text = "Ye're an alchemist, are ye? Then ye'll know a healin' draught's all very well in a fight, but it's the slow work after that keeps a limb on. I'll trade notes, if ye'll admit my poultice beats yer potion for a festerin' bite." },
      },
      choices = {
        { text = "Your poultice wins. My potions are for the fight.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Everyone in Thelsamar ends up on my cot sooner or later, an' they talk while I stitch. Ask." } },
    background = { { id = "tp_bg", text = "My mother mended the dam crews, an' I've mended everyone since. It's no' a glamorous trade." } },
    advice = { { id = "tp_ad", text = "Clean the wound before ye bind it, friend. More dwarves die o' dirt than o' troggs." } },
    troggs = { { id = "tp_troggs", text = "Trogg bites fester like nothin' natural, an' I'd like tae know why.", next = "reagents_deep" } },
    dark_iron = { { id = "tp_di", text = "I've stitched up Mountaineers who met the Dark Irons on the dam road, an' they carry nasty blades an' like tae poison them." } },
    _none = { { id = "tp_none", text = "That's no' a wound, so it's no' my business. Try the inn." } },
  },
}

-- Torren Squarejaw: the Explorers' League's field man in Thelsamar, Jern's opposite.
P:NPC {
  key = "lm_torren", id = TODO_NPC("Torren Squarejaw"), name = "Torren Squarejaw",
  bible = "bibles/thelsamar_folk.md", role = "scholar", tier = "service",
  communities = { "thelsamar" }, temper = { "eager", "chatty" }, values = { "curious", "proud" },
  notices = { "race", "origin" },

  impression = {
    first = "He would rather be down a hole than behind a desk.",
    third = "{name} met Torren Squarejaw of the Explorers' League, who longs for the dig while the League keeps him in Thelsamar.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ye're back! I've been savin' up questions for ye, so pull up a crate an' tell me where ye've been." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, you. I'll find my stories elsewhere today, thank ye." },
    { id = "g_default", text = "I'm Torren Squarejaw o' the Explorers' League! If ye've come from anywhere interestin', I want tae hear all about it." },
    { id = "g_back", when = { metBefore = true }, text = "Ho there! Seen any ruins since last time? Any carvin's? Even a wee bit o' broken pot?" },
    { id = "g_league", when = { origin = "dwarf_explorers_league" }, text = "One o' the League's own! Tell me ye're headed tae the dig, for I'd give my beard tae go with ye." },
  },

  notice = {
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "A dwarf! Ye've the blood o' the old builders in ye, whatever they were, an' that's half the reason the League digs at all." },
    { id = "n_origin", cat = "origin", when = { origin = "dwarf_explorers_league" },
      text = "League dust in yer {g:beard|braids}, I'd know it anywhere. Which dig? No, let me guess: ye've the sunburn o' the Badlands." },
  },

  start = "hello",
  nodes = {
    x6_where = {
      lines = {
        { id = "x6_where_l0", text = "The big island in the loch, where there's a ring o' standin' stones that the fishermen tie their boats tae an' never look at twice. I've seen them from the shore wi' a glass, an' the tops are carved, an' naebody in the League has ever been out tae read them." },
      },
      choices = {
        { text = "Why hasn't anyone gone out there?", next = "x6_where2" },
        { text = "Carved stones, and nobody's looked. That's a scandal.", next = "x6_where2" },
      },
    },
    x6_where2 = {
      lines = {
        { id = "x6_where2_l0", text = "Nae boat, for one, since the fishing families have tied theirs up an' the crocolisks own the shallows, an' nae time, for Jern wants his letters carried. Ozmok says he'd row me out if the Captain gave him a mornin', an' I'm waitin' on that mornin' like a bairn waits for midwinter." },
      },
      choices = {
        { text = "I hope that morning comes soon.", next = "BACK", fx = { affinity = 1 } },
        { text = "Ask Jern for the boat yourself.", next = "BACK", reply = "I have. He says islands aren't on the budget. Islands, Jern." },
      },
    },
    x6_uthan = {
      lines = {
        { id = "x6_uthan_l0", text = "Do I know? He's got his ear tae the door every afternoon, an' the knot o' wood by the latch is worn smooth where he leans. I lend him what I can from my own shelf, for the lad's got a better head for runes than half the League." },
      },
      choices = {
        { text = "Then why not take him on?", next = "x6_uthan2" },
        { text = "He'll be a Leaguer one day, then.", next = "x6_uthan2" },
      },
    },
    x6_uthan2 = {
      lines = {
        { id = "x6_uthan2_l0", text = "His father's name is on the Mountaineers' wall, lad. A dwarf doesnae walk away from that lightly, an' I'll no' be the one tae pull him. When he's ready, he'll knock instead o' listenin', an' I'll have a brush waitin' for him." },
      },
      choices = {
        { text = "A brush waiting. That's a good promise.", next = "BACK" },
        { text = "Let me ask about something else, then.", next = "BACK" },
      },
    },
    w2_find = {
      narr = "He produces a smooth grey stone from his pocket and turns it in his fingers.",
      lines = {
        { id = "w2_find_l0", text = "This. I dug it from a cut north o' the loch my first year, an' it's got a line o' marks on it no dwarf scholar can read. Jern says it's a whetstone; I say it's the oldest writin' in Khaz Modan." },
      },
      choices = {
        { text = "Who's right, do you think?", next = "w2_find_who" },
        { text = "It looks like a whetstone to me.", next = "BACK" },
      },
    },
    w2_find_who = {
      lines = {
        { id = "w2_find_who_l0", text = "Probably Jern, which is why I'll never let him have it. A dwarf needs one thing in his pocket that might be wonderful, an' this is mine." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I'm Torren Squarejaw, an' I'm meant tae be the League's field man in Loch Modan, though Jern Hornhelm keeps me in town carryin' letters. The whole valley's full o' things older than Ironforge, an' I spend my days sortin' the post." },
        { id = "h_gnome", when = { race = "Gnome" },
          text = "A gnome! The League's always glad o' gnomes, for ye can fit in the narrow cuts an' ye know which end o' a contraption goes forward." },
        { id = "h_nelf", when = { race = "NightElf" },
          text = "A night elf! Yer people remember things from before the world was broken, I hear, an' I'd love tae know what ye'd make o' our carvin's." },
      },
      again = {
        { id = "h_again", text = "Ruins, please, for I'm sick tae the teeth o' talkin' about the post." },
      },
      choices = {
        { text = "What old things are in this valley?", next = "ruins" },
        { text = "What does Jern need you in town for?", next = "jern" },
        { text = "What's the League after, really?", next = "league" },
        { text = "My people remember the ancient world.", next = "xnelf", when = { race = "NightElf" } },
        { text = "What's the hardest part of running the post?", next = "tq_post" },
        { text = "Have you dug at Ironband's Excavation?", next = "tq_ironband" },
        { text = "What's the best find you've ever made yourself?", next = "w2_find" },
        { text = "Where would you dig, if Jern let you go?", next = "x6_where" },
        { text = "Mountaineer Uthan listens at your door, you know.", next = "x6_uthan" },
        { text = "Good luck with the post, Torren.", next = "END" },
      },
    },
    tq_post = {
      lines = {
        { id = "tq_post_1", text = "Readin' the letters people leave unsealed, an' tryin' no' tae. Half o' them are from miners who've lost their work tae the troggs, an' the other half are from wives tellin' them tae come home." },
      },
      choices = {
        { text = "That's a sad sort of post.", next = "tq_sad" },
        { text = "You read the letters?", next = "BACK", reply = "No' on purpose, but the wind does turn the pages." },
      },
    },
    tq_sad = {
      lines = {
        { id = "tq_sad_1", text = "Sad enough that I'd sooner be down a hole. At least a hole tells ye somethin' honest about the world, an' doesnae ask ye tae carry it tae Ironforge." },
      },
      choices = {
        { text = "I'd rather be in a hole too.", next = "BACK" },
        { text = "Let's speak of something else, Torren.", next = "BACK" },
      },
    },
    tq_ironband = {
      lines = {
        { id = "tq_ironband_1", text = "Once, before Jern sent me back tae the post, an' I've no' stopped thinkin' about it. Prospector Ironband's found somethin' old in the stone there, an' the Dark Irons want it as much as he does." },
      },
      choices = {
        { text = "What did he find?", next = "tq_find" },
        { text = "I'm a dwarf. The titans' work fascinates me.", next = "tq_find", when = { race = "Dwarf" } },
      },
    },
    tq_find = {
      lines = {
        { id = "tq_find_1", text = "Carvings that look like nothin' I've seen, deeper than any dwarven work. Ironband thinks the titans left them, an' if he's right, it's the biggest find in Khaz Modan since Uldaman." },
      },
      choices = {
        { text = "Then I'll visit Ironband.", next = "BACK", fx = { learn = { "explorers_league" } } },
        { text = "The titans in Loch Modan? Remarkable.", next = "BACK" },
      },
    },

    ruins = {
      lines = {
        { id = "ru_default", text = "Ironband's dig in the east, for one, an' the Valley o' Kings wi' its statues, an' the islands in the loch have broken catapults on them from the Second War. Under all o' that, there's fitted stone nobody can explain." },
      },
      choices = {
        { text = "Who do you think built it?", next = "ruins_who" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    ruins_who = {
      big = true,
      lines = {
        { id = "rw_default", text = "Dwarves, Ironforge says, an' they say it loud so nobody asks again. I say the stone's older than any dwarf clan has a name for, an' the League's job is tae find out, no' tae decide first." },
      },
      choices = {
        { text = "Follow the evidence, wherever it leads.", next = "BACK", reply = "Wherever it leads, aye, an' Ironforge can stamp its feet. Ye'd make a fine field hand.", fx = { align = { order = -1 }, affinity = 1 } },
        { text = "Ironforge's scholars know better than a field hand.", next = "BACK", reply = "Better? Ye've no' met them, then. They've never held a trowel in their lives, an' they argue about stones they've never touched.", fx = { align = { order = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK", fx = { learn = { "explorers_league" } } },
      },
    },

    jern = {
      lines = {
        { id = "jr_default", text = "Jern's got the ledgers an' I've got the legs, simple as that. He's a good dwarf, mind, an' he's no' wrong that the dig needs supplies more than it needs another dwarf wi' a trowel an' opinions." },
      },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },

    league = {
      lines = {
        { id = "lg_default", text = "The past o' the dwarven race, is the short answer, an' every scrap o' it we can find. The long answer takes a pint an' an evenin' at the Stoutlager, an' Hearthstove has heard it so often he hides when I start." },
      },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK", fx = { learn = { "explorers_league" } } } },
    },

    xnelf = {
      lines = {
        { id = "xn_default", text = "Then ye'd be a treasure tae the League! Next time ye're near the dig, look at the carvin' on the fitted wall an' tell me if it puts ye in mind o' anythin'. I'll no' hold ye tae an answer." },
      },
      choices = {
        { text = "I'll look, though I promise nothing.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Ruins, carvin's, old roads an' older stories are my trade, so ask away." } },
    explorers_league = { { id = "tp_league", text = "The League's the finest society in Ironforge, an' I'll fight anyone who says otherwise.", next = "league" } },
    _none = { { id = "tp_none", text = "No' my field, friend. Ask me about somethin' buried, an' I'll talk yer ears off." } },
  },
}

-- Bailor Stonehand: an old weaponsmith in Thelsamar who once taught Jordan Stilwell.
P:NPC {
  key = "lm_bailor", id = TODO_NPC("Bailor Stonehand"), name = "Bailor Stonehand",
  bible = "bibles/thelsamar_folk.md", role = "blacksmith", tier = "service",
  communities = { "thelsamar" }, temper = { "gruff", "proud" }, values = { "craft", "loyal" },
  notices = { "kit", "paladin" },

  impression = {
    first = "He judges people by their weapons and weapons by their balance.",
    third = "{name} met Bailor Stonehand, an old weaponsmith of Thelsamar who once trained Jordan Stilwell.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ye're back, an' that edge ye carry still looks good. I'll admit I'm a wee bit proud o' that." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Hand me the blade, an' save yer breath." },
    { id = "g_default", text = "Let me see yer weapon. No, dinnae tell me about it, just hand it over." },
    { id = "g_back", when = { metBefore = true }, text = "Back at my anvil, are ye? Still carryin' that edge? I've seen worse, but no' this week." },
  },

  notice = {
    { id = "n_human", cat = "kit", when = { race = "Human" },
      text = "A human in Thelsamar. The last one who stayed any time was my own apprentice, an' he turned out better than I'd any right tae expect." },
    { id = "n_kit", cat = "kit", when = { durability = { max = 0.25 } },
      text = "Ye've let yer gear go tae ruin, an' I'll no' pretend I didnae notice. Morhan'll mend it, for he's the one wi' the anvil lit these days." },
    { id = "n_paladin", cat = "paladin", when = { class = "PALADIN" },
      text = "Ye've a paladin's hammer on yer belt. I taught a human lad tae forge hammers once, an' he went off tae Ironforge an' made a name for himself." },
  },

  start = "hello",
  nodes = {
    x6_mine = {
      narr = "He holds out a hand, weighs your weapon on two fingers, and frowns at the balance point.",
      lines = {
        { id = "x6_mine_l0", text = "Fair work, an' carried well, but ye've let the edge go round at the tip, which means ye've been hackin' wi' it when ye should've been cuttin'. Take it tae Morhan an' tell him I said it wants a proper stone, no' a quick one." },
        { id = "x6_mine_l1", when = { class = { "MAGE", "WARLOCK", "PRIEST" } }, text = "A staff, an' I'm no' a woodworker, so I'll only say this: the iron shoe on the foot's loose, an' a staff that rattles when ye plant it gives ye away in the dark. Morhan can set a new rivet in it for a few coppers." },
        { id = "x6_mine_l2", when = { class = "ROGUE" }, text = "Light, sharp an' badly loved, for there's blood dried in the hilt wrap an' ye've no' changed it. A blade that slips in a wet hand is a blade that ends up in yer own leg, so wrap it fresh before ye go anywhere I'd no' want tae know about." },
      },
      choices = {
        { text = "You're right. I'll see Morhan today.", next = "x6_mine2", fx = { trait = { practical = 1 } } },
        { text = "It's served me well enough so far.", next = "x6_mine2", fx = { trait = { proud = 1 } } },
      },
    },
    x6_mine2 = {
      lines = {
        { id = "x6_mine2_l0", text = "So far's the whole trouble wi' weapons, {g:lad|lass}: they serve right up until the one day ye need them most. I've buried two good soldiers who said the same thing tae me, an' I'd rather no' make it three." },
      },
      choices = {
        { text = "Point taken, old smith. Ask you something else?", next = "BACK" },
      },
    },
    x6_finest = {
      lines = {
        { id = "x6_finest_l0", text = "A war axe for a Mountaineer sergeant, the year before the Horde came over the mountains, wi' a haft o' Dun Morogh ash an' a head I folded eleven times. He carried it through the whole war an' brought it back tae me every spring tae be ground, till he couldnae any more." },
      },
      choices = {
        { text = "What became of the axe?", next = "x6_finest2" },
        { text = "Eleven folds. That's patience.", next = "BACK", reply = "Patience an' a strong arm. I've neither tae spare these days." },
      },
    },
    x6_finest2 = {
      lines = {
        { id = "x6_finest2_l0", text = "It hangs in the barracks over the door, for his family gave it tae the garrison when he died. Every young Mountaineer touches it on the way out, an' none o' them know who made it, an' that's as it should be." },
      },
      choices = {
        { text = "Now I know, at least.", next = "BACK", fx = { affinity = 1 } },
        { text = "A smith's work outliving the smith. Something else?", next = "BACK" },
      },
    },
    w2_worst = {
      lines = {
        { id = "w2_worst_l0", text = "A sword made by a goblin in Booty Bay, sold tae a farmer from Westfall, carried all the way here by his son. It bent when I tapped it on the bench, an' the lad cried, for his father had paid a season's wheat for it." },
      },
      choices = {
        { text = "What did you do?", next = "w2_worst_lad" },
        { text = "The goblin should be made to pay.", next = "BACK" },
      },
    },
    w2_worst_lad = {
      lines = {
        { id = "w2_worst_lad_l0", text = "Gave him one o' mine, an' told him it was a trade for the scrap. Mine was worth ten o' the goblin's, an' he knew it, an' he's never once come back tae Thelsamar wi'out stoppin' tae say hello." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I'm Bailor Stonehand. I was weaponsmith in Thelsamar before Morhan had his beard, an' I've let him have the forge now my shoulders have gone. I still know a good blade when one walks past, an' I still say so." },
        { id = "h_warrior", when = { class = "WARRIOR" },
          text = "Warrior, let me guess: ye've hacked troggs wi' that edge an' never once stopped tae hone it. I can see the nicks from here." },
      },
      again = {
        { id = "h_again2", text = "I've nae forge tae mind, so ye may as well keep me company." },
        { id = "h_again3", text = "Louder, mind, for forty years o' hammerin' has done my ears nae good." },
        { id = "h_again", text = "I've all day, which is the only good thing about bein' old." },
      },
      choices = {
        { text = "You trained an apprentice once?", next = "jordan" },
        { text = "What makes a good weapon?", next = "craft" },
        { text = "What made you give up the forge?", next = "retire" },
        { text = "I'm training at the anvil myself.", next = "xsmith", when = { profession = { name = "Blacksmithing", min = 1 } } },
        { text = "You still keep an eye on Thelsamar's steel.", next = "town" },
        { text = "I've met Jordan Stilwell in Ironforge.", next = "metjordan", when = { any = { { class = "PALADIN" }, { profession = "Blacksmithing" } } } },
        { text = "What's the worst weapon you've ever been handed?", next = "w2_worst" },
        { text = "What do you make of my weapon, then?", next = "x6_mine" },
        { text = "What's the finest blade you ever made?", next = "x6_finest" },
        { text = "Good day, Bailor.", next = "END" },
      },
    },

    jordan = {
      lines = {
        { id = "jd_default", text = "Jordan Stilwell, a human lad who came down from the north wi' more grief than sense, still mournin' a hammer he'd lost. I taught him tae work iron, an' now he's a smith in Ironforge wi' paladins at his door, an' I'm proud o' him, though I'll deny it." },
      },
      choices = {
        { text = "What hammer had he lost?", next = "jordan_hammer" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    jordan_hammer = {
      lines = {
        { id = "jh_default", text = "His father's, or the memory o' it. The real thing was left behind when his family fled the north, an' he never talked about it much, but he struck every hammer he made as if he were tryin' tae make that one again." },
      },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },

    craft = {
      big = true,
      lines = {
        { id = "cr_default", text = "Balance first, then the temper o' the steel, an' only then the edge. Most folk buy for the edge an' the shine, an' then wonder why their arm aches after ten swings." },
      },
      choices = {
        { text = "A plain weapon, well made, beats any fancy one.", next = "BACK", reply = "Spoken like a fighter. Ye've the sense tae see it. Most folk walk out o' here wi' shiny steel that bends on the first trogg skull.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "A weapon is only as good as the one swinging it.", next = "BACK", reply = "True enough, an' I'll no' argue. But a good arm deserves a good blade, an' a bad blade can ruin a good arm.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    retire = {
      lines = {
        { id = "rt_default", text = "Forty years at the anvil does for a dwarf's shoulders what the troggs never could. Morhan's a good smith an' a better talker, an' between the two o' us we keep Thelsamar armed." },
      },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },

    xsmith = {
      lines = {
        { id = "xs_default", text = "Are ye now? Then here's the only lesson worth payin' for: listen tae the steel when ye quench it. If it screams, ye've rushed it, an' no amount o' grindin' will fix what ye've done." },
      },
      choices = {
        { text = "I'll listen to it, Bailor.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    town = {
      lines = { { id = "tn_default", text = "Somebody must. Morhan Coppertongue does the forge work now, Vrok Blunderblast sells the guns, an' the mountaineers carry what the pair o' them make. I sit by the door an' tell them all what's wrong wi' it." } },
      choices = {
        { text = "And do they thank you for it?", next = "town_thanks" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    town_thanks = {
      lines = { { id = "tt_default", text = "Morhan does, in his way, by doin' the next one better an' no' mentionin' it. Vrok tells me a rifle needs nae balance, which shows ye what gunsmiths know about weapons." } },
      choices = {
        { text = "What do the mountaineers carry?", next = "town_mount" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    town_mount = {
      lines = { { id = "tm_default", text = "A rifle for the troggs at a distance an' an axe for the ones that get close, an' they get close more often than Captain Rugelfuss would like. I'd have every one o' them carry a second blade, but nobody asks an old smith." } },
      choices = { { text = "It sounds like good advice to me.", next = "BACK", fx = { affinity = 1 } }, { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    metjordan = {
      lines = { { id = "mj_default", text = "Have ye? Then tell me, does he still stand wi' his weight on his left foot when he strikes? I told him a hundred times it'd ruin his hip, an' he'd nod an' go on doin' it." } },
      choices = {
        { text = "He looked well, and busy.", next = "BACK", reply = "Busy's good. A smith wi' time on his hands starts thinkin', an' that lad thought too much already.", fx = { affinity = 1 } },
        { text = "You should write to him.", next = "BACK", reply = "Hmph. He kens where I am. But maybe I'll send a hammer-head wi' the next cart an' let it speak for me.", fx = { trait = { kind = 1 } } },
      },
    },
  },

  topics = {
    morhan = { { id = "tp_morhan", text = "Morhan Coppertongue has the forge now, an' he's worthy o' it. He talks tae his customers more than I ever did, an' they seem tae like it." } },
    troggs = { { id = "tp_troggs", text = "Thick skulls, the lot o' them. A cheap edge turns on a trogg, so buy the good steel or dinnae bother." } },
    knows = { { id = "tp_knows", text = "Steel an' the folk who swing it, that's me. Ask about either." } },
    background = { { id = "tp_bg", text = "I've had forty years at the forge in Thelsamar, an' a few before that in Ironforge." } },
    _none = { { id = "tp_none", text = "That's no' about steel, so I've no opinion worth hearin'." } },
  },
}
