-- Ironforge folk the first passes missed (Bruuk to Garel): Bruuk's Corner in the Military Ward, two gnome trade
-- suppliers, the wandering courier, the Hall of Arms' old hand, the Vault's administrator, Bink's brother,
-- Craghelm's and Steelfury's, the Hidden Circle's man, the leatherworking trainer and a collector in the Cavern.
-- Voice: bibles/missed_a.md
local P = RPGDialogueAPI:Pack("rpgd.ironforge")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Courier Hammerfall: wanders Ironforge with calls to arms for seasoned adventurers.
P:NPC {
  key = "if_hammerfall", id = TODO_NPC("Courier Hammerfall"), name = "Courier Hammerfall", gender = "male",
  bible = "bibles/missed_a.md", role = "courier", tier = "quest",
  communities = { "ironforge" }, temper = { "brisk", "earnest" }, values = { "dutiful" },
  notices = { "level", "class" },
  impression = {
    first = "Courier Hammerfall walks the ring of Ironforge with a satchel of sealed letters and never quite stands still. He sizes up every passer-by to see whether they look fit for the work he carries.",
    third = "{name} met Courier Hammerfall, who carries calls to arms around Ironforge.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "There's a good soul! Walk wi' me, {class}, for I've letters that need someone o' yer quality, an' I'm right glad tae see ye." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ye again. I've letters for seasoned folk, an' I'm no' sure ye've seasoned much since last time. Walk if ye must." },
    { id = "g_default", text = "Walk with me if ye'd talk, {class}, for I've the whole city to cover before the bells. I carry word from the Alliance's far posts, and all of it is urgent." },
    { id = "g_back", when = { metBefore = true }, text = "Ye again! Good, for the letters have nae got any lighter since we spoke." },
  },
  notice = {
    { id = "n_green", cat = "level", when = { maxLevel = 39 },
      text = "I'll be honest with ye, {g:lad|lass}: what I carry is for hardened hands, and ye've a few campaigns to go yet. Come and find me when Dun Morogh's troggs have stopped troublin' ye." },
    { id = "n_vet", cat = "level", when = { minLevel = 50 },
      text = "Now ye're the sort I've been walkin' my boots thin to find. Ye've seen real fightin', and I've letters here that want exactly that." },
  },
  start = "hello",
  nodes = {
    w2_read = {
      lines = {
        { id = "w2_read_l0", text = "Never. A courier who reads is a courier who talks, an' a courier who talks is soon a courier wi'out a satchel. But I can tell what's in them by the faces o' the ones who open them." },
      },
      choices = {
        { text = "And what do the faces say?", next = "w2_read_faces" },
        { text = "A sealed letter is a sacred trust.", next = "BACK", reply = "It is, an' I've kept every one o' them sealed for twelve years.", fx = { align = { honor = 1 } } },
        { text = "One peek wouldn't hurt anyone.", next = "BACK", reply = "One peek, an' I'd never stop peekin'. I know myself well enough for that.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    w2_read_faces = {
      lines = {
        { id = "w2_read_faces_l0", text = "They say the war's no' going the way the songs say. Too many faces go grey at the second line. But now an' then someone laughs, or weeps for joy, an' that keeps my feet movin'." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hf_paladin = {
      lines = { { id = "hfp_default", text = "Then the Light needs ye in the Plaguelands more than anywhere, for the dead walk there by the thousand. Commander Ashlam Valorfist at Chillwind would be glad of a {g:brother|sister} of the Light who doesnae flinch at a ghoul." } },
      choices = { { text = "I won't flinch. Something else.", next = "BACK" } },
    },
    hf_dwarf = {
      lines = { { id = "hfd_default", text = "Ha! A Bronzebeard askin' for the Wildhammer, and there's many in this city who'd frown at that. Still, Aerie Peak's always short of hands against the Witherbark trolls, and Falstad's folk respect a dwarf who'll climb." } },
      choices = { { text = "Then I'll climb. Something else.", next = "BACK" } },
    },
    hello = {
      hub = true,
      lines = {
        { id = "h_default", text = "Courier Hammerfall, in the King's service. The Alliance is stretched thin from the Plaguelands to Kalimdor, and my task is to find folk in Ironforge who'll go where the regiments cannae." },
      },
      again = {
        { id = "h_again", text = "Keep pace, now, an' tell me what more ye'd hear." },
        { id = "h_again2", text = "Aye, ask, but I'll nae stop walkin'." },
      },
      choices = {
        { text = "Do you ever carry bad news?", next = "ch_bad" },
        { text = "What word from the Plaguelands?", next = "plague" },
        { text = "What's happening in Kalimdor?", next = "kalimdor" },
        { text = "It sounds as though the Alliance is losing.", next = "losing" },
        { text = "Do you never rest?", next = "rest" },
        { text = "A paladin goes where the Light is needed.", next = "hf_paladin", when = { class = "PALADIN" } },
        { text = "Send me to the Hinterlands, among the Wildhammer.", next = "hf_dwarf", when = { race = "Dwarf" } },
        { text = "Do you ever read the letters you carry?", next = "w2_read" },
        { text = "I'll let you get on.", next = "END" },
      },
    },
    ch_bad = {
      lines = {
        { id = "chb_default", narr = "He slows his stride for the first time, and his hand rests on the satchel at his hip.", text = "Every week. Black-sealed letters from Theramore, from the Hinterlands, from Lakeshire. I know 'em by the seal before I ever reach the door. An' I knock anyway, an' I hand it over, an' I stay until they've read it." },
      },
      choices = {
        { text = "What keeps you at this work?", next = "ch_ba_stay" },
        { text = "Does it ever get easier?", next = "ch_ba_easier" },
        { text = "Hand it over and say it plain. Folk deserve the truth.", next = "ch_ba_plain", fx = { align = { honor = 1 } } },
        { text = "Soften it if you can. Grief needs gentleness.", next = "ch_ba_soft", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ch_ba_stay = {
      lines = {
        { id = "chbs_default", text = "My own da's letter came from Grim Batol, an' the courier left it on the step an' walked on. A letter cannae hold anybody's hand. I swore I'd never be that courier." },
      },
      choices = {
        { text = "That's a good oath.", next = "BACK", reply = "Aye. The hardest one I keep, an' the one I'm proudest of.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ch_ba_easier = {
      lines = {
        { id = "chbe_default", text = "No. It gets familiar, which is different. I know where to stand, an' when to say nothin', an' how long to wait before I offer a drink. It never gets easier. I hope it never does." },
      },
      choices = {
        { text = "That's wise.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ch_ba_plain = {
      lines = {
        { id = "chbp_default", narr = "He nods heavily.", text = "Aye. Dwarves dinnae want sugar on a stone. Hand it over, look 'em in the eye, an' let 'em weep or rage as they need. That's respect." },
      },
      choices = {
        { text = "Well said.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    ch_ba_soft = {
      lines = {
        { id = "chbso_default", text = "Ye're kind, an' I've tried it. But a soft word before a black seal only makes 'em hope for a moment, an' then the seal breaks the hope as well as the heart. Better one blow than two." },
      },
      choices = {
        { text = "I hadn't thought of that.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    plague = {
      lines = { { id = "p_default", text = "Bad word, and old. The Scourge still holds what was Lordaeron, and the Alliance keeps a camp at Chillwind, on the southern edge of the Western Plaguelands, under Commander Ashlam Valorfist.", fx = { learn = { "plaguelands" } } } },
      choices = {
        { text = "What does the commander need?", next = "valorfist" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    valorfist = {
      lines = {
        { id = "v_default", text = "Fighters who can stand against the dead without breakin'. He's a paladin, and he means to push into Andorhal itself, so he's nae use for anyone who'll turn and run at the first ghoul." },
        { id = "v_pala", when = { class = "PALADIN" }, text = "Yer own kind, most of all. He's a paladin himself and means to push into Andorhal, and a knight of the Light is worth ten ordinary blades against the dead." },
      },
      choices = {
        { text = "How does one reach Chillwind?", next = "chillwind" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    chillwind = {
      lines = { { id = "c_default", text = "North from Southshore, through the Alterac foothills, and across the river where the trees start to look sick. Ye'll know ye've arrived when the air tastes of ash, and I'd nae drink the water." } },
      choices = { { text = "I'll remember the water. Something else.", next = "BACK" } },
    },
    kalimdor = {
      lines = { { id = "k_default", text = "Two things. The night elves hold a stronghold called Feathermoon on an isle off Feralas and want help there, and the druids of the Cenarion Circle are askin' for hands at a place called Moonglade." } },
      choices = {
        { text = "Who commands at Feathermoon?", next = "feathermoon" },
        { text = "What do the druids want?", next = "druids" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    feathermoon = {
      lines = {
        { id = "f_default", text = "Shandris Feathermoon, General of the Sentinels, and by every account a harder soldier than any we've got. I've never met an elf, mind, but I'd nae want to be the one who kept her waitin'." },
        { id = "f_elf", when = { race = "NightElf" }, text = "Shandris Feathermoon, as ye'd know better than I, General of yer Sentinels. Yer folk write a fine hand and a short letter, and hers said only that she needs blades and soon." },
      },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    druids = {
      lines = { { id = "d_default", text = "They dinnae say much in the letter, only that the land's ailin' and they'll take help from any race that offers it. The one to see is Mathrengyl Bearwalker in Darnassus, and I'm told he'll explain what I cannae." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    losing = {
      big = true,
      lines = { { id = "l_default", text = "Nae losin', but nae winnin' either, and that's a dangerous place to sit. Every post I carry word from is holdin' by its fingernails, and Ironforge is warm and far away from all of them." } },
      choices = {
        { text = "Then every post deserves an answer.", next = "BACK", reply = "Every post, aye. I start each mornin' with that oath, and it sounds better from another mouth. Light speed ye, wherever ye choose to go.", fx = { align = { light = 1 }, affinity = 1 } },
        { text = "Let the far posts fend for themselves.", next = "BACK", reply = "They are fendin' for themselves, and that's the trouble. I'll keep walkin', and I'll find someone with more heart.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    rest = {
      lines = { { id = "r_default", text = "When the satchel's empty, and it's never been empty yet. I take a pint at Bruuk's Corner when the round's done, and I'm asleep before the foam settles." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "Mountaineerin' was my trade till the King's office found I'd good legs and a loud voice. I've walked this ring more times than I can count." } },
    plaguelands = { { id = "tp_pl", text = "The Alliance holds Chillwind Camp, at the southern edge of the Western Plaguelands, and little else up there." } },
    _none = { { id = "tp_none", text = "That's nae in my satchel, {class}. I only know what's written in the letters." } },
  },
}

-- Demnul Farmountain: a dwarf in the Hall of Arms, Military Ward.
P:NPC {
  key = "if_demnul", id = TODO_NPC("Demnul Farmountain"), name = "Demnul Farmountain", gender = "male",
  bible = "bibles/missed_a.md", role = "soldier", tier = "service",
  communities = { "ironforge" }, temper = { "steady", "wry" }, values = { "dutiful", "proud" },
  notices = { "class" },
  impression = {
    first = "Demnul Farmountain stands in the Hall of Arms with his thumbs in his belt, watching the recruits drill as if each mistake cost him personally. He says little, and the recruits straighten up when he looks their way.",
    third = "{name} met Demnul Farmountain in the Hall of Arms of Ironforge.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, back again, {class}! The recruits still talk about the last time ye passed through, and it does them good." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back in the Hall, are ye? Stand where ye like, but dinnae expect me to make room for ye." },
    { id = "g_default", text = "Well met, {class}. If ye've come to train, the masters are further in, and if ye've come to watch, stand here by me and keep out of the swing of things." },
    { id = "g_back", when = { metBefore = true }, text = "Back in the Hall, are ye? The recruits are a wee bit better than last time, though I'd nae tell them so." },
  },
  notice = {
    { id = "n_warrior", cat = "class", when = { class = "WARRIOR" },
      text = "Ye hold yerself like someone who's been hit and learned from it. That's worth more than a year of drill, and I wish I could teach it to this lot without the hittin'." },
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "A hunter, is it? Daera Brightspear has the marksmen over yonder, and she'll nae thank me for keepin' ye talkin'." },
  },
  start = "hello",
  nodes = {
    q4_wet = {
      lines = {
        { id = "q4_wet_l", text = "Bad, an' gettin' worse, by the letters the old lads send me. The Dark Irons still hold Dun Modr an' the Dragonmaw have come out o' Grim Batol bolder than I ever saw them, so Menethil's cut off by road more weeks than it's open." },
      },
      choices = {
        { text = "Do you wish you were still out there?", next = "q4_wet2" },
        { text = "The Wetlands sound like a lost cause.", next = "BACK", reply = "It's no' lost, mind, it's only slow. A swamp war's won by whoever's still standin' in the mud the longest, an' that's always been us." },
        { text = "Grim news. Let me ask about something else.", next = "BACK" },
      },
    },
    q4_wet2 = {
      lines = {
        { id = "q4_wet2_l", text = "Every mornin', an' then my knee reminds me. It's no' lost, mind, it's only slow, an' a swamp war's won by whoever's still standin' in the mud the longest, which has always been us. These recruits'll be the ones standin' in it next." },
      },
      choices = {
        { text = "Then they're lucky to have you teaching them.", next = "BACK", reply = "Lucky's a strong word. Better off, maybe." },
        { text = "I may end up in that mud myself.", next = "BACK", reply = "Then keep yer feet dry an' yer back tae a tree, an' ye'll come home." },
      },
    },
    q4_stance = {
      lines = {
        { id = "q4_stance_l", text = "Stand there, then, as if somethin' ugly's comin' through that door. Hm. Yer weight's on yer heels, like every young one, an' if a trogg hits ye like that, ye'll be sittin' down before ye know ye've been struck." },
        { id = "q4_stance_w", when = { class = { "WARRIOR", "PALADIN" } }, text = "Stand there as if somethin' ugly's comin' through that door. Hm, ye've had trainin', I can see, an' yer shield side's good, but ye drop yer guard when ye breathe out, an' a clever foe will learn that by the third swing." },
      },
      choices = {
        { text = "How do I fix it?", next = "q4_stance2" },
        { text = "I've done well enough so far.", next = "BACK", reply = "So far, aye, but the trogg that puts ye on yer back only needs the once. Stand in the Hall an hour a day an' let a recruit shove ye till ye stop movin'." },
      },
    },
    q4_stance2 = {
      lines = {
        { id = "q4_stance2_l", text = "Stand in the Hall an hour a day, feet planted, an' let a recruit shove ye till ye stop movin'. It's dull, an' that's the point, for a body that's bored o' standin' still is a body that's learned how." },
      },
      choices = {
        { text = "I'll practise. Thank you, Demnul.", next = "BACK", reply = "Dinnae thank me. Come back an' let me shove ye.", fx = { affinity = 1 } },
        { text = "I'd rather learn by fighting.", next = "BACK", reply = "Plenty do, an' some o' them live long enough tae come back an' stand still." },
      },
    },
    w2_best = {
      lines = {
        { id = "w2_best_l0", text = "The wee lass at the far dummy, who strikes slower than the rest but never once in the wrong place. The fast ones get noticed first. The careful ones are still alive ten years later." },
      },
      choices = {
        { text = "Have you told her?", next = "w2_best_told" },
        { text = "Speed wins fights.", next = "BACK" },
      },
    },
    w2_best_told = {
      lines = {
        { id = "w2_best_told_l0", text = "Nae, an' I'll no'. If she thought she was good, she'd start tryin' tae be fast. I'll tell her when she comes back from her first season, if she comes back, an' I think she will." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Demnul Farmountain. I've spent a good many years in this Hall, and these days I mostly watch the young ones drill and remember when my own knees bent that easily." },
      },
      again = {
        { id = "h_again", text = "Out wi' it. That recruit by the dummy's about tae drop his axe, an' I'll want tae see it." },
        { id = "h_again2", text = "I can watch and listen both, and that lad's stance is wrong again." },
      },
      choices = {
        { text = "A fair fight in the Hall teaches more than a dirty win.", next = "BACK", reply = "The masters would tell ye the same, though they'd shout it louder.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Win however you can. The enemy won't fight fair either.", next = "BACK", reply = "The enemy won't, nae, but the Hall of Arms isnae the enemy, and ye'd do well to remember it.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "How do the recruits look to you?", next = "recruits" },
        { text = "Who are the masters here?", next = "masters" },
        { text = "This hall has a proud feel to it.", next = "hall" },
        { text = "Did you serve in the field yourself?", next = "xd_field" },
        { text = "I'm a warrior. Any advice from the old guard?", next = "xd_warr", when = { class = "WARRIOR" } },
        { text = "Which recruit here do you think will go furthest?", next = "w2_best" },
        { text = "What's the word from the Wetlands now?", next = "q4_wet" },
        { text = "Watch me, then. What's wrong with my stance?", next = "q4_stance" },
        { text = "I'll leave you to your watching.", next = "END" },
      },
    },
    recruits = {
      lines = { { id = "r_default", text = "Keen, strong, and green as spring moss. They can all swing an axe, and what they cannae do yet is stand still in a line while somethin' terrible runs at them, which is the whole of soldierin'." } },
      choices = {
        { text = "How do you teach standing still?", next = "still" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    still = {
      lines = { { id = "s_default", text = "Ye cannae, truth be told. Ye put a steady old hand on either side of each young one and hope it soaks in, and with the troggs risin' the way they are, the lessons are comin' sooner than I'd like." } },
      choices = { { text = "They'll have good examples. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    masters = {
      lines = { { id = "m_default", text = "Kelstrum Stonebreaker for the warriors, and he's as hard as his name, with the gnome Bilban beside him talkin' in measurements. Daera Brightspear has the hunters, and Muren Stormpike tests any young warrior who thinks he's ready for more." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    hall = {
      lines = { { id = "h2_default", text = "It should have. Every regiment that marched out of Ironforge in either war against the orcs mustered on this floor first, and some of the banners overhead came home with fewer dwarves than carried them out." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    xd_field = {
      lines = {
        { id = "xdf_default", text = "Thirty years, most of them in the Wetlands holdin' the road to Dun Modr. Ye learn a great deal about patience in a swamp, and nothin' good about yer boots." },
      },
      choices = {
        { text = "What brought you back to the Hall?", next = "xd_field2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xd_field2 = {
      lines = {
        { id = "xdf2_default", text = "A Dragonmaw spear through the knee, near Grim Batol. It healed crooked, so they gave me a stool in the Hall of Arms and told me to make soldiers instead of bein' one. I've made a few good ones." },
      },
      choices = {
        { text = "What makes a good soldier, to your mind?", next = "xd_good" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xd_good = {
      lines = {
        { id = "xdg_default", text = "There's two schools of it in this Hall. One says a soldier does as he's told and nae more. The other says a soldier thinks, and sometimes that means thinkin' past his orders. I've buried dwarves from both schools." },
      },
      choices = {
        { text = "Discipline wins wars. A soldier follows orders.", next = "BACK", reply = "That's the Hall's teachin', true, and it's kept the line many a time.", fx = { align = { order = 1 } } },
        { text = "A soldier who can't think dies with his orders.", next = "BACK", reply = "Hmph. I've seen that too, more than I'd like. Ye may have the right of it.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xd_warr = {
      lines = {
        { id = "xdw_default", text = "Learn to fight tired. Any fool can swing well for a minute, but a battle runs for hours, and the dwarf still swingin' clean at the end is the one who goes home. Drill till yer arms quit, then drill once more." },
      },
      choices = {
        { text = "I'll remember it. Something else.", next = "BACK" },
      },
    },
  },
  topics = {
    hall_of_arms = { { id = "tp_hall", text = "The Hall has turned out soldiers since before the Second War. I'm proud to sit in it, even on a stool." } },
    grim_batol = { { id = "tp_batol", text = "Dragonmaw country, and worse than that underneath. Stay well clear unless ye've an army behind ye." } },
    background = { { id = "tp_bg", text = "A soldier of Ironforge, same as my father. There's nae more to tell, and I like it that way." } },
    _none = { { id = "tp_none", text = "I couldnae say, {class}. I know the Hall of Arms and what goes on in it, and little beyond the doors." } },
  },
}

-- Dinita Stonemantle: Vault Administrator, Vault of Ironforge; pays out on the Explorers' League's notes.
P:NPC {
  key = "if_dinita", id = TODO_NPC("Dinita Stonemantle"), name = "Dinita Stonemantle", gender = "female",
  bible = "bibles/missed_a.md", role = "administrator", tier = "quest",
  communities = { "ironforge" }, temper = { "exact", "stern" }, values = { "careful", "dutiful" },
  notices = { "status" },
  impression = {
    first = "Dinita Stonemantle administers the Vault of Ironforge from behind a ledger the size of a paving slab. Three bankers answer to her, and all three sit a little straighter when she walks past.",
    third = "{name} met Dinita Stonemantle, the Vault Administrator of Ironforge.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, ye're back. Yer accounts are as tidy as I've seen, {class}, an' I'll see ye myself, for ye've earned a proper hearin'." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ye again. The bankers will see tae ye, an' if ye've a complaint, I'll hear it, but I'll be checkin' yer note twice." },
    { id = "g_default", text = "The bankers will see to yer box, {class}. If ye've come to me, ye'll have a note, a seal or a complaint, so let's hear which." },
    { id = "g_back", when = { metBefore = true }, text = "Ye again. I trust everythin' was in order last time, for it always is." },
  },
  notice = {
    { id = "n_discs", cat = "status", when = { questActive = TODO_QUEST("The Platinum Discs") },
      text = "That's the High Explorer's seal ye're holdin', unless my eyes are failin'. Hand it over and let me read what the League has promised ye out of my Vault." },
  },
  start = "hello",
  nodes = {
    q4_lend = {
      lines = {
        { id = "q4_lend_l", text = "Never. The Vault keeps, it doesnae lend, an' that's why the old clans trust it with their grandfathers' hammers. If ye want a loan, take the boat tae Booty Bay an' ask the goblins, an' read every line o' what they give ye tae sign." },
      },
      choices = {
        { text = "The goblins would lend to anyone, I suppose.", next = "q4_lend2" },
        { text = "You'd earn more by lending, surely?", next = "q4_lend2" },
        { text = "No loans, then. Another question, briefly.", next = "BACK" },
      },
    },
    q4_lend2 = {
      lines = {
        { id = "q4_lend2_l", text = "Anyone, at a price that would make a Dark Iron blush. A bank that lends has tae guess who'll pay it back, an' a bank that guesses is a bank that's wrong now an' then, an' I'll no' have this Vault wrong by so much as two coppers." },
      },
      choices = {
        { text = "Keeping, not lending. That's sound.", next = "BACK", reply = "It's the only sound there is in this hall, apart from the counting." },
        { text = "Sounds like you'd rather be safe than rich.", next = "BACK", reply = "Safe is rich, in the long run. Ask any goblin who's been robbed." },
      },
    },
    q4_strange = {
      lines = {
        { id = "q4_strange_l", text = "I'm no' supposed tae say, an' I'll no' name names. But there's a box in the third row that holds nothin' but a single braid of beard, tied wi' a gold ring, an' it's been paid for every season for ninety years." },
      },
      choices = {
        { text = "Whose beard, do you think?", next = "q4_strange2" },
        { text = "That's oddly touching.", next = "BACK", reply = "Touchin', aye, an' I've never looked at the name on the ledger line. Whoever pays for that box hasnae given up yet, an' that's their business." },
      },
    },
    q4_strange2 = {
      lines = {
        { id = "q4_strange2_l", text = "I've never looked at the name on the ledger line, an' I'll no' start now. A dwarf cuts a braid for somebody he means tae come back to, an' whoever pays for that box hasnae given up yet, which is their business an' no' mine." },
      },
      choices = {
        { text = "You're kinder than your ledger suggests.", next = "BACK", reply = "Dinnae spread it about. The bankers would get ideas." },
        { text = "I'd want to know.", next = "BACK", reply = "Then it's as well ye're no' a Vault Administrator." },
      },
    },
    w2_rob = {
      lines = {
        { id = "w2_rob_l0", text = "Three times in my years, an' none got further than the second door. The last was a gnome who tunnelled up from Tinker Town an' came through the floor of an empty box. He'd measured wrong by one row." },
      },
      choices = {
        { text = "What happened to him?", next = "w2_rob_gnome" },
        { text = "Your vault must be well built.", next = "BACK" },
      },
    },
    w2_rob_gnome = {
      lines = {
        { id = "w2_rob_gnome_l0", text = "He's in the Stockade in Stormwind, an' he writes to me now an' then to ask which row he should have aimed for. I write back every time, very politely, an' I never tell him." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Dinita Stonemantle, Vault Administrator. The counters are my kin's work, and mine is everythin' behind them: the deep boxes, the League's holdings, and the ledger that says where each coin sleeps." },
      },
      again = {
        { id = "h_again", text = "Is there more? I've a column to close." },
        { id = "h_again2", text = "Briefly, please. Every minute I'm talkin', a ledger is waitin'." },
      },
      choices = {
        { text = "The High Explorer sent me with a note.", next = "note", when = { questActive = TODO_QUEST("The Platinum Discs") } },
        { text = "What does a Vault Administrator do?", next = "admin" },
        { text = "The Explorers' League banks with you?", next = "league" },
        { text = "Bailey says you find fault with him daily.", next = "bailey" },
        { text = "What keeps you up at night?", next = "ysleep" },
        { text = "Who holds the deepest boxes?", next = "ydeep" },
        { text = "Does the Vault serve gnomes as well?", next = "BACK", when = { race = "Gnome" }, reply = "Gnome, dwarf or human, an' it opened their boxes free the season Gnomeregan fell. I signed that order myself, and I'd sign it again." },
        { text = "Has anyone ever tried to rob the Vault?", next = "w2_rob" },
        { text = "Does the Vault ever lend money?", next = "q4_lend" },
        { text = "What's the strangest thing anyone keeps in a box?", next = "q4_strange" },
        { text = "I'll trouble the bankers instead.", next = "END" },
      },
    },
    note = {
      lines = { { id = "n_default", text = "So he did, and in his own hand, which means ye brought him somethin' out of Uldaman that set his beard on end. The League's credit is good here, so ye'll have what the note says and nae a copper more." } },
      choices = { { text = "That's all I ask. Something else.", next = "BACK" } },
    },
    admin = {
      lines = { { id = "a_default", text = "I count what the counters have counted, and then I count the Vault itself. Every box has a line in my ledger and every line is checked each season, so if a single silver ring went missin', I'd know before its owner did." } },
      choices = {
        { text = "Has the ledger ever been wrong?", next = "wrong" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    wrong = {
      lines = { { id = "w_default", text = "Once, in my grandmother's day, by two coppers. She kept the Vault shut for three days till she found them under a counter, and the family has never been allowed to forget it." } },
      choices = {
        { text = "Three days, for two coppers?", next = "coppers" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    coppers = {
      lines = { { id = "c_default", text = "Aye, and rightly. A bank that shrugs at two coppers will shrug at two hundred gold in time, and folk trust this Vault with their grandfathers' hammers because we've never once shrugged." } },
      choices = { { text = "I see why they trust you. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    league = {
      lines = { { id = "l_default", text = "The League keeps funds here against its expeditions, and High Explorer Magellas draws on them when a dig turns up somethin' worth payin' for. He's free with his notes when he's excited, and it's my task to see the sums still balance after." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    bailey = {
      lines = { { id = "b_default", text = "Bailey's sums are perfect and his jokes are dreadful, and I only correct the second. Barnum would never dream of jestin' with a customer, and Soleil has the sense to laugh at neither of them." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
  
    ysleep = {
      lines = {
        { id = "ydinita_ysleep_d", text = "A key I cannae account for. My mother's ledger lists nine master keys, and I hold eight. The ninth went down to the deep boxes with her uncle forty years ago, and neither came back up." },
      },
      choices = {
        { text = "You think someone has it?", next = "ykey" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ykey = {
      lines = {
        { id = "ydinita_ykey_d", text = "A key that isnae in my hand is a key in someone else's, and that's reason enough to change every lock. Changin' them means openin' every box, though, and some of those boxes have nae been opened in three hundred years." },
      },
      choices = {
        { text = "Change the locks. Every box, however old.", next = "BACK", reply = "Aye. It'll take a year and cost a fortune, and it's the only honest answer.", fx = { align = { order = 1 } } },
        { text = "Let sleeping boxes lie. Don't open what isn't yours.", next = "BACK", reply = "Ye sound like my bankers. I'll weigh it, though I doubt I'll sleep any better.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    ydeep = {
      lines = {
        { id = "ydinita_ydeep_d", text = "The old clans, mostly, Anvilmars and Bronzebeards and a few families whose names are on nae door in the city any longer. The King's box is down there too, and I'll say nae more than Bailey already has." },
        { id = "ydinita_ydeep_v0", when = { race = "Dwarf" }, text = "The old clans, {g:lad|lass}, same as ye'd guess. Yer own family's box may well be down there, if they ever had coin worth keepin', and I'd look it up for ye with the proper seal." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },
  topics = {
    vault = { { id = "ydinita_tp_vault", text = "The Vault sits below the Commons, cut deep enough that the Great Forge cannae warm it. I keep a shawl at my desk for it." } },
    explorers = { { id = "ydinita_tp_explorers", text = "The League pays its debts, eventually, and Magellas signs every note with a flourish I have to squint at." } },

    background = { { id = "tp_bg", text = "The Vault's ledger has passed from one Stonemantle to the next for generations. It came to me, and it'll leave my hands as clean as I found it." } },
    _none = { { id = "tp_none", text = "If it's nae written in my ledger, I've nae opinion on it. Good day to ye." } },
  },
}

-- Dolkin Craghelm: mail armor merchant at Craghelm's Plate and Chain, Military Ward.
P:NPC {
  key = "if_dolkin", id = TODO_NPC("Dolkin Craghelm"), name = "Dolkin Craghelm", gender = "male",
  bible = "bibles/missed_a.md", role = "vendor", tier = "service",
  communities = { "ironforge" }, temper = { "patient", "dry" }, values = { "practical", "thorough" },
  notices = { "class", "kit" },
  impression = {
    first = "Dolkin Craghelm runs a length of chain through his fingers while he talks, feeling for a bad link out of pure habit. He is the quieter of the two Craghelms and by his own account the cleverer.",
    third = "{name} met Dolkin Craghelm, who sells mail at Craghelm's Plate and Chain in Ironforge.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "There's my favourite {class}! Let me see the old shirt, for ye always bring it back with the best stories in its links." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "I'll sell ye chain, for it's my trade. But ye'll pay before I fetch it, and that's that." },
    { id = "g_default", text = "Craghelm's Plate and Chain, {class}. I'm the chain, and Olthran yonder is the plate, so tell me how far ye mean to walk in it and I'll tell ye which of us ye want." },
    { id = "g_back", when = { metBefore = true }, text = "Back again? Let me see the old shirt, for I can tell a great deal from where the links have gone." },
  },
  notice = {
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "Ye're a hunter, and one who's been at it a while. Yer kind does best in mail once ye've the strength for it, for ye can still climb, crouch and run in it." },
    { id = "n_worn", cat = "kit", when = { durability = { max = 0.3 } },
      text = "Yer gear's in a sorry state, friend, and I can hear it rattlin' from here. Have a smith look at it before ye go back out through the gates." },
  },
  start = "hello",
  nodes = {
    q4_wire = {
      lines = {
        { id = "q4_wire_l", text = "From wire, an' the wire from a bar, drawn through a plate o' hard steel wi' holes in it, each one smaller than the last. I wind it round a rod an' cut it into rings, an' I can tell ye that drawin' wire is the dullest job in the Military Ward, which is why I do it myself." },
      },
      choices = {
        { text = "You do the dullest job yourself?", next = "q4_wire2" },
        { text = "Olthran never helps?", next = "q4_wire2" },
        { text = "Wire, then rings, then shirts. Something else.", next = "BACK" },
      },
    },
    q4_wire2 = {
      lines = {
        { id = "q4_wire2_l", text = "Olthran offered once, an' his wire came out like a plate smith's, thick an' proud an' good for nothin' but fence. Draw it too fast an' it goes brittle, an' a brittle ring fails, so I'll no' trust that tae an apprentice in a hurry." },
      },
      choices = {
        { text = "Patience is the whole craft, then.", next = "BACK", reply = "Patience an' a good thumb, aye." },
        { text = "Don't tell Olthran I laughed.", next = "BACK", reply = "Too late. He heard. He always hears." },
      },
    },
    q4_wear = {
      lines = {
        { id = "q4_wear_l", text = "Hunters, who want tae move, an' young paladins from the Mystic Ward who havenae earned their plate yet, an' a good few mountaineers who'd rather swim the Loch than sink in it. Mail's for folk who walk a long way before they fight." },
      },
      choices = {
        { text = "I'll wear mail until I'm ready for plate.", next = "q4_wear2_g", when = { class = "PALADIN" } },
        { text = "Do the paladins ever come back for more mail?", next = "q4_wear2" },
        { text = "I'd rather move than sink. Something else?", next = "BACK" },
      },
    },
    q4_wear2 = {
      lines = {
        { id = "q4_wear2_l", text = "Some do, an' that pleases me more than I'd say. Once they've worn plate a season, a few come back an' tell me they miss sleepin' in their armour, an' I tell them that's what mail was for all along." },
      },
      choices = {
        { text = "Plate does sound uncomfortable to sleep in.", next = "BACK", reply = "Like sleepin' in a stove, they tell me. Wi' the lid on." },
        { text = "I'll remember where to come back to.", next = "BACK", reply = "Good. The wall will still have a shirt on it.", fx = { affinity = 1 } },
      },
    },
    q4_wear2_g = {
      lines = {
        { id = "q4_wear2_pa", when = { class = "PALADIN" }, text = "Then wear it well, an' when the day comes ye go across the shop tae Olthran, dinnae tell him I said ye'd miss the mail, for he'll never let me forget it. A few paladins come back, ye ken, missin' a good night's sleep." },
      },
      choices = {
        { text = "Plate does sound uncomfortable to sleep in.", next = "BACK", reply = "Like sleepin' in a stove, they tell me. Wi' the lid on." },
        { text = "I'll remember where to come back to.", next = "BACK", reply = "Good. The wall will still have a shirt on it.", fx = { affinity = 1 } },
      },
    },
    w2_long = {
      lines = {
        { id = "w2_long_l0", text = "A month, if I'm left alone, an' I'm never left alone. Ten thousand rings, an' I count them in fifties, an' every time Olthran asks me a question I lose the count an' start the fifty over." },
      },
      choices = {
        { text = "Have you told him to stop asking?", next = "w2_long_ask" },
        { text = "A month for one shirt is too slow.", next = "BACK" },
      },
    },
    w2_long_ask = {
      narr = "He smiles into the chain.",
      lines = {
        { id = "w2_long_ask_l0", text = "Forty years I've told him, an' forty years he's asked anyway. I think he does it so I'll talk. A dwarf can go a whole day wi' nothin' but rings for company, an' my brother doesnae like tae see it." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Dolkin Craghelm, mail armour. A good shirt of chain is ten thousand rings, each one riveted shut by hand, and I've checked every ring in every shirt on that wall." },
      },
      again = {
        { id = "h_again", text = "Anythin' else ye'd know?" },
        { id = "h_again2", text = "Aye, go on, an' I'll keep my fingers on the links while ye talk." },
      },
      choices = {
        { text = "Mail should be riveted properly, every link, even where nobody looks.", next = "BACK", reply = "Every link, aye, for the one ye skip is always the one the arrow finds.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Leave the links under the arm loose. Nobody ever looks there.", next = "BACK", reply = "The orc with the spear would look there, and Olthran would have yer hide for sayin' it.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Every single ring?", next = "rings" },
        { text = "You chose mail over plate?", next = "plate" },
        { text = "How do you and Olthran get along?", next = "olthran" },
        { text = "Which of you is the better smith, truly?", next = "xo_better" },
        { text = "I'm a hunter. How should mail sit for archery?", next = "xo_hunt", when = { class = "HUNTER" } },
        { text = "How long does one shirt of mail take you?", next = "w2_long" },
        { text = "Where do all the rings come from?", next = "q4_wire" },
        { text = "Who wears your mail, mostly?", next = "q4_wear" },
        { text = "I'll see the shirts.", next = "END" },
      },
    },
    rings = {
      lines = { { id = "r_default", text = "Every one, for a shirt is only as strong as its worst link, and a spear point will find that link as if it had been told where to look. It takes me the better part of a day for each shirt, and I've never grudged it." } },
      choices = {
        { text = "How do you find a bad one?", next = "bad" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    bad = {
      lines = { { id = "b_default", text = "By feel, mostly, for a ring that's butted and nae riveted has a wee gap ye can catch with a thumbnail. Run yer own thumb over any mail ye're offered in the Commons, and ye'll soon learn who's sellin' honest work." } },
      choices = { { text = "A useful trick. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    plate = {
      lines = { { id = "p_default", text = "What does a mountaineer on patrol for a week want, eh? A shirt he can live in. Ye can sleep in mail, swim in it at a pinch, and mend it by a campfire with a pair of pliers. Plate turns a harder blow, I'll nae deny it." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    olthran = {
      lines = { { id = "o_default", text = "Well enough for two Craghelms under one roof. He says plate is for warriors and chain is for folk who cannae make up their minds, and I say chain is for folk who mean to walk home afterwards." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    xo_better = {
      lines = {
        { id = "xob_default", text = "Olthran will tell ye he is, loudly. I'll tell ye that plate is mostly hammerin' and mail is mostly thinkin', and leave ye to draw yer own sums." },
      },
      choices = {
        { text = "How long does one shirt take?", next = "xo_shirt" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xo_shirt = {
      lines = {
        { id = "xos_default", text = "Six weeks for a good hauberk, if my eyes hold out. Four rings through every one, each riveted by hand. I do the riveting at night, when the shop is quiet, because a man cannae count rings with Olthran hammerin' beside him." },
      },
      choices = {
        { text = "Couldn't you sell cheaper mail, and faster?", next = "xo_cheap" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xo_cheap = {
      lines = {
        { id = "xoc_default", text = "There's a smith in the Commons who butts his rings instead of rivetin' them. Half the price, and it looks the same on the wall. It looks very different after a sword finds the gap." },
      },
      choices = {
        { text = "Honest work at a fair price. You're right to hold out.", next = "BACK", reply = "Thank ye. It's a slow road, but my name's on every shirt.", fx = { align = { honor = 1 } } },
        { text = "Cheap mail on many backs beats fine mail on few.", next = "BACK", reply = "There's sense in that, I'll grant, but I'll nae be the one sellin' it.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xo_hunt = {
      lines = {
        { id = "xoh_default", text = "Loose at the shoulders and short in the sleeve, so the bowstring cannae catch a ring. Most hunters buy a shirt cut for a warrior and wonder why their arrows fly wide. I'll fit ye right." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    military_ward = { { id = "tp_ward", text = "Every armourer in the Military Ward knows every other, and we all think we're the best. Some of us are right." } },
    background = { { id = "tp_bg", text = "Craghelms have sold armour in the Military Ward a long while. I took the chain side of the shop because I've the patience for it." } },
    _none = { { id = "tp_none", text = "That's outside my trade, friend. Ask in the Hall of Arms across the way." } },
  },
}

-- Durtham Greldon: a dwarf of the Hidden Circle in the Forlorn Cavern.
P:NPC {
  key = "if_durtham", id = TODO_NPC("Durtham Greldon"), name = "Durtham Greldon", gender = "male",
  bible = "bibles/missed_a.md", role = "rogue", tier = "service",
  communities = { "ironforge" }, temper = { "guarded", "sly" }, values = { "secretive", "loyal" },
  notices = { "class", "stealth" },
  impression = {
    first = "Durtham Greldon leans in the shadows of the Forlorn Cavern as though the wall were paying him to hold it up. He sees everyone who comes down the tunnel, and he lets very few of them know it.",
    third = "{name} met Durtham Greldon, a quiet dwarf who keeps watch in the Forlorn Cavern.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, it's ye again. The Circle speaks well of ye, and down here that's worth more than gold." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ye again. Folk down here have been talkin' about ye, and none of it was kind, so mind where ye step." },
    { id = "g_default", text = "Ye're a long way from the Commons, {class}. Folk who wander down here are either lost or lookin' for someone, and I can help with the first." },
    { id = "g_back", when = { metBefore = true }, text = "Ye again. That's twice now, so I'll assume ye're nae lost." },
  },
  notice = {
    { id = "n_rogue", cat = "class", when = { class = "ROGUE" },
      text = "Ye step lightly and ye checked both ends of the tunnel before ye spoke, so I know what ye are. Hulfdan's further in, and ye'd best nae keep him waitin'." },
    { id = "n_stealth", cat = "stealth", when = { stealthed = true },
      text = "I heard ye three paces back, {g:lad|lass}, for the damp makes the stone squeak under a careless heel. It was a fair try, and ye might practise somewhere drier." },
  },
  start = "hello",
  nodes = {
    q4_pool = {
      lines = {
        { id = "q4_pool_l", text = "Water, fish, an' Grimnur Stonebrand, who teaches anglin' down here where it's quiet. The pool's deeper than it looks, an' cold enough tae stop yer heart, an' it's the only honest thing in the cavern, for a fish never pretends tae be somethin' else." },
      },
      choices = {
        { text = "Do you ever fish yourself?", next = "q4_pool2" },
        { text = "Odd place for a fishing trainer.", next = "BACK", reply = "Odd for a trainer, maybe, but no' for a fish. A dwarf wi' a rod in his hand is a dwarf nobody looks at twice, an' that suits the Forlorn Cavern." },
      },
    },
    q4_pool2 = {
      lines = {
        { id = "q4_pool2_l", text = "Now an' then, when the tunnel's quiet. A dwarf wi' a rod in his hand is a dwarf nobody looks at twice, an' I've watched more meetings from the edge o' that pool than from this wall, if ye take my meanin'." },
      },
      choices = {
        { text = "I take it. I'll fish here sometime.", next = "BACK", reply = "Do. Bring bait, an' bring nothin' else worth seein'." },
        { text = "Clever. I'll remember that trick.", next = "BACK", reply = "Forget ye heard it from me, an' it's yours." },
      },
    },
    q4_locks = {
      lines = {
        { id = "q4_locks_l", text = "No' the students, the imps. Every new apprentice o' Runes and Dooms loses hold o' one sooner or later, an' I've had a wee red devil set fire tae my boots an' laugh about it all the way back tae its master." },
      },
      choices = {
        { text = "What did you do?", next = "q4_locks2" },
        { text = "I'd have liked to see that.", next = "q4_locks2" },
        { text = "I keep a tight hold on mine.", next = "BACK", reply = "Good, for I keep a bucket by the wall all the same. The last one that slipped its leash set my boots alight an' laughed all the way home.", when = { class = "WARLOCK" } },
      },
    },
    q4_locks2 = {
      lines = {
        { id = "q4_locks2_l", text = "Stamped my boots out an' walked the apprentice up tae the guards, very friendly-like, an' let them have a long talk about it. The warlocks keep their beasts on a shorter leash since, an' I keep a bucket by the wall." },
      },
      choices = {
        { text = "A bucket is a wise precaution.", next = "BACK", reply = "Wisest thing in the cavern. Cheaper than boots." },
        { text = "The guards must love that apprentice now.", next = "BACK", reply = "They love him less than they love me, an' they don't love me at all." },
      },
    },
    w2_unwanted = {
      lines = {
        { id = "w2_unwanted_l0", text = "I talk tae them. Friendly-like, for a long while, till they've forgotten why they came an' remembered somewhere else they'd rather be. It's surprisin' how few folk need more than that." },
      },
      choices = {
        { text = "And the ones who do?", next = "w2_unwanted_more" },
        { text = "Talk is a gentle weapon.", next = "BACK" },
      },
    },
    w2_unwanted_more = {
      lines = {
        { id = "w2_unwanted_more_l0", text = "Then they meet the guards, by accident, at the top o' the stair. I've never once laid a hand on anyone in this cavern, an' I'll no' start. There are easier ways tae make a path inconvenient." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Durtham Greldon, and that's as much as most folk get. I stand here and I watch who comes and goes, and I've never yet been paid to talk about it." },
        { id = "h_rogue", when = { class = "ROGUE" }, text = "Durtham Greldon, of the Hidden Circle, since ye're the sort who may be told. I watch the tunnel so that Hulfdan and Ormyr can teach without the guards countin' their students." },
      },
      again = {
        { id = "h_again", text = "Somethin' else? Keep it low." },
        { id = "h_again2", text = "Mind who's behind ye before ye say it." },
      },
      choices = {
        { text = "What is the Hidden Circle?", next = "circle" },
        { text = "What sort of folk come down here?", next = "folk" },
        { text = "The guards don't care for this cavern.", next = "guards" },
        { text = "Do you ever get bored, just watching?", next = "xr_bored" },
        { text = "I'm one of you. Any word from the Circle?", next = "xr_rogue", when = { class = "ROGUE" } },
        { text = "What do you do when someone comes down here who shouldn't?", next = "w2_unwanted" },
        { text = "What's at Grimnur's pool?", next = "q4_pool" },
        { text = "Do the warlocks' students worry you?", next = "q4_locks" },
        { text = "I was only passing.", next = "END" },
      },
    },
    circle = {
      lines = {
        { id = "c_default", text = "I've heard the name, same as ye have. They say it's dwarves who do quiet work for Ironforge that the King's guard cannae be seen doin', and they say a good deal else, and I'd believe about half." },
        { id = "c_rogue", when = { class = "ROGUE" }, text = "It's Ironforge's own knife in the dark, and has been a long while. We do the quiet work the King's guard cannae be seen doin', against the Dark Irons most of all, and we dinnae write any of it down." },
      },
      choices = {
        { text = "Which half do you believe?", next = "half" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    half = {
      lines = { { id = "h2_default", text = "The half that says Ironforge has enemies who'll nae line up to be hit with a hammer. A mountain this rich needs someone watchin' the cracks, and whoever that is, I'd wager they like it quiet." } },
      choices = { { text = "Then I'll keep it quiet. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    folk = {
      lines = { { id = "f_default", text = "Fishermen bound for Grimnur's pool, who are harmless. Students for the warlocks in Runes and Dooms, who mostly are, and folk after a blade from Stoneblade's that'll nae be remarked on. Then there's the odd one who's just nosy, like yerself." } },
      choices = { { text = "Fairly said. Something else.", next = "BACK" } },
    },
    guards = {
      lines = { { id = "guards_default", text = "They walk through twice a day, lookin' straight ahead, and they're glad to be out again. It's an arrangement that suits both sides, for they've nae wish to see anythin' and we've nae wish to be seen." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    xr_bored = {
      lines = {
        { id = "xrb_default", text = "Never. Watchin' is like readin' a book written in boots and faces. I can tell who's lost, who's lyin' and who's about to start a fight before they know it themselves." },
      },
      choices = {
        { text = "What do you see in me?", next = "xr_me" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xr_me = {
      lines = {
        { id = "xrm_default", text = "Ye've asked a watcher what he sees, which tells me ye're curious and nae afraid of the answer. Ye looked behind ye twice on the way down the tunnel. I'll keep the rest to myself." },
      },
      choices = {
        { text = "Do you ever tell the guards what you see?", next = "xr_guards" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xr_guards = {
      lines = {
        { id = "xrg_default", text = "Once in a long while, if somebody means real harm to the city. Most of what passes here is small business, a debt or a grudge, and that I keep. A cavern that talks to the guards soon stops bein' useful." },
      },
      choices = {
        { text = "Silence is the deal. Keep everyone's secrets.", next = "BACK", reply = "Aye. That's how the Circle survives, and how I do.", fx = { align = { order = -1 } } },
        { text = "If you see a crime, the guards should know.", next = "BACK", reply = "A good citizen, then. Ye'd make a poor watcher, but likely a better neighbour.", fx = { align = { order = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xr_rogue = {
      lines = {
        { id = "xrr_default", text = "Word is a Dark Iron agent was seen near the Deeprun Tram, so keep yer eyes open and yer blade quiet. Ormyr would pay for a name. Ye didnae hear it from me." },
      },
      choices = {
        { text = "I heard nothing. Something else.", next = "BACK" },
      },
    },
  },
  topics = {
    forlorn_cavern = { { id = "tp_cavern", text = "It's nae a dangerous place, whatever the guards say. It's a place for folk who'd rather nae be seen, and that's different." } },
    dark_iron = { { id = "tp_darkiron", text = "They've spies in this city, I'd swear it. I've seen boots that never touched an Ironforge road." } },
    background = { { id = "tp_bg", text = "I was born in Ironforge and I've seen a good deal of it by lamplight. Leave it there." } },
    _none = { { id = "tp_none", text = "I dinnae know, and if I did, ye'd nae hear it from me for nothin'." } },
  },
}

-- Garel Redrock: a dwarf in the Forlorn Cavern beside Ransin Donner, with an eye for rare creatures.
P:NPC {
  key = "if_garel", id = TODO_NPC("Garel Redrock"), name = "Garel Redrock", gender = "male",
  bible = "bibles/missed_a.md", role = "collector", tier = "service",
  communities = { "ironforge" }, temper = { "genial", "odd" }, values = { "curious" },
  notices = { "pet" },
  impression = {
    first = "Garel Redrock waits in the Forlorn Cavern with the patient air of a dwarf expecting particular visitors. He has a soft spot for strange small creatures, murlocs above all, which most dwarves find hard to credit.",
    third = "{name} met Garel Redrock, a dwarf in the Forlorn Cavern with a fondness for rare creatures.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, there ye are! Ye've a good eye for odd beasties, and I've been hopin' ye'd bring me another tale of one." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ye're back. I'll talk beasts with anyone, but I'll keep the best stories for better company." },
    { id = "g_default", text = "Well met, {class}! Ye've the look of someone who's come a long way, though whether ye've come to see me is another matter." },
    { id = "g_back", when = { metBefore = true }, text = "Ah, ye're back! Have ye seen anythin' odd on yer travels, with fins for preference?" },
  },
  notice = {
    { id = "n_pet", cat = "pet", when = { pet = { type = "Beast" } },
      text = "That's a handsome beast ye have there, and well kept. I've always said ye can judge a body by how their {pet} looks at them." },
  },
  start = "hello",
  nodes = {
    q4_wish = {
      lines = {
        { id = "q4_wish_l", text = "A sprite darter, from the forests o' Feralas, wee winged things like a dragon the size o' yer thumb, an' they say one'll sit on yer shoulder an' hum if it likes ye. I've never been further than Menethil, mind, so I've only got travellers' word for it." },
      },
      choices = {
        { text = "Have you never thought of going to Feralas yourself?", next = "q4_wish2" },
        { text = "I've seen them. They really do hum.", next = "BACK", reply = "Do they? Then tell me every word of it, for I've a book o' things folk have seen that I'll likely never see myself.", when = { minLevel = 40 } },
      },
    },
    q4_wish2 = {
      lines = {
        { id = "q4_wish2_l", text = "It's a long road an' a longer sea, an' who'd mind the pool while I was gone? So I wait here for folk who've been, an' I ask them every question I can think of, an' I write the answers in a book I'll show ye one day." },
      },
      choices = {
        { text = "I'd like to see that book.", next = "BACK", reply = "One day, when it's thick enough tae be worth the readin'.", fx = { affinity = 1 } },
        { text = "Go anyway. The pool will keep.", next = "BACK", reply = "Ransin says the same, an' I think he only wants the quiet." },
      },
    },
    q4_speak = {
      lines = {
        { id = "q4_speak_l", text = "Three sounds, an' I'll swear tae them. There's the one that means food, an' the one that means run, an' a wee bubblin' one the hatchlings make that I think means they're happy, though Ransin says it means they're about tae bite." },
      },
      choices = {
        { text = "Which one did you hear most at Loch Modan?", next = "q4_speak2" },
        { text = "Ransin's probably right.", next = "BACK", reply = "Probably, an' I'll no' tell him so. The big ones are no' friends tae anyone, but I've never met a wee one that wasnae curious first an' cross second." },
      },
    },
    q4_speak2 = {
      lines = {
        { id = "q4_speak2_l", text = "The one that means run, an' I did, wi' three grown ones after me an' a hatchling in my hat. The big ones are no' friends tae anyone, I'll grant, but I've never yet met a wee one that wasnae curious first an' cross second." },
      },
      choices = {
        { text = "I'll watch for the curious ones.", next = "BACK", reply = "Do, an' come tell me what they did." },
        { text = "I mostly meet the cross ones.", next = "BACK", reply = "Aye, most do. Ye've tae get there before the grown ones." },
      },
    },
    w2_start = {
      lines = {
        { id = "w2_start_l0", text = "A murloc hatchling washed up on the shore at Menethil when I was a lad, all eyes an' fins an' noise. Everyone else wanted tae stamp on it, an' I carried it back tae the water in my hat." },
      },
      choices = {
        { text = "Did it survive?", next = "w2_start_survive" },
        { text = "Most dwarves would have stamped on it.", next = "BACK" },
      },
    },
    w2_start_survive = {
      lines = {
        { id = "w2_start_survive_l0", text = "I like tae think so. My hat smelled o' fish for a year, an' my mother made me sleep in the shed till it stopped. I've never regretted it, though, an' I never bought another hat." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Garel Redrock, and this quiet fellow beside me is Ransin Donner. We keep an eye out for travellers from far-off gatherin's, and between times I talk to anyone who'll hear me about the creatures of the world." },
      },
      again = {
        { id = "h_again", text = "My wee visitors are late today, friend, so I've the time." },
        { id = "h_again2", text = "Aye, go on, I've time enough." },
      },
      choices = {
        { text = "What sort of creatures?", next = "creatures" },
        { text = "A dwarf who likes murlocs?", next = "murlocs" },
        { text = "Is there a reason you wait down here?", next = "here" },
        { text = "Who exactly are you waiting for?", next = "xa_wait" },
        { text = "I've a pet of my own. Like it?", next = "xa_pet", when = { class = "HUNTER" } },
        { text = "Where did your love of strange creatures start?", next = "w2_start" },
        { text = "Is there a creature you've always wanted to see?", next = "q4_wish" },
        { text = "Can you actually understand murlocs?", next = "q4_speak" },
        { text = "Good day to you both.", next = "END" },
      },
    },
    creatures = {
      lines = { { id = "c_default", text = "The small and the strange, mostly. Everyone knows a bear and a ram, but there are wee things in the corners of Azeroth that'll follow a body about for nae reason but company, and I think that's a marvel." } },
      choices = { { text = "It is, at that. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    murlocs = {
      lines = { { id = "m_default", text = "The grown ones are a menace, I'll grant ye, and I've the scars from Loch Modan's shore to prove it. But a murloc fresh from the egg is nae bigger than yer fist and gurgles like a kettle, and ye'd have a heart of slate to dislike it." } },
      choices = {
        { text = "You've seen one hatch?", next = "hatch" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hatch = {
      lines = { { id = "h2_default", text = "I have, and in colours ye'd nae believe, for they're nae all that muddy green. Ransin thinks I'm cracked, and he's stood beside me long enough to have earned the opinion." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    here = {
      lines = { { id = "he_default", text = "Up in the Commons they'd have the guards on me before the first gurgle. Down here it's damp, and there's a pool, and nobody minds what a body keeps in a bucket." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    xa_wait = {
      lines = {
        { id = "xaw_default", text = "Folk from the Darkmoon Faire, mostly, and those who bring wee creatures back from their travels. A murloc hatchling came through here once in a bucket, and I've nae been the same since." },
      },
      choices = {
        { text = "Tell me about the hatchling.", next = "xa_hatch2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xa_hatch2 = {
      lines = {
        { id = "xah2_default", text = "Wee green thing, eyes like marbles, and it gurgled at me as if it knew a joke I didnae. The fellow carryin' it was takin' it to Stormwind to sell. I've wondered ever since whether it found a good home." },
      },
      choices = {
        { text = "Should creatures like that be sold at all?", next = "xa_sold" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xa_sold = {
      lines = {
        { id = "xas_default", text = "Ransin says a beast is a beast, and if a gold coin keeps it fed, that's better than a swamp. I say a thing that can look at ye like that belongs where it was born." },
      },
      choices = {
        { text = "Wild things belong in the wild. Leave them be.", next = "BACK", reply = "Aye! Thank ye. Ransin, did ye hear that?", fx = { align = { light = 1 } } },
        { text = "A fed pet is better off than a hungry wild one.", next = "BACK", reply = "Hmph. That's Ransin's very argument. He'll be insufferable now.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xa_pet = {
      lines = {
        { id = "xap_default", text = "Oh, aye, a handsome beast, and well kept by the look of its coat. Ye can tell how a hunter treats a pet by how it stands beside them, and that one stands proud." },
      },
      choices = {
        { text = "Thank you. Something else.", next = "BACK" },
      },
    },
  },
  topics = {
    darkmoon_faire = { { id = "tp_faire", text = "When the Faire comes near, I'll be first in line. They've the strangest wee creatures in all the world." } },
    background = { { id = "tp_bg", text = "I've wandered a fair bit and brought home stranger things than gold. Ransin and I have stood in this cavern a good while now." } },
    _none = { { id = "tp_none", text = "I cannae help ye there, friend, unless it swims, crawls or gurgles." } },
  },
}
