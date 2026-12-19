-- Senator Barin Redstone, the High Seat, Ironforge. Voice: bibles/barin_redstone.md
-- Sour senator who takes Senir Whitebeard's reports (The Reports) and resents the King's name on
-- Grelin's letter. Hates the Dark Iron, blames the gnomes for Gnomeregan, and has no time for the
-- Wildhammer. Under the gnome grudge: the Senate's three days of arguing (authored).
local P = RPGDialogueAPI:Pack("rpgd.ironforge")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

local Q = TODO_QUEST("The Reports")

P:NPC {
  key = "barin_redstone", id = TODO_NPC("Senator Barin Redstone"), name = "Senator Barin Redstone",
  bible = "bibles/barin_redstone.md", role = "noble", tier = "major",
  communities = { "ironforge" }, temper = { "sharp" }, values = { "lawful", "proud", "dutiful" },
  likesTone = "polite", race = "Dwarf",
  notices = { "gnome", "wildhammer", "fel" },

  impression = {
    first = "He keeps a long list of everyone who has wronged Ironforge.",
    third = "{name} heard Senator Barin Redstone's opinions on the Dark Iron, the gnomes and the Wildhammer, at length.",
  },

  greetings = {
    { id = "g_default", text = "If ye've business wi' the Senate, state it. If ye've business wi' the King, he's over there, an' he'll sign anythin'." },
    { id = "g_back", when = { metBefore = true }, text = "Senate business again, is it? Well, the Senate's patience is long, even if mine isnae." },
    { id = "g_gnome", when = { race = "Gnome" }, text = "Aye, what is it? Speak up; I cannae hear ye from all the way down there, an' I've no time tae bend." },
    { id = "g_gnome_soft", when = { race = "Gnome", heardLine = "barin_redstone.gv_default" },
      text = "Ah, it's you. Come up, then, an' mind the step; it's high for yer folk, an' nobody's thought tae fix it." },
    { id = "g_vote", when = { heardLine = "barin_redstone.gv_default", ["not"] = { race = "Gnome" } },
      text = "Ye'll remember what I told ye last time, an' ye'll remember tae keep it tae yerself. Now, what is it?" },
    { id = "g_reports", when = { questActive = Q }, text = "Is that Senir Whitebeard's report? Hand it over, for it's the Senate that should be readin' it, no' the King's clerks." },
    { id = "g_done", when = { questDone = Q }, text = "Ye brought Whitebeard's report up the proper way, through the Senate. That's more than I can say for his brother Grelin." },
    { id = "g_away", when = { away = 14 }, text = "Gone {away}, were ye? The Senate's sat eleven times since, an' got nothin' done in any o' them." },
  },

  notice = {
    { id = "n_gnome", cat = "gnome", when = { origin = "gnome_gnomeregan_refugee" },
      text = "Ye've the look o' the ones who came up the road from Gnomeregan wi' nothin' but their boots. The Senate fed ye, ye know. Ye might remember that." },
    { id = "n_wild", cat = "wildhammer", when = { origin = { "dwarf_wildhammer_kin", "dwarf_wildhammer_shaman" } },
      text = "Is that paint on yer arm? Wash it off before ye come up these steps again; this is the High Seat, no' an aerie." },
    { id = "n_warlock", cat = "fel", place = "before", when = { class = "WARLOCK" },
      text = "Ye've the same cold about ye that Thaurissan's sorcerers had, an' his summonin' burned the Searing Gorge tae glass, so keep yer hands where I can see them." },
  },

  start = "hello",
  nodes = {
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true, text = "Barin Redstone, Senator o' Ironforge. The King rules, but the Senate keeps the mines diggin' an' the soldiers paid, an' somebody has tae read the reports an' say no now an' then." },
        { id = "h_gnome", when = { race = "Gnome" },
          text = "A gnome in the High Seat. Yer tinkers have the run o' Tinker Town an' a fair stretch o' the Commons these days, so I suppose I shouldnae be surprised tae find one on my steps as well." },
        { id = "h_gnome_soft", when = { race = "Gnome", heardLine = "barin_redstone.gv_default" },
          text = "I've been thinkin' about what I told ye, gnome, an' I've no' enjoyed it. Ask what ye came tae ask." },
        { id = "h_wild", when = { origin = { "dwarf_wildhammer_kin", "dwarf_wildhammer_shaman" } },
          text = "Wildhammer blood, by the look o' ye. Yer kin left this mountain an' the High King's throne behind them, so I'll no' be rollin' out a carpet." },
        { id = "h_dwarf", when = { race = "Dwarf" },
          text = "A Bronzebeard, by the cut o' yer beard, an' welcome. There are few enough o' us left in the city who'll stand up an' say what this mountain's owed." },
        { id = "h_reports", tags = { "news" }, when = { questActive = Q },
          text = "Senir Whitebeard's report, at last. His brother Grelin went over the Senate's head wi' a letter carryin' the King's name, an' I've been waitin' for somebody tae send me the proper papers." },
        { id = "h_reports_done", when = { questDone = Q },
          text = "Whitebeard's report is wi' the Senate now, an' they're arguin' about trolls instead o' tunnels, for once. I'll take my small mercies." },
      },
      again = {
        { id = "h_again", text = "Well? The Senate sits in an hour, an' I'd like tae eat first." },
        { id = "h_again2", text = "I've another grievance or two left in me, if ye're askin'." },
        { id = "h_again_gnome", when = { race = "Gnome" }, text = "Anythin' else? Be quick about it, for the Senate doesnae wait on anybody, tall or short." },
      },
      choices = {
        { text = "What does the Senate make of Stonewrought Dam?", next = "br_dam" },
        { text = "Senir Whitebeard sent me with his report.", next = "reports", when = { questActive = Q } },
        { text = "What's your quarrel with the Dark Iron?", next = "darkiron" },
        { text = "You don't think much of the gnomes.", next = "gnomes", when = { ["not"] = { race = "Gnome" } } },
        { text = "Do you blame my people for Gnomeregan, Senator?", next = "xgnome", when = { race = "Gnome" } },
        { text = "And the Wildhammer?", next = "wildhammer" },
        { text = "What does the Senate actually do?", next = "senate" },
        { text = "My kin are Wildhammer, Senator.", next = "xwild", when = { origin = { "dwarf_wildhammer_kin", "dwarf_wildhammer_shaman" } } },
        { text = "Have you thought more about that vote?", next = "vote_again", when = { heardLine = "barin_redstone.gv_default" } },
        { text = "What exactly is this mountain owed, Senator?", next = "dw_owed", when = { race = "Dwarf" } },
        { text = "Stormwind and Ironforge are allies, Senator. Aren't they?", next = "hu_allies", when = { race = "Human" } },
        { text = "I've business for the Senate.", next = "BUSINESS" },
        { text = "I'll leave you to the Senate.", next = "END" },
      },
    },

    br_dam = {
      lines = {
        { id = "brd_default", narr = "He drums his thick fingers on the ledger before him.", text = "The dam holds back the whole of Loch Modan, and every winter the engineers come begging for more stone and more coin to keep it so. The King signs whatever they put in front of him. I read it first, which is apparently a crime in this city." },
      },
      choices = {
        { text = "Is the dam in danger?", next = "br_dam_danger" },
        { text = "Who pays for it?", next = "br_dam_pay" },
        { text = "Every coin should be accounted for, even for the dam.", next = "br_dam_ledger", fx = { align = { order = 1 } } },
        { text = "If the dam fails, your ledgers won't matter.", next = "br_dam_spend", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    br_dam_danger = {
      lines = {
        { id = "brdd_default", text = "Not yet, if the engineers are honest, which I doubt. But the troggs have been seen near the spillway, and the Dark Iron would love nothing better than to drown Thelsamar. So the dam gets its stone, and I get a headache." },
      },
      choices = {
        { text = "Then the coin is well spent.", next = "BACK", reply = "Hmph. Perhaps. I'll still count it.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    br_dam_pay = {
      lines = {
        { id = "brdp_default", text = "Every miner and smith in Khaz Modan, through the forge tithe. Not the King's purse, mind, and certainly not the gnomes, who still owe us for half a city. The farmers in the Loch don't pay a copper, and they're the ones it keeps dry." },
      },
      choices = {
        { text = "That hardly seems fair.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    br_dam_ledger = {
      lines = {
        { id = "brdl_default", narr = "For once he almost smiles.", text = "At last, someone with sense in their head. You'd make a fine clerk, though I'd not wish that life on anyone. Come back if the Senate ever needs another honest pair of eyes." },
      },
      choices = {
        { text = "I might take you up on that.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    br_dam_spend = {
      lines = {
        { id = "brds_default", text = "Says someone who has never had to find the coin. When the dam fails, it will be because some fool spent its stone on a statue of himself. I've seen the plans. They had his beard in gold." },
      },
      choices = {
        { text = "Whose beard?", next = "BACK", reply = "I'll not say it aloud in the High Seat, and you'll not ask again.", fx = { affinity = -1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    reports = {
      lines = {
        { id = "r_default", text = "Good. Ye see, there's a right way an' a wrong way tae ask this mountain for help, an' Grelin Whitebeard chose the wrong one. He wrote straight tae the King, an' the King signed it wi'oot a word tae the Senate, an' now every clerk in the city thinks he can do the same." },
      },
      choices = {
        { text = "The Senate should have its say.", next = "reports_say", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Trolls don't wait for the Senate to sit.", next = "reports_trolls", fx = { affinity = -1, align = { order = -1 } } },
        { text = "Does the King often go around the Senate?", next = "sa_king" },
      },
    },
    reports_say = {
      lines = { { id = "rs_default", text = "Thank ye for sayin' it. A king who signs whatever's put in front o' him is a king wi' a very short reign, an' the Senate exists so Ironforge doesnae have tae learn that the hard way." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" }, { text = "I'll be on my way.", next = "BUSINESS" } },
    },
    reports_trolls = {
      lines = { { id = "rt_default", text = "Ye sound like Grelin. The Frostmane have been in those hills since before my grandfather's day, an' they'll be there next week whether the Senate sits on Tuesday or Friday." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" }, { text = "I'll be on my way.", next = "BUSINESS" } },
    },

    sa_king = {
      lines = {
        { id = "sa_king_a", text = "More than he should, an' less than he'd like. Magni's a fine king wi' a hammer an' a poor one wi' patience, an' every time he signs somethin' on his own, the Senate spends a month gettin' its dignity back." },
      },
      choices = { { text = "I'll keep that in mind, Senator.", next = "BACK" } },
    },
    senate = {
      lines = {
        { id = "s_default", text = "It keeps the mines producin' an' decides what goes tae the soldiers an' what goes tae the forges, an' it argues. Mostly it argues. Some o' my colleagues will tell ye there are nae Dark Iron in Dun Morogh at all, an' they'll tell ye wi' a straight face." },
      },
      choices = {
        { text = "And you think otherwise?", next = "darkiron" },
        { text = "Senator Stonehallow fights troggs himself, I hear.", next = "senate_stonehallow" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    senate_stonehallow = {
      lines = { { id = "ss_default", text = "Mehr Stonehallow does, out at Gol'Bolar wi' a hammer in his fist, an' the Senate laughs at him for it. I dinnae laugh, for I think he's the only one o' us who's seen what comes up out o' the deep when ye dig too far." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },

    darkiron = {
      lines = {
        { id = "d_default", text = "My quarrel? They tried tae take this mountain wi' fire an' sorcery, an' when that failed they called up somethin' worse an' let it burn the Searing Gorge tae glass. Now they've the King's own daughter, an' some in the Senate still say we should wait an' see.",
          fx = { learn = { "dark_iron", "thaurissan" } } },
      },
      choices = {
        { text = "What makes this so personal for you?", next = "darkiron_why" },
        { text = "What about Princess Moira?", next = "darkiron_moira" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    darkiron_why = {
      big = true,
      lines = {
        { id = "dw_default", key = true, text = "My great-grandfather stood at these gates when Thaurissan's sorcerers came, an' the family story is that they found him wi' his hammer still in his hand. We've a stone for him in the Mystic Ward, an' I touch it every mornin' on my way up, an' I've never once forgiven them." },
      },
      choices = {
        { text = "Every Dark Iron should answer for Thaurissan.", next = "darkiron_answer", fx = { affinity = 1, align = { light = -1 } } },
        { text = "They're slaves to the Firelord now, Senator.", next = "darkiron_slaves", fx = { affinity = -1, align = { light = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    darkiron_answer = {
      lines = { { id = "da_default", text = "Every one. They chose their thane, an' their thane chose fire, an' I'll no' be told the bairns o' traitors are innocent while they're still stokin' the same forges under Blackrock." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    darkiron_slaves = {
      lines = { { id = "dl_default", text = "Slaves, are they? Then they're slaves who sharpen their axes for their master an' bring down the Thandol Span on our heads, an' I cannae tell the difference, so I'll no' try. Ye've a soft heart, an' that's yer business, but keep it out o' the Senate." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    darkiron_moira = {
      lines = {
        { id = "dm_default", text = "Taken on the road through the Burning Steppes, wi' twenty o' our best around her. The King willnae say her name in the Senate, an' the Senate willnae say it in front o' him, an' meanwhile she's somewhere under that mountain in the hands o' Thaurissan's heir." },
      },
      choices = {
        { text = "Ironforge should march on Blackrock.", next = "BACK", reply = "Ye'll get no argument from me. I've said it in the Senate a dozen times, but nobody wants tae be the one who marches the King's army past the King's silence.", fx = { align = { honor = 1 } } },
        { text = "Better to send someone quiet, not an army.", next = "BACK", reply = "Quiet, aye, there's sense in that, an' fewer graves, but I'd want tae know who ye'd send, because Blackrock eats quiet folk for breakfast.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    gnomes = {
      lines = {
        { id = "g_gnomes", text = "They built a city under the snow wi'oot askin' this mountain's leave, let the troggs into it, an' then poisoned the whole place tae drive them out. Now the ground west o' Kharanos isnae safe tae walk, an' the Senate feeds every refugee who came up that road.",
          fx = { learn = { "gnomeregan" } } },
      },
      choices = {
        { text = "Is that all of it, Senator?", tag = "Persuade", next = "gnomes_vote",
          check = { pass = { any = { { disposition = { min = 65 } }, { questDone = Q }, { origin = "dwarf_military_ward" }, { origin = "gnome_gnomeregan_refugee" } } } },
          fail = { next = "gnomes_fail", fx = { affinity = -1 } } },
        { text = "They were our allies. We owed them shelter.", next = "gnomes_owed", fx = { align = { light = 1 } } },
        { text = "Ironforge has fed them long enough.", next = "gnomes_enough", fx = { affinity = 1, align = { light = -1 } } },
        { text = "And Thermaplugg?", next = "gnomes_traitor" },
      },
    },
    gnomes_owed = {
      lines = { { id = "go_default", text = "Owed them, aye, for the tram an' the guns an' the war. An' we've paid it, three times over, wi' bread an' beds an' the whole o' Tinker Town. At some point a debt is settled, though nobody in this city will say so but me." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    gnomes_enough = {
      lines = { { id = "ge_default", text = "Ye'd be surprised how few will say it aloud. The King's fond o' Mekkatorque, so the Senate smiles an' signs, an' I'm left tae be the sour one. Well, somebody has tae be." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    gnomes_traitor = {
      lines = { { id = "gt_default", text = "Sicco Thermaplugg, who sold his own city tae the troggs an' sits in the ruins callin' himself king. One traitor among them, an' they swear he's the only one, an' I'm tae take their word for it, am I?" } },
      choices = {
        { text = "Every people has its traitors. Even dwarves.", next = "BACK", fx = { affinity = -1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    gnomes_fail = {
      lines = { { id = "gf_default", text = "All of it? It's more than enough, an' I'll thank ye no' tae tell a senator what he does or doesnae mean. Was there somethin' else?" } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    gnomes_vote = {
      big = true,
      lines = {
        { id = "gv_default", key = true, text = "No. When the troggs came up in Gnomeregan, Mekkatorque sent tae this Senate for the Ironforge Reserve, an' we argued three days over the cost, an' I argued longest. On the fourth day word came he'd flooded the halls wi' poison, an' I've blamed the gnomes ever since, because the other way round is harder tae carry." },
      },
      choices = {
        { text = "You couldn't have known what he'd do.", next = "gnomes_vote_after", fx = { affinity = 2 } },
        { text = "Then you owe them more than bread.", next = "gnomes_vote_after", fx = { affinity = 1 } },
      },
    },
    gnomes_vote_after = {
      lines = { { id = "gva_default", text = "Maybe. Ye'll keep that tae yerself, mind; the Senate's records say only that the matter was under discussion, an' that's how I'd like it tae stay. I've no' said it aloud in all the years since, an' I'm no' sure why I said it tae you." } },
      choices = { { text = "It stays with me.", next = "BACK", fx = { affinity = 1 } }, { text = "I would rather hear about something else.", next = "BACK" } },
    },

    xgnome = {
      big = true,
      lines = {
        { id = "xg_default", text = "Blame ye? Yer people built a city in our mountain's shadow, lost it tae troggs, an' then poured poison through it so that nobody can have it. Then ye came up the road tae Ironforge an' the Senate's been payin' for yer beds ever since, so aye, I suppose I do." },
      },
      choices = {
        { text = "The troggs came from the deep, same as at Gol'Bolar.", next = "xgnome_troggs" },
        { text = "We lost our home and half our people, Senator.", next = "xgnome_lost", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Half our people are gone. Send your bill to them, Senator.", next = "xgnome_lost", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "There's more to it than that, isn't there?", tag = "Persuade", next = "gnomes_vote",
          check = { pass = { any = { { disposition = { min = 65 } }, { questDone = Q }, { origin = "gnome_gnomeregan_refugee" }, { origin = "gnome_ironforge_raised" } } } },
          fail = { next = "gnomes_fail", fx = { affinity = -1 } } },
      },
    },
    xgnome_troggs = {
      lines = { { id = "xt_default", text = "Hmph. Aye, they came up at Gol'Bolar too, when our own miners dug where they shouldnae. That's a fair point, gnome, an' I'm no' fond o' fair points from folk I've made up my mind about." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    xgnome_lost = {
      lines = { { id = "xl_default", text = "Half yer people, aye. I've seen the lists, an' I've no' forgotten them. That doesnae make the bill smaller, but I'll grant it makes the arguin' over it uglier." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },

    wildhammer = {
      lines = {
        { id = "w_default", text = "When the Three Hammers fought for the High King's throne, the Wildhammer lost an' took themselves off tae Grim Batol, an' then tae the Hinterlands when that went bad. Now they ride gryphons, paint their faces, an' answer tae nobody, least o' all this Senate.",
          fx = { learn = { "grim_batol" } } },
      },
      choices = {
        { text = "They fought beside us in the Second War.", next = "wildhammer_war" },
        { text = "The King has a Wildhammer friend near Gol'Bolar, I hear.", next = "wildhammer_farsen" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    wildhammer_war = {
      lines = { { id = "ww_default", text = "Aye, on their birds, overhead, where it's dry an' safe an' the view's very fine. I'll grant they hate orcs as much as I do, but that's no' the same thing as bein' kin." } },
      choices = {
        { text = "Kin is kin, Senator. Bronzebeard or Wildhammer.", next = "BACK", reply = "Ye sound like Magni at a feast, an' he can afford tae be generous, but I've a long memory, an' the Wildhammer are still on my list.", fx = { align = { order = -1 } } },
        { text = "They chose to leave. That has a cost.", next = "BACK", reply = "At last, somebody who understands, an' ye'll forgive me if I write that down, because I'll be quotin' ye in the Senate the next time it comes up.", fx = { align = { order = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    wildhammer_farsen = {
      lines = { { id = "wf_default", text = "Farsen, the shaman, campin' on the hills above the quarry an' talkin' tae the wind on the King's behalf. Magni calls him an old friend. I call him a Wildhammer wi' the King's ear an' no seat in the Senate, an' I've said so, in session." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },

    xwild = {
      big = true,
      lines = {
        { id = "xw_default", text = "Are they, now. Then ye'll know yer kin walked out o' this mountain after the Three Hammers an' never once asked tae come back. What do ye want from me, an apology on behalf o' the High King?" },
      },
      choices = {
        { text = "My kin bled at Grim Batol too. Remember that.", next = "xwild_blunt", fx = { affinity = -1, align = { honor = 1 } } },
        { text = "I want nothing. I came to understand you.", next = "xwild_soft", fx = { affinity = 1, align = { honor = -1 } } },
      },
    },
    xwild_blunt = {
      lines = { { id = "xwb_default", text = "Grim Batol. Aye, they did, an' Thaurissan's wife cursed the place so that nobody could live in it after. I'll grant ye that, an' I'll grant ye a temper worthy o' this mountain, whatever yer paint says." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    xwild_soft = {
      lines = { { id = "xws_default", text = "Understand me? That's a rare thing tae hear in this hall. Ye'll find it's no' complicated: I want the dwarves under one roof an' one law, an' every one who chose otherwise is a stone missin' from the wall." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },

    vote_again = {
      lines = {
        { id = "va_default", text = "Aye, too much. I put a question tae the Senate last week about the refugees' rations, an' I voted for more, an' Stonehallow looked at me as if I'd grown a second beard. Dinnae make anythin' of it." },
        { id = "va_gnome", when = { race = "Gnome" },
          text = "I have. I went down tae Tinker Town for the first time in a year an' watched them work, an' I didnae enjoy how much I admired it. Dinnae tell Mekkatorque; he'd be insufferable." },
      },
      choices = { { text = "Your secret's safe, Senator.", next = "BACK", fx = { affinity = 1 } }, { text = "Can we turn to something else?", next = "BACK" } },
    },
    dw_owed = {
      lines = {
        { id = "dwo_default", text = "Blood an' coin, an' a great deal o' both. We sent our sons tae every field o' the Second War an' half came home in cairns, then took in the gnomes when their city drowned in poison an' held the Dark Iron off the Loch Modan roads alone. An' what does Ironforge get back but letters askin' for more?" },
        { id = "dwo_miner", when = { origin = "dwarf_ironforge_miner" }, text = "Ye've dug the deeps, so ye know it better than the clerks do: this mountain gave the Alliance its iron, its rifles an' its sons, an' half o' them came home in cairns. Then we took in the gnomes an' held the Dark Iron off the roads, an' what we get back is letters askin' for more." },
      },
      choices = {
        { text = "Then Ironforge should look to its own first.", next = "dw_owed_own", fx = { align = { honor = -1 } } },
        { text = "An ally doesn't keep a ledger, Senator.", next = "dw_owed_ledger", fx = { align = { honor = 1 } } },
        { text = "Who do you think owes the most?", next = "dw_owed_who" },
      },
    },
    dw_owed_own = {
      lines = {
        { id = "dwoo_default", text = "Spoken like a dwarf wi' sense, an' I wish ye'd say it in the Senate where the King's men could hear it. I'll no' close the gates on anybody, mind, but I'd see every bar o' Ironforge silver weighed twice before it goes out them." },
      },
      choices = {
        { text = "Let's speak of something else, Senator.", next = "BACK" },
      },
    },
    dw_owed_ledger = {
      lines = {
        { id = "dwol_default", text = "Every ally keeps a ledger, {g:lad|lass}; the honest ones just admit it. But I'll grant ye this much: when the Horde was at our gates, it was human banners came up the road, an' I've no' forgotten that either, whatever the King thinks o' me." },
      },
      choices = {
        { text = "I have another question for you, Senator.", next = "BACK" },
      },
    },
    dw_owed_who = {
      lines = {
        { id = "dwow_default", text = "The Dark Iron owe us the most an' will pay the least, an' the Wildhammer owe us an apology they'll never make. Stormwind I'll forgive, for they're payin' in their own blood now, wi' a boy on the throne an' bandits in Westfall." },
      },
      choices = {
        { text = "I had something else on my mind, Senator.", next = "BACK", fx = { learn = { "dark_iron" } } },
      },
    },
    hu_allies = {
      lines = {
        { id = "hua_default", text = "Allies, aye, an' I'll say it plain so ye can carry it home: Ironforge doesnae forget Lothar's men on the Dun Morogh roads in the Second War, an' Ironforge doesnae forget who sat in the warm while the gnomes drowned. Both are true, an' the Senate holds them both in the same hand." },
      },
      choices = {
        { text = "Stormwind will answer if Ironforge calls. I'll see to it.", next = "BACK", reply = "Big words for one human, but I've known big words tae turn out true. I'll remember ye said them, an' so will the minutes o' the Senate.", fx = { align = { honor = 1 } } },
        { text = "Stormwind has its own troubles. Ironforge can manage.", next = "BACK", reply = "Aye, it can, an' it will, an' it'll remember who said so. That's no' a threat, mind, only a senator's memory.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else, Senator.", next = "BACK" },
      },
    },
  },

  persuade = {
    admire = {
      success = {
        { id = "s1", text = "Well now, that's the first sensible thing anyone's said tae me since the session opened. Ye've an eye for where the real work o' this mountain gets done, an' I'll no' forget it." },
        { id = "s2", text = "Flattery's cheap in this hall, but ye lay it on like someone who's actually read the Senate's record, so I'll take it. Go on, then, an' tell me what ye're after." },
      },
      fail = {
        { id = "f1", text = "I've had petitioners butter me up for forty years, an' every one o' them wanted a seal on somethin' afterwards. Save yer breath for the business ye came on." },
        { id = "f2", text = "That's a pretty speech, an' ye may take it over tae the King, who's fond o' them. The Senate deals in motions an' ledgers, an' I'm no' moved by fine words." },
      },
    },
    taunt = {
      success = {
        { id = "s1", text = "Ha! Ye've a tongue on ye that'd do well on the Senate floor, where we've been skinnin' each other for three hundred years. I'll grant ye that one, though ye'll no' get another so easy." },
        { id = "s2", text = "There's more spine in that than in half the clans' delegates, an' I mean it kindly. Aye, I can take a jab, so long as there's a point on the end o' it." },
      },
      fail = {
        { id = "f1", text = "Ye'll mind yer tongue before a Senator o' Ironforge, or ye'll find how long the guards can make the walk tae the gates feel. I've been mocked by better, an' they had the votes tae back it." },
        { id = "f2", text = "That was meant tae sting, I suppose, an' it's only shown me what manner o' guest ye are. I'll remember it the next time yer name crosses my desk." },
      },
    },
    intimidate = {
      success = {
        { id = "s1", narr = "He glances toward the throne and lowers his voice.", text = "Easy, now, there's nae call for that in the High Seat. Ye've made yer point, an' I'm no' so proud that I cannae see when a matter's better settled quietly." },
        { id = "s2", text = "I've sat across from Dark Iron envoys who looked at me less hard than that, an' I didnae enjoy them either. Very well, ye have my attention, so say what ye want an' we'll be done." },
      },
      fail = {
        { id = "f1", text = "Are ye threatenin' a Senator in the King's own hall, wi' his guard no' twenty paces off? Ye've more nerve than sense, an' I've a mind tae let them explain the difference." },
        { id = "f2", text = "A Redstone doesnae scare, {g:lad|lass}, we only take notes. Yers is a short one, an' it says ye're no' tae be trusted wi' anythin' that needs a steady head." },
      },
    },
  },
  confides = {
    { id = "cnf_1", text = "The Senate's records on the Dark Iron are kept in a vault below the High Seat, an' half o' them have never been read aloud. Royal Historian Archesonus has a key, an' she'll share wi' anyone who asks proper questions." },
    { id = "cnf_2", text = "There's a Dark Iron family livin' in the Forlorn Cavern that claims tae have fled Thaurissan's folk. The Senate's let them stay, an' I voted against it, an' I watch their door." },
    { id = "cnf_3", text = "The Ironforge Reserve's best companies are at the Thandol Span an' Dun Algaz, no' in the city. If the Dark Iron ever struck at the gates, we'd be holdin' wi' the guard an' the brewers." },
  },
  topics = {
    regard = {
      { id = "rg_1", text = "I think ye're a credit tae the mountain, which I dinnae say often, for I keep a far longer list o' those who aren't. Ye've done Ironforge real service, an' it's in my records." },
      { id = "rg_2", text = "Ye're one o' the few who understands that duty means doin' the dull work as well as the grand. The Senate could use more like ye, an' fewer like some o' my colleagues." },
      { id = "rg_earned", when = { fondness = { best = "earned" } }, text = "Ye've done this city good turns that never made it intae the ledgers, an' I've made sure they did. I'll no' have it said the Senate forgets its friends." },
      { id = "rg_order", when = { alignment = { axis = "order", min = 30 } }, text = "Ye respect the law an' the Senate's place in it, an' that's rarer than gold in these halls. I'd sooner have one o' ye than a dozen heroes who think the rules are for others." },
      { id = "rg_chaos", when = { alignment = { axis = "order", max = -30 } }, text = "Ye've nae respect for procedure, an' I've half a mind tae have ye cited for it. But ye've done the mountain more good than most who follow every rule, an' that galls me." },
    },
    confide = {
      { id = "cf_1", text = "I touch my great-grandfather's memorial stone in the Mystic Ward every mornin' before the Senate sits. He died at the gates in the Dark Iron War, an' I've never let a day pass wi'out sayin' his name." },
      { id = "cf_2", text = "The King signs near anythin' the Senate puts before him, an' I've started readin' every bill twice tae make sure we dinnae put anythin' foolish there. Somebody has tae." },
      { id = "cf_3", text = "The Redstones have sat in the Senate since Madoran's day, an' I'm the first who's ever been called sour tae his face. I take it as a compliment, mostly." },
    },
    trust = {
      { id = "tr_1", text = "Trust Senator Mehr Stonehallow, who's the only other member o' the Senate who reads what he votes on. Trust the King's heart, if no' always his signature." },
      { id = "tr_2", text = "Trust the Mountaineers at the passes, for they see the Dark Iron first an' report true. Trust the Senate's records more than any Senator's memory, mine included." },
      { id = "tr_3", text = "Dinnae trust any Dark Iron, {name}, nae matter how sorry they look. My family's paid that lesson in blood, an' I'll no' see ye pay it too." },
    },
    watchout = {
      { id = "wo_1", text = "Watch the Dark Iron in the Searing Gorge an' the Badlands. They're nae beaten, only waitin', an' they've a long memory an' a longer grudge." },
      { id = "wo_2", text = "Watch the Wildhammer if ye travel tae the Hinterlands. They'll be friendly enough, but they answer tae nae Senate an' nae law but their own." },
      { id = "wo_3", text = "Watch the Senate itself, {name}, if ye've business before it. Half my colleagues will smile at ye an' vote against ye the same afternoon." },
    },
    worries = {
      { id = "wy_1", text = "I worry the Dark Iron will strike while we're squabblin' over the cost o' bread for the refugees. I've said so on the floor, an' been called a scold for it." },
      { id = "wy_2", text = "I worry that the dwarves are scattered too far, Bronzebeard here, Wildhammer in the hills, an' the Dark Iron under the mountain. One people, three roofs, an' nae law tae bind them." },
      { id = "wy_3", text = "I worry I've grown so used tae grumblin' that nobody hears me when I'm right. That's a Senator's worst fear, an' I've been livin' it a while now." },
    },
    hopes = {
      { id = "hp_1", text = "I'd give a great deal tae see the Dark Iron brought tae heel in my lifetime, an' Thaurissan's folk answer for the war they started. My great-grandfather's stone deserves that much." },
      { id = "hp_2", text = "I hope tae see the dwarves under one roof an' one law again, {name}, though I'll likely be dust before it happens. A Senator's allowed his dreams." },
      { id = "hp_3", text = "I'd like the Senate's records tae show, one day, that Barin Redstone was right about somethin' important. I've a few candidates in mind." },
    },
    favor = {
      { id = "fv_1", text = "If ye travel near the Dark Iron's lands, write down what ye see, in plain words wi' dates, an' bring it tae me. The Senate believes reports an' nothin' else." },
      { id = "fv_2", text = "Speak well o' the Senate tae the King when ye see him. He thinks us slow an' stubborn, an' he's right, but we're no' as useless as he believes." },
    },
    friendship = {
      { id = "fr_1", text = "Gladly, {name}, an' I'll have it entered intae the Senate's record if ye like. It'll be the first time anyone's called Barin Redstone a friend on the floor." },
      { id = "fr_2", text = "Aye, a friend, an' one o' very few. Most folk find me hard company, an' they're no' wrong, but ye've stuck wi' me regardless." },
      { id = "fr_order", when = { alignment = { axis = "order", min = 40 } }, text = "A friend, an' a true servant o' the law, which is a rare pairin' these days. I'd stand by ye in any vote, an' I dinnae say that about my own colleagues." },
    },
    never_told = {
      { id = "nt_1", text = "I've never been further from Ironforge than Kharanos, {name}, in all my years. I've voted on wars in lands I've only seen on maps, an' it shames me more than I'd ever say on the floor." },
      { id = "nt_2", text = "My great-grandfather's memorial stone has the wrong date carved on it. He died a day later than it says, holdin' the gate on his own, an' I've never had it mended because I cannae bear tae have a mason shorten his last day." },
    },
    _gated = {
      { id = "gt1", text = "That's no' a matter I'll open tae someone the Senate barely knows. Come back when ye've given me reason tae think it's safe wi' ye." },
      { id = "gt2", text = "Oh, I ken well enough, an' I'll keep it behind my teeth for now. A Senator doesnae hand out the mountain's business tae every stranger who asks." },
    },
    knows = {
      { id = "tp_knows", text = "Every report that reaches the Senate crosses my desk, an' I read them, which is more than some o' my colleagues can say. Ask, an' I'll tell ye what's in them, or what should be." },
    },
    background = { { id = "tp_bg", text = "Redstones have sat in the Senate since Madoran's day, an' we've spent most o' that time sayin' no tae kings. It's a family trade, like smithin', only louder." } },
    advice = { { id = "tp_ad", text = "Put it in writin' an' send it through the proper channels. Ye'd be amazed what gets done that way, an' what doesnae get done the other." } },
    dark_iron = { { id = "tp_darkiron", text = "Traitors, sorcerers an' slaves tae fire, an' the only thing standin' between them an' this hall is the Senate keepin' its nerve.", next = "darkiron" } },
    gnomeregan = { { id = "tp_gnomer", text = "A lost city an' an open bill, an' I'll say no more about it in public.", next = "gnomes" } },
    troggs = { { id = "tp_troggs", text = "They come up wherever we dig too deep, an' Stonehallow's the only one in the Senate who'll fight them himself." } },
    frostmane = { { id = "tp_frost", text = "Trolls in the hills, an' Whitebeard's reports say there are more than last year. I've read them twice." } },
    _none = { { id = "tp_none", text = "That's no' a matter before the Senate. Ask a clerk, or better yet, ask the King; he signs anythin'." } },
    grievance = {
      { id = "gv_1", text = "I've a long list o' everyone who's wronged Ironforge, an' ye've put yer name on it. That's my grievance." },
      { id = "gv_enemy", when = { grudge = "enemy" }, text = "Ye stand in Ironforge wearin' Horde colours. I've written a motion against less, an' I'll write one against ye." },
      { id = "gv_wr", when = { grudge = { worst = "wronged" } }, text = "Ye spoke tae a Senator o' Ironforge like he was a tavern loud-mouth. That goes on the list, in ink." },
      { id = "gv_val", when = { grudge = "values" }, text = "Ye've no respect for the law, an' I've watched ye prove it. Ironforge is a city o' law, whatever the Dark Iron might think." },
    },
    amends = {
      { id = "am_1", text = "Do some good for Ironforge an' let it be recorded. I'll strike yer name off the list when it is." },
      { id = "am_wr", when = { grudge = "wronged" }, text = "Address me properly, as a Senator. Ye'd be surprised how far a proper title goes in this city." },
    },
    spite = {
      { id = "sp_1", text = "Ye're the sort o' trouble the Senate debates for a fortnight an' then forgets. I'll no' forget." },
      { id = "sp_val", when = { grudge = { worst = "values" } }, text = "I think ye'd sell Ironforge tae the Dark Iron for a mug o' ale, an' they'd short ye on the ale." },
    },
  },
  blurts = {
    { id = "bl_1", text = "The King's own daughter is in Shadowforge City wi' Thaurissan, an' the Senate cannae agree she was taken against her will. Ye didnae hear that from me." },
    { id = "bl_2", text = "The Wildhammer are owed Grim Batol, by their reckoning, an' some in the Senate would gladly see them have it back cursed. I am no' one o' them, mind." },
  },
}
