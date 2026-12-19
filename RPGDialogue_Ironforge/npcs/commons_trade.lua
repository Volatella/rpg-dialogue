-- The Commons' trade: the auction house, the general store, the Visitor's Center (guild master, tabards) and the Vault.
-- Voices: bibles/commons_trade.md
local P = RPGDialogueAPI:Pack("rpgd.ironforge")
local TODO_NPC = P.TODO_NPC

-- Auctioneer Redmuse: dwarf auctioneer in the Commons; knows the market's moods.
P:NPC {
  key = "if_redmuse", id = TODO_NPC("Auctioneer Redmuse"), name = "Auctioneer Redmuse",
  bible = "bibles/commons_trade.md", role = "auctioneer", tier = "service",
  communities = { "ironforge" }, temper = { "brisk", "sharp" }, values = { "practical", "honest" },
  notices = { "purse", "lock_shards" },

  impression = {
    first = "She is blunt about prices and kind about nothing else.",
    third = "{name} met Auctioneer Redmuse, who runs bids at the Ironforge auction house.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, one o' my reliable sellers! Yer listings always go up clean an' honest, an' the house remembers that." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Yer deposit's the same as anyone's, but I'll be readin' every line o' yer listings twice, mind." },
    { id = "g_default", text = "Buyin' or sellin'? Either way, mind the deposit, for the house keeps it if yer goods don't move." },
    { id = "g_back", when = { metBefore = true }, text = "Back tae see if yer bids came good? Let's have a look at the ledger, then." },
  },

  notice = {
    { id = "n_rich", cat = "purse", when = { money = { min = 1000000 } },
      text = "Ye're carryin' a heavy purse, by the way ye stand. Spend it slowly here, for the sharp sellers can smell gold from across the Commons." },
    { id = "n_lock_shards", cat = "lock_shards", when = { class = "WARLOCK", carrying = { id = 6265, min = 20 } },
      text = "Ye've a pack full o' soul shards, I can feel the chill o' them from here, an' I'll say now the house'll no' list a single one. I had a buyer swear his bought goods whispered at night, an' those whisper louder than most." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "Now an' again, an' mostly carved by someone who's never heard an element in his life. The buyers cannae tell the difference, an' I'm no' paid tae tell them. If ye ever carved a real one, I'd list it at three times the price an' say so in big letters." } },
      choices = {
        { text = "A real totem isn't for sale, Redmuse.", next = "BACK", reply = "I'd never argue wi' a shaman about what's sacred. But the market'll keep buyin' the fakes until somebody sells the real thing.", fx = { align = { honor = 1 } } },
        { text = "Three times the price? I'll carve you a dozen.", next = "BACK", reply = "Ha, there's a dwarf after my own ledger, an' I'll list them gladly, though the real shamans will be wantin' a word wi' ye.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Peacebloom an' silverleaf sell everywhere, for every alchemist needs them an' dwarves cannae grow a thing under a mountain. What sells best is what's scarce, so a druid who knows where the rare herbs grow could do very well here." } },
      choices = {
        { text = "Herbs belong to whoever finds them, and the market sets the price.", next = "BACK", reply = "That's how the market sees it, an' how I see it too, so bring me what ye find, an' I'll get ye a price that'll make ye smile.", fx = { align = { honor = -1 }, affinity = 1 } },
        { text = "Some groves should never be stripped for a merchant's profit.", next = "BACK", reply = "Could be, an' I'll no' be the one tae strip them, but the alchemists will find them eventually, wi' or without a druid's blessing.", fx = { align = { honor = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Shields, mostly, for a warrior breaks one a month an' never thinks tae buy two. The prices go up every time the troggs come out o' the Gol'Bolar Quarry, an' I'll no' apologise for that." } },
      choices = {
        { text = "I'll pay a fair price and not haggle.", next = "BACK", reply = "Bless ye, for that's the rarest kind o' buyer, an' I'll find ye a good shield at a price that doesnae make ye wince.", fx = { align = { honor = 1 } } },
        { text = "I'll buy cheap when the troggs are quiet, and sell dear.", next = "BACK", reply = "Ha, ye've a trader's head on ye, an' I'll no' report ye, for that's exactly how half the Commons made their fortunes.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Bear pelts from the high snows an' boar hide from Loch Modan, for every leatherworker in Ironforge wants them an' none o' them want tae go out an' get them. A hunter who knows the market can do very well, if he doesnae flood it." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Bear pelts from the high snows an' boar hide from Loch Modan, for every leatherworker in Ironforge wants them. Keep yer {pet} off the counter, mind, for the last one ate a buyer's gloves an' I'm still hearin' about it." },
      },
      choices = {
        { text = "I'll sell what I take, and no more than I need.", next = "BACK", reply = "A hunter wi' manners, an' I'll get ye a good price for it, for there's nothin' the leatherworkers love more than a clean pelt.", fx = { align = { honor = 1 } } },
        { text = "I'll hold my pelts back till the price climbs.", next = "BACK", reply = "Clever, an' ye'll make a few coppers more, but the leatherworkers have long memories, an' they'll remember who made them wait.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Every day, friend, wi' false names an' shill bids an' goods that turn tae lead in the bag. I've caught a few o' the Hidden Circle tryin' tae sell back what they stole from the bidders, an' they didnae enjoy what came after." } },
      choices = {
        { text = "A fair market keeps the city honest. I'll respect it.", next = "BACK", reply = "I'll remember ye said so. The house has a long memory, for those who keep it honest an' those who dinnae.", fx = { align = { honor = 1 } } },
        { text = "A market's a game, Redmuse. Somebody has to win it.", next = "BACK", reply = "Somebody does, an' it's the house, every time, so play fair or play elsewhere, for I've a list o' names I dinnae let bid.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = { { id = "xlock_default", text = "Sell me cloth an' ore an' honest goods, an' we'll get along fine. What I'll no' list again is anythin' like the piece a Stormwind buyer swore talked tae him at night; the King's clerks very nearly shut us down for it." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Last time I sold one, a buyer in Stormwind said it talked tae him at night, an' the King's clerks very nearly shut us down. Yer demon's been eyein' my lots since ye came in, so tell it nothin' here is for its sort, an' bring me cloth an' ore an' honest goods instead." },
      },
      choices = {
        { text = "Fair rules. I'll keep my darker goods out of your house.", next = "BACK", reply = "Thank ye, for the Stonemantles have only just stopped glarin' at me, an' I'd rather no' give them a reason tae start again.", fx = { align = { light = 1 } } },
        { text = "Then the best things will sell somewhere else, at a better price.", next = "BACK", reply = "They might, an' good luck tae them, but I'll no' have another buyer complainin' that his purchase whispers through the night.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "They try, an' I turn half o' them away, for every second chancer in the Wetlands swears his rusty amulet was blessed by Uther himself. If it's really holy, it should go tae the Mystic Ward an' no' tae the highest bidder, an' I'll say so tae the seller's face." } },
      choices = {
        { text = "Holy things shouldn't have a price at all. You're right to refuse.", next = "BACK", reply = "That's my thinkin' too. A blessin' wi' a price tag isnae worth the parchment it's written on.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "If someone wants to pay for a blessing, let the market decide.", next = "BACK", reply = "The market would decide, aye, an' it would decide badly, so I'll keep my house out o' the blessin' trade, thank ye.", fx = { align = { light = -1 } } },
        { text = "Let's talk about the market instead.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Not twice, for I've seen a Silver Hand dwarf take a crooked seller tae the guards by his collar, an' the house backed him. A fair price is the only rule I hold tae as tight as the paladins hold their oaths." } },
      choices = {
        { text = "A fair price is honest dealing. I respect that.", next = "BACK", reply = "Thank ye kindly, an' ye'll always find a fair price in this house, for I've no wish tae be dragged out by my collar.", fx = { align = { honor = 1 } } },
        { text = "Every trader bends the truth. I'd rather just haggle hard.", next = "BACK", reply = "Haggle away, an' I'll enjoy it, but ye'll find the house holds its rule tighter than any dwarf ye've ever bargained wi'.", fx = { align = { honor = -1 } } },
        { text = "Back to the auctions, then.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "Enchanted bits, mostly, an' whatever ye've pulled out o' a dungeon that ye cannae use yerself, because the market's hungry for anythin' that glows. The mages who do well here sell steady an' sell cheap, an' the ones who try tae corner a market learn quick that dwarves outlast them." },
      },
      choices = {
        { text = "Steady and cheap. Sound advice.", next = "BACK", reply = "Ye'll do well by it, for the mages who listen tae me make a tidy livin', an' the others make a lot o' noise.", fx = { align = { order = 1 } } },
        { text = "I'll corner the market anyway, Redmuse.", next = "BACK", reply = "Ye can try, an' I'll watch wi' interest, but the market's cornered more mages than ye'd think, an' it never gives them back.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "A priest. Ye'll be sellin' cloth an' buyin' wands, I expect, for that's what yer sort always does, an' I'll tell ye now that wands are dear this week." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "A paladin. Ye'll be after plate, then, an' heavy plate at that, an' I'll warn ye it goes for a fortune when the Military Ward's recruitin'." },
        { id = "h_default", key = true,
          text = "Redmuse, auctioneer o' the Ironforge house. What ye list wi' me is seen in Stormwind an' Darnassus as well, so if somebody somewhere wants it, they'll find it." },
        { id = "h_evening", when = { timeOfDay = "night" },
          text = "Evenin's the busy time, when the miners an' the adventurers come in at once an' all want tae sell the same ore. Ye'd do better tae list in the mornin', if ye can wait." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" },
          text = "I see ye've been watchin' the bids before ye came over. That's sharp work, an' I'll keep an eye on ye for it." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" },
          text = "Before ye list anythin', I'll tell ye we dinnae sell soul shards or anythin' else that whispers. That's the rule o' the house." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "A warrior. Ye'll be after a better blade, I suppose, an' the house has a few, if ye've the coin." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "Ye've a hunter's bow, eh? The house moves more pelts than any shop in the Commons, an' half o' them come from folk like ye." },
        { id = "h_druidcl", when = { race = "NightElf", class = "DRUID", faction = "Alliance" }, text = "A druid. The kaldorei send fine leather an' herbs through my house from Darnassus, so I know yer people's goods, if no' yer people." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" }, text = "Ye'll be one o' the Mystic Ward's lot, eh? Conjured water fetches nothin' at this house, so dinnae try it, but runecloth an' enchanted bits fetch plenty, if ye've any tae spare." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "Here's a dwarf o' the spirits! I've had folk try tae list Wildhammer charms in my house, but I've never had the genuine article walk up tae the counter." },
      },
      again = {
        { id = "h_again", text = "The ledger's open, an' so's my ear." },
        { id = "h_again2", text = "There's a lull, so make use of it while it lasts." },
      },
      choices = {
        { text = "Let me see the auctions.", next = "BUSINESS" },
        { text = "How does the house work?", next = "how" },
        { text = "Ore must sell well in a city built around a forge.", next = "sells" },
        { text = "Who's the gnome working beside you?", next = "lympkin" },
        { text = "I'm a crafter. What do buyers want from me?", next = "k_craft", when = { profession = { "Blacksmithing", "Engineering", "Alchemy", "Tailoring", "Leatherworking", "Enchanting" } } },
        { text = "People must try to cheat the auction house.", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "Is it true the house won't sell anything that whispers?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "What do warriors buy most at the auction house?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "What pelts sell best at the auction house?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "Does anyone sell holy relics through the house, Redmuse?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Do sellers ever cheat paladins on plate, Redmuse?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Do kaldorei herbs sell well this far from the forest?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "What do mages sell well at the auction house?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "Do totems ever come through the auction house, Redmuse?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Good trading, Redmuse.", next = "END" },
      },
    },

    how = {
      lines = {
        { id = "hw_default", text = "Ye pay a wee deposit tae list, an' ye name a startin' bid an' a buyout if ye like. If it sells, the house takes its cut an' sends ye the rest by post, an' if it doesnae, ye get yer goods back an' the deposit's gone." },
      },
      choices = {
        { text = "Doesn't keeping the deposit on unsold goods seem harsh?", next = "how_deposit" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    how_deposit = {
      lines = {
        { id = "hd_default", text = "Ever seen a single linen scrap listed at a hundred gold? Ye would, every hour, wi'out the deposit, for every fool in the city would try it just tae see. The deposit keeps the hall clear for folk who mean tae trade." },
      },
      choices = {
        { text = "A fair rule keeps a fair market.", next = "BACK", reply = "That's it exactly. The house is only as good as the folk who list in it.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "A rule like that only protects the house.", next = "BACK", reply = "It protects the house, aye, an' the house protects the buyers, so in the end it protects ye, whether ye like it or no'.", fx = { align = { order = -1 } } },
      },
    },

    sells = {
      lines = {
        { id = "se_default", text = "Ore an' bars, always, for there's a forge in the middle o' the city that never cools. After that it's linen an' wool for bandages, an' anythin' that'll help a new adventurer live past Dun Morogh." },
        { id = "se_miner", when = { profession = { "Mining" } },
          text = "Ore, an' ye'll know it better than me, wi' that pick on yer belt. Tin moves faster than copper this season, for the smiths are makin' bronze for the Military Ward." },
      },
      choices = {
        { text = "What does the Military Ward want with so much bronze?", next = "sells_bronze" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    sells_bronze = {
      lines = {
        { id = "sb_default", text = "The Ward's been outfittin' mountaineers for the Loch an' the Wetlands, an' they're short o' everythin' since the Dark Irons took tae raidin' the Thandol Span. I don't ask the quartermasters why; I just watch the prices." },
      },
      choices = {
        { text = "Profiting from a war doesn't sit right with me.", next = "BACK", reply = "I understand it. But the mountaineers need their gear, an' somebody has tae see they get it.", fx = { align = { honor = 1 }, learn = { "dark_iron", "thandol_span" } } },
        { text = "Somebody has to supply the war. Might as well profit.", next = "BACK", reply = "Might as well, aye, an' I'll no' apologise, for the Ward's coin is as good as anyone's an' twice as reliable.", fx = { align = { honor = -1 }, learn = { "dark_iron", "thandol_span" } } },
      },
    },

    lympkin = {
      lines = {
        { id = "ly_default", text = "That's Lympkin, an' she's quicker wi' a sum than any dwarf in this hall, me included. She came up out o' Gnomeregan wi' nothin' but a pencil, an' now most o' the big bids in the Commons cross her ledger." },
      },
      choices = { { text = "I had something else on my mind.", next = "BACK", fx = { learn = { "gnomeregan" } } } },
    },

    k_craft = {
      lines = {
        { id = "kc_default", text = "Buyers want things they can use today, no' things that look grand on a shelf. Make what the new adventurers need, an' price it so they can afford it, an' ye'll sell the lot by the week's end." },
        { id = "kc_ench", when = { profession = { "Enchanting" } },
          text = "Dust an' essences, mostly, for the other enchanters are always short. Ye'd be amazed what folk pay for a pinch o' glowin' powder." },
      },
      choices = {
        { text = "I'd rather price low and sell to everyone.", next = "BACK", reply = "Smart trader! Ye'll sell the lot by sundown, for there's no shortage o' new adventurers wi' empty bags an' full purses.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "I'll price high and wait for the desperate.", next = "BACK", reply = "Ye'll wait a long while, an' some o' them will remember who charged them dear when they were desperate, so mind yer name.", fx = { align = { honor = -1 } } },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I've run bids in the Commons since before the gnomes came, an' I'll run them after the last one's gone home tae Gnomeregan, whenever that is." } },
    advice = { { id = "tp_ad", text = "Never sell the day a new mine opens, for everybody else will be sellin' the same thing." } },
    booty_bay = { { id = "tp_booty_bay", text = "Everythin' that comes up from Booty Bay is a week behind the market an' twice the price. The goblins call it shipping, an' I call it robbery wi' a ledger." } },
    gadgetzan = { { id = "tp_gadgetzan", text = "Gadgetzan's auctioneers will sell tae the Horde an' the Alliance in the same breath, an' they're rich for it. I'll stick tae our own buyers, though I'll watch their prices like a hawk." } },
    scourge = { { id = "tp_scourge", text = "Since the north fell, nobody's buyin' Lordaeron wool an' everybody's buyin' holy water. A plague's bad fer folk an' strange fer trade." } },
    _none = { { id = "tp_none", text = "If it isnae on my ledger, I don't know about it, an' I don't much care." } },
  },
}

-- Auctioneer Lympkin: gnome auctioneer beside Redmuse; quick with sums, a Gnomeregan refugee.
P:NPC {
  key = "if_lympkin", id = TODO_NPC("Auctioneer Lympkin"), name = "Auctioneer Lympkin",
  bible = "bibles/commons_trade.md", role = "auctioneer", tier = "service",
  communities = { "ironforge" }, temper = { "quick" }, values = { "practical", "inventive" },
  notices = { "gnome", "lock_stones" },

  impression = {
    first = "Nobody else can read her gnomish shorthand, and she likes that.",
    third = "{name} met Auctioneer Lympkin, a gnome who keeps the books at the Ironforge auction house.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Oh, splendid, it's you! I've had you filed under preferred clients since your third visit, and my filing is never wrong." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ah, it's you. I've recalculated my opinion of you twice now, and it came out lower both times." },
    { id = "g_default", text = "Hello, hello! Listing, bidding or browsing? I can do all three at once, with a margin of error under two percent, if you talk quickly." },
    { id = "g_back", when = { metBefore = true }, text = "Aha, a returning customer! I've already worked out the three most probable things you're going to ask, so go on and tell me which one it is." },
  },

  notice = {
    { id = "n_gnome", cat = "gnome", when = { race = "Gnome" },
      text = "Oh, another one of us! Which level of the city were you from, before? I was on the third, near the accountancy pumps, though there's not much left of them now." },
    { id = "n_lock_healthstone", cat = "lock_stones", when = { carrying = { 5512, 19004, 19005, 5511, 19006, 19007, 5509, 19008, 19009, 5510, 19010, 19011, 9421, 19012, 19013 } },
      text = "Is that a healthstone poking out of your bag? Lovely green, and I could price it to the copper if the house allowed it, but the house doesn't, and frankly I'd rather not ask where the life inside it came from." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "A puzzle, naturally! The stone talks to you, but you can't show me the mechanism, and I can't measure it with anything I own. Tinker Town's split between those who think it's a resonance effect and those who think you're all simply very good listeners, and I'm keeping a tally of the arguments." } },
      choices = {
        { text = "I'll answer whatever your tinkers ask, and answer it straight.", next = "BACK", reply = "Splendid, they'll have a very long list, and I'll be there taking notes, because data on this subject is extremely scarce.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Let them keep guessing. A little mystery is good for gnomes.", next = "BACK", reply = "Ha, you're probably right, and it keeps them busy, which keeps them out of my ledgers, so I'm entirely in favour.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "I make a note of them, because druids sell herbs and leather and buy almost nothing, which throws my averages off terribly. Still, a seller who never haggles is the sort my ledger likes best." } },
      choices = {
        { text = "Fair trade keeps every people honest, gnome or kaldorei.", next = "BACK", reply = "Exactly so, and I'll put that in my notes, though I'd still like the druids to buy something now and then, for my averages.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "I trade as the forest does, by need rather than ledger.", next = "BACK", reply = "By need, oh, that's a lovely system, very efficient, and I'd adopt it at once if it didn't ruin my entire filing method.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "By breaking things, mostly, and then buying more of them in a hurry, which is the best kind of buying. A warrior back from the Wetlands with a notched axe is worth three bankers to me, and I'm always honest about numbers." } },
      choices = {
        { text = "I'll have my axe mended before I buy another.", next = "BACK", reply = "Very wise, and the smiths will thank you, though I'll miss the hurried buying, which is the best part of my week.", fx = { align = { order = 1 } } },
        { text = "Easier to buy new than wait on a smith.", next = "BACK", reply = "Splendid, that's exactly the sort of customer my ledgers love, and I'll have three new axes listed by morning.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Pelts are up, meat's down, and anything with a claw on it sells to the alchemists by the ounce, and dear. Bring me a good bear hide from Dun Morogh, and I'll have it sold before you've finished your ale." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "And your {pet}'s not for sale, I take it? A pity, for I could get a very good price." },
      },
      choices = {
        { text = "Never. My beast is a companion, not stock.", next = "BACK", reply = "Of course, of course, I didn't mean the beast, only the bear you've killed, so please don't let your companion look at me like that.", fx = { align = { honor = 1 } } },
        { text = "Everything has a price. Let's hear yours.", next = "BACK", reply = "Mine? Oh, I'm not for sale, but my buyout on bear hides is very competitive, so let's start there and see where it goes.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Everything that wouldn't fit in a pocket, and some of what would. A few have bought their own books back at the auction since, at twice the price, and I'd call that the saddest sum I've ever done." } },
      choices = {
        { text = "Then I'll hunt their lost books down and return them freely.", next = "BACK", reply = "That's very generous, and very bad for business, but I suppose the gnomes would thank you, and I'd make a note of it anyway.", fx = { align = { honor = 1 } } },
        { text = "A book belongs to whoever pays for it, Lympkin.", next = "BACK", reply = "By the house rules, it does. I do feel a little sorry for the gnomes buying back their own diaries, though.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = { { id = "xlock_default", text = "It sheltered them, at least, and taught a good many before the troggs came up and the radiation came down. Now they're scattered, and I hear people whisper about them in the Commons, which seems unkind to a refugee." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "It sheltered them, at least, and taught a good many before the troggs came up and the radiation came down. Now they're scattered, and people whisper about them in the Commons, though I'll admit your demon peering at my ledger isn't helping, so perhaps it could peer somewhere else?" },
      },
      choices = {
        { text = "I'll earn their trust. Let the Commons see it.", next = "BACK", reply = "Earn it, then, and the Commons will come round eventually, though you might want to keep your little companion out of the bread line.", fx = { align = { light = 1 } } },
        { text = "Let them whisper. I'd rather be feared than pitied.", next = "BACK", reply = "Feared is a very lonely kind of respect, but I'll note your preference, and I'll try not to whisper about you too loudly.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Oh my, yes, burns and radiation sickness and the coughing that wouldn't stop, and the priests of the Mystic Ward worked through the nights for weeks. Four hundred and twelve gnomes in Tinker Town owe their lungs to some dwarf with a prayer, and I tallied the bandages, so I know." } },
      choices = {
        { text = "Then I'll help where I can. The work isn't over yet.", next = "BACK", reply = "They'll be grateful, because there are still gnomes coughing in Tinker Town who'd never ask for help on their own.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Mending lungs won't take Gnomeregan back. That takes engineers and soldiers.", next = "BACK", reply = "It won't, you're right, but a gnome who can breathe builds a great deal better than one who can't, so it's still worth doing.", fx = { align = { light = -1 } } },
        { text = "Let's talk about prices, Lympkin.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "I'd think a whole company of them could, if the High Tinker would let anyone near the place before he's finished his plans, which he hasn't. Until then, the leper gnomes and the troggs keep Gnomeregan, and I keep a column of numbers I'd rather not add up." } },
      choices = {
        { text = "When the High Tinker calls, I'll answer. Gnomeregan deserves rescuing.", next = "BACK", reply = "Splendid, and I'll put your name in my ledger, under helpful, which is a very short column in my book.", fx = { align = { order = 1 } } },
        { text = "Plans take too long. Someone should go in now, permission or not.", next = "BACK", reply = "Oh dear, that's what the young gnomes say too, and the High Tinker hasn't let them, and I suspect he has his reasons.", fx = { align = { order = -1 } } },
        { text = "Let's leave Gnomeregan be for now.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xrogue_default", text = "Gnomeregan taught me to keep the things that matter where nobody else can read them, and so far nobody's managed it! Half the Commons would love to know who's buying what, and the other half would love to know for how much." },
      },
      choices = {
        { text = "Clever. Your secrets are safe from me.", next = "BACK", reply = "Very kind, and I'll keep my ledger in cipher anyway, purely out of habit and not at all because of you.", fx = { align = { honor = 1 } } },
        { text = "Give me a week. I'll crack it.", next = "BACK", reply = "A week? Oh, you're welcome to try, but I change the cipher every three days, so you'll be cracking a very old ledger.", fx = { align = { honor = -1 } } },
        { text = "I had another question.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "Oh, a priest! You'll want healing potions, I suppose, though I always think your sort shouldn't need them, and then I remember you're the one healing everybody else." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "Ooh, you carry a hammer! I've a ledger column just for hammers and plate, and your sort fills it up faster than anybody." },
        { id = "h_default", key = true,
          text = "Lympkin, auctioneer, and the fastest pencil in the Commons, eleven sums a minute on a good day, if I do say so, which I do. What can I tally for you today?" },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" },
          text = "A mage! You'd be amazed how many Gnomeregan mages sold their books in this very house to pay for a bed in Tinker Town, and I tallied every one." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" },
          text = "Oh my, your fingers are stained like the old Gnomeregan scholars'. Some of the brightest gnomes studied your sort of magic before the fall, you know, so I've stopped being shocked." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "Ah, you're a fighter! Your sort keeps the arms market lively, and I'm grateful, though I'd be more grateful if you broke swords at a steadier rate, because the spikes ruin my averages." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "You've furs and a bow, I see! You'll be selling, not buying, I expect, and I can tell you what anything's worth before you've finished saying what it is." },
        { id = "h_druidcl", when = { race = "NightElf", class = "DRUID", faction = "Alliance" }, text = "Oh, a night elf druid! I've tallied a great many kaldorei goods but very few kaldorei, so I may have to count you twice, just to be sure." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" }, text = "You've quick hands, I see! I keep my ledgers in gnomish shorthand, you know, so there's no use reading them over my shoulder, though I'd be impressed if you tried." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "A dwarf shaman! That's a column I don't have in my ledger, so I'll have to rule a new one, and I do love ruling a new column." },
      },
      again = {
        { id = "h_again", text = "Next question! I've a column waiting, and a column with nothing in it is a terrible waste of good ruled paper." },
        { id = "h_again2", text = "I can listen and carry a column of figures at the same time, so do ask." },
      },
      choices = {
        { text = "Show me what's for sale.", next = "BUSINESS" },
        { text = "How did you come to work here?", next = "how" },
        { text = "You must miss Gnomeregan.", next = "gnomeregan" },
        { text = "How do I price something sensibly?", next = "price" },
        { text = "I lived through the fall of Gnomeregan too.", next = "k_refugee", when = { origin = "gnome_gnomeregan_refugee" } },
        { text = "Did the gnome mages lose much in Gnomeregan's fall?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "So Gnomeregan sheltered people like me.", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "How do warriors keep the arms market lively, Lympkin?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "What are a hunter's goods worth at auction these days?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "Did Gnomeregan's refugees need much healing when they came here?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Do you think a paladin could help win Gnomeregan back?", next = "xapala", when = { class = "PALADIN" } },
        { text = "What does a gnomish auctioneer make of druids, then?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "Your ledgers are in gnomish shorthand. Trouble with thieves?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "What would a gnome make of a dwarf shaman, Lympkin?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Thank you, Lympkin.", next = "END" },
      },
    },

    how = {
      lines = {
        { id = "hw_default", text = "I came up from Gnomeregan with the rest, and Redmuse caught me correcting her sums on the back of a list, four errors in thirty lines. Instead of throwing me out, she gave me a stool, and I've been sitting on it ever since." },
      },
      choices = {
        { text = "That was generous of her.", next = "BACK", fx = { affinity = 1 } },
        { text = "The dwarves seem to treat you fairly here.", next = "how_fair" },
      },
    },
    how_fair = {
      lines = {
        { id = "hf_default", text = "Mostly, yes, and better than we'd any right to expect, turning up with nothing but our troubles. A few grumble that we're taking the Commons over, but they grumble while they buy our gadgets, so I don't mind." },
      },
      choices = {
        { text = "Ironforge owes your people that much as allies.", next = "BACK", reply = "Maybe it does. It's kind to hear somebody say it, when half the Commons would rather we didn't.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "Guests ought to keep their heads down, though.", next = "BACK", reply = "We do, mostly, but it's hard to keep your head down when you're three feet tall and everybody's looking at you anyway.", fx = { align = { honor = -1 }, affinity = -1 } },
      },
    },

    gnomeregan = {
      lines = {
        { id = "gn_default", text = "Every day, though I try to miss it quietly so I don't put the customers off. The troggs came up from below, and our own defenses made the city poison, and Mekgineer Thermaplugg had a hand in it that nobody's ever properly explained." },
      },
      choices = {
        { text = "Will your people take it back?", next = "gnomeregan_back" },
        { text = "Can we turn to something else?", next = "BACK", fx = { learn = { "gnomeregan" } } },
      },
    },
    gnomeregan_back = {
      lines = {
        { id = "gb_default", text = "I believe it, because the alternative is to stop believing, and I'm not built for that. Until then I keep a column in my ledger for things to buy for the new city." },
      },
      choices = {
        { text = "Then I hope that column fills up soon.", next = "BACK", fx = { affinity = 2, learn = { "gnomeregan" } } },
      },
    },

    price = {
      lines = {
        { id = "pr_default", text = "Look at what the same thing sold for this week, not what you wish it sold for, and list a copper or two under the cheapest. It isn't romantic, but it's arithmetic, and arithmetic is the one machine in Ironforge that never jams." },
      },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },

    k_refugee = {
      lines = {
        { id = "kr_default", text = "So you were there, that last week, and you know the smell of the air down there. I'm sorry you do. We don't talk about it much in the Commons, do we, but it's good to see another face that got out." },
      },
      choices = {
        { text = "We'll go back. I'm sure of it.", next = "BACK", fx = { affinity = 2, learn = { "gnomeregan" } } },
        { text = "I try not to look back at all.", next = "BACK", fx = { affinity = 1 } },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I tallied water rates in Gnomeregan, and now I tally bids in Ironforge, which is much the same except nobody drowns if I get it wrong." } },
    advice = { { id = "tp_ad", text = "Write everything down, and then write down where you wrote it, and then cross-reference both, because a figure you can't find is the same as a figure you never had." } },
    _none = { { id = "tp_none", text = "That doesn't add up to anything I know about, I'm afraid, and I've checked the sum twice. Ask Redmuse; she's been here longer." } },
    gadgetzan = { { id = "tp_gadgetzan", text = "Gadgetzan runs the only market that sells to both sides, and it charges both sides for the privilege. I've been trying to work out their commission for a year, and I'm afraid it's simply 'yes'." } },
    booty_bay = { { id = "tp_booty_bay", text = "Booty Bay's prices change with the tide and the mood of the Baron. I keep a column for them in my book, and it's mostly question marks." } },
    everlook = { { id = "tp_everlook", text = "Everlook is a goblin market in the snow, selling furs and frostsaber pelts at prices that would make a miner weep. I wrote to ask how they ship, and they wrote back asking what I'd pay to know." } },
  },
}

-- Bryllia Ironbrand: general goods in the Commons; bread, drink, bags, ammunition.
P:NPC {
  key = "if_bryllia", id = TODO_NPC("Bryllia Ironbrand"), name = "Bryllia Ironbrand",
  bible = "bibles/commons_trade.md", role = "vendor", tier = "service",
  communities = { "ironforge" }, temper = { "warm" }, values = { "practical", "generous" },
  notices = { "kit", "lock_shadow" },

  impression = {
    first = "She looks at every customer as if checking whether they've eaten.",
    third = "{name} met Bryllia Ironbrand, who sells general goods in the Commons of Ironforge.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "There's my favourite! Come here, love, an' let me see if ye've been keepin' yer bags full an' yer belly fuller." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Take yer bread an' yer shot an' go, then. I'll be civil, love, but that's all ye'll get from me." },
    { id = "g_default", text = "Bread, water, bags an' shot, love, an' the bread's fresh this mornin', whatever the baker says." },
    { id = "g_back", when = { metBefore = true }, text = "There ye are again. Have ye been eatin' properly, out there?" },
  },

  notice = {
    { id = "n_kit", cat = "kit", when = { nearlyNaked = true },
      text = "Great stones, where's the rest o' yer clothes? I cannae sell ye armor, but I can sell ye a bag tae carry what's left of it." },
    { id = "n_lock_shadow", cat = "lock_shadow", when = { class = "WARLOCK" },
      text = "Ye've just walked past my bread, love, an' I'd swear the crust went hard as ye passed. I'll sell ye a loaf all the same, but take it from the back o' the basket, for those havenae met ye yet." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "Some mutter when ye pass, an' one or two said they'd no' sell tae anybody practisin' orc magic. But I've seen what a shaman's hands can do for a wounded mountaineer, an' I'll sell tae ye at the same price as anyone, an' they can mutter at me instead." } },
      choices = {
        { text = "Everyone should pay the same, whatever magic they practise.", next = "BACK", reply = "Aye, that's how I see it, love, for bread doesnae care who's eatin' it.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Charge the grumblers double. They'll pay it to feel superior.", next = "BACK", reply = "Ha! That's wicked, love, an' I'll no' do it, though I'll admit it's temptin'.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Thank you. I'll earn the Commons' trust the proper way.", next = "BACK", reply = "Ye'll have it, in time. The Commons are slow tae warm, but they never forget a kindness, nor a fair price paid.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Let them mutter. I don't need the Commons' good opinion.", next = "BACK", reply = "Ye may no' need it, but the Commons are where the bread is, so ye might want a wee bit o' their good opinion come suppertime.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Water, mostly, for even a druid cannae drink snow forever wi'out a sore belly. I'll sell ye what ye need an' trust the forest for the rest, though I'd feel better if ye took a loaf as well." } },
      choices = {
        { text = "Preparation keeps you alive. I'll pack properly this time.", next = "BACK", reply = "Good, that's what I like tae hear, an' I'll put a wee extra loaf in yer bag, I mean, I'll see ye've chosen well.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "The land provides. I'd rather carry as little as I can.", next = "BACK", reply = "Travel light if ye like, but the land doesnae always provide in Dun Morogh, an' I'd rather ye carried a skin o' water than a skin o' regret.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Water, an' a bandage or two, an' bread enough for a day longer than ye think ye'll be out. The ones who come back from Loch Modan half-starved all say the same thing: they thought they'd be home by supper." } },
      choices = {
        { text = "I'll pack for the long road, then.", next = "BACK", reply = "Pack well an' come home fat an' happy, which is the best advertisement I could ask for.", fx = { align = { order = 1 } } },
        { text = "I'll travel light. Hunger keeps me sharp.", next = "BACK", reply = "Sharp, aye, an' hungry, an' then dead, so take an extra loaf, an' tell yerself it's for the beast if ye must.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Arrows too, mind, for the elves an' the humans who come through, though the dwarves buy the shot by the sackful. Ye'd no' believe how many hunters leave Ironforge wi' a fine rifle an' nothin' tae put in it." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "That I do, an' arrows besides, though the dwarves buy the shot by the sackful. An' a wee bit o' meat for yer {pet}, if ye like, for a hungry beast is a cranky beast, same as a hungry dwarf." },
      },
      choices = {
        { text = "I'll buy enough for me and leave some for others.", next = "BACK", reply = "That's very kind, an' the next hunter will thank ye, for there's nothin' worse than an empty quiver in the Wetlands.", fx = { align = { honor = 1 } } },
        { text = "I'll buy you out before anyone else can.", next = "BACK", reply = "Ha, ye could try, but I've a cellar full, an' I'll no' let ye clear the shelves just tae sell it back tae the others.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Twice, an' both times the guards caught a gnome who'd been paid tae carry the bag. The thief himself was long gone, an' that's what galls me, the cowardice o' it." } },
      choices = {
        { text = "Using a gnome to take the blame is low. I'd never.", next = "BACK", reply = "Thank ye, for that's what galls me most, an' I'll trust ye a wee bit more for sayin' it, though I'll still watch my bags.", fx = { align = { honor = 1 } } },
        { text = "The thief was clever, Bryllia. You have to give him that.", next = "BACK", reply = "Clever, aye, an' cowardly, which is the worst sort o' clever, so I'll give him nothin' but a kick if I ever catch him.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Ye can, an' it fills the belly, but there's no taste tae it, an' everyone in the Commons knows it. Conjured bread is for the road, an' Ironforge bread is for livin', so buy a loaf an' see." } },
      choices = {
        { text = "You're right, Bryllia. Proper bread supports proper bakers.", next = "BACK", reply = "Thank ye kindly, an' I'll see ye get the best loaf in the basket, for a mage who supports the bakers is a mage worth feedin'.", fx = { align = { order = 1 } } },
        { text = "Conjured bread keeps me free of anyone's shop, Bryllia.", next = "BACK", reply = "Free, aye, an' hungry for taste, so ye'll be back eventually, an' I'll have a warm loaf waitin' when ye are.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Somebody wi' sense an' a full waterskin, which is usually me, for priests who come through here forget tae eat, the lot o' them. The Light, or Elune, or whatever ye pray tae, will mend a broken arm, but it'll no' fill an empty belly, an' I'll stake my shop on that." } },
      choices = {
        { text = "A healer's duty is to others first. My belly can wait.", next = "BACK", reply = "Noble, aye, but foolish, for a healer on an empty belly faints at the worst moment, so eat somethin' before ye go.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "You're right. A healer who starves heals nobody. I'll eat first.", next = "BACK", reply = "That's sense. I'll see ye've somethin' tae eat on the road, for the Light helps those who help themselves tae bread.", fx = { align = { light = -1 } } },
        { text = "Let me see your wares, Bryllia.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Even more than the warriors, I'd say, though they're more polite about it an' they always pay. One o' the Silver Hand lads from the Mystic Ward buys half my bread every week an' gives it away in the Forlorn Cavern, so I've stopped askin' why." } },
      choices = {
        { text = "Feeding the poor is a paladin's work. I'd do the same.", next = "BACK", reply = "Bless ye, for that's what the Silver Hand lad says, an' he's the best customer I have, so ye're in fine company.", fx = { align = { light = 1 } } },
        { text = "Charity's fine, but the Cavern folk should earn their bread.", next = "BACK", reply = "Some o' them do, an' some o' them cannae, an' I'll no' be the one tellin' them which is which, so I'll keep sellin' bread.", fx = { align = { light = -1 } } },
        { text = "Back to the shopping, then.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "I couldnae say, but I've seen an imp make off wi' a whole loaf from my counter, so somethin' must happen tae it. Buy yerself some proper food an' keep it in yer own pack, for ye look like ye need it more than it does." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "I couldnae say, but yer demon's starin' at my bread right now, an' I've seen an imp make off wi' a whole loaf from this counter, so somethin' must happen tae it. Buy yerself some proper food an' keep it in yer own pack, for ye look like ye need it more than that thing does." },
      },
      choices = {
        { text = "Thank you. I'll look after myself better.", next = "BACK", reply = "Good. I'll find ye a loaf too heavy for a wee thief tae carry. I've learned that lesson the hard way.", fx = { align = { light = 1 } } },
        { text = "My little companion eats what it likes, Bryllia.", next = "BACK", reply = "Then it'll eat it from yer pack an' no' my counter, love, or I'll be chargin' ye for every loaf that walks off on its own.", fx = { align = { light = -1 } } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "A priest! Ye'll want water, plenty o' it, for I've seen yer sort pray yerselves dry out in Loch Modan an' fall over wi' nobody left tae heal the healer." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "Look at all that plate! Ye'll be needin' more food than ye think, for all that plate's heavy, an' I've never met one o' yer lot who could walk past my bread." },
        { id = "h_default", key = true,
          text = "Bryllia Ironbrand, general goods, an' I've everythin' an adventurer forgets tae pack. Ye'd be surprised how many brave souls march off tae Loch Modan wi'out a drop o' water." },
        { id = "h_hunter", when = { class = "HUNTER" },
          text = "Bryllia Ironbrand, general goods, an' I've shot an' arrows by the box, so ye needn't run all the way tae the Military Ward. Keep yer quiver full, for a hunter wi' an empty one is just a person wi' a pet." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" },
          text = "I count my stock twice when one o' your kind walks in, an' I'll no' apologise for it, though I'll still sell ye bread." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" },
          text = "Ye carry a staff, so ye'll want water an' bread an' never think ye'll run out. Ye will, an' that's why I keep the good stuff by the door." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "A warrior! Ye'll want food an' water before ye want anythin' else, for an empty stomach drops a shield faster than any trogg." },
        { id = "h_druidcl", when = { race = "NightElf", class = "DRUID", faction = "Alliance" }, text = "Ye're a druid, an' a night elf too. Have ye eaten? Ye kaldorei are all so tall an' thin that I worry a Dun Morogh wind will carry ye off." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" }, text = "Pale as milk, an' cold hands besides. Have ye eaten anythin' today, or does that wee beastie at yer heel get all the bread?" },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "Ye've a totem on yer back, have ye? Ye'll be wantin' somethin' tae carve totems from, I expect, an' I've only got kindlin', but ye're welcome tae look." },
      },
      again = {
        { id = "h_again", text = "Anythin' else, love? There's a queue behind ye." },
        { id = "h_again2", text = "Have ye eaten today, love? Ye look peaky tae me. Still, what's on yer mind?" },
      },
      choices = {
        { text = "Let me see your wares.", next = "BUSINESS" },
        { text = "What should a new adventurer carry?", next = "carry" },
        { text = "Your stock must come from all over Khaz Modan.", next = "stock" },
        { text = "The Commons must be full of gossip today.", next = "gossip" },
        { text = "I'd guess rogues have robbed you before, Bryllia.", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "Can't a mage simply conjure what they need?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "What should a warrior carry that most forget, Bryllia?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "Do you stock shot for a hunter's rifle, Bryllia?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "Who looks after the healers, Bryllia?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Paladins seem to eat like ogres, Bryllia.", next = "xapala", when = { class = "PALADIN" } },
        { text = "Do you stock anything for travellers who live off the land?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "Does what follows me eat bread too, Bryllia?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "Do folk in the Commons mind selling to a shaman, Bryllia?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "That's all, thank you.", next = "END" },
      },
    },

    carry = {
      lines = {
        { id = "ca_default", text = "Water first, for ye'll faint before ye starve, an' then bread, an' then the biggest bag ye can afford. After that, a flint an' some wood, for Dun Morogh's cold at night, an' a fire'll save yer life more often than a sword will." },
      },
      choices = {
        { text = "More than a sword? Surely not.", next = "carry_sword" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    carry_sword = {
      lines = {
        { id = "cs_default", text = "Ye can run from a wolf, love, but ye cannae run from the snow. Half the adventurers who come back from Chill Breeze Valley wi'out a fire leave a few toes behind them." },
      },
      choices = {
        { text = "I'll take a fire over a sword, then.", next = "BACK", reply = "Good! A fire has saved more adventurers in Dun Morogh than any sword, an' it doesnae need sharpenin'.", fx = { align = { order = 1 }, trait = { cautious = 1 } } },
        { text = "I'll take my chances with the sword.", next = "BACK", reply = "Then take a blanket wi' yer chances, love, for the snow doesnae care how sharp yer blade is when it comes down at night.", fx = { align = { order = -1 }, trait = { brave = 1 } } },
      },
    },

    stock = {
      lines = {
        { id = "st_default", text = "Bread from the bakers in Kharanos, water from the springs under the mountain, an' bags from the gnomes in Tinker Town, who stitch better than they've any right tae. The shot comes from the Great Forge, still warm, some days." },
      },
      choices = {
        { text = "So the gnomes stitch bags as well.", next = "stock_gnomes" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    stock_gnomes = {
      lines = {
        { id = "sg_default", text = "They do now, for a gnome wi' no city tae tinker in will tinker wi' anythin', thread included. I'll not complain, for their bags hold more than they look like they should, an' nobody can tell me why." },
      },
      choices = { { text = "I would rather hear about something else.", next = "BACK", fx = { learn = { "gnomeregan" } } } },
    },

    gossip = {
      lines = {
        { id = "go_default", text = "The Thunderbrews have a new ale they won't let anyone taste, the Military Ward's buyin' every crate o' bandages I have, an' Redmuse at the auction house says tin's dearer than she's ever seen it." },
      },
      choices = {
        { text = "Who's using up all the Ward's bandages?", next = "gossip_ward" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    gossip_ward = {
      lines = {
        { id = "gw_default", text = "The Dark Irons have been raidin' the Thandol Span, an' the Dragonmaw are thick in the Wetlands. My cousin's boy is a mountaineer in Menethil, an' I send him a bag o' biscuits every time a gryphon goes west." },
      },
      choices = {
        { text = "He's lucky to have you.", next = "BACK", fx = { affinity = 2, learn = { "dark_iron", "dragonmaw" } } },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I've kept this counter thirty years, an' my mother kept it before me, an' neither of us ever let an adventurer leave hungry." } },
    advice = { { id = "tp_ad", text = "Eat when ye sit down tae rest, an' drink before ye're thirsty. It's no' complicated, but ye'd be amazed." } },
    scourge = { { id = "tp_scourge", text = "I've had refugees from Lordaeron at this counter wi' nothin' but the clothes on their backs, an' I fed them what I could. The plague took their homes, an' they still said thank ye." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "The Faire sells food on sticks, an' half o' it's no' food at all, an' I'd thank ye no' tae eat it. Come back here fer a proper loaf after." } },
    theramore = { { id = "tp_theramore", text = "Theramore buys our bread by the barrel, I'm told, for Lady Jaina feeds soldiers an' refugees both. I'm glad tae think somethin' o' mine is keepin' somebody warm across the sea." } },
    _none = { { id = "tp_none", text = "I sell bread, love, no' answers. Try the Library in the Hall o' Explorers." } },
  },
}

-- Jondor Steelbrow: guild master in the Visitor's Center; forms guilds and designs crests.
P:NPC {
  key = "if_jondor", id = TODO_NPC("Jondor Steelbrow"), name = "Jondor Steelbrow",
  bible = "bibles/commons_trade.md", role = "vendor", tier = "service",
  communities = { "ironforge" }, temper = { "jovial" }, values = { "loyal", "friendly" },
  notices = { "status", "lock_soulstone" },

  impression = {
    first = "He sizes up every visitor as a possible guild master.",
    third = "{name} met Jondor Steelbrow, the guild master of Ironforge's Visitor's Center.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, one o' my founders! I've had nae complaints about yer company, an' in this job that's as rare as mithril." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "If ye've come tae register another guild, I'll want every name spelled out an' signed, for I've heard what ye're like." },
    { id = "g_default", text = "Ye've the look o' someone who could lead a company, friend. Come tae start a guild?" },
    { id = "g_back", when = { metBefore = true }, text = "Here's my founder! Found yer fellows yet, or are ye still collectin' names?" },
  },

  notice = {
    { id = "n_tabard", cat = "status", when = { tabard = true },
      text = "That's a tabard on yer back, so ye've a guild already. Good, for I like tae see a crest out in the world instead o' sittin' in my ledger." },
    { id = "n_lock_soulstone", cat = "lock_soulstone", when = { aura = { 20707, 20762, 20763, 20764, 20765 } },
      text = "Someone's bound yer soul intae a stone, I can see it hangin' on ye like a second shadow. A guild charter's a bindin' too, mind, but at least ours lets ye walk away from it if ye've a mind." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "Aye, if ye paid the fee an' chose a name I could spell. The Senate's old families would grumble that I'd given good Ironforge ink tae Wildhammer mystics, an' they'd grumble at me in the Commons, where everyone could hear. I'd write it anyway, for the book's for anyone wi' coin an' a crest." } },
      choices = {
        { text = "A charter should mean every member truly stands together.", next = "BACK", reply = "Every member, aye, an' it's why I make every founder sign in person.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Pad the charter with names. Nobody checks who's really in it.", next = "BACK", reply = "I check, friend, an' I've struck off more padded charters than ye'd believe.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Then we'll register properly, fee, crest and all.", next = "BACK", reply = "Grand! I'll write it in my best hand, so the old families have somethin' handsome tae grumble at.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "The earth doesn't need a guild charter, Jondor.", next = "BACK", reply = "Aye, but the Senate does, an' they'll want tae know who ye are when ye come marchin' through the Commons in matchin' cloaks.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Welcome an' wanted, for a guild that can heal, fight an' scout wi' one member is a guild that saves on rations. I've seen dwarves an' kaldorei march under one crest, an' they argued the whole way an' never once broke." } },
      choices = {
        { text = "A guild is a sworn bond. I'd stand by it to the end.", next = "BACK", reply = "A sworn bond, now that's a guild talkin'! I'll write that in the charter if ye like, for a guild that keeps its bonds is a guild that lasts.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "I'd join while it suits me, and leave when it doesn't.", next = "BACK", reply = "Then ye'll be one o' many, an' I'll no' scold ye, but the guilds that last are the ones whose members dinnae leave when it rains.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Some do, for they're used tae holdin' a line an' keepin' others behind it. The best guilds I've written had a warrior who'd stand in a doorway an' let the rest get out, an' the worst had one who charged in first an' left them all behind." } },
      choices = {
        { text = "I'd stand in the doorway. That's what a warrior's for.", next = "BACK", reply = "Every guild needs a warrior like that. I'll make sure the guild master knows it when ye sign up.", fx = { align = { order = 1 } } },
        { text = "I'd charge in first. Someone has to lead the way.", next = "BACK", reply = "Aye, someone does, an' I'll write ye down as the first through the door, but mind ye leave a few behind tae hold it.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Small ones, mostly, for hunters like their own company an' their beasts' better than anyone else's. I wrote one last month called the Riflemen o' the High Snows, an' every one o' them brought a ram tae the signin'." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Small ones, mostly, for hunters like their own company an' their beasts' better than anyone else's. Ye'd want yer {pet} on the crest, I'd wager, an' Lyesa would stitch it well enough tae fool its own mother." },
      },
      choices = {
        { text = "A guild makes a hunter stronger, beasts and all.", next = "BACK", reply = "Aye, that it does. A hunter wi' friends an' a beast is a hunter who comes home wi' both.", fx = { align = { order = 1 } } },
        { text = "I'd rather hunt alone than share the spoils.", next = "BACK", reply = "Plenty o' hunters feel the same, but I'll keep a page open for ye in case ye change yer mind.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Shadows o' this an' Daggers o' that, mostly, an' one lad who wanted tae call his lot the Hidden Circle until I told him it was taken. I'll write down any honest name ye like, but I'll no' register a gang o' cutpurses under the King's seal." } },
      choices = {
        { text = "A guild should keep its oath to the city it's founded in.", next = "BACK", reply = "I'll write that in yer charter if ye like. The Senate likes a guild that keeps its promises.", fx = { align = { order = 1 } } },
        { text = "A name's a name, Jondor. What we do is our affair.", next = "BACK", reply = "Yer affair, aye, but the guards will want tae know what that affair is, so choose a name that doesnae make them curious.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = { { id = "xlock_default", text = "They wanted a crest wi' a burnin' eye, an' the whole Commons asked if the Legion had come back. They settled on a black candle after a week o' shoutin', an' folk calmed down, which is what a good crest should help them do." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "They wanted a crest wi' a burnin' eye, an' the whole Commons asked if the Legion had come back, an' wi' yer demon starin' at my sketches I'm wonderin' the same myself. They settled on a black candle after a week o' shoutin', an' folk calmed down, which is more than I can say for my nerves this minute." },
      },
      choices = {
        { text = "A crest should reassure folk. I'll choose something modest.", next = "BACK", reply = "That's sense, an' the Commons will thank ye for it, for they've only just stopped lookin' over their shoulders after the last one.", fx = { align = { light = 1 } } },
        { text = "The burning eye was honest. Let them be frightened.", next = "BACK", reply = "Honest, aye, but I'll no' be writin' it in my book. Take yer burnin' eye elsewhere.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Plenty, for a band o' healers that goes tae Loch Modan or the Wetlands together brings back more soldiers than it buries. I'll write ye down if ye like, but pick a name wi' some spine in it, an' none o' this 'Gentle Hands' business." } },
      choices = {
        { text = "A gentle name for gentle work. I'll keep the soft names.", next = "BACK", reply = "Gentle an' true, then. A healers' guild wi' a soft name has never lacked for friends in a hard place.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "A guild of healers should sound like it could fight, too.", next = "BACK", reply = "Ha, there's sense in that, an' I'll find ye a name that sounds like it could swing a mace, if ye ever need it to.", fx = { align = { light = -1 } } },
        { text = "Something else about guilds, Jondor.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Somethin' about protectin' the weak an' standin' by yer brothers, mostly, an' I write it on the page beside the name, for they get cross if I don't. I've seen two o' those guilds break up over who said the oath wrong, so I'd keep it short." } },
      choices = {
        { text = "An oath sworn together should be kept together, word for word.", next = "BACK", reply = "Word for word, then. I'd rather no' see another pair o' paladins fightin' over a comma.", fx = { align = { honor = 1 } } },
        { text = "Fight over words? The deeds matter. I'd keep it loose.", next = "BACK", reply = "I'll write it loose, but dinnae come back here complainin' when yer brothers argue over what it means.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else, Jondor?", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "Some o' the best, for they're used tae keepin' a great many things in their heads at once, an' a guild's mostly that. The trouble is they forget the warriors need feedin' too, so if ye start one, put a dwarf in charge o' the supper." },
      },
      choices = {
        { text = "I'd lead fairly and see everyone fed.", next = "BACK", reply = "Fed warriors are loyal warriors, an' I'll write ye down as guild master on the strength o' that alone.", fx = { align = { order = 1 } } },
        { text = "A guild should follow the cleverest. That's me.", next = "BACK", reply = "Ha, every mage says that, an' every guild that follows one ends up very well read an' very hungry, so mind the rations.", fx = { align = { order = -1 } } },
        { text = "I have another question for you, then.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "A priest wantin' a guild! Every guild needs a healer, an' I've written a few just for priests, though they're always too polite tae pick a proper name." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "Och, ye're a paladin! I've written down more paladin guilds than I can count, an' every one o' them swears an oath at the founding, whether I ask for it or no'." },
        { id = "h_default", key = true,
          text = "Jondor Steelbrow, guild master for the Visitor's Center. Every guild that marches out o' Ironforge has its name written in my book first, an' I've written some grand ones." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" },
          text = "A rogue wantin' tae found a guild, is it? Ye'll be surprised how many do, an' ye'll be less surprised at the names they pick." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" },
          text = "I've written a guild o' yer sort into the book before, an' it caused a fair bit o' grumblin' at the Visitor's Center. I'll write yours too, but mind what ye call it." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "Ye've a shield arm on ye! Every good guild needs a warrior at the front, an' I've written a hundred names wi' a shield on the crest." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "Ye keep a beast at heel! I've a soft spot for hunters' guilds, for they always pick the grandest names an' the strangest crests." },
        { id = "h_druidcl", when = { race = "NightElf", class = "DRUID", faction = "Alliance" }, text = "A kaldorei druid! I've written a few o' yer people's names in my book, an' they always want their guild named after a tree." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" }, text = "Ah, ye're a spellcaster! Many a fine guild was started by a mage wi' a head for plannin', an' I'd wager ye've a name for one already." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "Ye talk tae the rocks! I've written guilds o' paladins an' guilds o' hunters, but never a guild o' dwarves who talk tae the rocks. Give it time, an' I'll be writin' one." },
      },
      again = {
        { id = "h_again", text = "Runnin' a company o' friends is half the joy o' life. Is there more ye'd know of it?" },
        { id = "h_again2", text = "Guilds are my favourite subject, friend, so keep the questions comin'." },
      },
      choices = {
        { text = "I'd like to see about a guild.", next = "BUSINESS" },
        { text = "How does someone form a guild?", next = "form" },
        { text = "Why would anyone bother with a guild?", next = "why" },
        { text = "A good guild name must be hard to find.", next = "names" },
        { text = "What sort of names do rogues pick for their guilds?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "What became of the folk who used to meet below the city?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "Do warriors make good guild leaders, Jondor?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "What sort of guilds do hunters start, Jondor?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "Guilds of priests must do some good out there.", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "What oath do the paladin guilds swear, Jondor?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Would a druid be welcome in a dwarven guild?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "Do mages make good guild masters, Jondor?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "Would you register a guild of dwarven shamans, Jondor?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Thank you, Jondor.", next = "END" },
      },
    },

    form = {
      lines = {
        { id = "fo_default", text = "Ye buy a charter from me, an' then ye go round an' get enough folk tae sign it who mean tae stand wi' ye. Bring it back full, an' I write ye in the book, an' after that ye can come back for a crest." },
      },
      choices = {
        { text = "What if the signers don't mean it?", next = "form_mean" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    form_mean = {
      lines = {
        { id = "fm_default", text = "Then ye'll find out the first time it rains, which is the usual way. A guild that's only names on paper falls apart in a month, an' I've seen a hundred go that way." },
      },
      choices = {
        { text = "A guild needs rules, then, and someone to enforce them.", next = "BACK", reply = "I'll write the rules in the charter, an' ye'll be the one enforcin' them, so choose them carefully.", fx = { align = { order = 1 } } },
        { text = "A guild needs friends, not rules.", next = "BACK", reply = "Friends are the heart o' it, aye, but even friends need tae know who's carryin' the bread, so a rule or two never hurt.", fx = { align = { order = -1 }, affinity = 1 } },
      },
    },

    why = {
      lines = {
        { id = "wh_default", text = "Blackrock Mountain, lad, that's why. It takes a dozen friends who trust each other tae walk in there an' come out again, an' a guild's how ye find that dozen. One adventurer can clear a trogg den, an' not much more." },
      },
      choices = { { text = "I had something else on my mind.", next = "BACK", fx = { learn = { "dark_iron" } } } },
    },

    names = {
      lines = {
        { id = "na_default", text = "Somethin' ye'll be proud tae shout across a battlefield, an' no' embarrassed tae say tae yer mother. I once had a band o' gnomes try tae register a name that was mostly numbers, an' I had tae send them away." },
      },
      choices = {
        { text = "What was wrong with numbers?", next = "names_gnomes" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    names_gnomes = {
      lines = {
        { id = "ng_default", text = "Nothin', except nobody could shout it. They came back the next week as somethin' wi' a cog in it, an' they're still goin', so I suppose it worked out." },
      },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I fought in the Second War wi' a company that had no name an' no crest, an' I've thought ever since that we'd have held together better wi' both." } },
    advice = { { id = "tp_ad", text = "Choose yer officers for their patience, no' their swordarms." } },
    gurubashi_arena = { { id = "tp_gurubashi_arena", text = "Guilds that fight together come back from the Gurubashi Arena wi' scars an' stories, an' sometimes wi' fewer members. A good band shares the gold an' the bandages alike." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "The Faire's a fine place tae recruit, for anybody who'll ride that great wheel will follow ye intae a dungeon. Bring a banner an' a stout voice." } },
    blackrock_spire = { { id = "tp_blackrock_spire", text = "The big guilds talk o' Blackrock Spire like it's a proving ground, an' it is. I've registered a dozen bands that went in an' come out wi' half their names." } },
    _none = { { id = "tp_none", text = "That's no' guild business, friend, so I couldnae tell ye." } },
  },
}

-- Lyesa Steelbrow: tabard vendor in the Visitor's Center; proud of a well-made crest.
P:NPC {
  key = "if_lyesa", id = TODO_NPC("Lyesa Steelbrow"), name = "Lyesa Steelbrow",
  bible = "bibles/commons_trade.md", role = "vendor", tier = "service",
  communities = { "ironforge" }, temper = { "brisk", "proud" }, values = { "proud", "practical" },
  notices = { "status", "lock_armor" },

  impression = {
    first = "She has an opinion on every crest ever stitched.",
    third = "{name} met Lyesa Steelbrow, who sells tabards in Ironforge's Visitor's Center.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ye're back! I still think yer guild's colors are the finest I've stitched this season, an' I've told half the Commons so." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "I'll sell ye a tabard, for the colors are yer guild's an' no' yer own. Dinnae expect me tae admire them on ye." },
    { id = "g_default", text = "Lookin' for a tabard? I've the guild's colors here, if yer guild's registered wi' Jondor at the next counter." },
    { id = "g_back", when = { metBefore = true }, text = "Ye're back. Has yer guild settled on its colors yet, or are they still arguin'?" },
  },

  notice = {
    { id = "n_tabard", cat = "status", when = { tabard = true },
      text = "Let me see that tabard. The stitchin' on the crest's no' bad at all, though I'd have used a heavier thread at the border." },
    { id = "n_lock_armor", cat = "lock_armor", when = { class = "WARLOCK", aura = { 687, 696, 706, 1086, 11733, 11734, 11735 } },
      text = "That's demon hide ye're wearin', an' it shifts on ye like it's still tryin' tae crawl back where it came from. I'll stitch ye a tabard tae go over it, an' I'll charge ye no more, but I'll no' be the one tae measure ye." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "I've been thinkin' on it since ye walked up! An anvil, for Ironforge, wi' a flame an' a wave an' a gust round it, so nobody could say ye'd forgotten where ye came from. The Wildhammers would want a gryphon on it, I expect, but I'd fight them on that." } },
      choices = {
        { text = "A tabard should only be worn by those who've earned the colors.", next = "BACK", reply = "Exactly so, for a crest's a promise, an' I'll no' stitch one for a liar.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Wear whatever colors open doors. A crest is just cloth.", next = "BACK", reply = "Just cloth? I'll thank ye no' tae say that where my needles can hear ye.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "The anvil first. I'm Ironforge before I'm anything else.", next = "BACK", reply = "That's what I hoped tae hear from a {g:son|daughter} o' the mountain! I'll put the anvil front an' centre, wi' the elements round it like a crown.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Put the gryphon on it. The Wildhammers kept the old ways alive.", next = "BACK", reply = "Ha, the old families will choke on their ale, an' I'll love every minute o' it, so a gryphon it is, wings an' all.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "A single leaf on a field o' night blue, simple an' true, for I think yer people say more wi' less. Dwarves want hammers an' anvils on everythin', an' I'm a wee bit tired o' stitchin' anvils." } },
      choices = {
        { text = "Keep it simple. A crest should tell the truth about its wearer.", next = "BACK", reply = "That's my thinkin' too. I'll make ye somethin' that looks like the night sky itself.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "Make it grand. Folk judge you by the colors you wear.", next = "BACK", reply = "Grand it is, then, an' I'll put a stag an' a moon an' a tree on it, though I'll be sorry tae lose that wee leaf.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "A shield or an axe, if ye're plain about it, but I always say a crest should tell the truth about who wears it. The best warrior's tabard I ever made was a hammer over a broken trogg club, an' the dwarf who wore it had earned every stitch." } },
      choices = {
        { text = "Stitch me something plain. Deeds speak louder than crests.", next = "BACK", reply = "Plain an' strong it is. I've always said the best warriors need the least on their chests.", fx = { align = { honor = 1 } } },
        { text = "Make it grand. The troggs should fear my colours.", next = "BACK", reply = "Ha, then I'll stitch ye a hammer the size o' a trogg, an' they'll see ye comin' from the far side o' the quarry.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Browns an' greys for the hills, white for the high snows, an' green if ye're bound for the Wetlands, though the mud'll make it brown soon enough. I made one for a dwarf hunter once wi' her ram stitched on the front, an' she cried when she saw it." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Browns an' greys for the hills, white for the high snows, an' green if ye're bound for the Wetlands. An' I could put yer {pet} on a crest, if ye'd like, for I've stitched bears an' wolves an' one very difficult owl." },
      },
      choices = {
        { text = "Put my beast on it, not my kills.", next = "BACK", reply = "Och, what a lovely thought, an' I'll stitch it wi' care, for a hunter who puts their beast on their tabard is a hunter worth their salt.", fx = { align = { honor = 1 } } },
        { text = "Stitch my best trophy on it, big and proud.", next = "BACK", reply = "Big an' proud, eh? Well, I'll stitch it, but it'll take me a week, so mind ye dinnae get eaten by the next one before then.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Only the once, an' he was very apologetic, but he'd been practisin' his fireball in a crowd. I stitch them tae last, but cloth is cloth, an' I'd thank ye tae practise in the Mystic Ward." } },
      choices = {
        { text = "I'll practise where it's safe, Lyesa. You have my word.", next = "BACK", reply = "Thank ye! I've only just got the scorch marks out o' the last batch.", fx = { align = { order = 1 } } },
        { text = "A mage who never practises in a crowd never learns control.", next = "BACK", reply = "Mebbe, but my tabards are no' a trainin' ground. Practise in a crowd somewhere else.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Skulls I'll do, an' flames, for every guild's got those, but I'll no' stitch a sigil from the pit onto good Ironforge cloth. I had a lass ask me once, an' she couldnae tell me what it meant, which was worse." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Skulls I'll do, an' flames, but I'll no' stitch a demon's sigil onto good Ironforge cloth, so tell yer {pet} tae keep its eyes off my bolts, for it's lookin' like it's choosin' one. A lass asked me once, an' she couldnae tell me what the sigil meant, an' I'd wager that thing could, which is worse." },
      },
      choices = {
        { text = "Then I'll ask for nothing you'd be ashamed of.", next = "BACK", reply = "In that case, I'll stitch ye somethin' fine. Good taste in yer line o' work is rarer than ye'd think in this city.", fx = { align = { light = 1 } } },
        { text = "The sigil was only thread, Lyesa. You'd be well paid for it.", next = "BACK", reply = "Paid or no', it's my thread an' my name on the hem, an' I'll no' have it on anythin' that makes good folk cross the street.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Some think so, an' they come in wantin' plain grey wi' naught on it, which I'll make, though it breaks my heart a wee bit. Others want a sun or a moon or a hand, an' I'll stitch those too, for a crest that says what ye believe is no' pride, it's honesty." } },
      choices = {
        { text = "Plain grey suits a servant of the faith. Pride has no place.", next = "BACK", reply = "The finest plain grey ye ever saw, then, though I might sneak a wee bit o' silver intae the stitchin'.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Let the crest shine. Faith shouldn't be hidden.", next = "BACK", reply = "Ha, that's what I like tae hear, an' I'll make ye a sun so bright the troggs will think the dawn's come early.", fx = { align = { order = -1 } } },
        { text = "Show me your tabards, Lyesa.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "A few, for the dwarves who came home from Lordaeron an' wanted the old colours, though I had tae work from a sketch some old knight drew in the Stonefire Tavern. I got the hand wrong the first time, an' he made me unpick every stitch." } },
      choices = {
        { text = "He was right to. The colours deserve to be done properly.", next = "BACK", reply = "He was. That old knight cried when he saw the finished tabard, an' so did I.", fx = { align = { honor = 1 } } },
        { text = "A crest is only cloth. Nobody bleeds for a tabard.", next = "BACK", reply = "Many a dwarf has bled under one, though, an' I'll no' have ye say it so lightly in my shop, paladin.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else, Lyesa.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xrogue_default", text = "Somethin' plain an' dark wi' no beast on it at all, for I think a rogue's colours ought tae say they'd rather no' be noticed. Mind ye, I've stitched daggers an' skulls for young ones who wanted everyone tae know, an' they were sorry soon enough." },
      },
      choices = {
        { text = "Plain and dark suits me fine.", next = "BACK", reply = "Then plain an' dark it is, an' I'll make it so plain that ye'll vanish in a crowd before ye've finished payin'.", fx = { align = { order = 1 } } },
        { text = "I'd want daggers. Let them know.", next = "BACK", reply = "Daggers it is, then, but dinnae be surprised when the guards take a second look at ye every time ye pass.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "Ye've a priest's robes on! I've a lovely white an' gold for a priest's guild, though I'll warn ye it shows every speck o' mud from here tae Thelsamar." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "Ye swing a hammer, then! I'll stitch ye a hammer or a sun or a gauntlet, an' I'll stitch it so it'll still be there when the Dark Irons have finished hittin' it." },
        { id = "h_default", key = true,
          text = "Lyesa Steelbrow, tabards. Once Jondor's written yer guild in his book an' ye've chosen a crest, I make the tabards tae match, an' I make them tae last." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" },
          text = "A mage! I've a lovely blue that would suit yer guild's tabard, an' I promise it won't catch if ye set somethin' alight beside it." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" },
          text = "I'll make ye a tabard, but I'll no' stitch in anythin' I'd be ashamed for my mother tae see, an' ye've the look o' someone who'd ask." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "Look at that shield arm! Ye'll want a tabard that'll take a blow an' still look proud, an' I make the only ones in the Commons that will." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "Ye wear leathers an' a bow, eh? Ye'll want somethin' muted, I'd guess, for there's no sense stalkin' a bear in a bright red tabard." },
        { id = "h_druidcl", when = { race = "NightElf", class = "DRUID", faction = "Alliance" }, text = "Ye're a kaldorei druid, is it? I've stitched a good few crests for kaldorei guilds, an' they're terrible fussy about the exact shade o' green." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" }, text = "Ye've quick fingers, have ye? Ye'll be wantin' a tabard ye can take off quick, I imagine, an' I'll no' ask why." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "A shaman! I'd love tae make ye a tabard, though I'm no' sure what colours the elements prefer. Earth's brown, I suppose, but fire's a bonny red." },
      },
      again = {
        { id = "h_again", text = "Crests an' colours are my whole trade, so I've plenty more tae tell." },
        { id = "h_again2", text = "I've a hem tae finish, but I can listen while I sew." },
      },
      choices = {
        { text = "Let me see your tabards.", next = "BUSINESS" },
        { text = "What's the point of a guild tabard?", next = "why" },
        { text = "What makes a good crest?", next = "crest" },
        { text = "You must be kin to Jondor.", next = "kin" },
        { text = "Do mages often set your tabards alight?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "What sort of sigil would you refuse to stitch, Lyesa?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "What crest would you stitch for a warrior's tabard?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "What colours would suit a hunter's tabard, Lyesa?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "Should a priest's tabard be plain, Lyesa?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Have you made tabards for the Silver Hand, Lyesa?", next = "xapala", when = { class = "PALADIN" } },
        { text = "What crest would you stitch for a druid like me?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "What crest would you stitch for a rogue, Lyesa?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "What crest would you give a dwarf shaman, Lyesa?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Good day, Lyesa.", next = "END" },
      },
    },

    why = {
      lines = {
        { id = "wh_default", text = "So that when ye're in the thick o' a fight in some dark cavern, ye can tell yer friends from everyone else at a glance. Pride's part of it too, I'll admit, but mostly it's so ye don't stab the wrong dwarf." },
      },
      choices = {
        { text = "Wearing your colors openly is honest.", next = "BACK", reply = "It is. There's nothin' braver than walkin' about wi' yer friends' colours on yer chest.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "Wearing colors makes you a target.", next = "BACK", reply = "I'll no' deny it, but colours also tell yer friends where ye are, an' I've always thought that was the better trade.", fx = { align = { honor = -1 } } },
      },
    },

    crest = {
      lines = {
        { id = "cr_default", text = "A simple one, that ye can recognize across a hall. The worst I ever stitched had a gryphon, an anvil, two axes an' a moon on it, an' from ten paces it looked like a pie somebody had sat on." },
      },
      choices = {
        { text = "I hope you told them so.", next = "crest_tell" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    crest_tell = {
      lines = {
        { id = "ct_default", text = "I did, an' they paid for the tabards anyway an' wore them wi' pride, which taught me somethin'. A crest's no' mine tae judge once it's on someone's back, so now I only say my piece once." },
      },
      choices = { { text = "Can we turn to something else?", next = "BACK", fx = { affinity = 1 } } },
    },

    kin = {
      lines = {
        { id = "ki_default", text = "Everyone asks that, since we share a name an' a counter. There are a great many Steelbrows in Ironforge, an' I'll leave ye tae guess how many o' them are cousins tae how many others." },
      },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I learned stitchin' from my grandmother, who made banners for the Bronzebeard clan's soldiers in the Second War." } },
    advice = { { id = "tp_ad", text = "Wash a tabard in cold water, never hot, or the crest'll run." } },
    wildhammer = { { id = "tp_wildhammer", text = "Wildhammer colors are all blues an' greens an' feathers, an' they wear them on their skin besides. I'd never get them intae a tabard, but I'd dearly love tae try." } },
    silver_hand = { { id = "tp_silver_hand", text = "The Silver Hand's tabard was the finest ever stitched, silver on blue an' a hand in mail. I've a sample in the back, an' nobody asks for it now, more's the pity." } },
    scarlet_crusade = { { id = "tp_scarlet_crusade", text = "Red an' white an' far too much gold thread, an' I'll no' make one for anybody. A tabard should say who ye are, an' theirs says only who they hate." } },
    _none = { { id = "tp_none", text = "I couldnae tell ye about that. I know thread an' crests, an' that's all I claim." } },
  },
}

-- Soleil Stonemantle: banker in the Vault of Ironforge; one of the Stonemantle bankers.
P:NPC {
  key = "if_soleil", id = TODO_NPC("Soleil Stonemantle"), name = "Soleil Stonemantle",
  bible = "bibles/commons_trade.md", role = "banker", tier = "service",
  communities = { "ironforge" }, temper = { "calm" }, values = { "dutiful", "honest" },
  notices = { "purse", "lock_soulstone" },

  impression = {
    first = "She seems to regard the vault's door as a personal friend.",
    third = "{name} met Soleil Stonemantle, a banker in the Vault of Ironforge.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Welcome back tae the Vault. I always know yer business before ye say it, an' I do like a customer who's that easy tae serve." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Yer box is where ye left it, an' the guards are where I left them, so let's keep this short an' proper." },
    { id = "g_default", text = "Welcome tae the Vault o' Ironforge. Yer things are just where ye left them, I promise ye." },
    { id = "g_back", when = { metBefore = true }, text = "Welcome back. Nothin's been touched since yer last visit, no' even by me." },
  },

  notice = {
    { id = "n_poor", cat = "purse", when = { money = { max = 100 } },
      text = "Ye've barely a copper tae yer name, by the sound o' that purse. The vault keeps goods as well as gold, mind, so ye needn't be rich tae use it." },
    { id = "n_lock_soulstone", cat = "lock_soulstone", when = { carrying = { 5232, 16892, 16893, 16895, 16896 } },
      text = "Ye've a soulstone in yer pack, an' I'd ask ye no' tae deposit it here. The Vault's kept everythin' my family was ever handed, but we've never once kept a soul, an' I'd like tae leave it that way." },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "I'd sooner it didnae, an' my family's been arguin' about it since dwarves started listenin'. My uncles want the vaults lined wi' somethin' the earth cannae hear through, but my mother says if the mountain wanted our gold, it would never have let us dig it out." } },
      choices = {
        { text = "I'd never pry into the Vault. Your trust is safe with me.", next = "BACK", reply = "Thank ye. The Vault's been safe for generations, an' my family would like it tae stay that way.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "If the stone tells me, that's the stone's business.", next = "BACK", reply = "Then I'll ask ye tae tell the stone tae mind its own business, for my family's kept those secrets longer than ye've been alive.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "That's their business an' no' mine tae say, for the Stonemantles have never told one customer what another keeps. I'll only say that some o' yer people keep very old things here, an' they visit them like old friends." } },
      choices = {
        { text = "Discretion is a good rule. Keep their secrets well.", next = "BACK", reply = "I will. Discretion is the only thing a Stonemantle has ever truly sold.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "If it's kaldorei history, my people have a right to see it.", next = "BACK", reply = "Perhaps they do, but ye'll have tae take that up wi' the families. The Vault keeps its own counsel.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Plenty, for a warrior owns more steel than he can carry at once. I've a vault full o' spare shields for a mountaineer at Thelsamar, an' he's never once come back for one." } },
      choices = {
        { text = "The Vault's the place for it. I trust your door.", next = "BACK", reply = "Thank ye kindly, an' yer steel will be waitin' for ye, polished an' safe, whenever ye come back from the road.", fx = { align = { order = 1 } } },
        { text = "I keep my steel on my back, where I can reach it.", next = "BACK", reply = "Suit yerself. But a warrior's back can only carry so much, an' the Vault never gets tired.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Some do, an' the ones who cure them first are welcome. I once had a bear hide in here that smelled so badly the whole row had tae be aired out, an' the Stonemantles have long memories." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Some do, an' the ones who cure them first are welcome, for the Stonemantles have long memories about smells. No beasts past the counter, if ye please, though yer {pet} looks better behaved than most o' my customers." },
      },
      choices = {
        { text = "I'll cure every hide before it comes near your vault.", next = "BACK", reply = "The whole row thanks ye. I've only just stopped dreamin' about that bear hide.", fx = { align = { order = 1 } } },
        { text = "A pelt's a pelt. It'll keep fine as it is.", next = "BACK", reply = "It'll keep, aye, an' it'll stink, an' then I'll be airin' out the whole row again, so cure it first, I beg ye.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Many have tried, an' none have managed it, for the Vault was cut into the mountain by dwarves who knew a thing or two about thieves. The last fellow got as far as the second door an' then asked tae be let out, which we did, intae the guards' arms." } },
      choices = {
        { text = "I'd never rob a bank that keeps honest folk's savings.", next = "BACK", reply = "Good. The honest folk would be very cross, an' the empty Vault would be very difficult tae explain.", fx = { align = { honor = 1 } } },
        { text = "Every vault has a weakness. Nobody's found this one's yet.", next = "BACK", reply = "An' nobody will, I'd wager, but ye're welcome tae keep lookin', so long as ye look from the right side o' the door.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Old ones, set by the Stonemantles' own mages long before Gnomeregan fell, an' renewed by the gnomes since. I'll no' tell ye more than that, but I'll tell ye the last mage who tested them woke up in the Commons." } },
      choices = {
        { text = "Good. Wards like that protect honest savings.", next = "BACK", reply = "They do. An honest mage is the best friend a vault could have.", fx = { align = { order = 1 } } },
        { text = "Wards are puzzles, and I'd enjoy testing those someday.", next = "BACK", reply = "Someday, maybe, but no' today, an' no' in my vault, for the last mage who tested them is still apologisin' tae my family.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Letters, mostly, an' books, an' now an' again a relic somebody's family wants kept safer than any chapel can keep it. I don't ask what they are, for the Stonemantles never ask, though one box hums at night, an' I'd take it kindly if its owner came back for it." } },
      choices = {
        { text = "A relic belongs in a chapel, where people can pray before it.", next = "BACK", reply = "Perhaps it does. But some families would rather keep their faith safe than on show.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Better locked in the Vault than stolen from a chapel.", next = "BACK", reply = "That's my thinkin' too, an' the families who bring them here say the same, so I'll keep them safe until they're wanted.", fx = { align = { light = -1 } } },
        { text = "Let's talk about my vault instead.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Once, durin' the Second War, when the city feared the Horde might reach the gates, an' my grandmother kept the ledgers by candlelight wi' a Silver Hand dwarf at the door. Nobody came, but she said she never slept so sound in her life." } },
      choices = {
        { text = "Guarding what others trust you with is honourable work.", next = "BACK", reply = "My grandmother would have agreed, for she kept those ledgers safe wi' nothin' but a candle an' a paladin at the door.", fx = { align = { honor = 1 } } },
        { text = "Guarding gold is a guard's job. A paladin has better work.", next = "BACK", reply = "Ye'd think so, but my grandmother would tell ye that paladin saved more than gold that night, an' she'd never forget his name.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else, Soleil?", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Anythin' that breathes, whispers or tries tae open its own box, an' I've had all three in my time. My family's kept the Vault for generations, an' this door's never once been opened from the inside, an' it'll no' start on my watch." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Anythin' that breathes, whispers or tries tae open its own box, an' I'm lookin' at somethin' right now that could likely manage all three. My family's kept the Vault for generations, an' this door's never once been opened from the inside, so yer demon waits on the public side o' the counter where my guards can see it." },
      },
      choices = {
        { text = "Fair rules. I'll keep my things quiet.", next = "BACK", reply = "Thank ye, for my family's kept the Vault quiet for generations, an' I'd like tae keep it that way for a few more.", fx = { align = { order = 1 } } },
        { text = "A whispering box would liven the place up.", next = "BACK", reply = "Liven it, aye, an' empty it, for the last whisperin' box had three dwarves fleein' the Vault before lunch.", fx = { align = { order = -1 } } },
        { text = "I had another question.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "A priest. Ye'll be keepin' a holy book or two in the Vault, I expect, an' I'll keep them dry for ye, as the Stonemantles keep everythin'." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "The Light rides on yer shoulders. The guards at the door stand a wee bit straighter when one o' yer sort comes in, an' I can't say I mind." },
        { id = "h_default", key = true,
          text = "Soleil Stonemantle, at yer service. The Stonemantles have kept the Vault o' Ironforge longer than anyone can remember, an' we've never lost so much as a button." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" },
          text = "The Vault's guards have seen ye, rogue, an' they've seen the way ye looked at the doors. I'd look at them less, if I were you." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" },
          text = "Mages are welcome here, but I'll ask ye no' tae blink yerself past the counter. It's been tried, an' the Vault has wards o' its own." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "A warrior. Ye'll be wantin' a safe place for yer spare axe, I expect, an' there's none safer than the Vault." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "I smell pelts on ye, hunter. Ye'll be after a place tae keep yer pelts, I imagine, though I'd ask ye tae cure them first." },
        { id = "h_druidcl", when = { race = "NightElf", class = "DRUID", faction = "Alliance" }, text = "A druid at the Vault. Ye kaldorei keep yer treasures in groves, I'm told, an' I confess I've never understood how ye lock a tree." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" }, text = "The Vault keeps all sorts, so I'll keep yours too, though by the look o' ye I'll ask ye no' tae deposit anythin' that breathes." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "Ye've the spirits about ye. I'll ask ye kindly no' tae ask the stone what's in the Vault, for the Stonemantles have kept it quiet this long." },
      },
      again = {
        { id = "h_again", text = "Is there anythin' else about the Vault ye'd like tae know?" },
        { id = "h_again2", text = "Discretion is part o' the service, so put yer question how ye like." },
      },
      choices = {
        { text = "I need my vault.", next = "BUSINESS" },
        { text = "How safe is the Vault, really?", next = "safe" },
        { text = "Every banker here seems to be a Stonemantle.", next = "family" },
        { text = "Can I store things in Stormwind as well?", next = "stormwind" },
        { text = "Someone must have tried to rob the Vault.", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "What wards does the Vault have?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "Do warriors keep much in the Vault, Soleil?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "Do hunters really store pelts in the Vault?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "What do priests keep in the Vault, Soleil?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Have paladins ever defended the Vault, Soleil?", next = "xapala", when = { class = "PALADIN" } },
        { text = "What do the kaldorei keep in your vault, Soleil?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "What would you refuse to keep in the Vault?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "Would the stone tell me what's in the Vault, Soleil?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Thank you, Soleil.", next = "END" },
      },
    },

    safe = {
      lines = {
        { id = "sa_default", text = "The Vault's cut intae the deep rock o' the mountain, behind doors the Great Forge itself would struggle tae melt. Nobody's ever broken in, though now an' then a Dark Iron spy gets caught tryin', an' the guards enjoy that very much." },
      },
      choices = {
        { text = "What happens to the spies?", next = "safe_spies" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    safe_spies = {
      lines = {
        { id = "ss_default", text = "They go tae the guards, an' after that I don't ask, for a banker who asks too many questions soon has too many answers. I'm told the Military Ward has a few quiet rooms." },
      },
      choices = {
        { text = "Spies deserve whatever they get.", next = "BACK", reply = "Maybe they do. I'll no' ask, though, for a banker who knows too much soon finds she's no longer trusted.", fx = { align = { light = -1 }, learn = { "dark_iron" } } },
        { text = "I hope they're treated justly, spies or not.", next = "BACK", reply = "As do I, an' I'll say so tae the guards if I'm asked, for even a spy deserves a fair hearin' before the quiet rooms.", fx = { align = { light = 1 }, learn = { "dark_iron" } } },
      },
    },

    family = {
      lines = {
        { id = "fa_default", text = "No' all, but a good many. Barnum an' Bailey stand at the counters beside me, an' there's always another cousin learnin' the ledgers in the back room." },
      },
      choices = {
        { text = "Working with family must get tiresome.", next = "family_tired" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    family_tired = {
      lines = {
        { id = "ft_default", text = "Sometimes, aye, but ye always know who tae trust wi' the keys. Barnum hums while he counts, which I've learned tae bear, the way ye learn tae bear the cold in Dun Morogh." },
      },
      choices = { { text = "Let me take this in another direction.", next = "BACK", fx = { affinity = 1 } } },
    },

    stormwind = {
      lines = {
        { id = "sw_default", text = "Ye can, an' it's the same vault. The bankers o' the Alliance cities keep one ledger between them, so what ye leave here ye can take out in Stormwind or Darnassus, an' don't ask me how, for that's a secret o' the trade." },
      },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I was born above the Vault, near enough, an' I've counted coins since I could count." } },
    advice = { { id = "tp_ad", text = "Leave what ye don't need wi' us before ye go somewhere ye might not come back from." } },
    booty_bay = { { id = "tp_booty_bay", text = "The goblins keep their bank in Booty Bay, an' it's said tae have more locks than walls. I'd love tae see the door, though I'm sure ours is better." } },
    gadgetzan = { { id = "tp_gadgetzan", text = "Goblin banks will keep yer gold for ye an' charge for the keepin', an' charge again for the remindin'. Our vault has never sent a customer a bill for remembering their name." } },
    magni = { { id = "tp_magni", text = "The King's own treasury rests beneath us, an' the King never once asks what's in it, which I find very restful. He trusts the vault, an' the vault returns the favour." } },
    _none = { { id = "tp_none", text = "That's no' somethin' the Vault keeps a record of, more's the pity." } },
  },
}
