-- Alterac Valley, inside the battleground: Dun Baldar and the Stormpike Guard in the north, Frostwolf Keep and
-- the Frostwolf Clan in the south. Voices: bibles/alterac_valley.md
local P = RPGDialogueAPI:Pack("rpgd.battlegrounds")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------------------------------------------
-- STORMPIKE GUARD (Alliance)
---------------------------------------------------------------------------------------------------------------

-- Vanndar Stormpike: General of the Stormpike Guard, commanding from Dun Baldar.
P:NPC {
  key = "bg_vanndar", id = 11948, name = "Vanndar Stormpike",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "major",
  communities = { "stormpike" }, temper = { "proud", "gruff" }, values = { "loyal", "dutiful", "brave" },
  notices = { "soldier", "reputation" },

  impression = {
    first = "He speaks of the valley as Ironforge's by right, and of his soldiers as kin.",
    third = "{name} spoke with General Vanndar Stormpike in the great hall of Dun Baldar.",
  },

  greetings = {
    { id = "dp_rep_sp", when = { rep = { faction = "Stormpike Guard", min = "Honored" } }, text = "The Stormpike honour ye, an' so do I. Come, the valley's ours tae take." },
    { id = "g_default", text = "Soldier! Ye've come tae Dun Baldar in a hard hour, but then, there's never been an easy one in this valley." },
    { id = "g_back", when = { metBefore = true }, text = "Back in my hall, are ye? Good, for the Frostwolves have no' gone anywhere since ye left." },
    { id = "g_away", when = { away = 14 }, text = "Gone {away}, an' the snow's swallowed a good many o' my lads since. Glad tae see ye standin', soldier." },
    { id = "g_honored", when = { reputation = { faction = "Stormpike Guard", min = "honored" } }, text = "Now there's a name the Guard speaks wi' pride! Come in out o' the wind an' report." },
    { id = "g_horde", when = { faction = "Horde" }, text = "A Frostwolf hound in my own hall? Guards! No, wait, let the fool speak first, for I'd hear what Drek'Thar sends." },
  },

  notice = {
    { id = "n_soldier", cat = "soldier", when = { class = { "WARRIOR", "PALADIN" }, faction = "Alliance" },
      text = "Ye carry yerself like a soldier, an' I've buried enough o' them tae know the look. Stand near the bridge when the wolves come." },
    { id = "n_exalted", cat = "reputation", when = { reputation = { faction = "Stormpike Guard", min = "exalted" } },
      text = "Every Stormpike in this valley knows yer name, an' I'll have it carved on the hall's stone when the war's won." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I'm Vanndar Stormpike, General o' the Stormpike Guard, an' this is Dun Baldar. The Frostwolves want me dead an' the valley emptied o' dwarves, so I'd be grateful if ye'd disappoint them." },
        { id = "h_dwarf", when = { race = "Dwarf" },
          text = "A son o' Khaz Modan in my hall! Then ye know what the King's iron means, an' why we'll no' be leavin' this valley." },
        { id = "h_gnome", when = { race = "Gnome" },
          text = "A gnome o' Gnomeregan, standin' wi' the Guard. Yer people lost their home tae treachery, so ye'll understand why we fight so hard for this one." },
        { id = "h_nelf", when = { race = "NightElf" },
          text = "One o' the Kaldorei, this far from yer forests. The Arch Druid's kin are welcome here, an' yer bows are welcomer still." },
        { id = "h_battle", tags = { "news" }, when = { questActive = 7142 },
          text = "Ye've come for the battle, then. Strike at Drek'Thar in his keep an' bring this war tae its end, an' I'll drink tae yer name for a month." },
        { id = "h_rank", when = { pvpRank = 6 },
          text = "The Frostwolves know yer face now, {rank}, an' they'll send their best tae find ye. Good; let them find ye standin'." },
      },
      again = {
        { id = "h_again", text = "The horns could sound any moment, soldier, so make it quick." },
        { id = "h_again2", text = "Aye? Out wi' it." },
        { id = "h_again3", text = "Dun Baldar's no' goin' anywhere, lad, an' neither am I." },
      },
      choices = {
        { text = "I'd have thought Ironforge had troubles enough at home.", next = "claim" },
        { text = "Tell me about the Frostwolves and Drek'Thar.", next = "enemy" },
        { text = "How is the line held, General?", next = "defense" },
        { text = "This hall must have stood a long time.", next = "hall" },
        { text = "What do you need from me?", next = "orders" },
        { text = "I'm Horde, dwarf, and your keep will fall.", next = "horde", when = { faction = "Horde" } },
        { text = "The Guard knows my name, General.", next = "honored", when = { reputation = { faction = "Stormpike Guard", min = "honored" } } },
        { text = "For Ironforge, General.", next = "END" },
      },
    },

    claim = {
      lines = {
        { id = "cl_default", text = "The Stormpike Expedition came up here tae dig, an' we found iron, an' then we found relics older than Ironforge itself under the snow. The King calls the valley a sovereign imperative, an' after what we've seen in the deep, so do I." },
      },
      choices = {
        { text = "What kind of relics?", next = "claim_relics" },
        { text = "The Frostwolves were here first.", next = "claim_first" },
        { text = "Can we turn to something else, General?", next = "BACK" },
      },
    },
    claim_relics = {
      lines = {
        { id = "cr_default", text = "Carvin's in the old stone, an' metal no dwarf has worked in an age, an' the Explorers' League would sell their beards tae see half of it. I'll no' say more, for the Frostwolves have ears in every snowdrift." },
        { id = "cr_dwarf", when = { race = "Dwarf" },
          text = "Ye'll have heard the talk in Ironforge, about the titans an' where we came from. Some o' what lies under this valley might answer it, an' the King would sooner lose his crown than let it go." },
      },
      choices = {
        { text = "Then the valley is worth any price.", next = "claim_price" },
        { text = "Can we turn to something else, General?", next = "BACK" },
      },
    },
    claim_price = {
      big = true,
      lines = {
        { id = "cp_default", text = "Any price? I've written too many letters tae widows in Dun Morogh tae say that lightly. It's worth a great deal, an' we're payin' it, an' I'd have ye think about what yer own share might be." },
      },
      choices = {
        { text = "The King commands it. We hold the valley, whatever it costs.", next = "BACK", reply = "That's a Stormpike talkin', an' I'll hold ye tae it when the wolves come over the ridge.", fx = { align = { order = 1 } } },
        { text = "No relic is worth a dwarf's life. Fight for the soldiers instead.", next = "BACK", reply = "Hmph. Ye'd make a poor courtier an' a decent sergeant, an' I'll take a sergeant any day.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind, General.", next = "BACK" },
      },
    },
    claim_first = {
      big = true,
      lines = {
        { id = "cf_default", text = "Aye, they were, exiled here by their own warlocks an' left tae starve in the snow, an' they didnae starve, I'll grant them that. But bein' first to a cold place doesnae make the iron beneath it theirs." },
        { id = "cf_warm", when = { disposition = { min = 65 } },
          text = "Between us, I've thought on it in the long nights. The orcs have the better claim tae the snow, an' we've the better claim tae what's under it, an' neither o' us is willin' tae share, so here we are." },
      },
      choices = {
        { text = "Then we take it fairly, on the field, with honor.", next = "BACK", reply = "That's just how I'd have it, an' how Drek'Thar would too, I'd wager, which is the one thing we agree on.", fx = { align = { honor = 1 } } },
        { text = "Claims don't matter. Whoever holds it, owns it.", next = "BACK", reply = "Hard words, but no' wrong ones up here, where the snow buries the argument along wi' the arguers.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you, General.", next = "BACK" },
      },
    },

    enemy = {
      lines = {
        { id = "en_default", text = "Drek'Thar's an old blind shaman who sees more than most sighted generals, an' he holds Frostwolf Keep at the valley's south end. His wolves ride fast an' his warriors fight like the cold itself is on their side." },
      },
      choices = {
        { text = "Blind, and he still commands the clan?", next = "enemy_blind" },
        { text = "They say the Warchief himself was born a Frostwolf.", next = "enemy_thrall" },
        { text = "Let me take this another way, General.", next = "BACK" },
      },
    },
    enemy_blind = {
      lines = {
        { id = "eb_default", text = "He led them after their chieftain Durotan was murdered, an' he raised them up in this snow wi' nothin' but spirits an' stubbornness. I'd no' underestimate a foe like that, an' I've lost good dwarves who did." },
      },
      choices = {
        { text = "You respect him.", next = "enemy_respect" },
        { text = "Let me ask you about something else, General.", next = "BACK" },
      },
    },
    enemy_respect = {
      big = true,
      lines = {
        { id = "ers_default", text = "I respect anyone who'll no' break, soldier, an' that old orc hasnae broken in twenty winters. I'll still see his keep in Stormpike hands before I die, mind." },
      },
      choices = {
        { text = "A worthy enemy deserves an honorable fight.", next = "BACK", reply = "He'll get one from my Guard, steel tae steel an' no knives in the dark.", fx = { align = { honor = 1 } } },
        { text = "Respect wins nothing. Strike him however we can.", next = "BACK", reply = "Ye've a cold head on ye, an' the valley rewards that more than I'd like.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else, General?", next = "BACK" },
      },
    },
    enemy_thrall = {
      lines = {
        { id = "et_default", text = "Aye, Durotan's son. Touch Frostwolf snow an' the whole Horde comes runnin' every time we push south. Thrall would never let his father's clan lose its home, an' I cannae say I'd do different in his boots." },
      },
      choices = { { text = "I'd like to talk about something else, General.", next = "BACK" } },
    },

    defense = {
      lines = {
        { id = "df_default", text = "Bunkers an' towers along the road, graveyards for the fallen tae rise at, an' the bridge before this hall. Balinda Stonehearth holds the outpost tae the south, an' my marshals guard these walls, an' if they fall, it's down tae me an' my hammer." },
      },
      choices = {
        { text = "Who are your marshals?", next = "defense_marshals" },
        { text = "And the gryphon riders?", next = "defense_air" },
        { text = "Let me ask you about something else, General.", next = "BACK" },
      },
    },
    defense_marshals = {
      lines = {
        { id = "dm_default", text = "Four good dwarves, one for each o' the Dun Baldar bunkers' approaches, an' they'll stand by me tae the last. Keep them alive, soldier, for the Frostwolves cannae reach me while they're standin'." },
      },
      choices = { { text = "Can we turn to something else, General?", next = "BACK" } },
    },
    defense_air = {
      lines = {
        { id = "da_default", text = "Wing Commanders Ichman, Slidore an' Vipore, an' when the Frostwolves aren't holdin' them prisoner, their gryphons rain death on the south. Bring them the medals o' fallen Frostwolves an' they'll fly for ye." },
      },
      choices = { { text = "I had something else on my mind, General.", next = "BACK" } },
    },

    hall = {
      lines = {
        { id = "ha_default", text = "Dun Baldar's stone was cut by the Expedition's first masons, an' there's no' a draft in it the forge cannae beat. It's no' Ironforge, but it'll hold till Ironforge comes tae finish the job." },
        { id = "ha_paladin", when = { class = "PALADIN" },
          text = "Ye'll want a word wi' the Light before the battle, {class}, an' this hall's as good a chapel as ye'll find in the snow. Many a dwarf's prayed here an' marched out the better for it." },
      },
      choices = {
        { text = "It smells of forge smoke and bad beer.", next = "hall_beer" },
        { text = "I have another question for you, General.", next = "BACK" },
      },
    },
    hall_beer = {
      lines = {
        { id = "hb_default", text = "Ha! Bad beer's the only kind that survives the trip up from Dun Morogh, an' the smoke's Murgot Deepforge, who'd sooner sleep in his forge than in a bed. See him if yer armor's lookin' thin." },
      },
      choices = { { text = "I had something else on my mind, General.", next = "BACK" } },
    },

    orders = {
      lines = {
        { id = "or_default", text = "Commander Karl Philips will give ye yer marchin' orders, the towers an' graveyards an' mines. The Arch Druid needs storm crystals, Murgot needs armor scraps, an' the Prospector needs someone daft enough tae raid Coldtooth Mine." },
      },
      choices = {
        { text = "I'll take whatever work you have.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else, General.", next = "BACK" },
      },
    },

    horde = {
      lines = {
        { id = "hr_default", text = "Bold words in a dwarf's hall. Yer chieftain's sent better than ye up that road an' they're lyin' in the snow wi' Stormpike bolts in their backs, so say yer piece an' go." },
      },
      choices = { { text = "We'll see who's in the snow, General.", next = "END" } },
    },

    honored = {
      lines = {
        { id = "ho_default", text = "Och, I hear it often. Ye've done more for this valley than most who were born in its shadow, an' the Guard does no' forget." },
      },
      choices = {
        { text = "I'll keep earning it, General.", next = "BACK", fx = { affinity = 2 } },
        { text = "I'd like to talk about something else, General.", next = "BACK" },
      },
    },
  },

  blurts = {
    { id = "bl1", text = "Drek'Thar's blind, but he's no' alone. Burn the four Frostwolf towers an' his warmasters fall wi' them, an' then he's just an old orc in a cold hall." },
    { id = "bl2", text = "The Frostwolves call up Lokholar the Ice Lord wi' the blood o' my fallen soldiers. Every Stormpike corpse ye leave in the snow is another drop for him." },
  },
  confides = {
    { id = "cnf_1", text = "The Frostwolf Relief Hut sits on the Horde's flank wi' only a handful o' guards. Take that graveyard, an' their dead come back a long way from the fight." },
    { id = "cnf_2", text = "Captain Galvangar holds Iceblood Garrison, an' he's a brute but no fool. Draw him out wi' a small party before ye bring the main force, or he'll have ye on the walls." },
    { id = "cnf_3", text = "The Coldtooth Mine on the Horde side is full o' kobolds wi' no loyalty tae anyone. Clear them out, an' the Frostwolves lose their best iron for the whole fight." },
  },
  topics = {
    grievance = {
      { id = "gv1", text = "Ye've been naught but trouble in my hall, an' I've a war tae win. That's my problem wi' ye." },
      { id = "gv_enemy", when = { grudge = "enemy" }, text = "Ye're a friend o' the Frostwolves, standin' in Dun Baldar. I'd have ye in irons if the Expedition's charter allowed it." },
      { id = "gv_wronge", when = { grudge = "wronged" }, text = "I spoke tae ye like a soldier o' the Guard, an' ye answered like a Frostwolf spy. A Stormpike doesnae forget that." },
      { id = "gv_values", when = { grudge = "values" }, text = "Ye fight for loot an' glory, no' for the Guard. The valley's full o' graves for soldiers like that." },
    },
    amends = {
      { id = "am1", text = "Take a tower, hold a graveyard an' bring me Frostwolf banners. That's how the Stormpike Guard settles its accounts." },
      { id = "am_enemy", when = { grudge = "enemy" }, text = "Ye cannae, no' while ye wear the Horde's colours. Come up the valley again an' I'll settle it the other way." },
    },
    spite = {
      { id = "sp1", text = "Ye're a sellsword who'd change sides for an extra pouch o' silver, an' the Frostwolves are welcome tae ye." },
      { id = "sp_enemy", when = { grudge = "enemy" }, text = "I think ye're one o' Drek'Thar's dogs, an' I'll see yer head on the bridge before the snow melts." },
    },
    knows = { { id = "tp_knows", text = "I know this valley, its mines an' its enemies better than any dwarf alive. Ask." } },
    background = { { id = "tp_bg", text = "General o' the Stormpike Guard, an' a Stormpike before that, which up here means a dwarf who doesnae know when tae quit." } },
    advice = { { id = "tp_ad", text = "Take the towers, hold the graveyards an' guard the bridge, for the Frostwolves come straight down the middle when they're hungry." } },
    alterac = { { id = "tp_alterac", text = "A kingdom o' traitors once, an' the snow's done well tae bury it. Now it's iron an' relics, an' the King wants both." } },
    magni = { { id = "tp_magni", text = "King Magni sent us up here, an' I'll no' send word tae him that we failed. There's no' a finer king under the mountain." } },
    thrall = { { id = "tp_thrall", text = "Durotan's son, an' a warchief who's kept his Horde out o' the human camps for good, they say. I'd respect him more if he kept his kin out o' my valley." } },
    _none = { { id = "tp_none", text = "That's no' a matter for a general wi' a war tae fight. Ask me about the valley." } },
    regard = {
      { id = "rg_1", text = "I think ye're a proper soldier o' the Guard, an' there's no higher praise from a Stormpike. Ye'd have a place on the walls o' Dun Baldar any day." },
      { id = "rg_2", text = "Ye've bled for this valley an' never once asked what it'd pay ye. That's the Stormpike way, an' ye've learned it better than some o' my own kin." },
      { id = "rg_dwarf", when = { race = "Dwarf" }, text = "A dwarf o' the mountain, standin' in my hall wi' Frostwolf snow on yer boots. Magni himself would be proud o' ye, an' I'll say it before he does." },
      { id = "rg_honor", when = { alignment = { axis = "honor", min = 30 } }, text = "Ye fight fair even when the Frostwolves don't, an' I've seen it more than once. That's worth more tae me than any tower, soldier." },
    },
    confide = {
      { id = "cf_1", text = "I'll tell ye straight, I didnae want this command. Magni gave it tae me because nobody else would sit in Dun Baldar through the winter, an' I'm too stubborn tae leave." },
      { id = "cf_2", text = "The Expedition came up here for iron an' relics, an' I came tae make sure it got home again. Some o' my officers have forgotten which o' those matters more." },
    },
    trust = {
      { id = "tr_1", text = "My marshals, every one, an' Captain Balinda Stonehearth at her outpost. She's held that post wi' fewer soldiers than I'd dare send anywhere else." },
      { id = "tr_2", text = "Trust the Stormpike druids an' their rams, for they know the valley better than I do. Dinnae trust the Irondeep diggers tae tell ye what's down there, because they're all scared o' it." },
    },
    watchout = {
      { id = "wo_1", text = "Watch the bridge an' the Field o' Strife below it, for the Frostwolves come through there in force when they're hungry. Many a good soldier's fallen in that snow." },
      { id = "wo_2", text = "Watch yer back near the Irondeep Mine, for the troggs down there have nae love for dwarves or anyone else." },
    },
    worries = {
      { id = "wy_1", text = "My fear is that the war in this valley never ends, an' my grandchildren are still fightin' Frostwolves for a mine their grandfathers forgot why they wanted." },
      { id = "wy_2", text = "That we call on Ivus one day an' he doesnae go back tae sleep. An old spirit o' the forest owes nothin' tae dwarves, whatever the druids say." },
    },
    hopes = {
      { id = "hp_1", text = "Tae see Frostwolf Keep empty an' our banner over it, an' then tae go home tae Ironforge an' sit by a proper fire for a whole winter." },
      { id = "hp_2", text = "That Magni sends word one day sayin' the Expedition's done its job an' the lads can come home. I'd read it twice an' frame it." },
    },
    favor = {
      { id = "fv_1", text = "Bring my soldiers back from the snow when ye can, so we can bury them proper. Lokholar's had enough Stormpike blood." },
      { id = "fv_2", text = "When ye're next in Ironforge, tell the King the Stormpike Guard still holds. He'll want tae hear it from somebody who's been up here." },
    },
    friendship = {
      { id = "fr_1", text = "Aye, ye're a friend, soldier, an' a Stormpike in all but name. I'd have ye at my side in the last hall o' Dun Baldar, an' I'd want nobody else." },
      { id = "fr_2", text = "Friend, an' brother in arms besides. That's a bond the snow cannae break, an' Drek'Thar's warriors have tried." },
      { id = "fr_values", when = { fondness = "values" }, text = "Ye're loyal an' ye're brave, an' that's every word o' the Stormpike oath. Friend, then, an' I'll swear it on my beard." },
    },
    never_told = {
      { id = "nt_1", text = "I lost my own nephew at Iceblood in the first winter. I tell folk he went home tae Ironforge, because I cannae bear tae say it." },
      { id = "nt_2", text = "Some nights I think the Frostwolves have more right tae this valley than we do. I'd never say it in front o' my marshals, an' I'd deny it tae Magni's face." },
    },
  },
}

-- Commander Karl Philips: hands out the Stormpike Guard's field orders in Dun Baldar.
P:NPC {
  key = "bg_karl_philips", id = 13320, name = "Commander Karl Philips",
  bible = "bibles/alterac_valley.md", role = "questgiver", tier = "quest",
  communities = { "stormpike" }, temper = { "stern", "dry" }, values = { "dutiful", "disciplined", "loyal" },
  notices = { "soldier" },

  impression = {
    first = "A human officer among dwarves, he treats the valley like a map that bleeds.",
    third = "{name} took orders from Commander Karl Philips in Dun Baldar.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Report, soldier, and glad I am to see you. You take ground better than half my company put together." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back for orders? The map hasn't shrunk, soldier, so take them and be on your way." },
    { id = "g_default", text = "You're reporting for duty, I hope, because I've more ground to take than soldiers to take it." },
    { id = "g_back", when = { metBefore = true }, text = "There's my best scout. Good; the map hasn't gotten any smaller since you left." },
    { id = "g_towers", when = { questActive = 7102 }, text = "The towers and bunkers, soldier. Find the flags, take them, and let our banner fly over the south." },
  },

  notice = {
    { id = "n_soldier", cat = "soldier", when = { class = "WARRIOR", faction = "Alliance" },
      text = "A warrior who looks like they've held a line before. I'll put you where it's thickest." },
  },

  start = "hello",
  nodes = {
    w2_map = {
      lines = {
        { id = "w2_map_l", text = "Runners, ravens and a great deal of shouting. Every tower captain sends word when his banner changes, and I move a pin on the map. Some days the pins move faster than the runners, and then I'm guessing." },
      },
      choices = {
        { text = "What happens when you guess wrong?", next = "w2_map2" },
        { text = "Let me take this another way, Commander.", next = "BACK" },
      },
    },
    w2_map2 = {
      lines = {
        { id = "w2_map2_l", text = "Then soldiers march to a tower that's already burning, or past one that's already lost. I lost a company at Iceblood that way, last winter. I don't guess any more when I can help it. I go and look." },
      },
      choices = {
        { text = "I had something else on my mind, Commander.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Commander Karl Philips, and I keep General Vanndar's orders moving out to the field. Towers, graveyards, mines; every one we hold is a step closer to Frostwolf Keep, and every one we lose is a step back." },
        { id = "h_human", when = { race = "Human" },
          text = "Another {g:son|daughter} of Stormwind or Lordaeron, among all these beards. The dwarves are good company, but I'll admit it's nice to hear a voice without a burr." },
        { id = "h_gy_done", tags = { "news" }, when = { questRecent = { 7081, days = 3 } },
          text = "That graveyard's ours thanks to you, and every soldier who rises there will owe you a step. Well done." },
      },
      again = {
        { id = "h_again", text = "The map's waiting, and half the pins on it are already wrong." },
        { id = "h_again2", text = "Keep it brief, soldier." },
      },
      choices = {
        { text = "What are my orders, Commander?", next = "orders" },
        { text = "What makes the graveyards worth so much?", next = "graveyards" },
        { text = "You're not a dwarf, Commander.", next = "human" },
        { text = "These orders sound like a lot of dying.", next = "dying" },
        { text = "I'm Lordaeron-born too, Commander. Where did you serve?", next = "lordaeron", when = { race = "Human" } },
        { text = "How do you keep track of the whole valley?", next = "w2_map" },
        { text = "Dismissed, then.", next = "END" },
      },
    },

    orders = {
      lines = {
        { id = "or_default", text = "Assault a tower or bunker and plant our flag, take a graveyard and hold it, and capture a mine from whoever's sitting in it. Any of those, done well, is worth more to the General than a hundred dead Frostwolves." },
      },
      choices = {
        { text = "Which matters most?", next = "orders_most" },
        { text = "Can we turn to something else, Commander?", next = "BACK" },
      },
    },
    orders_most = {
      lines = {
        { id = "om_default", text = "The towers, because when they burn the Frostwolf generals lose their guard, and Drek'Thar loses his. The mines feed us, and the graveyards keep us coming, but the towers win wars." },
      },
      choices = {
        { text = "And if the Horde rushes past us?", next = "orders_rush" },
        { text = "Can we turn to something else, Commander?", next = "BACK" },
      },
    },
    orders_rush = {
      big = true,
      lines = {
        { id = "orr_default", text = "Then it becomes a race, and races are won by whoever's least afraid of losing. I'd rather we fought every yard, myself, but I've seen it done both ways." },
      },
      choices = {
        { text = "Fight for every yard. That's how soldiers win.", next = "BACK", reply = "My thinking exactly. Go and hold something, then.", fx = { align = { order = 1 } } },
        { text = "Forget the yards. Kill their general before they kill ours.", next = "BACK", reply = "Reckless, but not wrong. Just don't leave the General's bridge empty behind you.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind, Commander.", next = "BACK" },
      },
    },

    graveyards = {
      lines = {
        { id = "gy_default", text = "The Spirit Healers raise our fallen wherever our banner flies, and a soldier who rises near the front is a soldier back in the fight. Stormpike Graveyard, Stonehearth, Snowfall: take them and hold them." },
      },
      choices = {
        { text = "The Frostwolves have Spirit Healers too, I suppose.", next = "graveyards_horde" },
        { text = "I had something else on my mind, Commander.", next = "BACK" },
      },
    },

    human = {
      lines = {
        { id = "hu_default", text = "Not last I checked. The General's never held it against me. Ironforge needed officers who'd read a map without beer stains on it, and I needed a war that made sense, so here we both are." },
      },
      choices = {
        { text = "Does it make sense, though?", next = "human_sense" },
        { text = "Let me ask you about something else, Commander.", next = "BACK" },
      },
    },
    human_sense = {
      lines = {
        { id = "hs_default", text = "Better than fighting the Scourge in my own fields did, I can tell you that. Here the enemy has a face and a keep, and you can see where the line is." },
      },
      choices = { { text = "I have another question for you, Commander.", next = "BACK" } },
    },

    dying = {
      lines = {
        { id = "dy_default", text = "A great deal of dying, and you'll get back up at the graveyard and do it again, which is more than most soldiers in history could say. That's no excuse for carelessness, mind." },
      },
      choices = {
        { text = "I have another question for you, Commander.", next = "BACK" },
        { text = "I've died a few times already.", next = "BACK", reply = "So have most of us. Each time teaches you more than the ones who never fell. Back to the map.", when = { pvpRank = 3 } },
        { text = "The Light lifts the fallen, Commander. I'm not afraid.", next = "BACK", reply = "Good, though I'd still rather you came back on your own two feet.", when = { class = "PALADIN" } },
      },
    },
    graveyards_horde = {
      lines = {
        { id = "gh_default", text = "Same as ours, which makes a graveyard worth fighting over twice: once to take it, and once to keep their dead from rising on it. Snowfall's changed hands more often than I can count, so don't trust a flag there for long." },
      },
      choices = {
        { text = "How do you keep one, then?", next = "graveyards_hold" },
        { text = "I had something else on my mind, Commander.", next = "BACK" },
      },
    },
    graveyards_hold = {
      lines = {
        { id = "gd_default", text = "Leave three good soldiers on the flag and let the heroes chase glory elsewhere. Nobody sings about the soldier who stood on a hill all day, but the General notices, and so do his officers." },
      },
      choices = {
        { text = "Let me take this another way, Commander.", next = "BACK" },
      },
    },
    lordaeron = {
      lines = {
        { id = "lo_default", text = "The garrison at Hearthglen, before the Scarlets turned it into their fortress, and then the long road south when the plague took everything else. Most of the men I served with are in the Plaguelands still, and not resting." },
      },
      choices = {
        { text = "Do you ever think of going back?", next = "lordaeron_back" },
        { text = "Let\'s talk of something else.", next = "BACK" },
      },
    },
    lordaeron_back = {
      lines = {
        { id = "lb_default", text = "Every night, soldier, but there's nothing to go back to that the Forsaken or the Crusade haven't claimed. So I hold the Alterac line for Ironforge instead, and I tell myself it's the same war by another road." },
      },
      choices = {
        { text = "I had something else on my mind, Commander.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Every tower, bunker and graveyard in this valley, and who's holding it right now." } },
    background = { { id = "tp_bg", text = "A Lordaeron officer once, and the Stormpike Guard's now. The pay's worse but the cause is cleaner." } },
    advice = { { id = "tp_ad", text = "Follow the flags, soldier. Wherever a flag changes hands, that's where the war is." } },
    _none = { { id = "tp_none", text = "Not on my map, soldier. Ask me about the valley." } },
  },
}

-- Stormpike Quartermaster: sells the Guard's gear to those it trusts.
P:NPC {
  key = "bg_stormpike_qm", id = 12096, name = "Stormpike Quartermaster",
  bible = "bibles/alterac_valley.md", role = "quartermaster", tier = "service",
  communities = { "stormpike" }, temper = { "gruff" }, values = { "dutiful", "thrifty" },
  notices = { "reputation" },

  impression = {
    first = "He counts every buckle twice and trusts nobody until the Guard does.",
    third = "{name} browsed the Stormpike Quartermaster's stores in Dun Baldar.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, one o' the Guard's finest! I've counted the good racks twice this mornin', an' they're open tae ye." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. I'll sell ye what yer standin' allows an' no' a buckle more, an' I'll count it twice after ye've gone." },
    { id = "g_default", text = "Stores are open, soldier, though what I'll sell ye depends on what the Guard thinks o' ye." },
    { id = "g_honored", when = { reputation = { faction = "Stormpike Guard", min = "revered" } }, text = "Ah, one o' the Guard's best! Come, the good racks are open tae ye." },
  },

  start = "hello",
  nodes = {
    sqm_best1 = {
      lines = {
        { id = "sqm_best1_1", text = "Bandages, first an' always, then arrows, then anythin' warm. A soldier'll fight in cracked plate, but no' in wet boots, so I keep a whole crate o' wool socks under the counter, an' they go faster than the swords." },
      },
      choices = {
        { text = "Socks outsell swords?", next = "sqm_best2" },
        { text = "I have another question for you, quartermaster.", next = "BACK" },
      },
    },
    sqm_best2 = {
      lines = {
        { id = "sqm_best2_1", text = "Every week, an' I've stopped bein' surprised. The Alterac cold gets intae a body through the feet, an' a soldier wi' frozen toes cannae charge, no matter how fine his axe is." },
      },
      choices = {
        { text = "Wool socks win wars, then.", next = "sqm_best3" },
        { text = "I've stood in that snow. I'll take two pairs.", next = "sqm_best3", when = { minLevel = 51 } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    sqm_best3 = {
      lines = {
        { id = "sqm_best3_1", text = "Two pairs it is, an' wool socks win more o' this war than ye'll hear the General say in a speech. Mind, Murgot swears his plate's what keeps the lads alive, an' I let him think so, since he's a terrible temper when he's crossed." },
      },
      choices = {
        { text = "Your secret's safe. Something else.", next = "BACK" },
      },
    },
    sqm_led1 = {
      lines = {
        { id = "sqm_led1_1", text = "Aye, because a soldier who dies owin' the Guard money still owes it, an' I'm no' about tae chase a ghost for it. I cross them out an' say a word tae the Forge for each o' them, an' that's the account settled." },
      },
      choices = {
        { text = "That's kind of you.", next = "sqm_led2" },
        { text = "Do you ever cross out Frostwolves?", next = "sqm_led2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    sqm_led2 = {
      lines = {
        { id = "sqm_led2_1", text = "It's no' kindness, it's bookkeepin', an' there's a difference. Though I'll admit there's a few names on these pages I'd give a year's stock tae see uncrossed, an' they were good lads, every one." },
      },
      choices = {
        { text = "Then remember them. Back to other matters.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Stormpike Quartermaster, keeper o' the Guard's stores. Prove yerself tae the Stormpike an' my racks open up; until then, it's bandages an' the cheap stuff." },
        { id = "h_rep", when = { reputation = { faction = "Stormpike Guard", min = "exalted" } },
          text = "Exalted wi' the Guard! There's nothin' on my shelves ye cannae have, provided ye've the coin for it." },
      },
      again = {
        { id = "xh_again3", when = { reputation = { faction = "Stormpike Guard", min = "honored" } }, text = "Step up, friend o' the Guard. What'll it be?" },
        { id = "h_again", text = "Aye? Anythin' else?" },
        { id = "h_again2", text = "Make it quick, there's a line." },
      },
      choices = {
        { text = "How do I earn the Guard's trust?", next = "trust" },
        { text = "Where do your supplies come from?", next = "supplies" },
        { text = "What's the Stormpike expedition after?", next = "xwhy" },
        { text = "Who commands Dun Baldar?", next = "xcmd" },
        { text = "Do the Frostwolves have a claim to the valley?", next = "xclaim" },
        { text = "A Bronzebeard's honoured to serve here.", next = "xdwarf", when = { race = "Dwarf" } },
        { text = "What sells best when the fighting's heavy?", next = "sqm_best1" },
        { text = "Your ledger has more names crossed out than not.", next = "sqm_led1" },
        { text = "Just browsing.", next = "END" },
      },
    },
    trust = {
      lines = {
        { id = "tr_default", text = "Fight in the valley, finish what the Commander an' the others ask o' ye, an' kill Frostwolves when they're in front o' ye. The Guard notices, an' so does my ledger." },
      },
      choices = {
        { text = "And then the good gear?", next = "trust_gear" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    trust_gear = {
      lines = {
        { id = "tg_default", text = "Then the good gear, at a fair price, an' no' a copper less. I dinnae haggle, soldier, so dinnae try." },
      },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    supplies = {
      lines = {
        { id = "su_default", text = "Ironforge, mostly, up the long road through the mountains, an' whatever Irondeep Mine coughs up when the troggs leave it be. Some days the Frostwolves get the wagons first, so dinnae ask me for miracles." },
      },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    xwhy = {
      lines = { { id = "xwh_default", text = "Iron, relics, an' whatever the old dwarves left buried up here. The Stormpike are a clan o' delvers, an' the valley's full o' things worth diggin' for." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    xcmd = {
      narr = "He nods toward the keep's great hall, without looking up from the ledger.",
      lines = { { id = "xcm_default", text = "Vanndar Stormpike, an' a finer dwarf ye'll no' meet north o' Ironforge. He's got a temper on him, but he's never lost a fight he meant tae win." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    xclaim = {
      lines = { { id = "xcl_default", text = "The orcs say they've lived here since they fled their own kind, an' that might be true. But the valley's Khaz Modan's by right, an' we were here long before any orc." } },
      choices = {
        { text = "Then the valley's yours by right. Take it.", next = "BACK", reply = "Aye, that's what the Guard says, an' I'll say it too.", fx = { align = { order = 1 } } },
        { text = "They've lived here. Ancient claims mean little.", next = "BACK", reply = "Hmph. Dinnae say that too loud in Dun Baldar, friend.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xdwarf = {
      lines = { { id = "xdw_default", text = "An' the Guard's honoured tae have ye. Bring back a few Frostwolf hides, an' I'll see ye get somethin' better than the cheap shelf." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
  },

  topics = {
    vanndar = { { id = "xtp_vann", text = "Our commander, an' the best o' us. Follow him an' ye'll no' go far wrong." } },
    frostwolf = { { id = "xtp_frost", text = "Orcs an' wolves an' snow. They fight hard, I'll give them that." } },
   
    knows = { { id = "tp_knows", text = "Every crate an' buckle in Dun Baldar, an' who owes me for which." } },
    _none = { { id = "tp_none", text = "Is it on my shelves? No? Then I've no idea." } },
  },
}

-- Murgot Deepforge: Dun Baldar's smith, who turns armor scraps into better gear for the Guard.
P:NPC {
  key = "bg_murgot", id = 13257, name = "Murgot Deepforge",
  bible = "bibles/alterac_valley.md", role = "blacksmith", tier = "quest",
  communities = { "stormpike" }, temper = { "gruff", "cheerful" }, values = { "industrious", "proud" },
  notices = { "class" },

  impression = {
    first = "Soot to the elbows, he talks to his anvil more kindly than to most soldiers.",
    third = "{name} brought armor scraps to Murgot Deepforge at the forge of Dun Baldar.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Och, there's my favourite {g:lad|lass}! The forge has missed ye, an' so have I, an' I've a new pile o' scraps tae show ye." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Bah. Mind the sparks, an' bring me scraps or get out o' the light." },
    { id = "g_default", text = "Stand back from the sparks, {g:lad|lass}! Ye've brought me scraps, I hope, for I'm runnin' low." },
    { id = "g_back", when = { metBefore = true }, text = "Come in out o' the snow! The forge remembers ye, an' its smith hasnae forgotten either." },
    { id = "g_scraps", when = { questActive = 7223 }, text = "Armor scraps off the dead Frostwolves, {g:lad|lass}, as many as ye can carry. Their gear's thick, an' I can use every bit." },
  },

  notice = {
    { id = "n_plate", cat = "class", when = { class = { "WARRIOR", "PALADIN" } },
      text = "Now that's a set o' plate that's seen use! Bring it by after, an' I'll tell ye where it's thinnin'." },
  },

  start = "hello",
  nodes = {
    w2_apprentice = {
      lines = {
        { id = "w2_apprentice_l", text = "A young Stormpike lass named Brenna, who came up from Ironforge wi' the last supply wagon. She's strong in the arm an' weak in the patience, an' she's burned her eyebrows off twice, which is twice fewer than I did at her age." },
      },
      choices = {
        { text = "Is she any good?", next = "w2_apprentice2" },
        { text = "I have another question for you, Murgot.", next = "BACK" },
      },
    },
    w2_apprentice2 = {
      lines = {
        { id = "w2_apprentice2_l", text = "She will be. She hammers like she's angry at the iron, an' iron doesnae mind bein' shouted at, so long as ye hit it true. Give her ten years an' she'll be better than Regzar, an' I'll tell him so tae his face." },
      },
      choices = {
        { text = "Let's speak of something else, Murgot.", next = "BACK" },
      },
    },
    mur_reg1 = {
      lines = {
        { id = "mur_reg1_1", text = "Meet him? I'd like tae see his forge, an' then break it over his head, but aye, I'd like tae meet him first. His iron's crude, but his edges are sharp, an' I can tell from the scraps that he knows what he's doin'." },
      },
      choices = {
        { text = "Smiths respect each other's work.", next = "mur_reg2" },
        { text = "I'd like to talk about something else, Murgot.", next = "BACK" },
      },
    },
    mur_reg2 = {
      lines = {
        { id = "mur_reg2_1", text = "That they do, even across a battle line. If the war ever ended, I'd buy him a drink an' argue about tempering until the barrel ran dry, an' I'd win, mind, but I'd enjoy losin' the first few rounds." },
      },
      choices = {
        { text = "That's an unexpected wish.", next = "mur_reg3" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    mur_reg3 = {
      lines = {
        { id = "mur_reg3_1", text = "It's no' that unexpected, {g:lad|lass}, for a smith's the same everywhere, whatever colour his skin. We're all just folk who like hittin' hot things, an' the war is a poor excuse for no' sharin' a drink." },
      },
      choices = {
        { text = "Let me ask you about something else, then.", next = "BACK" },
      },
    },
    mur_hot1 = {
      lines = {
        { id = "mur_hot1_1", text = "Coal from Irondeep Mine, when we hold it, an' charcoal from the pine woods when we dinnae. The wind off the peaks would freeze the bellows solid if I let it, so I've built the walls thick an' sleep beside the anvil on the worst nights." },
      },
      choices = {
        { text = "You sleep by the anvil?", next = "mur_hot2" },
        { text = "A dwarf forge never goes cold.", next = "mur_hot2", when = { race = "Dwarf" } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    mur_hot2 = {
      lines = {
        { id = "mur_hot2_1", text = "Right ye are, an' it's the warmest bed in Dun Baldar, though it's hard on the back. The General's offered me a proper cot more than once, an' I've told him a smith who lets his fire die isnae a smith at all." },
      },
      choices = {
        { text = "A fair answer. Back to other matters.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Murgot Deepforge, smith tae the Stormpike Guard. Bring me the armor scraps off fallen Frostwolves an' I'll beat them intae somethin' better for our own lads, an' that's a trade I like." },
        { id = "h_dwarf", when = { race = "Dwarf" },
          text = "A fellow dwarf! Ye know the smell o' a proper forge, then, an' ye'll know mine's the hottest in the valley." },
        { id = "h_more", tags = { "news" }, when = { questDone = 7223 },
          text = "Them scraps ye brought were good iron, an' there's more where they came from. I'll take every load ye carry." },
      },
      again = {
        { id = "h_again", text = "Make it quick; there's a cartload o' Frostwolf scrap cooling on the anvil, an' it sulks when it's cold." },
        { id = "h_again2", text = "Aye, aye, out wi' it." },
      },
      choices = {
        { text = "What do you do with Frostwolf scraps?", next = "scraps" },
        { text = "You make more than armor, I hear.", next = "upgrades" },
        { text = "How long have you been in this valley?", next = "valley" },
        { text = "Do you know smithing, Murgot? Real smithing?", next = "smith", when = { class = { "WARRIOR", "PALADIN" } } },
        { text = "You'd like to meet Smith Regzar, I'd guess.", next = "mur_reg1" },
        { text = "How do you keep a forge hot in this snow?", next = "mur_hot1" },
        { text = "Who works the forge with you?", next = "w2_apprentice" },
        { text = "Keep the fire hot, smith.", next = "END" },
      },
    },

    scraps = {
      lines = {
        { id = "sc_default", text = "Melt them down, sort the good from the rubbish, an' it all goes intae the Guard's gear. Orcish iron's crude but there's plenty of it, an' I'd rather it on our backs than theirs." },
      },
      choices = {
        { text = "Wearing the enemy's armor seems wrong.", next = "scraps_wrong" },
        { text = "Can we turn to something else, Murgot?", next = "BACK" },
      },
    },
    scraps_wrong = {
      big = true,
      lines = {
        { id = "sw_default", text = "Wrong? It's iron, {g:lad|lass}, an' iron doesnae care who it's served. Mind, some o' the lads feel like ye do, an' I don't tell them where their buckles came from." },
      },
      choices = {
        { text = "Take what the dead don't need. That's war.", next = "BACK", reply = "Aye, an' the dead have never once complained about it.", fx = { align = { light = -1 } } },
        { text = "The dead deserve respect, even Frostwolf dead.", next = "BACK", reply = "Fair, fair. I'll say a word over the next load, if it makes ye feel better.", fx = { align = { light = 1 } } },
        { text = "Can we turn to something else, Murgot?", next = "BACK" },
      },
    },

    upgrades = {
      lines = {
        { id = "up_default", text = "When enough scraps come in, I can outfit the Guard's own troops in better plate, an' the bunkers fight harder for it. The more ye bring, the tougher our lads get, an' the Frostwolves will notice it." },
      },
      choices = {
        { text = "Then I'll bring you more.", next = "BACK", fx = { affinity = 1 } },
        { text = "I had something else on my mind, Murgot.", next = "BACK" },
      },
    },

    valley = {
      lines = {
        { id = "va_default", text = "Since the Expedition came up, an' I carried the first anvil myself, on my back, through the pass. My knees havenae forgiven me yet." },
      },
      choices = {
        { text = "You carried an anvil through the mountains?", next = "valley_anvil" },
        { text = "Let me ask you about something else, Murgot.", next = "BACK" },
      },
    },
    valley_anvil = {
      lines = {
        { id = "vn_default", text = "Well, half o' one, an' Regzar's lot stole the other half in the first raid, or so I tell the young ones. The truth's duller, but it doesnae make as good a story." },
      },
      choices = { { text = "I have another question for you, Murgot.", next = "BACK" } },
    },

    smith = {
      lines = {
        { id = "sm_default", text = "Real smithin'? I was beatin' iron in Ironforge's Great Forge while yer grandparents were learnin' tae walk. Mind yer tongue near the fire, {class}." },
      },
      choices = { { text = "Let me take this another way, Murgot.", next = "BACK" } },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Iron, fire an' the fit o' armor. Everythin' else is someone else's business." } },
    background = { { id = "tp_bg", text = "A smith o' the Great Forge, before Vanndar asked for one who didnae mind the cold." } },
    _none = { { id = "tp_none", text = "Cannae hear ye over the anvil. Ask me about iron." } },
  },
}

-- Prospector Stonehewer: inside the valley, sends Stormpike soldiers to raid Coldtooth Mine.
P:NPC {
  key = "bg_stonehewer", id = 13816, name = "Prospector Stonehewer",
  bible = "bibles/alterac_valley.md", role = "questgiver", tier = "quest",
  communities = { "stormpike" }, temper = { "cheerful", "greedy" }, values = { "industrious", "curious" },
  notices = { "race" },

  impression = {
    first = "She sees the valley as a ledger of ore, and the war as a delay.",
    third = "{name} spoke with Prospector Stonehewer about the mines of Alterac Valley.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ye're back, {g:lad|lass}, an' I'm right glad o' it! Ye carry crates better than anybody in the Guard, I swear." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ye again? Fetch crates or get out o' the way, for I've a mine tae see to." },
    { id = "g_default", text = "Ye've the look o' someone who could carry a crate! Come here, come here, I've work for ye." },
    { id = "g_back", when = { metBefore = true }, text = "Back for more crates? Good; the mines havenae run dry yet." },
    { id = "g_cold", when = { questActive = 6982 }, text = "Coldtooth's supplies, {g:lad|lass}, from the mine down south. The Frostwolves will no' miss what they don't know they've lost." },
  },

  start = "hello",
  nodes = {
    w2_seams = {
      lines = {
        { id = "w2_seams_l", text = "Every vein o' iron an' copper in the valley, an' a few o' silver I've told nobody about. There's a seam under Stonehearth Outpost that runs right intae the mountain, an' if this war ever ends, I'll be the first tae dig it." },
      },
      choices = {
        { text = "Does the General know?", next = "w2_seams2" },
        { text = "Let's speak of something else, Prospector.", next = "BACK" },
      },
    },
    w2_seams2 = {
      lines = {
        { id = "w2_seams2_l", text = "He knows I've a map. He doesnae know what's on it, an' he's polite enough no' tae ask. A general fights for land. A prospector fights for what's under it. Vanndar an' me get on fine because we want different halves o' the same hill." },
      },
      choices = {
        { text = "I have another question for you, Prospector.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Prospector Stonehewer, an' I came up here tae find iron, no' tae fight a war. Still, there's two mines in this valley an' the Frostwolves are sittin' on one o' them, so there's crates tae be taken." },
        { id = "h_dwarf", when = { race = "Dwarf" },
          text = "Ah, a dwarf! Ye'll know a good seam when ye smell it, an' Coldtooth's got a fine one wasted on kobolds an' orcs." },
        { id = "h_done", tags = { "news" }, when = { questDone = 6982 },
          text = "Them Coldtooth crates were a treat, an' the Quartermaster's been smilin' since, which I didnae think he could do." },
      },
      again = {
        { id = "h_again", text = "Somethin' else? Be quick; I've crates tae count, an' the Quartermaster swears there's one missin'." },
        { id = "h_again2", text = "Aye, go on." },
      },
      choices = {
        { text = "The Frostwolves were in this valley first, weren't they?", next = "st_first" },
        { text = "Tell me about the mines.", next = "mines" },
        { text = "What's in those supply crates?", next = "crates" },
        { text = "You seem more interested in ore than war.", next = "ore" },
        { text = "Didn't I see you at the valley's gate?", next = "gate" },
        { text = "A gnome could rig you a drill that triples your yield.", next = "gnome", when = { race = "Gnome" } },
        { text = "What's on that map of seams you keep?", next = "w2_seams" },
        { text = "I'll get you your crates.", next = "END" },
      },
    },

    st_first = {
      lines = {
        { id = "stf_default", narr = "He tugs at his beard and squints toward the snowy south end of the valley.", text = "True enough, an' before them the trolls, an' before them the giants, an' before all of 'em the rock itself. Nobody's first in a mountain, friend. The Stormpike came for what's under it, an' we'll not leave it lyin' for orcs who don't even mine." },
      },
      choices = {
        { text = "So it's all about the ore?", next = "st_fi_ore" },
        { text = "Have you ever met a Frostwolf?", next = "st_fi_met" },
        { text = "Whoever works the land has the better claim.", next = "st_fi_work", fx = { align = { honor = -1 } } },
        { text = "They were here first. That should count for something.", next = "st_fi_count", fx = { align = { honor = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    st_fi_ore = {
      lines = {
        { id = "stfo_default", text = "The ore, an' the relics, an' the old dwarven halls the General's been dreamin' of. But mostly the ore. Ironforge eats iron like a bear eats honey, an' this valley's got more veins than a dwarf's nose." },
      },
      choices = {
        { text = "Ha. Fair enough.", next = "BACK", reply = "Now, there's crates o' it waitin'. Lend a hand?", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    st_fi_met = {
      lines = {
        { id = "stfm_default", text = "Once, on a bad winter night. An old orc with a white wolf came across one o' my miners half dead in the snow, an' carried him to our gate, an' left without a word. I think about that more than I'd like." },
      },
      choices = {
        { text = "That's not what I expected.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    st_fi_work = {
      lines = {
        { id = "stfw_default", narr = "He grins and slaps you on the shoulder.", text = "Now that's a miner's answer! Ye should come work the seams with us. Pay's poor, but the stew's hot an' the company's loud." },
      },
      choices = {
        { text = "I'll think about it.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    st_fi_count = {
      lines = {
        { id = "stfc_default", text = "Maybe it does. I'm a prospector, no' a judge. But I'll tell ye, the General doesnae ask my opinion on such things, an' I've learned not to give it unless the ale's flowin'." },
      },
      choices = {
        { text = "Fair enough.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    mines = {
      lines = {
        { id = "mi_default", text = "Irondeep, up near us, where the troggs crawl out o' the deep, an' Coldtooth, down by the Frostwolves, full o' kobolds. Whoever holds a mine gets its supplies, an' supplies win wars as surely as axes." },
      },
      choices = {
        { text = "Troggs this far north?", next = "mines_troggs" },
        { text = "Let's speak of something else, Prospector.", next = "BACK" },
      },
    },
    mines_troggs = {
      lines = {
        { id = "mt_default", text = "Troggs everywhere we dig, these days, Uldaman an' Gnomeregan an' now here. Some o' the Explorers' League folk say they're tied tae the old relics somehow, an' I say they're a nuisance either way." },
      },
      choices = {
        { text = "Maybe we should stop digging so deep.", next = "mines_deep" },
        { text = "I have another question for you, Prospector.", next = "BACK" },
      },
    },
    mines_deep = {
      big = true,
      lines = {
        { id = "md_default", text = "Stop diggin'? Ye might as well ask a dwarf tae stop breathin'. Mind, every time we go deeper somethin' comes up tae meet us, an' I've started tae wonder about that." },
      },
      choices = {
        { text = "Dig. Whatever's down there belongs to Ironforge.", next = "BACK", reply = "Aye, dig it is, an' the King would say the same.", fx = { align = { order = 1 } } },
        { text = "Some things are buried for a reason. Leave them.", next = "BACK", reply = "Ye sound like an old priest, {g:lad|lass}, but I'll no' say ye're wrong.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else, Prospector.", next = "BACK" },
      },
    },

    crates = {
      lines = {
        { id = "cr_default", text = "Ore, tools, food, whatever the miners haul up an' pack away. Bring Coldtooth's crates back tae me an' it's theirs no more, it's ours." },
      },
      choices = {
        { text = "And who gets the crates once they're here?", next = "crates_who" },
        { text = "I'd like to talk about something else, Prospector.", next = "BACK" },
      },
    },

    ore = {
      lines = {
        { id = "or_default", text = "Course I am! The war's the General's business. Mine's what's under the snow, an' when the fightin's done, someone'll still need tae dig it out." },
      },
      choices = {
        { text = "You've already staked claims for after the war, haven't you?", next = "ore_claims" },
        { text = "Let's speak of something else, Prospector.", next = "BACK" },
      },
    },

    gate = {
      lines = {
        { id = "ga_default", text = "Ye might have; I'm up an' down that road more than the supply wagons. The gate's for gettin' soldiers in, though, an' in here's where the ore is." },
      },
      choices = { { text = "Let's speak of something else, Prospector.", next = "BACK" } },
    },
    crates_who = {
      lines = {
        { id = "cw_default", text = "The Stormpike Quartermaster takes the lot an' doles it out, an' Murgot Deepforge at the forge grumbles that he never sees enough iron. Between the two o' them, I'm the most popular dwarf in Dun Baldar, an' it's no' for my singin'." },
      },
      choices = {
        { text = "Does the Guard pay you for them?", next = "crates_pay" },
        { text = "Let me ask you about something else, Prospector.", next = "BACK" },
      },
    },
    crates_pay = {
      lines = {
        { id = "cp_default", text = "Pay? The General pays in thanks an' the odd slap on the back, {g:lad|lass}. My reward's the seam itself, once the orcs are gone an' the kobolds are cleared out o' Coldtooth." },
      },
      choices = {
        { text = "Somethin' else, then.", next = "BACK" },
      },
    },
    ore_claims = {
      lines = {
        { id = "oc_default", text = "Ha! Caught me. I've a map wi' every seam marked, an' my name's on half o' them in pencil, which is near as good as ink in this cold. Don't tell the General, for he thinks I'm here for king an' country." },
      },
      choices = {
        { text = "Your secret's safe with me.", next = "BACK", reply = "Good {g:lad|lass}! There'll be a crate in it for ye someday, or a kind word at least." },
        { text = "Let me take this another way, Prospector.", next = "BACK" },
      },
    },
    gnome = {
      lines = {
        { id = "gn_default", text = "Triples it, does it? I've heard that afore, from a gnome who's still pickin' gears out o' his beard. Mind, if yer drill works, I'd split the first cart wi' ye, an' I've no' said that tae anyone since Gnomeregan went sour." },
      },
      choices = {
        { text = "Let\'s talk of something else.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Ore, seams, mines an' how much a crate weighs. That's my whole trade." } },
    _none = { { id = "tp_none", text = "Does it have ore in it? No? Then I cannae help ye." } },
  },
}

-- Arch Druid Renferal: summons Ivus the Forest Lord from Storm Crystals the Guard gathers.
P:NPC {
  key = "bg_renferal", id = 13442, name = "Arch Druid Renferal", gender = "female",
  bible = "bibles/alterac_valley.md", role = "questgiver", tier = "quest",
  communities = { "stormpike", "cenarion" }, temper = { "calm", "stern" }, values = { "balance", "wise" },
  notices = { "class", "race" },

  impression = {
    first = "A Kaldorei druid among dwarves, she speaks of the valley as a wound in the wild.",
    third = "{name} spoke with Arch Druid Renferal about Ivus the Forest Lord.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ishnu-alah, friend, and welcome back. The forests of the valley remember you, and I have not forgotten you either." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Elune brings you back. Bring me crystals or bring me silence, for the valley is loud enough already." },
    { id = "g_default", text = "Ishnu-alah, traveler. The valley is loud with steel, but the old forests here are still listening." },
    { id = "g_back", when = { metBefore = true }, text = "So you come again. Have you brought the crystals, or only more questions?" },
    { id = "g_crystal", when = { questActive = 7386 }, text = "The storm crystals, gathered from the fallen Frostwolves. Each one carries the strength Ivus needs to answer." },
  },

  notice = {
    { id = "n_druid", cat = "class", when = { class = "DRUID" },
      text = "You walk these drifts as one of the Circle, druid, so you can feel it too, the forest lord stirring beneath the snow." },
  },

  start = "hello",
  nodes = {
    w2_beasts = {
      lines = {
        { id = "w2_beasts_l", text = "They flee to the high slopes, the rams and the bears both, and they wait. The wolves the Frostwolves ride are another matter. They are bred for war, and I grieve for them, for they never knew another life." },
      },
      choices = {
        { text = "Could they be freed?", next = "w2_beasts2" },
        { text = "Can we turn to something else, Arch Druid?", next = "BACK" },
      },
    },
    w2_beasts2 = {
      lines = {
        { id = "w2_beasts2_l", text = "Perhaps, if the orcs released them, but the wolves would only follow them home. They are bound by love as much as by leash. I have seen a frost wolf lie down beside its fallen rider and refuse to rise, and I did not have the heart to move it." },
      },
      choices = {
        { text = "Let me take this another way, Arch Druid.", next = "BACK" },
      },
    },
    ren_dw1 = {
      lines = {
        { id = "ren_dw1_1", text = "I have stopped expecting them to. They see a druid as a healer who talks to trees, and that is useful enough, but they do not hear what the valley says when the snow is red." },
      },
      choices = {
        { text = "What does it say?", next = "ren_dw2" },
        { text = "Can we turn to something else, Arch Druid?", next = "BACK" },
      },
    },
    ren_dw2 = {
      lines = {
        { id = "ren_dw2_1", text = "That it is tired. The mountains have seen dragons and trolls and the old dwarves come and go, and now it watches two armies spill blood into its streams every day. A forest can bear a great deal, but not without end." },
      },
      choices = {
        { text = "Then why stay and fight?", next = "ren_dw3" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    ren_dw3 = {
      lines = {
        { id = "ren_dw3_1", text = "Safe and deaf in Darnassus, or here and listening: I know which I would choose. The valley will suffer whether I stand here or not, and it is better that someone who can hear it stands among the soldiers." },
      },
      choices = {
        { text = "That's a heavy choice. Something else.", next = "BACK" },
      },
    },
    ren_pea1 = {
      lines = {
        { id = "ren_pea1_1", text = "Quiet and white, with the pines heavy with snow and the streams running clear. I have seen it so for a few hours at dawn, before the horns sound, and in those hours I remember why I came." },
      },
      choices = {
        { text = "Do you think peace will come?", next = "ren_pea2" },
        { text = "I'm a druid. I've felt that quiet too.", next = "BACK", reply = "You know how rare it is here, then. Hold onto it, druid; the valley will need it when the fighting ends.", when = { class = "DRUID" } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    ren_pea2 = {
      lines = {
        { id = "ren_pea2_1", text = "Not soon, and not by any treaty, I fear. But the valley is patient, and it will still be here when both the Stormpike and the Frostwolves have gone, and perhaps then it will rest." },
      },
      choices = {
        { text = "That's a long patience. Back to other matters.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I am Renferal, Arch Druid, and I stand with the Stormpike for my own reasons. Bring me the storm crystals the Frostwolves carry, and when there are enough, I will call Ivus the Forest Lord to fight beside us." },
        { id = "h_nelf", when = { race = "NightElf" },
          text = "A sister of Elune, so far from Ashenvale. You know what it costs me to ask an ancient to make war, and you know I would not ask lightly." },
        { id = "h_ivus", tags = { "news" }, when = { questDone = 6881 },
          text = "Ivus walked because of you, and the Frostwolves will remember his footsteps for a long time." },
      },
      again = {
        { id = "h_again", text = "Speak, and I will listen as the grove listens." },
        { id = "h_again2", text = "Something else troubles you? The snow is patient, and I have learned to be patient with it." },
      },
      choices = {
        { text = "Who is Ivus the Forest Lord?", next = "ivus" },
        { text = "What are the storm crystals?", next = "crystals" },
        { text = "A druid fighting for dwarves?", next = "why" },
        { text = "I walk the Dream's path too, Arch Druid.", next = "druid", when = { class = "DRUID" } },
        { text = "The dwarves don't seem to understand you.", next = "ren_dw1" },
        { text = "What does this valley look like in peace?", next = "ren_pea1" },
        { text = "What do the animals of the valley do in the fighting?", next = "w2_beasts" },
        { text = "Elune keep you, Arch Druid.", next = "END" },
      },
    },

    ivus = {
      lines = {
        { id = "iv_default", text = "An ancient of the forest, old and slow and patient, who sleeps in the green places of these mountains. When he wakes and walks, the earth itself fights for whoever called him." },
      },
      choices = {
        { text = "And the Frostwolves have their own spirit?", next = "ivus_lok" },
        { text = "Let's speak of something else, Arch Druid.", next = "BACK" },
      },
    },
    ivus_lok = {
      lines = {
        { id = "il_default", text = "Lokholar, the Ice Lord, an elemental of the winter that their shaman wake with the blood of our fallen. Where Ivus walks, the forest wakes, and where Lokholar walks, everything freezes." },
      },
      choices = {
        { text = "Using spirits for war seems dangerous.", next = "ivus_danger" },
        { text = "Let me ask you about something else, Arch Druid.", next = "BACK" },
      },
    },
    ivus_danger = {
      big = true,
      lines = {
        { id = "id_default", text = "Very, and I do not do it gladly, for an ancient is not a weapon. But the Frostwolves have already woken the Ice Lord, and I will not let the cold walk unopposed." },
      },
      choices = {
        { text = "The forest should not be bent to war at all.", next = "BACK", reply = "Malfurion would agree with you, and perhaps one day so will I.", fx = { align = { light = 1 } } },
        { text = "Use every power we have. The enemy does.", next = "BACK", reply = "That is the reasoning that drove the Highborne to ruin, but it is also why I am here.", fx = { align = { light = -1 } } },
        { text = "Let me take this another way, Arch Druid.", next = "BACK" },
      },
    },

    crystals = {
      lines = {
        { id = "cy_default", text = "Shards of the storm that gather in the Frostwolves' totems and on their dead, full of the valley's wild power. A great many of them are needed, for Ivus does not wake for a trickle." },
      },
      choices = { { text = "Let's speak of something else, Arch Druid.", next = "BACK" } },
    },

    why = {
      lines = {
        { id = "wh_default", text = "I do not fight for dwarves, I fight for the Alliance, and the Alliance's cause here happens to wear a beard. And the Frostwolves have bent this valley's spirits to their will, which I cannot ignore." },
      },
      choices = { { text = "I had something else on my mind, Arch Druid.", next = "BACK" } },
    },

    druid = {
      lines = {
        { id = "dr_default", text = "You will understand what I cannot say to the dwarves: that this valley hurts, and that every battle opens the wound a little wider. Walk gently, even here." },
      },
      choices = { { text = "I'd like to talk about something else, Arch Druid.", next = "BACK" } },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "The spirits of these mountains, the ancients asleep in them, and the cost of waking either." } },
    background = { { id = "tp_bg", text = "A druid of the Cenarion Circle, trained in Moonglade, who came north when the Alliance asked." } },
    _none = { { id = "tp_none", text = "That is beyond the forest's concern, and mine." } },
  },
}

-- Sergeant Durgen Stormpike: leads the Stormpike Ram Riders.
P:NPC {
  key = "bg_durgen", id = 13777, name = "Sergeant Durgen Stormpike",
  bible = "bibles/alterac_valley.md", role = "questgiver", tier = "quest",
  communities = { "stormpike" }, temper = { "gruff", "proud" }, values = { "loyal", "brave" },
  notices = { "class" },

  impression = {
    first = "He smells of ram and rides like he was born in the saddle.",
    third = "{name} spoke with Sergeant Durgen Stormpike about the Stormpike Ram Riders.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Hah, there's the {g:lad|lass} the rams like! The rams have missed ye, an' I've missed ye too, though I'll deny it if ye tell anyone." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Aye, I see ye. Mind the rams, they bite, an' mind yer manners while ye're at it." },
    { id = "g_default", text = "Mind the rams, {g:lad|lass}, they bite! Ye here tae help me fill these stables?" },
    { id = "g_back", when = { metBefore = true }, text = "Back again! The rams have missed ye, which is more than they've ever said about me." },
    { id = "g_stables", when = { questActive = 7027 }, text = "The Alterac rams are out in the hills, wild an' angry. Tame one an' bring it back here tae the stables." },
  },

  notice = {
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "Ach, there's a bow on yer back! Ye'll know how tae talk tae a beast, then, which is half the trick wi' a ram." },
  },

  start = "hello",
  nodes = {
    w2_best = {
      lines = {
        { id = "w2_best_l", text = "Old Grimtusk, a Dun Morogh ram wi' a horn broke off at the tip. He carried me intae three charges at the Frostwolf lines an' brought me home from all three, an' he bit every officer who ever tried tae pat him." },
      },
      choices = {
        { text = "What happened to him?", next = "w2_best2" },
        { text = "I have another question for you, Sergeant.", next = "BACK" },
      },
    },
    w2_best2 = {
      lines = {
        { id = "w2_best2_l", text = "He's put out tae pasture in Dun Morogh, fat an' grumpy. My cousin writes me that he still bites the postman. I'll ride him one more time before he goes, if this war ever gives me leave." },
      },
      choices = {
        { text = "I'd like to talk about something else, Sergeant.", next = "BACK" },
      },
    },
    dur_tr1 = {
      lines = {
        { id = "dur_tr1_1", text = "Slowly, wi' a sack o' oats in one hand an' a stout shield in the other. A wild ram from these hills doesnae want tae be ridden, an' it'll tell ye so wi' its horns, usually right where ye sit." },
      },
      choices = {
        { text = "How long does it take?", next = "dur_tr2" },
        { text = "I'd like to talk about something else, Sergeant.", next = "BACK" },
      },
    },
    dur_tr2 = {
      lines = {
        { id = "dur_tr2_1", text = "A month for a good one, a season for a stubborn one, an' some never come round at all. The ones that never come round, I keep anyway, for they're the best fighters when ye point them at an orc." },
      },
      choices = {
        { text = "Stubborn rams for stubborn dwarves.", next = "dur_tr3" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    dur_tr3 = {
      lines = {
        { id = "dur_tr3_1", text = "Ha! Ye've the right o' it there, {g:lad|lass}. The General says the Ram Riders an' their mounts are the most bull-headed soldiers in the Guard, an' I take it as the finest compliment I've ever had." },
      },
      choices = {
        { text = "I have another question for you, then.", next = "BACK" },
      },
    },
    dur_wolf1 = {
      lines = {
        { id = "dur_wolf1_1", text = "That's so. A frost wolf's faster than a ram on the flat, but a ram's surer on the slopes. We fight them in the hills where we can, an' leave the open snow tae them, an' that's kept us alive this long." },
      },
      choices = {
        { text = "Have you ever lost a ram to a wolf?", next = "dur_wolf2" },
        { text = "I've ridden a ram in Dun Morogh.", next = "BACK", reply = "Then ye know what a good ram's worth. Here the wolves take too many, an' I carve every name on the stable post.", when = { race = { "Dwarf", "Gnome" } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    dur_wolf2 = {
      lines = {
        { id = "dur_wolf2_1", text = "Too many tae count, an' every one hurts like losin' a friend. I name them all, an' I carve the names on the stable post, an' there's no' much room left on that post now." },
      },
      choices = {
        { text = "Then carve a new post. Back to other matters.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Sergeant Durgen Stormpike, Ram Rider commander, though my stables are a sorry sight right now. Bring me wild rams an' Frostwolf hides for harnesses, an' I'll have a cavalry chargin' down that valley." },
        { id = "h_dwarf", when = { race = "Dwarf" },
          text = "A dwarf who'll know a ram when ye see one! Ye've ridden in Dun Morogh, I'll wager, an' ye'll find these Alterac beasts a sight meaner." },
        { id = "h_harness", tags = { "news" }, when = { questActive = 7026 },
          text = "Frostwolf hides, soldier, from the wolves they ride. Their own beasts will make our harnesses, an' I find that fittin'." },
      },
      again = {
        { id = "h_again", text = "Aye? Out wi' it; the rams are waitin', an' they're no' a patient lot." },
        { id = "h_again2", text = "Louder, if ye would, for I'm half deaf from the bleatin'." },
      },
      choices = {
        { text = "How do you tame a wild Alterac ram?", next = "du_tame" },
        { text = "Why are the stables empty?", next = "stables" },
        { text = "What are the Ram Riders?", next = "riders" },
        { text = "Are you kin to the General?", next = "kin" },
        { text = "I can tame a beast, Sergeant.", next = "hunter", when = { class = "HUNTER" } },
        { text = "How do you train a wild Alterac ram?", next = "dur_tr1" },
        { text = "Your ram riders face the Frostwolf wolves.", next = "dur_wolf1" },
        { text = "What's the best ram you ever rode?", next = "w2_best" },
        { text = "I'll find your rams.", next = "END" },
      },
    },

    du_tame = {
      lines = {
        { id = "dut_default", narr = "He rubs a bruise on his forearm and laughs.", text = "Carefully, an' with a lot o' bruises. A wild ram's got a head like an anvil an' a temper to match. Ye can break 'em with rope an' hunger, the old way, or ye can sit in the snow with 'em till they decide ye're harmless. Takes days, that." },
      },
      choices = {
        { text = "Which way do you do it?", next = "du_ta_which" },
        { text = "Does a tamed ram stay loyal?", next = "du_ta_loyal" },
        { text = "Break them. A war mount must obey.", next = "du_ta_break", fx = { align = { order = 1 } } },
        { text = "Earn their trust. A willing ram fights harder.", next = "du_ta_trust", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    du_ta_which = {
      lines = {
        { id = "dutw_default", text = "The snow way, mostly. Me da broke 'em with rope, an' half his rams threw riders at the worst moment. Mine might be slower tae train, but they've never once dropped a dwarf in front o' a Frostwolf." },
      },
      choices = {
        { text = "That's worth the bruises.", next = "BACK", reply = "Every one o' them, aye. Now go fetch me a ram!", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    du_ta_loyal = {
      lines = {
        { id = "dutl_default", text = "To the death, if ye've earned it. I've seen a ram stand over a fallen rider an' butt every orc that came near till help arrived. Ye don't get that from a beast ye've starved into line." },
      },
      choices = {
        { text = "That's remarkable.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    du_ta_break = {
      lines = {
        { id = "dutb_default", narr = "He shakes his head slowly.", text = "Ye sound like me da. It works, mostly. But a ram that obeys out o' fear will run the first time somethin' scarier comes along, an' there's plenty scarier than me in this valley." },
      },
      choices = {
        { text = "Fair point.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    du_ta_trust = {
      lines = {
        { id = "dutt_default", text = "Now ye're talkin' like a proper ram-rider! Come, I'll show ye how tae sit in the snow without freezin' yer backside off. It's a skill, believe it or not." },
      },
      choices = {
        { text = "Show me.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    stables = {
      lines = {
        { id = "st_default", text = "The Frostwolves killed half my mounts in the last push, an' the rest got loose in the snow. There's wild Alterac rams in the hills that'll do, if ye can tame one without losin' a hand." },
      },
      choices = {
        { text = "Killing the mounts was a cowardly thing.", next = "stables_cowardly" },
        { text = "I had something else on my mind, Sergeant.", next = "BACK" },
      },
    },
    stables_cowardly = {
      big = true,
      lines = {
        { id = "sc_default", text = "Cowardly or clever, depends who ye ask, an' I'll grant it slowed us right down. I'd have done the same tae their wolves, if I'm honest." },
      },
      choices = {
        { text = "Then do it. Kill their wolves and slow them.", next = "BACK", reply = "Hah, ye've a cold heart for a {race}, but ye'll do well up here.", fx = { align = { honor = -1 } } },
        { text = "Beasts don't choose sides. Fight the riders, not the mounts.", next = "BACK", reply = "Fair words, an' I'll try tae keep them, though I'll no' promise.", fx = { align = { honor = 1 } } },
        { text = "I'd like to talk about something else, Sergeant.", next = "BACK" },
      },
    },

    riders = {
      lines = {
        { id = "ri_default", text = "Stormpike dwarves on ram-back, chargin' through the Frostwolf lines wi' axes swingin'. When the stables are full an' the harnesses made, I'll lead them out, an' the snow'll shake." },
      },
      choices = { { text = "I have another question for you, Sergeant.", next = "BACK" } },
    },

    kin = {
      lines = {
        { id = "ki_default", text = "We're all Stormpikes up here, by clan if no' by close blood, an' the General's never asked me tae prove it. I'll say he's a fine dwarf an' leave the family tree tae the scribes." },
      },
      choices = { { text = "Let's speak of something else, Sergeant.", next = "BACK" } },
    },

    hunter = {
      lines = {
        { id = "hu_default", text = "Then ye're more use tae me than ten warriors! Go gentle wi' the rams, an' if one takes a likin' tae ye, I'll no' tell the stables." },
      },
      choices = { { text = "Can we turn to something else, Sergeant?", next = "BACK" } },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Rams, riding an' the fastest way down the valley. Ask." } },
    _none = { { id = "tp_none", text = "That's no' a ram's concern, so it's no' mine." } },
  },
}

-- Wing Commander Ichman: Stormpike gryphon commander, called to strike with Frostwolf commander's medals.
P:NPC {
  key = "bg_ichman", id = 13437, name = "Wing Commander Ichman",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "quest",
  communities = { "stormpike", "wildhammer" }, temper = { "fierce", "proud" }, values = { "brave", "loyal" },
  notices = { "class" },

  impression = {
    first = "A gryphon rider who'd rather be in the sky than in any hall.",
    third = "{name} met Wing Commander Ichman of the Stormpike gryphon riders.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "There ye are, soldier, an' I'm glad tae see ye! My riders are restless, an' they fly better when ye're about." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Bring me medals or bring me nothin', for I've a fleet tae ready." },
    { id = "g_default", text = "Free at last, an' yer the one tae thank for it! Now let's give the Frostwolves somethin' tae look up at." },
    { id = "g_back", when = { metBefore = true }, text = "Good timin', soldier! The sky's clear an' my riders are restless." },
    { id = "g_quest", when = { questActive = 6943 }, text = "Bring me the medals o' Frostwolf commanders, an' my fleet will fly." },
  },

  start = "hello",
  nodes = {
    w2_cell = {
      lines = {
        { id = "w2_cell_l", text = "I learned that they sing at night, slow an' low, for their dead. I didnae expect it. I lay on the stones an' listened tae the guards singin' for a brother we'd killed that mornin', an' I couldnae hate them quite as much after that." },
      },
      choices = {
        { text = "Does that make it harder to fight them?", next = "w2_cell2" },
        { text = "Let's speak of something else, Wing Commander.", next = "BACK" },
      },
    },
    w2_cell2 = {
      lines = {
        { id = "w2_cell2_l", text = "No, soldier. It makes it cleaner. I know now they'll mourn whoever I bring down, same as we do. There's nae shame in fightin' a foe ye respect. The shame's in forgettin' he's got a family." },
      },
      choices = {
        { text = "Respect for the enemy is what separates soldiers from butchers.", next = "BACK", reply = "Aye. Ye've the right o' it, an' ye'd make a fine wing commander someday.", fx = { align = { honor = 1 } } },
        { text = "An orc is an orc. Don't go soft on them.", next = "BACK", reply = "Soft? I've burned more Frostwolf towers than ye've seen. Respect's no' mercy, soldier.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else, Wing Commander.", next = "BACK" },
      },
    },
    w2_wing = {
      lines = {
        { id = "w2_wing_l", text = "Twelve, when they're all fit an' none o' them in a Frostwolf cell. Dwarves from the Stormpike, mostly, an' two lads who learned their trade wi' the Wildhammer an' never let us forget it." },
      },
      choices = {
        { text = "Do the Wildhammer-trained ones fly differently?", next = "w2_wing2" },
        { text = "Let's speak of something else, Wing Commander.", next = "BACK" },
      },
    },
    w2_wing2 = {
      lines = {
        { id = "w2_wing2_l", text = "Lower an' faster, an' they never use the reins. They talk tae the birds instead. I thought it was nonsense till I saw one bring his gryphon round in a turn I'd have broken my neck on. Now I'm tryin' it myself." },
      },
      choices = {
        { text = "I had something else on my mind, Wing Commander.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Wing Commander Ichman, o' the Stormpike's gryphon riders, an' I spent far too long in a Frostwolf cell. Bring me medals from fallen Frostwolf commanders, an' I'll call down an air strike they'll talk about in Orgrimmar." },
        { id = "h_dwarf", when = { race = "Dwarf" },
          text = "Ye'll have seen gryphons over the Hinterlands, I'll wager, an' mine fly just as proud." },
      },
      again = {
        { id = "h_again", text = "Aye? Speak while I'm on the ground." },
        { id = "h_again2", text = "Quick, soldier, while my boots are on the ground an' the bird's no' restless." },
      },
      choices = {
        { text = "Medals from the Frostwolf commanders? Proof of what?", next = "ic_medals" },
        { text = "How did you end up a prisoner?", next = "prisoner" },
        { text = "Why commanders' medals?", next = "medals" },
        { text = "What's it like, flying a gryphon?", next = "flying" },
        { text = "I've tamed beasts of my own. How do you train a gryphon?", next = "gryphon_train", when = { class = "HUNTER" } },
        { text = "What did you learn about the Frostwolves in that cell?", next = "w2_cell" },
        { text = "How many riders do you lead?", next = "w2_wing" },
        { text = "I'll bring your medals.", next = "END" },
      },
    },

    ic_medals = {
      lines = {
        { id = "icm_default", narr = "He turns one of the brass medals over in his thick fingers, frowning at the wolf's head stamped into it.", text = "Proof, for the General, that their officers are fallin'. Every medal I hang in the roost is one less orc givin' orders down there. An' my riders fly harder when they can see how many we've taken." },
      },
      choices = {
        { text = "What do the Frostwolves think of it?", next = "ic_me_think" },
        { text = "Do you keep them all?", next = "ic_me_keep" },
        { text = "Trophies win wars. Take every one.", next = "ic_me_take", fx = { align = { honor = -1 } } },
        { text = "A fallen enemy's honors should go home with him.", next = "ic_me_home", fx = { align = { honor = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ic_me_think = {
      lines = {
        { id = "icmt_default", text = "They hate it, an' I don't blame 'em. A Frostwolf grunt told me once, through the bars o' my cell, that a medal is a promise to the dead. I didnae understand him then. I'm no' sure I do now." },
      },
      choices = {
        { text = "That's worth thinking about.", next = "BACK", reply = "Aye. I think about it more than I'd like.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ic_me_keep = {
      lines = {
        { id = "icmk_default", text = "Most go to the General. A few I keep in a box under my cot. I couldnae tell ye why. Somethin' about throwin' 'em on a pile felt wrong, even for an orc's." },
      },
      choices = {
        { text = "That's a decent instinct.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ic_me_take = {
      lines = {
        { id = "icmta_default", narr = "He grins and slaps the medal into your palm.", text = "That's the spirit! Bring me more, an' my riders will darken the sky over Frostwolf Keep." },
      },
      choices = {
        { text = "I'll bring them.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    ic_me_home = {
      lines = {
        { id = "icmh_default", text = "Ye sound like that grunt in the cell. Maybe when the valley's quiet, I'll send the box back to Drek'Thar. Not before. A war's a war, an' I'll not lose it for a kindness." },
      },
      choices = {
        { text = "That's fair.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    prisoner = {
      lines = {
        { id = "pr_default", text = "Shot out o' the sky over the Frostwolf towers, an' dragged intae a cell before I could get up. My gryphon flew home, the coward, an' I'll have words wi' him." },
      },
      choices = {
        { text = "How did they treat you?", next = "prisoner_treat" },
        { text = "Let me take this another way, Wing Commander.", next = "BACK" },
      },
    },
    prisoner_treat = {
      lines = {
        { id = "pt_default", text = "Better than I'd feared, I'll admit; cold food an' colder stone, but no worse. Orcs keep their prisoners alive, it seems, which is more than I'd heard." },
      },
      choices = {
        { text = "Maybe orcs aren't the brutes we think.", next = "prisoner_orcs" },
        { text = "I have another question for you, Wing Commander.", next = "BACK" },
      },
    },
    prisoner_orcs = {
      big = true,
      lines = {
        { id = "po_default", text = "Maybe no', though they'd still have killed me in the field, an' I'd have done the same. War's a strange business, soldier." },
      },
      choices = {
        { text = "They showed mercy. We should do the same.", next = "BACK", reply = "Aye, if the chance comes, I'll try. No promises from the air, mind.", fx = { align = { light = 1 } } },
        { text = "They kept you alive for ransom. Show them nothing.", next = "BACK", reply = "Ye may be right, an' it'll make the strike easier tae fly.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else, Wing Commander.", next = "BACK" },
      },
    },

    medals = {
      lines = {
        { id = "me_default", text = "Proof that the Frostwolf commanders are fallin', an' that my riders aren't flyin' intae a full army. Enough medals, an' I'll know the way's clear." },
      },
      choices = {
        { text = "And when you have enough, what does the strike hit?", next = "medals_strike" },
        { text = "Can we turn to something else, Wing Commander?", next = "BACK" },
      },
    },

    flying = {
      lines = {
        { id = "fl_default", text = "Cold, loud an' the finest thing in the world! Ye've no' lived till ye've seen Frostwolf Keep from above, burnin'." },
      },
      choices = {
        { text = "You miss that gryphon of yours, coward or not.", next = "flying_miss" },
        { text = "Let me take this another way, Wing Commander.", next = "BACK" },
      },
    },
    medals_strike = {
      lines = {
        { id = "ms_default", text = "The towers first, Tower Point an' the Iceblood, where their archers have been pluckin' my riders out o' the air all season. Once they're burnin', the way tae Frostwolf Keep is open for everyone below." },
      },
      choices = {
        { text = "I had something else on my mind, Wing Commander.", next = "BACK" },
      },
    },
    flying_miss = {
      lines = {
        { id = "fm_default", text = "Aye, I do, an' don't ye tell him. He was hatched in the Hinterlands an' came tae me half-wild, an' he's never once flown away from a fight before that day, so I suppose he'd earned one." },
      },
      choices = {
        { text = "I had something else on my mind, Wing Commander.", next = "BACK" },
      },
    },
    gryphon_train = {
      lines = {
        { id = "gt_default", text = "Ye don't train a gryphon, {class}, ye earn one, an' that takes a year o' raw meat an' bitten fingers. A hunter's beast follows ye because ye feed it; a gryphon follows ye because it's decided ye're worth followin'." },
      },
      choices = {
        { text = "Then I hope mine decides the same of me.", next = "BACK", reply = "If it's stayed this long, it already has. Look after it." },
        { text = "Let me ask you about something else, Wing Commander.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "The sky above this valley, an' every arrow tower that's ever tried tae knock me out of it." } },
    _none = { { id = "tp_none", text = "Cannae say. I was in the air at the time." } },
  },
}

-- Wing Commander Slidore: Stormpike gryphon commander, called to strike with Frostwolf lieutenant's medals.
P:NPC {
  key = "bg_slidore", id = 13438, name = "Wing Commander Slidore",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "quest",
  communities = { "stormpike", "wildhammer" }, temper = { "cheerful", "proud" }, values = { "brave", "loyal" },
  notices = { "class" },

  impression = {
    first = "Grinning through the frostbite, he treats a rescue like a free drink.",
    third = "{name} met Wing Commander Slidore of the Stormpike gryphon riders.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, my rescuer, back again! I still owe ye that ale, soldier, an' I've not forgotten it, I promise ye." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. Bring me medals or let me be, soldier, for I've a fleet tae see to." },
    { id = "g_default", text = "Ye got me out! I'd buy ye an ale if Dun Baldar had any worth the name." },
    { id = "g_back", when = { metBefore = true }, text = "Ah, my rescuer! What can I do for ye now, soldier?" },
    { id = "g_quest", when = { questActive = 6942 }, text = "Frostwolf lieutenants' medals, soldier. Bring me enough, an' my fleet's in the air." },
  },

  start = "hello",
  nodes = {
    q7_gryph = {
      lines = { { id = "q7_gryph_l", text = "Wildhammer business, an' they never let us forget it. The Guard bought hatchlings off Aerie Peak at a price that'd make a goblin blush, an' every Wildhammer who's seen me ride says I sit a gryphon like a sack o' ore." } },
      choices = {
        { text = "Are they right about that?", next = "q7_gryph2" },
        { text = "Never mind the Wildhammer. Something else.", next = "BACK" },
      },
    },
    q7_gryph2 = {
      lines = { { id = "q7_gryph2_l", text = "Half right, an' I'll no' say which half. A mountain dwarf learns tae fly late an' badly, but he learns tae fly in snow, which is more than any Hinterlands show-off has had tae do. We keep the birds by the braziers in Dun Baldar's aerie, or their wings stiffen in the night." } },
      choices = {
        { text = "So you learned the hard way.", next = "BACK", reply = "Every lesson in this valley's the hard way, soldier. That's how ye know it took." },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    q7_wind = {
      lines = { { id = "q7_wind_l", text = "It would, if ye flew high like a fool. The trick is tae stay low between the ridges, where the rock breaks the gusts, an' never cross the open sky above the Field o' Strife unless ye mean it." } },
      choices = {
        { text = "And if the General ordered you up in a blizzard?", next = "q7_wind2" },
        { text = "Fair enough. Something else.", next = "BACK" },
      },
    },
    q7_wind2 = {
      lines = { { id = "q7_wind2_l", text = "Then I'd have a hard choice, an' I've made it both ways before. So tell me, soldier, since ye might be ridin' wi' me one day: would ye go up?" } },
      choices = {
        { text = "Orders are orders. I'd fly and trust the General.", next = "BACK", reply = "Good lad. I'll make sure ye've a warm cloak, then.", fx = { align = { order = 1 } } },
        { text = "I'd ground the flight and argue about it after.", next = "BACK", reply = "Ha! An' Vanndar would shout at ye till spring, but ye'd be alive tae hear it.", fx = { align = { order = -1 } } },
        { text = "I'd rather not find out.", next = "BACK" },
      },
    },
    w2_after = {
      lines = {
        { id = "w2_after_l", text = "Fly, soldier! Just fly, wi' no medals tae count an' no orcs tae burn. I'll take my gryphon over the Alterac peaks tae the Hinterlands an' drink wi' the Wildhammer till they throw me out o' Aerie Peak." },
      },
      choices = {
        { text = "Do you think the war will end?", next = "w2_after2" },
        { text = "Let me take this another way, Wing Commander.", next = "BACK" },
      },
    },
    w2_after2 = {
      lines = {
        { id = "w2_after2_l", text = "Nae idea, but I'll plan for it anyway. A rider who doesnae have somewhere tae fly when it's over has already lost. That's what I tell my lads, an' it's the only bit o' wisdom I've ever had." },
      },
      choices = {
        { text = "Can we turn to something else, Wing Commander?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Wing Commander Slidore, gryphon rider an' former guest o' the Frostwolves. Bring me medals off their lieutenants, an' I'll send my fleet tae burn whatever ye point at." },
        { id = "h_gnome", when = { race = "Gnome" },
          text = "A gnome! I've a gryphon that'd carry ye an' three o' yer friends, if ye fancy a flight after the war." },
      },
      again = {
        { id = "h_again", text = "I've all day till the next strike, soldier, so fire away." },
        { id = "h_again2", text = "Be quick, before the wind changes." },
      },
      choices = {
        { text = "How did you end up in a Frostwolf cell?", next = "capture" },
        { text = "Lieutenants? Not commanders?", next = "medals" },
        { text = "What do you think of the other commanders?", next = "others" },
        { text = "I'll hold you to that flight, Wing Commander.", next = "gnome_flight", when = { race = "Gnome" } },
        { text = "What will you do once the war's over?", next = "w2_after" },
        { text = "Where do the Stormpike get gryphons? I thought that was Wildhammer business.", next = "q7_gryph" },
        { text = "The wind off those peaks would knock anything out of the sky.", next = "q7_wind" },
        { text = "I'll find you medals.", next = "END" },
      },
    },

    capture = {
      lines = {
        { id = "ca_default", text = "Flew too low over Iceblood, chasin' a wolf rider, an' their archers didnae miss. Embarrassin', but I'm alive tae tell it." },
      },
      choices = {
        { text = "That was reckless.", next = "capture_reckless" },
        { text = "I have another question for you, Wing Commander.", next = "BACK" },
      },
    },
    capture_reckless = {
      lines = {
        { id = "cr_default", text = "The General said so at some length. But that wolf rider's no' ridin' anymore, so I'd call it a draw." },
      },
      choices = {
        { text = "Was one rider worth your capture?", next = "capture_worth" },
        { text = "Let me ask you about something else, Wing Commander.", next = "BACK" },
      },
    },
    capture_worth = {
      big = true,
      lines = {
        { id = "cw_default", text = "Worth it tae me, at the time, an' maybe no' tae the soldiers who had tae fight their way in tae get me. What do ye think, since ye were one o' them?" },
      },
      choices = {
        { text = "Fight boldly. The valley rewards nerve.", next = "BACK", reply = "Ha! Ye'd make a good rider, so ye would.", fx = { align = { order = -1 } } },
        { text = "Follow orders, Commander. Others paid for your daring.", next = "BACK", reply = "Fair, fair, an' I'll fly higher next time.", fx = { align = { order = 1 } } },
        { text = "Let me take this another way, Wing Commander.", next = "BACK" },
      },
    },

    medals = {
      lines = {
        { id = "me_default", text = "Lieutenants lead the Frostwolf lines, an' when they're fallin', the lines are thinnin'. Enough medals, an' I'll know it's safe for my riders tae strike." },
      },
      choices = {
        { text = "You're very calm about going straight back out there.", next = "medals_calm" },
        { text = "I'd like to talk about something else, Wing Commander.", next = "BACK" },
      },
    },

    others = {
      lines = {
        { id = "ot_default", text = "Ichman's the best flier o' us an' knows it, an' Vipore's the cleverest an' never stops sayin' so. I'm the handsome one, obviously." },
      },
      choices = {
        { text = "And the Frostwolf wing commanders?", next = "others_horde" },
        { text = "I had something else on my mind, Wing Commander.", next = "BACK" },
      },
    },
    medals_calm = {
      lines = {
        { id = "mc_default", text = "Calm? I'm terrified, soldier, but a rider who shows it makes his gryphon nervous, an' a nervous gryphon's how ye end up in a cell. So I grin, an' the beast thinks it's all a lark." },
      },
      choices = {
        { text = "Let me ask you about something else, Wing Commander.", next = "BACK" },
      },
    },
    others_horde = {
      lines = {
        { id = "oh_default", text = "Guse, Jeztor an' Mulverick, an' our lads have had each o' them locked up at one time or another, same as they've had us. It's near a tradition by now, swappin' prisoners an' insults across the Field o' Strife." },
      },
      choices = {
        { text = "Do you respect them?", next = "others_respect" },
        { text = "Can we turn to something else, Wing Commander?", next = "BACK" },
      },
    },
    others_respect = {
      lines = {
        { id = "or_default", text = "I'd no' say it in Vanndar's hearing, but aye, I do. Anyone who'll ride one o' those wyverns intae dwarven guns has more nerve than sense, an' I'd know." },
      },
      choices = {
        { text = "Can we turn to something else, Wing Commander?", next = "BACK" },
      },
    },
    gnome_flight = {
      lines = {
        { id = "gf_default", text = "An' I'll keep it, {g:lad|lass}, though ye'll need tae strap yerself down, for the last gnome I flew went sailin' off over Ironforge an' landed in a forge. He said it was the best day o' his life, so I count it a success." },
      },
      choices = {
        { text = "Can we turn to something else, Wing Commander?", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Flyin', fightin', an' where the Frostwolves keep their prisoners." } },
    _none = { { id = "tp_none", text = "No idea, soldier. Ask someone with their feet on the ground." } },
  },
}

-- Wing Commander Vipore: Stormpike gryphon commander, called to strike with Frostwolf soldiers' medals.
P:NPC {
  key = "bg_vipore", id = 13439, name = "Wing Commander Vipore",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "quest",
  communities = { "stormpike", "wildhammer" }, temper = { "dry", "proud" }, values = { "cunning", "loyal" },
  notices = { "class" },

  impression = {
    first = "Sharp-eyed and dry, he plans an air strike like a game of stones.",
    third = "{name} met Wing Commander Vipore of the Stormpike gryphon riders.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Excellent timing, and I'm glad of it. You've a fine pair of hands, and my plans always go better with them." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back already? I've plans, and they don't include idle chatter, so state your business." },
    { id = "g_default", text = "You opened my cell. My thanks; now let's put that freedom to use." },
    { id = "g_back", when = { metBefore = true }, text = "Ah, a free pair of hands. Good, I have plans that need them." },
    { id = "g_quest", when = { questActive = 6941 }, text = "Medals off common Frostwolf soldiers. Many of them; the common soldier is the backbone of any army." },
  },

  start = "hello",
  nodes = {
    w2_target = {
      lines = {
        { id = "w2_target_l", text = "I fly over it twice, at different hours, and I count the guards. Then I come back on the third day at the hour they're fewest, and I don't fly over it at all. I come in low from the mountain side." },
      },
      choices = {
        { text = "Do the orcs ever catch on?", next = "w2_target2" },
        { text = "Let me take this another way, Wing Commander.", next = "BACK" },
      },
    },
    w2_target2 = {
      lines = {
        { id = "w2_target2_l", text = "Some of them do. The Frostwolf lieutenants have started moving their guards at random, which is clever. It means I fly over four times now instead of two. I'd rather fight a clever enemy than a lucky one." },
      },
      choices = {
        { text = "I have another question for you, Wing Commander.", next = "BACK" },
      },
    },
    w2_before = {
      lines = {
        { id = "w2_before_l", text = "Surveyed the Alterac passes for Ironforge, by gryphon. Maps, mostly, and a lot of cold. When the Stormpike came up the valley, I was the one dwarf alive who knew every ridge from the air, so they gave me a fleet." },
      },
      choices = {
        { text = "Do you miss the surveying?", next = "w2_before2" },
        { text = "Let's speak of something else, Wing Commander.", next = "BACK" },
      },
    },
    w2_before2 = {
      lines = {
        { id = "w2_before2_l", text = "I miss knowing where everything was. A map doesn't move. Now every hill I fly over could have a tower on it by morning, and every pass a wolf rider. I still draw maps at night, mind, out of habit." },
      },
      choices = {
        { text = "I have another question for you, Wing Commander.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Wing Commander Vipore, of the Stormpike gryphon fleet, and recently a prisoner of the Frostwolves. Bring me the medals of their soldiers, and when the count is high enough, my riders will strike at their heart." },
        { id = "h_rogue", when = { class = "ROGUE" },
          text = "Light on your feet, I see. You'll understand that the best strike is the one they never see coming, and so will my gryphons." },
      },
      again = {
        { id = "h_again", text = "Yes? Make it count; I've a strike to plan and the wind's going round to the north." },
        { id = "h_again2", text = "Say what you came to say, and make it brief." },
      },
      choices = {
        { text = "Common soldiers, rather than their officers?", next = "vi_common" },
        { text = "What's your plan, Wing Commander?", next = "plan" },
        { text = "Why soldiers' medals?", next = "medals" },
        { text = "The Wildhammer and the Stormpike fight together?", next = "wildhammer" },
        { text = "Strike unseen and be gone before they turn. I know that work.", next = "rogue", when = { class = "ROGUE" } },
        { text = "How do you choose a target?", next = "w2_target" },
        { text = "What did you do before the fleet?", next = "w2_before" },
        { text = "I'll gather your medals.", next = "END" },
      },
    },

    vi_common = {
      lines = {
        { id = "vic_default", narr = "He unrolls a stained map and taps a row of tiny marks along the Frostwolf lines.", text = "Kill enough common soldiers, and the officers are left giving orders to empty snow. The common soldier carries the supplies, digs the trenches and stands the watch. Officers can be replaced by the next grunt who shouts loudest." },
      },
      choices = {
        { text = "That's cold reasoning.", next = "vi_co_cold" },
        { text = "Do you ever wonder who they were?", next = "vi_co_who" },
        { text = "Efficient. War is won by numbers.", next = "vi_co_numbers", fx = { align = { honor = -1 } } },
        { text = "There's no glory in striking the weakest.", next = "vi_co_glory", fx = { align = { honor = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    vi_co_cold = {
      lines = {
        { id = "vicc_default", text = "Cold is the only kind of reasoning that survives up here. Ichman flies on fury, Mulverick flies for glory. I fly by the numbers, and my riders come home more often than theirs." },
      },
      choices = {
        { text = "That counts for something.", next = "BACK", reply = "It counts for everything, to the riders' families.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    vi_co_who = {
      lines = {
        { id = "vicw_default", text = "Once. I found a medal with a name scratched on the back, in orcish, by someone who wasn't good with a knife. A mother's work, I think. I put it in my pocket and didn't count it. I still have it." },
      },
      choices = {
        { text = "That's human of you.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    vi_co_numbers = {
      lines = {
        { id = "vicn_default", narr = "He nods without looking up from the map.", text = "Exactly. Sentiment never broke a siege. Bring me the medals, and my riders will make the numbers speak for us." },
      },
      choices = {
        { text = "I'll bring them.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    vi_co_glory = {
      lines = {
        { id = "vicg_default", text = "Glory is for songs, and songs are for the dead. I'd rather be alive and unsung. But you're not wrong, and I've lost sleep over it. Just not enough to change the plan." },
      },
      choices = {
        { text = "That's honest, at least.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    plan = {
      lines = {
        { id = "pl_default", text = "Strike where they're weakest, when they're busy elsewhere, and be gone before the archers turn. It's simple, and it works because they never expect it." },
      },
      choices = {
        { text = "Hit and run. Not much honor in it.", next = "plan_honor" },
        { text = "Let me take this another way, Wing Commander.", next = "BACK" },
      },
    },
    plan_honor = {
      big = true,
      lines = {
        { id = "ph_default", text = "Honor's for duels, not wars. The orcs fight with their spirits and their wolves, and I fight with the sky; neither of us is playing fair." },
      },
      choices = {
        { text = "Winning matters. Strike however you can.", next = "BACK", reply = "Exactly, and you would make a fine strategist.", fx = { align = { honor = -1 } } },
        { text = "Even in war, we should face our enemy.", next = "BACK", reply = "Very noble. I'll keep that in mind, though I'll keep flying, too.", fx = { align = { honor = 1 } } },
        { text = "I had something else on my mind, Wing Commander.", next = "BACK" },
      },
    },

    medals = {
      lines = {
        { id = "me_default", text = "Soldiers are the many, and when enough of them fall, the few have no one to command. Count the medals and you count the gaps in their line." },
      },
      choices = {
        { text = "You count soldiers the way a merchant counts coin.", next = "medals_coin" },
        { text = "Let me take this another way, Wing Commander.", next = "BACK" },
      },
    },

    wildhammer = {
      lines = {
        { id = "wi_default", text = "Some of my riders learned from the Wildhammer, and the clans have their quarrels, but a gryphon doesn't care whose beard is braided which way. Up here we fly together or not at all." },
      },
      choices = {
        { text = "Does Aerie Peak send riders to this valley?", next = "wildhammer_aerie" },
        { text = "I have another question for you, Wing Commander.", next = "BACK" },
      },
    },
    medals_coin = {
      lines = {
        { id = "mc_default", text = "Like a miser, and I'd sooner be called cold than careless. A merchant who loses count goes broke, and a wing commander who loses count sends his riders into arrows that weren't supposed to be there." },
      },
      choices = {
        { text = "Let's speak of something else, Wing Commander.", next = "BACK" },
      },
    },
    wildhammer_aerie = {
      lines = {
        { id = "wa_default", text = "Not officially, for Thane Falstad has his own troubles with the trolls of the Hinterlands. But a few of his riders have found their way here for the fighting, and nobody at Dun Baldar has thought to ask them to leave." },
      },
      choices = {
        { text = "And the Bronzebeards don't mind?", next = "wildhammer_mind" },
        { text = "Can we turn to something else, Wing Commander?", next = "BACK" },
      },
    },
    wildhammer_mind = {
      lines = {
        { id = "wm_default", text = "They mind a great deal over ale and not at all in a battle, which is the right way round. When the Frostwolves are gone they'll go back to arguing about the Three Hammers, and I'll be glad to hear it." },
      },
      choices = {
        { text = "Can we turn to something else, Wing Commander?", next = "BACK" },
      },
    },
    rogue = {
      lines = {
        { id = "ro_default", text = "Good. I want you on the ground, {class}. The Frostwolves watch the sky now that they know about us, and while they're watching it, they aren't watching the shadows behind their towers." },
      },
      choices = {
        { text = "Point me at a tower, then.", next = "BACK", reply = "Tower Point. Light the flag while they're looking up, and I'll do the rest." },
        { text = "I'd like to talk about something else, Wing Commander.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Tactics, gryphons, and the weak points of every tower in the south." } },
    _none = { { id = "tp_none", text = "Irrelevant to the battle. Ask me something useful." } },
  },
}

---------------------------------------------------------------------------------------------------------------
-- FROSTWOLF CLAN (Horde)
---------------------------------------------------------------------------------------------------------------

-- Drek'Thar: blind elder shaman of the Frostwolves, commanding from Frostwolf Keep.
P:NPC {
  key = "bg_drekthar", id = 11946, name = "Drek'Thar",
  prejudice = { race = "Scourge", amount = 5, why = "An old shaman's unease at spirits that do not rest." },
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "major",
  communities = { "frostwolf" }, temper = { "calm", "proud" }, values = { "honorable", "wise", "loyal" },
  notices = { "class", "reputation" },

  impression = {
    first = "Blind, he turns toward you before you speak, as if the wind told him your name.",
    third = "{name} stood before Drek'Thar, elder shaman of the Frostwolves, in Frostwolf Keep.",
  },

  greetings = {
    { id = "dp_rep_fw", when = { rep = { faction = "Frostwolf Clan", min = "Honored" } }, text = "The Frostwolf honour you. I feel it in the spirits, and I am glad." },
    { id = "g_prej", when = { prejudiced = true }, text = "The spirits whisper that something walks here which should be resting. Speak, Forsaken, for the Warchief calls you ally, and I will listen." },
    { id = "g_default", text = "I hear your footsteps, and the spirits tell me the rest. Come closer, {class}; the keep is cold, but you are welcome in it." },
    { id = "g_back", when = { metBefore = true }, text = "So, you have come back. The wind spoke of you while you were gone." },
    { id = "g_away", when = { away = 14 }, text = "Gone {away}, and the Stormpike dug deeper in your absence. I am glad the snow did not take you." },
    { id = "g_honored", when = { reputation = { faction = "Frostwolf Clan", min = "honored" } }, text = "A friend of the clan. Sit, if you wish, and speak; the clan owes you that much." },
    { id = "g_alliance", when = { faction = "Alliance" }, text = "A Stormpike hound, standing in my keep. Speak, if you came to speak, for my warriors are not as patient as I." },
  },

  notice = {
    { id = "n_shaman", cat = "class", when = { class = "SHAMAN" },
      text = "The elements walk with you, young one. I feel it, as I felt it in Thrall when he first came to us." },
    { id = "n_exalted", cat = "reputation", when = { reputation = { faction = "Frostwolf Clan", min = "exalted" } },
      text = "The clan sings of you by its fires. Even blind, I see the honor you have earned." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I am Drek'Thar, elder of the Frostwolf Clan, and this valley has been our home since Gul'dan cast us out. The Stormpike would dig out its heart for their king, and I will not allow it while I draw breath." },
        { id = "h_orc", when = { race = "Orc" },
          text = "An orc, and you smell of the camps' long shadow, or of the freedom after it. Either way, you are welcome among your clan's kin." },
        { id = "h_tauren", when = { race = "Tauren" },
          text = "One of the Earth Mother's children, in the cold. The spirits of this valley know the shu'halo, and they welcome you as I do." },
        { id = "h_troll", when = { race = "Troll" },
          text = "A Darkspear. Thrall told me of Sen'jin's sacrifice, and the Frostwolves honor it." },
        { id = "h_battle", tags = { "news" }, when = { questActive = 7142 },
          text = "You fight for the valley, then. Strike down Vanndar in his hall, and the Stormpike will remember why the Frostwolves never left." },
        { id = "h_rank", when = { pvpRank = 6 },
          text = "The Stormpike speak your name, {rank}, and it carries on the wind even to me. Good; let them fear it." },
      },
      again = {
        { id = "h_again", text = "Sit with me, young one. These old ears are listening." },
        { id = "h_again2", text = "Your heart carries more, I think. Set it down here." },
        { id = "h_again3", text = "The wind waits; so do I." },
      },
      choices = {
        { text = "Tell me of the Frostwolf Clan.", next = "clan" },
        { text = "You knew Thrall when he was young?", next = "thrall" },
        { text = "Is it the valley's iron the Stormpike want?", next = "stormpike" },
        { text = "How do you see, Elder?", next = "blind" },
        { text = "What must be done to hold the valley?", next = "orders" },
        { text = "Teach me of the spirits, Elder.", next = "shaman", when = { class = "SHAMAN" } },
        { text = "I'm Alliance, orc. Your keep will fall.", next = "alliance", when = { faction = "Alliance" } },
        { text = "For the Frostwolves, Elder.", next = "END" },
      },
    },

    clan = {
      lines = {
        { id = "cl_default", text = "We spoke against Gul'dan when the rest of the Horde drank demon blood, and he exiled us here for it. Durotan led us through the snow, and we learned to ride wolves and listen to the spirits, and we survived." },
      },
      choices = {
        { text = "What happened to Durotan?", next = "clan_durotan" },
        { text = "Let's speak of something else, Elder.", next = "BACK" },
      },
    },
    clan_durotan = {
      lines = {
        { id = "cd_default", text = "He left the valley to warn Orgrim Doomhammer of Gul'dan's treachery, and he and Draka were murdered by Gul'dan's assassins. Their son was taken by humans, and we did not know it for many years." },
      },
      choices = {
        { text = "That's a heavy debt to carry.", next = "clan_debt" },
        { text = "I'd like to talk about something else, Elder.", next = "BACK" },
      },
    },
    clan_debt = {
      big = true,
      lines = {
        { id = "cdb_default", text = "It is not a debt, it is a memory, and the clan keeps it. Durotan died because he would not bow to darkness, and the Frostwolves will not bow to dwarves." },
      },
      choices = {
        { text = "Honor his memory by fighting with honor.", next = "BACK", reply = "Spoken as a Frostwolf would. Durotan would have welcomed you.", fx = { align = { honor = 1 } } },
        { text = "Memory won't win the valley. Strength will.", next = "BACK", reply = "Strength, yes, but strength without memory is the Horde of Gul'dan, and we have seen where that leads.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else, Elder?", next = "BACK" },
      },
    },

    thrall = {
      lines = {
        { id = "th_default", text = "He came to us grown, escaped from a human fortress, knowing nothing of his people. I knew him by the blanket he carried, his mother's weave, and I taught him the ways of the shaman." },
      },
      choices = {
        { text = "What was he like then?", next = "thrall_young" },
        { text = "I have another question for you, Elder.", next = "BACK" },
      },
    },
    thrall_young = {
      lines = {
        { id = "ty_default", text = "Angry, and hungry, and strong, but he listened, which is rare in the young. The spirits chose him, and then he chose the Horde, and freed it from the camps." },
      },
      choices = {
        { text = "Does he still visit the valley?", next = "thrall_visit" },
        { text = "I have another question for you, Elder.", next = "BACK" },
      },
    },
    thrall_visit = {
      lines = {
        { id = "tv_default", text = "He has a Horde to lead in Durotar, far from here. But he sends warriors, and he sends word, and he has not forgotten his father's clan." },
      },
      choices = { { text = "Let me ask you about something else, Elder.", next = "BACK" } },
    },

    stormpike = {
      lines = {
        { id = "st_default", text = "Iron, and relics buried in the old stone, which they say belong to their ancestors. They dig, and they disturb the spirits, and the land groans with it." },
      },
      choices = {
        { text = "Could there ever be peace with them?", next = "stormpike_peace" },
        { text = "Let's speak of something else, Elder.", next = "BACK" },
      },
    },
    stormpike_peace = {
      big = true,
      lines = {
        { id = "sp_default", text = "Perhaps, if they left their picks and cannons in Ironforge and came with open hands. They have not, and I do not think they will, but the spirits have surprised me before." },
      },
      choices = {
        { text = "Then we fight until they leave. No terms.", next = "BACK", reply = "The Frostwolves have always lived so, and it has served us.", fx = { align = { order = -1 } } },
        { text = "Seek terms. Even dwarves can be reasoned with.", next = "BACK", reply = "You speak like Thrall. Perhaps one day the valley will listen.", fx = { align = { order = 1 } } },
        { text = "I had something else on my mind, Elder.", next = "BACK" },
      },
    },

    blind = {
      lines = {
        { id = "bl_default", text = "The spirits of earth and wind tell me what my eyes cannot, and they have never lied to me. I see more of this valley than any Stormpike with a spyglass." },
      },
      choices = {
        { text = "And Lokholar, the Ice Lord?", next = "blind_lok" },
        { text = "Let me ask you about something else, Elder.", next = "BACK" },
      },
    },
    blind_lok = {
      lines = {
        { id = "bk_default", text = "The spirit of winter in these mountains, and Primalist Thurloga can wake him with the blood of fallen Stormpike. The dwarves have their forest lord, and we have the cold itself." },
      },
      choices = { { text = "Let me take this another way, Elder.", next = "BACK" } },
    },

    orders = {
      lines = {
        { id = "or_default", text = "Take their towers and bunkers, hold the graveyards, and raid Irondeep Mine for supplies. Thurloga needs blood, Regzar needs scraps, and Jotek needs hides; each of them will tell you more." },
      },
      choices = {
        { text = "I'll do what the clan needs.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else, Elder.", next = "BACK" },
      },
    },

    shaman = {
      lines = {
        { id = "sh_default", text = "Listen to the land before you ask it for anything, young one, and never ask for more than it can give. The Stormpike forgot that rule, and the spirits remember." },
      },
      choices = { { text = "Let's speak of something else, Elder.", next = "BACK" } },
    },

    alliance = {
      lines = {
        { id = "al_default", text = "Many have said so, and the snow covers them now. Go, while my patience lasts." },
      },
      choices = { { text = "We'll see, old orc.", next = "END" } },
    },
  },

  blurts = {
    { id = "bl1", text = "Vanndar Stormpike keeps four marshals at his side, and each draws strength from a bunker or a tower. Burn those, and his marshals fall with them." },
    { id = "bl2", text = "The Stormpike druids gather storm crystals to call Ivus, the Forest Lord, against us. Every crystal you take from them is one they cannot use." },
    { id = "bl3", text = "The dwarves dug too deep in the Irondeep Mine, and they woke things in the dark that have no love for dwarves." },
  },
  confides = {
    { id = "cnf_1", text = "The Stonehearth Outpost is held by a human captain with fewer soldiers than Vanndar admits. Strike it early, and the road north opens to you." },
    { id = "cnf_2", text = "The Stormpike Aid Station lies close behind Dun Baldar, and their dead return from it quickly. Take it, and every Stormpike who falls must walk much farther to fight again." },
    { id = "cnf_3", text = "Our wolves know the valley's paths better than any scout. Ride where they lead you, for they avoid the ground the dwarves have dug beneath." },
  },
  topics = {
    grievance = {
      { id = "gv1", text = "Discord has followed you into my keep, and the spirits like it no better than I do." },
      { id = "gv_enemy", when = { grudge = "enemy" }, text = "You are a Stormpike, or a friend to them. They dig into our mountain for iron and relics, and you stand in my hall as if it were yours." },
      { id = "gv_prejud", when = { grudge = { worst = "prejudice" } }, text = "You are dead and do not rest, and the spirits of Alterac cry out when you walk near them. I cannot pretend I do not hear it." },
      { id = "gv_values", when = { grudge = "values" }, text = "You fight without honor, and the Frostwolves still remember Durotan, who never did." },
    },
    amends = {
      { id = "am1", text = "Fight for the Frostwolf Clan with honor, and let the spirits speak your name to me. They are better judges than I am." },
      { id = "am_enemy", when = { grudge = "enemy" }, text = "There is no making it right while the Stormpike dig in our mountain. Leave Alterac, and perhaps the snow will forgive you." },
    },
    spite = {
      { id = "sp1", text = "I am blind, but I see you clearly enough. You are a small thing with a loud spirit, and the wind does not care for it." },
      { id = "sp_enemy", when = { grudge = "enemy" }, text = "I think the Stormpike sent us their worst, and the snows of Alterac will have you before the spring." },
    },
    knows = { { id = "tp_knows", text = "The spirits, the clan and the long memory of the Frostwolves. Ask." } },
    background = { { id = "tp_bg", text = "Elder shaman of the Frostwolf Clan, who led them through the snow after Durotan fell." } },
    advice = { { id = "tp_ad", text = "Respect the cold, and honor your enemy, and do not trust the ground the Stormpike have dug." } },
    alterac = { { id = "tp_alterac", text = "Our home, and the place where Thrall's journey began and ended." } },
    thrall = { { id = "tp_thrall", text = "Son of Durotan, and Warchief of the Horde. He is the best of us." } },
    the_elements = { { id = "tp_the_elements", text = "The elements here are old and cold, and they speak to me even without eyes." } },
    _none = { { id = "tp_none", text = "The spirits do not speak of such things, and neither will I." } },
    regard = {
      { id = "rg_1", text = "I am blind, {name}, but the spirits show me your heart, and it is a strong one. The clan has need of hearts like yours." },
      { id = "rg_2", text = "You honor the Frostwolves without being asked, and the wind carries your name to me with respect. That is rare, and I do not forget it." },
      { id = "rg_shaman", when = { class = "SHAMAN" }, text = "The elements answer you as they answer an old friend, young one. I hear it in the air around you, and it warms these cold bones." },
      { id = "rg_honor", when = { alignment = { axis = "honor", min = 30 } }, text = "You fight with honor, as Durotan did, even when it would be easier not to. When I hear that in someone, I remember why we endured the snow." },
    },
    confide = {
      { id = "cf_1", text = "I remember Durotan's face as clearly as I remember the snow. It is what I see when I close the eyes that no longer serve me, and I would not trade it for sight." },
      { id = "cf_2", text = "I sometimes fear I am too old to lead the clan in battle, and that the young warriors only indulge me. I let them, because the clan needs a voice it remembers." },
    },
    trust = {
      { id = "tr_1", text = "Trust my warmasters, and the wolf riders, who would die before they left a fallen brother in the snow. Trust the spirits most of all, for they have never lied to me." },
      { id = "tr_2", text = "Trust Captain Galvangar's strength, but not his temper. He would fight the whole Stormpike Guard alone if I did not hold him back." },
    },
    watchout = {
      { id = "wo_1", text = "Beware the Stormpike druids when they gather their crystals, for the forest lord they call is old and angry, and he does not ask whose side you fight on." },
      { id = "wo_2", text = "Do not linger at Dun Baldar's bridge, for the dwarves have fortified it for years, and every stone of it is set against you." },
    },
    worries = {
      { id = "wy_1", text = "I fear that the clan will forget why we came to Alterac, and fight only for the mines as the dwarves do. We came here to survive, not to dig." },
      { id = "wy_2", text = "That I will die before Thrall returns to see this valley at peace. I waited for him once already, and I am older now." },
    },
    hopes = {
      { id = "hp_1", text = "That one day Frostwolf cubs will run through this valley without fear, and the only war they know will be in the old songs." },
      { id = "hp_2", text = "To hear Thrall's voice in Frostwolf Keep once more before the spirits call me home. He came to us a lost child and left as the hope of our people." },
    },
    favor = {
      { id = "fv_1", text = "Bring me word of the Stormpike druids' crystals, and of any you take from them. The spirits are uneasy each time the dwarves gather them." },
      { id = "fv_2", text = "Speak to the wolves in the kennels, if you pass them. They miss the open snow, and they listen to a kind voice." },
    },
    friendship = {
      { id = "fr_1", text = "The Frostwolf Clan counts you a friend, {name}, and so does this old shaman. The spirits have known it for some time; I am only now saying it aloud." },
      { id = "fr_2", text = "Among the Frostwolves, those we trust with our lives are called kin, and you are kin to me." },
      { id = "fr_orc", when = { race = "Orc" }, text = "You are Frostwolf in your heart, whatever clan you were born to, and I count you a {g:son|daughter} of this valley." },
    },
    never_told = {
      { id = "nt_1", text = "When Durotan left the valley with Draka and their child, I did not try to stop him. I have wondered every day since whether he would still be alive if I had begged him to stay." },
      { id = "nt_2", text = "I am afraid of the Forsaken, though the Warchief calls them allies. The spirits around them cry out, and I do not know how to answer them." },
    },
  },
}

-- Frostwolf Quartermaster: sells the clan's gear to those it trusts.
P:NPC {
  key = "bg_frostwolf_qm", id = 12097, name = "Frostwolf Quartermaster",
  bible = "bibles/alterac_valley.md", role = "quartermaster", tier = "service",
  communities = { "frostwolf" }, temper = { "gruff" }, values = { "dutiful", "thrifty" },
  notices = { "reputation" },

  impression = {
    first = "He counts every hide twice and trusts only those the clan trusts.",
    third = "{name} browsed the Frostwolf Quartermaster's stores in Frostwolf Keep.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "A friend of the clan returns. Drek'Thar's people speak well of you, and my stores are open to you." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. I sell what the clan allows you and nothing more, and the clan does not allow you much." },
    { id = "g_default", text = "You want supplies? Then you should have earned the clan's trust first." },
    { id = "g_honored", when = { reputation = { faction = "Frostwolf Clan", min = "revered" } }, text = "A friend of the clan. My stores are open to you." },
  },

  start = "hello",
  nodes = {
    w2_short = {
      lines = {
        { id = "w2_short_l", text = "Salt, always. The hunts bring meat, but meat rots without salt, and the nearest salt is far beyond the valley. Every caravan from Orgrimmar carries it, and every caravan the Stormpike catch costs us a month of stores." },
      },
      choices = {
        { text = "Do the Stormpike know that?", next = "w2_short2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    w2_short2 = {
      lines = {
        { id = "w2_short2_l", text = "Their scouts are not fools. They have burned three caravans this winter, and each time they took the salt and left the weapons. That is a quartermaster's war, and I respect it, though I would kill the one who planned it." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    w2_trade = {
      lines = {
        { id = "w2_trade_l", text = "Hides, teeth and the marks of the clan's favour. A warrior who has stood at Iceblood brings me a ram horn and a story, and if the story is true, I give him a better axe. I can tell a true story by now." },
      },
      choices = {
        { text = "How can you tell?", next = "w2_trade2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    w2_trade2 = {
      lines = {
        { id = "w2_trade2_l", text = "A true one is short and has a wound in it. A false one is long and the teller is always the hero. The clan does not need heroes. It needs warriors who come back, and those tell short stories." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Frostwolf Quartermaster, keeper of the clan's stores. Earn the Frostwolves' respect, and you'll find my shelves more generous." },
        { id = "h_rep", when = { reputation = { faction = "Frostwolf Clan", min = "exalted" } },
          text = "The clan sings your name. Take what you need; you've earned the right to buy it." },
      },
      again = {
        { id = "xh_again3", when = { reputation = { faction = "Frostwolf Clan", min = "honored" } }, text = "Welcome back, friend of the clan. What do you need?" },
        { id = "h_again", text = "Make it quick, and then let me get back to counting. A hide not counted is a hide stolen." },
        { id = "h_again2", text = "There is a war outside, so do not linger over it." },
      },
      choices = {
        { text = "How do I earn the clan's respect?", next = "trust" },
        { text = "Where do your supplies come from?", next = "supplies" },
        { text = "Who leads the Frostwolves?", next = "xleader" },
        { text = "Why do the Stormpike want this valley?", next = "xwhy" },
        { text = "What is the most precious thing in your stores?", next = "xprecious" },
        { text = "I am an orc. The Frostwolves are my blood.", next = "xorc", when = { race = "Orc" } },
        { text = "What does the clan run short of first?", next = "w2_short" },
        { text = "What do the warriors trade with you?", next = "w2_trade" },
        { text = "Just looking.", next = "END" },
      },
    },
    trust = {
      lines = {
        { id = "tr_default", text = "Fight, and finish what Drek'Thar and the others ask of you. Kill Stormpike, take their towers, and the clan will learn your name." },
      },
      choices = {
        { text = "And then I can buy better gear?", next = "trust_gear" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    trust_gear = {
      lines = {
        { id = "tg_default", text = "Then the good gear is yours, at its fair price. The clan does not haggle with its friends, and it does not sell to strangers." },
      },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    supplies = {
      lines = {
        { id = "su_default", text = "The hunt, Coldtooth Mine, and what Orgrimmar sends north, which is never enough. What the Stormpike leave in Irondeep, we take." },
      },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    xleader = {
      lines = { { id = "xle_default", text = "Drek'Thar, the elder shaman, who sees more blind than most do with eyes. Thrall is the son of Durotan, our chieftain, and the clan has never forgotten it." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    xwhy = {
      narr = "He sets down a bundle of hides with a heavy thump.",
      lines = { { id = "xwh_default", text = "The dwarves say they dig for iron and relics, and they dig into our home to find them. This valley sheltered the clan in exile, and we will not give a single cave of it up." } },
      choices = {
        { text = "Then drive the dwarves out of the valley.", next = "xdrive" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xdrive = {
      lines = { { id = "xdr_default", text = "The plan has been the same for many winters. Some warriors say we should take Dun Baldar and leave nothing standing, and the elders say we should only take back what is ours." } },
      choices = {
        { text = "Burn Dun Baldar. Leave them nothing.", next = "BACK", reply = "The warriors would cheer you. Drek'Thar would frown.", fx = { align = { honor = -1 } } },
        { text = "Take back the valley, no more.", next = "BACK", reply = "Elders always say so. The clan needs both kinds of voice, I suppose.", fx = { align = { honor = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xprecious = {
      lines = { { id = "xpr_default", text = "Not the gold, and not the blades, but the frostwolf hides. Every one comes from a wolf that died old and honoured, and only friends of the clan may wear them." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    xorc = {
      lines = { { id = "xor_default", text = "You know the snow better than the Stormpike ever will. Fight well, and when you come back, the clan will have stories to tell about you." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
  },

  topics = {
    drekthar = { { id = "xtp_drek", text = "Our elder shaman, and the clan's wisdom. Do what he asks and you will earn more than gear." } },
    stormpike = { { id = "xtp_storm", text = "Dwarves with long beards and short memories. They dig where they are not wanted." } },
   
    knows = { { id = "tp_knows", text = "Every hide, blade and crate in the keep passes through my count, and I know who has paid for which." } },
    _none = { { id = "tp_none", text = "I keep the clan's stores, not its gossip, so ask the warriors by the fire." } },
  },
}

-- Smith Regzar: Frostwolf Keep's smith, turning Stormpike scraps into clan armor.
P:NPC {
  key = "bg_regzar", id = 13176, name = "Smith Regzar",
  bible = "bibles/alterac_valley.md", role = "blacksmith", tier = "quest",
  communities = { "frostwolf" }, temper = { "gruff", "proud" }, values = { "industrious", "proud" },
  notices = { "class" },

  impression = {
    first = "He hammers like each blow is a Stormpike skull.",
    third = "{name} brought armor scraps to Smith Regzar at Frostwolf Keep.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You come back to the forge! Good, the fire burns hotter when you bring dwarf iron, and I am glad to see you." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Here again? Bring scraps or bring nothing, because the forge is hungry and I am busy." },
    { id = "g_default", text = "You bring scraps? Good, the forge is hungry." },
    { id = "g_back", when = { metBefore = true }, text = "You return to my anvil. Bring more dwarf iron, and I will make it Frostwolf iron." },
    { id = "g_scraps", when = { questActive = TODO_QUEST("Enemy Booty") }, text = "Armor scraps from the Stormpike dead, as many as you can carry. Dwarven iron is good iron, even on the wrong side." },
  },

  notice = {
    { id = "n_plate", cat = "class", when = { class = "WARRIOR" },
      text = "Plate, scarred by Stormpike axes. Bring it to me when the fight is done." },
  },

  start = "hello",
  nodes = {
    w2_peace = {
      lines = {
        { id = "w2_peace_l", text = "Ploughs. My grandfather made them on the plains before the Horde, and I have never made one. Drek'Thar says that when the valley is ours alone, the clan will plant on the low meadows, and I mean to be the one who makes the iron for it." },
      },
      choices = {
        { text = "Could a Frostwolf smith learn to make ploughs?", next = "w2_peace2" },
        { text = "Let me take this another way, smith.", next = "BACK" },
      },
    },
    w2_peace2 = {
      lines = {
        { id = "w2_peace2_l", text = "A plough is only a blade turned toward the earth instead of a throat. I could make one tomorrow. Whether I can make one without thinking of what else the iron could have been, that I do not yet know." },
      },
      choices = {
        { text = "I'd like to talk about something else, smith.", next = "BACK" },
      },
    },
    reg_fa1 = {
      lines = {
        { id = "reg_fa1_1", text = "He taught me with his fists as much as his hammer. He made blades for Durotan when the clan first came to the valley, and the old chieftain carried one of them until the day he was killed." },
      },
      choices = {
        { text = "What happened to that blade?", next = "reg_fa2" },
        { text = "I'd like to talk about something else, smith.", next = "BACK" },
      },
    },
    reg_fa2 = {
      lines = {
        { id = "reg_fa2_1", text = "It was lost with Durotan, in the woods far below, when the assassins came for him and his mate. Thrall was found beside them as a babe, and the blade was gone, and my father never forgave himself for not making a better one." },
      },
      choices = {
        { text = "No blade could have saved him.", next = "reg_fa3" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    reg_fa3 = {
      lines = {
        { id = "reg_fa3_1", text = "True, and my father knew it, but a smith always thinks his steel should have been stronger. When Thrall came back to us grown, my father put down his hammer for the first time in my life, and stood a long while looking at him." },
      },
      choices = {
        { text = "That's a fine thing to have made. Something else.", next = "BACK" },
      },
    },
    reg_met1 = {
      lines = {
        { id = "reg_met1_1", text = "Whatever the mountains give us, which is not much, and whatever the dwarves bring, which is a great deal. Coldtooth Mine gives good iron when the clan holds it, and when the Stormpike take it, we take it back." },
      },
      choices = {
        { text = "The mines change hands often.", next = "reg_met2" },
        { text = "I've fought for Coldtooth myself.", next = "reg_met2", when = { faction = "Horde", minLevel = 51 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    reg_met2 = {
      lines = {
        { id = "reg_met2_1", text = "Every day, it seems, and each time the kobolds are still there, digging as if nothing had happened. I think they do not care who owns the mine so long as they can keep digging, and I almost envy them." },
      },
      choices = {
        { text = "They have the right idea. Back to other matters.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Smith Regzar of the Frostwolves, and this forge has burned since the clan came to the valley. Bring me armor scraps off the Stormpike dead, and I will make the clan's warriors stronger." },
        { id = "h_orc", when = { race = "Orc" },
          text = "An orc who knows the weight of good steel. The Frostwolves forged their own blades when the rest of the Horde took demon gifts." },
        { id = "h_more", tags = { "news" }, when = { questDone = 6741 },
          text = "The last scraps you brought became armor for three warriors. Bring more, and I will make more." },
      },
      again = {
        { id = "h_again", text = "The iron cools while you think. Speak." },
        { id = "h_again2", text = "Every word you waste is a blow I am not striking on this iron, so choose them well." },
      },
      choices = {
        { text = "What do you do with Stormpike scraps?", next = "scraps" },
        { text = "Dwarves are said to be the best smiths.", next = "dwarves" },
        { text = "How long has this forge burned?", next = "forge" },
        { text = "Show me your work, smith.", next = "work", when = { class = { "WARRIOR", "SHAMAN" } } },
        { text = "Your father kept this forge before you.", next = "reg_fa1" },
        { text = "What metal do Frostwolves prefer?", next = "reg_met1" },
        { text = "What will you forge once the dwarves are gone?", next = "w2_peace" },
        { text = "Keep the forge hot.", next = "END" },
      },
    },

    scraps = {
      lines = {
        { id = "sc_default", text = "Melt them, sort them, and forge them into armor for the clan's warriors. The dwarves send their iron into our valley, and I send it back at them in Frostwolf shape." },
      },
      choices = {
        { text = "Wearing the enemy's armor seems wrong.", next = "scraps_wrong" },
        { text = "Let me take this another way, smith.", next = "BACK" },
      },
    },
    scraps_wrong = {
      big = true,
      lines = {
        { id = "sw_default", text = "Wrong? The dead do not need it, and the living do. The Frostwolves learned in the snow to waste nothing, not even our enemies." },
      },
      choices = {
        { text = "Use everything. The dead don't need it.", next = "BACK", reply = "You understand the clan's way, and the snow will not waste you either.", fx = { align = { light = -1 } } },
        { text = "The fallen should be respected, even dwarves.", next = "BACK", reply = "Drek'Thar would agree with you. I respect them by using their iron well.", fx = { align = { light = 1 } } },
        { text = "Can we turn to something else, smith?", next = "BACK" },
      },
    },

    dwarves = {
      lines = {
        { id = "dw_default", text = "They are good, I will not lie, and Deepforge across the valley is better than most. But a Frostwolf blade has never broken in the cold, and theirs have." },
      },
      choices = {
        { text = "You know Murgot Deepforge?", next = "dwarves_murgot" },
        { text = "I have another question for you, smith.", next = "BACK" },
      },
    },
    dwarves_murgot = {
      lines = {
        { id = "dm_default", text = "His work I know well, from the armor we strip off his dead. He is a good smith, and I would like to break one of his anvils someday, to see if it is as strong as he thinks." },
      },
      choices = { { text = "Let me ask you about something else, smith.", next = "BACK" } },
    },

    forge = {
      lines = {
        { id = "fo_default", text = "Since Durotan led us here, and before I was born. My father kept it, and his father, and the fire has never gone out." },
      },
      choices = { { text = "I have another question for you, smith.", next = "BACK" } },
    },

    work = {
      lines = {
        { id = "wo_default", text = "Look at this edge; it will cut through dwarven mail like snow. Fight well with steel like this, and the clan will notice." },
      },
      choices = { { text = "I had something else on my mind, smith.", next = "BACK" } },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Iron, fire, and how to make a blade that lasts." } },
    _none = { { id = "tp_none", text = "I hammer steel, not words. Ask the shaman." } },
  },
}

-- Voggah Deathgrip: sends Frostwolf soldiers to raid Irondeep Mine.
P:NPC {
  key = "bg_voggah", id = 13817, name = "Voggah Deathgrip",
  bible = "bibles/alterac_valley.md", role = "questgiver", tier = "quest",
  communities = { "frostwolf" }, temper = { "fierce", "greedy" }, values = { "cunning", "practical" },
  notices = { "race" },

  impression = {
    first = "He grins like a wolf at the thought of dwarven crates.",
    third = "{name} spoke with Voggah Deathgrip about raiding Irondeep Mine.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You come back for more raiding! Good, I like a strong arm, and yours has filled many crates for me." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Still here? Bring me crates, or stop blocking the road to Irondeep." },
    { id = "g_default", text = "Strong arms on you. Good, because the dwarves have heavy crates." },
    { id = "g_back", when = { metBefore = true }, text = "Back for more raiding? Irondeep has plenty left." },
    { id = "g_iron", when = { questActive = 6985 }, text = "Irondeep Supplies, from the mine in the north. The troggs dig them up, and the dwarves think they own them." },
  },

  start = "hello",
  nodes = {
    q7_cold = {
      lines = { { id = "q7_cold_l", text = "Peons and kobolds, when we hold it, and the kobolds dig only because Masha Swiftcut stands over them with a blade. The Stormpike raid it as we raid Irondeep, so I know their thieves as well as they know me." } },
      choices = {
        { text = "Do you respect their raiders?", next = "q7_cold2" },
        { text = "I'd ask about something else.", next = "BACK" },
      },
    },
    q7_cold2 = {
      lines = { { id = "q7_cold2_l", text = "One of them, a dwarf with a red beard, carried two crates out of Coldtooth under my nose and waved as he went. I hate him, and I would drink with him after the war, and I do not think that is strange." } },
      choices = {
        { text = "That sounds like respect to me.", next = "BACK", reply = "Call it what you like. I will still break his arm if I catch him." },
        { text = "Enough about thieves. Something else.", next = "BACK" },
      },
    },
    q7_crate = {
      lines = { { id = "q7_crate_l", text = "I do. Iron ore, mostly, and salted mutton, and casks of dwarven ale that the warriors fight over. Once I found a crate full of nothing but beard wax, and I still do not know what war it was meant for." } },
      choices = {
        { text = "What happens to the ore?", next = "q7_crate2" },
        { text = "Beard wax. Right. Something else.", next = "BACK" },
      },
    },
    q7_crate2 = {
      lines = { { id = "q7_crate2_l", text = "It goes to Smith Regzar in the village, and he melts it into Frostwolf armor. There is no better joke in this valley than a dwarf's own iron turning his axe aside, and Regzar laughs every time he tells it." } },
      choices = {
        { text = "Their iron on our backs. I like that.", next = "BACK", reply = "Then bring me more crates, and you will wear some of it yourself." },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    w2_best = {
      lines = {
        { id = "w2_best_l", text = "A dwarf's beard comb, made of gold, from the pack of a Stormpike officer. It is worth nothing in battle, and I would not trade it for a wolf. I use it on my own hair now, and the dwarves who see it go red in the face." },
      },
      choices = {
        { text = "Did the officer come after it?", next = "w2_best2" },
        { text = "Let me ask you about something else, Voggah.", next = "BACK" },
      },
    },
    w2_best2 = {
      lines = {
        { id = "w2_best2_l", text = "He sent a messenger to Frostwolf Keep, offering ten crates of ore for its return. Drek'Thar laughed so hard he had to sit down. I kept the comb, and the clan kept its laughter, which was worth more than the ore." },
      },
      choices = {
        { text = "I have another question for you, Voggah.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I am Voggah Deathgrip, and I take things from the Stormpike. Their mine at Irondeep is full of supplies, and every crate we steal is one less they use against us." },
        { id = "h_orc", when = { race = "Orc" },
          text = "An orc! You know the value of a good raid, then. Our fathers lived on them before the camps." },
        { id = "h_done", tags = { "news" }, when = { questDone = 6985 },
          text = "Those crates were well taken. The dwarves are still counting what is missing." },
      },
      again = {
        { id = "h_again", text = "Be fast. The crates at Irondeep will not steal themselves, though I have hoped they might." },
        { id = "h_again2", text = "Say it, and then go and raid them." },
      },
      choices = {
        { text = "Tell me about Irondeep Mine.", next = "mine" },
        { text = "Raiding seems like a thief's work.", next = "thief" },
        { text = "How did you get your name?", next = "name" },
        { text = "My father raided too, before the humans caged him.", next = "camps", when = { race = "Orc" } },
        { text = "What's the best thing you've ever stolen?", next = "w2_best" },
        { text = "Who works our own mine at Coldtooth?", next = "q7_cold" },
        { text = "You must know what's inside those crates better than the dwarves.", next = "q7_crate" },
        { text = "I'll bring you your crates.", next = "END" },
      },
    },

    mine = {
      lines = {
        { id = "mi_default", text = "North of the bridge, near Dun Baldar, full of troggs who crawled up from the deep. The dwarves dug too far, and now they fight their own mine as well as us." },
      },
      choices = {
        { text = "Troggs this far north?", next = "mine_troggs" },
        { text = "Let me ask you about something else, Voggah.", next = "BACK" },
      },
    },
    mine_troggs = {
      lines = {
        { id = "mt_default", text = "The dwarves woke them, digging. Drek'Thar says the land does not like being cut open, and the troggs are its answer." },
      },
      choices = {
        { text = "Then the dwarves brought this on themselves.", next = "mine_themselves" },
        { text = "Let's speak of something else, Voggah.", next = "BACK" },
      },
    },
    mine_themselves = {
      big = true,
      lines = {
        { id = "ms_default", text = "We take advantage of it. What would you do with an enemy who digs his own grave?" },
      },
      choices = {
        { text = "Let them dig. The land will punish them.", next = "BACK", reply = "Patient words, and Drek'Thar would like you for them.", fx = { align = { order = 1 } } },
        { text = "Push them in. Raid harder while they're busy.", next = "BACK", reply = "Ha! That is how I think too, and why the dwarves fear me.", fx = { align = { order = -1 } } },
        { text = "Let me take this another way, Voggah.", next = "BACK" },
      },
    },

    thief = {
      lines = {
        { id = "th_default", text = "Thief? The Stormpike came into our valley and dug up our mountains. I only take back what they stole." },
      },
      choices = {
        { text = "The Stormpike would say the mountain is theirs.", next = "thief_claim" },
        { text = "I had something else on my mind, Voggah.", next = "BACK" },
      },
    },

    name = {
      lines = {
        { id = "na_default", text = "I caught a Stormpike scout by the throat in the first winter and did not let go. The clan named me for it, and I wear the name proudly." },
      },
      choices = {
        { text = "And the scout? Did he live?", next = "name_scout" },
        { text = "Let's speak of something else, Voggah.", next = "BACK" },
      },
    },
    thief_claim = {
      lines = {
        { id = "tc_default", text = "They say a great deal, and they put flags on everything they say it about. The Frostwolves were here when the dwarves were still drinking in Ironforge, and the snow remembers that even if they do not." },
      },
      choices = {
        { text = "Then their crates are fair game.", next = "BACK", reply = "Now you speak like a Frostwolf. Go and fill your arms." },
        { text = "I had something else on my mind, Voggah.", next = "BACK" },
      },
    },
    name_scout = {
      lines = {
        { id = "ns_default", text = "He lived, because I let go when Drek'Thar told me to, and the clan traded him back for three of ours. The dwarves call me Deathgrip as a curse now, and I like that even better." },
      },
      choices = {
        { text = "I'd like to talk about something else, Voggah.", next = "BACK" },
      },
    },
    camps = {
      lines = {
        { id = "cp_default", text = "Then he knew hunger and shame both, and so did mine. Thrall broke those camps, and the Frostwolves took him in when he had nothing, so every crate I take from the dwarves is a little of that debt repaid." },
      },
      choices = {
        { text = "Where is your father now?", next = "camps_father" },
        { text = "I have another question for you, Voggah.", next = "BACK" },
      },
    },
    camps_father = {
      lines = {
        { id = "cf_default", text = "Dead, in the camps, before Thrall came. I raid in his name, and when I bring a dwarven crate across the bridge, I tell him about it at the fire." },
      },
      choices = {
        { text = "Let\'s talk of something else.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Raids, crates, and where the dwarves keep their supplies." } },
    _none = { { id = "tp_none", text = "If there is no crate in it, then I do not care about it." } },
  },
}

-- Primalist Thurloga: summons Lokholar the Ice Lord with the blood of fallen Stormpike.
P:NPC {
  key = "bg_thurloga", id = 13236, name = "Primalist Thurloga",
  bible = "bibles/alterac_valley.md", role = "questgiver", tier = "quest",
  communities = { "frostwolf" }, temper = { "calm", "fierce" }, values = { "wise", "honorable" },
  notices = { "class", "race" },

  impression = {
    first = "She speaks to the cold as if it were an old friend.",
    third = "{name} spoke with Primalist Thurloga about Lokholar the Ice Lord.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return, and the ice welcomes you, friend. Lokholar stirs when you are near, and that pleases me." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back again. Lokholar is waiting, and so am I, so tell me plainly why you have come." },
    { id = "g_default", text = "The ice is stirring, and so are you. Have you come to help wake the winter's lord?" },
    { id = "g_back", when = { metBefore = true }, text = "You have returned to the Ice Lord's shadow. Lokholar is waiting, and I have waited with him." },
    { id = "g_blood", when = { questActive = 7385 }, text = "The blood of fallen Stormpike, gathered from the snow. Lokholar wakes only for blood." },
  },

  notice = {
    { id = "n_shaman", cat = "class", when = { class = "SHAMAN" },
      text = "You carry totems into this snow, shaman. The cold speaks to you as it speaks to me, I think." },
  },

  start = "hello",
  nodes = {
    w2_path = {
      lines = {
        { id = "w2_path_l", text = "The cold chose me. I was lost on the Frostwolf peaks as a girl, three nights in the snow, and on the third night something spoke to me in a voice like cracking ice. Drek'Thar found me alive and asked what I had heard." },
      },
      choices = {
        { text = "What did you tell him?", next = "w2_path2" },
        { text = "I'd like to talk about something else, Primalist.", next = "BACK" },
      },
    },
    w2_path2 = {
      lines = {
        { id = "w2_path2_l", text = "The truth: that Lokholar had told me I would wake him one day, and that I should not be afraid. Drek'Thar did not laugh. He took me into his tent and taught me the old words, and I have not been warm since." },
        { id = "w2_path2_l1", when = { class = "SHAMAN" }, text = "The truth, as you would have. Lokholar told me I would wake him one day, and that I should not be afraid. Drek'Thar taught me the old words, as your own teachers taught you, and I have not been warm since." },
      },
      choices = {
        { text = "Let's speak of something else, Primalist.", next = "BACK" },
      },
    },
    thl_sh1 = {
      lines = {
        { id = "thl_sh1_1", text = "Most do, and Drek'Thar most of all, for he taught me the old ways when I was young. But there are some who say we should not wake Lokholar at all, that the Ice Lord should sleep and the clan should fight with its own hands." },
      },
      choices = {
        { text = "What do you say to them?", next = "thl_sh2" },
        { text = "Can we turn to something else, Primalist?", next = "BACK" },
      },
    },
    thl_sh2 = {
      lines = {
        { id = "thl_sh2_1", text = "I say that the clan fought with its own hands in the snow for a generation, when the Horde forgot us. The spirits of this place sheltered us then, and if they choose to fight beside us now, I will not turn them away." },
      },
      choices = {
        { text = "The spirits chose the clan once.", next = "thl_sh3" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    thl_sh3 = {
      lines = {
        { id = "thl_sh3_1", text = "The clan has never forgotten it. When Gul'dan sent us into exile, the cold took us in, and that is a debt the Frostwolves will carry for as long as there is snow on these peaks." },
      },
      choices = {
        { text = "Then the debt is honoured. Something else.", next = "BACK" },
      },
    },
    thl_col1 = {
      lines = {
        { id = "thl_col1_1", text = "Every warrior who has fallen in these mountains, orc and dwarf and troll and ogre, back to the days before the Horde. The cold keeps them all, and when I call on Lokholar, I hear them whisper beneath the ice." },
      },
      choices = {
        { text = "What do they whisper?", next = "thl_col2" },
        { text = "I hear the earth's voice too.", next = "BACK", reply = "Then listen with me some night. The dead here whisper their names, so that someone remembers them.", when = { race = "Tauren" } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    thl_col2 = {
      lines = {
        { id = "thl_col2_1", text = "Their names, mostly, over and over, as if they are afraid to forget them. I try to remember a few each night, so that someone of the living carries them, and that is all a primalist can do for the dead." },
      },
      choices = {
        { text = "Then you carry many names. Back to other matters.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I am Thurloga, Primalist of the Frostwolves, and I call on Lokholar, the Ice Lord of these mountains. Bring me the blood of fallen Stormpike, and when there is enough, the winter itself will walk against them." },
        { id = "h_tauren", when = { race = "Tauren" },
          text = "A tauren, child of the Earth Mother. You understand the spirits of the land; the Ice Lord is one of them, though colder than you are used to." },
        { id = "h_lok", tags = { "news" }, when = { questDone = 6801 },
          text = "Lokholar walked because of you, and the Stormpike are still digging their dead from the ice." },
      },
      again = {
        { id = "h_again", text = "The cold listens too, so choose your words." },
        { id = "h_again2", text = "The cold has been quiet today, young one, and I have time for warm voices." },
      },
      choices = {
        { text = "Who is Lokholar?", next = "lok" },
        { text = "Why blood?", next = "blood" },
        { text = "The Alliance has a forest lord, I hear.", next = "ivus" },
        { text = "I hear the elements too, Primalist.", next = "shaman", when = { class = "SHAMAN" } },
        { text = "Do the shamans of the clan agree with you?", next = "thl_sh1" },
        { text = "What does the cold remember?", next = "thl_col1" },
        { text = "How did you become a Primalist?", next = "w2_path" },
        { text = "I'll bring you blood.", next = "END" },
      },
    },

    lok = {
      lines = {
        { id = "lo_default", text = "The spirit of winter in these mountains, old as the snow itself. He sleeps in the deep ice, and wakes when the blood of the valley's enemies calls him." },
      },
      choices = {
        { text = "Does he serve the Frostwolves?", next = "lok_serve" },
        { text = "I have another question for you, Primalist.", next = "BACK" },
      },
    },
    lok_serve = {
      lines = {
        { id = "ls_default", text = "He serves no one; he answers. The Frostwolves have lived in his snow for a generation, and he knows us, and the Stormpike are strangers to him." },
      },
      choices = {
        { text = "Waking spirits for war is dangerous.", next = "lok_danger" },
        { text = "Let's speak of something else, Primalist.", next = "BACK" },
      },
    },
    lok_danger = {
      big = true,
      lines = {
        { id = "ld_default", text = "I know, and I do not do it lightly. But the Stormpike have their druid and her ancient, and the clan will not face the forest without the winter at its side." },
      },
      choices = {
        { text = "The spirits should be left to rest.", next = "BACK", reply = "Perhaps they should, and they will rest again when the dwarves leave.", fx = { align = { light = 1 } } },
        { text = "Use every weapon. The dwarves would.", next = "BACK", reply = "You think like a warrior, not a shaman, but this is a war.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else, Primalist?", next = "BACK" },
      },
    },

    blood = {
      lines = {
        { id = "bl_default", text = "Blood is life, and life is what wakes the sleeping spirits. The Stormpike spill it on the snow every battle; I only gather it." },
      },
      choices = { { text = "Let me take this another way, Primalist.", next = "BACK" } },
    },

    ivus = {
      lines = {
        { id = "iv_default", text = "Ivus, the Forest Lord, woken by the Kaldorei druid with storm crystals from our dead. When the forest and the winter meet, the valley shakes." },
      },
      choices = { { text = "Let me ask you about something else, Primalist.", next = "BACK" } },
    },

    shaman = {
      lines = {
        { id = "sh_default", text = "Then listen to the cold here, young one. It is old and patient, and it remembers everything that has died in it." },
      },
      choices = { { text = "Let me ask you about something else, Primalist.", next = "BACK" } },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "The ice, the spirits of winter, and the price of waking them." } },
    the_elements = { { id = "tp_the_elements", text = "In this valley, the elements are cold and old, and they know the Frostwolves." } },
    _none = { { id = "tp_none", text = "The ice does not speak of that, and I will not speak for it." } },
  },
}

-- Jotek: Frostwolf wolf-rider handler, wanting ram hides for harnesses.
P:NPC {
  key = "bg_jotek", id = 13798, name = "Jotek",
  bible = "bibles/alterac_valley.md", role = "questgiver", tier = "quest",
  communities = { "frostwolf" }, temper = { "gruff", "fierce" }, values = { "practical", "loyal" },
  notices = { "class" },

  impression = {
    first = "He smells of wolf and leather, and his hands are scarred from both.",
    third = "{name} met Jotek, who makes harnesses for the Frostwolf Wolf Riders.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "The wolves caught your scent before I saw you, and they are glad, and so am I. Come, tell me how the hunt went." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back again? The wolves need harnesses and I need hides, so bring them or leave." },
    { id = "g_default", text = "You there, can you hunt rams? I need their hides, and the hills are full of them." },
    { id = "g_back", when = { metBefore = true }, text = "Back again. The wolves need harnesses, and I need hides." },
    { id = "g_hides", when = { questActive = 7002 }, text = "Ram hides, from the Alterac rams in the hills. The Stormpike ride them; we make harnesses from them." },
  },

  notice = {
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "Your bow is strung, hunter. You will find the rams easy prey, I think." },
  },

  start = "hello",
  nodes = {
    w2_wolf = {
      lines = {
        { id = "w2_wolf_l", text = "Grey-Ear, the old one by the forge, who sleeps through the noise. She carried me in three wars and now she is too slow to ride. I keep her with me anyway. A wolf who has given her life to the clan deserves to finish it beside a fire." },
      },
      choices = {
        { text = "Will you ride another?", next = "w2_wolf2" },
        { text = "I have another question for you, Jotek.", next = "BACK" },
      },
    },
    w2_wolf2 = {
      lines = {
        { id = "w2_wolf2_l", text = "When Grey-Ear goes to the spirits, I will take one of her pups. There is a black one in the last litter who already bites at harness straps. I think she knows what I do, and she does not approve of it yet." },
      },
      choices = {
        { text = "Let me ask you about something else, Jotek.", next = "BACK" },
      },
    },
    jot_pup1 = {
      lines = {
        { id = "jot_pup1_1", text = "Close, from the day it opens its eyes, so that it knows your scent before it knows its mother's. It sleeps at your feet, eats from your hand, and by the end of its first winter it will die for you, and you for it." },
      },
      choices = {
        { text = "Do the pups ever turn wild?", next = "jot_pup2" },
        { text = "I had something else on my mind, Jotek.", next = "BACK" },
      },
    },
    jot_pup2 = {
      lines = {
        { id = "jot_pup2_1", text = "Some do, and we let them go into the mountains, for a wolf that does not choose the clan cannot be forced into it. Those ones run with the wild packs, and sometimes they come back to the keep in the depths of winter, just to look at us." },
      },
      choices = {
        { text = "They remember the clan.", next = "jot_pup3" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    jot_pup3 = {
      lines = {
        { id = "jot_pup3_1", text = "Always, and I leave meat outside the gate when I see them, though the other handlers laugh at me. A wolf that was once clan is always clan, whether it carries a rider or not." },
      },
      choices = {
        { text = "That's a good rule. Something else.", next = "BACK" },
      },
    },
    jot_har1 = {
      lines = {
        { id = "jot_har1_1", text = "Every strap must be cut and stitched and oiled by hand, and a bad stitch means a rider on the ground. I make each harness to fit one wolf only, and I know every wolf in the keep by the size of its chest." },
      },
      choices = {
        { text = "Do you ride yourself?", next = "jot_har2" },
        { text = "I'm an orc. I've ridden wolves since I was young.", next = "BACK", reply = "You know a harness by feel, then. I ride each new one myself, around the keep, before a warrior trusts it.", when = { race = "Orc" } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    jot_har2 = {
      lines = {
        { id = "jot_har2_1", text = "Not in battle, for my hands are more use to the clan here than my axe is out there. But each new harness I ride once myself, around the keep, to know that it holds, and the wolves do not mind." },
      },
      choices = {
        { text = "A careful craftsman. Back to other matters.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I am Jotek, and I make the harnesses for the Frostwolf Wolf Riders. Bring me ram hides from the hills, and the riders will charge the Stormpike lines." },
        { id = "h_orc", when = { race = "Orc" },
          text = "An orc! You know the wolves are our brothers, and the riders our pride." },
      },
      again = {
        { id = "h_again", text = "Hurry, while the light holds; I can't cut harness straps by firelight without losing a finger." },
        { id = "h_again2", text = "One more question, and then go and hunt while there is light." },
      },
      choices = {
        { text = "Ram hides, for a wolf's harness?", next = "hides" },
        { text = "Tell me about the Wolf Riders.", next = "riders" },
        { text = "The Stormpike ride those rams.", next = "rams" },
        { text = "I can hunt rams easily.", next = "hunter", when = { class = "HUNTER" } },
        { text = "How do you raise a frost wolf pup?", next = "jot_pup1" },
        { text = "The harnesses look like hard work.", next = "jot_har1" },
        { text = "Which wolf is your own?", next = "w2_wolf" },
        { text = "I'll hunt your rams.", next = "END" },
      },
    },

    hides = {
      lines = {
        { id = "hi_default", text = "They are tough, and the harnesses must hold a frost wolf in full charge. Nothing else in this valley is strong enough." },
      },
      choices = { { text = "Can we turn to something else, Jotek?", next = "BACK" } },
    },

    riders = {
      lines = {
        { id = "ri_default", text = "Frostwolf warriors on frost wolves, as Durotan rode, charging through the snow. When enough harnesses are made, they ride, and the Stormpike scatter." },
      },
      choices = {
        { text = "The wolves are more than mounts to you.", next = "riders_wolves" },
        { text = "I have another question for you, Jotek.", next = "BACK" },
      },
    },
    riders_wolves = {
      lines = {
        { id = "rw_default", text = "They are clan. We raise them from pups, and they fight beside us, and when they die we mourn them as we mourn warriors." },
      },
      choices = {
        { text = "The Stormpike kill your wolves in battle.", next = "riders_killed" },
        { text = "I have another question for you, Jotek.", next = "BACK" },
      },
    },
    riders_killed = {
      big = true,
      lines = {
        { id = "rk_default", text = "And I remember each one. But we kill their rams, so we are even in that, at least." },
      },
      choices = {
        { text = "The beasts are innocent. Spare them when you can.", next = "BACK", reply = "Fair words, but war is not fair, and the rams will not thank you for them.", fx = { align = { honor = 1 } } },
        { text = "Kill their rams. Slow them down.", next = "BACK", reply = "Yes. Their cavalry is nothing without mounts.", fx = { align = { honor = -1 } } },
        { text = "Let me take this another way, Jotek.", next = "BACK" },
      },
    },

    rams = {
      lines = {
        { id = "ra_default", text = "That is why we take the hides. Every ram we skin is one fewer for the Stormpike Ram Riders." },
      },
      choices = { { text = "Let me ask you about something else, Jotek.", next = "BACK" } },
    },

    hunter = {
      lines = {
        { id = "hu_default", text = "Then bring many hides, and quickly. The riders are waiting." },
      },
      choices = { { text = "I'd like to talk about something else, Jotek.", next = "BACK" } },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Wolves and hides and the harnesses that join them; little else matters to me." } },
    _none = { { id = "tp_none", text = "I know wolves, and that is not about wolves, so ask someone else." } },
  },
}

-- Wing Commander Guse: Frostwolf war rider commander, called to strike with Stormpike soldiers' flesh.
P:NPC {
  key = "bg_guse", id = 13179, name = "Wing Commander Guse",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "quest",
  communities = { "frostwolf" }, temper = { "fierce", "proud" }, values = { "brave", "loyal" },
  notices = { "class" },

  impression = {
    first = "He paces like a caged beast, eager for the sky.",
    third = "{name} met Wing Commander Guse of the Frostwolf war riders.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return, and the war riders are glad. Come, my friend, help me take to the sky once more." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. Bring me what I asked for, or let me be." },
    { id = "g_default", text = "You freed me from the dwarves' cell. Now help me take to the sky again." },
    { id = "g_back", when = { metBefore = true }, text = "Back again. The war riders are waiting." },
    { id = "g_quest", when = { questActive = 6825 }, text = "Bring me the flesh of fallen Stormpike soldiers, and my war riders will strike." },
  },

  start = "hello",
  nodes = {
    w2_cell = {
      lines = {
        { id = "w2_cell_l", text = "Small, and dry, and very loud. The dwarves drank every night above my head and sang songs about killing orcs. By the end I knew the words better than they did. I sing them to the dwarves now when I burn their towers." },
      },
      choices = {
        { text = "Do the dwarves recognise the songs?", next = "w2_cell2" },
        { text = "Let's speak of something else, Wing Commander.", next = "BACK" },
      },
    },
    w2_cell2 = {
      lines = {
        { id = "w2_cell2_l", text = "Every note, and it makes them very angry. An angry dwarf aims badly. That is the one thing the cell taught me that I can use, and I am grateful to the Stormpike for the lesson." },
      },
      choices = {
        { text = "Let me ask you about something else, Wing Commander.", next = "BACK" },
      },
    },
    w2_feed = {
      lines = {
        { id = "w2_feed_l", text = "Meat, a great deal of it, and fresh. A war rider that has not eaten will not fly over the Stormpike guns. A war rider that has eaten Stormpike flesh flies over them screaming, and the dwarves scatter like goats." },
      },
      choices = {
        { text = "Do the beasts care whose flesh it is?", next = "w2_feed2" },
        { text = "Can we turn to something else, Wing Commander?", next = "BACK" },
      },
    },
    w2_feed2 = {
      lines = {
        { id = "w2_feed2_l", text = "No. But the dwarves do, and they know what we feed the beasts. That is half the reason I ask for it. A war is fought in the enemy's head before it is fought on his walls." },
      },
      choices = {
        { text = "It's grim, but it's war. The beasts need feeding.", next = "BACK", reply = "Yes. It is grim, and I do not pretend it is not. That is the only honour left in it.", fx = { align = { honor = 1 } } },
        { text = "Make the dwarves watch. Fear is a weapon.", next = "BACK", reply = "Fear is a weapon, aye, but a blunt one. Use it too often and they stop fearing.", fx = { align = { honor = -1 } } },
        { text = "Let me take this another way, Wing Commander.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Wing Commander Guse, of the Frostwolf war riders, and I sat too long in a Stormpike cell. Bring me the flesh of their soldiers to feed my mounts, and we will strike at Dun Baldar from the sky." },
        { id = "h_orc", when = { race = "Orc" },
          text = "An orc! Then you know the pride of the war riders." },
      },
      again = {
        { id = "h_again", text = "My beasts are hungry and I am tired of the ground. Ask, and then go." },
        { id = "h_again2", text = "Keep it short, and then go to the field. I have spent enough of my life sitting still." },
      },
      choices = {
        { text = "You feed your wind riders on dead dwarves?", next = "gu_flesh" },
        { text = "How were you captured?", next = "captured" },
        { text = "Why soldiers' flesh?", next = "flesh" },
        { text = "What are the war riders?", next = "riders" },
        { text = "My clan fought on wolfback. Why take to the sky?", next = "orc_sky", when = { race = "Orc" } },
        { text = "What was the Stormpike cell like?", next = "w2_cell" },
        { text = "How do you feed a war rider?", next = "w2_feed" },
        { text = "I'll bring you flesh.", next = "END" },
      },
    },

    gu_flesh = {
      lines = {
        { id = "guf_default", narr = "He scratches the neck of a wyvern tethered nearby, and it chuffs at him.", text = "It is an old way, older than the Horde: a war rider fed on its enemy's flesh flies harder at that enemy. And there is little else to feed them up here in the snow; the dwarves would do no different, if their gryphons ate orc." },
      },
      choices = {
        { text = "Do the gryphons eat orc?", next = "gu_fl_gryphon" },
        { text = "How did you come to lead the riders?", next = "gu_fl_lead" },
        { text = "War is war. Use what the battlefield gives you.", next = "gu_fl_war", fx = { align = { honor = -1 } } },
        { text = "There should be some honor even for the enemy's dead.", next = "gu_fl_honor", fx = { align = { honor = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    gu_fl_gryphon = {
      lines = {
        { id = "gufg_default", text = "I have never asked, and I do not want to know. Some things a soldier is better off not learning. The dwarves have their Wing Commanders and I have mine, and we meet in the air." },
      },
      choices = {
        { text = "Fair enough.", next = "BACK", reply = "Now, bring me what I asked for, and my riders will remind them we are here.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    gu_fl_lead = {
      lines = {
        { id = "gufl_default", text = "I rode messages over the canyons of Durotar. When the Frostwolves called for help, Thrall sent wings. I was the only one fool enough to volunteer for a cold valley full of dwarves. Then they caught me, and here we are." },
      },
      choices = {
        { text = "At least you're free now.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    gu_fl_war = {
      lines = {
        { id = "gufw_default", narr = "He grins, showing his tusks.", text = "You talk like a grunt of the old Horde. Drek'Thar would scold you for it, but my riders would cheer. Bring me the flesh, and we'll see who cheers louder." },
      },
      choices = {
        { text = "I'll bring it.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    gu_fl_honor = {
      lines = {
        { id = "gufh_default", text = "Honor? I spent a month in their cell listening to them sing about cutting off orc ears. I'll give their dead to my wyverns and sleep soundly. But I'll not desecrate them beyond that, if it eases you." },
      },
      choices = {
        { text = "It does, a little.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    captured = {
      lines = {
        { id = "ca_default", text = "Shot down over Stonehearth by dwarven guns, and dragged into their bunker. The dwarves fed me bread and called it mercy." },
      },
      choices = {
        { text = "They kept you alive, though.", next = "captured_alive" },
        { text = "I'd like to talk about something else, Wing Commander.", next = "BACK" },
      },
    },
    captured_alive = {
      lines = {
        { id = "cl_default", text = "I still do not understand why. Perhaps they hoped to trade me, or perhaps dwarves have honor after all." },
      },
      choices = {
        { text = "Show them the same mercy?", next = "captured_mercy" },
        { text = "Let me take this another way, Wing Commander.", next = "BACK" },
      },
    },
    captured_mercy = {
      big = true,
      lines = {
        { id = "cm_default", text = "I have thought of it in the cell, many nights. What would you do, if a Stormpike lay at your feet?" },
      },
      choices = {
        { text = "Spare him. Honor demands it.", next = "BACK", reply = "Perhaps you are right, and I will think on it more before I fly again.", fx = { align = { light = 1 } } },
        { text = "Kill him. Mercy is weakness here.", next = "BACK", reply = "The clan agrees, here in the snow.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else, Wing Commander.", next = "BACK" },
      },
    },

    flesh = {
      lines = {
        { id = "fl_default", text = "The war riders need to be fed, and the Stormpike are fat on their beer and bread. Bring enough, and my riders will be strong enough to strike." },
      },
      choices = {
        { text = "Feeding the dead to beasts is a grim errand.", next = "flesh_grim" },
        { text = "I have another question for you, Wing Commander.", next = "BACK" },
      },
    },

    riders = {
      lines = {
        { id = "ri_default", text = "Great beasts of the air, and orcs brave enough to ride them. When we strike, the dwarves learn to fear the sky." },
      },
      choices = {
        { text = "Where did the Frostwolves find such beasts?", next = "riders_where" },
        { text = "Let me take this another way, Wing Commander.", next = "BACK" },
      },
    },
    flesh_grim = {
      lines = {
        { id = "fg_default", text = "Grim, and I do not ask you to enjoy it. But the dwarves fed my riders to their guns, so I feel no shame in feeding the dwarves to my riders." },
      },
      choices = {
        { text = "Let's speak of something else, Wing Commander.", next = "BACK" },
      },
    },
    riders_where = {
      lines = {
        { id = "rw_default", text = "They are wind riders from Kalimdor, brought across the sea when the Warchief led the Horde to Durotar. Orgrimmar sent us a few for this war, and they hate the cold almost as much as they hate dwarves." },
      },
      choices = {
        { text = "Then they suffer for the clan, like the rest of us.", next = "BACK", reply = "They suffer it better than some orcs I know." },
        { text = "Let's speak of something else, Wing Commander.", next = "BACK" },
      },
    },
    orc_sky = {
      lines = {
        { id = "os_default", text = "Fly or die, {class}; the dwarves taught us that. Their gryphons hunted our wolf riders on every open field, and a wolf cannot bite what it cannot reach." },
      },
      choices = {
        { text = "The wolves are still the clan's heart.", next = "BACK", reply = "I would never say otherwise in front of Drek'Thar." },
        { text = "Let's speak of something else, Wing Commander.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "I know the sky, the war riders and every one of the dwarves' bunkers." } },
    _none = { { id = "tp_none", text = "I fly, and talking I leave to others, so ask the shaman about such things." } },
  },
}

-- Wing Commander Jeztor: Frostwolf war rider commander, called to strike with Stormpike lieutenants' flesh.
P:NPC {
  key = "bg_jeztor", id = 13180, name = "Wing Commander Jeztor",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "quest",
  communities = { "frostwolf" }, temper = { "cunning", "proud" }, values = { "practical", "loyal" },
  notices = { "class" },

  impression = {
    first = "He speaks quietly, like a hunter waiting for the moment to strike.",
    third = "{name} met Wing Commander Jeztor of the Frostwolf war riders.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return, and I remember my debts to you well. Come, speak; the war riders are at your service." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You live, then. I remember debts, and I remember grudges, so tell me what you want quickly." },
    { id = "g_default", text = "You freed me. I remember debts, and I remember them well." },
    { id = "g_back", when = { metBefore = true }, text = "Back again. Have you brought what I asked?" },
    { id = "g_quest", when = { questActive = 6826 }, text = "The flesh of Stormpike lieutenants. My riders are hungry for it." },
  },

  start = "hello",
  nodes = {
    q7_wyv = {
      lines = { { id = "q7_wyv_l", text = "She came over the sea from Durotar as a hatchling, and she has hated the snow every day since. A wyvern is a creature of hot wind and red rock, so I wrap her wings in hides at night and she bites me for it in the morning." } },
      choices = {
        { text = "A desert beast, up in these mountains?", next = "q7_wyv2" },
        { text = "I'll leave her be. Something else.", next = "BACK" },
      },
    },
    q7_wyv2 = {
      lines = { { id = "q7_wyv2_l", text = "The dwarves have gryphons, and nothing else in the Horde flies. She is slower in the cold, so I strike in the hour after noon, when the sun has warmed the rock and the air rises under her." } },
      choices = {
        { text = "So the weather chooses your hour as much as the guard does.", next = "BACK", reply = "Yes. A patient rider listens to both, and the impatient ones stay in Stormpike cells." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_rival = {
      lines = { { id = "q7_rival_l", text = "Vipore. Ichman flies best and Slidore laughs loudest, but Vipore thinks, and a rider who thinks is the only kind I fear. She has twice been waiting for me where I meant to be." } },
      choices = {
        { text = "If you brought one of them down wounded, what then?", next = "q7_rival2" },
        { text = "Enough of the Stormpike. Something else.", next = "BACK" },
      },
    },
    q7_rival2 = {
      lines = { { id = "q7_rival2_l", text = "That has happened once, and I still have not decided if I chose well. Tell me what you would have done, and I will tell you if you agree with me." } },
      choices = {
        { text = "Spare a fallen rider. Trade them back like they traded you.", next = "BACK", reply = "I did exactly that. Drek'Thar said nothing, which from him is praise.", fx = { align = { light = 1 } } },
        { text = "Finish them. A freed rider comes back to burn us.", next = "BACK", reply = "Perhaps. Slidore came back, and he burns us still, so you may be right.", fx = { align = { light = -1 } } },
        { text = "I wasn't there. I won't judge it.", next = "BACK" },
      },
    },
    w2_when = {
      lines = {
        { id = "w2_when_l", text = "I wait for the change of the guard. The dwarves stand very still for hours, and then they grow restless and look forward to their relief. For a few breaths, no one is watching the sky. That is when we come." },
      },
      choices = {
        { text = "How long have you waited, at most?", next = "w2_when2" },
        { text = "Let's speak of something else, Wing Commander.", next = "BACK" },
      },
    },
    w2_when2 = {
      lines = {
        { id = "w2_when2_l", text = "Two days above Stonehearth, on a ledge, with my rider asleep beside me. The guard changed eleven times. On the twelfth, a dwarf dropped his gun to scratch his beard, and we burned the bunker before he picked it up." },
      },
      choices = {
        { text = "Can we turn to something else, Wing Commander?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Wing Commander Jeztor, of the Frostwolf war riders, freed from the Stormpike's cells by your hand. Bring me the flesh of their lieutenants, and my riders will strike where they are weakest." },
        { id = "h_troll", when = { race = "Troll" },
          text = "A troll. You know the value of a hunt, and the patience it takes." },
      },
      again = {
        { id = "h_again", text = "Softly, now; the wind carries words across the valley further than you'd think." },
        { id = "h_again2", text = "Lower your voice. The dwarves have ears." },
      },
      choices = {
        { text = "Why lieutenants?", next = "lieutenants" },
        { text = "What do you remember of your capture?", next = "capture" },
        { text = "You seem calmer than the other commanders.", next = "calm" },
        { text = "Patience I have, mon. Tell me where to wait.", next = "troll_wait", when = { race = "Troll" } },
        { text = "How do you choose when to strike?", next = "w2_when" },
        { text = "Tell me about the beast you ride.", next = "q7_wyv" },
        { text = "Which of the Stormpike wing commanders do you watch for?", next = "q7_rival" },
        { text = "I'll bring you what you need.", next = "END" },
      },
    },

    lieutenants = {
      lines = {
        { id = "li_default", text = "They lead the Stormpike lines, and when they fall, the soldiers scatter. A good strike aims at the head, not the body." },
      },
      choices = {
        { text = "That's a cold way to fight.", next = "lieutenants_cold" },
        { text = "Let's speak of something else, Wing Commander.", next = "BACK" },
      },
    },
    lieutenants_cold = {
      lines = {
        { id = "lc_default", text = "The valley makes it so. Everything here is cold, and those who fight warm die quickly." },
      },
      choices = {
        { text = "Is there no honor in it?", next = "lieutenants_honor" },
        { text = "I had something else on my mind, Wing Commander.", next = "BACK" },
      },
    },
    lieutenants_honor = {
      big = true,
      lines = {
        { id = "lh_default", text = "Honor is for warriors on the ground, face to face. In the sky, there is only the strike and the escape." },
      },
      choices = {
        { text = "Strike hard and fast. Winning matters most.", next = "BACK", reply = "You understand the sky, and you would make a fine war rider.", fx = { align = { honor = -1 } } },
        { text = "Even from the sky, we fight with honor.", next = "BACK", reply = "Perhaps you are right, for Drek'Thar would say the same.", fx = { align = { honor = 1 } } },
        { text = "Let's speak of something else, Wing Commander.", next = "BACK" },
      },
    },

    capture = {
      lines = {
        { id = "ca_default", text = "Cold, and dark, and the dwarves singing their drinking songs all night. That was the worst part." },
      },
      choices = {
        { text = "Dwarven songs can't be worse than a cell.", next = "capture_songs" },
        { text = "Can we turn to something else, Wing Commander?", next = "BACK" },
      },
    },

    calm = {
      lines = {
        { id = "ca2_default", text = "Guse is all fire, and Mulverick all thunder. I am the one who thinks before we strike, and they can grumble about it all they like." },
      },
      choices = {
        { text = "Do the other two listen to you?", next = "calm_listen" },
        { text = "Let me take this another way, Wing Commander.", next = "BACK" },
      },
    },
    capture_songs = {
      lines = {
        { id = "cs_default", text = "Ah, but you've never heard forty dwarves sing about their beards until dawn. I counted every guard change between the verses, though, and if they take me again I will know the way out." },
      },
      choices = {
        { text = "Let's speak of something else, Wing Commander.", next = "BACK" },
      },
    },
    calm_listen = {
      lines = {
        { id = "cl_default", text = "Guse listens after he has shouted, and Mulverick listens after he has crashed. Between the two of them I am always right eventually, which is the only kind of right a commander can expect." },
      },
      choices = {
        { text = "I'd like to talk about something else, Wing Commander.", next = "BACK" },
      },
    },
    troll_wait = {
      lines = {
        { id = "tw_default", text = "At the edge of Stonehearth, where the bunker's archers cannot see the ridge. When their lieutenants ride out to meet our charge, they leave the bunker thin, and a patient hunter does not need a second chance." },
      },
      choices = {
        { text = "And if they never ride out?", next = "troll_never" },
        { text = "Let me ask you about something else, Wing Commander.", next = "BACK" },
      },
    },
    troll_never = {
      lines = {
        { id = "tn_default", text = "Wait longer than they do. The Darkspear hunted the jungle that way for a thousand years, so I think you will not find it hard." },
      },
      choices = {
        { text = "I'd like to talk about something else, Wing Commander.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Ask me about the sky over this valley, and how to strike from it and live." } },
    _none = { { id = "tp_none", text = "That is not worth my thought, and it should not be worth yours while the war goes on." } },
  },
}

-- Wing Commander Mulverick: Frostwolf war rider commander, called to strike with Stormpike commanders' flesh.
P:NPC {
  key = "bg_mulverick", id = 13181, name = "Wing Commander Mulverick",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "quest",
  communities = { "frostwolf" }, temper = { "fierce", "loud" }, values = { "brave", "proud" },
  notices = { "class" },

  impression = {
    first = "Loud as thunder, he laughs at the danger of the sky.",
    third = "{name} met Wing Commander Mulverick of the Frostwolf war riders.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ha! You are back, my friend! Come, watch me fly, and we will make those dwarves weep together!" },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back, are you? Bring me flesh or bring me nothing, because I have no time for idle talk." },
    { id = "g_default", text = "Ha! You freed me from those stinking dwarves! Now let us make them pay!" },
    { id = "g_back", when = { metBefore = true }, text = "Ha! Look who it is! Have you come to watch me fly?" },
    { id = "g_quest", when = { questActive = 6827 }, text = "The flesh of Stormpike commanders! Bring it, and we will burn Dun Baldar from the sky!" },
  },

  start = "hello",
  nodes = {
    q7_above = {
      lines = { { id = "q7_above_l", text = "Like ants on a white table, with the Snowfall banner flicking back and forth in the middle! From up there the whole war is very small, until an arrow comes up to remind you it is not." } },
      choices = {
        { text = "Have you seen the Alliance's forest giant?", next = "q7_above2" },
        { text = "Ants on a table. Got it. Something else.", next = "BACK" },
      },
    },
    q7_above2 = {
      lines = { { id = "q7_above2_l", text = "Ivus, the tree that walks! Their druid Renferal calls it up with crystals, and it stamps across the valley crushing grunts like beetles. One day I will fly over it with a torch, and we will see how a forest lord likes fire!" } },
      choices = {
        { text = "Lokholar would make short work of it.", next = "BACK", reply = "Ha! Ice against wood, and the dwarves in between. I would pay to watch that." },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    q7_fear = {
      lines = { { id = "q7_fear_l", text = "Ha! Once, and only once. Balinda Stonehearth froze my wyvern's wing in the air over her bunker, and we fell like a stone until the ice cracked a breath above the ground." } },
      choices = {
        { text = "What did you do after you landed?", next = "q7_fear2" },
        { text = "Glad you lived. Something else.", next = "BACK" },
      },
    },
    q7_fear2 = {
      lines = { { id = "q7_fear2_l", text = "I laughed until my wyvern bit me, and then I flew straight back up so the dwarves would not see me shake. Fear is a wolf that follows you, warrior, and the only cure I know is to turn around and roar at it." } },
      choices = {
        { text = "I'll remember that when the wolf comes for me.", next = "BACK", reply = "Good! And roar loud, so I can hear you from the sky!" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    w2_loud = {
      lines = {
        { id = "w2_loud_l", text = "Flew over Dun Baldar at midnight and roared the Frostwolf war song into their chimney! Vanndar woke up, I am told, and fell out of his bed. The Stormpike shot at me for an hour and hit nothing but the moon." },
      },
      choices = {
        { text = "Was it worth the risk?", next = "w2_loud2" },
        { text = "I'd like to talk about something else, Wing Commander.", next = "BACK" },
      },
    },
    w2_loud2 = {
      lines = {
        { id = "w2_loud2_l", text = "Ha! It was worth every arrow. The next morning, half their guards were asleep at their posts, because none of them had slept. Drek'Thar said it was foolish. Then he sent me back the next week to do it again." },
      },
      choices = {
        { text = "Let me ask you about something else, Wing Commander.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Wing Commander Mulverick, the loudest of the war riders, and the dwarves learned that in their cells! Bring me the flesh of their commanders, and my riders will turn their hall to ash." },
        { id = "h_orc", when = { race = "Orc" },
          text = "An orc! Then you know the joy of the charge, and the war riders charge from the sky." },
      },
      again = {
        { id = "h_again", text = "Shout it, warrior, the wind is roaring and so am I!" },
        { id = "h_again2", text = "Ha! More questions?" },
      },
      choices = {
        { text = "What makes commanders' flesh worth more?", next = "commanders" },
        { text = "The dwarves held you in Dun Baldar?", next = "baldar" },
        { text = "You seem to enjoy this war.", next = "enjoy" },
        { text = "I'll shout louder than you when we charge.", next = "warrior", when = { class = "WARRIOR" } },
        { text = "What's the loudest thing you've ever done?", next = "w2_loud" },
        { text = "What does the Field of Strife look like from above?", next = "q7_above" },
        { text = "You don't strike me as someone who's ever been afraid.", next = "q7_fear" },
        { text = "I'll bring you what you need.", next = "END" },
      },
    },

    commanders = {
      lines = {
        { id = "co_default", text = "Kill the head, and the body falls! When the Stormpike commanders are dead, nothing stands between my riders and Vanndar's hall." },
      },
      choices = {
        { text = "Which commander falls first?", next = "commanders_first" },
        { text = "Can we turn to something else, Wing Commander?", next = "BACK" },
      },
    },

    baldar = {
      lines = {
        { id = "ba_default", text = "In the heart of their stronghold, where I shouted every night until they wished they had killed me. They should have!" },
      },
      choices = {
        { text = "Why didn't they?", next = "baldar_why" },
        { text = "I'd like to talk about something else, Wing Commander.", next = "BACK" },
      },
    },
    baldar_why = {
      lines = {
        { id = "bw_default", text = "Vanndar wanted to trade me, I think, or to show his dwarves a living orc. Fools, both reasons." },
      },
      choices = {
        { text = "Maybe Vanndar has honor.", next = "baldar_honor" },
        { text = "I'd like to talk about something else, Wing Commander.", next = "BACK" },
      },
    },
    baldar_honor = {
      big = true,
      lines = {
        { id = "bh_default", text = "Honor? He kept me in a cage! But perhaps he could have killed me and did not, and that is worth something." },
      },
      choices = {
        { text = "Then respect him, and kill him cleanly.", next = "BACK", reply = "Ha! I will, and I will do it from the sky where he can see me coming.", fx = { align = { honor = 1 } } },
        { text = "He's a dwarf. Burn his hall and laugh.", next = "BACK", reply = "Yes, that is the way, and I will laugh loudest of all!", fx = { align = { honor = -1 } } },
        { text = "I have another question for you, Wing Commander.", next = "BACK" },
      },
    },

    enjoy = {
      lines = {
        { id = "en_default", text = "I enjoy flying, and I enjoy watching dwarves run! The war just gives me reasons to do both." },
      },
      choices = {
        { text = "Someone ought to worry about you, Wing Commander.", next = "enjoy_worry" },
        { text = "Let's speak of something else, Wing Commander.", next = "BACK" },
      },
    },
    commanders_first = {
      lines = {
        { id = "cf_default", text = "Balinda Stonehearth, the human mage in the bunker, because she has frozen more of our warriors than winter has! After her, whoever is foolish enough to stand in her place." },
      },
      choices = {
        { text = "I'd like to talk about something else, Wing Commander.", next = "BACK" },
      },
    },
    enjoy_worry = {
      lines = {
        { id = "ew_default", text = "Jeztor worries enough for all three of us, and Guse broods about it, so there is no worrying left for me! When I die, I will die laughing over Dun Baldar, and the clan will sing that it was loud." },
      },
      choices = {
        { text = "Let me ask you about something else, Wing Commander.", next = "BACK" },
      },
    },
    warrior = {
      lines = {
        { id = "wa_default", text = "Ha! Many have said that, {class}, and none of them have done it. Come to the Field of Strife when my riders strike, and we will see whose voice the dwarves remember." },
      },
      choices = {
        { text = "Lok'tar ogar! They'll hear me in Ironforge.", next = "BACK", reply = "LOK'TAR! Ha, that was almost loud enough!" },
        { text = "Let's speak of something else, Wing Commander.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Flying, fighting, and shouting! I am the best at all three." } },
    _none = { { id = "tp_none", text = "Ha! That is boring. Ask me about the sky." } },
  },
}

---------------------------------------------------------------------------------------------------------------
-- MORE OF THE VALLEY: officers, vendors, mine troops and spirit guides of both sides
---------------------------------------------------------------------------------------------------------------

-- Athramanis: night elf bounty hunter in Dun Baldar; Staghelm's Requiem, troll mojo for Darnassus.
P:NPC {
  key = "bg_athramanis", id = 14187, name = "Athramanis", gender = "female",
  bible = "bibles/alterac_valley.md", role = "questgiver", tier = "quest",
  communities = { "stormpike" }, temper = { "cold", "patient" }, values = { "loyal", "precise" },

  impression = {
    first = "She speaks softly, and every word sounds like it has been aimed.",
    third = "{name} spoke with Athramanis, the Kaldorei bounty hunter of Dun Baldar.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return, hunter, and you walk a little quieter each time. Sit with me; I am glad of the company." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back again. Speak quietly and quickly, for I have bounties to settle and little patience to spare." },
    { id = "g_default", text = "You walk loudly for someone who hunts. Come, sit, and tell me what you have taken from the Horde." },
    { id = "g_back", when = { metBefore = true }, text = "You came back. Good. The Horde has not grown any fewer while you were gone." },
    { id = "g_enemy", when = { faction = "Horde" }, text = "A Horde soldier in Dun Baldar is either very brave or very lost. Either way, you will not leave with my bounty." },
  },

  start = "hello",
  nodes = {
    q7_bow = {
      lines = { { id = "q7_bow_l", text = "No. It was cut from a fallen limb of Teldrassil and strung with nightsaber gut, and it has never been out of my reach since. The dwarves admire it, and then they ask why it has no sight on it, as if a hunter needs a gun's eye." } },
      choices = {
        { text = "Doesn't the cold trouble the wood?", next = "q7_bow2" },
        { text = "A fine bow. Let's speak of something else.", next = "BACK" },
      },
    },
    q7_bow2 = {
      lines = { { id = "q7_bow2_l", text = "The wood endures, but the string grows brittle in the frost, and I lost one in my first week here with a Frostwolf in my sights. Now I keep it coiled under my cloak until the moment I draw, as the Dun Morogh hunters taught me." } },
      choices = {
        { text = "So you learn from dwarves after all.", next = "BACK", reply = "I learn from anyone who has survived a place longer than I have. Pride is a poor tracker." },
        { text = "I'll keep that in mind. Something else.", next = "BACK" },
      },
    },
    q7_dirk = {
      lines = { { id = "q7_dirk_l", text = "He buys hooves and I buy mojo, and he believes this makes us partners. He talks more in an hour than a Sentinel patrol says in a season, but his coin is good." } },
      choices = {
        { text = "Do the two of you compete for bounties?", next = "q7_dirk2" },
        { text = "He does talk. Something else.", next = "BACK" },
      },
    },
    q7_dirk2 = {
      lines = { { id = "q7_dirk2_l", text = "He keeps a tally of my trophies against his, in a ledger he thinks I have not seen. I am ahead by eleven, and I have not told him, because the look on his face when he finds out will be worth more than the bounty." } },
      choices = {
        { text = "So night elves do have a sense of humour.", next = "BACK", reply = "Ten thousand years is a long time to go without one. We hide it from the young races, that is all." },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    w2_before = {
      lines = {
        { id = "w2_before_l", text = "Nightsabers that had gone wild in Teldrassil's lower woods, and once a corrupted bear in Ashenvale that had killed three Sentinels. I hunted it for a month. When I finally loosed, I wept, for I knew it had once been a gentle creature." },
      },
      choices = {
        { text = "Do you weep for the Horde soldiers you hunt?", next = "w2_before2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w2_before2 = {
      lines = {
        { id = "w2_before2_l", text = "No. That is the difference between them and the bear. The bear did not choose what it became. The trolls who fight here chose their war, and they know what it costs. I weigh their trophies and I do not weep." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Athramanis, and I hunt for the Alliance in this valley. Darnassus pays for proof that its enemies have fallen, and I am the one who weighs that proof." },
      },
      again = {
        { id = "h_again1", text = "Lower your voice, and tell me what you need." },
        { id = "h_again2", text = "Quietly, if you would; my ears are tuned to the treeline, not to conversation." },
      },
      choices = {
        { text = "What does Darnassus want with troll trophies?", next = "b1" },
        { text = "Why is a night elf fighting with dwarves?", next = "b2" },
        { text = "Where do the best hunts lie?", next = "b3" },
        { text = "I am Kaldorei too, sister. Elune guide your arrows.", next = "b4", when = { race = "NightElf" } },
        { text = "What did you hunt before the war?", next = "w2_before" },
        { text = "That bow isn't dwarven make.", next = "q7_bow" },
        { text = "What do you make of Dirk Swindle, the gnome down the way?", next = "q7_dirk" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "Their foolish claim that they birthed the kaldorei is to be answered with force. Fandral Staghelm has given the order, and every troll on this field is to be cut down. Bring me their mojo, and Darnassus will know your name." } },
      choices = {
        { text = "Isn't collecting trophies a cruel business?", next = "b1_1" },
        { text = "The Horde earned this. Collect every trophy.", next = "BACK", reply = "Then bring me what you take, and I will see it counted.", fx = { align = { light = -1 } } },
        { text = "I'll fight them, but I won't cut trophies from the dead.", next = "BACK", reply = "Gentler than this valley, you are. Fight well, even so.", fx = { align = { light = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "It is a soldier's business, and war is cruel whether we keep count or not. The tally tells Darnassus who is fighting and who is merely talking." } },
      choices = {
        { text = "And you trust the tally?", next = "b1_1_1" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    b1_1_1 = {
      lines = { { id = "b111_d", text = "I trust what I can hold in my hand, and troll mojo has a stink no merchant can fake. Even now I can still smell them." } },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "The dwarves stood with us at Hyjal's shadow when the Alliance was young, and Darnassus remembers its friends. Besides, the Horde that marches here also marches in Ashenvale." } },
      choices = {
        { text = "Do the dwarves treat you well?", next = "b2_1" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "They are loud, and they drink until the walls shake, but they fight without fear. I have known worse companions in the forests." } },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    b3 = {
      lines = { { id = "b3_d", text = "Along the Field of Strife and in the shadow of Iceblood. The Frostwolves send their warriors in waves, and a patient hunter does not have to look far." } },
      choices = {
        { text = "Any advice for a hunter?", next = "b3_1" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    b3_1 = {
      lines = { { id = "b31_d", text = "Watch the ones who run toward the graveyards, for they always come back. Strike when they are alone, and never chase a wolf rider into the open." } },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b4 = {
      lines = { { id = "b4_d", text = "Ishnu-alah, kin. It warms me to hear our tongue in a land of stone and snow. Hunt with me, and we will make the Horde regret this valley." } },
      choices = {
        { text = "Do you miss Teldrassil?", next = "b4_1" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b4_1 = {
      lines = { { id = "b41_d", text = "Every night, when the moon rises over these mountains and there is no forest to catch its light. Then I remember why I came, and the longing grows quieter." } },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "The trails of the valley, the habits of the Horde, and the price of troll mojo in Darnassus." } },
    _none = { { id = "tp_none", text = "That is not something a hunter needs to know." } },
  },
}

-- Dirk Swindle: gnome bounty hunter of Dun Baldar, who pays for tauren hooves in Gnomeregan's name.
P:NPC {
  key = "bg_dirk_swindle", id = 14188, name = "Dirk Swindle", gender = "male",
  bible = "bibles/alterac_valley.md", role = "questgiver", tier = "quest",
  communities = { "stormpike" }, temper = { "cheerful", "shrewd" }, values = { "thrifty", "loyal" },

  impression = {
    first = "He grins like a merchant and talks like a sergeant, and you can never tell which one is lying.",
    third = "{name} haggled with Dirk Swindle, the gnomish bounty hunter in Dun Baldar.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Well met, my favourite hunter! I've the ledger open and the coin counted, so let's see what you've brought." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ahem. Please step away from the ledger, and tell me plainly if you've got any hooves." },
    { id = "g_default", text = "Ah, a customer! Well, a hunter, which is the same thing if you squint. What have you brought me?" },
    { id = "g_back", when = { metBefore = true }, text = "Ha, called it! I knew you had the look of someone who comes back. Have you got any hooves?" },
    { id = "g_enemy", when = { faction = "Horde" }, text = "Oh dear, oh dear, a member of the Horde, and in my stall too! Please step away from the ledger." },
  },

  start = "hello",
  nodes = {
    q7_ath = {
      lines = { { id = "q7_ath_l", text = "Terrifying, cousin, absolutely terrifying, and I mean that as the highest compliment a businessman can pay. She never haggles, never smiles, and she counts her mojo faster than I count my coins, which I find personally insulting." } },
      choices = {
        { text = "Have you ever tried to do business with her?", next = "q7_ath2" },
        { text = "I'll keep my distance, then. Something else.", next = "BACK" },
      },
    },
    q7_ath2 = {
      lines = { { id = "q7_ath2_l", text = "I offered to keep her books for a modest three percent, and she looked at me for so long I thought I might have died and not noticed. I've since lowered the offer to two, and I'm told she still hasn't blinked." } },
      choices = {
        { text = "Maybe try one percent.", next = "BACK", reply = "One percent! Now you're just being cruel, but I'll put it on the list." },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    q7_ledger = {
      lines = { { id = "q7_ledger_l", text = "Every hunter, every hoof and every copper, cross-referenced by date and by weather, because accuracy is what separates a bounty hunter from a butcher. I'd be delighted to open a column for you, if you'd like your name in the book." } },
      choices = {
        { text = "What does a name in the book get me?", next = "q7_ledger2" },
        { text = "Not today. Something else.", next = "BACK" },
      },
    },
    q7_ledger2 = {
      lines = { { id = "q7_ledger2_l", text = "Glory, mostly, since the copies go to Ironforge and the High Tinker reads the totals aloud to the exiles in Tinker Town. Some hunters love that, and some ask me to write them down as Anonymous, so which are you?" } },
      choices = {
        { text = "Write my name large. Let the Horde know who's coming.", next = "BACK", reply = "Large letters it is, with a flourish! I'll charge nothing extra for the flourish.", fx = { align = { honor = 1 } } },
        { text = "Leave my name out. Let the Horde wonder who hunts them.", next = "BACK", reply = "Anonymous, then, the busiest hunter in the valley. A ghost in the books is a ghost on the field, I suppose.", fx = { align = { honor = -1 } } },
        { text = "I'll think about it.", next = "BACK" },
      },
    },
    w2_buyers = {
      lines = {
        { id = "w2_buyers_l", text = "The Stormpike pay me, Ironforge pays them, and Gnomeregan's exiles pay me a little extra, since the High Tinker likes his reports detailed. Everybody pays somebody! That's what makes it an economy and not just a pile of hooves." },
      },
      choices = {
        { text = "Do you ever feel bad about it?", next = "w2_buyers2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    w2_buyers2 = {
      lines = {
        { id = "w2_buyers2_l", text = "Every night, cousin, right around the time I count my coin. Then I count it again and I feel slightly better. The tauren hunt gnomes on this field, and I'd rather be the one paying for hooves than the one being paid for." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Dirk Swindle, bounty hunter, reliable trader, and loyal son of Gnomeregan! I pay for proof that the Horde has lost a few soldiers, and the tauren make for very large proof indeed." },
      },
      again = {
        { id = "h_again1", text = "Time is money, you know, so spend it wisely." },
        { id = "h_again2", text = "Yes, yes, what is it now? Speak up; I've three ledgers open and none of them agrees with the others." },
      },
      choices = {
        { text = "You buy tauren hooves?", next = "b1" },
        { text = "Your name is Swindle. Should I trust you?", next = "b2" },
        { text = "You're a long way from Gnomeregan, aren't you?", next = "b3" },
        { text = "A fellow gnome! How's business, cousin?", next = "b4", when = { race = "Gnome" } },
        { text = "Who actually buys the trophies from you?", next = "w2_buyers" },
        { text = "What do you make of Athramanis?", next = "q7_ath" },
        { text = "I see you've got a column for every hunter in that ledger.", next = "q7_ledger" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "I do! Word is the tauren single out gnomes here and cut tufts of our glorious hair from the fallen. So we reciprocate: I want them de-hoofed, and I log every hoof." } },
      choices = {
        { text = "What happens to the hooves?", next = "b1_1" },
        { text = "The tauren chose their side. Pay me well.", next = "BACK", reply = "Now you sound like a proper partner! Bring the goods and I bring the coin.", fx = { align = { honor = -1 } } },
        { text = "I'll fight tauren, but I won't hack them apart.", next = "BACK", reply = "Honorable and poor, then. Well, the Guard pays for victories too.", fx = { align = { honor = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Some go to Ironforge as proof, and some go to the tanners, and I would rather not say where the rest go. A good businessman never wastes anything." } },
      choices = {
        { text = "That's a grim way to do business.", next = "b1_1_1" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    b1_1_1 = {
      lines = { { id = "b111_d", text = "War is grim, my friend, and I simply keep the books for it. Someone must, and I have lovely handwriting." } },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Ha! Everyone asks that, and I always say the same thing: my grandfather was a swindler, but I am an honest gnome with a dishonest name. Ask anyone in Dun Baldar!" } },
      choices = {
        { text = "And what do they say?", next = "b2_1" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "They say I pay on time, which is more than they can say about the quartermaster. That is all the reputation a gnome needs." } },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    b3 = {
      lines = { { id = "b3_d", text = "The High Tinker himself sent me to defend my gnomish brothers and sisters on this field. Gnomeregan is lost for now, but its people still have friends." } },
      choices = {
        { text = "Do you hope to go home someday?", next = "b3_1" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    b3_1 = {
      lines = { { id = "b31_d", text = "Every gnome does. The High Tinker says we will take it back, and until then, I save my coins for the day we need to rebuild." } },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    b4 = {
      lines = { { id = "b4_d", text = "Business is booming, cousin, which is a terrible joke given the state of Gnomeregan. Still, it is good to see a face at my own height for once." } },
      choices = {
        { text = "Any tips for a gnome on the battlefield?", next = "b4_1" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    b4_1 = {
      lines = { { id = "b41_d", text = "Stay low, stay quick, and let the dwarves stand in front. They are broader than we are, and they do not mind being hit." } },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Prices, ledgers, and which soldiers owe me coin." } },
    _none = { { id = "tp_none", text = "Hmm, no, that is not in my ledger." } },
  },
}

-- Commander Duffy: Stormpike commander who collects the medals of fallen Frostwolf wing commanders.
P:NPC {
  key = "bg_duffy", id = 13319, name = "Commander Duffy", gender = "male",
  bible = "bibles/alterac_valley.md", role = "questgiver", tier = "quest",
  communities = { "stormpike" }, temper = { "gruff", "proud" }, values = { "dutiful", "brave" },

  impression = {
    first = "A grizzled dwarf who measures the war by how many wolf riders have fallen from the sky.",
    third = "{name} spoke with Commander Duffy of the Stormpike Guard.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Welcome, soldier, welcome! Ye've brought somethin' shiny, I hope, for I'm always glad tae see ye." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Well? Have ye come tae talk or have ye come wi' medals? I've no time for the first." },
    { id = "g_default", text = "Soldier! Have ye come tae talk, or have ye come wi' somethin' shiny for me?" },
    { id = "g_back", when = { metBefore = true }, text = "Come tae help, have ye? Good, the Frostwolves are still flyin' their beasts over our heads." },
    { id = "g_enemy", when = { faction = "Horde" }, text = "A Frostwolf in Dun Baldar! Ye'd best be here tae surrender, for I've no other use for ye." },
  },

  start = "hello",
  nodes = {
    q7_bunk = {
      lines = { { id = "q7_bunk_l", text = "Stonehearth, every time. It sits closest tae the Frostwolves an' the wyverns come at it first, so it's the one I watch from my bunk window when I ought tae be sleepin'." } },
      choices = {
        { text = "Who holds the outpost there?", next = "q7_bunk2" },
        { text = "I'll keep an eye on it. Something else.", next = "BACK" },
      },
    },
    q7_bunk2 = {
      lines = { { id = "q7_bunk2_l", text = "Captain Balinda Stonehearth, a human mage wi' a temper colder than her spells. She's frozen more wyverns out o' the air than all my archers put together, an' the Frostwolves want her head for it more than they want Vanndar's." } },
      choices = {
        { text = "Then someone should be guarding her.", next = "BACK", reply = "Too right, an' she'd freeze anyone I sent for sayin' she needed it. Stubborn as a dwarf, that one." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_ale = {
      lines = { { id = "q7_ale_l", text = "Slidore's been spoiled by Aerie Peak swill an' the sound o' his own voice. Brogus Thunderbrew carries his barrels up the pass on a ram, an' I'll hear no word against a dwarf who'd do that for the Guard." } },
      choices = {
        { text = "Is it true he waters it?", next = "q7_ale2" },
        { text = "Fair enough. Something else, Commander.", next = "BACK" },
      },
    },
    q7_ale2 = {
      lines = { { id = "q7_ale2_l", text = "A wee bit, an' I'm the one who asked him tae. A soldier on the wall needs a warm belly an' a clear eye both, an' full Thunderbrew only gives ye the first." } },
      choices = {
        { text = "So you're the reason the ale is thin.", next = "BACK", reply = "Aye, an' ye'll keep that tae yerself, or Slidore will never let me hear the end o' it." },
        { text = "Enough about ale. Something else.", next = "BACK" },
      },
    },
    w2_medals = {
      lines = {
        { id = "w2_medals_l", text = "Nail them tae the beam over my bunk, one by one. There's eleven up there now, an' every one's a wing rider who'll no' be droppin' fire on Stonehearth again. I look at them before I sleep, an' I sleep better for it." },
      },
      choices = {
        { text = "Do you keep anything of your own fallen?", next = "w2_medals2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w2_medals2 = {
      lines = {
        { id = "w2_medals2_l", text = "A beard braid from every dwarf I've lost under my command. They're in a box under the bunk, an' I dinnae look at them before I sleep. I look at them on the bad mornin's, tae remember why I nail up the medals." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Commander Duffy, Stormpike Guard. The Frostwolves send their wing commanders over our walls, an' every one that falls carries a medal I'd like tae see on my table." },
      },
      again = {
        { id = "h_again1", text = "Talk while I sharpen, soldier; the wyverns came low over the wall last night." },
        { id = "h_again2", text = "Out wi' it." },
      },
      choices = {
        { text = "Tell me about these fallen sky lords.", next = "b1" },
        { text = "How goes the war, Commander?", next = "b2" },
        { text = "Where are you from, Commander?", next = "b3" },
        { text = "I'm a warrior, Commander. Point me at them.", next = "b4", when = { class = "WARRIOR" } },
        { text = "What do you do with the medals once you have them?", next = "w2_medals" },
        { text = "Which of our bunkers worries you most?", next = "q7_bunk" },
        { text = "Slidore says Dun Baldar has no ale worth the name.", next = "q7_ale" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "The Frostwolf wing commanders ride their great wyverns an' rain fire on our soldiers. Bring down Guse, Jeztor, or Mulverick, an' bring me their medals as proof." } },
      choices = {
        { text = "What do their medals prove?", next = "b1_1" },
        { text = "They're soldiers too. Let's take them alive if we can.", next = "BACK", reply = "Alive? Ye're a softer sort than I thought, but I'll no' argue wi' a captured commander.", fx = { align = { honor = 1 } } },
        { text = "Bring them down hard and leave nothing standing.", next = "BACK", reply = "Now that's the spirit I like tae hear!", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Proof, lad, an' proof wins the Guard more than gold. Every medal I hand tae Vanndar tells him the sky is ours again." } },
      choices = {
        { text = "And what do I get for it?", next = "b1_1_1" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    b1_1_1 = {
      lines = { { id = "b111_d", text = "Ye'll get the thanks o' the Guard, a fair reward, an' a story worth tellin' in any tavern in Ironforge. That's more than most soldiers get." } },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "It goes, which is the best I can say for it. We hold the north, they hold the south, an' the dead pile up in the middle like snowdrifts." } },
      choices = {
        { text = "Can it be won?", next = "b2_1" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "Aye, if we stop the wolves at the bridges an' strike while they're still countin' their dead. Vanndar believes it, an' so do I." } },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    b3 = {
      lines = { { id = "b3_d", text = "Born in Dun Morogh, raised in the Ironforge barracks, an' sent here when the King decided the valley was worth fightin' for. I've no' seen a warm day since." } },
      choices = {
        { text = "Do you miss Ironforge?", next = "b3_1" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    b3_1 = {
      lines = { { id = "b31_d", text = "I miss the forges an' the ale, an' I miss sleepin' without a sword by my bed. But a soldier goes where he's sent." } },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    b4 = {
      lines = { { id = "b4_d", text = "Ha! A proper fighter, an' no mistake. Go wi' the Ram Riders, an' strike at their flanks while their wing commanders are busy." } },
      choices = {
        { text = "Any advice for the fight?", next = "b4_1" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b4_1 = {
      lines = { { id = "b41_d", text = "Keep yer shield high when the wyverns come in low, an' never chase a rider into the Frostwolf graveyard. Too many good lads died that way." } },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "The Frostwolf commanders, the skies over Dun Baldar, and how many of them I've seen fall." } },
    _none = { { id = "tp_none", text = "I've no' heard o' that, soldier." } },
  },
}

-- Commander Louis Philips: Forsaken commander at Tower Point, brother of the Alliance's Karl Philips.
P:NPC {
  key = "bg_louis_philips", id = 13154, name = "Commander Louis Philips", gender = "male",
  bible = "bibles/alterac_valley.md", role = "questgiver", tier = "quest",
  communities = { "frostwolf" }, temper = { "cold", "bitter" }, values = { "loyal", "disciplined" },

  impression = {
    first = "His voice is dry as old bone, and when he speaks of his brother, it grows drier still.",
    third = "{name} spoke with Commander Louis Philips at Tower Point.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return, and I find I am almost pleased. That is rare for me these days, so do take it as a compliment." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Still standing, I see. Punctuality I appreciate; your manner I do not, so state your business and go." },
    { id = "g_default", text = "Living soldier, I presume you've come with orders, or bones. I have use for both." },
    { id = "g_back", when = { metBefore = true }, text = "You return on time. I appreciate punctuality; it is one of the few habits death did not take from me." },
    { id = "g_enemy", when = { faction = "Alliance" }, text = "Alliance. You smell of the living and of my brother's banner. Leave before I lose my patience." },
  },

  start = "hello",
  nodes = {
    q7_garr = {
      lines = { { id = "q7_garr_l", text = "Frostwolf bowmen, mostly, orcs who shoot well and say little, which suits me. They were uneasy at first with a dead man giving orders, but an arrow doesn't care who tells it where to go." } },
      choices = {
        { text = "How does a tower fall here?", next = "q7_garr2" },
        { text = "Good to know. Something else.", next = "BACK" },
      },
    },
    q7_garr2 = {
      lines = { { id = "q7_garr2_l", text = "The Alliance kills the bowmen and plants their banner on the roof, and then they wait, because the tower does not burn at once. If we take the banner back before the fire is lit, the tower stands, and that short wait is the whole of our hope." } },
      choices = {
        { text = "Then I'll watch for their banner.", next = "BACK", reply = "Do. Pull it down and burn it, and I'll consider you useful." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_war = {
      lines = { { id = "q7_war_l", text = "I did, and I marched into these very mountains after it, when Lord Perenolde had sold the Alliance to the orcs. Terenas sent us to break Alterac, and we broke it so thoroughly that nobody has lived in it properly since." } },
      choices = {
        { text = "Was Terenas right to crush Alterac?", next = "q7_war2" },
        { text = "History aside. Something else.", next = "BACK" },
      },
    },
    q7_war2 = {
      lines = { { id = "q7_war2_l", text = "I believed so, then, with all the conviction of the living. Now Terenas is dead by his son's hand and his kingdom is ours, so I ask you instead, since you still have a pulse to be certain with." } },
      choices = {
        { text = "A traitor kingdom had to be broken. Terenas kept the peace.", next = "BACK", reply = "A loyal subject of a king who no longer exists. I envy your certainty.", fx = { align = { order = 1 } } },
        { text = "Terenas broke Alterac to take its land. Kings are all the same.", next = "BACK", reply = "Cynical, and probably correct. The Dark Lady would like you.", fx = { align = { order = -1 } } },
        { text = "It was before my time.", next = "BACK" },
      },
    },
    w2_life = {
      lines = {
        { id = "w2_life_l", text = "A captain's commission, a house near the capital and a wife who sang badly in the mornings. Karl and I joined the army the same day. We were the Philips brothers, and the sergeants could not tell us apart." },
      },
      choices = {
        { text = "What became of your wife?", next = "w2_life2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    w2_life2 = {
      lines = {
        { id = "w2_life2_l", text = "She died of the plague in the first winter, and she did not rise. I looked for her among the Forsaken for a long time. I am told that is common, and that it passes. It has not passed yet, but it has grown quieter." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Commander Louis Philips, and I hold Tower Point for the Frostwolves. In life I was a soldier of Lordaeron. Now I am a soldier of the Dark Lady, and the difference is less than you would think." },
      },
      again = {
        { id = "h_again1", text = "Something else, then? Speak; the tower is quiet, and I find quiet harder to bear than noise." },
        { id = "h_again2", text = "Continue. I have the patience of the dead, but not their silence." },
      },
      choices = {
        { text = "You have a brother among the Alliance?", next = "b1" },
        { text = "Human bones? What are they for?", next = "b2" },
        { text = "What is Tower Point like?", next = "b3" },
        { text = "A fellow Forsaken. How fares the Dark Lady's war?", next = "b4", when = { race = "Scourge" } },
        { text = "What was your life in Lordaeron like?", next = "w2_life" },
        { text = "Who holds Tower Point beside you?", next = "q7_garr" },
        { text = "A Lordaeron soldier must have fought the Second War.", next = "q7_war" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "Karl. He commands for the Stormpike in Dun Baldar, and he looks at me as if I were a ghost he would rather forget. Perhaps I am." } },
      choices = {
        { text = "Do you hate him?", next = "b1_1" },
        { text = "Then kill him. He chose the living.", next = "BACK", reply = "Yes, he did, and that choice will cost him.", fx = { align = { light = -1 } } },
        { text = "He's still your brother. Spare him if you can.", next = "BACK", reply = "A sentimental thought, but I will not forget you said it.", fx = { align = { light = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Hate takes warmth, and I have very little of that left. I would like him to understand what the living did to us, and if he cannot, then I would like his head." } },
      choices = {
        { text = "Could you ever make peace with him?", next = "b1_1_1" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    b1_1_1 = {
      lines = { { id = "b111_d", text = "Peace would require him to admit that the Forsaken are still people. I do not expect it, but I would be lying if I said I never wondered." } },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "I do extra work on the side for the Dark Apothecaries of the Undercity. They want human bone chips for their cure for the human condition, and the Stormpike field plenty of humans." } },
      choices = {
        { text = "Isn't that a grim request?", next = "b2_1" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "It is a practical one. The living bury their bones and forget them, and the Forsaken put them to use. I find that wiser." } },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    b3 = {
      lines = { { id = "b3_d", text = "Cold, high, and quiet, until the Alliance comes. Then it is loud for a while, and then quiet again." } },
      choices = {
        { text = "Will it hold?", next = "b3_1" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    b3_1 = {
      lines = { { id = "b31_d", text = "It held last night, and it will hold tonight. Beyond that, I make no promises to anyone." } },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    b4 = {
      lines = { { id = "b4_d", text = "Well enough, cousin, and better here than in many places. The orcs fight beside us without too many questions, and I value that more than I expected." } },
      choices = {
        { text = "Do the orcs trust us?", next = "b4_1" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    b4_1 = {
      lines = { { id = "b41_d", text = "They trust our blades, and that is enough. Drek'Thar has never once asked what I eat." } },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Tower Point, the dead of this valley, and what the living refuse to remember." } },
    _none = { { id = "tp_none", text = "I do not know, and I do not care to." } },
  },
}

-- Corporal Noreg Stormpike: Stormpike corporal in Dun Baldar, eager to send soldiers after Frostwolf orcs.
P:NPC {
  key = "bg_noreg_stormpike", id = 13447, name = "Corporal Noreg Stormpike", gender = "male",
  bible = "bibles/alterac_valley.md", role = "questgiver", tier = "quest",
  communities = { "stormpike" }, temper = { "boisterous", "eager" }, values = { "brave", "loyal" },

  impression = {
    first = "A young dwarf with a booming voice and a habit of shouting 'orcs' far too often.",
    third = "{name} took orders from Corporal Noreg Stormpike in Dun Baldar.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "It's you, {g:lad|lass}, an' I'm so glad! Sit doon an' tell me all about the orcs ye've killed, every last one." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Och, you. I'm busy, so if ye've no tales o' orc-killin', then off ye go." },
    { id = "g_default", text = "Another soldier! Come here, {g:lad|lass}, an' let me tell ye about the orcs!" },
    { id = "g_back", when = { metBefore = true }, text = "Back again! Have ye killed any more orcs yet? I want tae hear all about it." },
    { id = "g_enemy", when = { faction = "Horde" }, text = "A Frostwolf? Here? In the middle o' Dun Baldar? Somebody fetch my axe!" },
  },

  start = "hello",
  nodes = {
    q7_clan = {
      lines = { { id = "q7_clan_l", text = "We're no' apart, lad, we're just farther away! Vanndar brought the clan north tae dig in Alterac for ore an' old relics, an' the Frostwolves had already set up house in the valley's south end, which nobody told us about." } },
      choices = {
        { text = "So the war started over digging rights?", next = "q7_clan2" },
        { text = "That's enough history. Something else.", next = "BACK" },
      },
    },
    q7_clan2 = {
      lines = { { id = "q7_clan2_l", text = "That's how the sergeant tells it. The orcs say we woke their mountain an' we say they're squattin' in it, an' meanwhile the Stormpike Guard's made up o' half the young dwarves in Dun Morogh, all lookin' for somethin' tae swing at." } },
      choices = {
        { text = "Including you.", next = "BACK", reply = "Aye, includin' me, an' I'd no' be anywhere else! Well, maybe somewhere warmer." },
        { text = "Let's change the subject.", next = "BACK" },
      },
    },
    q7_axe = {
      lines = { { id = "q7_axe_l", text = "No, an' it was my granda's, which is the part I've no' told my mother. Murgot Deepforge made me a new one out o' Guard iron, an' it's a fine axe, but it doesnae know my hand yet." } },
      choices = {
        { text = "How does an axe learn your hand?", next = "q7_axe2" },
        { text = "Your secret's safe. Something else.", next = "BACK" },
      },
    },
    q7_axe2 = {
      lines = { { id = "q7_axe2_l", text = "Ye swing it every mornin' till yer arms ache, an' ye sharpen it every night, an' one day it sits right an' ye cannae say when it happened. Murgot says the same about wives, but I'm no' askin' him how he'd know." } },
      choices = {
        { text = "Swing it at an orc. That's the quickest lesson.", next = "BACK", reply = "Ha! Aye, that's the plan, if they'd ever come near my wall." },
        { text = "I'll let you get back to practice.", next = "BACK" },
      },
    },
    w2_count = {
      lines = {
        { id = "w2_count_l", text = "Four, an' a half! The half was a grunt who ran off wi' my axe in his shoulder, an' I'm countin' him, for I never got the axe back. My sergeant says I talk about it more than I fight, which is a terrible lie." },
      },
      choices = {
        { text = "Is it a lie?", next = "w2_count2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w2_count2 = {
      lines = {
        { id = "w2_count2_l", text = "Well, maybe a wee lie. The truth is I've been on wall duty for two months, an' I've seen more snow than orcs. But when the next push comes, I'll be at the front, an' I'll get my axe back from that grunt." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Corporal Noreg Stormpike, an' aye, the name means what ye think it means, though I'm a long way down the family tree. I'm lookin' for soldiers who want tae kill orcs, an' I'm lookin' right at ye." },
      },
      again = {
        { id = "h_again1", text = "Aye? What else? Out wi' it, before somebody shouts 'orcs' an' I have tae run." },
        { id = "h_again2", text = "More questions, eh? Ask away!" },
      },
      choices = {
        { text = "You want me to kill orcs?", next = "b1" },
        { text = "Are you related to Vanndar?", next = "b2" },
        { text = "What's it like serving in Dun Baldar?", next = "b3" },
        { text = "A fellow dwarf! How goes the clan?", next = "b4", when = { race = "Dwarf" } },
        { text = "Have you killed many orcs yourself?", next = "w2_count" },
        { text = "Do the Stormpike keep apart from Ironforge?", next = "q7_clan" },
        { text = "You never did get that axe back, did you?", next = "q7_axe" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "I want ye tae kill a great many orcs! The Frostwolves are swarmin' the valley, an' every one ye bring down is one less tae come knockin' at our gate." } },
      choices = {
        { text = "Why do you hate them so much?", next = "b1_1" },
        { text = "Then let's kill every one of them!", next = "BACK", reply = "Aye, every last one! MORE ORCS!", fx = { align = { order = -1 } } },
        { text = "I'll fight them, but I'll keep my head clear.", next = "BACK", reply = "A cool head, eh? Well, someone's got tae have one.", fx = { align = { order = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Hate's a strong word, but they burned my cousin's mine an' chased my clan out o' half the valley. I've good reasons, lad." } },
      choices = {
        { text = "Do they have reasons too?", next = "b1_1_1" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    b1_1_1 = {
      lines = { { id = "b111_d", text = "Aye, I suppose they think the valley's theirs. But we dug it, an' we bled for it, an' that counts for somethin'." } },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Distantly, aye, though the General doesnae always remember my name. Still, I carry it proud an' I mean tae earn it." } },
      choices = {
        { text = "How will you earn it?", next = "b2_1" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "By killin' more orcs than any Stormpike before me! An' by livin' long enough tae tell the tale." } },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b3 = {
      lines = { { id = "b3_d", text = "Loud, cold, an' full o' good ale. The Guard's a family, an' I wouldnae trade it for a warm bed in Ironforge." } },
      choices = {
        { text = "Truly?", next = "b3_1" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    b3_1 = {
      lines = { { id = "b31_d", text = "Well, maybe for one night. But I'd be back here in the mornin'!" } },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    b4 = {
      lines = { { id = "b4_d", text = "The clan's grand, lad! Holdin' the valley, singin' loud, an' killin' orcs every chance we get. Ye'll fit right in." } },
      choices = {
        { text = "Teach me a war song.", next = "b4_1" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    b4_1 = {
      lines = { { id = "b41_d", text = "Ha! I'll teach ye one after the battle, when we're both drunk enough tae sing it proper." } },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Orcs! How many I've killed, where they hide, an' how tae kill more." } },
    _none = { { id = "tp_none", text = "Never heard o' it. Is it an orc?" } },
  },
}

-- Field Marshal Teravaine: human field marshal who rallies Alliance soldiers at the start of each battle.
P:NPC {
  key = "bg_teravaine", id = 13446, name = "Field Marshal Teravaine", gender = "male",
  bible = "bibles/alterac_valley.md", role = "questgiver", tier = "quest",
  communities = { "stormpike" }, temper = { "stern", "composed" }, values = { "disciplined", "dutiful" },

  impression = {
    first = "He stands like a man who has commanded armies, with eyes that see the whole field at once.",
    third = "{name} received orders from Field Marshal Teravaine.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You have returned, soldier, and I am glad of it. Men who come back and fight well are worth a dozen fresh recruits." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Returned, have you? I need soldiers, not conversation, so state your business and get to your post." },
    { id = "g_default", text = "Soldier. You are ready for battle, I hope, for the Horde will not wait for us." },
    { id = "g_back", when = { metBefore = true }, text = "Good, you've returned. I need soldiers who come back." },
    { id = "g_enemy", when = { faction = "Horde" }, text = "Horde. You are a long way behind our lines, and I suggest you leave before I call the guards." },
  },

  start = "hello",
  nodes = {
    q7_runner = {
      lines = { { id = "q7_runner_l", text = "Runners, mostly boys from the Stormwind levies who are quick on their feet and too young to be here. The horns tell the army when to march, but only a runner can tell a captain that his flank has gone." } },
      choices = {
        { text = "How many do you lose?", next = "q7_runner2" },
        { text = "Hard work. Let's talk of something else.", next = "BACK" },
      },
    },
    q7_runner2 = {
      lines = { { id = "q7_runner2_l", text = "Too many, because the Frostwolf wolf riders hunt them on purpose. A rider who kills a messenger blinds a whole company, and the orcs learned that from us in the Second War, I'm sorry to say." } },
      choices = {
        { text = "Then I'll ride escort for them when I can.", next = "BACK", reply = "Do that, soldier, and you'll save more lives than any banner you take." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_gate = {
      lines = { { id = "q7_gate_l", text = "Habit. The Stormpike have held Dun Baldar for years, but a Stormwind officer is a guest here, and a guest who forgets where the door is doesn't stay welcome long." } },
      choices = {
        { text = "Do the dwarves resent Stormwind's command?", next = "q7_gate2" },
        { text = "I'll mind the door too. Something else.", next = "BACK" },
      },
    },
    q7_gate2 = {
      lines = { { id = "q7_gate2_l", text = "Vanndar doesn't, and so the rest pretend not to. I give the order to march, but he decides whether there's anything left to march for, and I would be a fool to forget which of those matters more." } },
      choices = {
        { text = "Every army needs one voice. Yours should be it.", next = "BACK", reply = "Perhaps, but I'd rather have one army than one voice. We'll leave it as it is.", fx = { align = { order = 1 } } },
        { text = "Let each captain fight his own way. It works.", next = "BACK", reply = "It works until two captains go opposite ways. I've seen it, and I've buried it.", fx = { align = { order = -1 } } },
        { text = "That's for generals to sort out.", next = "BACK" },
      },
    },
    w2_order = {
      lines = {
        { id = "w2_order_l", text = "To hold Stonehearth Bunker with twelve men against a Frostwolf push, so the main force could reach the Iceblood Tower. They held for an hour. Four came back. The tower fell to us that night." },
      },
      choices = {
        { text = "Was it worth it?", next = "w2_order2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w2_order2 = {
      lines = {
        { id = "w2_order2_l", text = "I've asked myself that every night since. The tower bought us half the valley for a week. Whether that's worth eight men is a question for the Light, not for me. I gave the order, and I'll answer for it." },
      },
      choices = {
        { text = "A commander must give such orders, or the war is lost.", next = "BACK", reply = "Yes. That is the burden, and I would not wish it on anyone. Keep that view if you ever command.", fx = { align = { order = 1 } } },
        { text = "No tower is worth eight lives.", next = "BACK", reply = "Perhaps you're right. But the Frostwolves would have taken more than eight if I'd held back.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Field Marshal Teravaine. I command the Alliance forces that march from Dun Baldar, and I give the order to begin the attack. When the horns sound, I want every soldier moving." },
      },
      again = {
        { id = "h_again1", text = "Be brief, soldier; the horns may sound at any time, and I'll not be caught talking." },
        { id = "h_again2", text = "Make it quick." },
      },
      choices = {
        { text = "What is the plan of attack?", next = "b1" },
        { text = "Stormwind is a long way from this valley, isn't it?", next = "b2" },
        { text = "How long have you been a soldier?", next = "b3" },
        { text = "I'm a paladin, Field Marshal. The Light is with us.", next = "b4", when = { class = "PALADIN" } },
        { text = "What's the hardest order you've given?", next = "w2_order" },
        { text = "Who carries your orders across the field?", next = "q7_runner" },
        { text = "You keep looking north toward Dun Baldar's gate.", next = "q7_gate" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "Push south through Stonehearth, take the towers and graveyards, and strike at Frostwolf Keep. Drek'Thar is the heart of their army, and when he falls, the Horde breaks." } },
      choices = {
        { text = "And if the Horde attacks Dun Baldar?", next = "b1_1" },
        { text = "Strike hard and fast. No mercy.", next = "BACK", reply = "Yes, that is how we win.", fx = { align = { honor = -1 } } },
        { text = "Discipline first. Hold the line and advance with care.", next = "BACK", reply = "A careful soldier lives longer, and I value that.", fx = { align = { order = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Then the defenders hold, and the attackers keep pushing. A battle is won by those who move forward, not by those who hide behind walls." } },
      choices = {
        { text = "Isn't that a risky strategy?", next = "b1_1_1" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    b1_1_1 = {
      lines = { { id = "b111_d", text = "All war is risky, soldier. I would rather risk a bold push than lose slowly behind our own gates." } },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "The Alliance stands together, soldier, and the dwarves asked for our help. Besides, the Horde grows stronger every year, and this valley is as good a place as any to stop them." } },
      choices = {
        { text = "Do you trust the dwarves?", next = "b2_1" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "I trust their courage, and I trust their axes. That is more than I can say for some of the nobles in Stormwind." } },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    b3 = {
      lines = { { id = "b3_d", text = "Since I was old enough to hold a pike. I fought in the Second War, and I have been fighting ever since." } },
      choices = {
        { text = "What was the Second War like?", next = "b3_1" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    b3_1 = {
      lines = { { id = "b31_d", text = "Worse than this, soldier. The Horde burned Lordaeron's villages and laid siege to its cities. We won, but the cost was terrible." } },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    b4 = {
      lines = { { id = "b4_d", text = "Good. The Light gives soldiers courage, and we need every bit of it. Stand at the front, and let the Horde see your shield." } },
      choices = {
        { text = "Will the Light protect us all?", next = "b4_1" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    b4_1 = {
      lines = { { id = "b41_d", text = "The Light protects those who stand for something, soldier. Make sure you stand for the right thing." } },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "The battle plans, the Alliance's strength, and the Horde's weaknesses." } },
    _none = { { id = "tp_none", text = "That is not my concern, soldier." } },
  },
}

-- Frostwolf Stable Master: orc who keeps the Frostwolf Clan's wolf pens and needs new wolves tamed.
P:NPC {
  key = "bg_frostwolf_stablemaster", id = 13616, name = "Frostwolf Stable Master", gender = "male",
  bible = "bibles/alterac_valley.md", role = "questgiver", tier = "quest",
  communities = { "frostwolf" }, temper = { "gruff", "patient" }, values = { "loyal", "practical" },

  impression = {
    first = "He smells of wolf and leather, and the wolves seem to trust him more than the orcs do.",
    third = "{name} spoke with the Frostwolf Stable Master.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return to the pens, and the wolves remember you kindly. So do I, friend; come, sit with them a while." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "So, you came back. Mind your hands, for the young ones bite, and I am not in the mood to stop them." },
    { id = "g_default", text = "Welcome to the wolf pens. Mind your hands, for the young ones bite." },
    { id = "g_back", when = { metBefore = true }, text = "Welcome, friend of the pack. The wolves remember you, which is more than I can say for most visitors." },
    { id = "g_enemy", when = { faction = "Alliance" }, text = "Alliance, in the wolf pens! The wolves would like to meet you, but I will spare you that." },
  },

  start = "hello",
  nodes = {
    q7_feed = {
      lines = { { id = "q7_feed_l", text = "Ram meat, when the riders bring it, and whatever the hunters drag down from the hills. A frost wolf can go three days without eating, but on the fourth it starts to look at the peons, and so I make sure there is no fourth." } },
      choices = {
        { text = "Do the wolves ever eat the Stormpike rams alive?", next = "q7_feed2" },
        { text = "I'll bring meat if I find it. Something else.", next = "BACK" },
      },
    },
    q7_feed2 = {
      lines = { { id = "q7_feed2_l", text = "Only when the rider lets them, and a good rider does not. A wolf that learns to hunt in battle stops listening to the reins, and then you have a beast and no mount." } },
      choices = {
        { text = "So discipline matters even for a wolf.", next = "BACK", reply = "Most of all for a wolf. A grunt can be shouted at, but a wolf must be taught." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_pups = {
      lines = { { id = "q7_pups_l", text = "Half grown and not ready, though they think they are. In the spring they will meet their riders, and each one will pick a warrior or pick no one at all." } },
      choices = {
        { text = "Could a pup choose an outsider?", next = "q7_pups2", when = { faction = "Horde" } },
        { text = "I'll let them sleep. Something else.", next = "BACK" },
      },
    },
    q7_pups2 = {
      lines = { { id = "q7_pups2_l", text = "It has happened, once, with a tauren who came to trade hides and left with a wolf at his heels. The clan argued for a week, and then Drek'Thar said the wolf knew better than the clan, and that was the end of it." } },
      choices = {
        { text = "Then maybe one will choose me.", next = "BACK", reply = "Maybe. Come back in the spring and stand very still, and we will see." },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    w2_remember = {
      lines = {
        { id = "w2_remember_l", text = "A white female, from the deep hills, that would not take the collar for a whole winter. I fed her every day and she bit me every day. In the spring she let me sit beside her, and then she carried Drek'Thar's own grandson into battle." },
      },
      choices = {
        { text = "Is she still alive?", next = "w2_remember2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    w2_remember2 = {
      lines = {
        { id = "w2_remember2_l", text = "She died at Stonehearth, under him, with a Stormpike arrow in her neck. He brought her body back across the valley on his own back. Her pups sleep in the third pen, and they bite me every day, as she did." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I keep the Frostwolf stables, and the stables are empty, because the Stormpike have killed too many of our wolves. I need hunters to bring me young wolves from the valley, so the riders can ride again." },
      },
      again = {
        { id = "h_again1", text = "What do you want? Speak, but keep your voice down; the pups are sleeping and they wake angry." },
        { id = "h_again2", text = "The pups are underfoot, so talk while I work." },
      },
      choices = {
        { text = "How do you tame a frost wolf?", next = "b1" },
        { text = "Why are the stables empty?", next = "b2" },
        { text = "Where can I find wild wolves?", next = "b3" },
        { text = "I'm a hunter. I know beasts.", next = "b4", when = { class = "HUNTER" } },
        { text = "What wolf do you remember best?", next = "w2_remember" },
        { text = "What do you feed wolves in a valley of snow?", next = "q7_feed" },
        { text = "Those pups in the back pen look half grown already.", next = "q7_pups" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "With patience, and with a collar the wolf can respect. A frost wolf is not a dog; it chooses its rider, and it chooses only once." } },
      choices = {
        { text = "What happens if a wolf refuses?", next = "b1_1" },
        { text = "The wolves are tools of war. Break them if you must.", next = "BACK", reply = "Only a fool says that. A broken wolf is worthless.", fx = { align = { light = -1 } } },
        { text = "The wolves are our kin. Treat them with respect.", next = "BACK", reply = "Yes. That is the Frostwolf way.", fx = { align = { light = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Then it goes back to the wild, and we find another. A wolf that does not choose its rider will throw him in battle." } },
      choices = {
        { text = "Has a wolf ever refused you?", next = "b1_1_1" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    b1_1_1 = {
      lines = { { id = "b111_d", text = "Once, when I was young and foolish. I learned more from that wolf than from any teacher." } },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "The Stormpike hunt our wolves, and the war takes more than we can breed. Every wolf lost unreplaced is one more rider fighting on foot." } },
      choices = {
        { text = "Can the clan survive without its wolves?", next = "b2_1" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "The clan survived without much, before Thrall came. But we would not be Frostwolves without them." } },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    b3 = {
      lines = { { id = "b3_d", text = "In the hills of the valley, near the Frostwolf graveyard and the Iceblood. They are fierce, so take care." } },
      choices = {
        { text = "How do I bring one back?", next = "b3_1" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    b3_1 = {
      lines = { { id = "b31_d", text = "Use the collar I give you, and bring it back alive. A dead wolf is no use to the riders." } },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b4 = {
      lines = { { id = "b4_d", text = "You understand what I mean when I say a beast must choose you. Go into the hills, and bring me wolves that will choose a rider." } },
      choices = {
        { text = "Do you have advice for a hunter?", next = "b4_1" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    b4_1 = {
      lines = { { id = "b41_d", text = "Move slowly, and let the wolf see you first. A frost wolf respects courage, but not foolishness." } },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Wolves, stables, and the riders who depend on them." } },
    _none = { { id = "tp_none", text = "I know wolves, not that." } },
  },
}

-- Frostwolf Wolf Rider Commander: orc who commands the Frostwolf wolf riders and wants ram hides for their harnesses.
P:NPC {
  key = "bg_wolf_rider_cmdr", id = 13441, name = "Frostwolf Wolf Rider Commander", gender = "male",
  bible = "bibles/alterac_valley.md", role = "questgiver", tier = "quest",
  communities = { "frostwolf" }, temper = { "fierce", "proud" }, values = { "brave", "loyal" },

  impression = {
    first = "He sits his wolf as if he were born on it, and perhaps he was.",
    third = "{name} spoke with the Frostwolf Wolf Rider Commander.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return, and the riders remember your name with honour. Come, the wolves are glad to see you." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. Bring me hides or leave the riders in peace." },
    { id = "g_default", text = "You come to the riders. Good. We need hides for harnesses, and you look like you can hunt." },
    { id = "g_back", when = { metBefore = true }, text = "Your name is known to the riders. Bring me hides, and they will remember it louder." },
    { id = "g_enemy", when = { faction = "Alliance" }, text = "An Alliance soldier, here among the wolves? You are either brave or stupid." },
  },

  start = "hello",
  nodes = {
    q7_harn = {
      lines = { { id = "q7_harn_l", text = "The old women of the village, who were riders themselves before their knees gave out. They cut ram hide into straps, soak them in snow-melt and rub them with wolf fat, and a harness they make will outlast the rider who wears it." } },
      choices = {
        { text = "Wouldn't the wolf's own hide serve?", next = "q7_harn2" },
        { text = "I'll bring more hides. Something else.", next = "BACK" },
      },
    },
    q7_harn2 = {
      lines = { { id = "q7_harn2_l", text = "No wolf will carry a rider who smells of a dead wolf; that is the first thing every rider learns. The dwarves do it to their own rams, and their rams do not care, which tells you something about rams." } },
      choices = {
        { text = "Or something about dwarves.", next = "BACK", reply = "Ha. Yes, that too, but I did not say it." },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    q7_grave = {
      lines = { { id = "q7_grave_l", text = "We do. A Stormpike who dies runs back to Stonehearth or Snowfall to rise again, and if my riders hold those graves he must run all the way to Dun Baldar instead. That is a long, cold walk to think about his mistakes." } },
      choices = {
        { text = "Which graveyard matters most?", next = "q7_grave2" },
        { text = "A long walk indeed. Something else.", next = "BACK" },
      },
    },
    q7_grave2 = {
      lines = { { id = "q7_grave2_l", text = "Snowfall, in the middle of the valley, because whoever holds it fights close to home. The wolves can reach it before the rams, if the riders do not stop to argue about who leads." } },
      choices = {
        { text = "Then I'll ride for Snowfall when the horns blow.", next = "BACK", reply = "Good. Ride fast, and do not stop to loot the dead on the way." },
        { text = "That's enough strategy for now.", next = "BACK" },
      },
    },
    w2_train = {
      lines = {
        { id = "w2_train_l", text = "We put him on an old wolf, one that has fought many battles and is very patient. The old wolf throws him off for a week. Then, one day, it does not. That is when we know the rider is ready, and the wolf knew before we did." },
      },
      choices = {
        { text = "How many riders fail?", next = "w2_train2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    w2_train2 = {
      lines = {
        { id = "w2_train2_l", text = "Half, perhaps more. Some cannot stay on, and some cannot stay calm. A wolf will carry a rider who is afraid, but not one who is angry. Anger makes the hands rough. A wolf remembers rough hands." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I command the wolf riders of the Frostwolf Clan. We strike fast, we strike hard, and we need harnesses made from the hides of the Stormpike rams." },
      },
      again = {
        { id = "h_again1", text = "What do you want? Say it quickly; my wolf grows restless when I stand still too long." },
        { id = "h_again2", text = "The wolves grow restless, so be quick." },
      },
      choices = {
        { text = "What makes ram hides worth taking?", next = "b1" },
        { text = "How do you fight from a wolf?", next = "b2" },
        { text = "What do you think of Drek'Thar?", next = "b3" },
        { text = "I'm an orc. The Frostwolves are my kin too.", next = "b4", when = { race = "Orc" } },
        { text = "How do you train a new rider?", next = "w2_train" },
        { text = "Who makes the harnesses from the hides I bring?", next = "q7_harn" },
        { text = "Your riders hit the Stormpike graveyards hard.", next = "q7_grave" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "Every ram we take is one less for the dwarves to ride. And the Stormpike rams are tough; their hides make the best harnesses." } },
      choices = {
        { text = "Isn't that a strange kind of war?", next = "b1_1" },
        { text = "Take every ram they have. Leave them on foot.", next = "BACK", reply = "Ha! Yes, that is the way!", fx = { align = { honor = -1 } } },
        { text = "Take only what you need. Waste is dishonor.", next = "BACK", reply = "A rider with honor. Thrall would approve.", fx = { align = { honor = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "War is war, and a rider must take what he can from the enemy. The dwarves would do the same to our wolves." } },
      choices = {
        { text = "Do the riders fear the dwarves?", next = "b1_1_1" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b1_1_1 = {
      lines = { { id = "b111_d", text = "We fear nothing. But we respect their rams, and we respect their axes." } },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "We ride fast, strike at the flanks, and pull back before the dwarves can close. A wolf rider who stands still is a dead one." } },
      choices = {
        { text = "Can anyone become a wolf rider?", next = "b2_1" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "Only those the wolves choose, and only those who prove themselves in battle. It is not for the weak." } },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    b3 = {
      lines = { { id = "b3_d", text = "Drek'Thar is our leader and our elder. He has seen much, and he has led the Frostwolves through hard times. I follow him without question." } },
      choices = {
        { text = "Will we win this war?", next = "b3_1" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    b3_1 = {
      lines = { { id = "b31_d", text = "We will fight until the valley is ours, or until we are all dead. That is the Frostwolf way." } },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b4 = {
      lines = { { id = "b4_d", text = "You know the riders, and you know what we fight for. Ride with us, {g:brother|sister}, and we will take this valley back." } },
      choices = {
        { text = "What clan is the strongest?", next = "b4_1" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    b4_1 = {
      lines = { { id = "b41_d", text = "The Frostwolves, of course. We survived exile, and we came back stronger. No other clan can say that." } },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "The riders, the wolves, and how to strike at the dwarves." } },
    _none = { { id = "tp_none", text = "I do not know. Ask someone else." } },
  },
}

-- Master Engineer Zinfizzlex: goblin engineer who sells shredder parts to whichever side pays.
P:NPC {
  key = "bg_zinfizzlex", id = 13377, name = "Master Engineer Zinfizzlex", gender = "male",
  bible = "bibles/alterac_valley.md", role = "questgiver", tier = "quest",
  temper = { "cheerful", "greedy" }, values = { "thrifty", "clever" },

  impression = {
    first = "He grins at everyone, counts every coin twice, and never asks which army you fight for.",
    third = "{name} talked shop with Master Engineer Zinfizzlex.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "My best customer's back! Come in, come in, Zinfizzlex has got new machines, and for you, the price is almost fair." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Great, it's you again. Look, pal, Zinfizzlex sells to anybody who pays, but that don't mean I like ya." },
    { id = "g_default", text = "Customer! Come in, come in! What can Zinfizzlex build for you today?" },
    { id = "g_back", when = { metBefore = true }, text = "Hey hey, a repeat customer! You like my machines, eh? Everybody likes my machines!" },
  },

  start = "hello",
  nodes = {
    q7_guard = {
      lines = { { id = "q7_guard_l", text = "Nobody, pal, and that's the beauty of it! The Frostwolves need me to fix their shredders and the Stormpike need me to fix theirs, so the shop's the safest square of dirt in the whole valley, as long as I keep the repair queue fair." } },
      choices = {
        { text = "And if one side tried to buy you outright?", next = "q7_guard2" },
        { text = "Neat trick. Something else.", next = "BACK" },
      },
    },
    q7_guard2 = {
      lines = { { id = "q7_guard2_l", text = "They've tried, both of 'em, and I priced the offer so high they went home and thought about it. An exclusive contract's a fine thing right up until the other side decides to burn it, and then it's just a very expensive piece of ash." } },
      choices = {
        { text = "You've done this before.", next = "BACK", reply = "Every goblin's done this before, friend. That's how you get to be an old goblin." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_gog = {
      lines = { { id = "q7_gog_l", text = "Field testing! You can't sell a shredder you haven't driven, and you can't drive one without a few sparks to the face. The left scorch was the fuel line and the right one was a customer who asked what the red lever does." } },
      choices = {
        { text = "What does the red lever do?", next = "q7_gog2" },
        { text = "I won't ask. Something else.", next = "BACK" },
      },
    },
    q7_gog2 = {
      lines = { { id = "q7_gog2_l", text = "Emergency release, which means the shredder releases you, straight up, at speed. It's a safety feature, and I'll argue that in front of any trade prince in Undermine, though I'd want a helmet on while I did it." } },
      choices = {
        { text = "Sounds more like a catapult than a safety feature.", next = "BACK", reply = "Catapult, safety feature, it's all in the brochure, buddy. Read the small print." },
        { text = "I'll keep my hands off it. Something else.", next = "BACK" },
      },
    },
    w2_wrong = {
      lines = {
        { id = "w2_wrong_l", text = "Oh, little things! The first one shredded the tree and the soldier who was standing near it. The second one shredded itself. The third one worked perfectly for an hour and then walked off toward Tarren Mill on its own." },
      },
      choices = {
        { text = "Did you ever find it?", next = "w2_wrong2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w2_wrong2 = {
      lines = {
        { id = "w2_wrong2_l", text = "A Forsaken patrol found it, I'm told, still walking. They sent me a bill for the fence it went through. I sent them a bill for the shredder. We're still arguing about it, and the shredder is in a barn in Hillsbrad." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Master Engineer Zinfizzlex, at your service! I build portable shredders for the battlefield, and I build them for anyone with the coin and the parts." },
      },
      again = {
        { id = "h_again1", text = "Time is money, and right now you're spending mine!" },
        { id = "h_again2", text = "Yes, yes, what?" },
      },
      choices = {
        { text = "You sell to both sides?", next = "b1" },
        { text = "What is a portable shredder?", next = "b2" },
        { text = "Where do you get your parts?", next = "b3" },
        { text = "I know my way around a lockbox. Need a partner?", next = "b4", when = { class = "ROGUE" } },
        { text = "What went wrong with the first shredders?", next = "w2_wrong" },
        { text = "Who keeps your shop from getting raided?", next = "q7_guard" },
        { text = "Your goggles have scorch marks on both lenses.", next = "q7_gog" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "Sure thing, pal! Gold is gold, and war is good business. The Horde pays, the Alliance pays, and I keep my shop open." } },
      choices = {
        { text = "Isn't that dishonorable?", next = "b1_1" },
        { text = "Smart business. Profit is profit.", next = "BACK", reply = "Ha! A sensible customer!", fx = { align = { order = -1 } } },
        { text = "You should pick a side and stand by it.", next = "BACK", reply = "Pick a side? And lose half my customers? No, thank you.", fx = { align = { order = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Honor doesn't pay the bills, friend. Besides, I make the best shredders in the valley, and both sides need them." } },
      choices = {
        { text = "Does anyone ever threaten you?", next = "b1_1_1" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b1_1_1 = {
      lines = { { id = "b111_d", text = "All the time! But nobody wants to kill the only engineer who can fix their shredders." } },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "A shredder that fits in your pack, more or less! You bring me the parts, I put it together, and you drive it into battle." } },
      choices = {
        { text = "Is it safe?", next = "b2_1" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "Safe-ish! Mostly. I have only had a few explode, and those were the customer's fault." } },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    b3 = {
      lines = { { id = "b3_d", text = "From the battlefield, of course! Bring me the scrap left by broken machines, and I'll turn it into a working shredder." } },
      choices = {
        { text = "And what do you charge?", next = "b3_1" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    b3_1 = {
      lines = { { id = "b31_d", text = "Just the parts and a small fee. Very reasonable, very fair. Ask anyone!" } },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    b4 = {
      lines = { { id = "b4_d", text = "Ha! A rogue with an eye for business! Bring me parts nobody else can find, and we will both get rich." } },
      choices = {
        { text = "What kind of parts?", next = "b4_1" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    b4_1 = {
      lines = { { id = "b41_d", text = "Gears, springs, anything shiny that fell off a broken machine. Don't tell me where you found them, and I won't ask." } },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Engineering, shredders, and how to make a profit in a war." } },
    _none = { { id = "tp_none", text = "Doesn't ring a bell. Is it worth money?" } },
  },
}

-- Mountaineer Boombellow: Stormpike mountaineer who sends soldiers to supply the Guard's quartermaster.
P:NPC {
  key = "bg_boombellow", id = 13797, name = "Mountaineer Boombellow", gender = "male",
  bible = "bibles/alterac_valley.md", role = "questgiver", tier = "quest",
  communities = { "stormpike" }, temper = { "loud", "cheerful" }, values = { "loyal", "hardy" },

  impression = {
    first = "His voice carries across the valley, and his beard is full of snow.",
    third = "{name} spoke with Mountaineer Boombellow.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "HAH, {g:lad|lass}, ye're a sight, an' I'm right glad o' it! The Guard's always stronger wi' ye in it, an' I'll say so loudly!" },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ye again, is it? Fetch supplies for the Guard if ye're stayin', an' if ye're no', move along quiet-like." },
    { id = "g_default", text = "Ho there! Another soldier for the Guard? Grand, grand, we need every one o' ye!" },
    { id = "g_back", when = { metBefore = true }, text = "OI, {g:lad|lass}! The mountains are still cold, an' I'm still loud!" },
    { id = "g_enemy", when = { faction = "Horde" }, text = "A Horde soldier in my camp? Ye'd best run, before I start shoutin'!" },
  },

  start = "hello",
  nodes = {
    q7_qm = {
      lines = { { id = "q7_qm_l", text = "The Stormpike Quartermaster in Dun Baldar, an' a fussier dwarf ye'll never meet! He counts every nail an' writes down every scrap, so when I bring him a sack o' armor bits he weighs it twice an' frowns at me both times." } },
      choices = {
        { text = "And what does Murgot make of the scraps?", next = "q7_qm2" },
        { text = "Fussy, aye. Something else.", next = "BACK" },
      },
    },
    q7_qm2 = {
      lines = { { id = "q7_qm2_l", text = "Murgot Deepforge melts them down an' hammers out plate for the whole Guard. Once enough scraps reach him, every dwarf on the field gets better armor, which is why a soldier who brings back a dead orc's bracer is doin' more good than he knows!" } },
      choices = {
        { text = "So looting the dead is a duty here.", next = "BACK", reply = "Salvage, lad, salvage! Looting's what the Frostwolves do." },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    q7_pass = {
      lines = { { id = "q7_pass_l", text = "Every one, an' a few that aren't on any map! The low road through Alterac's ruins is quickest but full o' ogres an' Syndicate cutthroats, so I take the wagons the long way past the old Dalaran walls when I can." } },
      choices = {
        { text = "Do the Syndicate bother the Guard?", next = "q7_pass2" },
        { text = "Long road, then. Something else.", next = "BACK" },
      },
    },
    q7_pass2 = {
      lines = { { id = "q7_pass2_l", text = "They'd rob anyone wi' a full wagon, an' they've a nerve, for they're Perenolde's old nobles playin' at bandits in their own ruins. I'd clear them out myself if the General could spare me a dozen lads, but the orcs come first." } },
      choices = {
        { text = "Orcs first, thieves after. Sensible.", next = "BACK", reply = "Aye, though the thieves'll still be there, more's the pity." },
        { text = "Enough about bandits. Something else.", next = "BACK" },
      },
    },
    w2_voice = {
      lines = {
        { id = "w2_voice_l", text = "From the Dun Baldar bridge clear tae Stonehearth, lad, on a still mornin'! I shouted 'wagons comin'' an' the bunker lads heard every word. The Frostwolves at Iceblood heard it too, an' they've been listenin' for me ever since." },
      },
      choices = {
        { text = "Doesn't that give away the wagons?", next = "w2_voice2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w2_voice2 = {
      lines = {
        { id = "w2_voice2_l", text = "That's the beauty of it! Now I shout 'wagons comin'' when there's nae wagons at all, an' the wolves go runnin' tae the wrong road. The real wagons go quiet, by the other pass. A loud dwarf's a fine liar, if he's clever." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Mountaineer Boombellow, an' aye, the name's earned! I keep the supplies movin' tae the Quartermaster, an' I send soldiers tae help when the wagons run dry." },
      },
      again = {
        { id = "h_again1", text = "Eh, lad? I cannae hear ye over my own echo!" },
        { id = "h_again2", text = "Aye?" },
      },
      choices = {
        { text = "What do you need from me?", next = "b1" },
        { text = "How did you come by the name Boombellow?", next = "b2" },
        { text = "What do mountaineers do?", next = "b3" },
        { text = "I'm a dwarf. The mountains are in my blood.", next = "b4", when = { race = "Dwarf" } },
        { text = "What's the farthest your voice has carried?", next = "w2_voice" },
        { text = "Who's the quartermaster you send the supplies to?", next = "q7_qm" },
        { text = "You must know every pass between here and Dun Morogh.", next = "q7_pass" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "Supplies, lad! Bring what ye find tae the Quartermaster, an' the Guard will thank ye for it." } },
      choices = {
        { text = "What kind of supplies?", next = "b1_1" },
        { text = "Supplies are the key to victory.", next = "BACK", reply = "Aye, ye've got sense!", fx = { align = { order = 1 } } },
        { text = "Forget supplies, just fight!", next = "BACK", reply = "Ha! Fightin's grand, but ye cannae fight on an empty belly.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Anything useful: armor scraps, food, weapons. The Guard uses everything." } },
      choices = {
        { text = "Even the scraps?", next = "b1_1_1" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    b1_1_1 = {
      lines = { { id = "b111_d", text = "Especially the scraps! Murgot can turn them into armor fit for a king." } },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Listen close, lad, or dinnae bother; I can shout across the whole valley! The Frostwolves hear me comin' an' run for the hills." } },
      choices = {
        { text = "Does it really work?", next = "b2_1" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "Well, it scares the young ones, at least." } },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b3 = {
      lines = { { id = "b3_d", text = "We scout the mountains, guard the passes, an' keep the roads open. Without us, Dun Baldar would starve in a week." } },
      choices = {
        { text = "Is it hard work?", next = "b3_1" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b3_1 = {
      lines = { { id = "b31_d", text = "It's cold work, but a dwarf doesnae mind the cold." } },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b4 = {
      lines = { { id = "b4_d", text = "Aye, I can see it in ye! Ye've the look o' a mountaineer, lad." } },
      choices = {
        { text = "Can I join the mountaineers?", next = "b4_1" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    b4_1 = {
      lines = { { id = "b41_d", text = "After the war, lad. For now, the Guard needs ye on the field." } },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "The mountains, the supply roads, an' how tae shout loud enough tae wake the dead." } },
    _none = { { id = "tp_none", text = "I've no idea, lad." } },
  },
}

-- Najak Hexxen: Darkspear troll bounty hunter in Frostwolf Village.
P:NPC {
  key = "bg_najak_hexxen", id = 14185, name = "Najak Hexxen", gender = "male",
  bible = "bibles/alterac_valley.md", role = "questgiver", tier = "quest",
  communities = { "frostwolf" }, temper = { "sly", "cheerful" }, values = { "loyal", "cunning" },

  impression = {
    first = "He grins with all his tusks and speaks of heads the way a merchant speaks of grain.",
    third = "{name} spoke with Najak Hexxen, the troll bounty hunter in Frostwolf Village.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You back, mon! Najak always be happy to see a friend, and you be one of de best, ya know." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it be you, mon. Najak got work, but Najak got his eye on you too, so don't try nothin'." },
    { id = "g_default", text = "Hey mon, you be lookin' for work? Najak always got work for da brave ones." },
    { id = "g_back", when = { metBefore = true }, text = "You back, mon! Najak knew you be comin' back. Da Darkspear never forget a friend." },
    { id = "g_enemy", when = { faction = "Alliance" }, text = "Alliance in da village? You got some nerve, mon. Najak got some voodoo for you." },
  },

  start = "hello",
  nodes = {
    q7_furs = {
      lines = { { id = "q7_furs_l", text = "'Cause Najak be from de Echo Isles, mon, where de sand be warm an' de sea be warmer. Every fur you see, Najak take from somethin' dat was warmer dan him, an' still Najak be cold." } },
      choices = {
        { text = "Do the other trolls feel it too?", next = "q7_furs2" },
        { text = "Stay warm, mon. Something else.", next = "BACK" },
      },
    },
    q7_furs2 = {
      lines = { { id = "q7_furs2_l", text = "Every one, cousin, but dey don't say it 'cause de orcs be laughin'. Da Frostwolf grew up in dis snow, so Najak let dem laugh, an' den Najak sit closer to de fire dan any of dem." } },
      choices = {
        { text = "Smart troll. Let them laugh.", next = "BACK", reply = "Dat's right, mon. Laughin' don't keep nobody warm." },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    q7_ath = {
      lines = { { id = "q7_ath_l", text = "Ya, Athramanis, de elf who pay for troll mojo in Dun Baldar. She hunt Najak's cousins an' Najak hunt her sisters, an' one day we gonna meet in de middle of de field, mon." } },
      choices = {
        { text = "What happens when you do?", next = "q7_ath2" },
        { text = "I'll leave that meeting to you. Something else.", next = "BACK" },
      },
    },
    q7_ath2 = {
      lines = { { id = "q7_ath2_l", text = "One of us go to Bwonsamdi, an' de other get a very fine trophy. Najak already ask de loa which one it be, but de loa just laugh, an' dat be a bad sign for somebody." } },
      choices = {
        { text = "Then stack the odds. Hunt her together with me.", next = "BACK", reply = "Ha! Now you be talkin' like a Darkspear. Bring a friend, mon, an' Najak bring two." },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    w2_heads = {
      lines = {
        { id = "w2_heads_l", text = "Najak don't keep da heads, mon, Najak only count dem. Da proof go to Sen'jin, an' da elders give it to da loa, an' da loa decide what dey be worth. Najak only be da middle of da bargain." },
      },
      choices = {
        { text = "And what do the loa think?", next = "w2_heads2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    w2_heads2 = {
      lines = {
        { id = "w2_heads2_l", text = "Bwonsamdi be pleased, mon, 'cause every dead elf be a soul dat come to him. Najak don't ask what he do wit' dem. A troll who ask too many questions of da loa of death meet him early." },
        { id = "w2_heads2_l1", when = { race = "Troll" }, text = "You know Bwonsamdi, cousin. Every dead elf be a soul dat come to him, an' he be pleased. Najak don't ask what he do wit' dem. You don't ask neither, if you smart." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Najak Hexxen, bounty hunter for da Darkspear. Da tribe pay good for proof dat da Alliance be fallin', an' Najak be da one who count it." },
      },
      again = {
        { id = "h_again1", text = "What you need, mon? Speak quick; dis cold be eatin' Najak's toes an' he want to keep dem." },
        { id = "h_again2", text = "Let me hear it, mon." },
      },
      choices = {
        { text = "What does the Darkspear want?", next = "b1" },
        { text = "A troll, fighting in the snow?", next = "b2" },
        { text = "How do you hunt here?", next = "b3" },
        { text = "I'm Darkspear too, mon. Da loa be with us.", next = "b4", when = { race = "Troll" } },
        { text = "What does Najak do with da heads, mon?", next = "w2_heads" },
        { text = "Why does Najak wear so many furs, mon?", next = "q7_furs" },
        { text = "You keep your eye on that elf hunter's camp across the field.", next = "q7_ath" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "Da Darkspear want da night elves to know dey not welcome in dis valley. Bring Najak proof of da kaldorei you kill, an' Sen'jin's people reward you." } },
      choices = {
        { text = "The night elves especially?", next = "b1_1" },
        { text = "They earned it. Count every one.", next = "BACK", reply = "Ha! Dat da spirit, mon!", fx = { align = { light = -1 } } },
        { text = "I'll fight them, but I'll leave the dead in peace.", next = "BACK", reply = "Soft heart, mon. Da loa might like dat, though.", fx = { align = { light = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Before da night elves, dere was troll, mon. Dey came from us, an' now Staghelm want to wipe us out so nobody remember. It will not happen." } },
      choices = {
        { text = "Is that reason enough?", next = "b1_1_1" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    b1_1_1 = {
      lines = { { id = "b111_d", text = "Reason enough for Najak. Da loa don't forget, an' neither do da trolls." } },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Da Darkspear owe Thrall everyt'ing, mon. He save us from da sea witch an' da murlocs, so when Thrall ask, we fight wherever he point." } },
      choices = {
        { text = "Do you miss the islands?", next = "b2_1" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "Every day, mon. Dis cold get into da bones. But da Darkspear go where da Horde need dem." } },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    b3 = {
      lines = { { id = "b3_d", text = "Patient, mon. Najak wait in da trees near da Field of Strife, an' when da Alliance run past, Najak strike quick." } },
      choices = {
        { text = "Any advice?", next = "b3_1" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b3_1 = {
      lines = { { id = "b31_d", text = "Never fight da dwarves head on, mon. Dey too thick. Go for da elves; dey fall quicker." } },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    b4 = {
      lines = { { id = "b4_d", text = "Aye, cousin! Da loa be watchin', an' dey like what dey see. Hunt with Najak, an' we make da Darkspear proud." } },
      choices = {
        { text = "What loa do you follow?", next = "b4_1" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b4_1 = {
      lines = { { id = "b41_d", text = "Najak follow Bwonsamdi, mon, da loa of da dead. In dis valley, he very busy." } },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Hunting, da loa, an' da price of a kaldorei head." } },
    _none = { { id = "tp_none", text = "Najak don't know dat, mon." } },
  },
}

-- Ravak Grimtotem: Grimtotem tauren bounty hunter, sent by Magatha to study the other races.
P:NPC {
  key = "bg_ravak_grimtotem", id = 14186, name = "Ravak Grimtotem", gender = "male",
  bible = "bibles/alterac_valley.md", role = "questgiver", tier = "quest",
  communities = { "frostwolf" }, temper = { "cold", "calculating" }, values = { "ambitious", "patient" },

  impression = {
    first = "He watches everything with a scholar's curiosity, which is somehow more unsettling than anger.",
    third = "{name} spoke with Ravak Grimtotem, the tauren bounty hunter.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return, and Ravak is pleased. Your hands are steady and your deeds steadier still, and Ravak notices." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Again you come. Ravak notices many things, and Ravak notices that he does not trust you." },
    { id = "g_default", text = "You are here for work. Good. Ravak has work for those who do not flinch." },
    { id = "g_back", when = { metBefore = true }, text = "You return. Your hands are steady. Ravak notices such things." },
    { id = "g_enemy", when = { faction = "Alliance" }, text = "The Alliance walks among the Frostwolves. Ravak finds this most interesting, but not for long." },
  },

  start = "hello",
  nodes = {
    q7_orcs = {
      lines = { { id = "q7_orcs_l", text = "Ravak has learned that they love this valley as a calf loves its mother, and that is a weakness as much as a strength. An orc who will die for a patch of snow can be led anywhere by whoever promises to keep it for him." } },
      choices = {
        { text = "Does Drek'Thar know you think this?", next = "q7_orcs2" },
        { text = "Cold words. Something else.", next = "BACK" },
      },
    },
    q7_orcs2 = {
      lines = { { id = "q7_orcs2_l", text = "Drek'Thar is blind, but he is not a fool, and he has never once asked Ravak to stand near his tent. The old shaman and the Grimtotem understand each other well enough to keep their distance." } },
      choices = {
        { text = "Then he's wiser than you'd like.", next = "BACK", reply = "Yes. Ravak will tell Magatha so, and she will not like it either." },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    q7_watch = {
      lines = { { id = "q7_watch_l", text = "Magatha sent me to watch the herd, and you are the part of it that walks up and talks. Most fighters here never ask Ravak anything, so tell me, what brought you to this valley?" } },
      choices = {
        { text = "Honor and the Horde. Nothing more.", next = "q7_watch2" },
        { text = "Mind your own business, Grimtotem.", next = "BACK", reply = "Ravak will. You have told him a great deal by saying it." },
      },
    },
    q7_watch2 = {
      lines = { { id = "q7_watch2_l", text = "Many say so, and some even mean it. Ravak will write that you said it plainly and without looking away, and Magatha will know that the Horde still has a few who believe what they shout." } },
      choices = {
        { text = "Tell her the believers are the ones who win wars.", next = "BACK", reply = "Ravak will tell her. Whether she listens is another matter." },
        { text = "Enough of Magatha. Something else.", next = "BACK" },
      },
    },
    w2_dwarves = {
      lines = {
        { id = "w2_dwarves_l", text = "They fight best when they are drunk, and worst when they are tired, and they never stop fighting either way. Their beards are full of ice. They sing to their dead. Magatha will find the singing interesting." },
      },
      choices = {
        { text = "What will Magatha do with what you learn?", next = "w2_dwarves2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    w2_dwarves2 = {
      lines = {
        { id = "w2_dwarves2_l", text = "Use it, when the time is right, against whoever needs to be used against. That is all the Grimtotem do with knowledge. Cairne would call it cold. Magatha calls it patience, and I agree with her, for now." },
      },
      choices = {
        { text = "Cairne leads the tauren. You should serve his purposes.", next = "BACK", reply = "Cairne leads, yes. But a herd follows the strongest bull, and bulls grow old.", fx = { align = { order = 1 } } },
        { text = "Cairne's grown soft. Magatha sees further.", next = "BACK", reply = "You are wiser than you look. Keep that thought quiet in Thunder Bluff, for your own sake.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Ravak Grimtotem. Magatha sent me to learn about the other races of this world, and there is no better place to study them than on a battlefield." },
      },
      again = {
        { id = "h_again1", text = "More questions? Good. I am collecting your questions as well as your answers." },
        { id = "h_again2", text = "Every word you give me goes back to Magatha, so give me another." },
      },
      choices = {
        { text = "What does Magatha want to learn?", next = "b1" },
        { text = "What bounty do you offer?", next = "b2" },
        { text = "The Grimtotem fight for the Horde now?", next = "b3" },
        { text = "I'm a tauren. Cairne leads our people.", next = "b4", when = { race = "Tauren" } },
        { text = "What have you learned of the dwarves so far?", next = "w2_dwarves" },
        { text = "What have you learned of the Frostwolves?", next = "q7_orcs" },
        { text = "You watch me the way a hunter watches a herd.", next = "q7_watch" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "How they fight, how they die, and what makes them weak. The Grimtotem believe knowledge is power, and Magatha seeks power." } },
      choices = {
        { text = "Isn't that a dark purpose?", next = "b1_1" },
        { text = "Knowledge is power. Take what you can.", next = "BACK", reply = "Wise words. Magatha would approve.", fx = { align = { order = -1 } } },
        { text = "Cairne leads the tauren, not Magatha.", next = "BACK", reply = "Cairne leads for now. We shall see.", fx = { align = { order = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "It is a purpose. Cairne trusts the Horde to keep the tauren safe. Magatha trusts only herself, and Ravak serves Magatha." } },
      choices = {
        { text = "Do you agree with her?", next = "b1_1_1" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    b1_1_1 = {
      lines = { { id = "b111_d", text = "Ravak agrees with whoever is wise enough to see the truth. Magatha sees more than most." } },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Gnome samples. Bring me tufts of gnome hair, and the tauren will know you as an ally. Magatha wants to know why such small creatures endure so well." } },
      choices = {
        { text = "What have you learned?", next = "b2_1" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "They say the gnomes are pitifully weak and tiny, yet they survive far more than they should. That resilience is what Magatha wants." } },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    b3 = {
      lines = { { id = "b3_d", text = "Strength, nothing more. The Grimtotem go where it is, and for now, that is with Thrall." } },
      choices = {
        { text = "And later?", next = "b3_1" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    b3_1 = {
      lines = { { id = "b31_d", text = "Later, we shall see. The earth turns, and so do alliances." } },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    b4 = {
      lines = { { id = "b4_d", text = "Cairne is old, and Thunder Bluff grows soft. But you are tauren, so Ravak will speak plainly with you." } },
      choices = {
        { text = "Speak plainly, then.", next = "b4_1" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    b4_1 = {
      lines = { { id = "b41_d", text = "The Grimtotem do not forget that the land was ours before the Horde came. Remember that, when the time comes." } },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "The races of the Alliance, their strengths, and their weaknesses." } },
    _none = { { id = "tp_none", text = "Ravak has no time for that." } },
  },
}

-- Stormpike Ram Rider Commander: dwarf who commands the Stormpike ram riders and wants frost wolf hides for harnesses.
P:NPC {
  key = "bg_ram_rider_cmdr", id = 13577, name = "Stormpike Ram Rider Commander", gender = "male",
  bible = "bibles/alterac_valley.md", role = "questgiver", tier = "quest",
  communities = { "stormpike" }, temper = { "proud", "gruff" }, values = { "brave", "loyal" },

  impression = {
    first = "He sits his ram like a king on a throne, and the ram seems to know it.",
    third = "{name} spoke with the Stormpike Ram Rider Commander.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Well met, soldier, an' glad I am o' it! Bring me hides, an' I'll find ye the best ram in the stables." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. Bring me hides, or get out o' the stables before the rams decide for ye." },
    { id = "g_default", text = "Ho, soldier! Ye've come tae the riders, have ye? Good, we need hides for harnesses." },
    { id = "g_back", when = { metBefore = true }, text = "Still wantin' a ram, are ye? Bring me hides, an' I'll put ye on a ram yerself." },
    { id = "g_enemy", when = { faction = "Horde" }, text = "A Frostwolf in the stables! The rams would like tae have a word wi' ye." },
  },

  start = "hello",
  nodes = {
    q7_charge = {
      lines = { { id = "q7_charge_l", text = "A wolf's quick, but it's light, an' a ram's built like a keg o' nails wi' horns on the front. We come down the slope in a wedge, an' when Ironhorn hits a wolf side-on, the wolf goes one way an' its rider goes another." } },
      choices = {
        { text = "And when they come at you head-on?", next = "q7_charge2" },
        { text = "Wedge, slope, horns. Something else.", next = "BACK" },
      },
    },
    q7_charge2 = {
      lines = { { id = "q7_charge2_l", text = "Then we lower our heads an' so do the rams, an' it's whoever has the harder skull. I've lost that contest twice, an' both times the healers said I was lucky there was so little in there tae damage." } },
      choices = {
        { text = "I'd say the healers were being kind.", next = "BACK", reply = "Ha! Ye'd get on wi' them, then. They're a cheeky lot." },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    q7_stitch = {
      lines = { { id = "q7_stitch_l", text = "Just so, an' for good reason: a snapped girth on the Field o' Strife kills a rider quicker than any orc. I stitch every harness myself, by lamplight, an' every rider under me checks his own before he mounts." } },
      choices = {
        { text = "Who taught you?", next = "q7_stitch2" },
        { text = "I'll check mine twice. Something else.", next = "BACK" },
      },
    },
    q7_stitch2 = {
      lines = { { id = "q7_stitch2_l", text = "An old saddler in Kharanos who rode rams in the Second War an' never lost a rider tae a broken strap. He said a harness is a promise ye make tae the dwarf on top, an' I've no' broken one yet." } },
      choices = {
        { text = "That's a promise worth keeping.", next = "BACK", reply = "Aye. Bring me those hides an' help me keep it." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    w2_ram = {
      lines = {
        { id = "w2_ram_l", text = "Ironhorn, an' he's the meanest ram in the valley. He's butted three Frostwolf wolves off the Field o' Strife an' one o' my own officers intae a snowbank, an' I've never once had tae tell him which was which." },
      },
      choices = {
        { text = "How did you come by him?", next = "w2_ram2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w2_ram2 = {
      lines = {
        { id = "w2_ram2_l", text = "Won him in a wager at Kharanos, off a farmer who swore nae dwarf could ride him for a full minute. I rode him for an hour an' fell off at the end, an' the farmer gave him up anyway, out o' pure relief." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I command the Stormpike Ram Riders. We charge the Frostwolf lines on the backs o' the finest rams in Khaz Modan, an' we need the hides o' their wolves for our harnesses." },
      },
      again = {
        { id = "h_again1", text = "Quick, now; Ironhorn's eyein' yer boots, an' he's no' fond o' strangers." },
        { id = "h_again2", text = "Aye? Speak up over the bleatin'." },
      },
      choices = {
        { text = "What do you need wolf hides for?", next = "b1" },
        { text = "How do you ride a ram?", next = "b2" },
        { text = "What do the riders do in battle?", next = "b3" },
        { text = "I'm a dwarf. I was born on a ram.", next = "b4", when = { race = "Dwarf" } },
        { text = "What's your own ram's name?", next = "w2_ram" },
        { text = "How does a ram charge break a line of wolves?", next = "q7_charge" },
        { text = "Those harnesses are stitched with more care than most armor.", next = "q7_stitch" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "Frost wolf hide is warm, tough, an' it doesnae crack in the cold. Every harness I make from it is a harness the wolves cannae use." } },
      choices = {
        { text = "Seems harsh on the wolves.", next = "b1_1" },
        { text = "Take every wolf. Leave them crawling.", next = "BACK", reply = "Ha! That's the spirit!", fx = { align = { honor = -1 } } },
        { text = "Hunt them fairly. No needless slaughter.", next = "BACK", reply = "Aye, ye've a sense o' honor. I like that.", fx = { align = { honor = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Aye, it is. But the wolves bite, an' they bite hard. War's no' kind tae anyone, beast or dwarf." } },
      choices = {
        { text = "Do you respect the Frostwolf riders?", next = "b1_1_1" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    b1_1_1 = {
      lines = { { id = "b111_d", text = "Aye, I do. They're fierce, an' they ride well. But they're on the wrong side o' the valley." } },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Wi' strong knees an' a stronger stomach! A ram's no' a horse; it goes where it likes, an' ye go wi' it." } },
      choices = {
        { text = "Can I learn?", next = "b2_1" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "Aye, if ye've the courage. Bring me hides first, an' then we'll see." } },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    b3 = {
      lines = { { id = "b3_d", text = "We charge the enemy lines, break their formations, an' cut down their stragglers. A ram charge can scatter an army." } },
      choices = {
        { text = "Is it dangerous?", next = "b3_1" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    b3_1 = {
      lines = { { id = "b31_d", text = "Everythin' in this valley's dangerous. But aye, the riders take more than their share o' it." } },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b4 = {
      lines = { { id = "b4_d", text = "Ha! Then ye'll fit right in, lad. Show me what ye can do in the field." } },
      choices = {
        { text = "Where should I ride?", next = "b4_1" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b4_1 = {
      lines = { { id = "b41_d", text = "Along the Field o' Strife, an' then toward Frostwolf Keep. Strike hard, an' dinnae stop." } },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Rams, riders, an' the best ways tae break a Frostwolf line." } },
    _none = { { id = "tp_none", text = "Never heard o' it." } },
  },
}

-- Stormpike Stable Master: dwarf who keeps the Stormpike rams and needs new ones tamed.
P:NPC {
  key = "bg_stormpike_stablemaster", id = 13617, name = "Stormpike Stable Master", gender = "male",
  bible = "bibles/alterac_valley.md", role = "questgiver", tier = "quest",
  communities = { "stormpike" }, temper = { "gruff", "kindly" }, values = { "loyal", "practical" },

  impression = {
    first = "He smells o' ram an' hay, an' he talks tae the beasts more than tae people.",
    third = "{name} spoke with the Stormpike Stable Master.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Come in, {g:lad|lass}, an' mind the straw! The rams have missed ye, an' they dinnae miss just anybody." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Easy there. Mind yer step, the rams dinnae like ye, an' I'm no' sure I do either." },
    { id = "g_default", text = "Ye've come tae the stables, {g:lad|lass}. Mind yer step, the rams dinnae like strangers." },
    { id = "g_back", when = { metBefore = true }, text = "Easy there, the rams are skittish today. The rams remember ye, which is more than they do for most." },
    { id = "g_enemy", when = { faction = "Horde" }, text = "A Frostwolf in my stables! The rams'll have yer hide before I do." },
  },

  start = "hello",
  nodes = {
    q7_ewe = {
      lines = { { id = "q7_ewe_l", text = "Any night now, an' she's chosen the coldest week o' the winter for it, as rams always do. If the lamb comes healthy, it'll be the first born in these stables since autumn." } },
      choices = {
        { text = "What becomes of a lamb born in war?", next = "q7_ewe2" },
        { text = "I'll keep quiet near her. Something else.", next = "BACK" },
      },
    },
    q7_ewe2 = {
      lines = { { id = "q7_ewe2_l", text = "It grows up hearin' horns an' gunfire, so it'll never spook at either, which makes the best war ram there is. In two years it'll carry a rider tae Iceblood, an' I'll try no' tae think about that while I'm bottle-feedin' it." } },
      choices = {
        { text = "You've a soft heart for a stable master.", next = "BACK", reply = "Dinnae tell the Ram Rider Commander, lad. He thinks I'm made o' granite." },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    q7_raid = {
      lines = { { id = "q7_raid_l", text = "Twice, an' both times they went for the youngest rams, the ones that cannae fight back. The Frostwolf Stable Master wants them for his wolves' bellies, I'd wager, same as I'd want his pups for harness hides." } },
      choices = {
        { text = "You sound almost like you understand him.", next = "q7_raid2" },
        { text = "Then we'll guard the pens. Something else.", next = "BACK" },
      },
    },
    q7_raid2 = {
      lines = { { id = "q7_raid2_l", text = "I've never met the orc, but I'd know him if I did, for he'll smell o' beasts an' look tired. Two keepers o' empty stables, each tryin' tae fill his own from the other's, an' neither o' us ever winnin'. So what would ye do, lad?" } },
      choices = {
        { text = "Hit his pens before he hits ours.", next = "BACK", reply = "That's the Guard's way, right enough, an' likely mine too by spring.", fx = { align = { honor = -1 } } },
        { text = "Leave his pups be. Fight the riders, not the young.", next = "BACK", reply = "Aye, I'd like tae do it that way, an' maybe he'd do the same.", fx = { align = { honor = 1 } } },
        { text = "I'd leave that to you.", next = "BACK" },
      },
    },
    w2_feed = {
      lines = {
        { id = "w2_feed_l", text = "Hay from Dun Morogh, carted up the pass at great expense, an' whatever lichen the rams can dig out o' the snow themselves. They're no' fussy. They'll eat a soldier's boots if he sleeps too near the pen." },
      },
      choices = {
        { text = "Has that happened?", next = "w2_feed2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    w2_feed2 = {
      lines = {
        { id = "w2_feed2_l", text = "Three times this winter, lad. The last one was the General's own adjutant, an' he walked tae the morning muster in his socks. Vanndar laughed, which I've only seen him do twice. The rams were very proud of themselves." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I keep the Stormpike stables, an' the stables are empty, for the Frostwolves have killed too many o' our rams. I need hunters tae bring me wild rams from the valley." },
      },
      again = {
        { id = "h_again1", text = "Soft now, lad; there's a ewe in the back pen near her time, an' she's nervous." },
        { id = "h_again2", text = "Aye? Mind the pen gate while ye talk." },
      },
      choices = {
        { text = "How do you tame a ram?", next = "b1" },
        { text = "Why are the stables empty?", next = "b2" },
        { text = "Where can I find wild rams?", next = "b3" },
        { text = "I'm a hunter. Beasts trust me.", next = "b4", when = { class = "HUNTER" } },
        { text = "What do you feed the rams in winter?", next = "w2_feed" },
        { text = "The ewe in the back pen. Is she close to lambing?", next = "q7_ewe" },
        { text = "Do the Frostwolves ever raid your pens?", next = "q7_raid" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "Wi' patience, a stout collar, an' a good bit o' stubbornness. A ram's as stubborn as a dwarf, so it takes one tae know one." } },
      choices = {
        { text = "What if a ram won't be tamed?", next = "b1_1" },
        { text = "Rams are tools. Break them.", next = "BACK", reply = "Break them? Ye'll get a ram that bolts the first time it hears a horn.", fx = { align = { light = -1 } } },
        { text = "Rams are partners. Treat them well.", next = "BACK", reply = "Och, that's the way.", fx = { align = { light = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Then I let it go back tae the hills. A ram that doesnae want tae be ridden will throw ye in battle." } },
      choices = {
        { text = "Has a ram ever thrown you?", next = "b1_1_1" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    b1_1_1 = {
      lines = { { id = "b111_d", text = "More times than I can count, lad. That's how I learned." } },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "The Frostwolves hunt our rams, an' the war takes more than we can breed. Without rams, the riders fight on foot." } },
      choices = {
        { text = "Can the Guard manage without them?", next = "b2_1" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "Aye, but no' as well. A ram charge is worth ten soldiers." } },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    b3 = {
      lines = { { id = "b3_d", text = "In the hills above Dun Baldar an' along the eastern ridges. They're quick, so take care." } },
      choices = {
        { text = "How do I bring one back?", next = "b3_1" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    b3_1 = {
      lines = { { id = "b31_d", text = "Use the collar I give ye, an' lead it back gentle-like. A frightened ram's no use tae anyone." } },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    b4 = {
      lines = { { id = "b4_d", text = "Then ye'll understand rams better than most. Go intae the hills, an' bring me rams that'll carry a rider." } },
      choices = {
        { text = "Any tips?", next = "b4_1" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    b4_1 = {
      lines = { { id = "b41_d", text = "Dinnae look a ram in the eye unless ye want tae be charged. Approach from the side, slow an' easy." } },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Rams, stables, an' the riders who depend on them." } },
    _none = { { id = "tp_none", text = "Rams I ken, no' that." } },
  },
}

-- Warmaster Garrick: orc warmaster who gives the order to launch the Horde's attack.
P:NPC {
  key = "bg_garrick", id = 13449, name = "Warmaster Garrick", gender = "male",
  bible = "bibles/alterac_valley.md", role = "questgiver", tier = "quest",
  communities = { "frostwolf" }, temper = { "stern", "fierce" }, values = { "disciplined", "brave" },

  impression = {
    first = "He stands like a wall of muscle, and his voice cuts through the wind like an axe.",
    third = "{name} received orders from Warmaster Garrick.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return, warrior, and I am glad of it. The Horde needs warriors who come back, and you always do." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back from the field. I have a battle to plan and no use for warriors who linger, so speak quickly." },
    { id = "g_default", text = "Warrior. You are ready for battle, or you are wasting my time." },
    { id = "g_back", when = { metBefore = true }, text = "You return. Good. The Horde needs warriors who come back." },
    { id = "g_enemy", when = { faction = "Alliance" }, text = "Alliance. You are far from your lines. You will not leave." },
  },

  start = "hello",
  nodes = {
    q7_wave = {
      lines = { { id = "q7_wave_l", text = "I do not choose them. They choose themselves, by standing closest to the gate when the horns blow. The young ones crowd forward to prove something, and the old ones stand back because they already have." } },
      choices = {
        { text = "Do you hold the young ones back?", next = "q7_wave2" },
        { text = "Then I'll stand near the gate. Something else.", next = "BACK" },
      },
    },
    q7_wave2 = {
      lines = { { id = "q7_wave2_l", text = "I put one old warrior beside every three young ones, so somebody alive knows when to stop running forward. Most of the first wave dies anyway, but fewer than before, and I count that as winning." } },
      choices = {
        { text = "I'll stand beside the young ones, then.", next = "BACK", reply = "Good. They will listen to you more than they listen to me." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_burn = {
      lines = { { id = "q7_burn_l", text = "It does. I was taken at Blackrock and spent eleven years in the camps outside Durnholde, watching my brothers forget how to fight. When Thrall broke us out, I swore I would never again let an orc sit behind a fence." } },
      choices = {
        { text = "Is that why you lead the charge?", next = "q7_burn2" },
        { text = "Old wounds. Let's speak of something else.", next = "BACK" },
      },
    },
    q7_burn2 = {
      lines = { { id = "q7_burn2_l", text = "I lead the charge because the Frostwolves gave Thrall a home when he had none, and this valley is that home. An orc who fights for his home is stronger than one who fights for a king, and the dwarves will learn it." } },
      choices = {
        { text = "Then I'll fight for it like it's mine.", next = "BACK", reply = "Bleed for it and it becomes yours. That is how the Horde works." },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    w2_horns = {
      lines = {
        { id = "w2_horns_l", text = "Like the end of the world, and they should. Three long notes from Frostwolf Keep, and every warrior in the valley stops what he is doing. The dwarves hear them too, and they know what comes next." },
      },
      choices = {
        { text = "Who blows them?", next = "w2_horns2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    w2_horns2 = {
      lines = {
        { id = "w2_horns2_l", text = "An old orc named Ragnak, who lost both legs at Stonehearth and asked for the horn instead of a pension. He has blown every attack since. He says he cannot march any more, but his breath still goes to war." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Warmaster Garrick, and I give the order to launch the attack. When the horns sound, the Horde marches north, and the dwarves will learn what fear is." },
      },
      again = {
        { id = "h_again1", text = "Tell me now, before the horns, because after them I will not hear you." },
        { id = "h_again2", text = "Speak." },
      },
      choices = {
        { text = "What is the plan of attack?", next = "b1" },
        { text = "Tell me what the Horde wants in this valley.", next = "b2" },
        { text = "How long have you been a warrior?", next = "b3" },
        { text = "I'm a warrior too, Warmaster. Point me at them.", next = "b4", when = { class = "WARRIOR" } },
        { text = "What do the horns sound like when the attack starts?", next = "w2_horns" },
        { text = "How do you choose who fights in the first wave?", next = "q7_wave" },
        { text = "You speak of the Second War like it still burns.", next = "q7_burn" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "Push north through Iceblood and Stonehearth, take their towers and graveyards, and strike at Dun Baldar. Vanndar is the heart of their army, and when he falls, the Alliance breaks." } },
      choices = {
        { text = "And if the Alliance attacks Frostwolf Keep?", next = "b1_1" },
        { text = "Crush them. Show no mercy.", next = "BACK", reply = "Yes. That is how we win.", fx = { align = { honor = -1 } } },
        { text = "Fight with honor. Thrall would want that.", next = "BACK", reply = "Honor is good, but victory is better. Still, I respect your words.", fx = { align = { honor = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Then the defenders hold, and the attackers keep pushing. The Horde does not retreat." } },
      choices = {
        { text = "Isn't that reckless?", next = "b1_1_1" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b1_1_1 = {
      lines = { { id = "b111_d", text = "The Horde fights no other way. We win by pushing harder than the enemy can push back." } },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "The Frostwolves have lived in this valley since Thrall's father was exiled. The dwarves want to take it from us, and we will not let them." } },
      choices = {
        { text = "Can the Horde hold the valley?", next = "b2_1" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "We have held it for years, and we will hold it for years more." } },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b3 = {
      lines = { { id = "b3_d", text = "Since before the Dark Portal closed. I fought in the Second War, and I have fought ever since." } },
      choices = {
        { text = "What was the Second War like?", next = "b3_1" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    b3_1 = {
      lines = { { id = "b31_d", text = "Bloody. We burned Lordaeron, but the Alliance broke us. Never again." } },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b4 = {
      lines = { { id = "b4_d", text = "Good. The front line needs warriors who do not flinch. Go to the Field of Strife, and kill every dwarf you see." } },
      choices = {
        { text = "Any advice?", next = "b4_1" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    b4_1 = {
      lines = { { id = "b41_d", text = "Keep your axe sharp and your shield high. The dwarves hit hard, but they fall like anyone else." } },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "The battle plans, the Horde's strength, and the Alliance's weaknesses." } },
    _none = { { id = "tp_none", text = "I don't concern myself with that." } },
  },
}

-- Sergeant Yazra Bloodsnarl: Frostwolf sergeant who pays for Stormpike dwarves slain.
P:NPC {
  key = "bg_yazra_bloodsnarl", id = 13448, name = "Sergeant Yazra Bloodsnarl", gender = "female",
  bible = "bibles/alterac_valley.md", role = "questgiver", tier = "quest",
  communities = { "frostwolf" }, temper = { "fierce", "blunt" }, values = { "brave", "loyal" },

  impression = {
    first = "She snarls more than she speaks, and her axe looks well used.",
    third = "{name} spoke with Sergeant Yazra Bloodsnarl.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return, and you are still killing dwarves. Good! Yazra is glad of you, warrior." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back again. Kill dwarves or leave, because Yazra has no time for anything else." },
    { id = "g_default", text = "You! You look like you can kill dwarves. Can you?" },
    { id = "g_back", when = { metBefore = true }, text = "Yazra sees you. Have you killed any more dwarves?" },
    { id = "g_enemy", when = { faction = "Alliance" }, text = "An Alliance soldier, here? My axe is hungry." },
  },

  start = "hello",
  nodes = {
    q7_name = {
      lines = { { id = "q7_name_l", text = "At Stonehearth, when a dwarf's shot took two of my teeth and I kept fighting with a mouthful of blood. The warriors said I sounded like a wolf with its leg in a trap, and the name stuck to me like the snow." } },
      choices = {
        { text = "You wear it proudly.", next = "q7_name2" },
        { text = "A fitting name. Something else.", next = "BACK" },
      },
    },
    q7_name2 = {
      lines = { { id = "q7_name2_l", text = "Every orc in the village knows I did not fall that day. A name you earn is better than a name you are given, and my mother's name for me was too soft to carry into battle." } },
      choices = {
        { text = "What was it?", next = "BACK", reply = "Ask me again when you have killed a hundred dwarves, and perhaps I will tell you." },
        { text = "Fair enough. Let's talk of something else.", next = "BACK" },
      },
    },
    q7_axe = {
      lines = { { id = "q7_axe_l", text = "Every night, by the fire in the village. Smith Regzar says I will grind it down to a knife before the war is over, and I tell him to make me a new one from dwarven iron when it happens." } },
      choices = {
        { text = "There must be a reason you keep that old axe.", next = "q7_axe2" },
        { text = "Sharp axe, sharp sergeant. Something else.", next = "BACK" },
      },
    },
    q7_axe2 = {
      lines = { { id = "q7_axe2_l", text = "My brother left it by the fire the morning he went into Coldtooth and never came out. Every dwarf it kills, I tell him at night, so he knows the debt is being paid." } },
      choices = {
        { text = "Then let me help you pay it.", next = "BACK", reply = "Good. Bring me their beards, and we will both tell him." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    w2_taken = {
      lines = {
        { id = "w2_taken_l", text = "My brother, at Coldtooth, two winters ago. He went into the mine with twenty warriors and the dwarves collapsed the tunnel on them. They did not even fight him. They just buried him alive." },
      },
      choices = {
        { text = "Did you recover his body?", next = "w2_taken2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w2_taken2 = {
      lines = {
        { id = "w2_taken2_l", text = "No. He is still down there, under the rock. When the clan holds Coldtooth for good, I will dig him out myself, and I will bury him under the sky where he belongs. Until then, I take beards." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Sergeant Yazra Bloodsnarl, and I want dwarves dead. The Stormpike have taken too much from the Frostwolves, and I mean to take it back, one beard at a time." },
      },
      again = {
        { id = "h_again1", text = "What? Speak, and then get out of the way of my axe." },
        { id = "h_again2", text = "Hurry it up. There are beards waiting for my axe." },
      },
      choices = {
        { text = "Where does all that hatred for the dwarves come from?", next = "b1" },
        { text = "How do you fight dwarves?", next = "b2" },
        { text = "What do you think of Drek'Thar?", next = "b3" },
        { text = "I'm an orc, sister. Lok'tar ogar!", next = "b4", when = { race = "Orc" } },
        { text = "What did the dwarves take from you?", next = "w2_taken" },
        { text = "Where did you earn the name Bloodsnarl?", next = "q7_name" },
        { text = "That axe has seen a lot of sharpening.", next = "q7_axe" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "They came to our valley, dug up our mountains, and killed our people. Hate is the least they deserve." } },
      choices = {
        { text = "Do you think they hate us too?", next = "b1_1" },
        { text = "Kill every one of them.", next = "BACK", reply = "Yes! That is the spirit!", fx = { align = { order = -1 } } },
        { text = "Kill the soldiers, but spare the miners.", next = "BACK", reply = "Soft words. But I will remember them.", fx = { align = { order = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Obviously they do, and they should. We will make them fear us as well." } },
      choices = {
        { text = "Will there ever be peace?", next = "b1_1_1" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    b1_1_1 = {
      lines = { { id = "b111_d", text = "Peace? When the last dwarf leaves this valley, maybe." } },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Hit them hard, hit them often, and do not stop until they fall. They are stubborn, but so am I." } },
      choices = {
        { text = "Any tricks?", next = "b2_1" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "Go for the legs. They are short, and they fall hard." } },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    b3 = {
      lines = { { id = "b3_d", text = "He is wise, and he leads us well. I would die for him." } },
      choices = {
        { text = "Would he die for you?", next = "b3_1" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b3_1 = {
      lines = { { id = "b31_d", text = "He would. That is why we follow him." } },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b4 = {
      lines = { { id = "b4_d", text = "Lok'tar! You have the spirit of a Frostwolf. Go and kill some dwarves." } },
      choices = {
        { text = "Teach me a battle cry.", next = "b4_1" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b4_1 = {
      lines = { { id = "b41_d", text = "Shout as loud as you can, and swing as hard as you can. That is the only battle cry you need." } },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Dwarves, and how to kill them." } },
    _none = { { id = "tp_none", text = "I do not know, and I do not care." } },
  },
}

-- Aggi Rumblestomp: dwarf who holds Coldtooth Mine for the Stormpike when the Guard controls it.
P:NPC {
  key = "bg_aggi_rumblestomp", id = 13086, name = "Aggi Rumblestomp", gender = "male",
  bible = "bibles/alterac_valley.md", role = "guard", tier = "service",
  communities = { "stormpike" }, temper = { "gruff", "stubborn" }, values = { "dutiful", "hardy" },

  impression = {
    first = "A broad dwarf with soot in his beard, guarding a mine full of kobold leavings.",
    third = "{name} spoke with Aggi Rumblestomp in Coldtooth Mine.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back in Coldtooth, friend! Mind the low beams, an' I'll tell the others ye're welcome down here." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Say yer business quick an' get out o' my mine, before I count ye among the kobold leavings." },
    { id = "g_default", text = "Coldtooth's ours for now, {g:lad|lass}, an' I mean tae hold it." },
    { id = "g_back", when = { metBefore = true }, text = "Back in the mine, are ye? Mind the low beams." },
    { id = "g_enemy", when = { faction = "Horde" }, text = "A Frostwolf in my mine! Ye'll leave it in a cart, then." },
    { id = "yg_0", when = { race = "Dwarf" }, text = "Kinsman! Grab a lantern an' help me count the carts, would ye?" },
    { id = "yg_1", when = { race = "Gnome" }, text = "A gnome in Coldtooth! Mind the kobolds, they'd carry ye off like a candle." },
  },

  start = "hello",
  nodes = {
    q7_beams = {
      lines = { { id = "q7_beams_l", text = "No, an' ye've a good eye for spottin' it. The kobolds dug Coldtooth long before any o' us came, an' they shore a tunnel the way a drunk stacks mugs, so every week I'm replacin' another beam wi' timber hauled down from Dun Baldar." } },
      choices = {
        { text = "Wouldn't your own shafts be safer?", next = "q7_beams2" },
        { text = "I'll mind my head. Something else.", next = "BACK" },
      },
    },
    q7_beams2 = {
      lines = { { id = "q7_beams2_l", text = "Curse their wee noses, the kobolds found the best seams first! They can smell iron through solid rock, an' I've followed their crooked tunnels tae ore I'd never have found in fifty years o' honest diggin'." } },
      choices = {
        { text = "So the kobolds are your best prospectors.", next = "BACK", reply = "Och, an' if ye tell Vanndar I said so, I'll deny it tae my grave." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_candle = {
      lines = { { id = "q7_candle_l", text = "They always do, for a kobold's candle is the most precious thing it owns, an' it thinks every dwarf has come tae steal it. The first week here I couldnae sleep for the shriekin' in the side shafts." } },
      choices = {
        { text = "And now?", next = "q7_candle2" },
        { text = "I'd rather not hear it. Something else.", next = "BACK" },
      },
    },
    q7_candle2 = {
      lines = { { id = "q7_candle2_l", text = "Now I leave a few candle stubs at the mouth o' the deep tunnels every night, an' the wee beasts take them an' stay quiet till mornin'. The lads call it the kobold tax, an' it's cheaper than losin' a miner." } },
      choices = {
        { text = "Paying off your enemies. Very goblin of you.", next = "BACK", reply = "Bite yer tongue! It's thrift, lad, good dwarven thrift." },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    w2_cavein = {
      lines = {
        { id = "w2_cavein_l", text = "The east gallery, last spring, when the Frostwolves set a charge at the wrong end o' the shaft. Brought the whole roof down on themselves an' three o' my lads besides. We dug for two days an' found everyone, orc an' dwarf, side by side." },
      },
      choices = {
        { text = "Did anyone survive?", next = "w2_cavein2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    w2_cavein2 = {
      lines = {
        { id = "w2_cavein2_l", text = "Two o' mine an' one o' theirs. We carried the orc out wi' our own an' left him at the mine mouth wi' water. Masha's lot came an' took him at dusk, an' nobody fired a shot. Next mornin' we were fightin' again." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_who = {
      lines = {
        { id = "y_y_who", text = "Mined in Dun Morogh, I did, before the Guard came north. Grew up in the shafts near Gol'Bolar, an' when Vanndar called for dwarves who knew the dark, I put down my pick an' picked up an axe. Well, I brought the pick too." },
      },
      choices = {
        { text = "The mine should be worked by the Guard's rules, not greed.", next = "BACK", reply = "Aye, that's how Vanndar wants it, an' it's how I run Coldtooth.", fx = { align = { order = 1 } } }, -- dp_stance
        { text = "Forget the Guard's rules; dig wherever the best ore is.", next = "BACK", reply = "An' bring the roof down on all of us? There's rules in a mine for a reason, friend.", fx = { align = { order = -1 } } }, -- dp_stance
        { text = "Do you miss Dun Morogh?", next = "y_miss" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    y_miss = {
      lines = {
        { id = "y_y_miss", text = "I miss my mother's kitchen an' the sound o' Kharanos on a feast night. Alterac's colder an' meaner, but there's somethin' in these hills that feels like it's waitin' for us. Maybe that's just the wind." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_hold = {
      lines = {
        { id = "y_y_hold", text = "Barely, some days. The wolves send their raiders, the kobolds come up the side shafts, an' I've nine dwarves tae hold the lot. I'd give my good beard for nine more." },
        { id = "y_y_hold_v0", when = { class = "WARRIOR" }, text = "Barely, warrior. Nine dwarves, wolves at the front an' kobolds at the back. If ye've a shield, I've a spot for it." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_masha = {
      lines = {
        { id = "y_y_masha", text = "There's an orc lass, Masha Swiftcut, who holds this mine when they take it. I've crossed blades wi' her four times. She's fast as a ferret an' twice as rude, an' I'd be lyin' if I said I didnae respect her." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_kobold = {
      lines = {
        { id = "y_y_kobold", text = "The kobolds were here first. Some o' the lads want tae clear them out for good, every last one. Others say leave them be, they're only defendin' their burrows. What would ye do?" },
      },
      choices = {
        { text = "Leave the kobolds be unless they attack.", next = "BACK", reply = "Ye've a kind heart. I'll tell the lads tae ease off, for a while.", fx = { align = { light = 1 } } },
        { text = "Clear them out. A mine can't have two masters.", next = "BACK", reply = "Hard words, but sensible ones. I'll pass them up the line.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Aggi Rumblestomp, holdin' Coldtooth Mine for the Guard. While the banner's ours, the ore goes north tae Dun Baldar, an' every lump o' it is a blow against the wolves." },
      },
      again = {
        { id = "h_again1", text = "Somethin' more ye need, then?" },
        { id = "h_again2", text = "Keep yer head down while ye talk. The beams in this gallery are older than my granda." },
      },
      choices = {
        { text = "What's mined here?", next = "b1" },
        { text = "How often does the mine change hands?", next = "b2" },
        { text = "Where did you learn mining?", next = "y_who" },
        { text = "Can you hold the mine?", next = "y_hold" },
        { text = "Who holds it when you don't?", next = "y_masha" },
        { text = "What should be done about the kobolds?", next = "y_kobold" },
        { text = "I've swung a pick myself.", next = "BACK", when = { race = "Dwarf" }, reply = "Then ye'll know a good seam when ye see one. Coldtooth's is thin, but it's ours." },
        { text = "What's the worst cave-in you've seen?", next = "w2_cavein" },
        { text = "These crooked beams weren't set by dwarves.", next = "q7_beams" },
        { text = "The kobolds keep shouting about candles.", next = "q7_candle" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "Iron, mostly, an' a wee bit o' everythin' else the kobolds didnae carry off. Every cart that reaches Dun Baldar means more supplies for the Guard." } },
      choices = {
        { text = "What about the kobolds?", next = "b1_1" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "The Snivvle lot still creep about the deep tunnels, an' they've no love for us or the orcs. I keep a candle in one hand an' an axe in the other." } },
      choices = {
        { text = "Kill any orc who comes for the mine.", next = "BACK", reply = "Aye, an' bury them in the slag heap.", fx = { align = { light = -1 } } },
        { text = "Hold it, but let the miners flee if it falls.", next = "BACK", reply = "Aye, a fair thought. Miners are no' soldiers.", fx = { align = { light = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Too often for my likin'. The Frostwolves take it, we take it back, an' the poor miners just keep diggin' for whoever's in charge." } },
      choices = {
        { text = "Do the miners mind?", next = "b2_1" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "They mind the dyin', no' the bosses. A miner's loyal tae the seam first an' the banner second." } },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
  },

  topics = {
    masha = { { id = "tp_ymasha", text = "Masha Swiftcut. Fast blades, foul mouth, an' a worthy foe. If she asks, I never said it." } },
    coldtooth = { { id = "tp_ycoldtooth", text = "Coldtooth's nae the richest mine in the valley, but it sits on the Frostwolves' doorstep, an' that counts for a lot." } },
    knows = { { id = "tp_knows", text = "Coldtooth's tunnels, its ore, an' every orc who's tried tae take it." } },
    _none = { { id = "tp_none", text = "I could not tell you. Ask someone with more time on their hands." } },
  },
}

-- Brogus Thunderbrew: Thunderbrew brewer who keeps Dun Baldar fed and watered.
P:NPC {
  key = "bg_brogus_thunderbrew", id = 4255, name = "Brogus Thunderbrew", title = "Food & Drink", gender = "male",
  bible = "bibles/alterac_valley.md", role = "vendor", tier = "service",
  communities = { "stormpike" }, temper = { "jovial", "warm" }, values = { "generous", "loyal" },

  impression = {
    first = "He smells of hops and fresh bread, and laughs like a barrel rolling downhill.",
    third = "{name} bought food and drink from Brogus Thunderbrew in Dun Baldar.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back for another, eh? I knew ye had good taste, an' there's a fresh barrel o' Thunderbrew just tapped." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. I'll pour ye a pint, since it's my trade, but drink it by the door an' no' at my counter." },
    { id = "g_default", text = "Come in out o' the snow, {g:lad|lass}! A Thunderbrew pint'll warm ye better than any fire." },
    { id = "g_back", when = { metBefore = true }, text = "Back for another, eh? I knew ye had good taste." },
    { id = "g_enemy", when = { faction = "Horde" }, text = "A Frostwolf at my counter? Well, I'll no' serve ye, but I'll no' throw the first mug either." },
    { id = "yg_0", when = { race = "Dwarf" }, text = "A dwarf wi' a thirst! Pull up a stool, the first mug's on the house." },
    { id = "yg_1", when = { race = "Gnome" }, text = "A gnome! I'll fetch the wee mug. Dinnae take offence, it's the same ale." },
  },

  start = "hello",
  nodes = {
    q7_food = {
      lines = { { id = "q7_food_l", text = "Black bread an' mutton stew, mostly, an' a hard cheese made from ram's milk that the Stable Master sends over when his ewes are generous. It's no' Kharanos cookin', but it sticks tae the ribs, an' up here that's what matters." } },
      choices = {
        { text = "What happens when the passes close?", next = "q7_food2" },
        { text = "Ram cheese. Interesting. Something else.", next = "BACK" },
      },
    },
    q7_food2 = {
      lines = { { id = "q7_food2_l", text = "Then it's whatever the hunters drag in from the hills, an' I've stewed things I couldnae name for ye. The worst winter, we ate wolf the Frostwolves left on the field, an' nobody asked whose wolf it had been." } },
      choices = {
        { text = "War makes cooks of everyone.", next = "BACK", reply = "It does, an' bad ones, mostly. Keeps me in work, so I'll no' complain." },
        { text = "I've lost my appetite. Something else.", next = "BACK" },
      },
    },
    q7_gossip = {
      lines = { { id = "q7_gossip_l", text = "Every one, lad, an' most o' them false. This week it's that Boombellow shouts about wagons that dinnae exist, an' that young Noreg's been tellin' folk he's killed four orcs an' a half, which is about four more than I'd credit him." } },
      choices = {
        { text = "And what's true this week?", next = "q7_gossip2" },
        { text = "I'll take it with salt. Something else.", next = "BACK" },
      },
    },
    q7_gossip2 = {
      lines = { { id = "q7_gossip2_l", text = "The Boombellow one's true, an' clever, an' I'll swear tae it. Now it's yer turn, for a good barman trades news like ale: what's the word from outside the valley?" } },
      choices = {
        { text = "Ironforge is as loud as ever, and twice as smoky.", next = "BACK", reply = "Ha! Then nothin's changed, an' that's the best news there is.", when = { faction = "Alliance" } },
        { text = "Nothing worth repeating, I'm afraid.", next = "BACK", reply = "Then ye've no' been listenin' hard enough. Come back wi' somethin', an' I'll trade ye a rumour for it." },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    w2_barrels = {
      lines = {
        { id = "w2_barrels_l", text = "On a ram's back, lad, two at a time, an' I walk beside every load. The Guard tried a wagon once, an' it went off the pass at Dun Garok wi' twelve barrels o' good lager. I still mourn them." },
      },
      choices = {
        { text = "Has the Horde ever stolen a load?", next = "w2_barrels2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    w2_barrels2 = {
      lines = {
        { id = "w2_barrels2_l", text = "Once, at the Field o' Strife. Voggah's raiders took four barrels an' left the ram. Next day I heard the Frostwolves were singin' all night at Iceblood. I like tae think they enjoyed it. A Thunderbrew's a Thunderbrew, whoever drinks it." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_family = {
      lines = {
        { id = "y_y_family", text = "Thunderbrews have brewed in Kharanos since before Ironforge had a king worth toastin'. My cousins keep the big brewery, an' I drew the short straw an' came up here. Or the long straw, dependin' on how ye see it." },
      },
      choices = {
        { text = "A pint should be poured full, even in a war.", next = "BACK", reply = "Ye've the right of it, an' a Thunderbrew pint always is. My da would rise from his grave otherwise.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Thin the ale; soldiers up here will drink anything.", next = "BACK", reply = "Thin a Thunderbrew? Ye'd have half the Guard after ye, an' the other half after me.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Are you kin to Lana?", next = "y_lana" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    y_lana = {
      lines = {
        { id = "y_y_lana", text = "Lana's my niece, an' she sells hammers an' coal instead o' ale, the poor lass. I tell her there's more honour in a good pint than a good sword, an' she tells me tae mind my own barrels." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_secret = {
      lines = {
        { id = "y_y_secret", text = "I'll tell ye a secret, if ye promise tae keep it. The ale up here's watered, just a wee bit. If I served it full strength, half the Guard would be singin' instead o' fightin'." },
        { id = "y_y_secret_v0", when = { faction = "Alliance" }, text = "A secret, between Alliance friends: I water the ale a touch. Full strength an' half the Guard would be singin' instead o' standin' watch." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    y_wolves = {
      lines = {
        { id = "y_y_wolves", text = "I've heard tell the Frostwolves brew somethin' o' their own, from wolf milk an' fermented roots. I've never tasted it, an' I hope tae die without tastin' it, but I'm curious, I'll admit." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    y_drink = {
      lines = {
        { id = "y_y_drink", text = "Some say a soldier ought tae drink before battle, for the courage. Others say it's what gets them killed. I sell the ale, so I'll nae pretend I'm neutral. What's yer view?" },
      },
      choices = {
        { text = "A sober soldier lives longer. Ration it.", next = "BACK", reply = "Ye sound like Vanndar himself. Fine, fine, I'll ration it.", fx = { align = { order = 1 } } },
        { text = "Let them drink. A man should face death merry.", next = "BACK", reply = "Ha! That's the spirit, an' the spirits! Another round for this one.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Brogus Thunderbrew, o' the Thunderbrew family that brews the finest ale in Khaz Modan. Up here I keep the Guard fed an' merry, which is a war all its own." },
      },
      again = {
        { id = "h_again1", text = "Another pint, or another question, lad? I've plenty o' both." },
        { id = "h_again2", text = "Pull up a stool, then." },
      },
      choices = {
        { text = "What's the best thing you've got?", next = "b1" },
        { text = "How do you keep supplies coming?", next = "b2" },
        { text = "Tell me about the Thunderbrew family.", next = "y_family" },
        { text = "Is there a secret to your ale?", next = "y_secret" },
        { text = "Do the Frostwolves brew?", next = "y_wolves" },
        { text = "Should soldiers drink before battle?", next = "y_drink" },
        { text = "I've drunk Thunderbrew in Kharanos.", next = "BACK", when = { race = "Dwarf" }, reply = "Then ye know the real thing! Mine travels well, but it's never as good as at the source." },
        { text = "How do you get the barrels up the mountain?", next = "w2_barrels" },
        { text = "What do you feed the Guard besides ale?", next = "q7_food" },
        { text = "You must hear every rumour in Dun Baldar at this counter.", next = "q7_gossip" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "The Thunderbrew lager, o' course, brewed in Kharanos an' carried up the mountain on a ram's back. Pair it wi' a hunk o' bread an' ye'll fight like three dwarves." } },
      choices = {
        { text = "Does ale help in battle?", next = "b1_1" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "It helps before an' after, lad, which is where most o' a soldier's troubles are. In the middle, ye'd best be sober." } },
      choices = {
        { text = "A good soldier drinks deep.", next = "BACK", reply = "Ha! Ye'll do just fine here.", fx = { align = { order = -1 } } },
        { text = "A good soldier stays sharp. One pint.", next = "BACK", reply = "Wise, an' rare in Dun Baldar. One pint it is.", fx = { align = { order = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Wagons from Ironforge when the passes are open, an' what the hunters bring in when they're no'. Lana an' I make it stretch." } },
      choices = {
        { text = "Lana is your kin?", next = "b2_1" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "Aye, she's a Thunderbrew too, though she sells metal instead o' malt. She got the brains an' I got the barrels." } },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },

  topics = {
    thunderbrew = { { id = "tp_ythunderbrew", text = "Finest brewery in Khaz Modan, an' I'll fight any dwarf who says otherwise. After a pint." } },
    kharanos = { { id = "tp_ykharanos", text = "Kharanos is home. Warm hearths, good ale, an' nae a single orc." } },
    knows = { { id = "tp_knows", text = "Ale, bread, an' the gossip that comes wi' both." } },
    _none = { { id = "tp_none", text = "Ye've stumped me there. I know ale an' I know who owes me for it, an' that's the end o' my learnin'." } },
  },
}

-- Commander Mortimer: Stormpike commander who patrols Dun Baldar.
P:NPC {
  key = "bg_mortimer", id = 13318, name = "Commander Mortimer", gender = "male",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "service",
  communities = { "stormpike" }, temper = { "stern", "weary" }, values = { "dutiful", "brave" },

  impression = {
    first = "His armor is battered, and he walks the walls as if he has not slept in days.",
    third = "{name} spoke with Commander Mortimer on the walls of Dun Baldar.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back on the walls, an' glad I am o' it. Stand here by me, friend, for I trust yer eyes." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Report if ye must, but keep it short an' keep off my walls, for I've no use for ye." },
    { id = "g_default", text = "Report, soldier, an' keep it short. The walls need watchin'." },
    { id = "g_back", when = { metBefore = true }, text = "Back on the walls? Good, I could use another pair o' eyes." },
    { id = "g_enemy", when = { faction = "Horde" }, text = "Horde, on Dun Baldar's walls. That's a mistake ye'll no' make twice." },
    { id = "yg_0", when = { race = "Dwarf" }, text = "A dwarf o' the Guard. Good. Stand on the wall wi' me, an' keep yer eyes on the snow." },
    { id = "yg_1", when = { race = "Human" }, text = "A human soldier. Good. Ye'll find the wall's cold, but the company's warm enough." },
  },

  start = "hello",
  nodes = {
    q7_bridge = {
      lines = { { id = "q7_bridge_l", text = "Aye, for it's the only road in that doesnae mean climbin' a cliff. Every Frostwolf push ends on that bridge, an' I've seen the snow on it go red more times than I'd care tae count." } },
      choices = {
        { text = "Couldn't the bridge be brought down?", next = "q7_bridge2" },
        { text = "I'll stand on it when they come. Something else.", next = "BACK" },
      },
    },
    q7_bridge2 = {
      lines = { { id = "q7_bridge2_l", text = "The young officers asked the very same, an' Vanndar told them the bridge is how our own soldiers march out. A fortress wi' nae road out is a tomb, he said, an' he'd sooner fight on the bridge than starve behind it." } },
      choices = {
        { text = "The General has a point.", next = "BACK", reply = "He usually does, though he takes his time makin' it." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_watchmen = {
      lines = { { id = "q7_watchmen_l", text = "Riflemen, mostly young, an' most o' them sure they'll be heroes by spring. The loudest o' the lot is Corporal Noreg, who's been on my wall two months an' talks about orcs like they're a feast he's been promised." } },
      choices = {
        { text = "Is he any good?", next = "q7_watchmen2" },
        { text = "Young and loud. Something else.", next = "BACK" },
      },
    },
    q7_watchmen2 = {
      lines = { { id = "q7_watchmen2_l", text = "He's sharp-eyed, I'll give him that, an' he's never once fallen asleep on watch, which is more than I can say for the older lads. If he learns tae keep his mouth shut when the wolves come, he'll make sergeant before I'm grey." } },
      choices = {
        { text = "You're fond of him.", next = "BACK", reply = "Dinnae tell him, or he'll be unbearable. More unbearable." },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    w2_night = {
      lines = {
        { id = "w2_night_l", text = "Torches movin' on the Field o' Strife, an' the glow o' Iceblood's fires tae the south. Some nights the wolves howl, an' the whole valley answers. I count the torches, an' if there's more than yesterday, I wake the General." },
      },
      choices = {
        { text = "How often do you wake him?", next = "w2_night2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w2_night2 = {
      lines = {
        { id = "w2_night2_l", text = "Once a week, near enough. He's never once complained. He comes up in his nightshirt wi' his hammer an' counts the torches himself, an' then he says 'good work, Mortimer' an' goes back tae bed. I'd die for that dwarf." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_who = {
      lines = {
        { id = "y_y_who", text = "Twenty years I guarded Ironforge before the Stormpike called. I've walked the walls o' the Great Forge an' the walls o' Dun Baldar, an' I'll tell ye, Dun Baldar's colder." },
      },
      choices = {
        { text = "A soldier keeps their post, even when nobody's watching.", next = "BACK", reply = "Aye, an' that's the kind o' soldier I want beside me on these walls at midnight.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Sleep at your post if nobody's watching; no one will know.", next = "BACK", reply = "The Frostwolves'll know, an' they'll come over the wall while ye snore.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Do you miss Ironforge?", next = "y_miss" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_miss = {
      lines = {
        { id = "y_y_miss", text = "I miss the warmth. I miss the sound o' hammers. I dinnae miss the crowds. Up here, I can stand on the wall an' hear nothin' but wind for an hour, an' some days that's the best thing in the world." },
        { id = "y_y_miss_v0", when = { race = "Dwarf" }, text = "Ye know the Great Forge, kinsman. The warmth, the hammers, the endless crowds. I miss the first two. I dinnae miss the third." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    y_tired = {
      lines = {
        { id = "y_y_tired", text = "Tired's nae the word. I've nae slept a full night since the war began. Every time I close my eyes, I see wolves comin' over the wall. The healers say it'll pass. It hasnae yet." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    y_wall = {
      lines = {
        { id = "y_y_wall", text = "The walls o' Dun Baldar are older than the Guard. They were here when the Stormpike came, built by dwarves who lived here before. I've often wondered what happened tae them, an' whether we'll end up the same." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    y_stance = {
      lines = {
        { id = "y_y_stance", text = "Some o' the young soldiers want tae make a sortie, an' strike the wolves before they strike us. I say we hold the walls. What do ye think?" },
      },
      choices = {
        { text = "Hold the walls. Discipline wins wars.", next = "BACK", reply = "Aye. That's what I keep tellin' them.", fx = { align = { order = 1 } } },
        { text = "Strike first. Waiting only gives them time.", next = "BACK", reply = "Ye sound like the commandos. Maybe ye're right. I'll think on it.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Commander Mortimer. I keep the guard on Dun Baldar's walls, an' while I stand, the Guard's soldiers keep comin' back after every fall." },
      },
      again = {
        { id = "h_again1", text = "The snow's shiftin' on the ridge, an' I've learned no' tae trust it, so be quick." },
        { id = "h_again2", text = "Make it quick, an' keep yer eyes on the wall." },
      },
      choices = {
        { text = "What happens if you fall?", next = "b1" },
        { text = "You look tired, Commander.", next = "b2" },
        { text = "How long have you been a commander?", next = "y_who" },
        { text = "You look tired.", next = "y_tired" },
        { text = "Who built these walls?", next = "y_wall" },
        { text = "Should we make a sortie?", next = "y_stance" },
        { text = "I'll watch the walls.", next = "BACK", when = { class = "HUNTER" }, reply = "A hunter! Then watch the treeline. The wolves hide there before they charge." },
        { text = "What do you see from the walls at night?", next = "w2_night" },
        { text = "The bridge under your gate is where they always come.", next = "q7_bridge" },
        { text = "Who stands the wall with you at night?", next = "q7_watchmen" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "Then the Guard loses some o' its defenders, an' the Frostwolves get a little closer tae the General. So I'd thank ye no' tae let me fall." } },
      choices = {
        { text = "How can I help?", next = "b1_1" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Stand on the bridge when they come, an' kill the ones who try tae slip past. Ye'll find no shortage o' work." } },
      choices = {
        { text = "Let's march out and end it.", next = "BACK", reply = "Bold. But someone has tae hold the walls while ye do.", fx = { align = { order = -1 } } },
        { text = "The walls first. Then the push.", next = "BACK", reply = "Aye, a sensible soldier. There's hope for ye.", fx = { align = { order = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Tired's a word for it. This valley never sleeps, an' it's no' let me sleep either." } },
      choices = {
        { text = "When did you last rest?", next = "b2_1" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "Somewhere around the last time the Frostwolves took a day off, which is tae say never." } },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    dun_baldar = { { id = "tp_ydun_baldar", text = "Dun Baldar's walls are old an' thick, an' I mean tae keep them that way." } },
    ironforge = { { id = "tp_yironforge", text = "Ironforge is warm an' loud. I miss the first." } },
    knows = { { id = "tp_knows", text = "Dun Baldar's walls, its guards, an' its weak spots, which I'll no' tell ye." } },
    _none = { { id = "tp_none", text = "Nae idea, soldier. I watch walls. Ask someone who's slept this month." } },
  },
}

-- Druid of the Grove: night elf druid who serves Arch Druid Renferal against the corruption of Alterac's groves.
P:NPC {
  key = "bg_druid_grove", id = 13443, name = "Druid of the Grove", gender = "male",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "service",
  communities = { "stormpike" }, temper = { "calm", "solemn" }, values = { "wise", "loyal" },

  impression = {
    first = "He speaks softly and watches the snow as if it were telling him something.",
    third = "{name} spoke with a Druid of the Grove in Dun Baldar.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ishnu-alah, friend. The grove remembers your footsteps kindly, and the weary trees stand a little straighter." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You return, and the grove grows quiet. Speak your business, and walk softly while you do." },
    { id = "g_default", text = "Ishnu-alah. The trees here are weary, traveler, and so are we." },
    { id = "g_back", when = { metBefore = true }, text = "Welcome back; the grove remembers your footsteps." },
    { id = "g_enemy", when = { faction = "Horde" }, text = "The Horde comes to the grove. Nature will not shelter you here." },
    { id = "yg_0", when = { race = "NightElf" }, text = "Ishnu-alah, kin. It is good to feel another heart that remembers the old forests." },
    { id = "yg_1", when = { class = "DRUID" }, text = "Child of Cenarius, you can hear the trees here weeping, as I can." },
  },

  start = "hello",
  nodes = {
    q7_beasts = {
      lines = { { id = "q7_beasts_l", text = "Snow owls in the high pines, bears that sleep through the battles, and the gnolls of the Wildpaw caves, who are hungrier every winter. The armies have driven the deer from the valley, and so the gnolls come down to the fields to eat what the war leaves." } },
      choices = {
        { text = "So the war starves even the gnolls.", next = "q7_beasts2" },
        { text = "Hungry gnolls. I'll be careful. Something else.", next = "BACK" },
      },
    },
    q7_beasts2 = {
      lines = { { id = "q7_beasts2_l", text = "It starves everything that is not wearing a banner. When the dwarves and orcs are gone, the deer will return and the owls will still be here, and the valley will forget us as easily as snow forgets a footprint." } },
      choices = {
        { text = "That's oddly comforting.", next = "BACK", reply = "I meant it to be. The land outlives our quarrels, traveler, and it always has." },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    q7_spring = {
      lines = { { id = "q7_spring_l", text = "Once, at a spring below the Frostwolf hills, where the ice breaks first in the morning. An old orc woman was filling a skin with water, and she saw me, and neither of us reached for a weapon." } },
      choices = {
        { text = "What did you do?", next = "q7_spring2" },
        { text = "A strange meeting. Something else.", next = "BACK" },
      },
    },
    q7_spring2 = {
      lines = { { id = "q7_spring2_l", text = "We filled our skins in silence and walked away in opposite directions. I think she was asking the water spirits the same thing I was asking the roots, which is to bear this war a little longer, and I have not told Renferal." } },
      choices = {
        { text = "Your secret is safe with me.", next = "BACK", reply = "I am in your debt. Some truths are better left beside the water where they were found." },
        { text = "Let's speak of something else.", next = "BACK" },
      },
    },
    w2_snow = {
      lines = {
        { id = "w2_snow_l", text = "It remembers every footprint until it melts. When I walk out at dawn, I can read the night in it: where the wolves ran, where the dwarves crept, where a fox stopped to listen. The snow does not take sides. It only remembers." },
      },
      choices = {
        { text = "What have you read in it lately?", next = "w2_snow2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    w2_snow2 = {
      lines = {
        { id = "w2_snow2_l", text = "Tracks of something heavy near the Frostwolf graveyard, too large for a wolf and too light for an ogre. The shamans walk there at night, I think, and something walks beside them. I have told the Arch Druid. She did not seem surprised." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_who = {
      lines = {
        { id = "y_y_who", text = "I came from Ashenvale with Arch Druid Renferal, because the Stormpike asked for druids to stand against the Frostwolf shamans. The dwarves are strange allies, loud and smoky, but they have treated the grove with respect." },
      },
      choices = {
        { text = "Nature should be defended, never turned into a weapon of war.", next = "BACK", reply = "Few who come here with axes understand the grove's sorrow as you do.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Burn the Frostwolf woods; war has no room for scruples.", next = "BACK", reply = "Fire does not choose sides, and the forest will remember who lit it long after the war is done.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "What does Renferal hope to do?", next = "y_ren" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    y_ren = {
      lines = {
        { id = "y_y_ren", text = "To keep the land's spirits from being bound to one side or the other. The Frostwolves call on the elements, and the Stormpike druids have spoken of summoning Ivus, the Forest Lord. Renferal fears what such calling might cost the valley." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    y_far = {
      lines = {
        { id = "y_y_far", text = "Very far. I miss the warmth of Ashenvale, and the light through the leaves. Here the trees are hard and silent, and they do not answer when I speak to them. I think they are afraid." },
        { id = "y_y_far_v0", when = { race = "NightElf" }, text = "Very far, kin. You know the light through the leaves of Ashenvale. Here the trees are hard and silent, and they do not answer me." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    y_frost = {
      lines = {
        { id = "y_y_frost", text = "The Frostwolf shamans are not cruel to the land, not as the Warsong in Ashenvale are. They ask the spirits for help, they do not tear it out. That troubles me, for it would be easier to hate them." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_ivus = {
      lines = {
        { id = "y_y_ivus", text = "The dwarves wish to summon Ivus to fight for them. Ivus is an ancient spirit of the wild, not a weapon. Should we call on such a being for a war of mines and borders?" },
      },
      choices = {
        { text = "No. The wild should never be bent to war.", next = "BACK", reply = "You speak as Renferal does. Perhaps the dwarves will listen to you.", fx = { align = { light = 1 } } },
        { text = "If it saves Alliance lives, call him.", next = "BACK", reply = "I understand. I do not agree, but I understand.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Arch Druid Renferal brought me from the grove to watch over the wild places of this valley. War tramples the land, and the land has no voice in this valley but mine." },
      },
      again = {
        { id = "h_again1", text = "Gently, if you would; the trees here are weary of shouting." },
        { id = "h_again2", text = "The grove can spare a little more time." },
      },
      choices = {
        { text = "Druids, fighting in this valley?", next = "b1" },
        { text = "What is Renferal like?", next = "b2" },
        { text = "Why did you come to Alterac?", next = "y_who" },
        { text = "You're far from home.", next = "y_far" },
        { text = "What do you think of the Frostwolf shamans?", next = "y_frost" },
        { text = "Should the Stormpike summon Ivus?", next = "y_ivus" },
        { text = "I hear the trees too.", next = "BACK", when = { class = "DRUID" }, reply = "You know why I came, then. Renferal says the valley's spirits are restless, and I believe her." },
        { text = "How does the snow speak to you?", next = "w2_snow" },
        { text = "What else lives in these hills, besides wolves and rams?", next = "q7_beasts" },
        { text = "Have you ever met a Frostwolf shaman face to face?", next = "q7_spring" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "The land cries out when the Frostwolves twist the elements. We heal what we can, and fight what we must." } },
      choices = {
        { text = "What do you heal?", next = "b1_1" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Soldiers, mostly, and the roots that the battle tears up. The snow hides much, but the earth remembers." } },
      choices = {
        { text = "Burn the Frostwolf shrines.", next = "BACK", reply = "That would wound the land as much as them. Think again.", fx = { align = { light = -1 } } },
        { text = "Protect the land, even in war.", next = "BACK", reply = "Yes. Elune would smile on that.", fx = { align = { light = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Wise and patient, as an arch druid must be. She asks the Guard for storm crystals, so she may call Ivus the Forest Lord to our side." } },
      choices = {
        { text = "Will it help the war?", next = "b2_1" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "It will help the Guard, and it will keep the valley from bleeding dry. That is enough." } },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    renferal = { { id = "tp_yrenferal", text = "Arch Druid Renferal is old and patient, and she does not speak unless she has something worth saying." } },
    ashenvale = { { id = "tp_yashenvale", text = "Ashenvale is my home. The Warsong cut it, and the Sentinels bleed for it." } },
    knows = { { id = "tp_knows", text = "The groves, the wild things, and the slow pain of a land at war." } },
    _none = { { id = "tp_none", text = "That is not a thing the grove has told me. The roots know much, but they keep their own counsel." } },
  },
}

-- Dun Baldar North Marshal: one of the four Stormpike marshals who guard General Vanndar, posted in the north bunker.
P:NPC {
  key = "bg_db_north_marshal", id = 14762, name = "Dun Baldar North Marshal", gender = "male",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "service",
  communities = { "stormpike" }, temper = { "stern", "dutiful" }, values = { "loyal", "disciplined" },

  impression = {
    first = "A heavily armored marshal who never strays far from the General's side.",
    third = "{name} spoke with the Dun Baldar North Marshal.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, ye're back. The north bunker holds, an' I rest easier knowin' ye're on this side o' the wall." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. The north bunker holds wi'out ye, so say yer piece an' step away from the General." },
    { id = "g_default", text = "Soldier. The north bunker holds, an' so do I." },
    { id = "g_back", when = { metBefore = true }, text = "Back again? Good. Every sword helps." },
    { id = "g_enemy", when = { faction = "Horde" }, text = "Horde. Ye'll get no closer tae the General than this." },
    { id = "yg_0", when = { race = "Dwarf" }, text = "A Stormpike face! Stand easy, kinsman, the north bunker's glad o' ye." },
    { id = "yg_1", when = { race = "Human" }, text = "A {g:man|woman} o' Lordaeron? Ye'll find Alterac colder than the lowlands, but ye'll find it worth the fight." },
  },

  start = "hello",
  nodes = {
    q7_fire = {
      lines = { { id = "q7_fire_l", text = "That fire came up from the Great Forge itself, a coal in a clay pot on the first march north. The story goes that while it burns, Ironforge hasnae forgotten us, an' nae marshal wants tae be the one who let it die." } },
      choices = {
        { text = "Has it ever nearly gone out?", next = "q7_fire2" },
        { text = "A good story. Something else.", next = "BACK" },
      },
    },
    q7_fire2 = {
      lines = { { id = "q7_fire2_l", text = "The winter the wolves broke intae the outer room, it was down tae a single ember. I fed it wi' my own spare boots an' the leg o' a chair till the supply wagons came, an' the south marshal's never stopped laughin' about it." } },
      choices = {
        { text = "Boots well spent, I'd say.", next = "BACK", reply = "Aye, an' my feet would argue it, but they lost." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_dent = {
      lines = { { id = "q7_dent_l", text = "Sharp eyes, soldier. The north door's narrow, so I stand at its left side wi' my shield tae the opening, an' every Frostwolf who comes through swings at the first thing he sees." } },
      choices = {
        { text = "And the other side?", next = "q7_dent2" },
        { text = "Clever. Something else.", next = "BACK" },
      },
    },
    q7_dent2 = {
      lines = { { id = "q7_dent2_l", text = "That's where my axe is waitin' while he's busy wi' the shield. It's an old Ironforge doorway trick, an' the wolves still fall for it, which tells ye they've no' many doors in Frostwolf Village." } },
      choices = {
        { text = "I'll remember that one.", next = "BACK", reply = "Do. It works on any door, an' most orcs." },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    w2_choose = {
      lines = {
        { id = "w2_choose_l", text = "He asked every captain in the Guard who they'd want beside them if the wolves broke the gate. Four names came back more than the rest. Mine was one, an' I've been tryin' tae deserve it every day since." },
      },
      choices = {
        { text = "Who were the other three?", next = "w2_choose2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w2_choose2 = {
      lines = {
        { id = "w2_choose2_l", text = "The south marshal, who's a better axe than me an' a worse cook. The two at the west an' east, Icewing an' Stonehearth men both. We swore the oath in Vanndar's hall, wi' our hands on his hammer, an' he wept, which I'll deny if ye repeat it." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_bunker = {
      lines = {
        { id = "y_y_bunker", text = "Thick stone, narrow doors, an' a fire that never goes out. The north bunker covers the approach tae Vanndar's hall, an' as long as it stands, the wolves must come through four marshals tae reach him." },
      },
      choices = {
        { text = "A marshal's oath to the General should never bend.", next = "BACK", reply = "Nor has mine, an' it hasnae bent since the day I swore it tae Vanndar.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Oaths are fine until the Horde is at the door.", next = "BACK", reply = "That's exactly when they matter most, friend, an' ye'd best learn it before then.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Has the bunker ever been breached?", next = "y_breach" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    y_breach = {
      lines = {
        { id = "y_y_breach", text = "Once, in a bad winter, the wolves got intae the outer room. We drove them out wi' axes an' a barrel o' Thunderbrew set alight. I'll nae tell ye whose idea the barrel was, but it was mine." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    y_vanndar = {
      lines = {
        { id = "y_y_vanndar", text = "Vanndar Stormpike is a hard dwarf an' a fair one. He brought the Guard up from Ironforge tae claim the land o' our fathers, an' he's never once asked a soldier tae stand where he wouldnae stand himself." },
        { id = "y_y_vanndar_v0", when = { faction = "Alliance" }, text = "Vanndar's a hard dwarf an' a fair one, an' he's never asked any o' us tae stand where he wouldnae. Ye'd do well tae serve under him, soldier." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    y_others = {
      lines = {
        { id = "y_y_others", text = "The south marshal an' I trade insults over the wall every mornin', an' we'd die for each other by noon. The four o' us were picked by Vanndar himself, an' nae one o' us would let the others down." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    y_right = {
      lines = {
        { id = "y_y_right", text = "The Frostwolves say Alterac's theirs since the exile. The Stormpike say it's ours by older right. I've heard both, an' I hold the bunker anyway. Where do ye stand on it?" },
      },
      choices = {
        { text = "The Stormpike claim is older. The valley is ours by right.", next = "BACK", reply = "Aye! Ye understand it. Our forefathers walked these hills first.", fx = { align = { order = 1 } } },
        { text = "Both claims are just. We should talk before we fight.", next = "BACK", reply = "Talk tae the wolves? Ye've a soft heart. Mind it doesnae get ye killed.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I'm the Dun Baldar North Marshal, one o' the four sworn tae stand wi' General Vanndar. While the north bunker holds, the General's guard is strong." },
      },
      again = {
        { id = "h_again1", text = "Need somethin' more, soldier? Out wi' it, an' then let me watch the north door." },
        { id = "h_again2", text = "I've one eye on the door, but the other's yours." },
      },
      choices = {
        { text = "Do the four marshals really matter so much?", next = "b1" },
        { text = "Do you fight with the General often?", next = "b2" },
        { text = "Tell me about the north bunker.", next = "y_bunker" },
        { text = "What's General Vanndar like?", next = "y_vanndar" },
        { text = "Do you trust the other marshals?", next = "y_others" },
        { text = "Is it right to bring war to this valley?", next = "y_right" },
        { text = "I'm Stormpike born.", next = "BACK", when = { race = "Dwarf" }, reply = "Then ye know what it means tae stand between Vanndar an' the wolves. Hold fast beside me." },
        { text = "How did Vanndar choose the four marshals?", next = "w2_choose" },
        { text = "Your bunker fire, you said it never goes out. Why?", next = "q7_fire" },
        { text = "Your armour's dented on the shield side only.", next = "q7_dent" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "When the Frostwolves come for the General, the marshals stand beside him. Kill us first, an' Vanndar fights alone. They know it, an' so do we." } },
      choices = {
        { text = "What if a bunker falls?", next = "b1_1" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Then the marshal o' that bunker fights all the harder. We dinnae need walls tae be marshals." } },
      choices = {
        { text = "Kill every orc who reaches the hall.", next = "BACK", reply = "Aye, none will leave it.", fx = { align = { honor = -1 } } },
        { text = "Hold the line and spare the fallen.", next = "BACK", reply = "A fair heart. Vanndar would agree.", fx = { align = { honor = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "More often than I'd like, for it means they've got that far. Vanndar fights like a mountain, mind ye." } },
      choices = {
        { text = "Is he a good leader?", next = "b2_1" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "The best. He's lost more than most, an' still he leads from the front." } },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    vanndar = { { id = "tp_yvanndar", text = "General Vanndar Stormpike. The finest commander I've served, an' the loudest." } },
    frostwolf = { { id = "tp_yfrostwolf", text = "The wolves fight hard for their village. I'll respect that, an' I'll still hold this door against them." } },
    knows = { { id = "tp_knows", text = "The bunkers, the General, an' the oath that binds us tae him." } },
    _none = { { id = "tp_none", text = "Nae answer for ye there. I know the bunker an' the General, an' little else worth tellin'." } },
  },
}

-- Dun Baldar South Marshal: one of the four Stormpike marshals who guard General Vanndar, posted in the south bunker.
P:NPC {
  key = "bg_db_south_marshal", id = 14763, name = "Dun Baldar South Marshal", gender = "male",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "service",
  communities = { "stormpike" }, temper = { "stern", "dutiful" }, values = { "loyal", "disciplined" },

  impression = {
    first = "A heavily armored marshal who never strays far from the General's side.",
    third = "{name} spoke with the Dun Baldar South Marshal.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Welcome, soldier! The south bunker's standin' firm, an' it's soldiers like you who keep it so." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. The south bunker doesnae need yer help, an' the General doesnae need yer company." },
    { id = "g_default", text = "Soldier. The south bunker holds, an' it'll hold while I'm in it." },
    { id = "g_back", when = { metBefore = true }, text = "Reportin' in, are ye? Grand. The south door's always glad o' another axe." },
    { id = "g_enemy", when = { faction = "Horde" }, text = "A Frostwolf? Turn round an' march, or I'll see ye carried off this bridge." },
    { id = "yg_0", when = { race = "Dwarf" }, text = "A Stormpike face! Stand easy, kinsman, the south bunker's glad o' ye." },
    { id = "yg_1", when = { race = "Human" }, text = "Lordaeron-born, are ye? The lowlands are a long way down, an' the cold up here bites harder. Ye'll get used tae it, or ye'll go home." },
  },

  start = "hello",
  nodes = {
    q7_cook = {
      lines = { { id = "q7_cook_l", text = "Does he now! I make a mutton stew that's kept the south bunker fed through three winters, an' the only complaint I've had was from him, wi' his mouth full, askin' for more." } },
      choices = {
        { text = "What goes in it?", next = "q7_cook2" },
        { text = "I'll trust your word. Something else.", next = "BACK" },
      },
    },
    q7_cook2 = {
      lines = { { id = "q7_cook2_l", text = "Mutton, snow-melt, whatever roots Brogus will spare, an' a good splash o' Thunderbrew for the gravy. The secret's that I let it boil all day while we fight, so it's ready whatever's left o' us comes in." } },
      choices = {
        { text = "That's grim, and a little lovely.", next = "BACK", reply = "Aye, that's soldierin' in a cookpot, lad." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_view = {
      lines = { { id = "q7_view_l", text = "The whole road south, past the bridge an' down toward Icewing an' Stonehearth. On a clear day I can see the Field o' Strife, an' on a bad one I can see the smoke comin' off it." } },
      choices = {
        { text = "Can you tell from the smoke how the fight goes?", next = "q7_view2" },
        { text = "A good view, then. Something else.", next = "BACK" },
      },
    },
    q7_view2 = {
      lines = { { id = "q7_view2_l", text = "Aye, near enough. Black smoke from a bunker means they've burned it, an' the General needs tae know. White smoke from the field means the wolves are retreatin' an' burnin' their own dead, an' I let the lads cheer for that one." } },
      choices = {
        { text = "Then I'll hope for white smoke.", next = "BACK", reply = "So will I, every mornin' o' my life." },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    w2_argue = {
      lines = {
        { id = "w2_argue_l", text = "Everythin'! Whose bunker's colder, whose lads are louder, whose beard's whiter. Last week it was whether a Frostwolf can smell Thunderbrew from the Field o' Strife. I said aye. He said nae. We're still waitin' for proof." },
      },
      choices = {
        { text = "Who usually wins?", next = "w2_argue2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w2_argue2 = {
      lines = {
        { id = "w2_argue2_l", text = "Him, if ye ask him, an' me, if ye ask me. Ask Vanndar an' he'll tell ye we both lose, an' then he'll send us back tae our bunkers wi' a bottle each. It's a fine way tae run a war, if ye ask me." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_bunker = {
      lines = {
        { id = "y_y_bunker", text = "Thick stone, narrow doors, an' a fire that never goes out. The south bunker covers the approach tae Vanndar's hall, an' as long as it stands, the wolves must come through four marshals tae reach him." },
      },
      choices = {
        { text = "Dun Baldar holds while the Guard keeps faith with each other.", next = "BACK", reply = "Aye, faith an' stone, an' we've plenty o' both at Dun Baldar.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Let the north bunker fall if it saves the south.", next = "BACK", reply = "An' who d'ye think stands in the north bunker? Our own kin, friend. Mind yer tongue.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Has the bunker ever been breached?", next = "y_breach" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    y_breach = {
      lines = {
        { id = "y_y_breach", text = "The wolves got intae the outer hall once, in the worst winter I've seen. The north marshal will tell ye he set a barrel alight tae drive them out. It was my barrel, an' my idea, an' he's never let me forget either." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_vanndar = {
      lines = {
        { id = "y_y_vanndar", text = "The General's stern, an' he's just, an' he's never sent a dwarf where he'd no' go first. He brought us up from Ironforge tae take back what our fathers held, an' every one o' us came willin'." },
        { id = "y_y_vanndar_v0", when = { faction = "Alliance" }, text = "Vanndar's stern but just, soldier, an' he goes where he sends. Serve under him an' ye'll never be ashamed o' an order." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    y_others = {
      lines = {
        { id = "y_y_others", text = "The north marshal an' I trade insults over the wall every mornin', an' we'd die for each other by noon. The four o' us were picked by Vanndar himself, an' nae one o' us would let the others down." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    y_right = {
      lines = {
        { id = "y_y_right", text = "The wolves say the valley's theirs because they were exiled here. We say it's ours because our grandsires dug it first. I've heard both sides shout it, an' I stand at the door either way. What's yer mind?" },
      },
      choices = {
        { text = "The Stormpike claim is older. The valley is ours by right.", next = "BACK", reply = "A true Stormpike! The hills remember who dug them first.", fx = { align = { order = 1 } } },
        { text = "Both claims are just. We should talk before we fight.", next = "BACK", reply = "Talk? Wi' wolves? Ye've a kind heart, soldier, an' it'll get ye a spear in it.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Four marshals swore tae stand wi' General Vanndar, an' I'm the one at the south bunker. While it holds, the General's guard is strong." },
      },
      again = {
        { id = "h_again1", text = "Louder, if ye please! I've a door tae mind an' a north marshal tae outshout." },
        { id = "h_again2", text = "The south bunker's quiet a moment, so talk away." },
      },
      choices = {
        { text = "Why do the marshals matter?", next = "b1" },
        { text = "Do you fight with the General often?", next = "b2" },
        { text = "Tell me about the south bunker.", next = "y_bunker" },
        { text = "What's General Vanndar like?", next = "y_vanndar" },
        { text = "Do you trust the other marshals?", next = "y_others" },
        { text = "Is it right to bring war to this valley?", next = "y_right" },
        { text = "I'm Stormpike born.", next = "BACK", when = { race = "Dwarf" }, reply = "Then ye know the oath, kinsman: the General stands, an' we stand in front o' him. Take yer place beside me." },
        { text = "What do you and the north marshal argue about?", next = "w2_argue" },
        { text = "The north marshal says you're a terrible cook.", next = "q7_cook" },
        { text = "What can you see from the south door?", next = "q7_view" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "The wolves cannae reach Vanndar without goin' through the four o' us. If they want the General, they'll have tae carve through four marshals, an' we're no' easy carvin'." } },
      choices = {
        { text = "What if a bunker falls?", next = "b1_1" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Then I fight in the snow instead. A marshal's oath doesnae need a roof over it." } },
      choices = {
        { text = "Kill every orc who reaches the hall.", next = "BACK", reply = "Aye. Nobody walks out o' this bunker wi'out my say.", fx = { align = { honor = -1 } } },
        { text = "Hold the line and spare the fallen.", next = "BACK", reply = "Ye've a soft heart, soldier, but Vanndar has one too, under the armour.", fx = { align = { honor = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Only when they've got this far, an' I'd sooner they never did. But when he fights, the General's like a landslide wi' a beard." } },
      choices = {
        { text = "Is he a good leader?", next = "b2_1" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "The finest. He's buried more friends than he'll ever say, an' still he's first through the gate." } },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    vanndar = { { id = "tp_yvanndar", text = "Vanndar Stormpike, the General. Hard as granite an' twice as loud." } },
    frostwolf = { { id = "tp_yfrostwolf", text = "The Frostwolves fight like the village is their bairns, which it is. I respect it. I'll still break their charge at this door." } },
    knows = { { id = "tp_knows", text = "The south bunker, the General's hall, an' the oath we four swore over his hammer." } },
    _none = { { id = "tp_none", text = "Ye've lost me there. Ask the north marshal; he thinks he knows everythin'." } },
  },
}

-- Gaelden Hammersmith: Wildhammer supply officer in Dun Baldar's south bunker.
P:NPC {
  key = "bg_gaelden", id = 13216, name = "Gaelden Hammersmith", title = "Stormpike Supply Officer", gender = "male",
  bible = "bibles/alterac_valley.md", role = "vendor", tier = "service",
  communities = { "stormpike" }, temper = { "cheerful", "rough" }, values = { "loyal", "free" },

  impression = {
    first = "His tattoos mark him as Wildhammer, and he laughs at the Bronzebeards' cold as if it were a joke he alone gets.",
    third = "{name} bought supplies from Gaelden Hammersmith in the south bunker.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ho there, friend! The gryphons send their regards, an' so do I, an' the good supplies are on the left." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Well, it's yerself. Ye'll get yer supplies, but no Wildhammer smile today, an' ye know fine why." },
    { id = "g_default", text = "Ho there! Supplies for the Guard, an' a Wildhammer smile for free." },
    { id = "g_back", when = { metBefore = true }, text = "Good tae see ye, friend! The gryphons send their regards." },
    { id = "g_enemy", when = { faction = "Horde" }, text = "Horde, in the bunker? My hammer'll send ye home quick." },
    { id = "yg_0", when = { race = "Dwarf" }, text = "A Bronzebeard or a Wildhammer? Dinnae tell me, I'll guess by how ye drink." },
    { id = "yg_1", when = { class = "HUNTER" }, text = "Is that a beast at yer heel? Grand! I've a gryphon or two that'd love tae meet yer beast." },
  },

  start = "hello",
  nodes = {
    q7_riders = {
      lines = { { id = "q7_riders_l", text = "All three wing commanders, Ichman, Vipore an' Slidore, an' every rider under them. Ichman flies like a Wildhammer, Vipore thinks like a gnome, an' Slidore sits a gryphon like a sack o' ore, an' I'll say that tae his face." } },
      choices = {
        { text = "So you're the one who started that saying.", next = "q7_riders2" },
        { text = "Fair assessments. Something else.", next = "BACK" },
      },
    },
    q7_riders2 = {
      lines = { { id = "q7_riders2_l", text = "Guilty as charged! But I'll tell ye a secret: Slidore's the bravest o' the three, an' he flies in weather that'd ground any rider at Aerie Peak. I just dinnae want it goin' tae his head." } },
      choices = {
        { text = "I won't tell him.", next = "BACK", reply = "Good. A Bronzebeard wi' a big head is a terrible thing tae feed." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_tattoo = {
      lines = { { id = "q7_tattoo_l", text = "Each one's a gryphon I raised from the egg at Aerie Peak, inked the day it first carried a rider. There's eleven on my arms, an' I'll get the twelfth when the hatchling in our aerie here takes her first flight." } },
      choices = {
        { text = "Do the Bronzebeards understand them?", next = "q7_tattoo2" },
        { text = "Eleven gryphons. Impressive. Something else.", next = "BACK" },
      },
    },
    q7_tattoo2 = {
      lines = { { id = "q7_tattoo2_l", text = "They think they're decoration, an' some think they're the mark o' a savage. A Bronzebeard carves his pride on a stone above his door; a Wildhammer carries his on his skin, so it goes wherever the wind takes him." } },
      choices = {
        { text = "Pride you can carry. I like that.", next = "BACK", reply = "Better still, it doesnae need dustin'." },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    w2_feed = {
      lines = {
        { id = "w2_feed_l", text = "Meat for the gryphons, ale for the riders, an' never the other way round. A gryphon on Thunderbrew flies in circles, an' a rider on raw goat flies home sick. I learned that the hard way, the first week up here." },
      },
      choices = {
        { text = "What happened the first week?", next = "w2_feed2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w2_feed2 = {
      lines = {
        { id = "w2_feed2_l", text = "I mixed up the crates. Wing Commander Ichman's bird drank a whole keg an' tried tae land on the General's roof. Vanndar came out shoutin', an' Ichman came down laughin', an' I've labelled every crate twice since." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    y_aerie = {
      lines = {
        { id = "y_y_aerie", text = "I'm from Aerie Peak in the Hinterlands, where the gryphons nest. The Stormpike needed someone who knew how tae keep gryphon riders fed, an' Wing Commander Vipore put my name forward. I've nae forgiven him." },
      },
      choices = {
        { text = "Supplies should go first to those who bled for them.", next = "BACK", reply = "Right ye are, an' that's how I hand them out, Bronzebeard or Wildhammer or otherwise.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Slip a crate aside; the Bronzebeards will never miss it.", next = "BACK", reply = "Ha! They'd miss it, an' they'd blame a Wildhammer, which means me. No' a chance.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Do you miss Aerie Peak?", next = "y_miss" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_miss = {
      lines = {
        { id = "y_y_miss", text = "Every morning. Aerie Peak smells o' pine an' gryphon feathers, an' the sky's so wide ye could fall intae it. Dun Baldar smells o' damp wool an' Thunderbrew, which is nae bad, but it isnae home." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    y_crates = {
      lines = {
        { id = "y_y_crates", text = "Arrows, bandages, bread an' a few things I'd rather nae name. Every crate comes over the passes from Ironforge, an' every crate I count is a soldier who doesnae go without. It's dull, an' it's important." },
        { id = "y_y_crates_v0", when = { faction = "Alliance" }, text = "Arrows, bandages, an' bread, mostly. Every crate I count is an Alliance soldier who doesnae go without. Dull, aye, but it matters." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_rift = {
      lines = {
        { id = "y_y_rift", text = "The Wildhammer an' the Bronzebeards fell out long ago, after the War o' the Three Hammers. Most Wildhammer would sooner eat their beards than serve Ironforge. I came anyway, an' some o' my kin call me a traitor for it." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_feud = {
      lines = {
        { id = "y_y_feud", text = "Some say the old feud between the clans should be buried for good. Others say a dwarf shouldnae forget what was done tae his grandsires. What do ye say, friend?" },
      },
      choices = {
        { text = "Bury the feud. The Horde is the real foe.", next = "BACK", reply = "Aye, that's what I tell my kin. They dinnae listen, but I tell them.", fx = { align = { honor = 1 } } },
        { text = "Old wrongs deserve remembering. Don't forget.", next = "BACK", reply = "Hmph. Maybe. But rememberin' too long's how the Dark Irons got the way they are.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Gaelden Hammersmith, Stormpike supply officer, an' the only Wildhammer fool enough tae count crates for the Bronzebeards. I've what ye need tae stay alive out there." },
      },
      again = {
        { id = "h_again1", text = "Mind the gryphons, friend; they're shriekin' for their supper, so ye'll have tae shout." },
        { id = "h_again2", text = "The supper can wait. What's on yer mind?" },
      },
      choices = {
        { text = "A Wildhammer working with Ironforge?", next = "b1" },
        { text = "What supplies do you keep?", next = "b2" },
        { text = "Where are you from, Gaelden?", next = "y_aerie" },
        { text = "What's in all these crates?", next = "y_crates" },
        { text = "Is it true the Wildhammer won't serve Ironforge?", next = "y_rift" },
        { text = "Should the clans forget their old feud?", next = "y_feud" },
        { text = "I'm a dwarf of Ironforge.", next = "BACK", when = { race = "Dwarf" }, reply = "Ach, a Bronzebeard. Well, I'll forgive ye, seein' as ye came all this way." },
        { text = "How do you keep gryphon riders fed?", next = "w2_feed" },
        { text = "Which gryphon riders do you supply?", next = "q7_riders" },
        { text = "Those tattoos on your arms must each mean something.", next = "q7_tattoo" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "Aye, strange as that sounds tae ye. The clans have their quarrels, but a Frostwolf axe doesnae care whose beard it cuts." } },
      choices = {
        { text = "Do the Stormpike treat you well?", next = "b1_1" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Well enough, though they still call me a savage when they're drunk. I call them stiff-necked, an' we all go back tae fightin'." } },
      choices = {
        { text = "Clan feuds don't matter. Dwarves stand together.", next = "BACK", reply = "Right ye are, an' that's the truth o' it.", fx = { align = { order = -1 } } },
        { text = "Your clan should keep its own ways.", next = "BACK", reply = "Ha! Spoken like a Wildhammer at heart.", fx = { align = { order = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Bandages, food, arrows, an' whatever else the soldiers forget tae bring. They always forget somethin'." } },
      choices = {
        { text = "What do they forget most?", next = "b2_1" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "Their wits, mostly. I cannae sell those, more's the pity." } },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },

  topics = {
    aerie_peak = { { id = "tp_yaerie_peak", text = "Aerie Peak, home o' the Wildhammer an' the finest gryphons in the world." } },
    wildhammer = { { id = "tp_ywildhammer", text = "Wildhammer dwarves live in the open sky, nae under a mountain. Ye can tell us by our tattoos." } },
    knows = { { id = "tp_knows", text = "Supplies, gryphons, an' the old quarrels o' the dwarven clans." } },
    _none = { { id = "tp_none", text = "Nae idea! Ask a Bronzebeard; they're forever tellin' us they know everythin'." } },
  },
}

-- Jonivera Farmountain: Stormpike general goods vendor in Dun Baldar.
P:NPC {
  key = "bg_jonivera", id = 5134, name = "Jonivera Farmountain", title = "General Goods", gender = "female",
  bible = "bibles/alterac_valley.md", role = "vendor", tier = "service",
  communities = { "stormpike" }, temper = { "practical", "friendly" }, values = { "thrifty", "loyal" },

  impression = {
    first = "She keeps the Guard in rope, thread, and all the small things a soldier forgets.",
    third = "{name} traded with Jonivera Farmountain in Dun Baldar.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Here for the usual? I've rope an' thread an' all the wee things ye forgot last time, I'll wager." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. I'll sell ye yer rope an' thread, but I'll no' pretend I'm glad tae see ye at my stall." },
    { id = "g_default", text = "Welcome tae my stall, friend. What can I get ye?" },
    { id = "g_back", when = { metBefore = true }, text = "Back again! I've restocked since ye left." },
    { id = "g_enemy", when = { faction = "Horde" }, text = "A Frostwolf at my stall? I'll no' sell tae the Horde, so move along." },
    { id = "yg_0", when = { race = "Dwarf" }, text = "A Stormpike face, or an Ironforge one? Either way ye're welcome at my stall." },
    { id = "yg_1", when = { race = "Human" }, text = "A human o' the Alliance! I've a stock o' packs that'd suit ye." },
  },

  start = "hello",
  nodes = {
    q7_keep = {
      lines = { { id = "q7_keep_l", text = "Letters, mostly, an' rings an' wee carved things for their bairns, tae hold till they come back. I've a shelf behind the stall for it, an' I dust it every mornin' whether I want tae or no'." } },
      choices = {
        { text = "And when they don't come back?", next = "q7_keep2" },
        { text = "I'll leave you to it. Something else.", next = "BACK" },
      },
    },
    q7_keep2 = {
      lines = { { id = "q7_keep2_l", text = "Then I wait a month, an' I send it down tae Ironforge wi' the next caravan, wi' a note in my own hand. I've written forty-one o' those notes, an' I keep a copy o' every one, for somebody ought tae remember." } },
      choices = {
        { text = "That's a heavy kindness.", next = "BACK", reply = "Aye, it is. Somebody has tae carry it, so it might as well be the shopkeeper." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_wolfgoods = {
      lines = { { id = "q7_wolfgoods_l", text = "They must, though I've never met one. I once mended a Frostwolf pack a soldier brought back from the field, an' the stitching on it was finer than mine, doubled sinew an' not a single loose loop." } },
      choices = {
        { text = "You sound like you admire it.", next = "q7_wolfgoods2" },
        { text = "Fine stitching. Something else.", next = "BACK" },
      },
    },
    q7_wolfgoods2 = {
      lines = { { id = "q7_wolfgoods2_l", text = "Admire it? I copied it, an' now every pack I sell is stitched the orc way. Dinnae tell Svalbrad, for he'd tell the whole bunker an' I'd never hear the end o' it." } },
      choices = {
        { text = "Good work is good work, whoever does it.", next = "BACK", reply = "Aye, I tell myself the same when I'm threadin' the needle." },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    w2_odd = {
      lines = {
        { id = "w2_odd_l", text = "A wedding ring, if ye'll believe it. A young rifleman wanted tae marry a lass from the infirmary before the next push, an' he'd nae time tae send tae Ironforge. I sold him a brass curtain ring an' a length o' red thread." },
      },
      choices = {
        { text = "Did they marry?", next = "w2_odd2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w2_odd2 = {
      lines = {
        { id = "w2_odd2_l", text = "Aye, on the bridge, wi' the whole south bunker cheerin'. He came back from the push, too, an' she's wearin' the curtain ring yet. I've had three more ask since. I keep a box o' curtain rings under the counter now." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    y_hist = {
      lines = {
        { id = "y_y_hist", text = "My family keeps a trading post in Ironforge, an' I'm the youngest daughter. Svalbrad's my cousin, an' when the Guard needed traders, we both came. He brought the trade goods; I brought everythin' else." },
      },
      choices = {
        { text = "A soldier's supplies should be sold fairly, war or no war.", next = "BACK", reply = "That's the Farmountain way, friend, an' my cousin Svalbrad'll tell ye the same.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Soldiers can't shop elsewhere, so charge them what you like.", next = "BACK", reply = "An' have the Guard think the Farmountains are thieves? I'd sooner close the stall.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Do you ever go home?", next = "y_home" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_home = {
      lines = {
        { id = "y_y_home", text = "Once a year, if the passes allow. I take a ram down tae Ironforge, buy what I can, an' come back up wi' my packs full an' my purse empty. It's nae much of a holiday, but it's a change o' snow." },
        { id = "y_y_home_v0", when = { race = "Dwarf" }, text = "Once a year, if the passes allow. Ye know how it is, kinsman. The Great Forge is warm, an' I'm always sorry tae leave it." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    y_worry = {
      lines = {
        { id = "y_y_worry", text = "Thread. Soldiers tear their packs every raid, an' the caravans from Ironforge are slow. If the passes close for winter, I'll be sellin' string an' prayers." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    y_secret = {
      lines = {
        { id = "y_y_secret", text = "Svalbrad sweet-talks every soldier who walks past his stall, an' then they come tae me for the actual goods. I let him think he's the charmin' one." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    y_stance = {
      lines = {
        { id = "y_y_stance", text = "Some soldiers cannae pay, after a long raid. Should I give them credit, or turn them away?" },
      },
      choices = {
        { text = "Give them credit. They fight for us all.", next = "BACK", reply = "Aye, that's what my mother would say. I'll keep a tally.", fx = { align = { honor = 1 } } },
        { text = "Turn them away. A trader must eat too.", next = "BACK", reply = "Hard, but true. The Guard pays its own soldiers, after all.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Jonivera Farmountain, an' I sell general goods tae the Guard. It's no' glorious work, but an army marches on what's in its packs." },
      },
      again = {
        { id = "h_again1", text = "Out wi' it, I've a pile o' torn packs waitin' on my needle." },
        { id = "h_again2", text = "There's always one more wee thing, isn't there?" },
      },
      choices = {
        { text = "Who buys from you most?", next = "b1" },
        { text = "Are you kin to Svalbrad?", next = "b2" },
        { text = "How did you end up in Dun Baldar?", next = "y_hist" },
        { text = "What worries you?", next = "y_worry" },
        { text = "Got any gossip?", next = "y_secret" },
        { text = "Should you give soldiers credit?", next = "y_stance" },
        { text = "I'll take some thread.", next = "BACK", when = { profession = "Tailoring" }, reply = "A tailor! Then ye'll know my thread's the finest this side o' the Wetlands." },
        { text = "What's the oddest thing a soldier's asked you for?", next = "w2_odd" },
        { text = "What do soldiers leave with you before a push?", next = "q7_keep" },
        { text = "Do the Frostwolves have traders of their own?", next = "q7_wolfgoods" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "Soldiers on their way out, an' the same ones comin' back wi' torn packs. I sell a lot o' thread." } },
      choices = {
        { text = "Is business good?", next = "b1_1" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Business is steady, which in a war is the best ye can hope for. The day it stops is the day the Guard's lost." } },
      choices = {
        { text = "Charge the Horde double if they come.", next = "BACK", reply = "Ha! If they come tae buy, I'll charge them triple.", fx = { align = { order = -1 } } },
        { text = "Fair prices for every soldier.", next = "BACK", reply = "Aye, that's how my mother ran her stall.", fx = { align = { order = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Aye, we're both Farmountains, an' he sells trade goods across the way. We argue about prices every night." } },
      choices = {
        { text = "Do you ever fight?", next = "b2_1" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "Only when they reach the stalls, an' then I fight like a cornered badger. It hasnae come tae that often." } },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },

  topics = {
    svalbrad = { { id = "tp_ysvalbrad", text = "Svalbrad's my cousin, an' a terrible flirt. An' if he asks, ye never heard it from me." } },
    ironforge = { { id = "tp_yironforge", text = "Ironforge is where the caravans start, an' where I'll retire, if this war ever ends." } },
    knows = { { id = "tp_knows", text = "My stock, my prices, an' the soldiers who owe me." } },
    _none = { { id = "tp_none", text = "Ye've asked the wrong Farmountain. Try Svalbrad; he'll no' know either, but he'll talk about it longer." } },
  },
}

-- Svalbrad Farmountain: Stormpike trade goods vendor in Dun Baldar.
P:NPC {
  key = "bg_svalbrad", id = 5135, name = "Svalbrad Farmountain", title = "Trade Goods", gender = "male",
  bible = "bibles/alterac_valley.md", role = "vendor", tier = "service",
  communities = { "stormpike" }, temper = { "practical", "friendly" }, values = { "thrifty", "loyal" },

  impression = {
    first = "He sells cloth, leather, and the odd bit of something useful.",
    third = "{name} traded with Svalbrad Farmountain in Dun Baldar.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Come in, an' welcome! I've cloth an' leather fresh up from Ironforge, an' ye can have first look." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Och, it's yerself. Take yer cloth an' leather an' be off, an' don't go tellin' Jonivera I was civil." },
    { id = "g_default", text = "Come in, come in! Cloth an' leather an' a fair word, friend. What'll it be?" },
    { id = "g_back", when = { metBefore = true }, text = "There ye are again! I've bolts up from Ironforge ye've no' seen yet." },
    { id = "g_enemy", when = { faction = "Horde" }, text = "A Frostwolf? Nae cloth for ye, nor leather neither. Off wi' ye, back across the field." },
    { id = "yg_0", when = { race = "Dwarf" }, text = "A dwarf! Ironforge or Stormpike, it's all the same tae my prices. Come an' look." },
    { id = "yg_1", when = { race = "Human" }, text = "A human o' the Alliance! I've a stock o' trade goods that'd suit ye." },
  },

  start = "hello",
  nodes = {
    q7_leather = {
      lines = { { id = "q7_leather_l", text = "The hunters bring me ram hides an' wolf pelts from the hills, an' I cure them in the cold shed behind the stall. The Ram Rider Commander takes the best wolf hides for his harnesses, an' I get the offcuts, which is the way o' things." } },
      choices = {
        { text = "Does he pay fair for them?", next = "q7_leather2" },
        { text = "Good to know. Something else.", next = "BACK" },
      },
    },
    q7_leather2 = {
      lines = { { id = "q7_leather2_l", text = "He pays in favours, mostly, which is a riders' currency an' worth about as much as a gryphon feather in a gale. But he once carried my stall back up the hill on his ram after the wolves knocked it flat, so I'll call us even." } },
      choices = {
        { text = "Favours have their place.", next = "BACK", reply = "Aye, but I cannae buy dye wi' them, more's the pity." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_flirt = {
      lines = { { id = "q7_flirt_l", text = "Flirt! I'm bein' friendly, an' a friendly trader sells more cloth. Mind ye, if a soldier's goin' off tae get killed, the least I can do is tell them they've lovely eyes before they go." } },
      choices = {
        { text = "And do I have lovely eyes?", next = "q7_flirt2" },
        { text = "Very noble of you. Something else.", next = "BACK" },
      },
    },
    q7_flirt2 = {
      lines = { { id = "q7_flirt2_l", text = "The loveliest in Dun Baldar, friend, an' I'd say so even if ye werenae buyin'. Now ye see the trouble, for I mean it every time, an' Jonivera never believes a word." } },
      choices = {
        { text = "I'll buy some cloth anyway.", next = "BACK", reply = "See? It works! Dinnae tell my cousin." },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    w2_bargain = {
      lines = {
        { id = "w2_bargain_l", text = "A bolt o' Stormwind silk off a gnome engineer who'd mistaken it for a parachute. He wanted rope instead, an' I gave him three coils. He was gone before I noticed the silk was embroidered wi' Lordaeron's royal crest." },
      },
      choices = {
        { text = "Where did it come from?", next = "w2_bargain2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w2_bargain2 = {
      lines = {
        { id = "w2_bargain2_l", text = "Nae idea, an' I've stopped askin'. It's under my bunk, wrapped in oilcloth. When the war's done I'll take it tae Ironforge an' find out who it belonged tae. Jonivera says I'll sell it. Jonivera's usually right." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    y_hist = {
      lines = {
        { id = "y_y_hist", text = "My cousin Jonivera an' I came up together. Our family's traded in Ironforge for generations, an' when the Guard called for merchants, we drew lots. I lost, so here I am." },
      },
      choices = {
        { text = "Good cloth and leather deserve an honest weight and price.", next = "BACK", reply = "An' I weigh mine on Jonivera's scales, which are honest tae the ounce.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Sell the moth-eaten bolts to the green recruits.", next = "BACK", reply = "An' then they freeze in the pass wi' holes in their cloaks. No' on my conscience.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Do you ever go home?", next = "y_home" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_home = {
      lines = {
        { id = "y_y_home", text = "Once a year, if the snow lets me. I go down tae Ironforge wi' a ram an' a list as long as my beard, an' I come back wi' half the list an' nae money at all. Jonivera calls it my holiday. It's nae holiday." },
        { id = "y_y_home_v0", when = { race = "Dwarf" }, text = "Once a year, kinsman, if the passes are clear. Ye'll know the Great Forge on a feast day. I stand in front o' it for an hour every visit, just tae get warm." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    y_worry = {
      lines = {
        { id = "y_y_worry", text = "Dye. The good dyes come from Stormwind, an' the caravans take weeks. My cloth's come out grey all winter, an' the soldiers say they look like ghosts." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    y_secret = {
      lines = {
        { id = "y_y_secret", text = "Jonivera thinks I'm the charmin' one an' she's the practical one. The truth is, she's both, an' I'm only loud." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_stance = {
      lines = {
        { id = "y_y_stance", text = "A Frostwolf trader once offered tae swap leather for cloth, under a white flag. Should I have taken the deal?" },
      },
      choices = {
        { text = "Never deal with the enemy.", next = "BACK", reply = "Aye, that's what I did. Sent him off. Still wonder about that leather, though.", fx = { align = { order = 1 } } },
        { text = "Trade could build trust. Take it.", next = "BACK", reply = "Maybe. If he comes back, I'll think on it.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Svalbrad Farmountain, an' I sell trade goods tae the Guard. It's no' glorious work, but an army marches on what's in its packs." },
      },
      again = {
        { id = "h_again1", text = "I cannae hear ye over Jonivera tellin' me my prices are wrong, so speak up." },
        { id = "h_again2", text = "I've a bolt o' linen tae fold, but I can listen while I do." },
      },
      choices = {
        { text = "What do crafters need here?", next = "b1" },
        { text = "Are you kin to Jonivera?", next = "b2" },
        { text = "How did you end up in Dun Baldar?", next = "y_hist" },
        { text = "What worries you?", next = "y_worry" },
        { text = "Got any gossip?", next = "y_secret" },
        { text = "Would you trade with a Frostwolf?", next = "y_stance" },
        { text = "I'll take some cloth.", next = "BACK", when = { profession = "Tailoring" }, reply = "A tailor! Then ye'll forgive the grey. It's all that came up the pass." },
        { text = "What's the best bargain you ever struck?", next = "w2_bargain" },
        { text = "Where does your leather come from, this far up?", next = "q7_leather" },
        { text = "Jonivera says you flirt with every soldier who walks by.", next = "q7_flirt" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "Thread, dyes, an' a bit o' flux for the smiths. Nothin' gets made in this valley without somethin' from my shelf." } },
      choices = {
        { text = "Is business good?", next = "b1_1" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Steady as a ram on a ledge, which is all a trader can ask in a war. When the soldiers stop buyin', that's when ye worry." } },
      choices = {
        { text = "Charge the Horde double if they come.", next = "BACK", reply = "Triple? Quadruple! I'd have their gold an' their wolves both, if they came.", fx = { align = { order = -1 } } },
        { text = "Fair prices for every soldier.", next = "BACK", reply = "Fair prices, aye, an' a fair measure. My granda taught me that wi' a strap.", fx = { align = { order = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Aye, she's Farmountain kin, an' she thinks she's the clever one. She's wrong, but that stays between us, aye?" } },
      choices = {
        { text = "Do you ever fight?", next = "b2_1" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "When the wolves reach the stalls, aye, an' I've a cudgel under the counter for that very day. It's only come out twice." } },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },

  topics = {
    jonivera = { { id = "tp_yjonivera", text = "Jonivera's my cousin, an' she does the real work at our stalls." } },
    stormwind = { { id = "tp_ystormwind", text = "Stormwind's where the good dyes come from, an' it's a long, cold road." } },
    knows = { { id = "tp_knows", text = "Cloth, leather, prices, an' which soldiers have paid me back. That last list's short." } },
    _none = { { id = "tp_none", text = "Nae notion. Ask Jonivera; she remembers everythin', usually tae my cost." } },
  },
}

-- Kurdrum Barleybeard: Stormpike reagents vendor in Dun Baldar.
P:NPC {
  key = "bg_kurdrum", id = 5139, name = "Kurdrum Barleybeard", title = "Reagents & Poison Supplies", gender = "male",
  bible = "bibles/alterac_valley.md", role = "vendor", tier = "service",
  communities = { "stormpike" }, temper = { "practical", "friendly" }, values = { "thrifty", "loyal" },

  impression = {
    first = "He keeps reagents for the mages and poisons for the less polite.",
    third = "{name} traded with Kurdrum Barleybeard in Dun Baldar.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Aye, a familiar face! Reagents for the mages an' somethin' less polite for you, if ye're that sort, eh?" },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Reagents or poison, take what ye came for an' go, an' keep yer hands off the wee black jars." },
    { id = "g_default", text = "Step up, step up! Reagents for the clever an' somethin' sharper for the quiet. What's yer fancy?" },
    { id = "g_back", when = { metBefore = true }, text = "Back, are ye? I've a fresh crate o' powders up from Ironforge, an' only one o' them's exploded." },
    { id = "g_enemy", when = { faction = "Horde" }, text = "A Frostwolf at my stall? I'll sell ye nothin', an' I'll mind my jars till ye're gone." },
    { id = "yg_0", when = { race = "Dwarf" }, text = "A dwarf! Mage or rogue, I've somethin' for ye. Mind the black jars." },
    { id = "yg_1", when = { race = "Human" }, text = "A human o' the Alliance! I've a stock o' reagents that'd suit ye." },
  },

  start = "hello",
  nodes = {
    q7_mages = {
      lines = { { id = "q7_mages_l", text = "Arcane powder by the sackful, an' runes o' teleportation, for a mage who's caught out on the Field o' Strife wants a quick way home. Captain Stonehearth buys a dozen runes a month an' I've never once seen her use one." } },
      choices = {
        { text = "She buys runes she never uses?", next = "q7_mages2" },
        { text = "Mages and their habits. Something else.", next = "BACK" },
      },
    },
    q7_mages2 = {
      lines = { { id = "q7_mages2_l", text = "She says they're for the day the outpost falls, so she can carry the wounded out. I've stopped tellin' her a rune only takes the one who casts it, for she knows fine, an' she buys them anyway." } },
      choices = {
        { text = "Maybe she just needs to feel ready.", next = "BACK", reply = "Just so, an' who am I tae refuse a good customer her comfort?" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_venom = {
      lines = { { id = "q7_venom_l", text = "There's frost spiders in the caves near the north passes, big as a ram's head an' twice as ugly. The hunters bring me their venom sacs in exchange for a few silver, an' I milk them over a fire, carefully." } },
      choices = {
        { text = "How carefully?", next = "q7_venom2" },
        { text = "I'll leave the spiders to you. Something else.", next = "BACK" },
      },
    },
    q7_venom2 = {
      lines = { { id = "q7_venom2_l", text = "Carefully enough that I've still got all ten fingers, though one o' them doesnae bend anymore. The venom's slow in the cold, which is the only reason I lived through my first week in this trade." } },
      choices = {
        { text = "Cold saved your life, then.", next = "BACK", reply = "Aye, an' it's tried tae take it every winter since. We're even." },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    w2_jars = {
      lines = {
        { id = "w2_jars_l", text = "Nothin' ye'd want tae touch, friend. Venom from the valley's spiders, mixed wi' a bit o' Deathweed from Ironforge, an' a few experiments o' my own. The rogues ask for it by colour, an' I never ask what for." },
        { id = "w2_jars_l1", when = { class = "ROGUE" }, text = "Ah, ye know exactly what's in them, don't ye? Venom, Deathweed an' a few experiments o' my own. Yer kind ask for it by colour, an' I never ask what for. That's the arrangement." },
      },
      choices = {
        { text = "What's your own experiment?", next = "w2_jars2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    w2_jars2 = {
      lines = {
        { id = "w2_jars2_l", text = "A poison that freezes the blood. Alterac's cold enough already, I thought, why no' use it? So far it freezes my fingers an' my eyebrows an' no' much else. Give me another winter an' I'll have it." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    y_hist = {
      lines = {
        { id = "y_y_hist", text = "I was an alchemist's apprentice in Ironforge, but I blew up the master's table twice an' he sent me off tae the Guard. Said I'd do less harm sellin' reagents than mixin' them. He wasnae wrong." },
      },
      choices = {
        { text = "Poison should be used on the enemy, and only the enemy.", next = "BACK", reply = "That's the only rule I sell it under, aye, an' I watch who I sell it tae.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "A drop of poison in a rival's ale solves a lot.", next = "BACK", reply = "An' it'd be my poison they traced it back tae. Get away from my stall.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Do you ever go home?", next = "y_home" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    y_home = {
      lines = {
        { id = "y_y_home", text = "Once a year, if I'm no' snowed in. I go down tae Ironforge for fresh herbs an' a scoldin' from my old master, an' I come back up wi' both. The herbs last longer." },
        { id = "y_y_home_v0", when = { race = "Dwarf" }, text = "Once a year, kinsman, an' I'm always sorry tae go back up. Ye know the warmth o' the Great Forge. My reagents like it too; they never freeze in Ironforge." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    y_worry = {
      lines = {
        { id = "y_y_worry", text = "The cold spoils half my reagents before they're sold. Herbs freeze, powders clump, an' I've lost a whole crate o' Swiftthistle tae a single bad night." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    y_secret = {
      lines = {
        { id = "y_y_secret", text = "Some o' the Guard's officers buy poison from me an' pretend they dinnae. I keep their names in a wee book, an' I'll nae show it tae anyone." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_stance = {
      lines = {
        { id = "y_y_stance", text = "The Frostwolves call poison cowardly. Some o' our own officers agree. Should the Guard use it?" },
      },
      choices = {
        { text = "Poison is cowardly. Fight them fairly.", next = "BACK", reply = "Ye sound like the old priests. Well, I'll still sell it, but I'll nae boast of it.", fx = { align = { honor = 1 } } },
        { text = "War isn't fair. Use whatever wins.", next = "BACK", reply = "True enough. The wolves would do the same.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Kurdrum Barleybeard, an' I sell reagents tae the Guard. It's no' glorious work, but an army marches on what's in its packs." },
      },
      again = {
        { id = "h_again1", text = "Careful wi' yer elbows; that shelf's mostly powders, an' some o' them are cranky." },
        { id = "h_again2", text = "Lean in, then, an' keep yer voice down near the black jars." },
      },
      choices = {
        { text = "Who buys your poisons?", next = "b1" },
        { text = "Isn't poison dishonorable?", next = "b2" },
        { text = "How did you end up in Dun Baldar?", next = "y_hist" },
        { text = "What worries you?", next = "y_worry" },
        { text = "Got any gossip?", next = "y_secret" },
        { text = "Should the Guard use poison?", next = "y_stance" },
        { text = "I could use some reagents.", next = "BACK", when = { class = "MAGE" }, reply = "A mage! Then ye'll want the powders, an' plenty o' them, by the look o' ye." },
        { text = "What's in the wee black jars?", next = "w2_jars" },
        { text = "What do the Guard's mages buy from you?", next = "q7_mages" },
        { text = "Where do you get spider venom in the snow?", next = "q7_venom" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "Rogues, mostly, though I'll no' name names. The orcs bleed like anyone else, so the Guard doesnae complain." } },
      choices = {
        { text = "Is business good?", next = "b1_1" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Brisk, which is a worry. When the rogues buy more poison than the mages buy reagents, ye can be sure a big push is comin'." } },
      choices = {
        { text = "Charge the Horde double if they come.", next = "BACK", reply = "Triple, an' I'd sell them the stuff that freezes their fingers. Ha!", fx = { align = { order = -1 } } },
        { text = "Fair prices for every soldier.", next = "BACK", reply = "Fair, aye. A soldier in debt tae his alchemist doesnae sleep well, an' I want him sleepin'.", fx = { align = { order = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Some say so. I say a Frostwolf axe is no' particularly honorable either." } },
      choices = {
        { text = "Do you ever fight?", next = "b2_1" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "When the wolves come for the stalls, I throw whatever's nearest. Last time it was a jar o' Swiftthistle powder, an' the orc sneezed for an hour." } },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
  },

  topics = {
    alchemy = { { id = "tp_yalchemy", text = "Alchemy's dangerous work, an' I've the singed eyebrows tae prove it." } },
    reagents = { { id = "tp_yreagents", text = "Reagents for mages, priests an' rogues, an' everythin' in between." } },
    knows = { { id = "tp_knows", text = "Reagents, poisons, an' the officers who buy both an' pretend they buy neither." } },
    _none = { { id = "tp_none", text = "That's nae in my wee book, friend, an' my wee book has a great deal in it." } },
  },
}

-- Lana Thunderbrew: Stormpike smithing supplies vendor in Dun Baldar.
P:NPC {
  key = "bg_lana_thunderbrew", id = 4257, name = "Lana Thunderbrew", title = "Blacksmithing Supplies", gender = "female",
  bible = "bibles/alterac_valley.md", role = "vendor", tier = "service",
  communities = { "stormpike" }, temper = { "practical", "friendly" }, values = { "thrifty", "loyal" },

  impression = {
    first = "She sells the flux, coal and hammers that keep the Guard's forges burning.",
    third = "{name} traded with Lana Thunderbrew in Dun Baldar.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back again! The forges are hot an' the coal's dry, an' every sack o' flux I've got is the good stuff." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. The coal's the coal an' the price is the price, so buy what ye need an' let me get back tae work." },
    { id = "g_default", text = "Coal, flux an' hammers, friend! What does yer forge need?" },
    { id = "g_back", when = { metBefore = true }, text = "Quick, while it lasts! I've coal that's dry for once, so buy it before the snow gets in." },
    { id = "g_enemy", when = { faction = "Horde" }, text = "A Frostwolf? Ye'll get nae coal from me, an' I've a hammer if ye argue." },
    { id = "yg_0", when = { race = "Dwarf" }, text = "A dwarf! Ye'll know good coal when ye see it, an' this isnae it, but it's the best in the valley." },
    { id = "yg_1", when = { race = "Human" }, text = "A human o' the Alliance! I've a stock o' coal that'd suit ye." },
  },

  start = "hello",
  nodes = {
    q7_murgot = {
      lines = { { id = "q7_murgot_l", text = "Grumpy as a bear in a snowdrift an' twice as hairy, but he's the finest smith in the Guard. He takes the armor scraps the soldiers bring in an' hammers out plate that's turned more Frostwolf axes than I can count." } },
      choices = {
        { text = "Does he teach you?", next = "q7_murgot2" },
        { text = "Grumpy but good. Something else.", next = "BACK" },
      },
    },
    q7_murgot2 = {
      lines = { { id = "q7_murgot2_l", text = "He doesnae teach; he grunts, an' I watch. When I do somethin' right he says nothin', an' when I do it wrong he says nothin' louder, an' somehow I've learned more from that than from any master in Ironforge." } },
      choices = {
        { text = "That's the way of the forge.", next = "BACK", reply = "Aye, the forge an' every grumpy dwarf who's ever worked one." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_regzar = {
      lines = { { id = "q7_regzar_l", text = "Only on dead orcs, which is no way tae admire a craftsman. Their smith's called Regzar, I'm told, an' he works Stormpike iron intae plate wi' rivets so neat ye'd think a gnome set them." } },
      choices = {
        { text = "Our own iron, used against us.", next = "q7_regzar2" },
        { text = "Neat rivets. Something else.", next = "BACK" },
      },
    },
    q7_regzar2 = {
      lines = { { id = "q7_regzar2_l", text = "Aye, the crates they steal from Irondeep end up on their backs. Murgot spits every time he finds a Stormpike mark under orc leather, but I just study the joins, for I'll make a better one by spring." } },
      choices = {
        { text = "Then beat him at his own trade.", next = "BACK", reply = "Aye, that's my plan, an' I'll put the Thunderbrew mark on it when I do." },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    w2_forge = {
      lines = {
        { id = "w2_forge_l", text = "Every night, after the stall's shut. Murgot lets me use the small anvil, an' I make nails an' horseshoes an' the odd buckle. Brogus says I'll never be a real smith. Brogus has never lifted anythin' heavier than a tankard." },
      },
      choices = {
        { text = "What would you make, given time?", next = "w2_forge2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w2_forge2 = {
      lines = {
        { id = "w2_forge2_l", text = "A hammer, a proper one, wi' the Thunderbrew mark on the head. The family's made ale for three hundred years an' never once a hammer. I'd like tae be the first, an' I'd like Brogus tae have tae watch me do it." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_hist = {
      lines = {
        { id = "y_y_hist", text = "Brogus an' I are both Thunderbrews, but I never took tae brewin'. I took tae the forge instead, an' the family's still nae forgiven me. When Murgot came north tae smith for the Guard, I came wi' him tae keep his coal stocked." },
      },
      choices = {
        { text = "Honest coal and honest flux make blades that don't break.", next = "BACK", reply = "Ye've said it, an' a blade that breaks in the valley gets a dwarf killed. I'll sell nothin' less.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Mix slag in with the coal; it all burns the same.", next = "BACK", reply = "Burns the same? Never, an' every smith in the Guard would know it by the first heat.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Do you ever go home?", next = "y_home" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_home = {
      lines = {
        { id = "y_y_home", text = "Once a year, when the passes are clear. I go down tae Ironforge for coal an' come back wi' a ram half dead from the weight o' it. Brogus comes too, for the ale, an' he carries nothin'." },
        { id = "y_y_home_v0", when = { race = "Dwarf" }, text = "Once a year, kinsman. Ye'll know the heat o' the Great Forge. I stand by the big bellows an' remember what real coal smells like." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    y_worry = {
      lines = {
        { id = "y_y_worry", text = "Coal. Ye cannae smith without it, an' Alterac's coal is poor stuff. I've begged Ironforge for better, but they say the Dark Irons have the best seams, an' nobody's sellin' it." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_secret = {
      lines = {
        { id = "y_y_secret", text = "Brogus sneaks me a mug o' his good ale every night, the full-strength stuff he waters down for everyone else. I'll nae say which barrel." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_stance = {
      lines = {
        { id = "y_y_stance", text = "Murgot wants tae melt down old Frostwolf axes for their steel. Some say that's disrespectful tae the dead. What do ye think?" },
      },
      choices = {
        { text = "Melt them. Steel is steel, and we need it.", next = "BACK", reply = "Aye, that's what I said. Murgot'll be pleased.", fx = { align = { light = 1 } } },
        { text = "Leave them. Honour the fallen, even foes.", next = "BACK", reply = "Hm. That's kinder than I'd have thought. I'll mention it tae Murgot.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Lana Thunderbrew, an' I sell smithing supplies tae the Guard. It's no' glorious work, but an army marches on what's in its packs." },
      },
      again = {
        { id = "h_again1", text = "The coal sacks don't stack themselves, an' Murgot's waitin', so make it quick." },
        { id = "h_again2", text = "I'm stackin' flux, but my ears are free." },
      },
      choices = {
        { text = "Do you work the forge yourself?", next = "b1" },
        { text = "Are you kin to Brogus?", next = "b2" },
        { text = "How did you end up in Dun Baldar?", next = "y_hist" },
        { text = "What worries you?", next = "y_worry" },
        { text = "Got any gossip?", next = "y_secret" },
        { text = "Should Murgot melt Frostwolf axes?", next = "y_stance" },
        { text = "I'm a smith too.", next = "BACK", when = { profession = "Blacksmithing" }, reply = "A smith! Then ye'll know the coal here's rubbish. Buy it anyway, it's all we've got." },
        { text = "Do you ever work the forge yourself?", next = "w2_forge" },
        { text = "What's Murgot Deepforge like to work for?", next = "q7_murgot" },
        { text = "Have you seen the Horde's smithing up close?", next = "q7_regzar" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "When I've time, aye. Murgot does the real work, but I keep him in coal an' he keeps me in good company." } },
      choices = {
        { text = "Is business good?", next = "b1_1" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Steady, an' the forges are hungry. When the smiths stop buyin' coal, the Guard's either won or lost, an' I'd like tae know which." } },
      choices = {
        { text = "Charge the Horde double if they come.", next = "BACK", reply = "Triple, an' they'd pay it for good coal. The orcs' forges are as hungry as ours.", fx = { align = { order = -1 } } },
        { text = "Fair prices for every soldier.", next = "BACK", reply = "Fair, aye. Every soldier's blade comes off a forge I fed. I'll no' cheat my own.", fx = { align = { order = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "The Thunderbrews are a big clan, an' Brogus got the brewin' talent. I got the temper an' a hammer." } },
      choices = {
        { text = "Do you ever fight?", next = "b2_1" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "When the wolves reach the stalls, I've a hammer under the counter, an' unlike Brogus, I know how tae swing it." } },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },

  topics = {
    murgot = { { id = "tp_ymurgot", text = "Murgot Deepforge is the Guard's smith. Grumpy, skilled, an' always short o' coal." } },
    brogus = { { id = "tp_ybrogus", text = "Brogus is my uncle, an' he still thinks I should be brewin'." } },
    knows = { { id = "tp_knows", text = "Coal, flux, hammers, an' how much Brogus owes me for his last keg." } },
    _none = { { id = "tp_none", text = "I'd nae know. Ask Brogus, he'll tell ye it's a secret o' the brewers, which means he doesnae know either." } },
  },
}

-- Lieutenant Greywand: gnome lieutenant of the Stormpike Guard near Stonehearth Outpost.
P:NPC {
  key = "bg_greywand", id = 13298, name = "Lieutenant Greywand", gender = "male",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "service",
  communities = { "stormpike" }, temper = { "dutiful", "steady" }, values = { "loyal", "brave" },

  impression = {
    first = "A gnome lieutenant who holds the outpost with crackling spells and nervous jokes.",
    third = "{name} spoke with Lieutenant Greywand near Stonehearth Outpost.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, you! Stonehearth's still standing, at roughly ninety percent, and I like those odds better with you here." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh. It's you. The outpost holds, no thanks to you, so please keep your distance from my spell circle." },
    { id = "g_default", text = "Soldier. Stonehearth Outpost holds, and I mean to see it stays so." },
    { id = "g_back", when = { metBefore = true }, text = "Reporting for duty? Good, we could use the help." },
    { id = "g_enemy", when = { faction = "Horde" }, text = "Horde. You're a long way from Frostwolf Keep, and you won't get any closer." },
    { id = "yg_0", when = { race = "Gnome" }, text = "A fellow gnome! It's good to see someone at eye level for once." },
    { id = "yg_1", when = { race = "Dwarf" }, text = "A dwarf of the Guard. Good, Stonehearth Outpost could always use another stout pair of shoulders." },
  },

  start = "hello",
  nodes = {
    q7_circle = {
      lines = { { id = "q7_circle_l", text = "It's a ward, adapted from a Gnomeregan perimeter alarm I helped design before the city fell! Anything heavier than a rabbit that crosses the line sets off a chime in my head, which is wonderful until the snow shifts and it chimes all night." } },
      choices = {
        { text = "Has it ever caught a Frostwolf?", next = "q7_circle2" },
        { text = "Sounds exhausting. Something else.", next = "BACK" },
      },
    },
    q7_circle2 = {
      lines = { { id = "q7_circle2_l", text = "Three scouts, two wolf riders and one very confused ram, which by my figures is a success rate of about eighty-three percent. The ram has since been adopted by the outpost and eats my chalk." } },
      choices = {
        { text = "Eighty-three percent is better than most.", next = "BACK", reply = "Finally! Nobody else here appreciates the decimal places." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_balinda = {
      lines = { { id = "q7_balinda_l", text = "Balinda's the finest frost mage I've ever seen, and the Frostwolves want her dead more than almost anyone in the Guard. She calls me her little spark, which I've decided to take as a compliment, since the alternative is arguing with her." } },
      choices = {
        { text = "Does she approve of your lightning?", next = "q7_balinda2" },
        { text = "Wise choice. Something else.", next = "BACK" },
      },
    },
    q7_balinda2 = {
      lines = { { id = "q7_balinda2_l", text = "She says it's loud and showy, and then she asks me to aim it at whatever she's just frozen, because a frozen orc conducts beautifully. We've a combination worked out that I'd publish, if anyone still printed journals in Tinker Town." } },
      choices = {
        { text = "Frost and lightning. I'd like to see that.", next = "BACK", reply = "Stand well back when you do, and keep your feet off the ice." },
        { text = "Write it down anyway. Every mage should learn it.", next = "BACK", when = { class = "MAGE" }, reply = "A colleague! I'll have a copy ready, with diagrams. Several diagrams." },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    w2_spell = {
      lines = {
        { id = "w2_spell_l", text = "Chain lightning, every time. It jumps from one wolf rider to the next, and the Frostwolves bunch up when they charge, which is a terrible habit for them and a lovely one for me. I've calculated the ideal spacing." },
        { id = "w2_spell_l1", when = { class = "MAGE" }, text = "Not frost, as a fellow mage might expect! The orcs here are half made of snow. I use lightning, which jumps from one wolf rider to the next. I've calculated the ideal spacing, and the Frostwolves keep obliging me." },
      },
      choices = {
        { text = "And when they spread out?", next = "w2_spell2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    w2_spell2 = {
      lines = {
        { id = "w2_spell2_l", text = "Then I panic slightly and use fire. It isn't elegant, but the snow melts, the wolves slip, and the dwarves laugh so hard they forget to be frightened. Morale is a variable too, you know." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    y_hist = {
      lines = {
        { id = "y_y_hist", text = "I'm from Gnomeregan, originally. When the city fell, I joined the Ironforge regulars because I had nowhere else to put my anger. Vanndar took me on for Alterac because I can read a map faster than any dwarf in the Guard." },
      },
      choices = {
        { text = "An officer should keep every promise made to the troops.", next = "BACK", reply = "I try, I really do, though I promised them warm boots and that's gone rather poorly.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Promise the troops anything; most won't live to collect.", next = "BACK", reply = "What a horrible thing to say, and I'll thank you not to say it near my soldiers.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Do you regret it?", next = "y_regret" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    y_regret = {
      lines = {
        { id = "y_y_regret", text = "Some nights, when the wind howls through the bunker and I can't feel my feet. But then I see the dwarves standing beside me, and I remember that soldiers don't choose their wars, only their friends." },
        { id = "y_y_regret_v0", when = { faction = "Alliance" }, text = "Some nights, when the wind howls and I can't feel my feet. But I'm Alliance, and we hold together. That's worth a little cold." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    y_post = {
      lines = {
        { id = "y_y_post", text = "Stonehearth Outpost guards the road between Dun Baldar and the middle of the valley. If it falls, the Frostwolves can bring their dead back on our doorstep, and the whole valley tips their way." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    y_worry = {
      lines = {
        { id = "y_y_worry", text = "Supplies, mostly. Every cart of food and every bundle of arrows comes up from Ironforge over the passes, and when the snow comes, the carts stop. We've gone hungry before, and I'd rather not do it again with the wolves at the gate." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_terms = {
      lines = {
        { id = "y_y_terms", text = "I've heard the shamans of the Frostwolves speak of peace, once, under a flag of truce. Vanndar wouldn't hear of it. What would you do, soldier, if you had the choice?" },
      },
      choices = {
        { text = "Hold the line. The Horde would never honour terms.", next = "BACK", reply = "Maybe you're right. Hold it is, then, and I'll stop wondering.", fx = { align = { order = 1 } } },
        { text = "Seek terms. Enough soldiers have died in this snow.", next = "BACK", reply = "I'd like to believe that would work. Keep that thought; we may need it someday.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Lieutenant Greywand, Stormpike Guard. I keep watch around Stonehearth Outpost, and while I stand, the Guard's soldiers keep coming back to hold it." },
      },
      again = {
        { id = "h_again1", text = "My spell circle needs redrawing every time the snow drifts over it, so ask quickly." },
        { id = "h_again2", text = "Oh, more? Wonderful, my spell circle can recalibrate itself for a minute." },
      },
      choices = {
        { text = "Isn't a gnome small for a lieutenant?", next = "b1" },
        { text = "What should I watch for near your post?", next = "b2" },
        { text = "How did you end up in the Stormpike Guard?", next = "y_hist" },
        { text = "Why does Stonehearth Outpost matter?", next = "y_post" },
        { text = "What worries you most?", next = "y_worry" },
        { text = "Should we fight on, or seek terms?", next = "y_terms" },
        { text = "Someone of your kind, in a dwarf army?", next = "BACK", when = { race = "Gnome" }, reply = "A gnome lieutenant surprises folk. It surprised me, too, but the Stormpike value a quick head, and I have one." },
        { text = "What spell do you trust most out here?", next = "w2_spell" },
        { text = "What does your spell circle actually do?", next = "q7_circle" },
        { text = "Captain Stonehearth must be quite a mage to serve under.", next = "q7_balinda" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "Small targets are hard to hit, and I hit back with lightning. The Frostwolves have stopped laughing." } },
      choices = {
        { text = "Do you like serving here?", next = "b1_1" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "It is cold and dangerous, and I would not trade the company for anything. The Guard looks after its own." } },
      choices = {
        { text = "Take no prisoners out there.", next = "BACK", reply = "That's harsh, but this is a harsh place.", fx = { align = { honor = -1 } } },
        { text = "Spare those who surrender.", next = "BACK", reply = "Good. That is how the Alliance should fight.", fx = { align = { honor = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Wolf riders from the south, and anyone who tries to slip past the bunkers to the graveyard. They always try." } },
      choices = {
        { text = "How do I stop them?", next = "b2_1" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "Stay close to the bunker, hit hard, and call for help before you need it. Pride gets soldiers killed here." } },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
  },

  topics = {
    stonehearth_outpost = { { id = "tp_ystonehearth_outpost", text = "Stonehearth Outpost. Not much to look at, but it's ours, and we mean to keep it." } },
    vanndar = { { id = "tp_yvanndar", text = "General Vanndar keeps the Guard together with his voice alone. I've never met a louder commander, nor a braver one." } },
    knows = { { id = "tp_knows", text = "Stonehearth Outpost, the patrols, and the Frostwolf raiders who test them." } },
    _none = { { id = "tp_none", text = "That's outside my calculations, I'm afraid. Ask a dwarf; they're confident about everything." } },
  },
}

-- Lieutenant Largent: human lieutenant of the Stormpike Guard near Stonehearth Outpost.
P:NPC {
  key = "bg_largent", id = 13296, name = "Lieutenant Largent", gender = "male",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "service",
  communities = { "stormpike" }, temper = { "dutiful", "steady" }, values = { "loyal", "brave" },

  impression = {
    first = "A human lieutenant from Stormwind, serving with the Stormpike.",
    third = "{name} spoke with Lieutenant Largent near Stonehearth Outpost.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Glad you're back, soldier. Stonehearth holds, and it holds better when you're on the line with us." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. I'll take your report, but stay out of the way of the soldiers who actually hold this outpost." },
    { id = "g_default", text = "Soldier. The outpost's still ours, and I've no intention of handing it over." },
    { id = "g_back", when = { metBefore = true }, text = "There you are again. Good. I've a gap on the line with your name on it." },
    { id = "g_enemy", when = { faction = "Horde" }, text = "Horde. Frostwolf Keep's behind you, and so is your only safe road." },
    { id = "yg_0", when = { race = "Human" }, text = "A fellow human! The dwarves are fine company, but they never stop talking about beards." },
    { id = "yg_1", when = { race = "Dwarf" }, text = "A dwarf of the Guard. Good. I could use a Stormpike who knows this snow better than I do." },
  },

  start = "hello",
  nodes = {
    q7_alterac = {
      lines = { { id = "q7_alterac_l", text = "I patrolled its roads as a young soldier of Lordaeron, after Perenolde's treachery, when the kingdom was ours to keep in order. The capital was half ruin even then, and now the ogres sit in its halls and the Syndicate rob anyone foolish enough to pass." } },
      choices = {
        { text = "Who are the Syndicate, exactly?", next = "q7_alterac2" },
        { text = "A sad place. Something else.", next = "BACK" },
      },
    },
    q7_alterac2 = {
      lines = { { id = "q7_alterac2_l", text = "The sons and cousins of Alterac's old nobility, turned cutthroats and spies. They believe the land is still theirs by birth, which makes them the third side in this valley's quarrel, and the only one nobody invited." } },
      choices = {
        { text = "Everyone claims these mountains.", next = "BACK", reply = "And the mountains have never once agreed with any of them." },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    q7_dead = {
      lines = { { id = "q7_dead_l", text = "Louis Philips, Karl's brother, and I served under both of them once, near the capital. Karl doesn't speak of him, and when the Forsaken banner goes up over Tower Point he finds a reason to be on the other side of Dun Baldar." } },
      choices = {
        { text = "What would you do if you met him in battle?", next = "q7_dead2" },
        { text = "That's Karl's grief. Something else.", next = "BACK" },
      },
    },
    q7_dead2 = {
      lines = { { id = "q7_dead2_l", text = "I've thought about it more than I should. He was a good officer and a decent man, and now he's something else wearing his face. Tell me honestly, soldier, what you think I ought to do." } },
      choices = {
        { text = "Put him to rest. The man you knew would want that.", next = "BACK", reply = "So they say. I hope my hand believes it when the time comes.", fx = { align = { light = 1 } } },
        { text = "He's an enemy now. Kill him like any other.", next = "BACK", reply = "Cold advice, and probably the kind that keeps a soldier alive.", fx = { align = { light = -1 } } },
        { text = "I can't answer that for you.", next = "BACK" },
      },
    },
    w2_home = {
      lines = {
        { id = "w2_home_l", text = "Lordaeron, you mean, though I've lived in Stormwind since the fall. I miss the orchards outside the capital, and a dry pair of boots. Stormwind's a fine city, but it was never mine. Neither is this, but the cold's honest." },
      },
      choices = {
        { text = "Will you ever go back to Lordaeron?", next = "w2_home2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    w2_home2 = {
      lines = {
        { id = "w2_home2_l", text = "There's nothing to go back to but the Forsaken and the Scourge. My family's farm is somewhere under the Plaguelands now. I'd rather hold Stonehearth for the dwarves than look at what's become of it." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    y_hist = {
      lines = {
        { id = "y_y_hist", text = "Before the Plague took the kingdom from under us, I soldiered for Lordaeron. When the Stormpike asked for men who knew Alterac, I came. These mountains were once ours too, after a fashion." },
      },
      choices = {
        { text = "We're guests in this valley; we should honour the Stormpike's trust.", next = "BACK", reply = "Well said. The dwarves didn't have to let Stormwind men stand beside them, and I don't forget it.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Let the dwarves bleed for their own valley first.", next = "BACK", reply = "Go home to Stormwind and say that in the Pig and Whistle, not here.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Do you regret it?", next = "y_regret" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    y_regret = {
      lines = {
        { id = "y_y_regret", text = "Some nights, when the wind's in the bunker and my feet are numb. Then I look at the dwarves beside me, and I remember Lordaeron fell because people stood alone. I won't make that mistake twice." },
        { id = "y_y_regret_v0", when = { faction = "Alliance" }, text = "Some nights, when the wind's cruel and my feet are numb. But I've seen a kingdom fall for want of allies. Cold feet are a fair price to keep this one standing." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_post = {
      lines = {
        { id = "y_y_post", text = "The outpost covers the road from Dun Baldar to the middle of the valley. Lose it and the Frostwolves raise their dead right at our door, and from there the whole valley slides their way." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    y_worry = {
      lines = {
        { id = "y_y_worry", text = "The passes. Every cart of food and every sheaf of arrows crosses them from Ironforge, and the snow closes them without warning. I've seen soldiers starve once. I won't watch it again, not with the wolves this close." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    y_terms = {
      lines = {
        { id = "y_y_terms", text = "Once, under a flag of truce, a Frostwolf shaman spoke of peace. The General sent him back without an answer. I've wondered since. What would you have done, soldier?" },
      },
      choices = {
        { text = "Hold the line. The Horde would never honour terms.", next = "BACK", reply = "Vanndar's answer too. I hope you're both right. We hold.", fx = { align = { order = 1 } } },
        { text = "Seek terms. Enough soldiers have died in this snow.", next = "BACK", reply = "You'd talk to them? It's a better instinct than most up here. Hold onto it; it may be needed.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Lieutenant Largent, Stormpike Guard. I keep watch around Stonehearth Outpost, and while I stand, the Guard's soldiers keep coming back to hold it." },
      },
      again = {
        { id = "h_again1", text = "The wind's coming round and the line needs checking, so quickly, if you can." },
        { id = "h_again2", text = "Report, soldier. Stonehearth can spare me a moment." },
      },
      choices = {
        { text = "Why is a human serving here?", next = "b1" },
        { text = "What should I watch for near your post?", next = "b2" },
        { text = "How did you end up in the Stormpike Guard?", next = "y_hist" },
        { text = "What happens if Stonehearth Outpost falls?", next = "y_post" },
        { text = "What worries you most?", next = "y_worry" },
        { text = "Should we fight on, or seek terms?", next = "y_terms" },
        { text = "Someone of your kind, in a dwarf army?", next = "BACK", when = { race = "Human" }, reply = "I served Lordaeron once, and I miss her every day. Alterac is the closest I come to home." },
        { text = "What do you miss most about Stormwind?", next = "w2_home" },
        { text = "You said you knew Alterac before this war.", next = "q7_alterac" },
        { text = "There's a dead Lordaeron officer holding Tower Point.", next = "q7_dead" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "I volunteered when Stormwind sent soldiers to help. The dwarves are good company, though their ale takes some getting used to." } },
      choices = {
        { text = "Do you like serving here?", next = "b1_1" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "It's cold and dangerous, and I'd not trade these dwarves for any company in Stormwind. They look after their own, and they've decided I'm one of them." } },
      choices = {
        { text = "Take no prisoners out there.", next = "BACK", reply = "It's a hard line to take. I've seen worse taken in Lordaeron, and I'll not argue.", fx = { align = { honor = -1 } } },
        { text = "Spare those who surrender.", next = "BACK", reply = "Good. That's the Alliance I joined, and the one worth keeping.", fx = { align = { honor = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Wolf riders, coming up from the south, and the clever ones who try to slip round the bunkers toward the graveyard. There's always a clever one." } },
      choices = {
        { text = "How do I stop them?", next = "b2_1" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "Stay near the bunker, strike hard, and shout for help early. I've buried proud soldiers on this road, and I'd sooner not bury you." } },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    stonehearth_outpost = { { id = "tp_ystonehearth_outpost", text = "The outpost. A few stone walls and a fire, but it's held, and it's ours." } },
    vanndar = { { id = "tp_yvanndar", text = "Vanndar holds the Guard together with that voice of his. I've served under quieter commanders and braver ones, but never both at once until now." } },
    knows = { { id = "tp_knows", text = "The outpost, its patrols, and every Frostwolf scout who's ever tried our road." } },
    _none = { { id = "tp_none", text = "I wouldn't know. Ask one of the dwarves; they'll have an opinion, even if they've no answer." } },
  },
}

-- Lieutenant Lonadin: night elf lieutenant of the Stormpike Guard near Icewing Bunker.
P:NPC {
  key = "bg_lonadin", id = 13299, name = "Lieutenant Lonadin", gender = "male",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "service",
  communities = { "stormpike" }, temper = { "dutiful", "steady" }, values = { "loyal", "brave" },

  impression = {
    first = "A night elf lieutenant who patrols between Icewing Bunker and Stonehearth.",
    third = "{name} spoke with Lieutenant Lonadin near Icewing Bunker.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ishnu-alah. You return, and Icewing holds; I am glad to see you on the path again." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Icewing holds without your help, so keep to the path and away from my patrol." },
    { id = "g_default", text = "Soldier. Icewing Bunker holds, and it will go on holding." },
    { id = "g_back", when = { metBefore = true }, text = "You return, and the path is still ours. I am glad of another blade beside me." },
    { id = "g_enemy", when = { faction = "Horde" }, text = "You are Horde, and far from your keep. Turn back before the snow covers your tracks for good." },
    { id = "yg_0", when = { race = "NightElf" }, text = "Ishnu-alah, sister or brother. It is good to hear Darnassian spoken in this cold place." },
    { id = "yg_1", when = { race = "Dwarf" }, text = "A dwarf of the Guard. Good, Icewing Bunker could always use another stout pair of shoulders." },
  },

  start = "hello",
  nodes = {
    q7_elune = {
      lines = { { id = "q7_elune_l", text = "Every clear night, at a frozen pool behind Icewing where the moon lies on the ice like a white blade. The dwarves thought I was ill the first time they found me kneeling there, and one brought me a blanket and a flask." } },
      choices = {
        { text = "Did you explain?", next = "q7_elune2" },
        { text = "A kind gesture. Something else.", next = "BACK" },
      },
    },
    q7_elune2 = {
      lines = { { id = "q7_elune2_l", text = "I tried. Now two of them come with me sometimes, and sit at the edge of the pool in silence, which for a dwarf is the deepest reverence I can imagine. Elune has accepted stranger worshippers, I think." } },
      choices = {
        { text = "May Elune watch over all of you.", next = "BACK", reply = "Elune-adore. She will, I think, even the ones who snore through the prayer." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_ath = {
      lines = { { id = "q7_ath_l", text = "She and I have met, and I keep my distance. She hunts on Fandral Staghelm's command, and the trophies she collects would not have been asked for by the High Priestess, I think." } },
      choices = {
        { text = "You disapprove of Staghelm?", next = "q7_ath2" },
        { text = "I'll keep that in mind. Something else.", next = "BACK" },
      },
    },
    q7_ath2 = {
      lines = { { id = "q7_ath2_l", text = "It is not a soldier's place to judge the Archdruid. But I remember when the Kaldorei fought for the land and not for proof of who came first, and I would rather hold Icewing than count troll mojo." } },
      choices = {
        { text = "That's a fair way to see it.", next = "BACK", reply = "It is the only way I can see it and still sleep. Ishnu-alah." },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    w2_snow = {
      lines = {
        { id = "w2_snow_l", text = "The same way I found it in Ashenvale at night: by the stars, when they show, and by the trees, when they do not. The pines here lean south, away from the wind off the peaks. I have not been lost once." },
      },
      choices = {
        { text = "Do the dwarves ever get lost?", next = "w2_snow2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    w2_snow2 = {
      lines = {
        { id = "w2_snow2_l", text = "Often, and loudly. Last month I found a patrol of four walking in circles around a single boulder. They insisted the boulder had moved. I did not argue. In this valley, I am not certain it had not." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_hist = {
      lines = {
        { id = "y_y_hist", text = "I came from Ashenvale, where the Warsong cut our forests. When word came that the same Horde fought for Alterac, I asked the Sentinels to send me. The Stormpike were surprised to see an elf in their ranks, but they have not complained of my bow." },
      },
      choices = {
        { text = "A patrol is only as good as the truth of its reports.", next = "BACK", reply = "So the Sentinels taught me, long before I ever saw this cold valley.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Report the path clear and get back to the fire.", next = "BACK", reply = "And when the Frostwolves come up that path, whose fault would it be? Not mine.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Do you regret it?", next = "y_regret" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    y_regret = {
      lines = {
        { id = "y_y_regret", text = "Some nights, when the wind is cruel and the cold reaches the bone. Then I look at the dwarves beside me, and I remember that the Kaldorei once fought alone, and nearly lost everything for it." },
        { id = "y_y_regret_v0", when = { faction = "Alliance" }, text = "Some nights, when the cold reaches the bone. But the Alliance stands together, and that is worth a winter of frozen feet." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_post = {
      lines = {
        { id = "y_y_post", text = "Icewing Bunker guards the road between Dun Baldar and the middle of the valley. If it falls, the Frostwolves can bring their dead back on our doorstep, and the whole valley tips their way." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_worry = {
      lines = {
        { id = "y_y_worry", text = "The supply carts. Every arrow and every loaf comes up from Ironforge over the passes, and the snow takes them when it pleases. I have seen soldiers here go hungry, and I will not see it with the Horde so close." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    y_terms = {
      lines = {
        { id = "y_y_terms", text = "Once, a Frostwolf shaman came under a flag of truce and spoke of peace. The General would not hear him. I have thought of that shaman since. What would you have done, in Vanndar's place?" },
      },
      choices = {
        { text = "Hold the line. The Horde would never honour terms.", next = "BACK", reply = "So the General said. Perhaps it is the only answer this valley allows. We hold.", fx = { align = { order = 1 } } },
        { text = "Seek terms. Enough soldiers have died in this snow.", next = "BACK", reply = "You would speak with them? The forest would approve, I think. Keep that thought close; it may yet be needed.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Lieutenant Lonadin, Stormpike Guard. I keep watch around Icewing Bunker, and while I stand, the Guard's soldiers keep coming back to hold it." },
      },
      again = {
        { id = "h_again1", text = "There is more you would know? Quickly, for I must return to my patrol before the light goes." },
        { id = "h_again2", text = "The patrol can wait a few breaths more." },
      },
      choices = {
        { text = "Why is a night elf so far north?", next = "b1" },
        { text = "What should I watch for near your post?", next = "b2" },
        { text = "How did you end up in the Stormpike Guard?", next = "y_hist" },
        { text = "How much does Icewing Bunker matter?", next = "y_post" },
        { text = "What worries you most?", next = "y_worry" },
        { text = "Should we fight on, or seek terms?", next = "y_terms" },
        { text = "Someone of your kind, in a dwarf army?", next = "BACK", when = { race = "NightElf" }, reply = "I am far from the forests of Ashenvale, but the Horde are the same Horde wherever I find them." },
        { text = "How do you find your way in this snow?", next = "w2_snow" },
        { text = "Do you still pray to Elune, this far from home?", next = "q7_elune" },
        { text = "Do you know Athramanis, the bounty hunter in Dun Baldar?", next = "q7_ath" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "The Sentinels lend a few blades to our allies, and I asked to be one of them. The snow reminds me of Winterspring." } },
      choices = {
        { text = "Do you like serving here?", next = "b1_1" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "It is cold, and it is dangerous, and I would not leave these dwarves for anything. They are louder than Sentinels, but no less loyal." } },
      choices = {
        { text = "Take no prisoners out there.", next = "BACK", reply = "A hard answer, but this is a hard land. I will not judge you for it.", fx = { align = { honor = -1 } } },
        { text = "Spare those who surrender.", next = "BACK", reply = "Good. Elune smiles on mercy, even here.", fx = { align = { honor = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Wolf riders from the south, and those who creep past the bunkers toward the graveyard. Watch the treeline. They always come from the trees." } },
      choices = {
        { text = "How do I stop them?", next = "b2_1" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "Stay near the bunker, strike swiftly, and call for aid before you need it. Pride has killed more soldiers here than the Frostwolves have." } },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },

  topics = {
    icewing_bunker = { { id = "tp_yicewing_bunker", text = "Icewing Bunker. Not much to look at, but it's ours, and we mean to keep it." } },
    vanndar = { { id = "tp_yvanndar", text = "General Vanndar holds the Guard together with his voice. I have heard war cries in Ashenvale, but none so loud as his." } },
    knows = { { id = "tp_knows", text = "Icewing Bunker, the patrols, and the Frostwolf raiders who test them." } },
    _none = { { id = "tp_none", text = "That is beyond my knowing. Ask the dwarves; they will answer anyway." } },
  },
}

-- Lieutenant Mancuso: human lieutenant of the Stormpike Guard near Stonehearth Bunker.
P:NPC {
  key = "bg_mancuso", id = 13300, name = "Lieutenant Mancuso", gender = "male",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "service",
  communities = { "stormpike" }, temper = { "dutiful", "steady" }, values = { "loyal", "brave" },

  impression = {
    first = "A human lieutenant who patrols north of Stonehearth Bunker.",
    third = "{name} spoke with Lieutenant Mancuso near Stonehearth Bunker.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Thank the Light you're here! The ground north of the bunker's crawling, and I'd rather have you than not." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Stonehearth Bunker holds, and it doesn't need you, so stay south of my patrol." },
    { id = "g_default", text = "Soldier. Stonehearth Bunker holds, and it will hold while I draw breath." },
    { id = "g_back", when = { metBefore = true }, text = "Good, you're back. The patrol's thinner every day, and I'll take any help that walks up." },
    { id = "g_enemy", when = { faction = "Horde" }, text = "Horde, on my patrol? You've wandered too far north, and you won't get any further." },
    { id = "yg_0", when = { race = "Human" }, text = "Another human! Good. You can help me explain to the dwarves that a beard isn't a measure of courage." },
    { id = "yg_1", when = { race = "Dwarf" }, text = "A dwarf of the Guard. Good, Stonehearth Bunker could always use another stout pair of shoulders." },
  },

  start = "hello",
  nodes = {
    q7_strom = {
      lines = { { id = "q7_strom_l", text = "Bad, mostly. The ogres hold half the city and the Syndicate hold the other half's cellars, and what's left of the garrison fights from the keep. The League of Arathor's calling for men to come home to the highlands, and some days I think about answering." } },
      choices = {
        { text = "Why don't you?", next = "q7_strom2" },
        { text = "Hard news. Something else.", next = "BACK" },
      },
    },
    q7_strom2 = {
      lines = { { id = "q7_strom2_l", text = "A man who breaks one oath to keep another ends up with none, and I swore to the Stormpike. When Vanndar's war is done, I'll go home, and if Stromgarde's still standing, I'll help hold it." } },
      choices = {
        { text = "Stromgarde will still need you then.", next = "BACK", reply = "I hope so. I'd hate to arrive and find nobody left to argue with." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_beard = {
      lines = { { id = "q7_beard_l", text = "They swear they don't, and then they look at my chin and pat me on the shoulder. A rifleman told me last week that a man without a beard has nowhere to keep his courage, and he wasn't joking." } },
      choices = {
        { text = "Have you tried growing one?", next = "q7_beard2" },
        { text = "Dwarves. Something else.", next = "BACK" },
      },
    },
    q7_beard2 = {
      lines = { { id = "q7_beard2_l", text = "For three months, and the result was so thin the dwarves held a vote and asked me to stop. They were very kind about it, which was worse than if they'd laughed." } },
      choices = {
        { text = "My beard would put yours to shame.", next = "BACK", when = { race = "Dwarf" }, reply = "Everyone's would. You lot are born with half a beard already, I'm convinced." },
        { text = "Courage doesn't need a beard.", next = "BACK", reply = "That's what I tell them, and they keep patting my shoulder." },
        { text = "Let's change the subject.", next = "BACK" },
      },
    },
    w2_north = {
      lines = {
        { id = "w2_north_l", text = "The old stone ruins on the ridge. The dwarves say they're from before the Stormpike claim, some lost Alterac outpost. The Frostwolves won't go near them, and when an orc won't go somewhere, I start paying attention." },
      },
      choices = {
        { text = "Have you explored them?", next = "w2_north2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w2_north2 = {
      lines = {
        { id = "w2_north2_l", text = "Once, with two riflemen. We found old armour, rusted through, and a wall with Alterac's crest carved on it. One of the riflemen swore he heard someone breathing. We didn't stay to find out who." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    y_hist = {
      lines = {
        { id = "y_y_hist", text = "Stromgarde born, Stormpike sworn. When Stromgarde's walls started falling to ogres and the Syndicate, I went looking for a war I could actually win. Alterac seemed as good a place as any, and colder." },
      },
      choices = {
        { text = "A good soldier takes a fair share of the cold watches.", next = "BACK", reply = "That's right, and you'd be surprised how many try to dodge the midnight shift.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Bribe someone for the warm shift; everyone does it.", next = "BACK", reply = "Not in my patrol they don't, and I'll know if you try.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Do you regret it?", next = "y_regret" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    y_regret = {
      lines = {
        { id = "y_y_regret", text = "Some nights, when the wind's in my bones and I can't feel my toes. Then I look at the dwarves on the wall, and I remember Lordaeron and Stromgarde both fell alone. We won't." },
        { id = "y_y_regret_v0", when = { faction = "Alliance" }, text = "Some nights, when the cold's in my bones. But the Alliance holds together, and I've seen what happens when it doesn't. That's worth a bit of frostbite." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_post = {
      lines = {
        { id = "y_y_post", text = "Stonehearth Bunker guards the road between Dun Baldar and the middle of the valley. If it falls, the Frostwolves can bring their dead back on our doorstep, and the whole valley tips their way." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    y_worry = {
      lines = {
        { id = "y_y_worry", text = "The supply road. Food and arrows come over the passes from Ironforge, and the snow decides when. We've gone without before, and I'd rather not do it with the wolves at the bunker." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    y_terms = {
      lines = {
        { id = "y_y_terms", text = "A Frostwolf shaman once came under a white flag and spoke of peace. The General sent him away. I wonder about it sometimes. What would you have done, soldier?" },
      },
      choices = {
        { text = "Hold the line. The Horde would never honour terms.", next = "BACK", reply = "That's Vanndar's way, and maybe the only way up here. We hold.", fx = { align = { order = 1 } } },
        { text = "Seek terms. Enough soldiers have died in this snow.", next = "BACK", reply = "Talk to them? That's a kinder thought than this valley deserves. Keep it; someone should.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Lieutenant Mancuso, Stormpike Guard. I keep watch around Stonehearth Bunker, and while I stand, the Guard's soldiers keep coming back to hold it." },
      },
      again = {
        { id = "h_again1", text = "I've a patrol north of the bunker, and the snow won't wait. What is it?" },
        { id = "h_again2", text = "Right, but quickly; the ground north of the bunker won't watch itself." },
      },
      choices = {
        { text = "Where are you from?", next = "b1" },
        { text = "What should I watch for near your post?", next = "b2" },
        { text = "How did you end up in the Stormpike Guard?", next = "y_hist" },
        { text = "What does Stonehearth Bunker guard?", next = "y_post" },
        { text = "What worries you most?", next = "y_worry" },
        { text = "Should we fight on, or seek terms?", next = "y_terms" },
        { text = "Someone of your kind, in a dwarf army?", next = "BACK", when = { race = "Human" }, reply = "Stromgarde gave me my sword, and the Stormpike gave me a reason to keep using it." },
        { text = "What's north of the bunker that worries you?", next = "w2_north" },
        { text = "What news from Stromgarde, these days?", next = "q7_strom" },
        { text = "So, do the dwarves really measure courage by beards?", next = "q7_beard" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "Stromgarde, in the Arathi Highlands. I came north looking for a war I could actually win, and I'm still looking." } },
      choices = {
        { text = "Do you like serving here?", next = "b1_1" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "It's cold and dangerous, and I wouldn't trade these dwarves for any company in the south. They've adopted me, and you don't leave family." } },
      choices = {
        { text = "Take no prisoners out there.", next = "BACK", reply = "Harsh words, soldier. I've seen harsher deeds from the ogres in Stromgarde.", fx = { align = { honor = -1 } } },
        { text = "Spare those who surrender.", next = "BACK", reply = "Good. That's how we fought for Stromgarde, and it's how we'll fight here.", fx = { align = { honor = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Wolf riders up from the south, and the sneaks who try to get round the bunker to the graveyard. Watch for them; they never stop trying." } },
      choices = {
        { text = "How do I stop them?", next = "b2_1" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "Stay near the bunker, hit hard and call for help early. I've seen too many proud soldiers die alone up here." } },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    stonehearth_bunker = { { id = "tp_ystonehearth_bunker", text = "Stonehearth Bunker. Not much to look at, but it's ours, and we mean to keep it." } },
    vanndar = { { id = "tp_yvanndar", text = "Vanndar keeps the Guard together by sheer volume, I swear. Bravest commander I've known, and the loudest." } },
    knows = { { id = "tp_knows", text = "Stonehearth Bunker, the patrols, and the Frostwolf raiders who test them." } },
    _none = { { id = "tp_none", text = "No idea, soldier. I know the patrol, the bunker and the ridge, and that's about the extent of it." } },
  },
}

-- Stormpike Commando: a new Stormpike commando, one of the Guard's raiders.
P:NPC {
  key = "bg_commando_stormpike", id = 13524, name = "Stormpike Commando", gender = "male",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "service",
  communities = { "stormpike" }, temper = { "gruff", "eager" }, values = { "brave", "loyal" },

  impression = {
    first = "He wears the Stormpike colors like a new soldier, with the scars to match.",
    third = "{name} spoke with a Stormpike Commando of the Guard.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ho, it's you! Ready tae hit the wolves again? I've been waitin' for a proper raidin' partner." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. I'd raid wi' a pack o' frostwolves before I'd raid wi' you, so stay out o' my way." },
    { id = "g_default", text = "Ho, soldier! Ready tae hit the wolves where it hurts?" },
    { id = "g_back", when = { metBefore = true }, text = "Itchin' for more, are ye? Good, there's always another raid." },
    { id = "g_enemy", when = { faction = "Horde" }, text = "A Frostwolf! Commandos, tae me!" },
    { id = "yg_0", when = { race = "Dwarf" }, text = "Ho, kinsman! Commandos could always use another stout dwarf wi' quiet boots." },
    { id = "yg_1", when = { class = "ROGUE" }, text = "Ye move like one o' us already. Keep tae the snow shadows an' the wolves'll never smell ye." },
  },

  start = "hello",
  nodes = {
    q7_boots = {
      lines = { { id = "q7_boots_l", text = "Ironforge issue, an' they squeak on the ice like a cart wheel that wants greasin'. The champion heard me comin' from the far end o' the camp on my first night an' made me wear them tae bed till they softened." } },
      choices = {
        { text = "Did it work?", next = "q7_boots2" },
        { text = "Hard lesson. Something else.", next = "BACK" },
      },
    },
    q7_boots2 = {
      lines = { { id = "q7_boots2_l", text = "No' really, so now I wrap them in strips o' wool before every raid. The seasoned lads laughed at me, an' then I caught two o' them doin' the same, so I reckon I'm learnin' somethin'." } },
      choices = {
        { text = "Copying the veterans is how you live long.", next = "BACK", reply = "Aye, that's what they tell me, when they're no' laughin'." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_why = {
      lines = { { id = "q7_why_l", text = "Commander Mortimer had me on the wall for a fortnight an' said I fidgeted so much I was shakin' the snow off the battlements. He sent me tae the commandos wi' a note sayin' I'd be better use movin'." } },
      choices = {
        { text = "Was he right?", next = "q7_why2" },
        { text = "Well, you're moving now. Something else.", next = "BACK" },
      },
    },
    q7_why2 = {
      lines = { { id = "q7_why2_l", text = "Aye, though I'll no' tell him so. Out here there's nae time tae fidget, for ye're either creepin' or runnin', an' I'm grand at both, I think." } },
      choices = {
        { text = "Then creep quieter next time.", next = "BACK", reply = "Ha! I'm workin' on it, I swear on my squeaky boots." },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    w2_drill = {
      lines = {
        { id = "w2_drill_l", text = "How tae march, how tae shoot, an' how tae keep my mouth shut when a sergeant's shoutin'. None o' it prepared me for snow up tae my belt an' an orc on a wolf comin' out of it. I'm learnin' the rest the hard way." },
      },
      choices = {
        { text = "Who's teaching you now?", next = "w2_drill2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    w2_drill2 = {
      lines = {
        { id = "w2_drill2_l", text = "The champion commando, mostly, when he's no' cursin' me for loud boots. He says I walk like a ram in a forge. Last raid he let me take point for the first time, an' I didnae step on a single stick. He didnae say a word. I think that was praise." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    y_long = {
      lines = {
        { id = "y_y_long", text = "Not long, if I'm honest. I came up from the Ironforge barracks this spring, an' I've only been on three raids. The veterans say I'll stop shakin' after the fifth." },
      },
      choices = {
        { text = "Raid their soldiers, but leave the wolf pups alone.", next = "BACK", reply = "Aye, there's no glory in the other, an' I'd no' look Vanndar in the eye after.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Burn the kennels, pups and all; it'll break their spirit.", next = "BACK", reply = "It'd break somethin' in me, friend, an' I'm no' about tae let it.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "What was the hardest raid?", next = "y_hard" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    y_hard = {
      lines = {
        { id = "y_y_hard", text = "A night raid on the Frostwolf Relief Hut, when the snow came down so thick we couldnae see our own beards. We got in, aye, but we came out fewer, an' the wolves howled after us all the way tae Stonehearth." },
        { id = "y_y_hard_v0", when = { race = "Gnome" }, text = "The Relief Hut raid, in a blizzard. Ye'd have hated it, gnome, the snow was up tae yer chin. We got in, but we came out fewer." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    y_raid = {
      lines = {
        { id = "y_y_raid", text = "Quick an' quiet. We go out in small packs, hit a Frostwolf graveyard or a supply line, an' get back before their riders find us. The druids call it dishonourable, an' the Commander says it's war." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_fear = {
      lines = {
        { id = "y_y_fear", text = "The wolf riders, if ye want the truth. A dwarf can stand against an orc on foot, but a Frostwolf on his wolf comes out o' the snow like the mountain's own teeth. I've seen good commandos taken before they could shout." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_spare = {
      lines = {
        { id = "y_y_spare", text = "That's a hard question, soldier, an' every commando answers it differently. Some say a wounded wolf is still a wolf. Some say we're Stormpike, nae butchers. What do ye say?" },
      },
      choices = {
        { text = "Spare the wounded. We're soldiers, not butchers.", next = "BACK", reply = "Aye. My mother would say the same, an' I'd nae argue wi' her.", fx = { align = { light = 1 } } },
        { text = "A wounded orc fights again tomorrow. Finish it.", next = "BACK", reply = "Cold, but it's the cold that keeps us alive out here. I'll nae fault ye.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Stormpike commando, an' a new one at that. We go where the line's thinnest an' make sure the Frostwolves regret it." },
      },
      again = {
        { id = "h_again1", text = "Best be quick, before the sergeant finds me standin' still." },
        { id = "h_again2", text = "Aye, there's a minute yet." },
      },
      choices = {
        { text = "What do commandos do?", next = "b1" },
        { text = "How long have you served?", next = "b2" },
        { text = "How long have you been a commando?", next = "y_long" },
        { text = "What does a commando raid look like?", next = "y_raid" },
        { text = "What do you fear out there?", next = "y_fear" },
        { text = "Do you ever spare the Frostwolf wounded?", next = "y_spare" },
        { text = "I fight from the shadows too.", next = "BACK", when = { class = "ROGUE" }, reply = "Then ye'll do fine wi' us. Bring yer own knives, we're short." },
        { text = "What did they teach you in the Ironforge barracks?", next = "w2_drill" },
        { text = "Those boots of yours look brand new.", next = "q7_boots" },
        { text = "How did you end up a commando, not on the wall?", next = "q7_why" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "We raid. Towers, graveyards, supply lines, anythin' the wolves leave half-guarded. Quick in, quick out, an' leave a mess behind." } },
      choices = {
        { text = "Is it dangerous?", next = "b1_1" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Aye, but less dangerous than standin' in one place waitin' for them tae come. A movin' dwarf is a livin' dwarf." } },
      choices = {
        { text = "Hit them hard and leave nothing standing.", next = "BACK", reply = "Aye! That's the commando way.", fx = { align = { honor = -1 } } },
        { text = "Strike fast, but don't kill needlessly.", next = "BACK", reply = "Hmph. Fair enough, but the wolves'll no' return the favor.", fx = { align = { honor = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "No' long, but I've seen enough tae know I'm in the right place." } },
      choices = {
        { text = "What keeps you going?", next = "b2_1" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "The Guard, an' the thought o' a warm hearth in Ironforge when it's done. An' a good ale, if Brogus has any left." } },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },

  topics = {
    frostwolf = { { id = "tp_yfrostwolf", text = "The wolves are fierce an' they know these hills. I'll give them that much, an' nae a whit more." } },
    dun_baldar = { { id = "tp_ydun_baldar", text = "Dun Baldar's home, as much as anywhere is out here. Good ale, thick walls, an' Vanndar's bellow tae wake ye." } },
    knows = { { id = "tp_knows", text = "Raids, ambushes, an' where the Frostwolves forget tae look." } },
    _none = { { id = "tp_none", text = "Nae idea. I've only been up here a wee while, ask one o' the old hands." } },
  },
}

-- Seasoned Commando: a seasoned Stormpike commando, one of the Guard's raiders.
P:NPC {
  key = "bg_commando_seasoned", id = 13525, name = "Seasoned Commando", gender = "male",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "service",
  communities = { "stormpike" }, temper = { "gruff", "hardened" }, values = { "brave", "loyal" },

  impression = {
    first = "He wears the Stormpike colors like a seasoned soldier, with the scars to match.",
    third = "{name} spoke with a Seasoned Commando of the Guard.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Och, ye're still breathin'! Come on, there's always another raid, an' I want ye on it." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. I've seen ye raid, an' I'd sooner go out alone than wi' ye at my back." },
    { id = "g_default", text = "Ho there! Ready tae go out an' make the wolves sorry they woke up?" },
    { id = "g_back", when = { metBefore = true }, text = "Back, are ye? Grand, there's a raid goin' out at dusk an' a place in it." },
    { id = "g_enemy", when = { faction = "Horde" }, text = "A Frostwolf in the camp! Up, lads, up an' at {g:him|her}!" },
    { id = "yg_0", when = { race = "Dwarf" }, text = "A Stormpike kinsman! Ye'll want quiet boots an' a sharp knife, an' we've both." },
    { id = "yg_1", when = { class = "ROGUE" }, text = "Ye've the step o' a commando already. Stay in the snow shadows an' the wolves'll walk right past ye." },
  },

  start = "hello",
  nodes = {
    q7_kit = {
      lines = { { id = "q7_kit_l", text = "A long knife, a coil o' rope, a pouch o' pine sap an' two days' jerky, an' nae plate at all. Plate clanks, an' a clankin' dwarf in the snow is a dead dwarf before he's halfway tae the target." } },
      choices = {
        { text = "No armor at all?", next = "q7_kit2" },
        { text = "Light kit, then. Something else.", next = "BACK" },
      },
    },
    q7_kit2 = {
      lines = { { id = "q7_kit2_l", text = "A leather jerkin, padded wi' wool so it doesnae creak. If we're seen, we've already lost, so armor only buys ye a few breaths, an' a commando spends those breaths runnin'." } },
      choices = {
        { text = "That takes nerve.", next = "BACK", reply = "It takes cold feet, mostly, an' a good pair o' lungs." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_faces = {
      lines = { { id = "q7_faces_l", text = "A few. There's an old Frostwolf scout wi' a white braid I've seen at the same ridge three times now. We spotted each other each time an' both walked away, for neither of us was there tae fight." } },
      choices = {
        { text = "Do you think he'll walk away next time?", next = "q7_faces2" },
        { text = "Strange courtesy. Something else.", next = "BACK" },
      },
    },
    q7_faces2 = {
      lines = { { id = "q7_faces2_l", text = "I hope so, an' I'd bet he hopes the same. But if he's guardin' somethin' I'm sent tae take, one of us won't be walkin' anywhere, an' I'll be sorry for it either way." } },
      choices = {
        { text = "That's the war, I suppose.", next = "BACK", reply = "Aye, it is, an' it doesnae get easier for knowin' their faces." },
        { text = "Let's change the subject.", next = "BACK" },
      },
    },
    w2_quiet = {
      lines = {
        { id = "w2_quiet_l", text = "Walk where the wind's packed it hard, on the north side o' the ridges, an' step in the tracks o' whoever went before. The wolves smell ye before they hear ye, so a bit o' pine sap behind the ears helps too." },
      },
      choices = {
        { text = "Pine sap? Truly?", next = "w2_quiet2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    w2_quiet2 = {
      lines = {
        { id = "w2_quiet2_l", text = "Aye, it hides the smell o' dwarf, which is mostly ale an' wool. Every commando wi' two seasons smells like a pine wood in Dun Morogh, an' the wolves have yet tae work out why the forest keeps stabbin' them." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_long = {
      lines = {
        { id = "y_y_long", text = "Two seasons. Long enough tae know the wolf trails better than the roads, an' tae stop countin' the raids." },
      },
      choices = {
        { text = "Never leave a wounded comrade behind in the snow.", next = "BACK", reply = "Never. I've carried three out o' the pass on my own back, an' I'd do it again.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "A wounded comrade slows the raid; leave them.", next = "BACK", reply = "Then pray ye're never the one bleedin' in the snow, friend.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "What was the hardest raid?", next = "y_hard" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    y_hard = {
      lines = {
        { id = "y_y_hard", text = "The Relief Hut, in a white-out so thick I lost the dwarf in front o' me. We reached it by luck an' left by worse luck. Three didnae come back, an' the wolves chased us all the way tae Stonehearth." },
        { id = "y_y_hard_v0", when = { race = "Gnome" }, text = "The Relief Hut, in a blizzard so deep ye'd have been swimmin', gnome. We got in. Fewer of us got out." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_raid = {
      lines = {
        { id = "y_y_raid", text = "Small packs an' fast feet. We slip out after dark, hit a graveyard or a supply cart, an' we're back before the wolves have finished countin' their dead. The druids grumble. The Commander doesnae." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_fear = {
      lines = {
        { id = "y_y_fear", text = "The wolf riders. On foot an orc's a fair fight. On a wolf, comin' out o' the snow at a gallop, he's an avalanche wi' an axe. I've seen commandos vanish before they could draw." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_spare = {
      lines = {
        { id = "y_y_spare", text = "Ye'll get as many answers as there are commandos. Some say a wounded wolf bites hardest. Some say we're Stormpike, an' Stormpike dinnae butcher. Which are ye?" },
      },
      choices = {
        { text = "Spare the wounded. We're soldiers, not butchers.", next = "BACK", reply = "Aye. That's what my sergeant said on my first raid, an' he was the best o' us.", fx = { align = { light = 1 } } },
        { text = "A wounded orc fights again tomorrow. Finish it.", next = "BACK", reply = "Hard, but this valley's hard. I'll no' think less o' ye.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Stormpike commando, an' a seasoned one at that. We go where the line's thinnest an' make sure the Frostwolves regret it." },
      },
      again = {
        { id = "h_again1", text = "We're movin' out at dusk, so speak quick." },
        { id = "h_again2", text = "I've a blade tae whet, but I can do it while ye talk." },
      },
      choices = {
        { text = "What do commandos do?", next = "b1" },
        { text = "How long have you served?", next = "b2" },
        { text = "How long have you been a commando?", next = "y_long" },
        { text = "What does a commando raid look like?", next = "y_raid" },
        { text = "What do you fear out there?", next = "y_fear" },
        { text = "Do you ever spare the Frostwolf wounded?", next = "y_spare" },
        { text = "I fight from the shadows too.", next = "BACK", when = { class = "ROGUE" }, reply = "Then ye'll fit right in. Bring yer own blades, mind; we're short." },
        { text = "What's the trick to moving quietly in snow?", next = "w2_quiet" },
        { text = "What do you carry when you go out on a raid?", next = "q7_kit" },
        { text = "Two seasons in, you must know some Frostwolves by sight.", next = "q7_faces" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "Raids. Towers, graveyards, carts, anythin' the wolves leave thin. In fast, out faster, an' leave them somethin' tae clean up." } },
      choices = {
        { text = "Is it dangerous?", next = "b1_1" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Aye, but less than sittin' in a bunker waitin'. A dwarf on the move is a dwarf still breathin'." } },
      choices = {
        { text = "Hit them hard and leave nothing standing.", next = "BACK", reply = "Aye! That's how we do it.", fx = { align = { honor = -1 } } },
        { text = "Strike fast, but don't kill needlessly.", next = "BACK", reply = "Fair, I suppose. Dinnae expect the wolves tae be so kind.", fx = { align = { honor = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Long enough tae lose count o' the raids. The young ones come an' go, but the stubborn ones stay." } },
      choices = {
        { text = "What keeps you going?", next = "b2_1" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "The Guard, an' a hearth back in Ironforge, an' whatever's left in Brogus's barrel when we get in." } },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },

  topics = {
    frostwolf = { { id = "tp_yfrostwolf", text = "The wolves are hard an' they know the hills better than we do. I'll grant them that, an' no more." } },
    dun_baldar = { { id = "tp_ydun_baldar", text = "Dun Baldar's as near home as I've got. Thick walls, decent ale, an' the General bellowin' at dawn." } },
    knows = { { id = "tp_knows", text = "Raids, trails, an' the blind spots in the Frostwolf watch." } },
    _none = { { id = "tp_none", text = "That's nae my trade, soldier. Ask someone who stays indoors." } },
  },
}

-- Veteran Commando: a veteran Stormpike commando, one of the Guard's raiders.
P:NPC {
  key = "bg_commando_veteran", id = 13526, name = "Veteran Commando", gender = "male",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "service",
  communities = { "stormpike" }, temper = { "gruff", "hardened" }, values = { "brave", "loyal" },

  impression = {
    first = "He wears the Stormpike colors like a veteran soldier, with the scars to match.",
    third = "{name} spoke with a Veteran Commando of the Guard.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, there ye are. I've seen enough raids tae know a good soldier, an' you're one o' the good ones." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Twenty raids in this valley, an' I've never trusted anyone less." },
    { id = "g_default", text = "There ye are. Another raid in the offing, an' I'd hoped ye'd be on it." },
    { id = "g_back", when = { metBefore = true }, text = "Back, then. Good. There's always another raid, an' fewer of us each time." },
    { id = "g_enemy", when = { faction = "Horde" }, text = "Frostwolf! Commandos, on me, an' mind {g:his|her} wolf!" },
    { id = "yg_0", when = { race = "Dwarf" }, text = "Kinsman. Ye'll want soft boots an' a hard heart for this work. I've the first tae lend ye." },
    { id = "yg_1", when = { class = "ROGUE" }, text = "Ye walk like a commando. Keep tae the shadows, an' the wolves'll never know ye were there, which is the best way tae leave them." },
  },

  start = "hello",
  nodes = {
    q7_lass = {
      lines = { { id = "q7_lass_l", text = "She keeps the bakery near the Thunderbrew brewery, an' she sends me a letter every month wi' flour stuck in the folds. I've told her I'll be home after one more season, an' I've told her that six times now." } },
      choices = {
        { text = "Does she believe you?", next = "q7_lass2" },
        { text = "Write back soon. Something else.", next = "BACK" },
      },
    },
    q7_lass2 = {
      lines = { { id = "q7_lass2_l", text = "She says she doesnae, an' then she writes again anyway. That's a dwarf worth comin' home tae, an' I mean tae, as soon as I'm sure the young ones can find their way without me." } },
      choices = {
        { text = "They'll never be ready. Go home anyway.", next = "BACK", reply = "Maybe ye're right. I'll think on it, which is more than I've done before." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_change = {
      lines = { { id = "q7_change_l", text = "The faces, mostly. When I came up, the Frostwolves sent old warriors who'd been in the camps, an' we sent dwarves who'd fought in the Second War. Now both sides send bairns, an' the bairns are angrier than we ever were." } },
      choices = {
        { text = "Angrier in what way?", next = "q7_change2" },
        { text = "That's grim. Something else.", next = "BACK" },
      },
    },
    q7_change2 = {
      lines = { { id = "q7_change2_l", text = "Stories, lad. The young ones grew up on stories o' this valley instead o' the valley itself. A story doesnae bleed or beg, so they think the other side's made o' story too, until the first one dies screamin' in front o' them." } },
      choices = {
        { text = "Then someone needs to tell them true stories.", next = "BACK", reply = "Aye. So here I sit, stone help me, tellin' them." },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    w2_stables = {
      lines = {
        { id = "w2_stables_l", text = "We burned them wi' the wolves inside. The pups, an' all. The Commander said it would break their cavalry for a season, an' it did. I still hear them some nights. I've been on twenty raids since, an' none o' them was that one." },
      },
      choices = {
        { text = "Would you do it again?", next = "w2_stables2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w2_stables2 = {
      lines = {
        { id = "w2_stables2_l", text = "I've asked myself every night. If it saved one dwarf's life, maybe. But the Frostwolves bred new pups by spring, an' we lost more lads that winter than any other. I think we only taught them tae hate us properly." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_long = {
      lines = {
        { id = "y_y_long", text = "Six seasons. I was on the raid that burned the Frostwolf stables the first time, an' I'm nae proud o' everything we did that night." },
      },
      choices = {
        { text = "Fight the Frostwolves openly, and they'll respect you for it.", next = "BACK", reply = "They will, an' oddly enough I respect them back. It's a strange war, this.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Wear their colours and strike from inside their lines.", next = "BACK", reply = "It's dishonest, an' a fair way tae get shot by yer own side. I'll no' do it.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "What was the hardest raid?", next = "y_hard" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    y_hard = {
      lines = {
        { id = "y_y_hard", text = "The Relief Hut, in a blizzard. I'd been on a dozen raids by then, an' I'd never seen snow like it. We got in an' we got out fewer, an' I wrote the letters home myself after." },
        { id = "y_y_hard_v0", when = { race = "Gnome" }, text = "The Relief Hut, gnome, in snow deep enough tae bury ye. I carried a gnome out o' that raid on my shoulders. He didnae make it, but I got him home." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    y_raid = {
      lines = {
        { id = "y_y_raid", text = "Small, quiet an' fast. We hit what's lightly held an' leave before the riders come. The druids call it dishonourable. After six seasons, I'll admit they're no' always wrong." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_fear = {
      lines = {
        { id = "y_y_fear", text = "The wolf riders. Six seasons, an' I still go cold when I hear one in the snow. A Frostwolf on his wolf moves faster than ye can turn. I've seen good dwarves taken in a breath." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    y_spare = {
      lines = {
        { id = "y_y_spare", text = "I've answered it both ways in my time, soldier. Some say a wounded wolf will kill ye tomorrow. Some say a Stormpike is no butcher. I've been both. What's yer answer?" },
      },
      choices = {
        { text = "Spare the wounded. We're soldiers, not butchers.", next = "BACK", reply = "Aye. I wish I'd learned that sooner.", fx = { align = { light = 1 } } },
        { text = "A wounded orc fights again tomorrow. Finish it.", next = "BACK", reply = "Cold. I was that cold once. It doesnae keep ye warm at night, mind.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Stormpike commando, an' a veteran one at that. We go where the line's thinnest an' make sure the Frostwolves regret it." },
      },
      again = {
        { id = "h_again1", text = "I'm no' on the next raid, so ask what ye like." },
        { id = "h_again2", text = "Twenty years in these hills, an' I've still time for a question." },
      },
      choices = {
        { text = "What do commandos do?", next = "b1" },
        { text = "How long have you served?", next = "b2" },
        { text = "How long have you been a commando?", next = "y_long" },
        { text = "What does a commando raid look like?", next = "y_raid" },
        { text = "What do you fear out there?", next = "y_fear" },
        { text = "Do you ever spare the Frostwolf wounded?", next = "y_spare" },
        { text = "I fight from the shadows too.", next = "BACK", when = { class = "ROGUE" }, reply = "Then ye'll be useful. Bring knives; we're always short, an' I've lost too many." },
        { text = "What did you do that night at the stables?", next = "w2_stables" },
        { text = "Tell me about the lass in Kharanos.", next = "q7_lass" },
        { text = "You've seen this valley change. What's different now?", next = "q7_change" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "We raid. Towers, graveyards, carts. Hit the weak places an' leave. It's work, no' glory, an' it's ugly work." } },
      choices = {
        { text = "Is it dangerous?", next = "b1_1" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Aye, but standin' still's worse. A dwarf who moves lives longer, an' I've lived long enough tae prove it." } },
      choices = {
        { text = "Hit them hard and leave nothing standing.", next = "BACK", reply = "That's one way, aye. It's no' the only way, though.", fx = { align = { honor = -1 } } },
        { text = "Strike fast, but don't kill needlessly.", next = "BACK", reply = "Fair. Ye'll sleep better than I do, I'd wager.", fx = { align = { honor = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Six seasons, an' I've stopped countin' the raids. The young ones come up eager an' go home in boxes, but a few stubborn ones like me stay on." } },
      choices = {
        { text = "What keeps you going?", next = "b2_1" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "The Guard. An' I promised a lass in Kharanos I'd come back, an' I've kept every promise I made her so far." } },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
  },

  topics = {
    frostwolf = { { id = "tp_yfrostwolf", text = "The wolves are fierce, an' they love this valley like we do. That's the trouble wi' it." } },
    dun_baldar = { { id = "tp_ydun_baldar", text = "Dun Baldar's home now. Thick walls an' Vanndar's voice, an' more ghosts than I'd like." } },
    knows = { { id = "tp_knows", text = "Raids, ambushes, an' every mistake I made learnin' the first two." } },
    _none = { { id = "tp_none", text = "I couldnae say. My memory's full o' raids an' there's no room left for much else." } },
  },
}

-- Champion Commando: a champion Stormpike commando, one of the Guard's raiders.
P:NPC {
  key = "bg_commando_champion", id = 13527, name = "Champion Commando", gender = "male",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "service",
  communities = { "stormpike" }, temper = { "gruff", "hardened" }, values = { "brave", "loyal" },

  impression = {
    first = "He wears the Stormpike colors like a champion soldier, with the scars to match.",
    third = "{name} spoke with a Champion Commando of the Guard.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Well met again, champion o' the Guard! The others look tae you now, an' I'm among them." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. A champion's earned the right tae choose his company, an' I'd no' choose you." },
    { id = "g_default", text = "Ready, soldier? The wolves are thin at the Relief Hut tonight, an' I mean tae thin them further." },
    { id = "g_back", when = { metBefore = true }, text = "Back again. Good. I've a raid planned an' a gap in it." },
    { id = "g_enemy", when = { faction = "Horde" }, text = "A Frostwolf! On me, commandos, an' cut off {g:his|her} road!" },
    { id = "yg_0", when = { race = "Dwarf" }, text = "Kinsman! Quiet boots an' a steady hand, that's all I ask o' my commandos. Ye look tae have both." },
    { id = "yg_1", when = { class = "ROGUE" }, text = "Ye move like ye've done this before. Keep tae the snow shadows an' follow my lead." },
  },

  start = "hello",
  nodes = {
    q7_plan = {
      lines = { { id = "q7_plan_l", text = "On a wolf hide pinned over my bunk, wi' every Frostwolf patrol marked in charcoal an' timed by the candle. I know when their sentries yawn an' when they piss, an' I've learned more from that hide than from any officer in Ironforge." } },
      choices = {
        { text = "What's the hardest target to plan for?", next = "q7_plan2" },
        { text = "Thorough. Something else.", next = "BACK" },
      },
    },
    q7_plan2 = {
      lines = { { id = "q7_plan2_l", text = "The Frostwolf Relief Hut, for the healers there never sleep an' they never stop movin'. A patrol ye can count, but a healer who's up all night wi' the wounded turns up wherever the screamin' is, an' there's always screamin'." } },
      choices = {
        { text = "So their mercy guards them.", next = "BACK", reply = "Aye, that's a strange thought, an' a true one. I'll mark it on the hide." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_heir = {
      lines = { { id = "q7_heir_l", text = "Och, I've been watchin' for one longer than I'd like tae admit. The seasoned lad's steady an' the veteran's wise, but one's too careful an' the other's too tired, an' a champion has tae be neither." } },
      choices = {
        { text = "What does a champion have to be, then?", next = "q7_heir2" },
        { text = "Keep looking. Something else.", next = "BACK" },
      },
    },
    q7_heir2 = {
      lines = { { id = "q7_heir2_l", text = "Someone who'll send dwarves intae the dark an' still be able tae look at them when they come back. I've seen ye on the field, soldier, so tell me true: could ye do that?" } },
      choices = {
        { text = "Yes. Someone has to, and I'd rather it was me.", next = "BACK", reply = "Good answer. Come back when ye've a few more raids behind ye, an' we'll talk." },
        { text = "No. I'll follow, but I won't lead that.", next = "BACK", reply = "Honest, an' that's worth more than bravado. Follow well, then." },
        { text = "Ask me after the war.", next = "BACK" },
      },
    },
    w2_choose = {
      lines = {
        { id = "w2_choose_l", text = "I watch them in camp. The ones who talk loudest about killin' orcs stay home. The ones who clean their knives in silence an' check their boots twice, those come wi' me. A raid's no place for a dwarf wi' somethin' tae prove." },
        { id = "w2_choose_l1", when = { class = "ROGUE" }, text = "I watch them in camp, the way ye'd watch a mark. The loud ones stay home. The quiet ones who check their boots twice come wi' me. You'd be comin', I think." },
      },
      choices = {
        { text = "Have you ever been wrong?", next = "w2_choose2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w2_choose2 = {
      lines = {
        { id = "w2_choose2_l", text = "Once. A quiet lad who turned out tae be quiet because he was terrified. He froze at Iceblood an' I had tae carry him. He's a cook in Dun Baldar now, an' the best one we've had. Everybody finds their place, given time." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    y_long = {
      lines = {
        { id = "y_y_long", text = "Longer than most o' the Guard's been in the valley. I led the first commandos over the Field o' Strife, an' Vanndar still sends for me when he wants somethin' done quiet." },
      },
      choices = {
        { text = "A victory means nothing if it's won dishonestly.", next = "BACK", reply = "True enough, an' I've a scar or two from learnin' that the hard way.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Nobody asks how you won, only that you did.", next = "BACK", reply = "I ask, friend, every time, an' so does every dwarf who ever looked up tae me.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "What was the hardest raid?", next = "y_hard" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_hard = {
      lines = {
        { id = "y_y_hard", text = "The Relief Hut raid, in a blizzard. I led it. I chose the night because the snow would hide us, an' it did, an' it hid the wolves too. We got in an' we came out fewer, an' that's on me." },
        { id = "y_y_hard_v0", when = { race = "Gnome" }, text = "The Relief Hut, in a blizzard deep enough tae swallow a gnome. I led it, an' I'll no' lead another in weather like that." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_raid = {
      lines = {
        { id = "y_y_raid", text = "Small, fast an' quiet, as I've taught every commando in the Guard. Hit what's weak, leave before the riders come. The druids call it dishonourable. I call it keepin' my dwarves alive." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_fear = {
      lines = {
        { id = "y_y_fear", text = "The wolf riders. I've fought every kind o' Frostwolf there is, an' the ones on wolfback are the ones I wake up thinkin' about. Ye cannae outrun them an' ye cannae hear them till they're on ye." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_spare = {
      lines = {
        { id = "y_y_spare", text = "I've asked every commando I've trained, an' I've heard every answer. Some say a wounded wolf is still dangerous. Some say we're Stormpike, an' that means somethin'. What do ye say, soldier?" },
      },
      choices = {
        { text = "Spare the wounded. We're soldiers, not butchers.", next = "BACK", reply = "Aye. That's what I teach the young ones, an' I mean it.", fx = { align = { light = 1 } } },
        { text = "A wounded orc fights again tomorrow. Finish it.", next = "BACK", reply = "Cold, but I've given that order myself. I'll no' judge ye.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Stormpike commando, an' a champion one at that. We go where the line's thinnest an' make sure the Frostwolves regret it." },
      },
      again = {
        { id = "h_again1", text = "I've a raid tae plan, but a good question's worth the delay." },
        { id = "h_again2", text = "The others are watchin', so make it a good one." },
      },
      choices = {
        { text = "What do commandos do?", next = "b1" },
        { text = "How long have you served?", next = "b2" },
        { text = "How long have you been a commando?", next = "y_long" },
        { text = "What does a commando raid look like?", next = "y_raid" },
        { text = "What do you fear out there?", next = "y_fear" },
        { text = "Do you ever spare the Frostwolf wounded?", next = "y_spare" },
        { text = "I fight from the shadows too.", next = "BACK", when = { class = "ROGUE" }, reply = "Then ye'll come on my next raid. Bring yer own knives; the Guard's stingy." },
        { text = "How do you choose who goes on a raid?", next = "w2_choose" },
        { text = "How do you plan a raid?", next = "q7_plan" },
        { text = "One day the Guard will need someone to replace you.", next = "q7_heir" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "We raid, under my command. Towers, graveyards, supply lines. In quick, out quicker, an' the Frostwolves wake tae smoke." } },
      choices = {
        { text = "Is it dangerous?", next = "b1_1" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Aye, but a commando who stands still dies still. I keep my dwarves movin', an' most of them come home." } },
      choices = {
        { text = "Hit them hard and leave nothing standing.", next = "BACK", reply = "Aye! That's the way I taught it.", fx = { align = { honor = -1 } } },
        { text = "Strike fast, but don't kill needlessly.", next = "BACK", reply = "Fair, an' wise. The wolves willnae thank ye, but yer conscience might.", fx = { align = { honor = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Longer than most o' the Guard. I've trained every commando in this valley, an' buried more than I'd like. The stubborn ones stay, an' I'm the stubbornest." } },
      choices = {
        { text = "What keeps you going?", next = "b2_1" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "The Guard, an' the dwarves I've trained. I cannae leave them tae some new champion who doesnae know the trails." } },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    frostwolf = { { id = "tp_yfrostwolf", text = "The Frostwolves are the finest foes I've ever had, an' I've fought them for longer than I've fought anythin'. I'll respect them till the day one takes me." } },
    dun_baldar = { { id = "tp_ydun_baldar", text = "Dun Baldar's where I'll be buried, an' I've made my peace wi' that. The ale's good an' the walls are thick." } },
    knows = { { id = "tp_knows", text = "Raids, trails, every ambush in the valley an' the commando who first sprung it." } },
    _none = { { id = "tp_none", text = "Couldnae tell ye. I know the valley an' the war, an' I've had nae time tae learn anythin' else." } },
  },
}

-- Stormpike Herald: human herald who calls out the Guard's news across the valley.
P:NPC {
  key = "bg_stormpike_herald", id = 11997, name = "Stormpike Herald", gender = "male",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "service",
  communities = { "stormpike" }, temper = { "formal", "loud" }, values = { "dutiful", "loyal" },

  impression = {
    first = "A crisp human in a tabard, whose voice is trained to carry over battle.",
    third = "{name} heard the news from the Stormpike Herald.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return, and I'm glad of it! I've news for you, and I'd rather give it to you than anyone." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. I shall announce the Guard's news, as is my duty, but I'd much prefer to announce your departure." },
    { id = "g_default", text = "Hear ye, soldier! The Guard has news, and I am the one to share it." },
    { id = "g_back", when = { metBefore = true }, text = "You return! There is always more news." },
    { id = "g_enemy", when = { faction = "Horde" }, text = "Horde, in our lines! I shall announce your arrival, and your departure." },
    { id = "yg_0", when = { race = "Human" }, text = "A fellow human! You'll appreciate a good proclamation, I'm sure." },
    { id = "yg_1", when = { race = "Gnome" }, text = "A gnome! I'll speak slowly and loudly, so you can hear me down there. That's a joke, by the way." },
  },

  start = "hello",
  nodes = {
    q7_shore = {
      lines = { { id = "q7_shore_l", text = "The letters say the Forsaken at Tarren Mill grow bolder every month, and the farms in the hills have been burned or abandoned. Southshore still stands, with its walls and its fish market, but the town crier there now is a boy who mumbles." } },
      choices = {
        { text = "Will you go back one day?", next = "q7_shore2" },
        { text = "Hard news for a herald. Something else.", next = "BACK" },
      },
    },
    q7_shore2 = {
      lines = { { id = "q7_shore2_l", text = "When the Guard no longer needs me, I shall march into the square and announce my own return, at full volume, and the mumbling boy shall learn how it's done. I have the proclamation written already." } },
      choices = {
        { text = "Southshore won't know what hit it.", next = "BACK", reply = "That, soldier, is precisely the point of a herald." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_voice = {
      lines = { { id = "q7_voice_l", text = "Honey from Southshore's hives, warmed in a cup of Thunderbrew, and a wool scarf wound three times round my throat. Brogus calls it a waste of good ale, but Brogus has never had to shout a tower's fall across a valley." } },
      choices = {
        { text = "Is Boombellow louder than you?", next = "q7_voice2" },
        { text = "Honey and ale. Noted. Something else.", next = "BACK" },
      },
    },
    q7_voice2 = {
      lines = { { id = "q7_voice2_l", text = "Louder, yes, but not clearer, and a herald is judged on clarity. Boombellow bellows; I proclaim, and the difference is that when I am done shouting, the soldiers know what I said." } },
      choices = {
        { text = "I'll tell Boombellow you said so.", next = "BACK", reply = "Please don't. He'll answer from the bridge, and I'll be deaf for a week." },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    w2_news = {
      lines = {
        { id = "w2_news_l", text = "I stand on the highest stair of Dun Baldar and listen. A tower burning sounds different from a tower holding, and a dwarf running with good news runs differently from one running with bad. After two winters, I hear it before the runner reaches me." },
      },
      choices = {
        { text = "What does good news sound like?", next = "w2_news2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w2_news2 = {
      lines = {
        { id = "w2_news2_l", text = "Boots on the bridge, quick and uneven, because the runner keeps stopping to shout it to the guards. Bad news comes steady and silent, straight to me, and the runner looks at the ground. I know which before he speaks." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    y_who = {
      lines = {
        { id = "y_y_who", text = "I was a town crier in Southshore before the war. When the Stormpike came through, recruiting, they needed someone with a loud voice and a good memory. I have both, and very little sense, so I volunteered." },
      },
      choices = {
        { text = "A herald should cry the news true, good or bad.", next = "BACK", reply = "Just so. A herald who lies is worse than no herald at all.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Cry victory every hour; it's good for morale.", next = "BACK", reply = "And when the troops see the Horde on the hill, they'll never believe me again.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Do you miss Southshore?", next = "y_miss" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_miss = {
      lines = {
        { id = "y_y_miss", text = "I miss the sea, and the smell of fish frying, and the girls who laughed at my proclamations. Here, the dwarves laugh at me too, but it is not the same. They laugh at my height." },
        { id = "y_y_miss_v0", when = { race = "Dwarf" }, text = "I miss the sea. The dwarves here laugh at my height, and I laugh at their beards. It is a fair arrangement." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    y_bad = {
      lines = {
        { id = "y_y_bad", text = "The worst news I ever shouted was the fall of Stonehearth Bunker, in the second winter. I had to name every dwarf who died there. I shouted until my voice gave out, and then I whispered the rest." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    y_lie = {
      lines = {
        { id = "y_y_lie", text = "A herald must tell the truth, or no one will believe him. But sometimes, when a tower falls, I wait a moment before I shout it. Just a moment, so the soldiers can finish their fight before they hear." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_truth = {
      lines = {
        { id = "y_y_truth", text = "Vanndar once asked me to announce a victory before it happened, to lift spirits. I refused. Should a herald ever lie to his own side?" },
      },
      choices = {
        { text = "Never. A herald's word must be trusted.", next = "BACK", reply = "I needed to hear that. Vanndar was furious, but I would do it again.", fx = { align = { order = 1 } } },
        { text = "Sometimes morale matters more than truth.", next = "BACK", reply = "Hm. Perhaps. But if they catch me lying once, they will never believe me again.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am the Stormpike Herald. When a tower falls or a graveyard is taken, I make sure every soldier of the Guard hears it before the echoes fade." },
      },
      again = {
        { id = "h_again1", text = "Pray, ask, and I shall answer with all the clarity my office demands." },
        { id = "h_again2", text = "Even a herald must listen now and then, so go ahead." },
      },
      choices = {
        { text = "What news is there?", next = "b1" },
        { text = "Does the Guard really need a herald?", next = "b2" },
        { text = "How did you become a herald?", next = "y_who" },
        { text = "What's the worst news you've shouted?", next = "y_bad" },
        { text = "Do you ever soften the news?", next = "y_lie" },
        { text = "Should a herald ever lie?", next = "y_truth" },
        { text = "Let me hear a proclamation.", next = "BACK", when = { race = "Human" }, reply = "Hear ye! The Stormpike hold the field, and the General stands! That one never gets old." },
        { text = "How do you learn the news before anyone else?", next = "w2_news" },
        { text = "What's the news from Southshore?", next = "q7_shore" },
        { text = "How do you keep your voice in this cold?", next = "q7_voice" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "The Frostwolves press at the bridges, the mines change hands by the hour, and the General still stands. That last is the news that matters." } },
      choices = {
        { text = "How do you hear so much?", next = "b1_1" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Runners, gryphon riders, and a good set of ears. A herald who misses news is no herald at all." } },
      choices = {
        { text = "Shout only the victories.", next = "BACK", reply = "That would be a lie of silence, and I will not tell it.", fx = { align = { order = -1 } } },
        { text = "Tell the soldiers everything, good and bad.", next = "BACK", reply = "Yes. That is the herald's duty.", fx = { align = { order = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Rumors fill a silence faster than snow fills a trench, so I keep the silence filled with the truth. Soldiers fight better when they know what they fight for." } },
      choices = {
        { text = "Do you ever lie?", next = "b2_1" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "Never. A herald who lies is a traitor to his own side." } },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    southshore = { { id = "tp_ysouthshore", text = "Southshore, by the sea. I was a crier there, before the war." } },
    news = { { id = "tp_ynews", text = "News travels fast in the valley. I make sure it travels faster." } },
    knows = { { id = "tp_knows", text = "Every tower, every graveyard, and every change of banner in the valley." } },
    _none = { { id = "tp_none", text = "I've heard no such news, and a herald does not proclaim what he does not know." } },
  },
}

-- Umi Thorson: dwarf who patrols Irondeep Mine when the Stormpike hold it.
P:NPC {
  key = "bg_umi_thorson", id = 13078, name = "Umi Thorson", gender = "female",
  bible = "bibles/alterac_valley.md", role = "guard", tier = "service",
  communities = { "stormpike" }, temper = { "tough", "dry" }, values = { "dutiful", "hardy" },

  impression = {
    first = "A sturdy dwarf woman with a pick on her back and an axe in her hand.",
    third = "{name} spoke with Umi Thorson in Irondeep Mine.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back in the deep, an' welcome! The troggs have missed ye, an' so have I, if I'm honest." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Irondeep's ours an' it doesnae need you, so watch for troggs, an' then watch for me." },
    { id = "g_default", text = "Irondeep's ours, for now. Watch for troggs." },
    { id = "g_back", when = { metBefore = true }, text = "Back in the deep, are ye? The troggs have missed ye." },
    { id = "g_enemy", when = { faction = "Horde" }, text = "A Frostwolf in Irondeep? The troggs'll be glad o' the company." },
    { id = "yg_0", when = { race = "Dwarf" }, text = "A kinsman in the deep! Grab a torch, the troggs dinnae like the light." },
    { id = "yg_1", when = { race = "Gnome" }, text = "A gnome! Mind the troggs, they'll mistake ye for a snack." },
  },

  start = "hello",
  nodes = {
    q7_cot = {
      lines = { { id = "q7_cot_l", text = "On a cot by the ore carts, wi' my boots on an' my axe under the blanket. When the banner changes I roll the lot intae a cart an' push it out the north tunnel, an' I can be gone in the time it takes a trogg tae sneeze." } },
      choices = {
        { text = "And your crew?", next = "q7_cot2" },
        { text = "A miner's life. Something else.", next = "BACK" },
      },
    },
    q7_cot2 = {
      lines = { { id = "q7_cot2_l", text = "They sleep in shifts, half awake an' half snorin', an' the waking half sings tae keep the troggs off. It's Thelsamar songs, mostly, the ones Hilda used tae sing, an' I've no' had the heart tae tell them they've got the words wrong." } },
      choices = {
        { text = "Maybe the wrong words are theirs now.", next = "BACK", reply = "Aye, maybe so. Hilda would've laughed at them either way." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_voggah = {
      lines = { { id = "q7_voggah_l", text = "Voggah Deathgrip, aye, the orc wi' hands like a bear trap. He's lifted more crates out o' Irondeep than the troggs have, an' he once took a gold beard comb off one o' our officers an' wouldnae give it back for ten crates o' ore." } },
      choices = {
        { text = "Whose comb was it?", next = "q7_voggah2" },
        { text = "He sounds like a pest. Something else.", next = "BACK" },
      },
    },
    q7_voggah2 = {
      lines = { { id = "q7_voggah2_l", text = "A Bronzebeard quartermaster who was far too proud o' it, an' the whole mine laughed for a month. I'll tell ye a secret: I'd have paid the orc a crate myself tae keep it, just tae watch that dwarf comb his beard wi' his fingers." } },
      choices = {
        { text = "So Voggah did you a favour.", next = "BACK", reply = "Dinnae say that where he can hear it. He'll want payin'." },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    w2_run = {
      lines = {
        { id = "w2_run_l", text = "Wi' miners who'll dig wi' one hand an' fight wi' the other. Half my crew are Thelsamar folk who've worked the Loch Modan seams. They dinnae flinch at troggs, an' they dinnae flinch at orcs, an' they swear at both the same." },
        { id = "w2_run_l1", when = { race = "Dwarf" }, text = "Wi' miners like yerself, kinsman, who'll dig wi' one hand an' fight wi' the other. Half my crew are Thelsamar folk. They swear at troggs an' orcs the same, an' they dig through both." },
      },
      choices = {
        { text = "Do they ever refuse to go down?", next = "w2_run2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    w2_run2 = {
      lines = {
        { id = "w2_run2_l", text = "Once, after the troggs took Bram. I went down alone wi' a lantern an' dug for a day. When I came up, the whole crew was waitin' at the shaft mouth wi' their picks. Nobody said a word, an' we all went down together." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    y_who = {
      lines = {
        { id = "y_y_who", text = "I was with the Stormpike Expedition when we first found Irondeep. We dug the first shaft, an' we found the troggs the same day. I lost two friends in that first week, an' I swore I'd nae lose the mine too." },
      },
      choices = {
        { text = "The Guard's orders say hold the mine, so we hold it.", next = "BACK", reply = "Aye, orders are orders, an' these ones keep the forges o' Dun Baldar fed.", fx = { align = { order = 1 } } }, -- dp_stance
        { text = "Orders be hanged; take the ore and go home.", next = "BACK", reply = "An' let the Frostwolves have Irondeep? Over my body, an' likely yers too.", fx = { align = { order = -1 } } }, -- dp_stance
        { text = "Who were your friends?", next = "y_friends" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    y_friends = {
      lines = {
        { id = "y_y_friends", text = "Hilda an' Bram, miners from Thelsamar. Hilda could sing so loud the walls shook, an' Bram could find a seam blind. The troggs took them in the dark. I carved their names on the first beam, an' I touch it every mornin'." },
        { id = "y_y_friends_v0", when = { race = "Dwarf" }, text = "Hilda an' Bram, from Thelsamar. Ye might've known their kin. I carved their names on the first beam, an' I touch it every mornin'." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_keetar = {
      lines = {
        { id = "y_y_keetar", text = "An orc named Keetar holds the mine when the wolves take it. He's a good miner, which annoys me more than anythin'. I've seen his tunnels; they're better than half o' ours." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_deep = {
      lines = {
        { id = "y_y_deep", text = "Somethin's under the troggs, I'm sure of it. I hear it some nights, grindin' an' rumblin' like the mountain's chewin'. The Explorers' League would want tae know. I've nae told them, because I dinnae want them diggin' here." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    y_trogg = {
      lines = {
        { id = "y_y_trogg", text = "The Expedition wants the troggs cleared out for good. Some o' the miners say they were here first, an' we should leave them be. What do ye think?" },
      },
      choices = {
        { text = "Leave them. They were here first.", next = "BACK", reply = "Aye. I've thought the same. But the troggs dinnae think much o' us.", fx = { align = { honor = 1 } } },
        { text = "Clear them out. They're a danger to all.", next = "BACK", reply = "Hard words, but sensible ones. I'll tell the Expedition.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Umi Thorson, keepin' Irondeep Mine for the Guard. The Stormpike Expedition dug this mine first, an' I'll no' see it in orcish hands while I breathe." },
      },
      again = {
        { id = "h_again1", text = "The troggs are scratchin' at the east tunnel again, so out wi' it." },
        { id = "h_again2", text = "The troggs are quiet for once. Talk while it lasts." },
      },
      choices = {
        { text = "Tell me about the troggs.", next = "b1" },
        { text = "Is Irondeep worth all the blood?", next = "b2" },
        { text = "How did you come to Irondeep?", next = "y_who" },
        { text = "Who holds Irondeep when you don't?", next = "y_keetar" },
        { text = "What's under the mine?", next = "y_deep" },
        { text = "Should the troggs be cleared?", next = "y_trogg" },
        { text = "I know the deep roads.", next = "BACK", when = { race = "Dwarf" }, reply = "Then ye know the troggs. Keep yer back tae the wall an' yer axe high." },
        { text = "How do you keep a mine running in the middle of a war?", next = "w2_run" },
        { text = "You said you've stopped unpacking. Where do you sleep?", next = "q7_cot" },
        { text = "Voggah's raiders seem to know your crates well.", next = "q7_voggah" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "Nasty wee beasts, born o' the deep an' no friend tae anyone. They were here before us, an' they'll be here after, so ye learn tae live wi' them." } },
      choices = {
        { text = "How do you deal with them?", next = "b1_1" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Wi' an axe, a lantern, an' a good deal o' patience. Mostly the axe." } },
      choices = {
        { text = "Kill the troggs too. Clear the mine.", next = "BACK", reply = "Aye, though more always come.", fx = { align = { light = -1 } } },
        { text = "Leave the troggs be unless they attack.", next = "BACK", reply = "A gentle thought, but they always attack.", fx = { align = { light = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "The ore, lad. Irondeep's the richest seam in the valley, an' whoever holds it eats better an' fights better." } },
      choices = {
        { text = "Does it change hands often?", next = "b2_1" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "Every few hours, sometimes. I've stopped unpackin'." } },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },

  topics = {
    keetar = { { id = "tp_ykeetar", text = "Keetar. A good miner, for an orc. That's all I'll say." } },
    irondeep = { { id = "tp_yirondeep", text = "Irondeep, the richest mine in the valley. The Stormpike dug it first." } },
    knows = { { id = "tp_knows", text = "Irondeep's seams, its troggs, an' every orc who's tried tae steal it." } },
    _none = { { id = "tp_none", text = "Couldnae tell ye. Ask the troggs; they've been down here longer than any of us." } },
  },
}

-- Alliance Spirit Guide: spirit who returns fallen Alliance soldiers to the battle in Alterac Valley.
P:NPC {
  key = "bg_alliance_spirit_guide", id = 13116, name = "Alliance Spirit Guide",
  bible = "bibles/alterac_valley.md", role = "spirithealer", tier = "service",
  communities = { "stormpike" }, temper = { "serene", "solemn" }, values = { "merciful", "patient" },

  impression = {
    first = "A pale figure of light who seems to see through the snow and the dead alike.",
    third = "{name} was sent back to the battle by an Alliance Spirit Guide.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Again you come to me, and again I am glad to send you back. The valley will not keep you yet." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You come to me once more. I will send you back, for that is my charge, but the Light is quiet when you are near." },
    { id = "g_default", text = "You have fallen, but your battle is not yet done. Rest a moment, and I will send you back." },
    { id = "g_back", when = { metBefore = true }, text = "Again you come to me. The valley is hungry, it seems." },
    { id = "g_enemy", when = { faction = "Horde" }, text = "You are not one of mine, wandering spirit. Seek your own guide." },
    { id = "yg_0", when = { race = "Human" }, text = "Peace, child. You fell bravely, and the Light has not finished with you." },
    { id = "yg_1", when = { class = "PRIEST" }, text = "You who walk with the Light should know me already. Be still, and you will rise." },
  },

  start = "hello",
  nodes = {
    q7_faces = {
      lines = { { id = "q7_faces_l", text = "Every one. A spirit has no use for forgetting, so I keep them all: the dwarf who laughed as he rose, the gnome who wept, the human who asked me to tell his mother he was well." } },
      choices = {
        { text = "Did you tell her?", next = "q7_faces2" },
        { text = "That's a heavy memory. Something else.", next = "BACK" },
      },
    },
    q7_faces2 = {
      lines = { { id = "q7_faces2_l", text = "I cannot leave this valley, and so I could not. But he rose and went back to the field, and when he fell for the last time, he came to me again and I told him his mother would know. That was a lie, and the Light forgave it, I think." } },
      choices = {
        { text = "That was a kindness, not a lie.", next = "BACK", reply = "Perhaps those are not always different things, child." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_snow = {
      lines = { { id = "q7_snow_l", text = "I feel none of its cold, though I remember what cold was. I stand a little to one side of the world, where the valley looks very different than it does to you." } },
      choices = {
        { text = "What does it look like from there?", next = "q7_snow2" },
        { text = "I'd rather not know. Something else.", next = "BACK" },
      },
    },
    q7_snow2 = {
      lines = { { id = "q7_snow2_l", text = "Crowded. The old dead of Alterac are still here, soldiers of a kingdom that betrayed its allies and was broken for it, and they watch the dwarves and orcs fight over their hills. They do not cheer for either side." } },
      choices = {
        { text = "Do they ever speak to you?", next = "BACK", reply = "Rarely, and only to ask whose banner flies now. I tell them, and they turn away." },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    w2_fallen = {
      lines = {
        { id = "w2_fallen_l", text = "Most say nothing. Some ask whether they won. A few ask whether it was worth it, and to those I give no answer, for I am not certain myself. I only tell them the snow is still falling, and that their friends are still fighting." },
      },
      choices = {
        { text = "Does anyone refuse to go back?", next = "w2_fallen2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w2_fallen2 = {
      lines = {
        { id = "w2_fallen2_l", text = "One, a young dwarf, who had died six times in one day. He asked to rest. I let him sit beside me until the horns sounded, and then he rose on his own. I did not have to send him. I think he only needed to be asked." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_who = {
      lines = {
        { id = "y_y_who", text = "Once I was a soldier, like you. I fell in another war, long before this one, and the Light asked me to stay a while between the worlds. I said yes, and I have not regretted it, though I have often grieved." },
      },
      choices = {
        { text = "Which war did you fall in?", next = "y_war" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_war = {
      lines = {
        { id = "y_y_war", text = "I no longer remember its name. I remember the cold, and a voice calling me back, and choosing not to go. Some memories the passage takes from you, and I think that was a kindness." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    y_tired = {
      lines = {
        { id = "y_y_tired", text = "Spirits do not tire, but they do grow heavy. Each soul I return carries a little of the valley's sorrow, and some of it stays with me. It is a small price for what I give back." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    y_enemy = {
      lines = {
        { id = "y_y_enemy", text = "I see the Horde guide across the valley sometimes, through the snow. We do not speak. We tend the same grim harvest from opposite fields, and I think we understand each other better than the living ever will." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    y_mercy = {
      lines = {
        { id = "y_y_mercy", text = "I could refuse to send you back. You would rest, then, and the war would go on without you. Some say returning the fallen only lengthens the killing. What do you believe?" },
      },
      choices = {
        { text = "Send me back. The fight is not finished.", next = "BACK", reply = "Then go, with the Light at your back. I will be here when you fall again.", fx = { align = { order = 1 } } },
        { text = "Perhaps the dead should be allowed to rest.", next = "BACK", reply = "A merciful thought. But the choice was never mine alone to make.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I guide the fallen of the Alliance back to the field. Death in this valley is not an ending, only a pause between one charge and the next." },
      },
      again = {
        { id = "h_again1", text = "Is there more you would know before you return to the field?" },
        { id = "h_again2", text = "The Light holds you here a little longer." },
      },
      choices = {
        { text = "What do you send us back for?", next = "b1" },
        { text = "What is it like, beyond?", next = "b2" },
        { text = "Who were you, before this?", next = "y_who" },
        { text = "Do you ever grow tired?", next = "y_tired" },
        { text = "Is there a guide for the other side?", next = "y_enemy" },
        { text = "Should the fallen be sent back at all?", next = "y_mercy" },
        { text = "Have you guided many back?", next = "BACK", when = { class = "PRIEST" }, reply = "As many as the snowflakes in this valley. Each one I remember, and each one I would spare if I could." },
        { text = "What do the fallen say to you, when they come?", next = "w2_fallen" },
        { text = "Do you remember the faces of those you send back?", next = "q7_faces" },
        { text = "The snow passes straight through you.", next = "q7_snow" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "It is not mine to deny. The battle calls, and the Light grants this mercy to those who fight for their homes." } },
      choices = {
        { text = "Is there a cost?", next = "b1_1" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "The body forgets, but the spirit remembers each death. Do not grow careless because you return." } },
      choices = {
        { text = "Send me back so I can kill again.", next = "BACK", reply = "Go, then, and may your anger serve you.", fx = { align = { light = -1 } } },
        { text = "Send me back to protect the others.", next = "BACK", reply = "Go, then, with the Light's blessing.", fx = { align = { light = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Quiet, and very cold, and full of those who wait. You need not see it yet." } },
      choices = {
        { text = "Will I see it someday?", next = "b2_1" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "Everyone does, in time. Not today, I think." } },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },

  topics = {
    death = { { id = "tp_ydeath", text = "Death in this valley is a door that swings both ways. I only keep it oiled." } },
    stormpike = { { id = "tp_ystormpike", text = "The Stormpike fight bravely. I have returned every one of them at least once." } },
    knows = { { id = "tp_knows", text = "Death, the fallen, and the long road back from both." } },
    _none = { { id = "tp_none", text = "That is a matter for the living." } },
  },
}

-- Commander Malgor: orc commander who guards the Frostwolf Graveyard.
P:NPC {
  key = "bg_malgor", id = 13152, name = "Commander Malgor", gender = "male",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "service",
  communities = { "frostwolf" }, temper = { "stern", "grim" }, values = { "loyal", "dutiful" },

  impression = {
    first = "A scarred orc who looks at the graveyard as if every stone were a soldier he lost.",
    third = "{name} spoke with Commander Malgor near the Frostwolf Graveyard.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You come back, and you are still fighting. Good, {class}; the Frostwolves need warriors like you." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. The clan has heard of you, and nothing good, so fight or go, but do not waste my time." },
    { id = "g_default", text = "You are here to fight, or you are here to die. Either way, you are welcome." },
    { id = "g_back", when = { metBefore = true }, text = "You come back. Good. The graveyard is full enough." },
    { id = "g_enemy", when = { faction = "Alliance" }, text = "Alliance. The graveyard has room for one more." },
    { id = "yg_0", when = { race = "Orc" }, text = "A Frostwolf warrior. Good. The graveyard needs living guards as much as dead ones." },
    { id = "yg_1", when = { race = "Scourge" }, text = "Forsaken. You know the graveyard better than any of us, I think. Stand here and watch." },
  },

  start = "hello",
  nodes = {
    q7_doom = {
      lines = { { id = "q7_doom_l", text = "Like standing behind a mountain that walks. He never asked a warrior to go where he had not been first, and when the Horde broke at Blackrock, he was the last to fall." } },
      choices = {
        { text = "And you saw him again, after the camps?", next = "q7_doom2" },
        { text = "A great warchief. Something else.", next = "BACK" },
      },
    },
    q7_doom2 = {
      lines = { { id = "q7_doom2_l", text = "Once, at Hillsbrad, when he fought beside Thrall to free us, and died there with a human spear in his back. Thrall wears his armour now and carries his hammer, and when I see the black plate, I still stand straighter." } },
      choices = {
        { text = "Then Doomhammer still leads the Horde, in a way.", next = "BACK", reply = "Yes. That is a good way to say it, and a true one." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_dead = {
      lines = { { id = "q7_dead_l", text = "A dead man, yes, and the clan is still deciding what it thinks of him. The dead commander at Tower Point holds his walls better than most orcs would, but he does not eat, and warriors do not trust a man who does not eat." } },
      choices = {
        { text = "Do you trust him?", next = "q7_dead2" },
        { text = "I trust the Dark Lady's people.", next = "BACK", reply = "Good. I trust him to hold Tower Point, and he has never once failed.", when = { race = "Scourge" } },
        { text = "Strange allies. Something else.", next = "BACK" },
      },
    },
    q7_dead2 = {
      lines = { { id = "q7_dead2_l", text = "I trust him to hold Tower Point, and he has never once failed. A graveyard keeper should not be afraid of the dead, so I have decided not to be, and I tell my warriors the same." } },
      choices = {
        { text = "A wise thing to tell them.", next = "BACK", reply = "It is easy to tell. It is harder to believe at night." },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    w2_buried = {
      lines = {
        { id = "w2_buried_l", text = "Frostwolves of the exile, first. The ones who came to Alterac with Durotan and died of the cold the first winter. We buried them deep, under stones, so the wolves would not dig them up. The new dead lie on top of them." },
      },
      choices = {
        { text = "Do the new dead know the old ones are there?", next = "w2_buried2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w2_buried2 = {
      lines = {
        { id = "w2_buried2_l", text = "The shamans say they do. They say when a warrior rises here, the old ones push him back to his feet. I do not know if that is true. But I have never seen a warrior rise from this ground and run from the fight." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    y_who = {
      lines = {
        { id = "y_y_who", text = "I fought in the Second War, under Doomhammer, and I was taken in the end like most of the Horde. When Thrall freed us, I came to the Frostwolves, because they were the only clan that had kept the old ways." },
      },
      choices = {
        { text = "A Frostwolf should meet the enemy face to face.", next = "BACK", reply = "Yes. Durotan's clan has always met its enemies openly, and we always will.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Attack the dwarves while they sleep; victory is victory.", next = "BACK", reply = "That is how the old Horde fought, with demon blood in its veins, and we are not that Horde.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "What were the old ways?", next = "y_old" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    y_old = {
      lines = {
        { id = "y_y_old", text = "The shamans, the spirits, the honour of the hunt. Before Gul'dan, before the warlocks, the orcs listened to the land. The Frostwolves never forgot. I came to them to remember what I had been." },
        { id = "y_y_old_v0", when = { race = "Orc" }, text = "You know them, {g:brother|sister}, or you should. The shamans, the spirits, the honour of the hunt. The Frostwolves kept them alive when the rest of us forgot." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_dead = {
      lines = {
        { id = "y_y_dead", text = "I have seen warriors rise in this graveyard many times, and I do not ask what it costs them. Some come back quieter, and some come back angrier. All of them come back, and that is what matters." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_scar = {
      lines = {
        { id = "y_y_scar", text = "Every scar on me has a name. This one is a footman from Stromgarde. This one is a dwarf of the Stormpike, three winters ago. This one is my own brother, when we were young and foolish. I keep them all." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_burn = {
      lines = {
        { id = "y_y_burn", text = "When we take a Stormpike graveyard, some warriors want to desecrate it, so the dwarves feel the loss. Others say leave the dead alone. What would you do?" },
      },
      choices = {
        { text = "Leave their dead alone. It is not honourable.", next = "BACK", reply = "Yes. That is the old way, and it is mine.", fx = { align = { honor = 1 } } },
        { text = "Desecrate it. Let the dwarves feel fear.", next = "BACK", reply = "Hm. That is how Blackhand's Horde fought. I do not like it, but I understand it.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Commander Malgor. I hold the Frostwolf Graveyard, and while I stand, our fallen warriors rise to fight again." },
      },
      again = {
        { id = "h_again1", text = "Say your piece, and then take your place among the stones." },
        { id = "h_again2", text = "The graveyard is quiet for now. Tell me what you need." },
      },
      choices = {
        { text = "Tell me about this graveyard.", next = "b1" },
        { text = "You look like you have seen many battles.", next = "b2" },
        { text = "How did you come to the Frostwolves?", next = "y_who" },
        { text = "What's it like, watching the dead return?", next = "y_dead" },
        { text = "Tell me about your scars.", next = "y_scar" },
        { text = "Should we respect the enemy's dead?", next = "y_burn" },
        { text = "I'm ready to fight.", next = "BACK", when = { class = "WARRIOR" }, reply = "Good. The dwarves come in waves. Stand in front, and I will stand beside you." },
        { text = "Who is buried in this graveyard?", next = "w2_buried" },
        { text = "What was Doomhammer like, to fight under?", next = "q7_doom" },
        { text = "The Forsaken fight beside the Frostwolves now.", next = "q7_dead" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "Lose it, and the keep stands alone. The dead must rise close to the keep, or the dwarves will reach Drek'Thar before our warriors can return." } },
      choices = {
        { text = "Will you hold it?", next = "b1_1" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "I will hold it until I fall, and then someone else will. That is the Frostwolf way." } },
      choices = {
        { text = "Crush every dwarf who comes near.", next = "BACK", reply = "Yes. Leave none standing.", fx = { align = { honor = -1 } } },
        { text = "Fight with honor, even here.", next = "BACK", reply = "Honor. Thrall would say the same.", fx = { align = { honor = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Too many. I fought at Hillsbrad when Thrall freed us, and I have fought ever since." } },
      choices = {
        { text = "What was that like?", next = "b2_1" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "Like breaking a chain you had forgotten you wore. I will never wear one again." } },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    doomhammer = { { id = "tp_ydoomhammer", text = "Orgrim Doomhammer was the greatest of us. I fought under him, and I still carry his name in my heart." } },
    graveyard = { { id = "tp_ygraveyard", text = "The Frostwolf Graveyard. While it stands, our dead rise close to the keep." } },
    knows = { { id = "tp_knows", text = "The graveyard, the keep, and the warriors who rise again to defend it." } },
    _none = { { id = "tp_none", text = "I do not know. Ask the shamans; they talk to the dead more than I do." } },
  },
}

-- East Frostwolf Warmaster: one of the four warmasters sworn to guard Drek'Thar, posted at East Frostwolf Tower.
P:NPC {
  key = "bg_east_fw_warmaster", id = 14772, name = "East Frostwolf Warmaster", gender = "male",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "service",
  communities = { "frostwolf" }, temper = { "fierce", "stern" }, values = { "loyal", "disciplined" },

  impression = {
    first = "A towering orc in heavy armor, who never takes his eyes from the north.",
    third = "{name} spoke with the East Frostwolf Warmaster.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return to East Frostwolf Tower, and I am glad. Stand with me, and the tower stands with us." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. The tower stands without you, so say what you came to say and get off my battlements." },
    { id = "g_default", text = "Warrior. East Frostwolf Tower stands, and so do I." },
    { id = "g_back", when = { metBefore = true }, text = "You live. Good. Every axe matters." },
    { id = "g_enemy", when = { faction = "Alliance" }, text = "Alliance. You will not reach Drek'Thar." },
    { id = "yg_0", when = { race = "Orc" }, text = "{g:Brother|Sister} of the clan. East Frostwolf Tower is yours as much as mine while you stand here." },
    { id = "yg_1", when = { race = "Scourge" }, text = "Forsaken. The cold does not touch you, which makes you a good tower guard. Stand watch with me." },
  },

  start = "hello",
  nodes = {
    q7_wife = {
      lines = { { id = "q7_wife_l", text = "She tends the wounded at the Frostwolf Relief Hut, below my tower. On the worst days I can see the smoke from her fires from the top of the stair, and I know she is working, and that is enough." } },
      choices = {
        { text = "Does she worry about you?", next = "q7_wife2" },
        { text = "Then you watch over her. Something else.", next = "BACK" },
      },
    },
    q7_wife2 = {
      lines = { { id = "q7_wife2_l", text = "She says she does not, because worry is wasted on a warmaster, and then she sends up a pot of stew with a grunt every night. The grunts tell me she watches them climb the whole way." } },
      choices = {
        { text = "That sounds like worry to me.", next = "BACK", reply = "It is. Neither of us will say so, and that is how we have stayed married." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_trail = {
      lines = { { id = "q7_trail_l", text = "Through the pines below the Relief Hut, where the snow drifts deep enough to hide a crawling dwarf. They have tried it four times, and I have seen them three of those times." } },
      choices = {
        { text = "And the fourth?", next = "q7_trail2" },
        { text = "Three of four. Something else.", next = "BACK" },
      },
    },
    q7_trail2 = {
      lines = { { id = "q7_trail2_l", text = "The fourth time, they reached the Relief Hut before the horn sounded, and the healers fought them off with pots and torches until we came down. Since then I keep a young scout in the pines every night, and he does not sleep either." } },
      choices = {
        { text = "The healers fought them off? Impressive.", next = "BACK", reply = "My wife broke a dwarf's nose with a ladle. The clan still tells it." },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    w2_view = {
      lines = {
        { id = "w2_view_l", text = "The whole eastern slope, down to the Relief Hut and the trees beyond. On a clear day I can see the smoke from Dun Baldar's chimneys. On a clear night I can count the Stormpike torches on the bridge and know how many will come." },
      },
      choices = {
        { text = "Do you sleep up there?", next = "w2_view2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w2_view2 = {
      lines = {
        { id = "w2_view2_l", text = "I sleep on the stair, with my axe across my knees. My wife says I have not slept in a bed since we came to the valley. She is right, and she has stopped asking me to come home at night. She brings my food to the tower instead." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    y_tower = {
      lines = {
        { id = "y_y_tower", text = "East Tower looks down the eastern slope, toward the Frostwolf Relief Hut. If the dwarves come by the eastern trail, I am the first to see them." },
      },
      choices = {
        { text = "A warmaster should die with the tower rather than abandon it.", next = "BACK", reply = "I swore that oath, and I will keep it to the last stone.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "When the tower falls, run and live to fight again.", next = "BACK", reply = "Some call that wisdom, but I could never look Drek'Thar in the eye again.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Who built the towers?", next = "y_built" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    y_built = {
      lines = {
        { id = "y_y_built", text = "The clan built them after the exile, stone by stone, when Drek'Thar saw that the mountain alone would not protect us. Each warmaster is sworn to one tower. I swore to mine before the clan, and I will die in it if I must." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_oath = {
      lines = {
        { id = "y_y_oath", text = "Drek'Thar is old and blind, but he sees further than any of us. He gave the Frostwolves back their spirit when Thrall came home. The oath means that while I live, no dwarf reaches him by my tower." },
        { id = "y_y_oath_v0", when = { race = "Tauren" }, text = "Drek'Thar is blind, but the spirits speak to him as they speak to your shamans, tauren. The oath means I am his eyes on this slope, and I do not close them." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    y_fall = {
      lines = {
        { id = "y_y_fall", text = "If the dwarves burn East Frostwolf Tower, they will be one step closer to Drek'Thar. Then I will fight where the ashes lie, because a warmaster who outlives his tower has nothing left to guard." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    y_retreat = {
      lines = {
        { id = "y_y_retreat", text = "Some say a warmaster should fall back to the keep and fight again beside Drek'Thar. Others say the oath is to the tower and nothing else. I have my answer. What is yours?" },
      },
      choices = {
        { text = "An oath is an oath. Hold the tower to the end.", next = "BACK", reply = "Yes. That is the Frostwolf way, and it is mine.", fx = { align = { honor = 1 } } },
        { text = "Fall back and live. Drek'Thar needs you more than stone.", next = "BACK", reply = "Hm. Wise, perhaps, but not honourable. I will think on it.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Drek'Thar has four warmasters, and East Frostwolf Tower is mine. While it holds, the elder's guard is strong." },
      },
      again = {
        { id = "h_again1", text = "My eyes stay on the north while you ask." },
        { id = "h_again2", text = "Drek'Thar's tower stands. I can spare you a moment." },
      },
      choices = {
        { text = "What if a warmaster falls?", next = "b1" },
        { text = "What do you think of Drek'Thar?", next = "b2" },
        { text = "Tell me about your tower.", next = "y_tower" },
        { text = "What does an oath to Drek'Thar mean?", next = "y_oath" },
        { text = "What happens if the tower falls?", next = "y_fall" },
        { text = "Should a warmaster ever retreat?", next = "y_retreat" },
        { text = "I'm Frostwolf born.", next = "BACK", when = { race = "Orc" }, reply = "Frostwolf born. You know the oath before I say it, so hold, and do not let the tower burn." },
        { text = "What can you see from the top of the tower?", next = "w2_view" },
        { text = "You mentioned your wife. Is she here in the valley?", next = "q7_wife" },
        { text = "How would the dwarves come by the eastern trail?", next = "q7_trail" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "When the dwarves come for Drek'Thar, the warmasters fight beside him. Kill us first, and he fights alone. The dwarves know it, and so do we." } },
      choices = {
        { text = "What if your tower falls?", next = "b1_1" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Then I fight harder, and the dwarves pay for every stone they take." } },
      choices = {
        { text = "Kill every dwarf who reaches the keep.", next = "BACK", reply = "Yes. None will leave alive.", fx = { align = { honor = -1 } } },
        { text = "Hold the line and fight with honor.", next = "BACK", reply = "Honor is strength. I agree.", fx = { align = { honor = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "He is old, and blind, and wiser than any orc I have known. He sees with the spirits, and they do not lie." } },
      choices = {
        { text = "Would you die for him?", next = "b2_1" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "Without hesitation. That is why I am here." } },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },

  topics = {
    drekthar = { { id = "tp_ydrekthar", text = "Drek'Thar is the elder shaman of the Frostwolves. He raised Thrall's people back from despair, and he will not fall while we stand." } },
    towers = { { id = "tp_ytowers", text = "Four towers, four warmasters. If they all burn, the dwarves will reach the keep, and then we fight in the snow." } },
    knows = { { id = "tp_knows", text = "East Frostwolf Tower, the warmasters, and the oath that binds us to Drek'Thar." } },
    _none = { { id = "tp_none", text = "I do not know. My knowledge stops at the bottom of this tower's stair." } },
  },
}

-- West Frostwolf Warmaster: one of the four warmasters sworn to guard Drek'Thar, posted at West Frostwolf Tower.
P:NPC {
  key = "bg_west_fw_warmaster", id = 14777, name = "West Frostwolf Warmaster", gender = "male",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "service",
  communities = { "frostwolf" }, temper = { "fierce", "stern" }, values = { "loyal", "disciplined" },

  impression = {
    first = "A towering orc in heavy armor, who never takes his eyes from the north.",
    third = "{name} spoke with the West Frostwolf Warmaster.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You come back to the west tower. Good, because the Stormpike have been testing the gate all morning." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. The west tower has trouble enough without you, so say your piece and be gone." },
    { id = "g_default", text = "Warrior. West Frostwolf Tower stands, and it will stand while I hold it." },
    { id = "g_back", when = { metBefore = true }, text = "You come back. Good. The west gate needs every axe the clan can spare." },
    { id = "g_enemy", when = { faction = "Alliance" }, text = "Alliance. The west tower is the last thing you will see before the keep, and you will not see the keep." },
    { id = "yg_0", when = { race = "Orc" }, text = "{g:Brother|Sister} of the clan. West Frostwolf Tower is yours as much as mine while you stand here." },
    { id = "yg_1", when = { race = "Scourge" }, text = "Forsaken. The cliff wind cannot chill you, which makes you better on these walls than most orcs. Watch the path with me." },
  },

  start = "hello",
  nodes = {
    q7_rope = {
      lines = { { id = "q7_rope_l", text = "We cut them down and send them to Rarck in the village, who sells them back to our own warriors. Dwarven rope is better than ours, and so half the Frostwolves in this valley climb with Stormpike hemp." } },
      choices = {
        { text = "Do the dwarves know?", next = "q7_rope2" },
        { text = "A useful harvest. Something else.", next = "BACK" },
      },
    },
    q7_rope2 = {
      lines = { { id = "q7_rope2_l", text = "They must, because now their ropes are marked with a red thread. I think they hope to shame us when they find their own rope on a dead orc, but a Frostwolf does not shame so easily over hemp." } },
      choices = {
        { text = "Their loss is our gain.", next = "BACK", reply = "Yes. Bring me any rope you find, red thread or not." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_wind = {
      lines = { { id = "q7_wind_l", text = "Anything but a gryphon, and it is my best sentry. It carries the sound of the cliff up to the tower, so I hear iron spikes biting stone long before I see who is hammering them." } },
      choices = {
        { text = "You can hear them over the wind?", next = "q7_wind2" },
        { text = "I'll listen for it. Something else.", next = "BACK" },
      },
    },
    q7_wind2 = {
      lines = { { id = "q7_wind2_l", text = "After eight winters, yes. Wind howls high and spikes ring sharp, and a dwarf who swears when he slips has a voice like a falling rock. I have learned more Dwarvish curses from that cliff than any orc should know." } },
      choices = {
        { text = "Teach me one.", next = "BACK", reply = "No. Some of them would make a peon blush, and peons do not blush." },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    w2_gate = {
      lines = {
        { id = "w2_gate_l", text = "Small parties, at dawn, up the cliff path the dwarves think we do not know. They come with ropes and rifles, and I let them climb halfway before I drop stones on them. They have not learned yet. I hope they never do." },
      },
      choices = {
        { text = "You let them climb halfway first?", next = "w2_gate2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w2_gate2 = {
      lines = {
        { id = "w2_gate2_l", text = "Cruel? No. I am a warmaster. At halfway the path is narrowest and the fall is longest. A dwarf who falls from the top walks away cursing; a dwarf who falls from halfway does not walk again." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    y_tower = {
      lines = {
        { id = "y_y_tower", text = "West Tower watches the western cliffs. The dwarves think the cliffs protect our flank. They are wrong; the cliffs only hide them until it is too late." },
      },
      choices = {
        { text = "The towers stand because each warrior trusts the next.", next = "BACK", reply = "Yes. One coward on the wall and the whole tower falls, so we keep faith.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Trust nobody on the wall; look after yourself first.", next = "BACK", reply = "You will die alone on the wall, and nobody will carry your body home.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Who built the towers?", next = "y_built" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    y_built = {
      lines = {
        { id = "y_y_built", text = "Raised stone by stone after the exile, when Drek'Thar knew the mountains were not enough. Each warmaster swore to one tower before the clan. I swore to the west, where the wind is worst, and I will not leave it." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_oath = {
      lines = {
        { id = "y_y_oath", text = "Drek'Thar cannot see the dwarves, but he sees through them. He woke the clan's spirit when Thrall returned from the camps. My oath means no Stormpike passes the west tower while I breathe." },
        { id = "y_y_oath_v0", when = { race = "Tauren" }, text = "Drek'Thar is blind, tauren, but your shamans would know how the spirits guide him. My oath makes me his eyes on the western cliffs, and I have not blinked since I took it." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    y_fall = {
      lines = {
        { id = "y_y_fall", text = "If the dwarves burn West Frostwolf Tower, they will be one step closer to Drek'Thar. Then I will fight where the ashes lie, because a warmaster who outlives his tower has nothing left to guard." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_retreat = {
      lines = {
        { id = "y_y_retreat", text = "Some warmasters say we should fall back to the keep when the tower is lost, and fight beside Drek'Thar. Others say the tower is the oath, and nothing else matters. I know my answer. What is yours?" },
      },
      choices = {
        { text = "An oath is an oath. Hold the tower to the end.", next = "BACK", reply = "Yes. The oath is the tower, and the tower is the oath.", fx = { align = { honor = 1 } } },
        { text = "Fall back and live. Drek'Thar needs you more than stone.", next = "BACK", reply = "Sensible, perhaps. Not honourable. But I will remember you said it.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am the West Frostwolf Warmaster, one of the four who stand with Drek'Thar. While West Frostwolf Tower holds, the elder's guard is strong." },
      },
      again = {
        { id = "h_again1", text = "Be brief, and then let me watch the cliff path." },
        { id = "h_again2", text = "My blade is sheathed for now, so talk." },
      },
      choices = {
        { text = "Why do the warmasters matter?", next = "b1" },
        { text = "What do you think of Drek'Thar?", next = "b2" },
        { text = "Tell me about your tower.", next = "y_tower" },
        { text = "What does an oath to Drek'Thar mean?", next = "y_oath" },
        { text = "What happens if the tower falls?", next = "y_fall" },
        { text = "Should a warmaster ever retreat?", next = "y_retreat" },
        { text = "I'm Frostwolf born.", next = "BACK", when = { race = "Orc" }, reply = "Frostwolf born, and you know the oath already, {g:brother|sister}. Hold the west gate, and do not let it fall." },
        { text = "How do the dwarves test the west gate?", next = "w2_gate" },
        { text = "What do you do with the dwarves' ropes after they fall?", next = "q7_rope" },
        { text = "That cliff wind never stops howling.", next = "q7_wind" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "When the Stormpike come for Drek'Thar, the four of us stand at his side. Kill the warmasters and he fights alone. The dwarves have learned that, and so have we." } },
      choices = {
        { text = "What if your tower falls?", next = "b1_1" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Then I fight on the cliffs instead, and every dwarf who wants the tower pays in blood for each stone." } },
      choices = {
        { text = "Kill every dwarf who reaches the keep.", next = "BACK", reply = "Yes. None who reach the keep leave it.", fx = { align = { honor = -1 } } },
        { text = "Hold the line and fight with honor.", next = "BACK", reply = "Honour makes the arm strong. You speak well.", fx = { align = { honor = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Old, blind and wiser than any chieftain I have served. He listens to the spirits, and they have never lied to him in my lifetime." } },
      choices = {
        { text = "Would you die for him?", next = "b2_1" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "Gladly. That is why I hold the west, and not some easier wall." } },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },

  topics = {
    drekthar = { { id = "tp_ydrekthar", text = "Drek'Thar, elder shaman of the clan. He gave Thrall's people their spirits back, and he will not fall while the west tower stands." } },
    towers = { { id = "tp_ytowers", text = "Four towers and four warmasters. Burn all four, and the dwarves will be at the keep, and then we fight in the snow with our teeth." } },
    knows = { { id = "tp_knows", text = "West Frostwolf Tower, the warmasters, and the oath that binds us to Drek'Thar." } },
    _none = { { id = "tp_none", text = "A warmaster wouldn't know that. Ask the shamans." } },
  },
}

-- Iceblood Warmaster: one of the four warmasters sworn to guard Drek'Thar, posted at Iceblood Tower.
P:NPC {
  key = "bg_iceblood_warmaster", id = 14773, name = "Iceblood Warmaster", gender = "male",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "service",
  communities = { "frostwolf" }, temper = { "fierce", "stern" }, values = { "loyal", "disciplined" },

  impression = {
    first = "A towering orc in heavy armor, who never takes his eyes from the north.",
    third = "{name} spoke with the Iceblood Warmaster.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return to Iceblood. The cold is bitter up here, but I am glad to see a warrior I can trust." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Iceblood is cold enough without your company, so speak quickly and go." },
    { id = "g_default", text = "Warrior. Iceblood Tower stands. So long as I live, it will." },
    { id = "g_back", when = { metBefore = true }, text = "You come back to Iceblood. Good. The dwarves come here first, and they need to meet every axe." },
    { id = "g_enemy", when = { faction = "Alliance" }, text = "Alliance. You have reached the heart of the valley, and here your march ends." },
    { id = "yg_0", when = { race = "Orc" }, text = "{g:Brother|Sister} of the clan. Iceblood Tower is yours as much as mine while you stand here." },
    { id = "yg_1", when = { race = "Scourge" }, text = "Forsaken. The cold that kills my warriors cannot touch you. Stand the night watch with me; you will last it better." },
  },

  start = "hello",
  nodes = {
    q7_galv = {
      lines = { { id = "q7_galv_l", text = "Galvangar holds the Iceblood Garrison beside my tower, and he is the loudest orc in the south valley after Mulverick. He has sworn to bring Captain Stonehearth's head to Drek'Thar, and he swears it again every morning." } },
      choices = {
        { text = "Has he come close?", next = "q7_galv2" },
        { text = "Loud orcs everywhere. Something else.", next = "BACK" },
      },
    },
    q7_galv2 = {
      lines = { { id = "q7_galv2_l", text = "Twice, and both times she froze him to the road and he had to be chipped free. He says it only makes him angrier, and the dwarves say the same thing about her, so I think those two will meet in the middle one day and the valley will hold its breath." } },
      choices = {
        { text = "My coin is on Galvangar.", next = "BACK", reply = "Good. Tell him so; it will make his morning." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_fire = {
      lines = { { id = "q7_fire_l", text = "A brazier at every corner of the tower, and stories around them at night. The trolls tell the best ones, about sea witches and the Echo Isles, and the young grunts listen as if the warm sea were a place they could walk to." } },
      choices = {
        { text = "What story do you tell?", next = "q7_fire2" },
        { text = "Stories and fire. Something else.", next = "BACK" },
      },
    },
    q7_fire2 = {
      lines = { { id = "q7_fire2_l", text = "Only one, of the first winter, when the warriors held this tower until their blood froze. The young ones hate it, because it is cold, and they ask for it anyway, because it is ours." } },
      choices = {
        { text = "Some stories should be told cold.", next = "BACK", reply = "Yes. Iceblood is that kind of place." },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    w2_cold = {
      lines = {
        { id = "w2_cold_l", text = "I do not. Nobody does. Iceblood is named for the warriors who held it the first winter, and whose blood froze in their veins while they stood. We carve their names on the inner wall. There is room for mine." },
      },
      choices = {
        { text = "Is that a promise or a fear?", next = "w2_cold2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    w2_cold2 = {
      lines = {
        { id = "w2_cold2_l", text = "Neither. It is a fact, the way the cold is a fact. Iceblood is the first tower the dwarves strike and the last they forget. Whoever holds it will be carved on the wall one day. I only want it to be a long day from now." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_tower = {
      lines = {
        { id = "y_y_tower", text = "Iceblood stands at the heart of the valley, beside the garrison. It is the first tower the dwarves reach, and the last one they forget." },
      },
      choices = {
        { text = "Iceblood should be held with honour, not with cruelty.", next = "BACK", reply = "Thrall would say so, and Drek'Thar, and I will keep it here.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Hang captured dwarves from the tower to warn the rest.", next = "BACK", reply = "Blackrock work, not Frostwolf. Never say it here again.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Who built the towers?", next = "y_built" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_built = {
      lines = {
        { id = "y_y_built", text = "The clan raised them after the exile, one stone at a time, when Drek'Thar saw the mountain would not shield us alone. Each warmaster swore to one tower. I swore to Iceblood, where the dwarves strike first." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    y_oath = {
      lines = {
        { id = "y_y_oath", text = "Drek'Thar is blind, but he sees the shape of things to come. He gave the clan back its pride when Thrall came home. While I hold Iceblood, the dwarves must pay for every step toward him." },
        { id = "y_y_oath_v0", when = { race = "Tauren" }, text = "Drek'Thar is blind, tauren, and the spirits are his eyes, as your own shamans would understand. I am his eyes too, here in the cold, and they do not close." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    y_fall = {
      lines = {
        { id = "y_y_fall", text = "If the dwarves burn Iceblood Tower, they will be one step closer to Drek'Thar. Then I will fight where the ashes lie, because a warmaster who outlives his tower has nothing left to guard." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    y_retreat = {
      lines = {
        { id = "y_y_retreat", text = "Some warmasters say we should fall back to the keep and fight beside the elder when a tower falls. Others say the oath binds us to the stone. I know what I will do. What would you do?" },
      },
      choices = {
        { text = "An oath is an oath. Hold the tower to the end.", next = "BACK", reply = "Yes. Iceblood's dead never fell back, and I will not be the first.", fx = { align = { honor = 1 } } },
        { text = "Fall back and live. Drek'Thar needs you more than stone.", next = "BACK", reply = "Perhaps that is wisdom. It is not the Iceblood way. I will think on it, in the cold.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Iceblood Tower is my charge, one of four that guard Drek'Thar. While it holds, the elder's guard is strong." },
      },
      again = {
        { id = "h_again1", text = "The cold steals words if you leave them in the air too long, so ask quickly." },
        { id = "h_again2", text = "Iceblood is cold, so be brief." },
      },
      choices = {
        { text = "Do the warmasters matter so much?", next = "b1" },
        { text = "What do you think of Drek'Thar?", next = "b2" },
        { text = "Tell me about your tower.", next = "y_tower" },
        { text = "What does an oath to Drek'Thar mean?", next = "y_oath" },
        { text = "What happens if the tower falls?", next = "y_fall" },
        { text = "Should a warmaster ever retreat?", next = "y_retreat" },
        { text = "I'm Frostwolf born.", next = "BACK", when = { race = "Orc" }, reply = "Lok'tar, {g:brother|sister}. You need no oath from me. Hold Iceblood, and add your name to the wall only when you must." },
        { text = "How do you stand the cold up here?", next = "w2_cold" },
        { text = "What's Captain Galvangar like?", next = "q7_galv" },
        { text = "How do you keep your warriors' spirits up in this cold?", next = "q7_fire" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "When the Stormpike come for Drek'Thar, the four warmasters stand beside him. Kill us and he stands alone. The dwarves know it, and I know it better." } },
      choices = {
        { text = "What if your tower falls?", next = "b1_1" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Then I fight in the ruins, and the dwarves will find that Iceblood is still cold enough to kill them." } },
      choices = {
        { text = "Kill every dwarf who reaches the keep.", next = "BACK", reply = "Yes. None will leave the keep alive.", fx = { align = { honor = -1 } } },
        { text = "Hold the line and fight with honor.", next = "BACK", reply = "Honour is strength, and it keeps the blood warm. I agree.", fx = { align = { honor = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Old and blind, and wiser than all of us. He sees with the spirits, and they have never once lied to him." } },
      choices = {
        { text = "Would you die for him?", next = "b2_1" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "Without a breath of doubt. The names on the wall say the same." } },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },

  topics = {
    drekthar = { { id = "tp_ydrekthar", text = "Drek'Thar, the elder shaman. He lifted Thrall's people out of despair, and while Iceblood holds, he will not fall." } },
    towers = { { id = "tp_ytowers", text = "Four towers, four warmasters. If all four burn, the dwarves reach the keep, and we fight them in the snow at Drek'Thar's door." } },
    knows = { { id = "tp_knows", text = "Iceblood Tower, the warmasters, and the oath that binds us to Drek'Thar." } },
    _none = { { id = "tp_none", text = "That I cannot tell you. Ask someone who has been warm this winter." } },
  },
}

-- Tower Point Warmaster: one of the four warmasters sworn to guard Drek'Thar, posted at Tower Point.
P:NPC {
  key = "bg_tower_point_warmaster", id = 14776, name = "Tower Point Warmaster", gender = "male",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "service",
  communities = { "frostwolf" }, temper = { "fierce", "stern" }, values = { "loyal", "disciplined" },

  impression = {
    first = "A towering orc in heavy armor, who never takes his eyes from the north.",
    third = "{name} spoke with the Tower Point Warmaster.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You come back to Tower Point. Good, because I need every axe, and yours is one I trust." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Tower Point does not need you, so stay off the stairs and out of my way." },
    { id = "g_default", text = "Warrior. Tower Point stands, and I stand with it." },
    { id = "g_back", when = { metBefore = true }, text = "You come back. Good. Tower Point needs warriors who do not run." },
    { id = "g_enemy", when = { faction = "Alliance" }, text = "Alliance. You will not reach the graveyard road, and you will not reach Drek'Thar." },
    { id = "yg_0", when = { race = "Orc" }, text = "{g:Brother|Sister} of the clan. Tower Point is yours as much as mine while you stand here." },
    { id = "yg_1", when = { race = "Scourge" }, text = "Forsaken. You have risen from a grave yourself, so you know why I guard this road. Stand with me." },
  },

  start = "hello",
  nodes = {
    q7_philips = {
      lines = { { id = "q7_philips_l", text = "He holds Tower Point with me, and he does not sleep, which means I sleep a little more than the other warmasters. At first the grunts called him the walking grave, but he has never once stepped back from the wall." } },
      choices = {
        { text = "So you trust him now?", next = "q7_philips2" },
        { text = "Good to know. Something else.", next = "BACK" },
      },
    },
    q7_philips2 = {
      lines = { { id = "q7_philips2_l", text = "I trust what he does. What he thinks, I do not know, and he does not tell. He has a brother among the Stormpike, and when the dwarves come, I have seen him look for one face in their lines, and I do not ask why." } },
      choices = {
        { text = "Some questions shouldn't be asked.", next = "BACK", reply = "Yes. A warmaster learns that, or he does not stay a warmaster." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_stair = {
      lines = { { id = "q7_stair_l", text = "Every warrior who rises at the graveyard and runs back to the fight passes this tower, and many of them climb it. A stone does not care how many times a warrior has died, only how many times he has stepped on it." } },
      choices = {
        { text = "How many times have you died here?", next = "q7_stair2" },
        { text = "A lot of feet. Something else.", next = "BACK" },
      },
    },
    q7_stair2 = {
      lines = { { id = "q7_stair2_l", text = "I stopped counting at thirty. The spirits send me back, and each time I come up those steps a little slower, but I come up them, and that is the whole of the oath." } },
      choices = {
        { text = "Then you've kept it thirty times.", next = "BACK", reply = "More. And I will keep it again tonight, if the dwarves come." },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    w2_road = {
      lines = {
        { id = "w2_road_l", text = "Every warrior who falls in the north of the valley rises at the Frostwolf Graveyard and runs back down this road. The last time the dwarves held Tower Point, they shot our dead as they rose, and I will not see that again." },
      },
      choices = {
        { text = "You've seen it before?", next = "w2_road2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w2_road2 = {
      lines = {
        { id = "w2_road2_l", text = "Last winter. The tower fell for half a day, and the dwarves stood on my walls and shot warriors as they came up from the graves. Some died three times before they reached the road. We took the tower back that night with axes, and I did not spare anyone." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_tower = {
      lines = {
        { id = "y_y_tower", text = "Tower Point watches the road to the Frostwolf Graveyard. When it falls, the dwarves can bring their dead back closer to our village, and that is a shame I will not allow." },
      },
      choices = {
        { text = "Let both sides carry away their wounded in peace.", next = "BACK", reply = "An old custom, and a good one, though the dwarves rarely remember it.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Strike them while they carry their wounded away.", next = "BACK", reply = "There is no honour in that, and the ancestors would turn their backs on us.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Who built the towers?", next = "y_built" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    y_built = {
      lines = {
        { id = "y_y_built", text = "The clan built them after the exile, stone on stone, when Drek'Thar saw the mountain alone would not keep us. Each warmaster swore to one tower. I swore to Tower Point, and to the road behind it." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    y_oath = {
      lines = {
        { id = "y_y_oath", text = "Drek'Thar is blind, and he sees more than any warrior with two eyes. He gave the clan its spirit back. My oath means no dwarf reaches him by this road, and no dwarf stands on my walls again." },
        { id = "y_y_oath_v0", when = { race = "Tauren" }, text = "Drek'Thar is blind, tauren, but the spirits guide him, as they guide your shamans. I keep his road open, and the spirits keep him." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    y_fall = {
      lines = {
        { id = "y_y_fall", text = "If the dwarves burn Tower Point, they will be one step closer to Drek'Thar. Then I will fight where the ashes lie, because a warmaster who outlives his tower has nothing left to guard." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_retreat = {
      lines = {
        { id = "y_y_retreat", text = "Some warmasters say fall back to the keep when the tower is lost. Others say the oath binds us to the stone. I hold the road; I know my answer. Tell me yours." },
      },
      choices = {
        { text = "An oath is an oath. Hold the tower to the end.", next = "BACK", reply = "Yes. The road stays ours, or I lie on it.", fx = { align = { honor = 1 } } },
        { text = "Fall back and live. Drek'Thar needs you more than stone.", next = "BACK", reply = "Wise, maybe, but the road would be lost. I will not take that path.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am the Tower Point Warmaster, one of the four who stand with Drek'Thar. While Tower Point holds, the elder's guard is strong." },
      },
      again = {
        { id = "h_again1", text = "Give me your question, and then take your place on the stairs." },
        { id = "h_again2", text = "The stairs will wait a moment more." },
      },
      choices = {
        { text = "Why do the warmasters matter?", next = "b1" },
        { text = "What do you think of Drek'Thar?", next = "b2" },
        { text = "Tell me about your tower.", next = "y_tower" },
        { text = "What does an oath to Drek'Thar mean?", next = "y_oath" },
        { text = "What happens if the tower falls?", next = "y_fall" },
        { text = "Should a warmaster ever retreat?", next = "y_retreat" },
        { text = "I'm Frostwolf born.", next = "BACK", when = { race = "Orc" }, reply = "The clan's own blood. Hold Tower Point, {g:brother|sister}, and let none of our dead be shot as they rise." },
        { text = "Is the road to the graveyard really worth all this?", next = "w2_road" },
        { text = "What do you think of Commander Philips, the Forsaken?", next = "q7_philips" },
        { text = "These stair steps are worn deep already.", next = "q7_stair" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "When the dwarves come for Drek'Thar, we four stand with him. Kill us and the elder fights alone. They know it, and they come for us first." } },
      choices = {
        { text = "What if your tower falls?", next = "b1_1" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Then I fight on the road, and the dwarves will not walk it without paying." } },
      choices = {
        { text = "Kill every dwarf who reaches the keep.", next = "BACK", reply = "Yes. Not one of them leaves.", fx = { align = { honor = -1 } } },
        { text = "Hold the line and fight with honor.", next = "BACK", reply = "Honour is strength. You and I agree on that.", fx = { align = { honor = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Old, blind and wise beyond any orc I have known. The spirits speak through him, and they have never lied." } },
      choices = {
        { text = "Would you die for him?", next = "b2_1" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "Without question. That is why I stand on this road." } },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    drekthar = { { id = "tp_ydrekthar", text = "Drek'Thar, elder shaman of the Frostwolves. He raised the clan from despair, and he will not fall while Tower Point holds his road." } },
    towers = { { id = "tp_ytowers", text = "Four towers, four warmasters. If all four burn, the dwarves reach the keep, and we fight them in the snow with whatever is left." } },
    knows = { { id = "tp_knows", text = "Tower Point, the warmasters, and the oath that binds us to Drek'Thar." } },
    _none = { { id = "tp_none", text = "That is beyond me. Ask the shamans; I know only the road and the tower." } },
  },
}

-- Grelkor: Frostwolf smithing supplies vendor in Frostwolf Village.
P:NPC {
  key = "bg_grelkor", id = 3343, name = "Grelkor", title = "Blacksmithing Supplies", gender = "male",
  bible = "bibles/alterac_valley.md", role = "vendor", tier = "service",
  communities = { "frostwolf" }, temper = { "practical", "blunt" }, values = { "thrifty", "loyal" },

  impression = {
    first = "A thick-armed orc who sells coal and flux and complains about both.",
    third = "{name} traded with Grelkor in Frostwolf Village.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return, and the forge is hot. I am glad to sell good iron to a warrior the clan trusts." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. I will sell you supplies because the clan needs its smiths, not because I want your coin." },
    { id = "g_default", text = "You need supplies? I have them, if you have the coin." },
    { id = "g_back", when = { metBefore = true }, text = "Welcome back. I have restocked since you left." },
    { id = "g_enemy", when = { faction = "Alliance" }, text = "Alliance? I do not sell to the enemy. Leave." },
    { id = "yg_0", when = { race = "Orc" }, text = "{g:Brother|Sister}. Look over my stall. For the clan, I give a fair price." },
    { id = "yg_1", when = { race = "Troll" }, text = "Darkspear. You came a long way to buy iron in the snow." },
  },

  start = "hello",
  nodes = {
    q7_iron = {
      lines = { { id = "q7_iron_l", text = "Irondeep, and it hurts me to say it, because the dwarves dug it. Coldtooth iron is kobold work, full of slag and rock, and it thuds when you drop it, but Irondeep rings like a bell." } },
      choices = {
        { text = "So Voggah's stolen crates are worth the trouble.", next = "q7_iron2" },
        { text = "Ringing iron. Something else.", next = "BACK" },
      },
    },
    q7_iron2 = {
      lines = { { id = "q7_iron2_l", text = "Every one. They come to my stall before they go to Regzar, and I drop every bar to hear it. Voggah stands over me while I do it and growls if I set any aside, because he thinks I am insulting his raid." } },
      choices = {
        { text = "Are you?", next = "BACK", reply = "Sometimes. A thief should steal better iron, if he wants my praise." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_axe = {
      lines = { { id = "q7_axe_l", text = "Regzar made it in the exile, his first axe, from iron we pulled out of a dwarven cart in the snow. It is ugly and it is heavy, and it killed eleven Stormpike before my hands grew too slow." } },
      choices = {
        { text = "What made him give it to you?", next = "q7_axe2" },
        { text = "An axe with a history. Something else.", next = "BACK" },
      },
    },
    q7_axe2 = {
      lines = { { id = "q7_axe2_l", text = "He did not give it. I bought it, the day he sent me from the anvil, with the only silver I had. He laughed and said I had paid too much for bad work, and I said it was the best work I had ever seen, and he has never laughed at me since." } },
      choices = {
        { text = "You chose well.", next = "BACK", reply = "I did. Regzar will tell you I did not, but he still looks at it when he comes by." },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    w2_regzar = {
      lines = {
        { id = "w2_regzar_l", text = "To know good iron by the sound it makes when it is dropped. Bad iron thuds. Good iron rings. I cannot shape it well, but I can tell you which bar will make a blade and which will make a doorstop, and I am never wrong." },
      },
      choices = {
        { text = "Does Regzar trust your judgement?", next = "w2_regzar2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w2_regzar2 = {
      lines = {
        { id = "w2_regzar2_l", text = "He drops every bar I sell him, to check. Then he buys it, without a word. That is how a smith says thank you. I have stopped waiting for him to say it any other way." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    y_hist = {
      lines = {
        { id = "y_y_hist", text = "I was apprenticed to Regzar the smith when I was young. My hands were too slow for the anvil, he said, but quick enough for counting. So now I sell him his iron, and he complains about my prices." },
      },
      choices = {
        { text = "Good iron for good warriors, sold at an honest price.", next = "BACK", reply = "Yes. A Frostwolf smith does not cheat the clan, and I do not cheat you.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Sell the cracked bars to the young grunts; they won't know.", next = "BACK", reply = "They will know when the blade breaks in battle, and so will I. Never.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Do you miss fighting?", next = "y_fight" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    y_fight = {
      lines = {
        { id = "y_y_fight", text = "I fought before the exile ended, when the clan had nothing but snow and hunger. Now my axe hangs above my stall, and I fight with prices. Some days I miss the axe. Some days I do not." },
        { id = "y_y_fight_v0", when = { race = "Orc" }, text = "You know what the exile was, {g:brother|sister}. I fought then, with nothing. Now my axe hangs on the wall, and some days I miss it." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_worry = {
      lines = {
        { id = "y_y_worry", text = "Iron. Without the mines, there is no iron, and without iron, Regzar's forge goes cold. When the dwarves hold both mines, I sell scraps and promises." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    y_secret = {
      lines = {
        { id = "y_y_secret", text = "Regzar pretends he does not need me, but every night he comes to count what is left on my shelves. He worries more than he shows. He will not hear that from me, and he will not hear it from you." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    y_stance = {
      lines = {
        { id = "y_y_stance", text = "Some say I should give supplies free to the warriors of the clan, and charge only outsiders. Others say a fair price keeps the stall alive. What do you think?" },
      },
      choices = {
        { text = "Give to the clan freely. The Frostwolves come first.", next = "BACK", reply = "The old way, yes. I will think on it, and Regzar will shout.", fx = { align = { honor = 1 } } },
        { text = "A fair price is fair. Charge everyone the same.", next = "BACK", reply = "I trade the same way. The clan respects a trader who does not cheat.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Grelkor, and I sell smithing supplies to the Frostwolves. It is not glorious work, but a warrior with an empty pack is a dead warrior." },
      },
      again = {
        { id = "h_again1", text = "The coal will not sell itself, and Regzar wants more by nightfall. Speak." },
        { id = "h_again2", text = "The forge is hot and my ears are open." },
      },
      choices = {
        { text = "Who uses your supplies?", next = "b1" },
        { text = "Do you fight too?", next = "b2" },
        { text = "How did you come to this stall?", next = "y_hist" },
        { text = "What worries you?", next = "y_worry" },
        { text = "Tell me something about the village.", next = "y_secret" },
        { text = "Should you charge the clan?", next = "y_stance" },
        { text = "I know the forge.", next = "BACK", when = { class = "WARRIOR" }, reply = "You know good iron from bad, then. Look closely at mine; it is good." },
        { text = "What did Regzar teach you before he sent you away?", next = "w2_regzar" },
        { text = "Whose iron is better, Irondeep's or Coldtooth's?", next = "q7_iron" },
        { text = "That axe above your stall has seen hard use.", next = "q7_axe" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "Regzar, mostly, and any warrior who thinks he can fix his own axe. Most cannot." } },
      choices = {
        { text = "Is business good?", next = "b1_1" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Business is steady, and in a war, that is enough. When it stops, the clan has lost." } },
      choices = {
        { text = "Charge the weak ones double.", next = "BACK", reply = "Ha! You think like a goblin.", fx = { align = { order = -1 } } },
        { text = "Fair prices for every warrior.", next = "BACK", reply = "Yes. The clan comes first.", fx = { align = { order = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "When the dwarves reach the village, yes. Every Frostwolf fights when the clan is threatened." } },
      choices = {
        { text = "Have they ever reached the village?", next = "b2_1" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "Once or twice, and they did not leave it alive." } },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    regzar = { { id = "tp_yregzar", text = "Regzar is the clan's smith. His temper is hot and his steel is strong." } },
    iron = { { id = "tp_yiron", text = "Good iron comes from the mines. Bad iron comes from the dwarves' leftovers." } },
    knows = { { id = "tp_knows", text = "My stock, my prices, and who in the village owes me." } },
    _none = { { id = "tp_none", text = "I do not know that. Ask Regzar; he thinks he knows everything worth knowing." } },
  },
}

-- Rarck: Frostwolf general goods vendor in Frostwolf Village.
P:NPC {
  key = "bg_rarck", id = 3625, name = "Rarck", title = "General Goods", gender = "male",
  bible = "bibles/alterac_valley.md", role = "vendor", tier = "service",
  communities = { "frostwolf" }, temper = { "practical", "blunt" }, values = { "thrifty", "loyal" },

  impression = {
    first = "A practical orc who sells rope, bags and anything else a warrior forgets.",
    third = "{name} traded with Rarck in Frostwolf Village.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You come back! Good, I have rope and torches and furs, and all of it is yours for honest coin." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Buy what you need quickly, because I would rather stand in the snow than stand here with you." },
    { id = "g_default", text = "You need rope? Torches? Furs? I have all three, and fair coin buys them." },
    { id = "g_back", when = { metBefore = true }, text = "You come back. Good; the shelves are full again, and the wolf pups have not reached them yet." },
    { id = "g_enemy", when = { faction = "Alliance" }, text = "Alliance? Nothing on my stall is for you. Turn around before I call the guards." },
    { id = "yg_0", when = { race = "Orc" }, text = "{g:Brother|Sister}. Take what you need. For the clan, I do not haggle." },
    { id = "yg_1", when = { race = "Troll" }, text = "Darkspear. You came a long way to buy packs in the snow." },
  },

  start = "hello",
  nodes = {
    q7_traders = {
      lines = { { id = "q7_traders_l", text = "Forsaken, from the mill town they hold there. They come over the passes with mules that are dead too, carrying thread and lamp oil and torches, and they never shiver once." } },
      choices = {
        { text = "Do you like dealing with them?", next = "q7_traders2" },
        { text = "Dead mules. Of course. Something else.", next = "BACK" },
      },
    },
    q7_traders2 = {
      lines = { { id = "q7_traders2_l", text = "They smell like a grave and they haggle like goblins, but their thread is good and they always come back. I do not need to like a trader. I only need him to come back." } },
      choices = {
        { text = "That's the Horde in a sentence.", next = "BACK", reply = "Ha! Perhaps. Do not tell the Forsaken; they would want a cut." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_furs = {
      lines = { { id = "q7_furs_l", text = "Winter fox and snow hare, from the hills behind the village. A white fur hides you in the snow, and a warrior who wears one lives longer than one in brown, so they sell before anything else on the stall." } },
      choices = {
        { text = "Who traps them, with your knee?", next = "q7_furs2" },
        { text = "White it is, then. Something else.", next = "BACK" },
      },
    },
    q7_furs2 = {
      lines = { { id = "q7_furs2_l", text = "I do. A knee is not needed to set a snare, only patience, and I have more patience now than I had as a hunter. I limp out every dawn and limp back with what the snares caught, and the pups follow me the whole way hoping I will drop something." } },
      choices = {
        { text = "Do you?", next = "BACK", reply = "Every morning. Do not tell the Stable Master." },
        { text = "A hunter still. Let's talk of something else.", next = "BACK", when = { class = "HUNTER" }, reply = "Yes. The bow is on the wall, but the hunter is not." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    w2_knee = {
      lines = {
        { id = "w2_knee_l", text = "I was tracking a ram on the ridge above Iceblood, and a Stormpike scout was tracking me. He was patient. I was not. I heard the string a breath too late, and I have walked with a limp since." },
      },
      choices = {
        { text = "Did you catch the scout?", next = "w2_knee2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w2_knee2 = {
      lines = {
        { id = "w2_knee2_l", text = "No. I crawled home, and he let me, which I still do not understand. Maybe he only wanted the ram. Maybe he was a hunter like me, and knew a wounded beast is not worth the second arrow. I would like to ask him one day." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    y_hist = {
      lines = {
        { id = "y_y_hist", text = "I hunted, once, until a Stormpike arrow found my knee. Drek'Thar said the clan needed traders as much as hunters, so I took the stall. My knee still aches in the cold, which here is always." },
      },
      choices = {
        { text = "Every warrior should pay the same, whatever their rank.", next = "BACK", reply = "Agreed, and it is how I run my stall, from grunt to warmaster.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Charge the officers less; they'll remember you for it.", next = "BACK", reply = "Then the grunts would pay for it, and they are the ones who bleed. No.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Do you miss fighting?", next = "y_fight" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_fight = {
      lines = {
        { id = "y_y_fight", text = "I hunted before the exile ended, when there was nothing in these hills but snow and hunger. Then a Stormpike arrow took my knee, and now I fight with prices. My bow still hangs above the stall." },
        { id = "y_y_fight_v0", when = { race = "Orc" }, text = "You know the exile, {g:brother|sister}. I hunted then, with nothing. Now my bow hangs on the wall, and some mornings I take it down just to feel the string." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    y_worry = {
      lines = {
        { id = "y_y_worry", text = "Thread. The dwarves have closed the passes again, and the traders from Hillsbrad cannot reach us. If I run out, warriors go out with torn packs, and they come back with less than they took." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    y_secret = {
      lines = {
        { id = "y_y_secret", text = "The wolf pups in the kennels steal my thread to chew on. Every morning I count my stock, and every morning I am two spools short. I have stopped trying to catch them." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    y_stance = {
      lines = {
        { id = "y_y_stance", text = "A dwarf trader once came to me, under a white rag, wanting to buy wolf pelts. I sent him away. Some say I should have traded with him, for coin is coin. What do you say?" },
      },
      choices = {
        { text = "Never trade with the enemy. Not in wartime.", next = "BACK", reply = "I told him so, and he left angry. Good.", fx = { align = { order = 1 } } },
        { text = "Coin is coin. Trade could lead to peace.", next = "BACK", reply = "Peace through pelts? Hm. Perhaps. I will think on it if he returns.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Rarck, and I sell general goods to the Frostwolves. It is not glorious work, but a warrior with an empty pack is a dead warrior." },
      },
      again = {
        { id = "h_again1", text = "The pups are in my thread again, I can hear them, so ask quickly." },
        { id = "h_again2", text = "Rope, torches, furs, or something else?" },
      },
      choices = {
        { text = "What sells best?", next = "b1" },
        { text = "Do you fight too?", next = "b2" },
        { text = "How did you come to this stall?", next = "y_hist" },
        { text = "What worries you?", next = "y_worry" },
        { text = "Tell me something about the village.", next = "y_secret" },
        { text = "Would you trade with the dwarves?", next = "y_stance" },
        { text = "I'm a hunter too.", next = "BACK", when = { class = "HUNTER" }, reply = "Then watch your knees. The Stormpike aim low." },
        { text = "How did the Stormpike arrow find your knee?", next = "w2_knee" },
        { text = "Who are these traders from Hillsbrad?", next = "q7_traders" },
        { text = "Every fur on your stall is white.", next = "q7_furs" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "Bags and thread. Warriors always tear their packs, and they always come back for more." } },
      choices = {
        { text = "Is business good?", next = "b1_1" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Steady. Warriors always tear their packs and lose their torches. When they stop coming to me, the clan is in trouble." } },
      choices = {
        { text = "Charge the weak ones double.", next = "BACK", reply = "Ha! You would do well in Orgrimmar's markets.", fx = { align = { order = -1 } } },
        { text = "Fair prices for every warrior.", next = "BACK", reply = "Yes. A trader who cheats the clan does not stay a trader long.", fx = { align = { order = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "When the dwarves reach the village, I limp to the gate with everyone else. Every Frostwolf fights when the clan is threatened." } },
      choices = {
        { text = "Have they ever reached the village?", next = "b2_1" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "Twice. My bow found both of them before they found me." } },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    hillsbrad = { { id = "tp_yhillsbrad", text = "The traders come from Hillsbrad, over the passes. When they come at all." } },
    wolves = { { id = "tp_ywolves", text = "The Frostwolves ride wolves. The wolves eat my thread." } },
    knows = { { id = "tp_knows", text = "My stock, my prices, and how many spools the wolf pups have stolen this week." } },
    _none = { { id = "tp_none", text = "That I do not know. Ask a warrior; they wander further than I can." } },
  },
}

-- Shrye Ragefist: Frostwolf food and drink vendor in Frostwolf Village.
P:NPC {
  key = "bg_shrye_ragefist", id = 10367, name = "Shrye Ragefist", title = "Food & Drink", gender = "female",
  bible = "bibles/alterac_valley.md", role = "vendor", tier = "service",
  communities = { "frostwolf" }, temper = { "practical", "blunt" }, values = { "thrifty", "loyal" },

  impression = {
    first = "A sharp-tongued orc who keeps the Frostwolf warriors fed.",
    third = "{name} traded with Shrye Ragefist in Frostwolf Village.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return, and hungry, I see. Sit by the fire and eat; the clan feeds those who fight for it." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. I will feed you, because nobody starves in a Frostwolf camp, but eat it away from my fire." },
    { id = "g_default", text = "Hungry? Sit by the fire. Ram, bread and something hot to drink, if you have coin." },
    { id = "g_back", when = { metBefore = true }, text = "You come back. Good; the pot is full again, and the ram is fresh." },
    { id = "g_enemy", when = { faction = "Alliance" }, text = "Alliance? You will get nothing to eat here. Go back to your dwarves and their ale." },
    { id = "yg_0", when = { race = "Orc" }, text = "{g:Brother|Sister}. Sit and eat. For the clan, the portions are large." },
    { id = "yg_1", when = { race = "Troll" }, text = "Darkspear. You came a long way to buy food in the snow." },
  },

  start = "hello",
  nodes = {
    q7_elder = {
      lines = { { id = "q7_elder_l", text = "Every night, and always last, after every warrior has been fed. His teeth are old, so I keep the softest meat back for him, and he pretends he has not noticed for twenty winters." } },
      choices = {
        { text = "Does he say anything while he eats?", next = "q7_elder2" },
        { text = "The elder eats last. Something else.", next = "BACK" },
      },
    },
    q7_elder2 = {
      lines = { { id = "q7_elder2_l", text = "He asks me who did not come for food tonight. I tell him the names, and he says each one aloud, slowly, and only then does he eat. I think he is the only one in the village who counts the dead by their empty bowls." } },
      choices = {
        { text = "That's how a leader should remember.", next = "BACK", reply = "Yes. Come back for food tonight, so I do not have to say your name to him." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_herb = {
      lines = { { id = "q7_herb_l", text = "Mountain garlic and a bitter leaf from the cliffs, bought from Yaelika. She sells poison with one hand and good herbs with the other, so I taste every bundle she gives me before it goes near the pot." } },
      choices = {
        { text = "Has she ever given you the wrong bundle?", next = "q7_herb2" },
        { text = "Careful of you. Something else.", next = "BACK" },
      },
    },
    q7_herb2 = {
      lines = { { id = "q7_herb2_l", text = "Once, and I was sick for two days, and she swore by her ancestors it was an accident. I believe her, because if she had meant it, I would not have been sick, I would have been dead." } },
      choices = {
        { text = "That's a strange kind of trust.", next = "BACK", reply = "It is a Frostwolf kind. We trust each other to be good at our work." },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    w2_mother = {
      lines = {
        { id = "w2_mother_l", text = "Lichen soup, and bark, and the bones of whatever the hunters brought, boiled three times. She could make one rabbit feed twelve. When Thrall came and the caravans started, she cried the first time she cooked a whole boar." },
      },
      choices = {
        { text = "Do you still make the lichen soup?", next = "w2_mother2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    w2_mother2 = {
      lines = {
        { id = "w2_mother2_l", text = "Once a year, on the night we remember the exile. The whole village eats it, even Drek'Thar. It is terrible. Everyone finishes the bowl. Nobody complains. That is how we remember what we were." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_hist = {
      lines = {
        { id = "y_y_hist", text = "My mother cooked for the clan during the exile, when there was barely anything to cook. She taught me that a full belly is a strong arm. When she died, I took her pot and her stall." },
      },
      choices = {
        { text = "The clan should share its food, even in the hard winters.", next = "BACK", reply = "Yes. That is the Frostwolf way, and it kept us alive through our exile in these mountains.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Keep the best meat for yourself; winters are long.", next = "BACK", reply = "Winters are long, and the clan that hoards does not see spring. Think on it.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Do you miss fighting?", next = "y_fight" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    y_fight = {
      lines = {
        { id = "y_y_fight", text = "I fought before the exile ended, when the clan had nothing to eat but snow. Now my axe hangs over the cooking fire, and I fight with ladles. Some days I miss the axe more than others." },
        { id = "y_y_fight_v0", when = { race = "Orc" }, text = "You know what the exile was, {g:brother|sister}. My mother fed us on nothing, and I fought with less. Now my axe hangs over the fire, and some nights I look at it longer than I should." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    y_worry = {
      lines = {
        { id = "y_y_worry", text = "Food. The winters here are long, and the hunt is harder every year. When the Stormpike burn our stores, the whole village tightens its belts, and the warriors fight hungry." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_secret = {
      lines = {
        { id = "y_y_secret", text = "The best ram meat comes from the Stormpike's own herds. The dwarves have never figured out who keeps stealing their rams, and I have never told them." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    y_stance = {
      lines = {
        { id = "y_y_stance", text = "Some warriors want the dwarves' herds burned, so the Stormpike go hungry too. Others say only take what we need. What do you think?" },
      },
      choices = {
        { text = "Take only what we need. Burning food is waste.", next = "BACK", reply = "My mother would agree. We waste nothing in the snow.", fx = { align = { light = 1 } } },
        { text = "Burn their herds. Let them starve.", next = "BACK", reply = "Hm. It would work. But it would be cruel, and the cold is cruel enough.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Shrye Ragefist, and I sell food and drink to the Frostwolves. It is not glorious work, but a warrior with an empty pack is a dead warrior." },
      },
      again = {
        { id = "h_again1", text = "Talk while I stir; the stew burns if I stop." },
        { id = "h_again2", text = "Eat while we talk. The stew is still warm." },
      },
      choices = {
        { text = "What's good to eat here?", next = "b1" },
        { text = "Do you fight too?", next = "b2" },
        { text = "How did you come to this stall?", next = "y_hist" },
        { text = "What worries you?", next = "y_worry" },
        { text = "Tell me something about the village.", next = "y_secret" },
        { text = "Should the clan burn the Stormpike's herds?", next = "y_stance" },
        { text = "I could eat.", next = "BACK", when = { race = "Tauren" }, reply = "A tauren who eats ram? Hm. I have roots too, if you prefer." },
        { text = "What did your mother cook during the exile?", next = "w2_mother" },
        { text = "Does Drek'Thar eat from your pot too?", next = "q7_elder" },
        { text = "Your stew smells of something sharp.", next = "q7_herb" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "Roasted ram, taken from the dwarves. It tastes better when you know whose it was." } },
      choices = {
        { text = "Is business good?", next = "b1_1" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Steady. Warriors always come back hungry. The day they stop coming, the clan has lost." } },
      choices = {
        { text = "Charge the weak ones double.", next = "BACK", reply = "Ha! Spoken like a goblin who has never been hungry.", fx = { align = { order = -1 } } },
        { text = "Fair prices for every warrior.", next = "BACK", reply = "Yes. Nobody pays double for food in a Frostwolf camp. Not while I stir the pot.", fx = { align = { order = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "When the dwarves reach the village, I fight with the cleaver. Every Frostwolf fights when the clan is threatened." } },
      choices = {
        { text = "Have they ever reached the village?", next = "b2_1" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "Once or twice, and they were roasted, the same as the rams." } },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
  },

  topics = {
    ram = { { id = "tp_yram", text = "Roasted ram, from the dwarves' own herds. Tell no one." } },
    exile = { { id = "tp_yexile", text = "During the exile, the Frostwolves ate what the snow allowed. My mother made it enough." } },
    knows = { { id = "tp_knows", text = "My pot, my prices, and which warriors eat more than they pay for." } },
    _none = { { id = "tp_none", text = "I do not know that. Ask someone who is not stirring a pot all day." } },
  },
}

-- Yaelika Farclaw: Frostwolf reagents and poisons vendor in Frostwolf Village.
P:NPC {
  key = "bg_yaelika_farclaw", id = 10364, name = "Yaelika Farclaw", title = "Reagents & Poison Supplies", gender = "female",
  bible = "bibles/alterac_valley.md", role = "vendor", tier = "service",
  communities = { "frostwolf" }, temper = { "practical", "blunt" }, values = { "thrifty", "loyal" },

  impression = {
    first = "A quiet orc who sells reagents to the shamans and poisons to the rogues.",
    third = "{name} traded with Yaelika Farclaw in Frostwolf Village.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You come back, and alive. Good; either my poisons did their work or you did yours. Come and see what I have." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Take your reagents and go, and keep your hands well away from the poisons." },
    { id = "g_default", text = "You need reagents? Or something sharper? I have both, if you have coin." },
    { id = "g_back", when = { metBefore = true }, text = "You return. I have fresh herbs from the cliffs, and the poisons are ready." },
    { id = "g_enemy", when = { faction = "Alliance" }, text = "Alliance? Nothing I sell is for you, except perhaps on the edge of a blade." },
    { id = "yg_0", when = { race = "Orc" }, text = "{g:Brother|Sister}. Look over my stall. For the clan, a fair price, and a word of advice with every vial." },
    { id = "yg_1", when = { race = "Troll" }, text = "Darkspear. You came a long way to buy poison in the snow." },
  },

  start = "hello",
  nodes = {
    q7_najak = {
      lines = { { id = "q7_najak_l", text = "Every week, a salve for his toes, which he swears the cold is trying to steal. It is pine resin and bear fat with a pinch of firebloom, and it does nothing for frostbite, but he believes it does, and his toes are still there." } },
      choices = {
        { text = "So belief works where the salve doesn't?", next = "q7_najak2" },
        { text = "Poor troll. Something else.", next = "BACK" },
      },
    },
    q7_najak2 = {
      lines = { { id = "q7_najak2_l", text = "Belief and wool socks, which I also sell him. He pays in little carved charms from the Echo Isles, and I have a shelf of them now, all grinning at me with tusks." } },
      choices = {
        { text = "Keep one for luck.", next = "BACK", reply = "All of them stay with me. A poisoner can use all the luck the loa will give her." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_ice = {
      lines = { { id = "q7_ice_l", text = "No. Primalist Thurloga calls Lokholar with the blood of Stormpike soldiers, not with anything from my shelves. She asks the warriors to bring it to her in jars, and I sell her the jars." } },
      choices = {
        { text = "What do you make of that?", next = "q7_ice2" },
        { text = "Blood and jars. Something else.", next = "BACK" },
      },
    },
    q7_ice2 = {
      lines = { { id = "q7_ice2_l", text = "I make this of it: the shamans call my poisons dishonourable, and then they feed an elemental on dwarf blood. I do not complain, because the Ice Lord kills more dwarves than all my vials together, but I do notice." } },
      choices = {
        { text = "Everyone fights with what they have.", next = "BACK", reply = "Yes. I only wish the shamans would admit it." },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    w2_herbs = {
      lines = {
        { id = "w2_herbs_l", text = "Frost lotus, when the spirits are kind, and a bitter moss the shamans use for fevers. I grow them in cracks where the wind cannot reach, and I cover them with wolf fur at night. It is slow. Everything in Alterac is slow, except the dwarves." },
        { id = "w2_herbs_l1", when = { class = "SHAMAN" }, text = "The moss you will know from your own teachers, shaman, the bitter grey one for fever. Frost lotus, when the spirits allow it. I grow them in cracks the wind cannot reach, and cover them with wolf fur at night." },
      },
      choices = {
        { text = "What do you use them for?", next = "w2_herbs2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w2_herbs2 = {
      lines = {
        { id = "w2_herbs2_l", text = "Medicine for the clan, and poison for the dwarves. The same plant, often. A little heals and a little more kills. The shamans do not like to hear that. The rogues understand it perfectly." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_hist = {
      lines = {
        { id = "y_y_hist", text = "I learned herbs from the shamans, and poisons from a Darkspear trader who passed through years ago. The shamans did not approve. But the clan needed both, and I was the one who listened to both teachers." },
      },
      choices = {
        { text = "Poison belongs on blades aimed at the enemy, not at friends.", next = "BACK", reply = "My rule exactly. I sell death, but I choose who it is for.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "A little poison in a rival's drink settles any quarrel.", next = "BACK", reply = "Nothing will be settled that way in my camp, because I will be watching you.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Do you miss fighting?", next = "y_fight" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    y_fight = {
      lines = {
        { id = "y_y_fight", text = "I gathered herbs before the exile ended, when the clan had nothing but snow and hunger and what I could find in the rock. Now my axe hangs above the stall, and I fight with poison. It is quieter." },
        { id = "y_y_fight_v0", when = { race = "Orc" }, text = "You know what the exile was, {g:brother|sister}. I found herbs in the snow when there was nothing else. Now my axe hangs on the wall, and my vials do its work." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    y_worry = {
      lines = {
        { id = "y_y_worry", text = "The cold kills my herbs before they ripen. I grow what I can in the shelter of the cliffs, but every season the frost comes earlier. If it comes earlier still, I will have nothing to sell." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_secret = {
      lines = {
        { id = "y_y_secret", text = "Drek'Thar himself buys herbs from me, for his old bones. He pretends it is for the wolves. I do not argue with Drek'Thar." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    y_stance = {
      lines = {
        { id = "y_y_stance", text = "The shamans say poison is a coward's weapon. The warriors say a dead dwarf is a dead dwarf. Which is right?" },
      },
      choices = {
        { text = "Poison has no honour. Fight face to face.", next = "BACK", reply = "Your shaman taught you that, I'd wager. I respect it, though I disagree.", fx = { align = { honor = 1 } } },
        { text = "Victory matters more than how it's won.", next = "BACK", reply = "Yes. The dwarves do not care how they kill us, either.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Yaelika Farclaw, and I sell reagents and poisons to the Frostwolves. It is not glorious work, but a warrior with an empty pack is a dead warrior." },
      },
      again = {
        { id = "h_again1", text = "Softly, please; some of these jars do not like noise." },
        { id = "h_again2", text = "Don't knock the jars, and tell me what you need." },
      },
      choices = {
        { text = "Who buys your poisons?", next = "b1" },
        { text = "Do you fight too?", next = "b2" },
        { text = "How did you come to this stall?", next = "y_hist" },
        { text = "What worries you?", next = "y_worry" },
        { text = "Tell me something about the village.", next = "y_secret" },
        { text = "Is poison honourable?", next = "y_stance" },
        { text = "I use poisons myself.", next = "BACK", when = { class = "ROGUE" }, reply = "You know mine are good, then. Buy, and use them well." },
        { text = "What grows in the shelter of the cliffs?", next = "w2_herbs" },
        { text = "Does Najak Hexxen buy from you?", next = "q7_najak" },
        { text = "Do the shamans buy reagents to call the Ice Lord?", next = "q7_ice" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "Those who do not wish to be named. The dwarves bleed like anyone else." } },
      choices = {
        { text = "Is business good?", next = "b1_1" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Steady. The rogues buy more before a big push. When they stop buying, either we have won or there are none left to buy." } },
      choices = {
        { text = "Charge the weak ones double.", next = "BACK", reply = "Ha! You would make a fine poisoner.", fx = { align = { order = -1 } } },
        { text = "Fair prices for every warrior.", next = "BACK", reply = "Yes. A fair price keeps the clan healthy, and a healthy clan buys more.", fx = { align = { order = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "When the dwarves reach the village, yes. I have a dagger, and it is not clean." } },
      choices = {
        { text = "Have they ever reached the village?", next = "b2_1" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "Once or twice. They did not leave, and they did not die quickly." } },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },

  topics = {
    herbs = { { id = "tp_yherbs", text = "Herbs grow slowly in Alterac. I coax them from the rocks like a mother with a stubborn child." } },
    drekthar = { { id = "tp_ydrekthar", text = "Drek'Thar buys my herbs, for the wolves, he says." } },
    knows = { { id = "tp_knows", text = "My herbs, my poisons, and who in the village pretends not to buy them." } },
    _none = { { id = "tp_none", text = "I do not know. Ask the shamans; they talk to the spirits, and the spirits gossip." } },
  },
}

-- Zora Guthrek: Frostwolf trade goods vendor in Frostwolf Village.
P:NPC {
  key = "bg_zora_guthrek", id = 2225, name = "Zora Guthrek", title = "Trade Goods", gender = "female",
  bible = "bibles/alterac_valley.md", role = "vendor", tier = "service",
  communities = { "frostwolf" }, temper = { "practical", "blunt" }, values = { "thrifty", "loyal" },

  impression = {
    first = "A brisk orc who trades cloth, leather and thread to the clan's crafters.",
    third = "{name} traded with Zora Guthrek in Frostwolf Village.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return! I have cloth, leather and thread up from Orgrimmar, and I would rather sell it to you than anyone." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. I sell trade goods, not friendship, and you will get only the first from me." },
    { id = "g_default", text = "You need cloth? Leather? Thread? I have them, and fair coin will do." },
    { id = "g_back", when = { metBefore = true }, text = "You come back. Good; the caravan from Orgrimmar arrived, and the leather is good this time." },
    { id = "g_enemy", when = { faction = "Alliance" }, text = "Alliance? No leather for you. Go and skin your own rams." },
    { id = "yg_0", when = { race = "Orc" }, text = "{g:Brother|Sister}. Look over my stall. For the clan, my best hides." },
    { id = "yg_1", when = { race = "Troll" }, text = "Darkspear. You came a long way to buy leather in the snow." },
  },

  start = "hello",
  nodes = {
    q7_road = {
      lines = { { id = "q7_road_l", text = "Long. The goods cross the sea on the goblin zeppelin to the Forsaken's lands, then come by mule through Hillsbrad and over the Alterac passes. Half a season, if the snow is kind, and it is never kind." } },
      choices = {
        { text = "What arrives at the end of it?", next = "q7_road2" },
        { text = "Half a season. Something else.", next = "BACK" },
      },
    },
    q7_road2 = {
      lines = { { id = "q7_road2_l", text = "Leather that smells of Undercity, which takes a week to air out, and cloth that has been opened by every Forsaken customs clerk on the way. They count every bolt and always find one fewer than the bill says." } },
      choices = {
        { text = "The Forsaken are taking a cut.", next = "BACK", reply = "Obviously they are. I only wish they were honest about it, like goblins." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_hands = {
      lines = { { id = "q7_hands_l", text = "Bark tannin, from the alders by the stream. The good tanning bark grows in Durotar, but it does not reach us, so I strip what grows here and boil it until the whole village complains of the smell." } },
      choices = {
        { text = "Does the valley bark work as well?", next = "q7_hands2" },
        { text = "Hard work. Something else.", next = "BACK" },
      },
    },
    q7_hands2 = {
      lines = { { id = "q7_hands2_l", text = "It works slower and stains darker, so Frostwolf leather is nearly black. The warriors like it now, because a dark harness does not show the blood, and so I have stopped wishing for Durotar bark." } },
      choices = {
        { text = "Make me something in it one day.", next = "BACK", when = { profession = "Leatherworking" }, reply = "Bring me good hides, and I will show you how it is done." },
        { text = "Practical, as always.", next = "BACK", reply = "In a war, everything is practical, or it is firewood." },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    w2_leather = {
      lines = {
        { id = "w2_leather_l", text = "A cloak for Drek'Thar, from the hide of a white wolf that died of age in the kennels. I tanned it for a month and did not cut a single hole. He cannot see it, but he runs his hand over it every morning and says it is warm." },
      },
      choices = {
        { text = "It had to be a wolf that died of age?", next = "w2_leather2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    w2_leather2 = {
      lines = {
        { id = "w2_leather2_l", text = "The wolves are clan, Drek'Thar says, and he will not wear the hide of one that was killed. A wolf that gave its whole life to us, he said, could give its skin too. There was no other way he would wear it." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_hist = {
      lines = {
        { id = "y_y_hist", text = "In the exile I tanned hides, and well. When the clan began trading with Orgrimmar, Drek'Thar put me in charge of the stall, because I could tell a good hide from a bad one by smell alone." },
      },
      choices = {
        { text = "Trade goods should be weighed honestly, even out here.", next = "BACK", reply = "Out here most of all, where the clan cannot afford to be cheated.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Short the weight; nobody brings scales to the front.", next = "BACK", reply = "I bring scales, and so does every honest trader in the clan. Go away.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Do you miss fighting?", next = "y_fight" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    y_fight = {
      lines = {
        { id = "y_y_fight", text = "I tanned hides during the exile, when the clan had nothing but snow and hunger and the skins of what we ate. Now my axe hangs above my stall, and I fight with needles. Some days the needle is enough." },
        { id = "y_y_fight_v0", when = { race = "Orc" }, text = "You know what the exile was, {g:brother|sister}. I tanned hides then, with nothing to cure them but snow. Now my axe hangs on the wall, and I miss it less than I thought I would." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_worry = {
      lines = {
        { id = "y_y_worry", text = "Dye. The good dyes come from Durotar, and the caravans are slow through the passes. My cloth comes out grey, and the warriors complain they look like Forsaken." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_secret = {
      lines = {
        { id = "y_y_secret", text = "I tan the hides of Stormpike rams, and some of the best leather in the village is dwarf-raised. The Stormpike would be furious. I am rather proud of it." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    y_stance = {
      lines = {
        { id = "y_y_stance", text = "Our young warriors want to trade with Orgrimmar more and rely less on the mines. The elders say the clan must be self-sufficient. What do you think?" },
      },
      choices = {
        { text = "The clan must stand alone. Trust no one else.", next = "BACK", reply = "The elders would agree. Thrall would perhaps not.", fx = { align = { order = 1 } } },
        { text = "Trade with Orgrimmar. The Horde is one family.", next = "BACK", reply = "Yes. Thrall is a Frostwolf, after all. He would want it.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Zora Guthrek, and I sell trade goods to the Frostwolves. It is not glorious work, but a warrior with an empty pack is a dead warrior." },
      },
      again = {
        { id = "h_again1", text = "The hides are curing and they need turning, so ask quickly." },
        { id = "h_again2", text = "Cloth and thread can wait. What is it?" },
      },
      choices = {
        { text = "What do the crafters need?", next = "b1" },
        { text = "Do you fight too?", next = "b2" },
        { text = "How did you come to this stall?", next = "y_hist" },
        { text = "What worries you?", next = "y_worry" },
        { text = "Tell me something about the village.", next = "y_secret" },
        { text = "Should the clan trade more with Orgrimmar?", next = "y_stance" },
        { text = "I'm a leatherworker.", next = "BACK", when = { profession = "Leatherworking" }, reply = "Then smell this hide. Ram, dwarf-raised. The best." },
        { text = "What's the finest piece of leather you've made?", next = "w2_leather" },
        { text = "What's the road like from Orgrimmar to here?", next = "q7_road" },
        { text = "Your hands are stained dark to the wrist.", next = "q7_hands" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "Thread, dye, and leather. Nothing is made in Frostwolf Village without something from my stall." } },
      choices = {
        { text = "Is business good?", next = "b1_1" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Steady. Crafters always need thread, and warriors always need leather mended. When they stop, the clan is lost." } },
      choices = {
        { text = "Charge the weak ones double.", next = "BACK", reply = "Ha! You think like a trader from Ratchet.", fx = { align = { order = -1 } } },
        { text = "Fair prices for every warrior.", next = "BACK", reply = "Yes. The clan's crafters get my best prices, always.", fx = { align = { order = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "When the dwarves reach the village, I fight with the skinning knife. Every Frostwolf fights when the clan is threatened." } },
      choices = {
        { text = "Have they ever reached the village?", next = "b2_1" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "Twice, and their hides are curing behind my stall. That was a joke. Mostly." } },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },

  topics = {
    orgrimmar = { { id = "tp_yorgrimmar", text = "Orgrimmar is far, but Thrall is a Frostwolf, and so the city remembers us." } },
    leather = { { id = "tp_yleather", text = "Good leather comes from good hides. Good hides come from the dwarves' rams." } },
    knows = { { id = "tp_knows", text = "My stock, my prices, and the caravan schedule from Orgrimmar." } },
    _none = { { id = "tp_none", text = "That is not my trade. Ask someone who leaves the village more than I do." } },
  },
}

-- Keetar: orc who holds Irondeep Mine when the Frostwolves control it.
P:NPC {
  key = "bg_keetar", id = 13079, name = "Keetar", gender = "male",
  bible = "bibles/alterac_valley.md", role = "guard", tier = "service",
  communities = { "frostwolf" }, temper = { "gruff", "watchful" }, values = { "dutiful", "hardy" },

  impression = {
    first = "A broad orc with a lantern, glaring into the dark as if the troggs owed him money.",
    third = "{name} spoke with Keetar in Irondeep Mine.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You come back to the deep! Good, the troggs are restless, and I would rather have you here than not." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Irondeep is ours and I do not need you, so watch your step and watch for troggs." },
    { id = "g_default", text = "Irondeep is ours. Watch your step, the troggs are hungry." },
    { id = "g_back", when = { metBefore = true }, text = "You come back to the deep. Good." },
    { id = "g_enemy", when = { faction = "Alliance" }, text = "Alliance, in the mine? The troggs will thank me for the meal." },
    { id = "yg_0", when = { race = "Orc" }, text = "{g:Brother|Sister}. Mind the troggs. They do not care which clan you come from." },
    { id = "yg_1", when = { race = "Troll" }, text = "Darkspear. The troggs down here are uglier than your jungle trolls, and they bite harder." },
  },

  start = "hello",
  nodes = {
    q7_tunnels = {
      lines = { { id = "q7_tunnels_l", text = "She said that? Then she is honest as well as stubborn. I learned to dig in the camps, where a bad tunnel killed the orcs inside it and the humans only sent more, so I learned to dig well or die." } },
      choices = {
        { text = "What makes a good tunnel?", next = "q7_tunnels2" },
        { text = "Hard lessons. Something else.", next = "BACK" },
      },
    },
    q7_tunnels2 = {
      lines = { { id = "q7_tunnels2_l", text = "Wide enough for two orcs to pass, with a beam every four strides and never one more stride than that. The overseers wanted narrow tunnels to save timber, so the first thing I did when I was free was dig them wide." } },
      choices = {
        { text = "Wide tunnels for free orcs.", next = "BACK", reply = "Yes. And the dwarves walk through them too, which I try not to think about." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_ore = {
      lines = { { id = "q7_ore_l", text = "By wolf-sled down to the village, to Grelkor's stall first, where he drops every bar to hear it ring. Then to Regzar's forge, and then onto the backs of warriors who come back here to dig more." } },
      choices = {
        { text = "So every bar of armor starts with you.", next = "q7_ore2" },
        { text = "Sled, stall, forge. Something else.", next = "BACK" },
      },
    },
    q7_ore2 = {
      lines = { { id = "q7_ore2_l", text = "With me and the troggs, who make me earn every cart. I do not need songs about it, but when a grunt comes back alive because his plate held, I know my ore was in it." } },
      choices = {
        { text = "That's worth more than songs.", next = "BACK", reply = "It is. Now watch the east tunnel; something is scratching." },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    w2_lantern = {
      lines = {
        { id = "w2_lantern_l", text = "The troggs fear the light, and the humans kept us in the dark. In the camps they took our lanterns at night so we could not see each other's faces, and when Thrall freed us, the first thing I took was a lantern." },
      },
      choices = {
        { text = "Is it the same one?", next = "w2_lantern2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w2_lantern2 = {
      lines = {
        { id = "w2_lantern2_l", text = "The same. A human guard's lantern, with the crest of Lordaeron scratched off. I have mended it a dozen times. When the dwarves take the mine and I fall back, it is the only thing I carry out." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    y_who = {
      lines = {
        { id = "y_y_who", text = "In the internment camps I mined, before Thrall freed us. The humans made us dig, and I learned the stone better than I ever wanted. Now I dig for the clan, and I choose my own tunnels." },
      },
      choices = {
        { text = "Hold the mine as Drek'Thar commands, and the clan eats.", next = "BACK", reply = "Yes. The ore buys the clan its winter, so we hold it as ordered.", fx = { align = { order = 1 } } }, -- dp_stance
        { text = "Forget the orders; take the ore and keep it yourself.", next = "BACK", reply = "A thief, not a Frostwolf, and the troggs can have you.", fx = { align = { order = -1 } } }, -- dp_stance
        { text = "Do you hate the humans for it?", next = "y_hate" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_hate = {
      lines = {
        { id = "y_y_hate", text = "I hated them once, the way a wolf hates the trap. Now I hate the cold more. The humans in the camps are far away. The dwarves in this mine are close, and they fight better than any jailer did." },
        { id = "y_y_hate_v0", when = { race = "Human" }, text = "You are human. I hated your kind, once. Now I am too tired to hate anyone who is not trying to take my mine." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_umi = {
      lines = {
        { id = "y_y_umi", text = "A dwarf named Umi Thorson holds Irondeep when the Stormpike take it. She is stubborn as the rock itself. I have tried to kill her many times, and she has tried to kill me. Neither of us has managed it yet." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_deep = {
      lines = {
        { id = "y_y_deep", text = "The troggs come from deep below, deeper than the dwarves ever dug. Sometimes I hear things beneath the troggs, too, a grinding sound like stone moving. I do not go looking for it." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    y_trogg = {
      lines = {
        { id = "y_y_trogg", text = "Some of the young warriors want to drive the troggs out, every last one. Others say leave them; they kill dwarves too. What would you do?" },
      },
      choices = {
        { text = "Leave them. They hurt the dwarves as much as us.", next = "BACK", reply = "Clever. I will leave them be, and let them bite whoever comes first.", fx = { align = { honor = 1 } } },
        { text = "Kill them all. A mine needs one master.", next = "BACK", reply = "Hm. A hard road, but a clear one. I will tell the warriors.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Keetar, and I hold Irondeep for the Frostwolves. The dwarves dug this mine, but the clan will take its ore." },
      },
      again = {
        { id = "h_again1", text = "The troggs grow bold when the lantern is turned away, so speak quickly." },
        { id = "h_again2", text = "Irondeep can spare me a moment. What do you want?" },
      },
      choices = {
        { text = "Is the dwarves' mine worth taking?", next = "b1" },
        { text = "Is it hard to hold the mine?", next = "b2" },
        { text = "Where did you learn to mine?", next = "y_who" },
        { text = "Who holds Irondeep when you don't?", next = "y_umi" },
        { text = "What's beneath the mine?", next = "y_deep" },
        { text = "Should the troggs be driven out?", next = "y_trogg" },
        { text = "Lok'tar, Keetar.", next = "BACK", when = { race = "Orc" }, reply = "Lok'tar. Fight beside me in the deep and I will owe you a wolf's share of the ore." },
        { text = "That lantern never seems to leave your hand.", next = "w2_lantern" },
        { text = "Umi Thorson says your tunnels are better than hers.", next = "q7_tunnels" },
        { text = "Where does the ore go once you've dug it?", next = "q7_ore" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "Regzar needs metal, and Irondeep has the most. Every cart we take feeds our forges and is one they lose." } },
      choices = {
        { text = "What about the troggs?", next = "b1_1" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "They attack anyone who enters, orc or dwarf. I kill them, and more come. It never ends." } },
      choices = {
        { text = "Kill every dwarf who comes for the mine.", next = "BACK", reply = "Yes. Leave their bodies for the troggs.", fx = { align = { light = -1 } } },
        { text = "Hold it, but let the miners flee.", next = "BACK", reply = "Hmph. The peons will thank you.", fx = { align = { light = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "The dwarves come back again and again. They think this mine belongs to them." } },
      choices = {
        { text = "Does it?", next = "b2_1" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "It belongs to whoever holds it. Today, that is me." } },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },

  topics = {
    umi = { { id = "tp_yumi", text = "Umi Thorson. A stubborn dwarf. I respect her more than I like her." } },
    internment = { { id = "tp_yinternment", text = "The camps were dark. Thrall freed us, and I have dug only for the clan since." } },
    knows = { { id = "tp_knows", text = "Irondeep, its troggs, and the dwarves who keep trying to take it back." } },
    _none = { { id = "tp_none", text = "I do not know. Ask someone who sees the sky more often than I do." } },
  },
}

-- Masha Swiftcut: orc who patrols Coldtooth Mine when the Frostwolves hold it.
P:NPC {
  key = "bg_masha_swiftcut", id = 13088, name = "Masha Swiftcut", gender = "female",
  bible = "bibles/alterac_valley.md", role = "guard", tier = "service",
  communities = { "frostwolf" }, temper = { "sharp", "fierce" }, values = { "dutiful", "brave" },

  impression = {
    first = "A lean orc with two blades and very little patience.",
    third = "{name} spoke with Masha Swiftcut in Coldtooth Mine.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Hah, you! The kobolds missed you and I did not, so stand here and help me guard the ore." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Coldtooth is ours and the ore is not for you, so keep your hands where my blades can see them." },
    { id = "g_default", text = "Coldtooth is ours. Do not touch the ore." },
    { id = "g_back", when = { metBefore = true }, text = "Missed the mine, did you? The kobolds missed you." },
    { id = "g_enemy", when = { faction = "Alliance" }, text = "Alliance! My blades are quick, dwarf-friend." },
    { id = "yg_0", when = { race = "Orc" }, text = "Sister or brother. Grab a blade and keep up. The kobolds do not wait." },
    { id = "yg_1", when = { class = "ROGUE" }, text = "Another quick one. Good. The kobolds hate those who move faster than they do." },
  },

  start = "hello",
  nodes = {
    q7_candle = {
      lines = { { id = "q7_candle_l", text = "Aye, I've seen them. I find the stubs when I take the mine back, lined up at the deep tunnels like offerings. The first time, I kicked them into the dark, and the kobolds screamed at me all night." } },
      choices = {
        { text = "And the second time?", next = "q7_candle2" },
        { text = "So that's the trick. Something else.", next = "BACK" },
      },
    },
    q7_candle2 = {
      lines = { { id = "q7_candle2_l", text = "I left them where they were. Do not tell Aggi, because the dwarf will think I learned something from him, and I did, and that makes me angrier than the kobolds ever have." } },
      choices = {
        { text = "Your secret is safe.", next = "BACK", reply = "Good. My blades are quick, and so is my temper." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_knives = {
      lines = { { id = "q7_knives_l", text = "My father gave them to me, made from the iron of two wolf collars he had worn out in the kennels. One is for the right hand and one is for the left, and he said a wolf handler should never fight with only one claw." } },
      choices = {
        { text = "That one has a notch in the blade.", next = "q7_knives2" },
        { text = "Fine blades. Something else.", next = "BACK" },
      },
    },
    q7_knives2 = {
      lines = { { id = "q7_knives2_l", text = "Aggi's axe, the day I let him crawl away. I could grind it out, but I keep it there, so I remember that mercy leaves a mark too." } },
      choices = {
        { text = "A mark worth keeping.", next = "BACK", reply = "Perhaps. Ask me again the next time I meet him." },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    w2_aggi = {
      lines = {
        { id = "w2_aggi_l", text = "He came back the next day with nine dwarves and took the mine from me. I had a cut across my arm from his axe. He had one across his face from my blade. We looked at each other across the tunnel, and he nodded." },
      },
      choices = {
        { text = "What did the nod mean?", next = "w2_aggi2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w2_aggi2 = {
      lines = {
        { id = "w2_aggi2_l", text = "That we were even, and that next time neither of us would let the other crawl away. I believe him. But I think he will hesitate, the same as I did, and I think whoever hesitates longer will be the one who lives." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    y_who = {
      lines = {
        { id = "y_y_who", text = "I grew up in Frostwolf Village, the daughter of a wolf handler. My father wanted me to raise wolves, but I wanted to fight. He gave me two knives on my coming of age and said, if you must fight, fight fast." },
      },
      choices = {
        { text = "Nobody touches the ore without the clan's leave.", next = "BACK", reply = "Good. You learn the rules of Coldtooth faster than most grunts.", fx = { align = { order = 1 } } }, -- dp_stance
        { text = "A handful of ore for myself won't hurt the clan.", next = "BACK", reply = "A handful, then another, and then the clan goes hungry. Touch it and lose the hand.", fx = { align = { order = -1 } } }, -- dp_stance
        { text = "Does your father still raise wolves?", next = "y_father" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_father = {
      lines = {
        { id = "y_y_father", text = "He died in the first winter of the war, when the Stormpike raided the kennels. The wolves he raised still remember him, and they let me near them when they let no one else. I visit them when I can." },
        { id = "y_y_father_v0", when = { class = "HUNTER" }, text = "He died in the first winter, when the Stormpike raided the kennels. You are a hunter; you know beasts remember. His wolves still let me near them." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    y_aggi = {
      lines = {
        { id = "y_y_aggi", text = "Aggi Rumblestomp holds Coldtooth when the dwarves take it. He is short, round, and as stubborn as a boulder. I have fought him four times, and he has fought me four times, and we are both still alive. I respect that." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    y_close = {
      lines = {
        { id = "y_y_close", text = "Coldtooth is close to Frostwolf Village, and its ore is poor, but closeness matters. When the dwarves hold it, they can hit our supply lines in a day. When we hold it, they cannot reach the south passes." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    y_spare = {
      lines = {
        { id = "y_y_spare", text = "Once, Aggi fell, and I could have finished him. I let him crawl away instead. Some say I should have killed him. What do you think?" },
      },
      choices = {
        { text = "Sparing a worthy foe is honourable.", next = "BACK", reply = "I told myself the same. Good to hear it from another.", fx = { align = { honor = 1 } } },
        { text = "You should have killed him. He'll fight again.", next = "BACK", reply = "Perhaps. But then I would have no one worth fighting.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Masha Swiftcut, holding Coldtooth for the Frostwolves. The ore here is not as rich as Irondeep, but it is close to home, and I will not lose it." },
      },
      again = {
        { id = "h_again1", text = "Talk fast. The kobolds are in the side tunnels again." },
        { id = "h_again2", text = "Keep your hands where I can see them, and tell me." },
      },
      choices = {
        { text = "Tell me about the kobolds.", next = "b1" },
        { text = "How did you earn the name Swiftcut?", next = "b2" },
        { text = "Where did you learn your blades?", next = "y_who" },
        { text = "Who holds Coldtooth when you don't?", next = "y_aggi" },
        { text = "Is Coldtooth worth holding, with such poor ore?", next = "y_close" },
        { text = "Have you ever spared a foe?", next = "y_spare" },
        { text = "I'm quick with a blade too.", next = "BACK", when = { class = "ROGUE" }, reply = "Then prove it. Cut ten candle-heads before I do, and I will buy you a drink." },
        { text = "What happened the time you spared Aggi?", next = "w2_aggi" },
        { text = "Aggi leaves candle stubs out for the kobolds.", next = "q7_candle" },
        { text = "Tell me about those two knives.", next = "q7_knives" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "Filthy candle-heads. They creep in the dark and steal anything shiny. I cut them down when they come too close." } },
      choices = {
        { text = "Do they ever stop?", next = "b1_1" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Never. They breed faster than I can kill them." } },
      choices = {
        { text = "Kill every dwarf who comes.", next = "BACK", reply = "Yes. Quick and clean.", fx = { align = { honor = -1 } } },
        { text = "Fight them, but let the fleeing go.", next = "BACK", reply = "Soft. But perhaps wise.", fx = { align = { honor = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "The dwarves learn it, but only once. I cut quickly, and I do not miss." } },
      choices = {
        { text = "Who taught you?", next = "b2_1" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "My mother, before the camps. She was the fastest blade in the clan." } },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },

  topics = {
    aggi = { { id = "tp_yaggi", text = "Aggi Rumblestomp. Stubborn as stone. Worthy foe." } },
    kobolds = { { id = "tp_ykobolds", text = "Candle-heads. They squeal and steal. I cut them when they come close." } },
    knows = { { id = "tp_knows", text = "Coldtooth, its kobolds, and every dwarf who has tried to take it." } },
    _none = { { id = "tp_none", text = "No idea. Ask someone who has time to wonder about things." } },
  },
}

-- Lieutenant Grummus: Forsaken abomination lieutenant who serves the Horde in Alterac Valley.
P:NPC {
  key = "bg_grummus", id = 13145, name = "Lieutenant Grummus", gender = "male",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "service",
  communities = { "frostwolf" }, temper = { "simple", "cheerful" }, values = { "loyal", "dutiful" },

  impression = {
    first = "A hulking stitched thing that grins with too many teeth and speaks like a happy child.",
    third = "{name} spoke with Lieutenant Grummus.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Friend come back! Grummus very happy, and now we go smash dwarfs together, yes?" },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Grummus not like you. You go away now, or maybe Grummus forget you on same side." },
    { id = "g_default", text = "Grummus see friend! Friend want to fight dwarfs with Grummus?" },
    { id = "g_back", when = { metBefore = true }, text = "Friend come back! Grummus happy." },
    { id = "g_enemy", when = { faction = "Alliance" }, text = "Alliance! Grummus smash!" },
    { id = "yg_0", when = { race = "Scourge" }, text = "Small dead friend! Grummus and you both stitched. Grummus like you very much." },
    { id = "yg_1", when = { race = "Tauren" }, text = "Big cow friend! You almost as big as Grummus! Grummus impressed." },
  },

  start = "hello",
  nodes = {
    q7_wolves = {
      lines = { { id = "q7_wolves_l", text = "Big wolves growl at Grummus and show teeth, so Grummus stand very still. But one little wolf like Grummus! Little wolf chew Grummus's stitches and wag tail, and Grummus not mind." } },
      choices = {
        { text = "What does the Stable Master say?", next = "q7_wolves2" },
        { text = "A good friend. Something else.", next = "BACK" },
      },
    },
    q7_wolves2 = {
      lines = { { id = "q7_wolves2_l", text = "Wolf orc shout and say little wolf not allowed to eat Grummus. Grummus say Grummus not mind, and wolf orc shout more. Lewis say wolf orc is right, because stitches not good for little wolf tummy." } },
      choices = {
        { text = "Lewis is right. Keep your stitches, Grummus.", next = "BACK", reply = "Grummus try! But little wolf very cute, and Grummus very soft." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_quiet = {
      lines = { { id = "q7_quiet_l", text = "Grummus count snow! Grummus get to many, then forget, then start again. And Grummus hum song that Lewis teach, about soldiers walking to castle." } },
      choices = {
        { text = "Hum it for me, Grummus.", next = "q7_quiet2" },
        { text = "Counting snow sounds nice. Something else.", next = "BACK" },
      },
    },
    q7_quiet2 = {
      narr = "Grummus hums a slow, lopsided tune; somewhere in it is an old Lordaeron marching song.",
      lines = { { id = "q7_quiet2_l", text = "Lewis say it song from before, when he was soldier with warm skin. When Grummus hum it, Lewis go quiet and look at snow, so Grummus only hum it when Lewis need it." } },
      choices = {
        { text = "That's a kind thing to do, Grummus.", next = "BACK", reply = "Grummus kind! Grummus also very strong. Both!" },
        { text = "I know that song. I marched to it once.", next = "BACK", when = { race = "Scourge" }, reply = "Small dead friend know song too? Then Grummus hum for you also!" },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    w2_friend = {
      lines = {
        { id = "w2_friend_l", text = "Lewis! Lewis is Grummus's best friend. Lewis fix stitches when snow make Grummus squishy, and Lewis tell Grummus stories about place called Lordaeron. Lewis not smile much, but Lewis never tell Grummus go away." },
      },
      choices = {
        { text = "What stories does Lewis tell?", next = "w2_friend2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w2_friend2 = {
      lines = {
        { id = "w2_friend2_l", text = "About big castle, and king, and lots of people who live there before. Lewis say they all gone now. Grummus ask where they go. Lewis go quiet for long time. Then Lewis say, some of them are us. Grummus not understand, but Grummus hold Lewis's hand." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_serve = {
      lines = {
        { id = "y_y_serve", text = "Grummus serve Dark Lady, and Dark Lady say help orcs, so Grummus help orcs. Commander tell Grummus where to stand. Grummus stand there very hard." },
      },
      choices = {
        { text = "Fight the dwarves fair, Grummus, face to face.", next = "BACK", reply = "Grummus always fight face to face! Grummus not know other way, but this way good way.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Hit the dwarves from behind; they'll never see it.", next = "BACK", reply = "Grummus think about it... no. Thrall say Horde fight with honor, so Grummus fight from front.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Do you like the orcs?", next = "y_orcs" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_orcs = {
      lines = {
        { id = "y_y_orcs", text = "Orcs loud and smell like wolf. Grummus also loud and smell like many things. Orcs laugh at Grummus sometimes, but orcs share meat. Grummus think orcs good friends." },
        { id = "y_y_orcs_v0", when = { race = "Orc" }, text = "You orc! Orcs loud and smell like wolf, and Grummus love it. You share meat with Grummus later? Grummus promise not eat you." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_snow = {
      lines = {
        { id = "y_y_snow", text = "Snow cold, but Grummus not feel cold. Snow get in stitches and make Grummus squishy. Lewis say Grummus must dry by fire, but fire scary. Grummus stay squishy." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_afraid = {
      lines = {
        { id = "y_y_afraid", text = "Grummus afraid of fire. And of being alone. Before, Grummus in big dark room with no friends, only bodies. Then apothecaries say Grummus good now. Grummus never want dark room again." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_sorry = {
      lines = {
        { id = "y_y_sorry", text = "Sometimes dwarfs cry when Grummus smash. Grummus not like crying. Should Grummus stop smashing crying dwarfs? Friend tell Grummus." },
      },
      choices = {
        { text = "If they surrender, let them go, Grummus.", next = "BACK", reply = "Grummus try. Grummus let crying dwarfs go home to mother dwarfs.", fx = { align = { light = 1 } } },
        { text = "They're the enemy. Smash them anyway.", next = "BACK", reply = "Okay! Grummus smash. Grummus not think about crying.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Grummus is lieutenant! Grummus guard for Horde, and Grummus smash dwarfs who come close. Grummus very good at smashing." },
      },
      again = {
        { id = "h_again1", text = "Friend want to say more? Grummus listen! Grummus good at listening, almost as good as smashing." },
        { id = "h_again2", text = "Grummus listen! Grummus good at listen." },
      },
      choices = {
        { text = "Who made you, Grummus?", next = "b1" },
        { text = "What do you like, Grummus?", next = "b2" },
        { text = "Who do you serve, Grummus?", next = "y_serve" },
        { text = "Do you like the snow?", next = "y_snow" },
        { text = "Are you ever afraid?", next = "y_afraid" },
        { text = "Do you ever feel sorry for the dwarves?", next = "y_sorry" },
        { text = "We were both made by the apothecaries.", next = "BACK", when = { race = "Scourge" }, reply = "Yes! Apothecaries make Grummus with love. And needles. Mostly needles." },
        { text = "Does Grummus have a favourite friend?", next = "w2_friend" },
        { text = "Does Grummus like the wolves?", next = "q7_wolves" },
        { text = "What does Grummus do when nobody is fighting?", next = "q7_quiet" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "Apothecaries in Undercity make Grummus. Many pieces, all stitched together. Grummus not remember what pieces were before." } },
      choices = {
        { text = "Does that bother you?", next = "b1_1" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "No. Grummus have job now. Grummus happy with job." } },
      choices = {
        { text = "Smash them all, Grummus!", next = "BACK", reply = "SMASH! Grummus like you!", fx = { align = { light = -1 } } },
        { text = "Only smash the ones who fight back.", next = "BACK", reply = "Hmm. Grummus try to remember that.", fx = { align = { light = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Grummus like smashing, and Grummus like friends. Sometimes Grummus like eating, but Grummus not supposed to eat friends." } },
      choices = {
        { text = "Good rule.", next = "b2_1" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "Yes! Grummus remember rule. Mostly." } },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },

  topics = {
    apothecary = { { id = "tp_yapothecary", text = "Apothecaries make Grummus. Apothecaries smell like green bubbles." } },
    lewis = { { id = "tp_ylewis", text = "Lewis is Grummus friend. Lewis grumpy, but Lewis fix Grummus stitches when they pop." } },
    knows = { { id = "tp_knows", text = "Smashing, stitching, and friends. Grummus know many friends." } },
    _none = { { id = "tp_none", text = "Grummus not know. Grummus sorry." } },
  },
}

-- Lieutenant Lewis: Forsaken lieutenant posted outside Iceblood Garrison.
P:NPC {
  key = "bg_lewis", id = 13147, name = "Lieutenant Lewis", gender = "male",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "service",
  communities = { "frostwolf" }, temper = { "cold", "dry" }, values = { "loyal", "disciplined" },

  impression = {
    first = "A gaunt Forsaken soldier in old Lordaeron plate, watching the snow with empty eyes.",
    third = "{name} spoke with Lieutenant Lewis outside Iceblood Garrison.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return, and I find I appreciate it, which is rare for me now. Report, if you have anything for me." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. The cold makes me impatient and you make me more so, so report and be gone." },
    { id = "g_default", text = "Ah, a living soldier. Report, and be brief; the cold makes me impatient." },
    { id = "g_back", when = { metBefore = true }, text = "Back again. I appreciate that." },
    { id = "g_enemy", when = { faction = "Alliance" }, text = "Alliance. You have the look of my old regiment, and that will not save you." },
    { id = "yg_0", when = { race = "Scourge" }, text = "Another of the risen. Good. You'll understand when I say the cold is the least of what I feel." },
    { id = "yg_1", when = { race = "Human" }, text = "A living human. You have the look of my old regiment, and that makes this very strange." },
  },

  start = "hello",
  nodes = {
    q7_outside = {
      lines = { { id = "q7_outside_l", text = "Captain Galvangar prefers his garrison warm and orcish, and the dead are neither. He was polite about it, in the way orcs are polite, which is to say he told me to my face and did not apologise." } },
      choices = {
        { text = "Does that offend you?", next = "q7_outside2" },
        { text = "Blunt, as orcs are. Something else.", next = "BACK" },
      },
    },
    q7_outside2 = {
      lines = { { id = "q7_outside2_l", text = "No. I prefer honesty to tolerance, and I prefer the cold to the smell of wet wolf. From out here I see the road before the garrison does, and Galvangar has twice had me to thank for it, which he did, also to my face." } },
      choices = {
        { text = "Then you've earned his respect.", next = "BACK", reply = "His respect, yes. Not a seat by his fire. That is a fair trade." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_song = {
      lines = { { id = "q7_song_l", text = "He does. I taught it to him one night when he could not stop shaking after a fire arrow, and now he hums it badly whenever he thinks I look sad, which is more often than I would like to admit." } },
      choices = {
        { text = "What made you choose that song?", next = "q7_song2" },
        { text = "He means well. Something else.", next = "BACK" },
      },
    },
    q7_song2 = {
      lines = { { id = "q7_song2_l", text = "None of the men who sang it on the march to the Alterac Foothills are left as they were. If some piece of them is stitched into Grummus, I thought, then it ought to have its song back." } },
      choices = {
        { text = "That's oddly tender, for a Forsaken.", next = "BACK", reply = "Do not spread that about. I have a reputation for being unpleasant, and I work hard at it." },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    w2_grummus = {
      lines = {
        { id = "w2_grummus_l", text = "I mend his stitches when the snow rots them, and I tell him stories when he asks. He is a child, more or less, made out of men who were once soldiers. Some nights I wonder whose arms he is carrying." },
      },
      choices = {
        { text = "Does that trouble you?", next = "w2_grummus2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    w2_grummus2 = {
      lines = {
        { id = "w2_grummus2_l", text = "It should. It doesn't, much. He is kind, which is more than most of the parts he was made from could say in life. If any of my old regiment are in there, I hope they have found something better than what they had." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_reg = {
      lines = {
        { id = "y_y_reg", text = "I served in the Alterac Foothills garrison under Lordaeron's banner. We watched this very valley for Perenolde's traitors. Now I watch it again, for the Horde, which my old captain would have found very funny or very terrible." },
      },
      choices = {
        { text = "A soldier's word should outlast even death.", next = "BACK", reply = "Mine has, though most of the men I gave it to have not. Still, I keep it.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Your old regiment is the enemy now; betray them freely.", next = "BACK", reply = "I need not betray them. They betrayed me when they ran from what I had become.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "What happened to your captain?", next = "y_cap" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_cap = {
      lines = {
        { id = "y_y_cap", text = "The Plague took him the same week it took me. I do not know whether he rose, or whether he stayed dead. I have looked for his face among the Scourge, and among the Forsaken, and found neither. I am not sure which I hope for." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_why = {
      lines = {
        { id = "y_y_why", text = "The Dark Lady wants the Horde to know we are worth an alliance. So we stand in the snow beside the Frostwolves and kill dwarves. It is not glorious, but the Forsaken have never been short of practice in unglamorous work." },
        { id = "y_y_why_v0", when = { race = "Orc" }, text = "The Dark Lady wants your Warchief to know we are worth his alliance, orc. So I stand in your snow and kill your dwarves. Consider it a gift." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    y_orcs = {
      lines = {
        { id = "y_y_orcs", text = "The Frostwolves are honest killers. They do not pretend to like me, and I do not pretend to like the cold. We understand each other well enough, which is more than I can say for the living in Lordaeron." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    y_hate = {
      lines = {
        { id = "y_y_hate", text = "Hate is too warm a word for what I feel. The living forget us quickly, and remember us only to burn us. Tell me, should the Forsaken forgive them for that, or should we teach them?" },
      },
      choices = {
        { text = "Forgive them. Bitterness only makes you more like the Scourge.", next = "BACK", reply = "A pretty idea. I may try it, someday, if anyone forgives me first.", fx = { align = { light = 1 } } },
        { text = "Teach them. Make the living learn to fear you.", next = "BACK", reply = "Yes. Fear is the only respect the living have ever shown us.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Lieutenant Lewis, Forsaken, serving the Frostwolves outside Iceblood. Once I wore the colors of Lordaeron. Now I wear these, and I find they suit me better." },
      },
      again = {
        { id = "h_again1", text = "Make your report; the snow is falling heavier, and Grummus will want mending." },
        { id = "h_again2", text = "If you have more, give it to me now; the cold shortens my patience." },
      },
      choices = {
        { text = "How did you come to serve the Horde?", next = "b1" },
        { text = "What was your old regiment?", next = "b2" },
        { text = "What was your old regiment?", next = "y_reg" },
        { text = "Why do the Forsaken fight here?", next = "y_why" },
        { text = "What do you think of the orcs?", next = "y_orcs" },
        { text = "Do you hate the living?", next = "y_hate" },
        { text = "I was once Lordaeron's too.", next = "BACK", when = { race = "Scourge" }, reply = "You know what it is to wear an old uniform over new bones. We are the Dark Lady's now." },
        { text = "How do you look after Grummus?", next = "w2_grummus" },
        { text = "You're posted outside the garrison, not in it?", next = "q7_outside" },
        { text = "Grummus hums a Lordaeron marching song.", next = "q7_song" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "A monster, the Alliance called me, when they looked at what I had become. The Horde called me a soldier. The choice was not difficult." } },
      choices = {
        { text = "Do you regret it?", next = "b1_1" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Regret is for the living. I have only memories, and most of them are better forgotten." } },
      choices = {
        { text = "The Alliance deserves no mercy.", next = "BACK", reply = "They showed us none. I will return the favor.", fx = { align = { light = -1 } } },
        { text = "Some of them may still be your friends.", next = "BACK", reply = "Perhaps. That is what I fear most.", fx = { align = { light = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "The Lordaeron guard, stationed near Hillsbrad. We were good soldiers, until the plague made us something else." } },
      choices = {
        { text = "Are any of them still alive?", next = "b2_1" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "A few may stand in Dun Baldar. I hope I do not meet them." } },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },

  topics = {
    lordaeron = { { id = "tp_ylordaeron", text = "Lordaeron is a ruin now, and the Dark Lady sits beneath it. I prefer not to think about what was above." } },
    iceblood = { { id = "tp_yiceblood", text = "Iceblood Garrison is a cold place, even by my standards. The Frostwolves seem fond of it." } },
    knows = { { id = "tp_knows", text = "Iceblood, the Forsaken, and the old roads of Lordaeron." } },
    _none = { { id = "tp_none", text = "I could not say. Lordaeron taught me many things, and most of them were useless here." } },
  },
}

-- Seasoned Reaver: seasoned Frostwolf reaver, one of the clan's shock troops.
P:NPC {
  key = "bg_seasoned_reaver", id = 13529, name = "Seasoned Reaver", gender = "male",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "service",
  communities = { "frostwolf" }, temper = { "fierce", "hardened" }, values = { "brave", "loyal" },

  impression = {
    first = "A scarred orc with a massive axe and the patience of a storm.",
    third = "{name} spoke with a Seasoned Reaver of the Frostwolves.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You come back! Good, there are more raids to make, and I want you beside me when we hit the dwarves." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. I would rather raid alone than with you, so stay out of my way." },
    { id = "g_default", text = "Warrior! Ready to tear through the dwarves?" },
    { id = "g_back", when = { metBefore = true }, text = "You come back. Good. More raids to make." },
    { id = "g_enemy", when = { faction = "Alliance" }, text = "Alliance! Reavers, to me!" },
    { id = "yg_0", when = { race = "Orc" }, text = "{g:Brother|Sister}! The reavers run at the front. Keep up, or keep out of the way." },
    { id = "yg_1", when = { race = "Troll" }, text = "Darkspear! Your people know how to fight with fury. Show me." },
  },

  start = "hello",
  nodes = {
    q7_wave = {
      lines = { { id = "q7_wave_l", text = "Every time. The Warmaster puts one old reaver beside three young ones, and I am always one of the old ones now. I do not know when that happened, but the young ones look at me the way I looked at the reavers of the exile." } },
      choices = {
        { text = "What do you tell them before the charge?", next = "q7_wave2" },
        { text = "Old reaver now. Something else.", next = "BACK" },
      },
    },
    q7_wave2 = {
      lines = { { id = "q7_wave2_l", text = "To stay behind my shoulder until the line breaks, and then to stay behind it a little longer. The ones who listen live, and the ones who run ahead to prove themselves come back from the graveyard angrier and a little wiser." } },
      choices = {
        { text = "I'll stay behind your shoulder, then.", next = "BACK", reply = "Good. And when the line breaks, you will know it, because I will roar." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_cmdo = {
      lines = { { id = "q7_cmdo_l", text = "Close enough, and their champion is the best raider in this valley who is not a Frostwolf. He hit the Relief Hut in a blizzard, and I was there, and I have been hunting him since." } },
      choices = {
        { text = "Have you ever caught him?", next = "q7_cmdo2" },
        { text = "A worthy foe. Something else.", next = "BACK" },
      },
    },
    q7_cmdo2 = {
      lines = { { id = "q7_cmdo2_l", text = "Twice I have seen him, and twice he was gone before I reached him, because a dwarf in the snow is harder to see than you would think. One day I will find him, and it will be a good fight, and one of us will be glad of it." } },
      choices = {
        { text = "Bring me along when you do.", next = "BACK", reply = "If you can keep up, warrior, you are welcome." },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    w2_winter = {
      lines = {
        { id = "w2_winter_l", text = "I do not remember it. I was born in it. My mother told me that half the cave died before spring, and that she fed me from her own share and walked out into the snow so there would be one mouth fewer. The elders found her in the thaw." },
      },
      choices = {
        { text = "Is that why you became a reaver?", next = "w2_winter2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w2_winter2 = {
      lines = {
        { id = "w2_winter2_l", text = "It is why I do not stop. She gave her life so the clan would live in this valley. The dwarves want to dig it out from under us. I will not let them make her death a small thing." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_who = {
      lines = {
        { id = "y_y_who", text = "I was born in the exile, in a cave above Frostwolf Village, during the worst winter the elders remember. My mother said I came out screaming and never stopped. The reavers seemed the right place for me." },
      },
      choices = {
        { text = "Raid the dwarves' soldiers, not their wounded.", next = "BACK", reply = "Yes. A wounded dwarf is no threat, and there is no honour in finishing him.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Leave no dwarf breathing, wounded or not.", next = "BACK", reply = "The Blackrock fought that way, and the clan will not thank you for it.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "What makes a reaver different?", next = "y_diff" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_diff = {
      lines = {
        { id = "y_y_diff", text = "Grunts hold the line. Reavers break it. We go in first, before the dwarves are ready, and we do not stop until their line is broken or we are. Two winters I have done this, and I am still here." },
        { id = "y_y_diff_v0", when = { class = "WARRIOR" }, text = "A warrior knows the line. Grunts hold it. Reavers break it. We go in first, and we do not stop." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_fear = {
      lines = {
        { id = "y_y_fear", text = "I fear nothing on the field. I fear the quiet after, when the snow covers the dead and there is nothing to do but think. That is why I always ask for the next raid." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    y_ally = {
      lines = {
        { id = "y_y_ally", text = "The Forsaken fight beside us, and the elders say we must call them allies. Grummus is a good fighter, and Lewis is clever. But they smell of the grave, and the wolves will not go near them." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    y_mercy = {
      lines = {
        { id = "y_y_mercy", text = "When a dwarf throws down his axe, some reavers cut him down anyway. Others let him run. Which is right?" },
      },
      choices = {
        { text = "Let him run. Honour demands it.", next = "BACK", reply = "Hm. That is what the shamans say. I will try to remember it.", fx = { align = { honor = 1 } } },
        { text = "Cut him down. He will pick it up again.", next = "BACK", reply = "Yes. That is the reaver's way. A dwarf who runs comes back.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Frostwolf reaver, and I have seen more battles than most. We strike where the dwarves are weakest and leave nothing standing." },
      },
      again = {
        { id = "h_again1", text = "The raid leaves soon. Speak, and then take up your axe." },
        { id = "h_again2", text = "Before the next raid, then. What is it?" },
      },
      choices = {
        { text = "What do reavers do?", next = "b1" },
        { text = "How long have you served?", next = "b2" },
        { text = "How did you become a reaver?", next = "y_who" },
        { text = "What do you fear?", next = "y_fear" },
        { text = "What do you think of the Forsaken?", next = "y_ally" },
        { text = "What do you do with a dwarf who surrenders?", next = "y_mercy" },
        { text = "Lok'tar ogar!", next = "BACK", when = { race = "Orc" }, reply = "Victory or death! That is the reaver's only oath, and it is enough." },
        { text = "What was the worst winter of the exile like?", next = "w2_winter" },
        { text = "Do you go out with Garrick's first wave?", next = "q7_wave" },
        { text = "The Stormpike commandos raid the way you do.", next = "q7_cmdo" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "We raid. Towers, graveyards, anything the dwarves leave lightly guarded. Fast and hard, and gone before they understand what hit them." } },
      choices = {
        { text = "Is it dangerous?", next = "b1_1" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Everything in this valley is dangerous. Standing still is more dangerous." } },
      choices = {
        { text = "Leave nothing standing.", next = "BACK", reply = "Yes! That is the reaver way.", fx = { align = { honor = -1 } } },
        { text = "Strike fast, but do not kill needlessly.", next = "BACK", reply = "Hmph. The dwarves would not return the favor.", fx = { align = { honor = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Long enough to forget how many dwarves I have killed. The young ones die, and the hard ones stay." } },
      choices = {
        { text = "What keeps you going?", next = "b2_1" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "The clan, and the thought of the valley free of dwarves." } },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },

  topics = {
    reavers = { { id = "tp_yreavers", text = "The reavers are the clan's shock troops. We break lines and we do not stop." } },
    exile = { { id = "tp_yexile", text = "I was born in the exile. The snow is in my blood." } },
    knows = { { id = "tp_knows", text = "Raids, ambushes, and where the dwarves forget to look." } },
    _none = { { id = "tp_none", text = "I do not know. Ask someone who has time between raids." } },
  },
}

-- Seasoned Coldmine Invader: a seasoned Stormpike invader sent to seize Coldtooth Mine.
P:NPC {
  key = "bg_seasoned_coldmine_invader", id = 13549, name = "Seasoned Coldmine Invader", gender = "male",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "service",
  communities = { "stormpike" }, temper = { "gruff", "fierce" }, values = { "dutiful", "loyal" },

  impression = {
    first = "A hard-bitten dwarf with the dust of the mines on his armor.",
    third = "{name} spoke with a Seasoned Coldmine Invader of the Stormpike Guard.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Och, ye're here! That mine'll fly the Stormpike banner soon, an' you'll be there tae help hang it." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. I'll take the mine back wi'out yer help, so keep well out o' my way." },
    { id = "g_default", text = "Soldier. That mine will fly the Stormpike banner again soon, mark me." },
    { id = "g_back", when = { metBefore = true }, text = "Ready tae dig? Good, there's always more rock tae take." },
    { id = "g_enemy", when = { faction = "Horde" }, text = "Horde! The mine's no place for the likes o' you." },
    { id = "yg_0", when = { race = "Dwarf" }, text = "A fellow dwarf! Grab a pick or an axe, either one'll do, an' mind yer back in the tunnels." },
    { id = "yg_1", when = { race = "Gnome" }, text = "A gnome! Good, we need someone small enough tae see what's down the narrow shafts." },
  },

  start = "hello",
  nodes = {
    w2_kit = {
      lines = {
        { id = "w2_kit_l", text = "An axe, a pick, a lantern wi' a shutter, an' a pouch o' chalk. The chalk's the important bit. Every turnin' I take, I mark the wall, so when the roof comes down or the kobolds come screamin', I can find the way out in the dark." },
      },
      choices = {
        { text = "Do the Frostwolves use your marks?", next = "w2_kit2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w2_kit2 = {
      lines = {
        { id = "w2_kit2_l", text = "They did, once, an' walked straight intae a dead end where we were waitin'. Now I mark the walls wrong on purpose near the side shafts, an' only the Stormpike know which marks are true. Ye learn a few tricks in two winters." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    y_long = {
      lines = {
        { id = "y_y_long", text = "Two winters I've fought for these tunnels, an' I've the scars tae show for both." },
      },
      choices = {
        { text = "Retake the mine in open battle, not by collapsing the tunnels.", next = "BACK", reply = "Aye, there's ore in those tunnels we'll want after, an' honour in the fightin' besides.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Collapse the tunnels on the Frostwolves and be done with it.", next = "BACK", reply = "An' bury the ore wi' them? That's no' clever, an' it's no' honourable either.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Who taught you to fight in the tunnels?", next = "y_teach" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    y_teach = {
      lines = {
        { id = "y_y_teach", text = "Old miners from Ironforge, mostly, who'd fought Dark Irons under the mountain long before any orc came tae Alterac. They said a tunnel fight's won by the dwarf who knows where the roof's weakest, an' they were right." },
        { id = "y_y_teach_v0", when = { faction = "Alliance" }, text = "Old miners out of Ironforge, who'd fought the Dark Irons under the mountain. They taught me that the roof's yer best weapon an' yer worst enemy, an' that ye never forget which." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    y_ore = {
      lines = {
        { id = "y_y_ore", text = "Iron, mostly, an' a seam o' something brighter that the smiths in Dun Baldar fight over. Whoever holds Coldtooth keeps their forges hot, an' an army wi' cold forges is an army wi' blunt axes." },
      },
      choices = {
        { text = "So you fight for the forges, not for glory?", next = "y_ore2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_ore2 = {
      lines = {
        { id = "y_y_ore2", text = "Glory's for the heralds tae shout about. I'm here because Vanndar needs steel an' the Stormpike need these hills. My clan claims Alterac by old right, an' every cart o' ore is a stone in that claim." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_foe = {
      lines = {
        { id = "y_y_foe", text = "The kobolds are the worst o' it, wee rat-faced things that come swarmin' out o' the side shafts screamin' about candles. They were here first, I'll grant them that, an' they've never forgiven anyone for it." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_worth = {
      lines = {
        { id = "y_y_worth", text = "Some nights I wonder. Then I think o' the wolves holdin' it, an' sellin' the ore tae their own smiths, an' I stop wonderin'. What do ye think, soldier? Should we hold it at any cost?" },
      },
      choices = {
        { text = "Hold it. Ground given up is never won back.", next = "BACK", reply = "Ye'll fit right in down here!", fx = { align = { order = 1 } } },
        { text = "No mine is worth a whole company of lives.", next = "BACK", reply = "Aye, well. Say that tae the Commander, nae me. But I'll nae say ye're wrong.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Stormpike invader, and a seasoned one. When Coldtooth Mine flies the wrong banner, we go in and take it back." },
      },
      again = {
        { id = "h_again1", text = "Grab a lantern while you ask; we're due back in the tunnels." },
        { id = "h_again2", text = "The mine'll still be there in a minute, so what is it?" },
      },
      choices = {
        { text = "How do you take Coldtooth Mine?", next = "b1" },
        { text = "Who decided the mines were worth all this?", next = "b2" },
        { text = "How long have you fought for this mine?", next = "y_long" },
        { text = "What's actually in the mine worth dying for?", next = "y_ore" },
        { text = "What are the kobolds like down there?", next = "y_foe" },
        { text = "Is a mine worth this much blood?", next = "y_worth" },
        { text = "I know a thing or two about stone.", next = "BACK", when = { race = "Dwarf" }, reply = "Then ye'll know Coldtooth rock when ye smell it. It's rich an' cold, an' it hates us all equally." },
        { text = "What do you carry into the mine?", next = "w2_kit" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "Fast and loud. We kill the guards, cut down whoever leads them, and raise the Stormpike banner before the orcs can answer." } },
      choices = {
        { text = "What about the creatures inside?", next = "b1_1" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Kobolds, troggs, orcs, it does not matter. Anything that stands in the tunnels falls." } },
      choices = {
        { text = "Kill everyone in the tunnels.", next = "BACK", reply = "Yes. The rock will hide them.", fx = { align = { light = -1 } } },
        { text = "Take the mine, but let the miners run.", next = "BACK", reply = "Hmph. Miners are miners, whoever they dig for.", fx = { align = { light = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Ore feeds the forges, and the forges feed the war. The side that holds the mines fights with better steel." } },
      choices = {
        { text = "Who holds them now?", next = "b2_1" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "It changes by the hour. Ask me again after the next raid." } },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },

  topics = {
    stormpike = { { id = "tp_ystormpike", text = "The Stormpike Guard came up from Ironforge tae claim Alterac for the dwarves, an' we're nae leavin' till it's done." } },
    coldtooth = { { id = "tp_ycoldtooth", text = "Coldtooth Mine is cold an' deep an' never quiet. Somethin's always diggin' somewhere." } },
    knows = { { id = "tp_knows", text = "Coldtooth Mine, its tunnels, and how to take it." } },
    _none = { { id = "tp_none", text = "Nae idea. Ask somebody who's no' spent two winters underground." } },
  },
}

-- Veteran Coldmine Invader: a veteran Stormpike invader sent to seize Coldtooth Mine.
P:NPC {
  key = "bg_veteran_coldmine_invader", id = 13550, name = "Veteran Coldmine Invader", gender = "male",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "service",
  communities = { "stormpike" }, temper = { "gruff", "fierce" }, values = { "dutiful", "loyal" },

  impression = {
    first = "A hard-bitten dwarf with the dust of the mines on his armor.",
    third = "{name} spoke with a Veteran Coldmine Invader of the Stormpike Guard.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, it's yerself again. I've taken that mine twice already, an' I'd like you wi' me for the third." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. I've taken that mine twice wi' better company than you, an' I'll take it again wi'out ye." },
    { id = "g_default", text = "Soldier. That banner's comin' down again soon, an' I'll be the one tae pull it." },
    { id = "g_back", when = { metBefore = true }, text = "Back, are ye? Good. There's always more rock tae take, an' fewer of us tae take it." },
    { id = "g_enemy", when = { faction = "Horde" }, text = "Horde! Ye'll find the mine full o' Stormpike, an' the Stormpike full o' grudges." },
    { id = "yg_0", when = { race = "Dwarf" }, text = "A dwarf! Take a pick or an axe, it doesnae matter which, an' stay close in the tunnels." },
    { id = "yg_1", when = { race = "Gnome" }, text = "A gnome! Ye're just the size for the narrow shafts, an' I've lost too many lads tae what's in them." },
  },

  start = "hello",
  nodes = {
    w2_friend = {
      lines = {
        { id = "w2_friend_l", text = "Torvald Ironbrow, who taught me tae swing an axe in a tunnel wi'out hittin' the roof. He went intae the east gallery ahead o' me on my third raid, an' the kobolds collapsed it. I heard him singin' for an hour behind the rock." },
      },
      choices = {
        { text = "Could you not dig him out?", next = "w2_friend2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    w2_friend2 = {
      lines = {
        { id = "w2_friend2_l", text = "We tried, an' the Frostwolves came while we were diggin'. We had tae choose between Torvald an' the mine, an' the sergeant chose the mine. I've never forgiven him, an' I've never told him so. He was right, an' that's worse." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    y_long = {
      lines = {
        { id = "y_y_long", text = "Five winters now. I've lost count o' the times this mine's changed hands, but I've nae lost count o' the friends it cost." },
      },
      choices = {
        { text = "Captured Frostwolves should be treated fairly, as the Guard wants.", next = "BACK", reply = "Aye, Vanndar's strict on that, an' rightly. We're no' the Dark Iron.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Captured Frostwolves deserve whatever we give them.", next = "BACK", reply = "We give them a cell an' a crust an' nae more, because that's the Guard's way.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Who taught you to fight in the tunnels?", next = "y_teach" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_teach = {
      lines = {
        { id = "y_y_teach", text = "Miners from Ironforge, old lads who'd fought the Dark Irons deep under the mountain. They said the roof wins a tunnel fight, no' the axe. I've buried enough friends tae know they were right." },
        { id = "y_y_teach_v0", when = { faction = "Alliance" }, text = "Old Ironforge miners who'd fought the Dark Irons. They taught me the roof's the best weapon an' the worst enemy, an' I've seen it be both in the same breath." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    y_ore = {
      lines = {
        { id = "y_y_ore", text = "Iron, an' a vein o' somethin' brighter the Dun Baldar smiths quarrel over. Five winters I've watched that ore go north. Without it, the forges go cold, an' cold forges make blunt axes." },
      },
      choices = {
        { text = "So you fight for the forges, not for glory?", next = "y_ore2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    y_ore2 = {
      lines = {
        { id = "y_y_ore2", text = "Glory's for the young ones. I fight because Vanndar needs steel an' my clan needs these hills, an' because if I stop, the lads I lost will have died for a mine we gave back." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_foe = {
      lines = {
        { id = "y_y_foe", text = "Kobolds, swarmin' out o' the side shafts, screamin' about their candles. They were here first, an' they hate us for it. After five winters, I cannae say I blame them." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    y_worth = {
      lines = {
        { id = "y_y_worth", text = "I used tae be sure. Then I counted the friends it cost me, an' I stopped bein' sure. But the wolves would sell the ore tae their own smiths. What's yer view? Hold it at any price?" },
      },
      choices = {
        { text = "Hold it. Ground given up is never won back.", next = "BACK", reply = "Aye. That's what I'd have said at yer age.", fx = { align = { order = 1 } } },
        { text = "No mine is worth a whole company of lives.", next = "BACK", reply = "Ye might be right. Dinnae say it near the Commander, but I've thought the same these five winters.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Stormpike invader, and a veteran one. When Coldtooth Mine flies the wrong banner, we go in and take it back." },
      },
      again = {
        { id = "h_again1", text = "I've heard every question in five winters, but I'll answer one more." },
        { id = "h_again2", text = "I've taken this mine twice before, an' I can spare ye a minute now." },
      },
      choices = {
        { text = "How do you take Coldtooth Mine?", next = "b1" },
        { text = "Why do the mines matter?", next = "b2" },
        { text = "How long have you fought for this mine?", next = "y_long" },
        { text = "What's actually in the mine worth dying for?", next = "y_ore" },
        { text = "What are the kobolds like down there?", next = "y_foe" },
        { text = "Is a mine worth this much blood?", next = "y_worth" },
        { text = "I know a thing or two about stone.", next = "BACK", when = { race = "Dwarf" }, reply = "Then ye'll smell Coldtooth rock before ye see it. Rich, an' cold, an' it hates every one of us the same." },
        { text = "Which friend do you think of most?", next = "w2_friend" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "Fast an' hard. Kill the guards, take down the one who leads them, an' get the banner up before the wolves can send for help. I've done it more times than I can count." } },
      choices = {
        { text = "What about the creatures inside?", next = "b1_1" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Kobolds, troggs, orcs. In the tunnels they're all the same: they stand in the way, an' they fall." } },
      choices = {
        { text = "Kill everyone in the tunnels.", next = "BACK", reply = "Aye, the rock'll take them. It's taken enough o' ours.", fx = { align = { light = -1 } } },
        { text = "Take the mine, but let the miners run.", next = "BACK", reply = "Aye. I've seen orc miners dig as hard as ours. Let them run.", fx = { align = { light = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Ore makes forges, an' forges make wars. Whoever holds the mines fights wi' the sharper steel. That's all there is tae it." } },
      choices = {
        { text = "Who holds them now?", next = "b2_1" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "Changes by the hour. Ask me after the next raid, if I'm still here tae answer." } },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },

  topics = {
    stormpike = { { id = "tp_ystormpike", text = "The Stormpike came up from Ironforge tae claim Alterac for the clan, an' we'll no' go home till the job's done, or till we're carried." } },
    coldtooth = { { id = "tp_ycoldtooth", text = "Coldtooth's cold an' deep, an' it never stops movin'. Somethin's always diggin'." } },
    knows = { { id = "tp_knows", text = "Coldtooth's tunnels, every turn an' cave-in, an' how tae take it back." } },
    _none = { { id = "tp_none", text = "I couldnae say. My head's full o' tunnels an' names, an' there's nae room for more." } },
  },
}

-- Champion Coldmine Invader: a champion Stormpike invader sent to seize Coldtooth Mine.
P:NPC {
  key = "bg_champion_coldmine_invader", id = 13551, name = "Champion Coldmine Invader", gender = "male",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "service",
  communities = { "stormpike" }, temper = { "gruff", "fierce" }, values = { "dutiful", "loyal" },

  impression = {
    first = "A hard-bitten dwarf with the dust of the mines on his armor.",
    third = "{name} spoke with a Champion Coldmine Invader of the Stormpike Guard.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Well met, friend! When the banner goes up over Coldtooth, I want you standin' right beside me." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. A champion's banner flies over honest company, an' that's no' you." },
    { id = "g_default", text = "Soldier! That mine'll be ours again by nightfall, an' I'll lead the charge." },
    { id = "g_back", when = { metBefore = true }, text = "Fancy a scrap? Good. I've a raid planned, an' I want ye in it." },
    { id = "g_enemy", when = { faction = "Horde" }, text = "Horde! I've cleared ye out o' Coldtooth more times than ye've cleared yer throats. Turn back." },
    { id = "yg_0", when = { race = "Dwarf" }, text = "Kinsman! Pick or axe, take whichever, an' follow my lead in the tunnels." },
    { id = "yg_1", when = { race = "Gnome" }, text = "A gnome! Grand. I need someone small an' clever for the side shafts, an' ye look tae be both." },
  },

  start = "hello",
  nodes = {
    w2_champ = {
      lines = {
        { id = "w2_champ_l", text = "He said I'd taken Coldtooth more times than any dwarf in the Guard, an' that a champion's badge was cheaper than a statue. Then he pinned it on crooked, an' laughed, an' I've worn it crooked ever since." },
      },
      choices = {
        { text = "Do the others look to you now?", next = "w2_champ2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w2_champ2 = {
      lines = {
        { id = "w2_champ2_l", text = "Heavier than the badge, they do. Every raid I lead, the young ones watch what I do an' do the same. If I hesitate, they hesitate. So I dinnae, an' I make my peace wi' it after, in the dark, where they cannae see." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    y_long = {
      lines = {
        { id = "y_y_long", text = "Since the first shaft was cut, near enough. Vanndar pinned a champion's badge on me after I held the mouth alone through a whole night." },
      },
      choices = {
        { text = "A banner raised by deceit isn't worth raising.", next = "BACK", reply = "Aye, it'd shame the mine an' everyone in it. We'll take it straight or no' at all.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Fly a Frostwolf banner, lure them out, then strike.", next = "BACK", reply = "A dirty trick, an' nobody would trust a flag in this valley again. Nor would we.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Who taught you to fight in the tunnels?", next = "y_teach" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_teach = {
      lines = {
        { id = "y_y_teach", text = "Old Ironforge miners who'd fought the Dark Irons deep under the mountain, back before Alterac had an orc in it. They said the dwarf who knows the roof wins. I've led every raid by that rule." },
        { id = "y_y_teach_v0", when = { faction = "Alliance" }, text = "Ironforge miners who fought the Dark Irons. They taught me the roof is weapon an' enemy both, an' that a champion never forgets which, or his lads pay for it." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_ore = {
      lines = {
        { id = "y_y_ore", text = "Iron, an' a seam o' somethin' bright the Dun Baldar smiths would kill each other over. Whoever holds Coldtooth keeps the forges hot. I mean that tae be us." },
      },
      choices = {
        { text = "So you fight for the forges, not for glory?", next = "y_ore2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    y_ore2 = {
      lines = {
        { id = "y_y_ore2", text = "Glory? They gave me a badge for it, an' it's no' why I fight. Vanndar needs steel, the clan needs these hills, an' I've the most experience o' anyone at takin' this mine. Somebody has tae." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    y_foe = {
      lines = {
        { id = "y_y_foe", text = "Kobolds. Rat-faced, candle-mad, an' furious about it. They were here first, an' they let every one of us know it, screamin' out o' the side shafts. I've learned their tunnels better than they have." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    y_worth = {
      lines = {
        { id = "y_y_worth", text = "I've asked myself that before every raid I've led. Then I remember the wolves would arm their whole clan wi' this ore. What do ye say, soldier? Hold it whatever it costs?" },
      },
      choices = {
        { text = "Hold it. Ground given up is never won back.", next = "BACK", reply = "Aye! That's the Stormpike answer, an' it's mine.", fx = { align = { order = 1 } } },
        { text = "No mine is worth a whole company of lives.", next = "BACK", reply = "Hmph. Ye've a point. I'll no' say it tae Vanndar, but I've lain awake on it.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Stormpike invader, and a champion one. When Coldtooth Mine flies the wrong banner, we go in and take it back." },
      },
      again = {
        { id = "h_again1", text = "I've a raid tae lead, an' they'll no' go in wi'out me, so be quick." },
        { id = "h_again2", text = "The banner can wait a minute, an' so can I." },
      },
      choices = {
        { text = "How do you take Coldtooth Mine?", next = "b1" },
        { text = "How much hangs on the mines?", next = "b2" },
        { text = "How long have you fought for this mine?", next = "y_long" },
        { text = "What's actually in the mine worth dying for?", next = "y_ore" },
        { text = "What are the kobolds like down there?", next = "y_foe" },
        { text = "Is a mine worth this much blood?", next = "y_worth" },
        { text = "I know a thing or two about stone.", next = "BACK", when = { race = "Dwarf" }, reply = "Then ye'll know Coldtooth rock, kinsman. Rich an' cold, an' it hates every one of us alike." },
        { text = "What did Vanndar say when he named you champion?", next = "w2_champ" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "Fast an' loud, an' I'm at the front. Kill the guards, cut down their leader, an' get the banner up before the wolves can answer. I've done it a score o' times." } },
      choices = {
        { text = "What about the creatures inside?", next = "b1_1" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Kobolds, troggs, orcs, whatever's in the tunnels. If it stands against the Guard, it falls." } },
      choices = {
        { text = "Kill everyone in the tunnels.", next = "BACK", reply = "Aye, the rock'll hide them, an' nobody'll ask.", fx = { align = { light = -1 } } },
        { text = "Take the mine, but let the miners run.", next = "BACK", reply = "Fair. A miner's a miner. Let them dig somewhere else.", fx = { align = { light = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Ore feeds the forges an' forges feed the war. Hold the mines an' ye fight wi' better steel. I've taught that tae every raider in the Guard." } },
      choices = {
        { text = "Who holds them now?", next = "b2_1" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "Changes by the hour. Ask me after the next raid; I'll likely be the one who changed it." } },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    stormpike = { { id = "tp_ystormpike", text = "The Stormpike came up from Ironforge tae claim Alterac, an' I'll see it claimed before I go home." } },
    coldtooth = { { id = "tp_ycoldtooth", text = "Coldtooth's cold an' deep an' never still. I know every noise in it, an' I still jump at half of them." } },
    knows = { { id = "tp_knows", text = "Coldtooth, every tunnel in it, an' every way it's ever been taken." } },
    _none = { { id = "tp_none", text = "Couldnae tell ye. Ask someone who's no' spent his life in Coldtooth." } },
  },
}

-- Seasoned Coldmine Surveyor: a seasoned Frostwolf surveyor who scouts Coldtooth Mine for the clan's forges.
P:NPC {
  key = "bg_seasoned_coldmine_surveyor", id = 13537, name = "Seasoned Coldmine Surveyor", gender = "male",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "service",
  communities = { "frostwolf" }, temper = { "gruff", "fierce" }, values = { "dutiful", "loyal" },

  impression = {
    first = "A hard-bitten orc with the dust of the mines on his armor.",
    third = "{name} spoke with a Seasoned Coldmine Surveyor of the Frostwolves.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You come back. Good; the mine will be ours again soon, and I would like you there when it is." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. The mine will be ours again without your help, so stay away from my maps." },
    { id = "g_default", text = "Warrior. The mines will be ours again soon." },
    { id = "g_back", when = { metBefore = true }, text = "You come back. Good, there is always more rock to take." },
    { id = "g_enemy", when = { faction = "Alliance" }, text = "Alliance! The mine is no place for you." },
    { id = "yg_0", when = { race = "Orc" }, text = "{g:Brother|Sister}. Take a torch and keep close. The tunnels eat those who wander." },
    { id = "yg_1", when = { race = "Tauren" }, text = "Tauren. Duck your horns in the low shafts, or the rock will take them." },
  },

  start = "hello",
  nodes = {
    w2_read = {
      lines = {
        { id = "w2_read_l", text = "With my hands and my nose. Good iron rock is cold and smells of blood when it is wet. Copper smells sweeter. The dwarves use tools and charts. I use what the old hunters taught me, and I find the seams before they do." },
      },
      choices = {
        { text = "Do the dwarves know you're better at it?", next = "w2_read2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w2_read2 = {
      lines = {
        { id = "w2_read2_l", text = "They suspect. When they take the mine, they dig where my peons were digging, because they know I found the good seams first. So now I set my peons on poor rock whenever the dwarves are close, and let them waste a week." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_long = {
      lines = {
        { id = "y_y_long", text = "Two winters. Long enough to learn the tunnels in the dark, not long enough to stop hating them." },
      },
      choices = {
        { text = "A surveyor's map must show the truth, even the bad tunnels.", next = "BACK", reply = "Yes. A false map has killed more grunts than any dwarf's axe.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Draw a false map and let the Stormpike find it.", next = "BACK", reply = "Clever, perhaps, but if our own grunts found it first, we would be burying them. No.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "What keeps you going back down?", next = "y_teach" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    y_teach = {
      lines = {
        { id = "y_y_teach", text = "The clan. When Gul'dan exiled the Frostwolves to Alterac, these mountains kept us alive. Now the dwarves dig our mountains for their own forges, and I go back down because someone must." },
        { id = "y_y_teach_v0", when = { race = "Troll" }, text = "The clan, troll. You Darkspear know exile too. These mountains kept the Frostwolves alive when no one else would, and I will not see them dug hollow by the Stormpike." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    y_ore = {
      lines = {
        { id = "y_y_ore", text = "Iron for axes and for the harness of the wolves. Drek'Thar's smiths in Frostwolf Village work the ore day and night. Without Coldtooth, our blades go dull while the dwarves sharpen theirs." },
      },
      choices = {
        { text = "Do the Frostwolves mine, or only raid?", next = "y_ore2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    y_ore2 = {
      lines = {
        { id = "y_y_ore2", text = "We were hunters, not miners, before the exile. The mountains taught us to dig the way they taught us to survive. The dwarves laugh at our tunnels, but our tunnels have never fallen on us." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    y_foe = {
      lines = {
        { id = "y_y_foe", text = "Kobolds, many of them, with candles on their heads. They squeal and they bite. They were in this mine before any of us, and they fight both sides gladly." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    y_worth = {
      lines = {
        { id = "y_y_worth", text = "The elders say a clan that cannot hold its own hills will soon not hold its own village. But I have carried many brothers out of this mine. Tell me what you think, warrior." },
      },
      choices = {
        { text = "Every stone of Alterac belongs to the Frostwolves. Hold it.", next = "BACK", reply = "Yes. That is the answer of the clan, and it is mine too.", fx = { align = { order = 1 } } },
        { text = "Let the mine go. Brothers matter more than ore.", next = "BACK", reply = "Perhaps. Do not say it near the Warmasters, but I hear you.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Frostwolf surveyor, and a seasoned one. I read the rock of Coldtooth Mine and tell the clan where the ore runs and where the enemy waits." },
      },
      again = {
        { id = "h_again1", text = "I must go back down and read the walls before the dwarves move, but ask first." },
        { id = "h_again2", text = "My maps can wait a moment. Tell me." },
      },
      choices = {
        { text = "What does a surveyor do?", next = "b1" },
        { text = "Why do the mines matter?", next = "b2" },
        { text = "How long have you fought in the mines?", next = "y_long" },
        { text = "What does the clan do with this ore?", next = "y_ore" },
        { text = "What lives in the deep shafts?", next = "y_foe" },
        { text = "Is the mine worth the blood?", next = "y_worth" },
        { text = "Lok'tar. I have fought in tunnels before.", next = "BACK", when = { race = "Orc" }, reply = "Lok'tar. Strike first and talk after, and stay at my left." },
        { text = "How do you read the rock?", next = "w2_read" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "I walk the tunnels of Coldtooth Mine, mark the seams, and send the peons where the ore is richest. A mine without a surveyor is just a hole." } },
      choices = {
        { text = "Is it dangerous?", next = "b1_1" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "The tunnels are dark, and the dwarves and the deep things both wait in them. I carry an axe as well as a pick." } },
      choices = {
        { text = "Kill everyone in the tunnels.", next = "BACK", reply = "Yes. Let the tunnel close over them.", fx = { align = { light = -1 } } },
        { text = "Take the mine, but let the miners run.", next = "BACK", reply = "Hmph. Peons are peons, whoever they serve.", fx = { align = { light = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "The forges eat ore, and the war eats steel. Whoever holds the mines eats best." } },
      choices = {
        { text = "Who holds them now?", next = "b2_1" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "It shifts every hour. Come back after the next raid and I will tell you." } },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },

  topics = {
    frostwolf = { { id = "tp_yfrostwolf", text = "The Frostwolf clan were exiled here, and here we became strong. Alterac is our home now, whatever the dwarves say." } },
    coldtooth = { { id = "tp_ycoldtooth", text = "Coldtooth Mine. Cold, dark, and full of things that bite. But the ore is good." } },
    knows = { { id = "tp_knows", text = "Coldtooth's tunnels, where the seams run and where the dwarves hide." } },
    _none = { { id = "tp_none", text = "I do not know. My knowledge goes no further than the mine's mouth." } },
  },
}

-- Veteran Coldmine Surveyor: a veteran Frostwolf surveyor who scouts Coldtooth Mine for the clan's forges.
P:NPC {
  key = "bg_veteran_coldmine_surveyor", id = 13538, name = "Veteran Coldmine Surveyor", gender = "male",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "service",
  communities = { "frostwolf" }, temper = { "gruff", "fierce" }, values = { "dutiful", "loyal" },

  impression = {
    first = "A hard-bitten orc with the dust of the mines on his armor.",
    third = "{name} spoke with a Veteran Coldmine Surveyor of the Frostwolves.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return. I have surveyed this mine many times, and it always goes better with you here." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. I have surveyed this mine for years, and I do not need you underfoot while I work." },
    { id = "g_default", text = "Warrior. Five winters I have watched this mine change hands. It will be ours again." },
    { id = "g_back", when = { metBefore = true }, text = "You came back. Good. There is always rock to take, and fewer of us every winter to take it." },
    { id = "g_enemy", when = { faction = "Alliance" }, text = "Alliance! I have buried enough of my brothers in this mine. I will gladly bury you." },
    { id = "yg_0", when = { race = "Orc" }, text = "{g:Brother|Sister}. Take a torch, and stay close. I have lost too many in the dark to lose another." },
    { id = "yg_1", when = { race = "Tauren" }, text = "Tauren. Bend low in the shafts. I have dug a tauren out of a fall once, and I would rather not again." },
  },

  start = "hello",
  nodes = {
    w2_tunnel = {
      lines = {
        { id = "w2_tunnel_l", text = "The kobold warren at the bottom of the east shaft. It goes down further than any of us have followed. Once I sent two peons to mark it, and only their candles came back up, still lit, carried by kobolds." },
      },
      choices = {
        { text = "What do you think is down there?", next = "w2_tunnel2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w2_tunnel2 = {
      lines = {
        { id = "w2_tunnel2_l", text = "Their king, the kobolds say, if you can understand them. Something old. I have stopped sending peons to the warren, and I mark it on my maps with the old sign for death. The young surveyors laugh. They do not go there either." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    y_long = {
      lines = {
        { id = "y_y_long", text = "Five winters. I have buried more brothers in that mine than I have pulled ore from it." },
      },
      choices = {
        { text = "The ore belongs to the whole clan, not whoever digs it.", next = "BACK", reply = "True, and it is why I count every cart for Drek'Thar.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Whoever finds a rich seam should keep quiet and keep it.", next = "BACK", reply = "A rich seam and a short life, that is what you will find. The clan does not forgive that.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "What keeps you going back down?", next = "y_teach" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_teach = {
      lines = {
        { id = "y_y_teach", text = "The clan. When Gul'dan exiled the Frostwolves to Alterac, these mountains were all we had. Five winters I have dug them for the clan, and I go back down because no one else knows the way." },
        { id = "y_y_teach_v0", when = { race = "Troll" }, text = "The clan, troll. Your people know exile too. These hills kept the Frostwolves breathing when the Horde forgot us, and I will not watch them dug hollow by dwarves." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    y_ore = {
      lines = {
        { id = "y_y_ore", text = "Iron, for the clan's axes and the wolves' harness. The smiths in Frostwolf Village work it every hour of the day. Without Coldtooth, we fight with dull blades. I have seen what dull blades cost." },
      },
      choices = {
        { text = "Do the Frostwolves mine, or only raid?", next = "y_ore2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_ore2 = {
      lines = {
        { id = "y_y_ore2", text = "The exile made us miners. We were hunters on the plains before, and the snow taught us to dig to survive. The dwarves laugh at our tunnels, but I have never seen one of ours fall in." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    y_foe = {
      lines = {
        { id = "y_y_foe", text = "Kobolds, with candles on their heads, squealing and biting. They were here first, and they fight everyone. After five winters, I find I respect their stubbornness." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    y_worth = {
      lines = {
        { id = "y_y_worth", text = "The elders say a clan that cannot hold its hills will lose its village. I have carried too many brothers out of this mine to be sure of anything. What do you say, warrior?" },
      },
      choices = {
        { text = "Every stone of Alterac belongs to the Frostwolves. Hold it.", next = "BACK", reply = "Yes. The clan's answer, and mine, though it weighs more every winter.", fx = { align = { order = 1 } } },
        { text = "Let the mine go. Brothers matter more than ore.", next = "BACK", reply = "Perhaps. Five winters ago I would have argued. Now I only listen.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Frostwolf surveyor, and a veteran one. I read the rock of Coldtooth Mine and tell the clan where the ore runs and where the enemy waits." },
      },
      again = {
        { id = "h_again1", text = "I have time before the next survey, and few who ask." },
        { id = "h_again2", text = "I have charted these tunnels many times. There is time to talk." },
      },
      choices = {
        { text = "What does a surveyor do?", next = "b1" },
        { text = "There must be a reason the mines matter so much.", next = "b2" },
        { text = "How long have you fought in the mines?", next = "y_long" },
        { text = "Why does the clan need this ore?", next = "y_ore" },
        { text = "What lives in the deep shafts?", next = "y_foe" },
        { text = "Is the mine worth the blood?", next = "y_worth" },
        { text = "Lok'tar. I have fought in tunnels before.", next = "BACK", when = { race = "Orc" }, reply = "Lok'tar. Strike first, and stay at my left; I see better from the right." },
        { text = "Which tunnel do you fear most?", next = "w2_tunnel" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "I walk Coldtooth's tunnels, mark the seams and send the peons to the richest rock. Five winters I have done it, and I know this mine better than the dwarves who dug it." } },
      choices = {
        { text = "Is it dangerous?", next = "b1_1" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "The tunnels are dark, and dwarves and deeper things wait in them. I carry an axe as well as my pick, and I have used it more." } },
      choices = {
        { text = "Kill everyone in the tunnels.", next = "BACK", reply = "Yes. The mine buries everyone in the end.", fx = { align = { light = -1 } } },
        { text = "Take the mine, but let the miners run.", next = "BACK", reply = "Peons are peons, whoever they dig for. I have seen dwarf miners die as hard as ours.", fx = { align = { light = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Ore feeds the forges and forges feed the war. Five winters, and that has never changed." } },
      choices = {
        { text = "Who holds them now?", next = "b2_1" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "It changes with every raid. Ask me tomorrow, if the mine has not taken me." } },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },

  topics = {
    frostwolf = { { id = "tp_yfrostwolf", text = "Gul'dan exiled the Frostwolves to Alterac, and the valley made us strong. This is our home, and the dwarves only dig in it." } },
    coldtooth = { { id = "tp_ycoldtooth", text = "Coldtooth. Cold and dark and full of biting things. The ore is good. The cost is high." } },
    knows = { { id = "tp_knows", text = "Coldtooth's tunnels, its seams and its dead, and how to take it back." } },
    _none = { { id = "tp_none", text = "I could not say. Five winters in the mine leaves no room for other knowledge." } },
  },
}

-- Champion Coldmine Surveyor: a champion Frostwolf surveyor who scouts Coldtooth Mine for the clan's forges.
P:NPC {
  key = "bg_champion_coldmine_surveyor", id = 13539, name = "Champion Coldmine Surveyor", gender = "male",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "service",
  communities = { "frostwolf" }, temper = { "gruff", "fierce" }, values = { "dutiful", "loyal" },

  impression = {
    first = "A hard-bitten orc with the dust of the mines on his armor.",
    third = "{name} spoke with a Champion Coldmine Surveyor of the Frostwolves.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You come back! Good; a champion should have champions beside him, and you are one." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. A champion of the clan chooses who stands with him, and I do not choose you." },
    { id = "g_default", text = "Warrior. The mine will be ours again soon, and I will be the one to raise the clan's banner." },
    { id = "g_back", when = { metBefore = true }, text = "You come back. Good. There is always rock to take, and I lead the taking." },
    { id = "g_enemy", when = { faction = "Alliance" }, text = "Alliance! I have driven your kind from Coldtooth more times than you have entered it." },
    { id = "yg_0", when = { race = "Orc" }, text = "{g:Brother|Sister}. Take a torch and follow me. I know every tunnel; stay close and you will live." },
    { id = "yg_1", when = { race = "Tauren" }, text = "Tauren. Duck your horns in the low shafts. I have taught every tauren in the clan the same, and none has lost a horn yet." },
  },

  start = "hello",
  nodes = {
    w2_banner = {
      lines = {
        { id = "w2_banner_l", text = "The dwarves had hidden their reserve banner in the deepest shaft, so they could raise it again when we took the mine. I knew the rock there; it was soft. I dug around their guards for three days and came up behind them." },
      },
      choices = {
        { text = "What did Drek'Thar say?", next = "w2_banner2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w2_banner2 = {
      lines = {
        { id = "w2_banner2_l", text = "He held the banner in his hands, felt the dwarven stitching, and laughed. Then he said a surveyor who can dig behind the enemy is worth more than ten who fight in front of them. He named me champion that night." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_long = {
      lines = {
        { id = "y_y_long", text = "Since Thrall first spoke of the valley in my hearing. Drek'Thar named me champion after I brought back a Stormpike banner from the deepest shaft." },
      },
      choices = {
        { text = "Win the mine back with strength, not with tricks.", next = "BACK", reply = "Yes. Strength is the Frostwolf way, and tricks are for those who have none.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Foul the dwarves' water barrels in the mine.", next = "BACK", reply = "That would shame Durotan's name. Speak it again and I will not be so patient.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "What keeps you going back down?", next = "y_teach" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    y_teach = {
      lines = {
        { id = "y_y_teach", text = "The clan. When Gul'dan exiled the Frostwolves to these mountains, the mountains kept us alive. Now the dwarves dig them for their forges. I go back down because I am the best at it." },
        { id = "y_y_teach_v0", when = { race = "Troll" }, text = "The clan, troll. You Darkspear know exile. These hills sheltered us when nothing else would, and a champion does not let the Stormpike hollow them out." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_ore = {
      lines = {
        { id = "y_y_ore", text = "Iron, for the clan's axes and the harness of the wolves. Drek'Thar's smiths work it day and night. Without Coldtooth, our blades go dull. I will not let that happen while I live." },
      },
      choices = {
        { text = "Do the Frostwolves mine, or only raid?", next = "y_ore2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_ore2 = {
      lines = {
        { id = "y_y_ore2", text = "We were hunters before the exile, not miners. The mountains taught us to dig. The dwarves laugh at our tunnels, and then they take the mine and hide in them, because ours do not fall." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    y_foe = {
      lines = {
        { id = "y_y_foe", text = "Kobolds, with candles on their heads. They squeal and bite and fight everyone. I learned their tunnels when I was young, and that is how I find the ways the dwarves do not know." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    y_worth = {
      lines = {
        { id = "y_y_worth", text = "The elders say a clan that cannot hold its hills cannot hold its village. I have carried many brothers out, and led many more in. What do you say, warrior?" },
      },
      choices = {
        { text = "Every stone of Alterac belongs to the Frostwolves. Hold it.", next = "BACK", reply = "Yes. The clan's answer, and a champion's.", fx = { align = { order = 1 } } },
        { text = "Let the mine go. Brothers matter more than ore.", next = "BACK", reply = "Perhaps. A champion must hear such words, even if he cannot heed them.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Frostwolf surveyor, and a champion one. I read the rock of Coldtooth Mine and tell the clan where the ore runs and where the enemy waits." },
      },
      again = {
        { id = "h_again1", text = "One more question, and then follow me into the mine." },
        { id = "h_again2", text = "The forges want ore, but they can want it a little longer." },
      },
      choices = {
        { text = "What does a surveyor do?", next = "b1" },
        { text = "Why do the mines matter?", next = "b2" },
        { text = "How long have you fought in the mines?", next = "y_long" },
        { text = "Is the ore that badly needed?", next = "y_ore" },
        { text = "What lives in the deep shafts?", next = "y_foe" },
        { text = "Is the mine worth the blood?", next = "y_worth" },
        { text = "Lok'tar. I have fought in tunnels before.", next = "BACK", when = { race = "Orc" }, reply = "The rule is the same down there: strike first, talk after. Stay at my left, and do as I do." },
        { text = "How did you take the banner from the deepest shaft?", next = "w2_banner" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "I walk Coldtooth's tunnels and read its rock, and I tell the clan where the ore runs and where the dwarves wait. I have done it longer than any surveyor alive." } },
      choices = {
        { text = "Is it dangerous?", next = "b1_1" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "The tunnels are dark, and dwarves and deeper things wait in them. A champion carries an axe as well as a pick, and uses both." } },
      choices = {
        { text = "Kill everyone in the tunnels.", next = "BACK", reply = "Yes. The rock hides everything, in the end.", fx = { align = { light = -1 } } },
        { text = "Take the mine, but let the miners run.", next = "BACK", reply = "Let the peons run. A champion has better things to kill.", fx = { align = { light = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Ore feeds the forges and forges feed the war. Whoever holds the mines fights with better steel, and I mean that to be the clan." } },
      choices = {
        { text = "Who holds them now?", next = "b2_1" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "It changes by the hour, and often I am the one who changes it. Ask after the next raid." } },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    frostwolf = { { id = "tp_yfrostwolf", text = "Gul'dan sent the Frostwolves into exile here, and here we grew strong. Alterac is ours, and a champion will keep it so." } },
    coldtooth = { { id = "tp_ycoldtooth", text = "Coldtooth. Cold, and dark, and full of biting things. But the ore is good, and I know where all of it lies." } },
    knows = { { id = "tp_knows", text = "Coldtooth Mine, every tunnel and every seam, and every way to take it." } },
    _none = { { id = "tp_none", text = "That I do not know. Ask someone who has spent less of his life underground." } },
  },
}

-- Seasoned Irondeep Raider: a seasoned Frostwolf raider sent to seize Irondeep Mine.
P:NPC {
  key = "bg_seasoned_irondeep_raider", id = 13543, name = "Seasoned Irondeep Raider", gender = "male",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "service",
  communities = { "frostwolf" }, temper = { "gruff", "fierce" }, values = { "dutiful", "loyal" },

  impression = {
    first = "A hard-bitten orc with the dust of the mines on his armor.",
    third = "{name} spoke with a Seasoned Irondeep Raider of the Frostwolves.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You come back. Good; there is always more rock to take in Irondeep, and more dwarves to take it from." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Raid Irondeep with someone else, because I will not have you at my back." },
    { id = "g_default", text = "Warrior. Irondeep will fly the clan's banner again before the moon turns." },
    { id = "g_back", when = { metBefore = true }, text = "You come back. Good; the dwarves have dug deeper since you left, and we will take what they dug." },
    { id = "g_enemy", when = { faction = "Alliance" }, text = "Alliance! The deep shafts are no place for you, and the troggs agree with me." },
    { id = "yg_0", when = { race = "Orc" }, text = "{g:Brother|Sister}. Take a torch, keep close, and do not wander toward the trogg warrens." },
    { id = "yg_1", when = { race = "Tauren" }, text = "Tauren. The shafts here were cut by dwarves, for dwarves. Keep your head down or leave your horns in the roof." },
  },

  start = "hello",
  nodes = {
    w2_umi = {
      lines = {
        { id = "w2_umi_l", text = "A dwarf woman, Umi Thorson, with a pick on her back and an axe in her hand. She dug the first shaft, they say, and she fights like the mine is her own child. I have faced her twice and I am still alive, so she is either merciful or slow." },
      },
      choices = {
        { text = "Which do you think?", next = "w2_umi2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w2_umi2 = {
      lines = {
        { id = "w2_umi2_l", text = "Neither. I think she was watching the troggs behind me, not me. That is the worst of Irondeep. You fight the dwarf in front of you, and you both forget the thing coming up from the deep until it is too late." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    y_long = {
      lines = {
        { id = "y_y_long", text = "Two winters. I learned Irondeep's tunnels in the dark, and every night I dream of them, and I hate them more each time." },
      },
      choices = {
        { text = "Let the dwarves retreat if they give up the mine.", next = "BACK", reply = "Yes. If they leave, they live. That is how a Frostwolf takes a mine.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Cut the dwarves down even as they surrender.", next = "BACK", reply = "No better than the troggs, and the troggs, at least, know no better.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "What keeps you going back down?", next = "y_teach" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_teach = {
      lines = {
        { id = "y_y_teach", text = "The clan. When Gul'dan exiled the Frostwolves to Alterac, these mountains fed us and hid us. Now the dwarves dig them for their own forges, and I go back down into Irondeep because somebody must." },
        { id = "y_y_teach_v0", when = { race = "Troll" }, text = "The clan, troll. You Darkspear were exiles too, and you know what a home is worth. These hills kept the Frostwolves alive, and I will not let the Stormpike hollow them out." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_ore = {
      lines = {
        { id = "y_y_ore", text = "Iron for axes and for the harness of the wolves. Drek'Thar's smiths in Frostwolf Village work the ore day and night. Without Irondeep, our blades go dull while the dwarves sharpen theirs." },
      },
      choices = {
        { text = "Do the Frostwolves mine, or only raid?", next = "y_ore2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    y_ore2 = {
      lines = {
        { id = "y_y_ore2", text = "We hunted before the exile, and the mountains made us dig. The dwarves laugh at how we tunnel. Then the troggs bring their shafts down on them, and ours stand." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    y_foe = {
      lines = {
        { id = "y_y_foe", text = "Troggs, crawling up from somewhere deeper than any of us have gone. They fight dwarf and orc alike. I have heard the dwarves fear them more than they fear us, and I believe it." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    y_worth = {
      lines = {
        { id = "y_y_worth", text = "The elders say a clan that loses its hills will soon lose its village. I have dragged many brothers out of Irondeep, and some of them were still breathing. Tell me your mind, warrior." },
      },
      choices = {
        { text = "Every stone of Alterac belongs to the Frostwolves. Hold it.", next = "BACK", reply = "Every stone, and every vein under it. We hold.", fx = { align = { order = 1 } } },
        { text = "Let the mine go. Brothers matter more than ore.", next = "BACK", reply = "Perhaps. Keep it from the Warmasters' ears, but I have thought it too.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Frostwolf raider, and a seasoned one. When Irondeep Mine flies the wrong banner, we go in and take it back." },
      },
      again = {
        { id = "h_again1", text = "Take a torch while you ask; we go down soon." },
        { id = "h_again2", text = "The dwarves are not going anywhere. Neither am I, for now." },
      },
      choices = {
        { text = "How do you take Irondeep Mine?", next = "b1" },
        { text = "How much do the mines decide?", next = "b2" },
        { text = "How long have you fought in the mines?", next = "y_long" },
        { text = "Why does the clan need this ore?", next = "y_ore" },
        { text = "What lives in the deep shafts?", next = "y_foe" },
        { text = "Is the mine worth the blood?", next = "y_worth" },
        { text = "Lok'tar. I have fought in tunnels before.", next = "BACK", when = { race = "Orc" }, reply = "Tunnels teach one thing: strike first, talk later. Stay on my left." },
        { text = "Who leads the Stormpike in Irondeep?", next = "w2_umi" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "Fast and loud. We kill the guards, cut down whoever leads them, and raise the clan's banner before the dwarves can answer." } },
      choices = {
        { text = "What about the creatures inside?", next = "b1_1" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Kobolds, troggs, it does not matter. Anything that stands in the tunnels falls." } },
      choices = {
        { text = "Kill everyone in the tunnels.", next = "BACK", reply = "Yes. Irondeep has buried many, and will bury more.", fx = { align = { light = -1 } } },
        { text = "Take the mine, but let the miners run.", next = "BACK", reply = "Peons are peons. Let them run back to their forges.", fx = { align = { light = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Ore makes forges hot, and hot forges make war. Hold the mines, and your steel is better than theirs." } },
      choices = {
        { text = "Who holds them now?", next = "b2_1" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "It changes every hour. Come back after the next raid and I will tell you." } },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    frostwolf = { { id = "tp_yfrostwolf", text = "Gul'dan sent the clan into exile here, and the valley made us strong. It is our home, whatever the dwarves claim." } },
    irondeep = { { id = "tp_yirondeep", text = "Irondeep Mine. Cold, dark, and full of things that bite. But the ore is good." } },
    knows = { { id = "tp_knows", text = "Irondeep Mine, its tunnels, and how to take it." } },
    _none = { { id = "tp_none", text = "I do not know. My head is full of tunnels, and there is no room for anything else." } },
  },
}

-- Veteran Irondeep Raider: a veteran Frostwolf raider sent to seize Irondeep Mine.
P:NPC {
  key = "bg_veteran_irondeep_raider", id = 13544, name = "Veteran Irondeep Raider", gender = "male",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "service",
  communities = { "frostwolf" }, temper = { "gruff", "fierce" }, values = { "dutiful", "loyal" },

  impression = {
    first = "A hard-bitten orc with the dust of the mines on his armor.",
    third = "{name} spoke with a Veteran Irondeep Raider of the Frostwolves.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return to Irondeep! Good; the troggs are thick in the lower shafts, and I want your axe beside mine." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. I have raided Irondeep many times, and I will raid it again without you." },
    { id = "g_default", text = "Warrior. Five winters, and Irondeep will be ours again. It always is, for a while." },
    { id = "g_back", when = { metBefore = true }, text = "You come back. Good. There is always more rock to take, and fewer brothers to take it with." },
    { id = "g_enemy", when = { faction = "Alliance" }, text = "Alliance! I have buried my brothers in Irondeep. I will not let you walk on their graves." },
    { id = "yg_0", when = { race = "Orc" }, text = "{g:Brother|Sister}. Take a torch. Keep close. I have lost too many who wandered." },
    { id = "yg_1", when = { race = "Tauren" }, text = "Tauren. Keep your horns low; the dwarves dug these shafts small, and the rock takes what it can." },
  },

  start = "hello",
  nodes = {
    w2_troggs = {
      lines = {
        { id = "w2_troggs_l", text = "My shield-brother, Grosh, in my second winter. A trogg came up through the floor of the lower shaft, where there was no tunnel the day before, and dragged him down. We dug for him for an hour and found only his axe." },
      },
      choices = {
        { text = "Do you still have it?", next = "w2_troggs2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w2_troggs2 = {
      lines = {
        { id = "w2_troggs2_l", text = "I carry it on my back, beside my own. When the clan holds Irondeep for good, I will go down to the lowest shaft and leave it there, so he has it wherever the troggs took him. Then I will come up and not go down again." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    y_long = {
      lines = {
        { id = "y_y_long", text = "Five winters. More of my brothers lie in that mine than ore has come out of it, and I have stopped counting either." },
      },
      choices = {
        { text = "The ore we take feeds the clan, not our own purses.", next = "BACK", reply = "Yes. I have never kept a single nugget, and I never will.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Pocket a few nuggets; the clan has plenty.", next = "BACK", reply = "The clan has plenty because nobody pockets them. Keep your hands out of the carts.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "What keeps you going back down?", next = "y_teach" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_teach = {
      lines = {
        { id = "y_y_teach", text = "The clan. Gul'dan exiled us to Alterac, and these mountains saved us. The dwarves want to dig them out from under us. Five winters I have gone back down, because the clan cannot spare anyone who knows the way." },
        { id = "y_y_teach_v0", when = { race = "Troll" }, text = "The clan, troll. You know exile. These hills kept us alive when the Horde forgot us, and I will not let the dwarves hollow them while I can swing an axe." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    y_ore = {
      lines = {
        { id = "y_y_ore", text = "Iron, for axes and wolf harness. The smiths in Frostwolf Village never stop working it. Without Irondeep, our blades go dull, and I have seen what dull blades cost us." },
      },
      choices = {
        { text = "Do the Frostwolves mine, or only raid?", next = "y_ore2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    y_ore2 = {
      lines = {
        { id = "y_y_ore2", text = "The exile made us diggers. We hunted the plains before. The dwarves laugh at our tunnels, and in five winters I have never seen one of ours fall in." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    y_foe = {
      lines = {
        { id = "y_y_foe", text = "Troggs, from somewhere deeper than any of us have dug. They take dwarf and orc alike. The dwarves fear them more than us, I am told, and after five winters, so do I." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_worth = {
      lines = {
        { id = "y_y_worth", text = "The elders say a clan that cannot hold its hills cannot hold its village. I have carried many brothers out of Irondeep. Some I carried out twice. Tell me what you think." },
      },
      choices = {
        { text = "Every stone of Alterac belongs to the Frostwolves. Hold it.", next = "BACK", reply = "Yes. The clan's answer. It weighs more on me each winter, but it is mine.", fx = { align = { order = 1 } } },
        { text = "Let the mine go. Brothers matter more than ore.", next = "BACK", reply = "Perhaps. I would not have listened, once. I listen now.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Frostwolf raider, and a veteran one. When Irondeep Mine flies the wrong banner, we go in and take it back." },
      },
      again = {
        { id = "h_again1", text = "The next raid goes without me, so I have time. Speak." },
        { id = "h_again2", text = "One more thing before we hit the deep?" },
      },
      choices = {
        { text = "How do you take Irondeep Mine?", next = "b1" },
        { text = "Why do the mines matter?", next = "b2" },
        { text = "How long have you fought in the mines?", next = "y_long" },
        { text = "What does the clan need the ore for?", next = "y_ore" },
        { text = "What lives in the deep shafts?", next = "y_foe" },
        { text = "Is the mine worth the blood?", next = "y_worth" },
        { text = "Lok'tar. I have fought in tunnels before.", next = "BACK", when = { race = "Orc" }, reply = "Then strike first, and stay at my left; my right eye is not what it was." },
        { text = "What have the troggs taken from you?", next = "w2_troggs" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "Fast and hard. Kill the guards, kill whoever leads them, and raise the banner before Umi Thorson can rally her miners." } },
      choices = {
        { text = "What about the creatures inside?", next = "b1_1" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Troggs, dwarves, whatever is in the tunnel. If it stands, it falls. I have stopped asking what it was." } },
      choices = {
        { text = "Kill everyone in the tunnels.", next = "BACK", reply = "Yes. Irondeep hides everything.", fx = { align = { light = -1 } } },
        { text = "Take the mine, but let the miners run.", next = "BACK", reply = "Let them run. I have killed enough peons for one life.", fx = { align = { light = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Ore feeds the forges, and the forges feed the war. Five winters, and that has never changed." } },
      choices = {
        { text = "Who holds them now?", next = "b2_1" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "It changes by the hour. Ask me after the next raid, if the mine leaves me alive to answer." } },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    frostwolf = { { id = "tp_yfrostwolf", text = "The clan was exiled here by Gul'dan, and the valley made us strong. It is our home. The dwarves only dig in it." } },
    irondeep = { { id = "tp_yirondeep", text = "Irondeep. Cold and dark and full of biting things. The ore is good. It is not worth what it costs." } },
    knows = { { id = "tp_knows", text = "Irondeep's tunnels, every one of them, and the brothers I have lost in each." } },
    _none = { { id = "tp_none", text = "I could not say. Five winters underground leaves little room for other things." } },
  },
}

-- Champion Irondeep Raider: a champion Frostwolf raider sent to seize Irondeep Mine.
P:NPC {
  key = "bg_champion_irondeep_raider", id = 13545, name = "Champion Irondeep Raider", gender = "male",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "service",
  communities = { "frostwolf" }, temper = { "gruff", "fierce" }, values = { "dutiful", "loyal" },

  impression = {
    first = "A hard-bitten orc with the dust of the mines on his armor.",
    third = "{name} spoke with a Champion Irondeep Raider of the Frostwolves.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You come back! The clan sings of Irondeep, and I would have you in the next song beside me." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. The clan sings no songs of you, and I will not raid beside someone who has earned none." },
    { id = "g_default", text = "Warrior. Irondeep will be ours again, and I will be first through the tunnels." },
    { id = "g_back", when = { metBefore = true }, text = "You come back. Good. There is rock to take, and I lead the taking." },
    { id = "g_enemy", when = { faction = "Alliance" }, text = "Alliance! The mine is ours by blood. You will not walk out of it." },
    { id = "yg_0", when = { race = "Orc" }, text = "{g:Brother|Sister}. Take a torch and follow me. I know where the troggs sleep." },
    { id = "yg_1", when = { race = "Tauren" }, text = "Tauren. Duck your horns, and follow where I lead; I know where the roof is high." },
  },

  start = "hello",
  nodes = {
    w2_song = {
      lines = {
        { id = "w2_song_l", text = "They say the mine was taken seven times in one day, and the seventh time by a raider who came up through the troggs' own tunnel. The song does not name him. Everyone in the village knows it was me, and I am glad it does not." },
      },
      choices = {
        { text = "Glad? Most would want their name sung.", next = "w2_song2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    w2_song2 = {
      lines = {
        { id = "w2_song2_l", text = "Twenty went in with me and four came out, and none of the others are in the song either. A song with one name in it forgets the rest, and I would rather it forgot me too and remembered that Irondeep was taken." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    y_long = {
      lines = {
        { id = "y_y_long", text = "Since the first raid on Irondeep. Drek'Thar named me champion after I went into the troggs' tunnels and came out behind the Stormpike, and the clan has sung of it since, though I wish they would not." },
      },
      choices = {
        { text = "Songs should be sung only of deeds truly done.", next = "BACK", reply = "Yes. A false song shames the singer and the one it is sung for.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Boast of more kills than you made; nobody counts.", next = "BACK", reply = "The ancestors count, and they are not impressed by liars.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "What keeps you going back down?", next = "y_teach" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    y_teach = {
      lines = {
        { id = "y_y_teach", text = "The clan. Gul'dan exiled the Frostwolves to Alterac, and these mountains kept us alive. The dwarves dig them for their forges. A champion goes back down, because the others follow." },
        { id = "y_y_teach_v0", when = { race = "Troll" }, text = "The clan, troll. You Darkspear know what exile is. These hills sheltered us when nothing else would, and a champion of the Frostwolves will not let the Stormpike hollow them." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_ore = {
      lines = {
        { id = "y_y_ore", text = "Iron, for the clan's axes and the harness of the wolves. Drek'Thar's smiths work it day and night. Without Irondeep, our blades go dull, and a champion does not fight with a dull blade." },
      },
      choices = {
        { text = "Do the Frostwolves mine, or only raid?", next = "y_ore2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    y_ore2 = {
      lines = {
        { id = "y_y_ore2", text = "We were hunters before the exile. The mountains taught us to dig. The dwarves laugh at our tunnels, and then they use them to escape when I come for them." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_foe = {
      lines = {
        { id = "y_y_foe", text = "Troggs, from deeper than anyone has gone, except perhaps me. They fight everyone. I have walked their tunnels and come back. I do not recommend it." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    y_worth = {
      lines = {
        { id = "y_y_worth", text = "The elders say a clan that cannot hold its hills cannot hold its village. I have led many brothers into Irondeep, and carried many out. What do you say, warrior?" },
      },
      choices = {
        { text = "Every stone of Alterac belongs to the Frostwolves. Hold it.", next = "BACK", reply = "Yes. That is what the clan says, and a champion says it loudest.", fx = { align = { order = 1 } } },
        { text = "Let the mine go. Brothers matter more than ore.", next = "BACK", reply = "Perhaps. A champion must hear such words. He cannot always heed them.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Frostwolf raider, and a champion one. When Irondeep Mine flies the wrong banner, we go in and take it back." },
      },
      again = {
        { id = "h_again1", text = "Say what you need, and then follow me down." },
        { id = "h_again2", text = "My axe is resting. Use the time well." },
      },
      choices = {
        { text = "How do you take Irondeep Mine?", next = "b1" },
        { text = "What hangs on holding the mines?", next = "b2" },
        { text = "How long have you fought in the mines?", next = "y_long" },
        { text = "Why does the clan need this ore?", next = "y_ore" },
        { text = "What lives in the deep shafts?", next = "y_foe" },
        { text = "Is the mine worth the blood?", next = "y_worth" },
        { text = "Lok'tar. I have fought in tunnels before.", next = "BACK", when = { race = "Orc" }, reply = "Then you know: strike first. Stay at my left, and do as I do." },
        { text = "What do the clan's songs say of Irondeep?", next = "w2_song" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "Fast and loud, with me at the front. We kill the guards, cut down their leader, and raise the clan's banner before the dwarves can answer." } },
      choices = {
        { text = "What about the creatures inside?", next = "b1_1" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "Kobolds, troggs, dwarves. If it stands in the tunnel, it falls before my axe." } },
      choices = {
        { text = "Kill everyone in the tunnels.", next = "BACK", reply = "Yes. The rock will take them, and nobody will look.", fx = { align = { light = -1 } } },
        { text = "Take the mine, but let the miners run.", next = "BACK", reply = "Let them run. A champion has better quarry.", fx = { align = { light = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Ore feeds the forges, and the forges feed the war. Hold the mines, and the clan's steel is better." } },
      choices = {
        { text = "Who holds them now?", next = "b2_1" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "It changes by the hour. Ask me after the next raid; I will likely be the one who changed it." } },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    frostwolf = { { id = "tp_yfrostwolf", text = "Gul'dan sent us into exile here, and here we grew strong. Alterac is ours, and the champions of the clan keep it." } },
    irondeep = { { id = "tp_yirondeep", text = "Irondeep. Cold and dark and full of biting things. The ore is the best in the valley, and I know every seam." } },
    knows = { { id = "tp_knows", text = "Irondeep, every tunnel, every trogg warren, and every way to take it back." } },
    _none = { { id = "tp_none", text = "That I do not know. Ask someone who has spent less of his life in the dark." } },
  },
}

-- Seasoned Irondeep Surveyor: a seasoned Stormpike surveyor who scouts Irondeep Mine for the Guard's forges.
P:NPC {
  key = "bg_seasoned_irondeep_surveyor", id = 13555, name = "Seasoned Irondeep Surveyor", gender = "male",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "service",
  communities = { "stormpike" }, temper = { "gruff", "fierce" }, values = { "dutiful", "loyal" },

  impression = {
    first = "A hard-bitten dwarf with the dust of the mines on his armor.",
    third = "{name} spoke with a Seasoned Irondeep Surveyor of the Stormpike Guard.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Good tae see ye still standin'! Come an' stand wi' us a while; there's always more rock tae take." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ach, it's yerself, is it? Say what ye came tae say, an' leave us tae our surveyin'." },
    { id = "g_default", text = "Soldier. Irondeep'll fly the Stormpike colours again before the week's out, mark my words." },
    { id = "g_back", when = { metBefore = true }, text = "Back, are ye? Good. Irondeep's always got more rock in her, an' I've found the next seam." },
    { id = "g_enemy", when = { faction = "Horde" }, text = "Horde! The deep's nae place for ye, an' the troggs will tell ye so if I dinnae." },
    { id = "yg_0", when = { race = "Dwarf" }, text = "A dwarf! Grab a pick or an axe an' watch the walls; Irondeep shifts when she's angry." },
    { id = "yg_1", when = { race = "Gnome" }, text = "A gnome! Grand, I've a shaft too narrow for any dwarf, an' I'd love tae know what's at the bottom." },
  },

  start = "hello",
  nodes = {
    w2_deep = {
      lines = {
        { id = "w2_deep_l", text = "Old Titan-stone, smooth as glass, wi' marks on it that nae dwarf carved. I showed it tae a scholar from the Explorers' League once, an' he went white an' asked tae see the shaft. Umi Thorson wouldnae let him past the troggs." },
      },
      choices = {
        { text = "What did the scholar think it was?", next = "w2_deep2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    w2_deep2 = {
      lines = {
        { id = "w2_deep2_l", text = "He wouldnae say, which is how I knew it was important. He wrote a letter tae Ironforge that same night. I've no' heard a word since, but I mark that shaft on my maps wi' a wee star, an' I dinnae send miners down it." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_long = {
      lines = {
        { id = "y_y_long", text = "Two winters in these tunnels, an' a scar for each, though one's from a trogg an' the other's from a fallin' beam, an' I'll no' tell ye which hurt more." },
      },
      choices = {
        { text = "A survey should mark every weak beam, honest and true.", next = "BACK", reply = "Ye've the right of it. I mark them all, for a dwarf who lies about a beam buries his kin.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Skip the weak beams; the miners will figure it out.", next = "BACK", reply = "They'll figure it out when the roof comes down on them. Get away wi' ye.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Who taught you to fight in the tunnels?", next = "y_teach" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    y_teach = {
      lines = {
        { id = "y_y_teach", text = "Old Ironforge miners who'd fought Dark Irons deep under the mountain, long before any orc saw Alterac. They said the dwarf who knows the roof wins the tunnel, an' I read roofs for a livin' now." },
        { id = "y_y_teach_v0", when = { faction = "Alliance" }, text = "Ironforge miners who fought the Dark Irons. They taught me the roof's a weapon an' an enemy both. A surveyor learns which before anybody else does." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_ore = {
      lines = {
        { id = "y_y_ore", text = "Iron, mostly, an' a seam o' something brighter that the smiths in Dun Baldar fight over. Whoever holds Irondeep keeps their forges hot, an' an army wi' cold forges is an army wi' blunt axes." },
      },
      choices = {
        { text = "So you survey for the forges, not for glory?", next = "y_ore2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_ore2 = {
      lines = {
        { id = "y_y_ore2", text = "Glory's for the heralds. I'm here because Vanndar needs steel, an' the Stormpike need these hills, an' because nae one else in the Guard can read Irondeep's rock like I can." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_foe = {
      lines = {
        { id = "y_y_foe", text = "Troggs, big an' stupid an' strong as a ram. They crawl up from the deep wi' their chieftain, an' they hate dwarves wi' a hatred that's older than my grandsire. I've often wondered where that hatred came from." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    y_worth = {
      lines = {
        { id = "y_y_worth", text = "Some nights I wonder. Then I think o' the wolves sellin' Irondeep's ore tae their own smiths, an' I stop. What do ye say, soldier? Hold it whatever it costs?" },
      },
      choices = {
        { text = "Hold it. Ground given up is never won back.", next = "BACK", reply = "Aye! A Stormpike answer. Ye'll do fine in the deep.", fx = { align = { order = 1 } } },
        { text = "No mine is worth a whole company of lives.", next = "BACK", reply = "Hmph. Say that tae the Commander, no' me. Mind, I'll no' say ye're wrong.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Stormpike surveyor, and a seasoned one. I read the rock of Irondeep Mine and tell the Guard where the ore runs and where the enemy waits." },
      },
      again = {
        { id = "h_again1", text = "I've a seam tae mark before the troggs move it, so ask quick." },
        { id = "h_again2", text = "Aye, there's always more rock, an' always time for a question." },
      },
      choices = {
        { text = "What does a surveyor do?", next = "b1" },
        { text = "Why do the mines matter?", next = "b2" },
        { text = "How long have you fought for this mine?", next = "y_long" },
        { text = "What's actually in the mine worth dying for?", next = "y_ore" },
        { text = "What are the troggs like down there?", next = "y_foe" },
        { text = "Is a mine worth this much blood?", next = "y_worth" },
        { text = "I know a thing or two about stone.", next = "BACK", when = { race = "Dwarf" }, reply = "Then ye'll know Irondeep rock when ye smell it. It's rich an' cold, an' it hates us all equally." },
        { text = "What have you found in the deepest shafts?", next = "w2_deep" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "I walk the tunnels of Irondeep Mine, mark the seams, and send the miners where the ore is richest. A mine without a surveyor is just a hole." } },
      choices = {
        { text = "Is it dangerous?", next = "b1_1" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "The tunnels are dark, and the orcs and the deep things both wait in them. I carry an axe as well as a pick." } },
      choices = {
        { text = "Kill everyone in the tunnels.", next = "BACK", reply = "Aye, the rock will cover them. Irondeep keeps her dead.", fx = { align = { light = -1 } } },
        { text = "Take the mine, but let the miners run.", next = "BACK", reply = "Fair. Miners are miners. I've watched orc peons work the same seams as ours, an' bleed the same when the roof comes down.", fx = { align = { light = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Ore feeds the forges, an' forges feed the war. I find the ore, so I suppose I feed the war too." } },
      choices = {
        { text = "Who holds them now?", next = "b2_1" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "Changes by the hour. Ask me after the next raid, an' I'll mark it on the map." } },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },

  topics = {
    stormpike = { { id = "tp_ystormpike", text = "The Stormpike came up from Ironforge tae claim Alterac for the clan, an' we're no' leavin' till it's done." } },
    irondeep = { { id = "tp_yirondeep", text = "Irondeep Mine is cold an' deep an' never quiet. Somethin's always diggin' somewhere." } },
    knows = { { id = "tp_knows", text = "Irondeep's tunnels, her seams an' her troggs, an' every way tae take her back." } },
    _none = { { id = "tp_none", text = "Nae idea. Ask a dwarf who spends more time in daylight than I do." } },
  },
}

-- Veteran Irondeep Surveyor: a veteran Stormpike surveyor who scouts Irondeep Mine for the Guard's forges.
P:NPC {
  key = "bg_veteran_irondeep_surveyor", id = 13556, name = "Veteran Irondeep Surveyor", gender = "male",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "service",
  communities = { "stormpike" }, temper = { "gruff", "fierce" }, values = { "dutiful", "loyal" },

  impression = {
    first = "A hard-bitten dwarf with the dust of the mines on his armor.",
    third = "{name} spoke with a Veteran Irondeep Surveyor of the Stormpike Guard.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, it's yerself. Come an' look at the new shaft wi' me; it's the finest seam in Alterac." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Stay clear o' the camp unless ye've orders tae be here, an' I doubt ye have." },
    { id = "g_default", text = "Soldier. Five winters, an' Irondeep's been ours an' theirs more times than I can count. It'll be ours again." },
    { id = "g_back", when = { metBefore = true }, text = "Grand, a friendly face. Good. There's always more rock, an' fewer friends tae dig it wi'." },
    { id = "g_enemy", when = { faction = "Horde" }, text = "Horde! Ye'll no' take Irondeep while I can read her walls." },
    { id = "yg_0", when = { race = "Dwarf" }, text = "A dwarf! Take a pick or an axe, an' mind yer back. I've lost too many who didnae." },
    { id = "yg_1", when = { race = "Gnome" }, text = "A gnome! Good, I've narrow shafts that need a small lantern, an' I'll keep ye safe as I can." },
  },

  start = "hello",
  nodes = {
    w2_shaft = {
      lines = {
        { id = "w2_shaft_l", text = "Cut it myself, last spring, followin' a vein o' iron so pure it rings when ye strike it. It goes down an' east, toward the Frostwolf side o' the mountain. If it goes far enough, we could come up under their village." },
      },
      choices = {
        { text = "Does the General know?", next = "w2_shaft2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w2_shaft2 = {
      lines = {
        { id = "w2_shaft2_l", text = "He knows, an' he's told me tae keep diggin' an' tae keep my mouth shut. I've told you because ye'll no' be believed if ye repeat it, an' because after five winters a dwarf needs tae tell somebody somethin' good." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_long = {
      lines = {
        { id = "y_y_long", text = "Five winters. The mine's changed hands so often I've stopped countin', but I've counted every friend it took, an' I'll never stop that." },
      },
      choices = {
        { text = "Irondeep's ore should go to the Guard's forges, every nugget.", next = "BACK", reply = "Aye, an' it does, under my count. The Guard's armour comes out o' this hole.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Sell a cart of ore to the goblins on the side.", next = "BACK", reply = "Tae the goblins, who'd sell it tae the Horde by supper? Ye've some nerve.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Who taught you to fight in the tunnels?", next = "y_teach" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    y_teach = {
      lines = {
        { id = "y_y_teach", text = "Old Ironforge miners who'd fought the Dark Irons under the mountain. They said a tunnel fight's won by the one who knows the roof. I've known it five winters, an' I still lost friends tae it." },
        { id = "y_y_teach_v0", when = { faction = "Alliance" }, text = "Ironforge miners who'd fought the Dark Irons. They said the roof's a weapon an' an enemy both. I've seen it be both in the same breath, an' buried the proof." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    y_ore = {
      lines = {
        { id = "y_y_ore", text = "Iron, an' a seam o' somethin' bright the Dun Baldar smiths quarrel over. I found that seam myself, four winters ago, an' it's cost more lives than it's worth." },
      },
      choices = {
        { text = "So you survey for the forges, not for glory?", next = "y_ore2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_ore2 = {
      lines = {
        { id = "y_y_ore2", text = "Glory's for the young ones an' the heralds. I'm here because Vanndar needs steel, an' because after five winters I'm the only surveyor left who knows every shaft." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    y_foe = {
      lines = {
        { id = "y_y_foe", text = "Troggs, big an' dull an' strong as rams, crawlin' up from the deep. I've mapped their tunnels as well as ours, an' theirs go further down than I like tae think about." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    y_worth = {
      lines = {
        { id = "y_y_worth", text = "I wonder every night now. Then I think o' the wolves takin' the ore, an' I stop. What do ye think, soldier? Is it worth any cost?" },
      },
      choices = {
        { text = "Hold it. Ground given up is never won back.", next = "BACK", reply = "Aye. I'd have said that once, wi' more fire.", fx = { align = { order = 1 } } },
        { text = "No mine is worth a whole company of lives.", next = "BACK", reply = "Ye might be right. Five winters have taught me tae listen.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Stormpike surveyor, and a veteran one. I read the rock of Irondeep Mine and tell the Guard where the ore runs and where the enemy waits." },
      },
      again = {
        { id = "h_again1", text = "I've time, an' few folk ask me anythin' but where the ore is." },
        { id = "h_again2", text = "I can sound a seam an' listen at the same time." },
      },
      choices = {
        { text = "What does a surveyor do?", next = "b1" },
        { text = "Is the mine really worth so much to the Guard?", next = "b2" },
        { text = "How long have you fought for this mine?", next = "y_long" },
        { text = "What's actually in the mine worth dying for?", next = "y_ore" },
        { text = "What are the troggs like down there?", next = "y_foe" },
        { text = "Is a mine worth this much blood?", next = "y_worth" },
        { text = "I know a thing or two about stone.", next = "BACK", when = { race = "Dwarf" }, reply = "Then ye'll know Irondeep's rock, kinsman. Rich an' cold, an' it's never once forgiven us for diggin'." },
        { text = "Tell me about the new shaft.", next = "w2_shaft" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "I walk Irondeep's tunnels, mark the seams an' send the miners where the ore's richest. Five winters o' it, an' I know this mine like my own beard." } },
      choices = {
        { text = "Is it dangerous?", next = "b1_1" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "The tunnels are dark, an' orcs an' troggs both wait in them. I carry an axe as well as my pick, an' I've used the axe more." } },
      choices = {
        { text = "Kill everyone in the tunnels.", next = "BACK", reply = "Aye. Irondeep buries everyone, given time.", fx = { align = { light = -1 } } },
        { text = "Take the mine, but let the miners run.", next = "BACK", reply = "Fair. I've seen orc miners die as hard as ours.", fx = { align = { light = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Ore feeds the forges, forges feed the war. It's the same sum every winter, an' it never comes out even." } },
      choices = {
        { text = "Who holds them now?", next = "b2_1" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "Changes by the hour. Ask me after the next raid, if I'm still here." } },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    stormpike = { { id = "tp_ystormpike", text = "The Stormpike came up from Ironforge tae claim Alterac. I came wi' them, an' I'll go home when it's done, or when they carry me." } },
    irondeep = { { id = "tp_yirondeep", text = "Irondeep's cold an' deep an' never quiet. Somethin's always diggin', an' it's no' always us." } },
    knows = { { id = "tp_knows", text = "Irondeep's tunnels, every seam an' every grave in her." } },
    _none = { { id = "tp_none", text = "I couldnae tell ye. Five winters underground's left nae room for anythin' else." } },
  },
}

-- Champion Irondeep Surveyor: a champion Stormpike surveyor who scouts Irondeep Mine for the Guard's forges.
P:NPC {
  key = "bg_champion_irondeep_surveyor", id = 13557, name = "Champion Irondeep Surveyor", gender = "male",
  bible = "bibles/alterac_valley.md", role = "soldier", tier = "service",
  communities = { "stormpike" }, temper = { "gruff", "fierce" }, values = { "dutiful", "loyal" },

  impression = {
    first = "A hard-bitten dwarf with the dust of the mines on his armor.",
    third = "{name} spoke with a Champion Irondeep Surveyor of the Stormpike Guard.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Well met again! We could use a few more o' your sort in the deep, an' I'm glad tae see ye." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. I'd no' trust ye tae hold a lantern in the deep, an' I'll no' pretend otherwise." },
    { id = "g_default", text = "Soldier! Irondeep'll be ours again by nightfall, an' I'll lead the way in." },
    { id = "g_back", when = { metBefore = true }, text = "Ready for another go? Good. There's always rock tae take, an' I've a raid tae lead." },
    { id = "g_enemy", when = { faction = "Horde" }, text = "Horde! I held this mine's mouth alone once, an' I'll do it again against you." },
    { id = "yg_0", when = { race = "Dwarf" }, text = "Kinsman! Grab a pick or an axe an' follow me. I know every tunnel in Irondeep." },
    { id = "yg_1", when = { race = "Gnome" }, text = "A gnome! Grand. I need a clever wee head for the narrow shafts, an' ye'll be safe wi' me." },
  },

  start = "hello",
  nodes = {
    w2_night = {
      lines = {
        { id = "w2_night_l", text = "The rest o' the company was down below, cut off by a trogg rush, an' the Frostwolves came up the road at dusk. I stood in the mouth wi' a lantern an' my axe an' shouted orders tae nobody, so they'd think we were many." },
      },
      choices = {
        { text = "And they believed it?", next = "w2_night2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    w2_night2 = {
      lines = {
        { id = "w2_night2_l", text = "Long enough. They charged twice an' fell back twice, an' at dawn my lads came up out o' the dark covered in trogg blood. Vanndar pinned the badge on me that week. I've never told him the shoutin' was the cleverest part." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    y_long = {
      lines = {
        { id = "y_y_long", text = "Since the first shaft was cut, near enough. Vanndar pinned a champion's badge on me after I held the mouth alone through a whole night, shoutin' tae an army that wasnae there." },
      },
      choices = {
        { text = "Claim the mine back in a fair fight, and keep it.", next = "BACK", reply = "Fair's the way, an' what's won fair stays won.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Bribe the troggs to turn on the Frostwolves for us.", next = "BACK", reply = "Bribe a trogg? Ye'd be bargainin' wi' somethin' that eats its own. No' a chance.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Who taught you to fight in the tunnels?", next = "y_teach" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    y_teach = {
      lines = {
        { id = "y_y_teach", text = "Old Ironforge miners who'd fought the Dark Irons under the mountain before any orc came tae Alterac. They said the dwarf who knows the roof wins the tunnel. I've won a good many." },
        { id = "y_y_teach_v0", when = { faction = "Alliance" }, text = "Ironforge miners who fought the Dark Irons. The roof's yer best weapon an' worst enemy, they said, an' a champion never forgets which." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    y_ore = {
      lines = {
        { id = "y_y_ore", text = "Iron, an' a seam o' somethin' bright that the Dun Baldar smiths fight over. Whoever holds Irondeep keeps the forges hot, an' I mean it tae be us." },
      },
      choices = {
        { text = "So you survey for the forges, not for glory?", next = "y_ore2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_ore2 = {
      lines = {
        { id = "y_y_ore2", text = "Glory? They gave me a badge, but that's no' why I'm here. Vanndar needs steel, the Stormpike need these hills, an' I know Irondeep better than any dwarf alive." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_foe = {
      lines = {
        { id = "y_y_foe", text = "Troggs, big an' stupid an' strong as rams. They crawl up from the deep an' fight everyone. I've mapped their warrens an' killed their chieftains, an' still they come." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    y_worth = {
      lines = {
        { id = "y_y_worth", text = "I've wondered before every raid. Then I think o' the wolves smeltin' Irondeep's ore, an' I stop. What do ye say, soldier? Hold it at any cost?" },
      },
      choices = {
        { text = "Hold it. Ground given up is never won back.", next = "BACK", reply = "Aye! That's the Stormpike answer, an' a champion's.", fx = { align = { order = 1 } } },
        { text = "No mine is worth a whole company of lives.", next = "BACK", reply = "Hmph. A champion has tae hear that, even if he cannae act on it.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Stormpike surveyor, and a champion one. I read the rock of Irondeep Mine and tell the Guard where the ore runs and where the enemy waits." },
      },
      again = {
        { id = "h_again1", text = "Grab a lantern an' follow me down once ye've asked." },
        { id = "h_again2", text = "Mind the shoring, an' tell me what's on yer mind." },
      },
      choices = {
        { text = "What does a surveyor do?", next = "b1" },
        { text = "How much rides on the mines?", next = "b2" },
        { text = "How long have you fought for this mine?", next = "y_long" },
        { text = "What's actually in the mine worth dying for?", next = "y_ore" },
        { text = "What are the troggs like down there?", next = "y_foe" },
        { text = "Is a mine worth this much blood?", next = "y_worth" },
        { text = "I know a thing or two about stone.", next = "BACK", when = { race = "Dwarf" }, reply = "Then ye'll know Irondeep's rock, kinsman. Rich an' cold, an' it hates us all alike, champions included." },
        { text = "How did you hold the mine mouth alone?", next = "w2_night" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "I walk Irondeep's tunnels, read her rock an' send the miners tae the richest seams. I've done it since the first shaft, an' I've never once been wrong about a vein." } },
      choices = {
        { text = "Is it dangerous?", next = "b1_1" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "The tunnels are dark, an' orcs an' troggs wait in them both. A champion carries an axe as well as a pick, an' knows when tae use each." } },
      choices = {
        { text = "Kill everyone in the tunnels.", next = "BACK", reply = "Aye, the rock will hide them, an' nobody'll come lookin'.", fx = { align = { light = -1 } } },
        { text = "Take the mine, but let the miners run.", next = "BACK", reply = "Fair. Let the miners run; a champion's got better quarry.", fx = { align = { light = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Ore feeds the forges an' forges feed the war. Hold the mines an' the Guard fights wi' better steel. I've seen tae that for years." } },
      choices = {
        { text = "Who holds them now?", next = "b2_1" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "Changes by the hour, an' my axe changes it as often as anybody's. Come back after the raid an' I'll tell ye." } },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },

  topics = {
    stormpike = { { id = "tp_ystormpike", text = "The Stormpike came up from Ironforge tae claim Alterac, an' I'll see it claimed before I set foot in Ironforge again." } },
    irondeep = { { id = "tp_yirondeep", text = "Irondeep's cold an' deep an' never quiet. I know every noise in her, an' I still dinnae like the half o' them." } },
    knows = { { id = "tp_knows", text = "Irondeep, every tunnel an' warren in her, an' every way tae take her back." } },
    _none = { { id = "tp_none", text = "Couldnae say. Ask a dwarf who's spent less o' his life in the dark." } },
  },
}

-- Horde Spirit Guide: spirit who returns fallen Horde warriors to the battle in Alterac Valley.
P:NPC {
  key = "bg_horde_spirit_guide", id = 13117, name = "Horde Spirit Guide",
  bible = "bibles/alterac_valley.md", role = "spirithealer", tier = "service",
  communities = { "frostwolf" }, temper = { "serene", "solemn" }, values = { "merciful", "patient" },

  impression = {
    first = "A pale shape of spirit-light that speaks with the patience of the ancestors.",
    third = "{name} was sent back to the battle by a Horde Spirit Guide.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Again you come to me, warrior, and the ancestors are glad to see you. Rest, and I will send you back." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You return to me. I will send you back, as the ancestors ask, but they do not speak warmly of you." },
    { id = "g_default", text = "You have fallen, warrior, but the ancestors are not finished with you. Rest, and I will send you back." },
    { id = "g_back", when = { metBefore = true }, text = "Again you come to me. The valley is hungry." },
    { id = "g_enemy", when = { faction = "Alliance" }, text = "You do not belong to my ancestors, wandering spirit. Go and find the guide who waits for you." },
    { id = "yg_0", when = { race = "Tauren" }, text = "Peace, child. You fell bravely, and the ancestors have not finished with you yet." },
    { id = "yg_1", when = { class = "SHAMAN" }, text = "You who walk with the ancestors should know me already. Be still, and you will rise." },
  },

  start = "hello",
  nodes = {
    q7_anger = {
      lines = { { id = "q7_anger_l", text = "They do. A warrior carries the last moment of his death back with him, and if that moment was rage, the rage rises too. The ancestors can wash away the wound, but not what the warrior was feeling when he took it." } },
      choices = {
        { text = "How do I come back without it?", next = "q7_anger2" },
        { text = "Then I'll die calmer. Something else.", next = "BACK" },
      },
    },
    q7_anger2 = {
      lines = { { id = "q7_anger2_l", text = "While you rest here, think of something that is not the battle: a fire, a hunt, a face you love. The warriors who do that rise steadier, and the ones who only think of the dwarf who killed them rise to kill him and nothing else." } },
      choices = {
        { text = "I'll try that while I wait.", next = "BACK", reply = "Good. The ancestors will be watching to see if you do." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_dead = {
      lines = { { id = "q7_dead_l", text = "They come, because they fight for the Horde, and the ancestors do not turn away an ally. But their spirits are cold when they reach me, colder than the snow, and they never want to linger." } },
      choices = {
        { text = "What do they say to you?", next = "q7_dead2" },
        { text = "Strange guests. Something else.", next = "BACK" },
      },
    },
    q7_dead2 = {
      lines = { { id = "q7_dead2_l", text = "Nothing. An orc asks if he fought well, and a tauren asks after the herd, but the Forsaken only wait, and when I send them back, they go without looking at me. I think they have had enough of standing between the worlds." } },
      choices = {
        { text = "We have. Send me back quickly.", next = "BACK", when = { race = "Scourge" }, reply = "I will, and the ancestors will not keep you a moment longer than they must." },
        { text = "Maybe they fear being kept.", next = "BACK", reply = "Perhaps. I would not keep anyone who did not wish to stay." },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    w2_anc = {
      lines = {
        { id = "w2_anc_l", text = "Always, though not in words. They are a warmth at my back when I send a warrior home, and a cold at my shoulder when I send one back too many times. The Frostwolf ancestors are very old, and very patient, and they remember the exile." },
        { id = "w2_anc_l1", when = { class = "SHAMAN" }, text = "You will know how they speak, shaman: a warmth at the back, a cold at the shoulder. The Frostwolf ancestors are old and patient, and they remember the exile. They watch you as closely as they watch me." },
      },
      choices = {
        { text = "What do they say about this war?", next = "w2_anc2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w2_anc2 = {
      lines = {
        { id = "w2_anc2_l", text = "The ancestors say the valley has been fought over before, long before orc or dwarf, and will be fought over again. They do not tell me who wins. I think they do not care, so long as the warriors are brave and the dead are honoured." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_who = {
      lines = {
        { id = "y_y_who", text = "Once I was a soldier, like you. I fell in another war, long before this one, and the ancestors asked me to stay a while between the worlds. I said yes, and I have not regretted it, though I have often grieved." },
      },
      choices = {
        { text = "Which war did you fall in?", next = "y_war" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    y_war = {
      lines = {
        { id = "y_y_war", text = "I have forgotten its name. I remember snow, and a voice that called me onward, and that I chose to turn back. The ancestors took the rest, and I do not ask for it again." },
        { id = "y_y_war_v0", when = { race = "Scourge" }, text = "I no longer remember. You, of all souls, know that the passage takes things from those who cross it. Be glad you kept your will, if nothing else." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    y_tired = {
      lines = {
        { id = "y_y_tired", text = "Spirits do not weary, but we grow heavy. Every warrior I return leaves a little of their grief with me. The ancestors carry the rest. It is a fair burden." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    y_enemy = {
      lines = {
        { id = "y_y_enemy", text = "I see the Alliance guide across the valley sometimes, through the snow. We do not speak. We tend the same grim harvest from opposite fields, and I think we understand each other better than the living ever will." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    y_mercy = {
      lines = {
        { id = "y_y_mercy", text = "I could let you rest. The war would go on, and you would not be in it. Some of the elders say that sending the fallen back only feeds the valley more blood. What do you believe, warrior?" },
      },
      choices = {
        { text = "Send me back. The fight is not finished.", next = "BACK", reply = "Then go, with the ancestors at your back. I will be here when you fall again.", fx = { align = { order = 1 } } },
        { text = "Perhaps the dead should be allowed to rest.", next = "BACK", reply = "A kind thought. But the ancestors decide, not I.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I guide the fallen of the Horde back to the field. The ancestors watch this valley, and they do not let the Frostwolves' warriors rest while the fight goes on." },
      },
      again = {
        { id = "h_again1", text = "The field is waiting, warrior, but the ancestors will allow a little more time." },
        { id = "h_again2", text = "The ancestors are listening still." },
      },
      choices = {
        { text = "Why do you send us back?", next = "b1" },
        { text = "What is it like, beyond?", next = "b2" },
        { text = "Who were you, before this?", next = "y_who" },
        { text = "Do you ever grow tired?", next = "y_tired" },
        { text = "Is there a guide for the other side?", next = "y_enemy" },
        { text = "Should the fallen be sent back at all?", next = "y_mercy" },
        { text = "Have you guided many back?", next = "BACK", when = { class = "SHAMAN" }, reply = "As many as the stones in the Frostwolf Graveyard. I remember each one, and the ancestors remember them all." },
        { text = "Do the ancestors speak to you?", next = "w2_anc" },
        { text = "Some warriors rise angrier every time they come back.", next = "q7_anger" },
        { text = "Do the Forsaken come to you as well?", next = "q7_dead" },
        { text = "That's all for now.", next = "END" },
      },
    },
    b1 = {
      lines = { { id = "b1_d", text = "Death is not the end, only a pause. The ancestors grant it, and the clan needs every warrior." } },
      choices = {
        { text = "Is there a cost?", next = "b1_1" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    b1_1 = {
      lines = { { id = "b11_d", text = "The spirit remembers every death. Do not grow careless." } },
      choices = {
        { text = "Send me back so I can kill again.", next = "BACK", reply = "Go, then. May your rage serve the clan.", fx = { align = { light = -1 } } },
        { text = "Send me back to protect the others.", next = "BACK", reply = "Go, then, with the ancestors' blessing.", fx = { align = { light = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    b2 = {
      lines = { { id = "b2_d", text = "Quiet, and cold, and full of those who have gone before. The ancestors wait there." } },
      choices = {
        { text = "Will I join them?", next = "b2_1" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    b2_1 = {
      lines = { { id = "b21_d", text = "In time. Not today." } },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    death = { { id = "tp_ydeath", text = "In this valley, death is a door that opens both ways. The ancestors hold it, and I only stand beside it." } },
    frostwolf = { { id = "tp_yfrostwolf", text = "The Frostwolves fight bravely. I have returned every one of them at least once." } },
    knows = { { id = "tp_knows", text = "Death, the ancestors, and the long road back." } },
    _none = { { id = "tp_none", text = "That is for the living to answer, and the ancestors do not meddle with it." } },
  },
}

-- Draka
P:NPC {
  key = "road_draka", id = TODO_NPC("Draka"), name = "Draka",
  role = "beast", tier = "service",
  nonverbal = true,
  impression = {
    first = "Frost clings to the wolf's whiskers.",
    third = "{name} paused beside Draka.",
  },
  greetings = {
    { id = "g_first", text = "*Draka watches the entrance to the hall.*" },
    { id = "g_back", when = { metBefore = true }, text = "*A familiar scent draws a second look.*" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "*Draka watches the entrance to the hall. Only the slow turn of an ear betrays any interest in you.*" },
        { id = "h_return", when = { metBefore = true }, text = "*Draka raises a muzzle dusted with snow as you return.*" },
      },
      again = { { id = "h_again", text = "*An ear twitches.*" }, { id = "h_more", text = "*The animal waits.*" } },
      choices = {
        { text = "I glance towards Drek'Thar.", next = "detail" },
        { text = "I listen for Duros.", next = "place" },
        { text = "I give the animal some room.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "*The wolf shifts half a pace to keep you in view, close enough to brush the old shaman's robes.*" } },
      choices = {
        { text = "I step back a little.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "*Two sets of claws click on stone as both wolves turn to the same distant sound.*" } },
      choices = {
        { text = "I take a closer look.", next = "BACK" },
        { text = "I give the animal some room.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "*Only the steady sound of breathing answers you.*" } } },
}

-- Duros
P:NPC {
  key = "road_duros", id = TODO_NPC("Duros"), name = "Duros",
  role = "beast", tier = "service",
  nonverbal = true,
  impression = {
    first = "The wolf sleeps with one eye half open.",
    third = "{name} paused beside Duros.",
  },
  greetings = {
    { id = "g_first", text = "*At the sound of boots on stone, Duros raises a heavy head and sniffs twice.*" },
    { id = "g_back", when = { metBefore = true }, text = "*A familiar scent draws a second look.*" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "*At the sound of boots on stone, Duros raises a heavy head and sniffs twice.*" },
        { id = "h_return", when = { metBefore = true }, text = "*Duros watches your approach from beneath heavy eyelids.*" },
      },
      again = { { id = "h_again", text = "*An ear twitches.*" }, { id = "h_more", text = "*The animal waits.*" } },
      choices = {
        { text = "I let the wolf catch my scent.", next = "detail" },
        { text = "I follow his gaze.", next = "place" },
        { text = "I give the animal some room.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "*The nose wrinkles at the smell of cold leather. Duros settles back down, chin between his paws.*" } },
      choices = {
        { text = "I take a closer look.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "*He can see the door and Drek'Thar from where he lies. There is little room to pass between them.*" } },
      choices = {
        { text = "I turn my attention elsewhere.", next = "BACK" },
        { text = "I give the animal some room.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "*Only the steady sound of breathing answers you.*" } } },
}

-- Captain Galvangar
P:NPC {
  key = "road_captain_galvangar", id = TODO_NPC("Captain Galvangar"), name = "Captain Galvangar",
  title = "Frostwolf Captain", role = "soldier", tier = "service",
  impression = {
    first = "His voice carries easily over the wind.",
    third = "{name} spoke with Captain Galvangar.",
  },
  greetings = {
    { id = "g_first", text = "If you can still feel your fingers, take a turn at the door." },
    { id = "g_back", when = { metBefore = true }, text = "You made it back. Speak, then." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "If you can still feel your fingers, take a turn at the door. Iceblood needs eyes on the approach." },
        { id = "h_return", when = { metBefore = true }, narr = "His voice carries easily over the wind.", text = "You made it back. Speak, then." },
      },
      again = { { id = "h_again", text = "My ears are open." }, { id = "h_more", text = "Say what you came to say." } },
      choices = {
        { text = "What comes first in an assault?", next = "detail" },
        { text = "What if they reach the garrison?", next = "place" },
        { text = "Strength and honor.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "One rider close enough to draw the guards out. Let him jeer till his throat freezes. The others are behind him." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Then we fight where they have to come through two at a time. I've room for two on the end of my axe." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
        { text = "Strength and honor.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "Take that to someone who knows." } } },
}

-- Coldmine Guard
P:NPC {
  key = "road_coldmine_guard", id = TODO_NPC("Coldmine Guard"), name = "Coldmine Guard",
  role = "guard", tier = "service",
  impression = {
    first = "A lantern lights the floor of the tunnel.",
    third = "{name} spoke with Coldmine Guard.",
  },
  greetings = {
    { id = "g_first", text = "Keep the track free for the ore carts." },
    { id = "g_back", when = { metBefore = true }, text = "You found your way back through the snow." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Keep the track free for the ore carts. I can stop a dwarf quicker than I can stop one of those." },
        { id = "h_return", when = { metBefore = true }, narr = "A lantern lights the floor of the tunnel.", text = "You found your way back through the snow." },
      },
      again = { { id = "h_again", text = "Come out of the wind a moment." }, { id = "h_more", text = "What else do you need?" } },
      choices = {
        { text = "Where's the danger in here?", next = "detail" },
        { text = "What if a cart gets loose?", next = "place" },
        { text = "I'll see you on the field.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Every bend between the daylight and the first lamp. Your eyes take too long to change." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Press yourself into the nearest cut in the wall. Somebody else can argue over the brake." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
        { text = "I'll see you on the field.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I've heard nothing of it this far up the valley." } } },
}

-- Coldmine Surveyor
P:NPC {
  key = "road_coldmine_surveyor", id = TODO_NPC("Coldmine Surveyor"), name = "Coldmine Surveyor",
  role = "worker", tier = "service",
  impression = {
    first = "Pale chalk lines cross the rock.",
    third = "{name} spoke with Coldmine Surveyor.",
  },
  greetings = {
    { id = "g_first", text = "See this crack above the seam?" },
    { id = "g_back", when = { metBefore = true }, text = "You found your way back through the snow." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "See this crack above the seam? It was a finger wide when the last shift went down." },
        { id = "h_return", when = { metBefore = true }, narr = "Pale chalk lines cross the rock.", text = "You found your way back through the snow." },
      },
      again = { { id = "h_again", text = "Come out of the wind a moment." }, { id = "h_more", text = "What else do you need?" } },
      choices = {
        { text = "Is the roof giving way?", next = "detail" },
        { text = "Who tells the peons to stop?", next = "place" },
        { text = "I'll see you on the field.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "It will if we take much more out without timbering it. I have a support marked out here." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "I do. They find it easier to believe a man who's standing under the same rock." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
        { text = "I'll see you on the field.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I've heard nothing of it this far up the valley." } } },
}

-- Lieutenant Rugba
P:NPC {
  key = "road_lieutenant_rugba", id = TODO_NPC("Lieutenant Rugba"), name = "Lieutenant Rugba",
  role = "soldier", tier = "service",
  impression = {
    first = "He studies gaps between the grave markers.",
    third = "{name} spoke with Lieutenant Rugba.",
  },
  greetings = {
    { id = "g_first", text = "Take the high side of Iceblood Graveyard." },
    { id = "g_back", when = { metBefore = true }, text = "You made it back. Speak, then." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Take the high side of Iceblood Graveyard. A shield is worth twice as much when the enemy has to climb to reach it." },
        { id = "h_return", when = { metBefore = true }, narr = "He studies gaps between the grave markers.", text = "You made it back. Speak, then." },
      },
      again = { { id = "h_again", text = "My ears are open." }, { id = "h_more", text = "Say what you came to say." } },
      choices = {
        { text = "What about the lower path?", next = "detail" },
        { text = "Can you hold it?", next = "place" },
        { text = "Strength and honor.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Leave me a pair of archers with a clear view of the bend. I'll hear them loose before I see the enemy." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Give me warriors who know when to stay put and I can make the Stormpikes climb all day." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
        { text = "Strength and honor.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "Take that to someone who knows." } } },
}

-- Commander Dardosh
P:NPC {
  key = "road_commander_dardosh", id = TODO_NPC("Commander Dardosh"), name = "Commander Dardosh",
  role = "soldier", tier = "service",
  impression = {
    first = "A torn pennant is wound round his wrist.",
    third = "{name} spoke with Commander Dardosh.",
  },
  greetings = {
    { id = "g_first", text = "Stay within sight of the banner." },
    { id = "g_back", when = { metBefore = true }, text = "You made it back. Speak, then." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Stay within sight of the banner. A fight at the foot of the hill won't matter if we lose the flag behind us." },
        { id = "h_return", when = { metBefore = true }, narr = "A torn pennant is wound round his wrist.", text = "You made it back. Speak, then." },
      },
      again = { { id = "h_again", text = "My ears are open." }, { id = "h_more", text = "Say what you came to say." } },
      choices = {
        { text = "Who keeps watch while we fight?", next = "detail" },
        { text = "When do you give chase?", next = "place" },
        { text = "Strength and honor.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "I do. The fellow who slips behind your shield with a knife is usually looking at me." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "When another officer has a hand on this pole and Galvangar gives the word." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "Strength and honor.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "Take that to someone who knows." } } },
}

-- Lieutenant Stronghoof
P:NPC {
  key = "road_lieutenant_stronghoof", id = TODO_NPC("Lieutenant Stronghoof"), name = "Lieutenant Stronghoof",
  role = "soldier", tier = "service",
  impression = {
    first = "A broad hoof tests the frozen slope.",
    third = "{name} spoke with Lieutenant Stronghoof.",
  },
  greetings = {
    { id = "g_first", text = "Step where I've broken the crust." },
    { id = "g_back", when = { metBefore = true }, text = "I remember you. Come a little closer." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Step where I've broken the crust. A bad fall at Iceblood can carry you halfway down to the fighting." },
        { id = "h_return", when = { metBefore = true }, narr = "A broad hoof tests the frozen slope.", text = "I remember you. Come a little closer." },
      },
      again = { { id = "h_again", text = "There's time yet." }, { id = "h_more", text = "What would you know?" } },
      choices = {
        { text = "How do you stand on this ice?", next = "detail" },
        { text = "What if riders come up fast?", next = "place" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "I break a little ledge for each hoof before I settle my weight. See the steps behind me?" } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "The first mount that loses its footing will turn the rest. Leave them a way down and hold the crest." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I have no answer to give you." } } },
}

-- Lieutenant Vol'talar
P:NPC {
  key = "road_lieutenant_voltalar", id = TODO_NPC("Lieutenant Vol'talar"), name = "Lieutenant Vol'talar",
  role = "soldier", tier = "service",
  impression = {
    first = "Bright feathers mark the ends of his spears.",
    third = "{name} spoke with Lieutenant Vol'talar.",
  },
  greetings = {
    { id = "g_first", text = "Stand there in the lee of the garrison and tell me which way the snow is blowing." },
    { id = "g_back", when = { metBefore = true }, text = "You found your way back through the snow." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Stand there in the lee of the garrison and tell me which way the snow is blowing." },
        { id = "h_return", when = { metBefore = true }, narr = "Bright feathers mark the ends of his spears.", text = "You found your way back through the snow." },
      },
      again = { { id = "h_again", text = "Come out of the wind a moment." }, { id = "h_more", text = "What else do you need?" } },
      choices = {
        { text = "Which way would you say?", next = "detail" },
        { text = "Can you hit anything in this wind?", next = "place" },
        { text = "I'll see you on the field.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Out here it cuts across my face. Where you stand it goes straight down, and that's the trouble with throwing from cover." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "I aim for the front rider. The one behind him often gets a nasty surprise." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
        { text = "I'll see you on the field.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I've heard nothing of it this far up the valley." } } },
}

-- Lieutenant Murp
P:NPC {
  key = "road_lieutenant_murp", id = TODO_NPC("Lieutenant Murp"), name = "Lieutenant Murp",
  role = "soldier", tier = "service",
  impression = {
    first = "The lieutenant has a spare pair of elbows.",
    third = "{name} spoke with Lieutenant Murp.",
  },
  greetings = {
    { id = "g_first", text = "Murp wants the little ones to walk in front." },
    { id = "g_back", when = { metBefore = true }, text = "Murp knows you. You came back." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Murp wants the little ones to walk in front. Hard to keep count when they hide behind us." },
        { id = "h_return", when = { metBefore = true }, narr = "The lieutenant has a spare pair of elbows.", text = "Murp knows you. You came back." },
      },
      again = { { id = "h_again", text = "Murp is listening." }, { id = "h_more", text = "What else do you need?" } },
      choices = {
        { text = "How many can you count?", next = "detail" },
        { text = "Do you feel the cold?", next = "place" },
        { text = "I'll see you on the field.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "We put one hand on each head. When we run out of hands somebody gets to be a sergeant." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "One foot does. We put two socks on that one." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
        { text = "I'll see you on the field.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "Murp forgot that bit." } } },
}

-- Syndicate Master Ryson — Master Ryson's All Seeing Eye
P:NPC {
  key = "road_syndicate_master_ryson", id = TODO_NPC("Syndicate Master Ryson"), name = "Syndicate Master Ryson",
  role = "questgiver", tier = "quest",
  impression = {
    first = "His hands stay well inside his coat.",
    third = "{name} spoke with Syndicate Master Ryson.",
  },
  greetings = {
    { id = "g_first", text = "The Winterax have something of mine." },
    { id = "g_back", when = { metBefore = true }, text = "I remember you. Come a little closer." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "The Winterax have something of mine. Recover my All Seeing Eye and I may overlook the way you found my hiding place." },
        { id = "h_return", when = { metBefore = true }, text = "I had hoped the next visitor would come bearing my property. Have you news of it?" },
      },
      again = { { id = "h_again", text = "There's time yet." }, { id = "h_more", text = "What would you know?" } },
      choices = {
        { text = "Where did you lose the Eye?", next = "detail" },
        { text = "What does the Syndicate want here?", next = "place" },
        { text = "Would you deal with either army?", next = "story" },
        { text = "How should I carry it?", next = "closer", when = { questActive = TODO_QUEST("Master Ryson's All Seeing Eye") } },
        { text = "I'll take my leave.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Look in the Winterax caves. The trolls have a regrettable habit of collecting objects whose value they cannot begin to understand." } },
      choices = {
        { text = "Is the curse real?", next = "more" },
        { text = "I had another question.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "The same thing any sensible man wants when two armies are occupied with each other. A little privacy." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "I deal with whoever returns my property. The colour of the hand that holds it is a matter of indifference." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "A wise courier spends as little time as possible in possession of the Eye. I recommend a brisk walk." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "Wrap it well and resist the temptation to look into it. Curiosity makes for a very slow courier." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I have no answer to give you." } } },
}

-- Commander Mulfort — Fallen Sky Lords
P:NPC {
  key = "road_commander_mulfort", id = TODO_NPC("Commander Mulfort"), name = "Commander Mulfort",
  role = "questgiver", tier = "quest",
  impression = {
    first = "Three flight paths end in blank snow.",
    third = "{name} spoke with Commander Mulfort.",
  },
  greetings = {
    { id = "g_first", text = "I have riders unaccounted for." },
    { id = "g_back", when = { metBefore = true }, text = "I remember you. Come a little closer." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "I have riders unaccounted for. Until I know what became of them I will hear every report from the north." },
        { id = "h_return", when = { metBefore = true }, text = "Has anyone seen a shadow over the pass? I keep looking up for my riders." },
      },
      again = { { id = "h_again", text = "There's time yet." }, { id = "h_more", text = "What would you know?" } },
      choices = {
        { text = "Who is missing?", next = "detail" },
        { text = "What should I watch for?", next = "place" },
        { text = "Why risk a patrol for three riders?", next = "story" },
        { text = "Do you need word of all three?", next = "closer", when = { questActive = TODO_QUEST("Fallen Sky Lords") } },
        { text = "I'll take my leave.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Wing Commanders Guse, Jeztor and Mulverick. Remember all three names when you pass a prisoner on the way through a tower." } },
      choices = {
        { text = "Can a wing commander make it back alone?", next = "more" },
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "A broken harness, a wyvern track, a guard posted where there is nothing to defend. Look up as often as you look down." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "Each has flown through a storm to answer a call from the ground. Today the call comes from them." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "They know the way home. Clearing a path to open sky might be the greater kindness." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "Yes. A commander who has two riders safe and one missing still has a rider to find." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I have no answer to give you." } } },
}

-- Grunnda Wolfheart
P:NPC {
  key = "road_grunnda_wolfheart", id = TODO_NPC("Grunnda Wolfheart"), name = "Grunnda Wolfheart",
  title = "Frostwolf Supply Officer", role = "vendor", tier = "service",
  impression = {
    first = "Wolf hair clings to every folded blanket.",
    third = "{name} spoke with Grunnda Wolfheart.",
  },
  greetings = {
    { id = "g_first", text = "Pick what you can carry back up the slope." },
    { id = "g_back", when = { metBefore = true }, text = "Welcome back. Have you come to trade?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Pick what you can carry back up the slope. I've no spare wolves to haul a warrior's shopping." },
        { id = "h_return", when = { metBefore = true }, narr = "Wolf hair clings to every folded blanket.", text = "Welcome back. Have you come to trade?" },
      },
      again = { { id = "h_again", text = "Take your time looking things over." }, { id = "h_more", text = "What else can I do for you?" } },
      choices = {
        { text = "What runs out first?", next = "detail" },
        { text = "How do the supplies reach you?", next = "place" },
        { text = "Let me see your stock.", next = "BUSINESS" },
        { text = "Good day to you.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Dry wrappings for feet. Everyone thinks of a second blade and nobody thinks of a second pair of socks." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "On the backs of people who know every turn in the snow. Give a laden wolf the right of way if you pass one." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
        { text = "Good day to you.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I keep my mind on my trade." } } },
}

-- Coldmine Peon
P:NPC {
  key = "road_coldmine_peon", id = TODO_NPC("Coldmine Peon"), name = "Coldmine Peon",
  role = "worker", tier = "service",
  impression = {
    first = "A candle stub is wedged in a helmet.",
    third = "{name} spoke with Coldmine Peon.",
  },
  greetings = {
    { id = "g_first", text = "You want ore, you bring a cart." },
    { id = "g_back", when = { metBefore = true }, text = "You found your way back through the snow." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "You want ore, you bring a cart. I've carried enough of this hill out on my back." },
        { id = "h_return", when = { metBefore = true }, narr = "A candle stub is wedged in a helmet.", text = "You found your way back through the snow." },
      },
      again = { { id = "h_again", text = "Come out of the wind a moment." }, { id = "h_more", text = "What else do you need?" } },
      choices = {
        { text = "How much is left?", next = "detail" },
        { text = "What do you do when the fighting starts?", next = "place" },
        { text = "I'll see you on the field.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Every time I find the end of one seam that fellow with the chalk finds me another." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "I take my candle and get behind the cart. Somebody has to keep the light going." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
        { text = "I'll see you on the field.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I've heard nothing of it this far up the valley." } } },
}

-- Irondeep Miner
P:NPC {
  key = "road_irondeep_miner", id = TODO_NPC("Irondeep Miner"), name = "Irondeep Miner",
  role = "worker", tier = "service",
  impression = {
    first = "The miner's breath clouds the lantern glass.",
    third = "{name} spoke with Irondeep Miner.",
  },
  greetings = {
    { id = "g_first", text = "Hold that lamp away from your face." },
    { id = "g_back", when = { metBefore = true }, text = "You found your way back through the snow." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Hold that lamp away from your face. Irondeep's got holes in the floor big enough to swallow the pair of us." },
        { id = "h_return", when = { metBefore = true }, narr = "The miner's breath clouds the lantern glass.", text = "You found your way back through the snow." },
      },
      again = { { id = "h_again", text = "Come out of the wind a moment." }, { id = "h_more", text = "What else do you need?" } },
      choices = {
        { text = "Who dug those?", next = "detail" },
        { text = "What keeps you here?", next = "place" },
        { text = "I'll see you on the field.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "A dozen crews before mine. Some days I think the only thing holding this valley up is a handful of beams." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "The lads at Dun Baldar need iron. I know a few of them by name." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
        { text = "I'll see you on the field.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I've heard nothing of it this far up the valley." } } },
}

-- Irondeep Peon
P:NPC {
  key = "road_irondeep_peon", id = TODO_NPC("Irondeep Peon"), name = "Irondeep Peon",
  role = "worker", tier = "service",
  impression = {
    first = "A dented helmet rides low over both eyes.",
    third = "{name} spoke with Irondeep Peon.",
  },
  greetings = {
    { id = "g_first", text = "If the dwarves want Irondeep back, they can start by showing me how they get these carts round the corner." },
    { id = "g_back", when = { metBefore = true }, text = "You made it back. Speak, then." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "If the dwarves want Irondeep back, they can start by showing me how they get these carts round the corner." },
        { id = "h_return", when = { metBefore = true }, narr = "A dented helmet rides low over both eyes.", text = "You made it back. Speak, then." },
      },
      again = { { id = "h_again", text = "My ears are open." }, { id = "h_more", text = "Say what you came to say." } },
      choices = {
        { text = "What's the trick?", next = "detail" },
        { text = "How can you be sure?", next = "place" },
        { text = "Strength and honor.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "I think they lift one end and swing it round. I know for certain they don't push it straight through." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "That dent in the wall is the same shape as the one in my helmet." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
        { text = "Strength and honor.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "Take that to someone who knows." } } },
}

-- Champion Coldmine Guard
P:NPC {
  key = "road_champion_coldmine_guard", id = TODO_NPC("Champion Coldmine Guard"), name = "Champion Coldmine Guard",
  role = "guard", tier = "service",
  impression = {
    first = "An old pick scar crosses the shield.",
    third = "{name} spoke with Champion Coldmine Guard.",
  },
  greetings = {
    { id = "g_first", text = "Keep the lamp behind you at the entrance." },
    { id = "g_back", when = { metBefore = true }, text = "You found your way back through the snow." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Keep the lamp behind you at the entrance. Let the first thing a raider sees be my shield." },
        { id = "h_return", when = { metBefore = true }, narr = "An old pick scar crosses the shield.", text = "You found your way back through the snow." },
      },
      again = { { id = "h_again", text = "Come out of the wind a moment." }, { id = "h_more", text = "What else do you need?" } },
      choices = {
        { text = "Do they often get this far?", next = "detail" },
        { text = "What if the singing starts again?", next = "place" },
        { text = "I'll see you on the field.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Now and then one gets past the bend. I've learned to listen for the moment the miners stop singing." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Then I know the miners got there before I did. A pick has a good reach in a low tunnel." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
        { text = "I'll see you on the field.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I've heard nothing of it this far up the valley." } } },
}

-- Irondeep Raider
P:NPC {
  key = "road_irondeep_raider", id = TODO_NPC("Irondeep Raider"), name = "Irondeep Raider",
  role = "soldier", tier = "service",
  impression = {
    first = "A wolfskin is wrapped around the shield rim.",
    third = "{name} spoke with Irondeep Raider.",
  },
  greetings = {
    { id = "g_first", text = "Keep the shield low till we're past the first bend." },
    { id = "g_back", when = { metBefore = true }, text = "You made it back. Speak, then." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Keep the shield low till we're past the first bend. Irondeep has a way of announcing visitors." },
        { id = "h_return", when = { metBefore = true }, narr = "A wolfskin is wrapped around the shield rim.", text = "You made it back. Speak, then." },
      },
      again = { { id = "h_again", text = "My ears are open." }, { id = "h_more", text = "Say what you came to say." } },
      choices = {
        { text = "What gives us away?", next = "detail" },
        { text = "What if we meet a cart?", next = "place" },
        { text = "Strength and honor.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "A metal rim scraping the wall. The dwarves hear it all the way down the gallery." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Let it pass. Nobody ever won a place of honour wrestling a load of ore." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
        { text = "Strength and honor.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "Take that to someone who knows." } } },
}

-- War Rider
P:NPC {
  key = "road_war_rider", id = TODO_NPC("War Rider"), name = "War Rider",
  role = "beast", tier = "service",
  nonverbal = true,
  impression = {
    first = "A barbed tail curls clear of the saddle.",
    third = "{name} paused beside War Rider.",
  },
  greetings = {
    { id = "g_first", text = "*The wyvern fans snow from the ground with one slow beat of its wings.*" },
    { id = "g_back", when = { metBefore = true }, text = "*A familiar scent draws a second look.*" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "*The wyvern fans snow from the ground with one slow beat of its wings. The empty stirrup swings within reach.*" },
        { id = "h_return", when = { metBefore = true }, text = "*A familiar scent draws a second look.*" },
      },
      again = { { id = "h_again", text = "*An ear twitches.*" }, { id = "h_more", text = "*The animal waits.*" } },
      choices = {
        { text = "I check the saddle.", next = "detail" },
        { text = "I watch the sky.", next = "place" },
        { text = "I give the animal some room.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "*The leather is scarred where talons have caught it. A heavy strap holds the seat close behind the wings.*" } },
      choices = {
        { text = "I take a closer look.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "*The wyvern answers a distant cry and leans into the wind. Its claws dig furrows in the snow.*" } },
      choices = {
        { text = "I turn my attention elsewhere.", next = "BACK" },
        { text = "I give the animal some room.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "*Only the steady sound of breathing answers you.*" } } },
}

-- Lokholar the Ice Lord
P:NPC {
  key = "road_lokholar_the_ice_lord", id = TODO_NPC("Lokholar the Ice Lord"), name = "Lokholar the Ice Lord",
  role = "soldier", tier = "service",
  impression = {
    first = "The snow rises to meet the giant's feet.",
    third = "{name} spoke with Lokholar the Ice Lord.",
  },
  greetings = {
    { id = "g_first", text = "Your call has reached the ice beneath the valley." },
    { id = "g_back", when = { metBefore = true }, text = "You venture here again, mortal?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Your call has reached the ice beneath the valley. Now stand clear of the path you have opened." },
        { id = "h_return", when = { metBefore = true }, narr = "The snow rises to meet the giant's feet.", text = "You venture here again, mortal?" },
      },
      again = { { id = "h_again", text = "Speak while you may." }, { id = "h_more", text = "I await your question." } },
      choices = {
        { text = "What did you hear below?", next = "detail" },
        { text = "Where will you go?", next = "place" },
        { text = "I've heard enough.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Blood sinking through snow and voices rising together. The glaciers remember an older silence." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Where the battle burns hottest. There I shall lay down the cold that slept beneath your feet." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
        { text = "I've heard enough.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "That knowledge is denied you." } } },
}

-- Champion Reaver
P:NPC {
  key = "road_champion_reaver", id = TODO_NPC("Champion Reaver"), name = "Champion Reaver",
  role = "soldier", tier = "service",
  impression = {
    first = "Notches crowd the leather grip.",
    third = "{name} spoke with Champion Reaver.",
  },
  greetings = {
    { id = "g_first", text = "Rest that arm while you can." },
    { id = "g_back", when = { metBefore = true }, text = "You made it back. Speak, then." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Rest that arm while you can. The next rush across the field will take more than a sharp axe." },
        { id = "h_return", when = { metBefore = true }, narr = "Notches crowd the leather grip.", text = "You made it back. Speak, then." },
      },
      again = { { id = "h_again", text = "My ears are open." }, { id = "h_more", text = "Say what you came to say." } },
      choices = {
        { text = "What else does it take?", next = "detail" },
        { text = "How do you know when to move?", next = "place" },
        { text = "Strength and honor.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "A shield at your left and a fool brave enough to carry it. Take turns being the fool." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Watch the wolves. They see the line opening before the riders do." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
        { text = "Strength and honor.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "Take that to someone who knows." } } },
}

-- Seasoned Coldmine Guard
P:NPC {
  key = "road_seasoned_coldmine_guard", id = TODO_NPC("Seasoned Coldmine Guard"), name = "Seasoned Coldmine Guard",
  role = "guard", tier = "service",
  impression = {
    first = "A dented lamp throws a narrow beam.",
    third = "{name} spoke with Seasoned Coldmine Guard.",
  },
  greetings = {
    { id = "g_first", text = "I've asked the miners to leave that puddle alone." },
    { id = "g_back", when = { metBefore = true }, text = "You found your way back through the snow." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "I've asked the miners to leave that puddle alone. It tells me when anyone comes running down the passage." },
        { id = "h_return", when = { metBefore = true }, narr = "A dented lamp throws a narrow beam.", text = "You found your way back through the snow." },
      },
      again = { { id = "h_again", text = "Come out of the wind a moment." }, { id = "h_more", text = "What else do you need?" } },
      choices = {
        { text = "How can you tell?", next = "detail" },
        { text = "What about the carts?", next = "place" },
        { text = "I'll see you on the field.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "The surface shakes under a bootfall long before I hear it. Watch the reflection of the lamp." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "They shake the whole tunnel. When one goes by I put my back to the wall and draw steel." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
        { text = "I'll see you on the field.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I've heard nothing of it this far up the valley." } } },
}

-- Veteran Coldmine Guard
P:NPC {
  key = "road_veteran_coldmine_guard", id = TODO_NPC("Veteran Coldmine Guard"), name = "Veteran Coldmine Guard",
  role = "guard", tier = "service",
  impression = {
    first = "An old scar divides one eyebrow.",
    third = "{name} spoke with Veteran Coldmine Guard.",
  },
  greetings = {
    { id = "g_first", text = "If you hear a pick strike twice and then nothing, come back here." },
    { id = "g_back", when = { metBefore = true }, text = "You found your way back through the snow." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "If you hear a pick strike twice and then nothing, come back here. That's the warning we use down the mine." },
        { id = "h_return", when = { metBefore = true }, narr = "An old scar divides one eyebrow.", text = "You found your way back through the snow." },
      },
      again = { { id = "h_again", text = "Come out of the wind a moment." }, { id = "h_more", text = "What else do you need?" } },
      choices = {
        { text = "Why only twice?", next = "detail" },
        { text = "What happened to your brow?", next = "place" },
        { text = "I'll see you on the field.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "A third blow takes time a miner might need to get out of the way." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "I was waiting for a third blow. We've kept it simple ever since." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "I'll see you on the field.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I've heard nothing of it this far up the valley." } } },
}

-- Champion Irondeep Explorer
P:NPC {
  key = "road_champion_irondeep_explorer", id = TODO_NPC("Champion Irondeep Explorer"), name = "Champion Irondeep Explorer",
  role = "soldier", tier = "service",
  impression = {
    first = "A rough map covers the inside of a shield.",
    third = "{name} spoke with Champion Irondeep Explorer.",
  },
  greetings = {
    { id = "g_first", text = "Every time we enter Irondeep I find another turn the last patrol missed." },
    { id = "g_back", when = { metBefore = true }, text = "You found your way back through the snow." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Every time we enter Irondeep I find another turn the last patrol missed. Come see what my scouts have marked." },
        { id = "h_return", when = { metBefore = true }, narr = "A rough map covers the inside of a shield.", text = "You found your way back through the snow." },
      },
      again = { { id = "h_again", text = "Come out of the wind a moment." }, { id = "h_more", text = "What else do you need?" } },
      choices = {
        { text = "What do the circles mean?", next = "detail" },
        { text = "What about that little cross?", next = "place" },
        { text = "I'll see you on the field.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Places a man can stand upright and swing an axe. There are fewer than I'd like." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "That's where I found a dwarf studying a map of his own. We both got quite a surprise." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
        { text = "I'll see you on the field.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I've heard nothing of it this far up the valley." } } },
}

-- Frostwolf Explosives Expert
P:NPC {
  key = "road_frostwolf_explosives_expert", id = TODO_NPC("Frostwolf Explosives Expert"), name = "Frostwolf Explosives Expert",
  role = "worker", tier = "service",
  impression = {
    first = "A pair of thick gloves rests on a sealed box.",
    third = "{name} spoke with Frostwolf Explosives Expert.",
  },
  greetings = {
    { id = "g_first", text = "Leave the stores alone and keep your torch on the far wall." },
    { id = "g_back", when = { metBefore = true }, text = "You found your way back through the snow." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Leave the stores alone and keep your torch on the far wall. The garrison has already lost one roof this winter." },
        { id = "h_return", when = { metBefore = true }, narr = "A pair of thick gloves rests on a sealed box.", text = "You found your way back through the snow." },
      },
      again = { { id = "h_again", text = "Come out of the wind a moment." }, { id = "h_more", text = "What else do you need?" } },
      choices = {
        { text = "Was it your fault?", next = "detail" },
        { text = "Do you ever fight out in the open?", next = "place" },
        { text = "I'll see you on the field.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "The snow came through while I was at supper. First time in years nobody blamed me for the noise." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Every time I have to take a wagon through the valley. I'd rather be anywhere else." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
        { text = "I'll see you on the field.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I've heard nothing of it this far up the valley." } } },
}

-- Stormpike Explosives Expert
P:NPC {
  key = "road_stormpike_explosives_expert", id = TODO_NPC("Stormpike Explosives Expert"), name = "Stormpike Explosives Expert",
  role = "worker", tier = "service",
  impression = {
    first = "Snow has collected on the rim of his goggles.",
    third = "{name} spoke with Stormpike Explosives Expert.",
  },
  greetings = {
    { id = "g_first", text = "Stamp the snow off yer boots before ye come in." },
    { id = "g_back", when = { metBefore = true }, text = "There ye are again. How's the road treating ye?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Stamp the snow off yer boots before ye come in. I've spent all morning drying the stores." },
        { id = "h_return", when = { metBefore = true }, narr = "Snow has collected on the rim of his goggles.", text = "There ye are again. How's the road treating ye?" },
      },
      again = { { id = "h_again", text = "Aye, what else is on yer mind?" }, { id = "h_more", text = "Go on, then. I'm listening." } },
      choices = {
        { text = "How do you keep warm without a fire?", next = "detail" },
        { text = "Do the goggles help?", next = "place" },
        { text = "Safe travels to you.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "I think about the walk back across the Field of Strife. Makes this tower feel like a good inn." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "They keep the wind out nicely. Trouble is I have to take them off to see where I'm going." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
        { text = "Safe travels to you.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "Ye've got the wrong dwarf for that one." } } },
}

-- Icewing Warmaster
P:NPC {
  key = "road_icewing_warmaster", id = TODO_NPC("Icewing Warmaster"), name = "Icewing Warmaster",
  role = "soldier", tier = "service",
  impression = {
    first = "A shard of timber hangs from his belt.",
    third = "{name} spoke with Icewing Warmaster.",
  },
  greetings = {
    { id = "g_first", text = "Icewing has fallen." },
    { id = "g_back", when = { metBefore = true }, text = "You made it back. Speak, then." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Icewing has fallen. My place is with Drek'Thar now, and no dwarf will pass me to reach him." },
        { id = "h_return", when = { metBefore = true }, narr = "A shard of timber hangs from his belt.", text = "You made it back. Speak, then." },
      },
      again = { { id = "h_again", text = "My ears are open." }, { id = "h_more", text = "Say what you came to say." } },
      choices = {
        { text = "Why carry that piece of wood?", next = "detail" },
        { text = "What if the Stormpikes reach the hall?", next = "place" },
        { text = "Strength and honor.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "It's from the bunker. When this is over I'll put it on the fire and tell the young ones who took it." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "They'll have walked the length of the valley to meet warriors who have had time to rest. Let them come." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
        { text = "Strength and honor.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "Take that to someone who knows." } } },
}

-- Ivus the Forest Lord
P:NPC {
  key = "road_ivus_the_forest_lord", id = TODO_NPC("Ivus the Forest Lord"), name = "Ivus the Forest Lord",
  role = "soldier", tier = "service",
  impression = {
    first = "The giant's footfall shakes snow from the pines.",
    third = "{name} spoke with Ivus the Forest Lord.",
  },
  greetings = {
    { id = "g_first", text = "I have heard the call of the grove through the frozen ground." },
    { id = "g_back", when = { metBefore = true }, text = "I know your step now, friend." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "I have heard the call of the grove through the frozen ground. Walk clear of my roots while I rise." },
        { id = "h_return", when = { metBefore = true }, narr = "The giant's footfall shakes snow from the pines.", text = "I know your step now, friend." },
      },
      again = { { id = "h_again", text = "What else brings you here?" }, { id = "h_more", text = "I am listening." } },
      choices = {
        { text = "What did the druids ask of you?", next = "detail" },
        { text = "Does winter weaken you?", next = "place" },
        { text = "Walk in peace.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "That I lend the strength of the old trees to those who stand with them. The valley has heard their plea." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Winter teaches a tree to keep its strength deep below the snow. Feel the earth move and judge for yourself." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
        { text = "Walk in peace.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I would sooner keep silent than lead you astray." } } },
}

-- Frostwolf Wolf Rider
P:NPC {
  key = "road_frostwolf_wolf_rider", id = TODO_NPC("Frostwolf Wolf Rider"), name = "Frostwolf Wolf Rider",
  role = "soldier", tier = "service",
  impression = {
    first = "A rider bends low over a frost wolf.",
    third = "{name} spoke with Frostwolf Wolf Rider.",
  },
  greetings = {
    { id = "g_first", text = "Watch the ears before you try to pass us." },
    { id = "g_back", when = { metBefore = true }, text = "You made it back. Speak, then." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Watch the ears before you try to pass us. This wolf knows a Stormpike patrol by scent alone." },
        { id = "h_return", when = { metBefore = true }, narr = "A rider bends low over a frost wolf.", text = "You made it back. Speak, then." },
      },
      again = { { id = "h_again", text = "My ears are open." }, { id = "h_more", text = "Say what you came to say." } },
      choices = {
        { text = "How do you guide him through a storm?", next = "detail" },
        { text = "How long have you ridden together?", next = "place" },
        { text = "Strength and honor.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "I let him guide me. He can smell the fires of the keep through a mile of driving snow." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Since he was small enough to ride in my arms. He has carried me farther since." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "Strength and honor.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "Take that to someone who knows." } } },
}

-- Stormpike Shredder Unit
P:NPC {
  key = "road_stormpike_shredder_unit", id = TODO_NPC("Stormpike Shredder Unit"), name = "Stormpike Shredder Unit",
  role = "worker", tier = "service",
  impression = {
    first = "A metal claw flexes above the snow.",
    third = "{name} spoke with Stormpike Shredder Unit.",
  },
  greetings = {
    { id = "g_first", text = "Keep clear of the treads, pal." },
    { id = "g_back", when = { metBefore = true }, text = "Back for a better price, friend?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Keep clear of the treads, pal. The Stormpikes paid for the machine and I'm still negotiating what my toes are worth." },
        { id = "h_return", when = { metBefore = true }, narr = "A metal claw flexes above the snow.", text = "Back for a better price, friend?" },
      },
      again = { { id = "h_again", text = "Go ahead, the first question's free." }, { id = "h_more", text = "I'm listening, pal." } },
      choices = {
        { text = "Does the cold bother the engine?", next = "detail" },
        { text = "What's the claw for?", next = "place" },
        { text = "Good luck with business.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "It makes a noise like a dwarf clearing his throat till the oil warms up. Around here nobody notices." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Moving timber and anything else blocking the road. If it waves back, I generally put it down." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
        { text = "Good luck with business.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "That information would cost me more than I could charge you." } } },
}
