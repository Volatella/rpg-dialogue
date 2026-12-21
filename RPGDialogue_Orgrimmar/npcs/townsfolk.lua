-- Orgrimmar's working people: the bank, the auction house, the wind riders and the kennels,
-- the Valley of Honor's crafters, and the officer who walks the Valley of Strength.
-- None of them gives a quest or has much to say in the game. Voice: bibles/townsfolk.md
local P = RPGDialogueAPI:Pack("rpgd.orgrimmar")
local TODO_NPC = P.TODO_NPC

---------------------------------------------------------------------------
-- Valley of Strength
---------------------------------------------------------------------------

-- Karus: a banker who remembers when orcs owned nothing worth locking up.
P:NPC {
  key = "karus", id = TODO_NPC("Karus"), name = "Karus", title = "Banker",
  bible = "bibles/townsfolk.md", role = "banker", tier = "service",
  communities = { "orgrimmar" }, temper = { "dry" }, values = { "practical", "honest" },
  impression = {
    first = "He remembers when no orc owned anything worth locking up.",
    third = "{name} met Karus, a banker of Orgrimmar who keeps the Horde's vaults and remembers the camps that came before them.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Your vault is where you left it, friend, and so is everything in it, as always." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Your vault is where you left it, {class}, and I've counted everything in it." },
    { id = "g_hi", text = "Your vault is where you left it, {class}, and so is everything in it, because I'd know if a single coin of yours went missing." },
    { id = "g_back", when = { metBefore = true }, text = "The vault opens for you once more. Put it in or take it out, and I'll write it down either way. If it's another sack of murloc eyes, though, I'm charging you for the smell." },
    { id = "g_goblin", when = { race = "Goblin" }, text = "A goblin at an orc's counter. Count it twice if you like, but you'll find I counted it three times." },
  },

  notice = {
    { id = "n_lock_shards", cat = "lock_shards", when = { class = "WARLOCK", carrying = { id = 6265, min = 15 } },
      text = "You've a bag full of soul shards, by the cold coming off it. Leave them in your vault if you like, but I'll be putting them at the back, where I can't hear them hum." },
  },
  start = "hello",
  nodes = {
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "The bank trusts the ledger. In the camps the Silver Hand counted us like stock, and now an orc counts gold for whoever walks in, even a knight of the Light. I'd call that progress, and I write it down." } },
      choices = {
        { text = "Fair dealing for everyone is the right way.", next = "BACK", reply = "The ledger agrees with you. A peon's copper and a chieftain's gold go in the same column here.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Your ledger matters less than what I do.", next = "BACK", reply = "I've heard that before, but the ledger outlasts us all. I'll write down what you do, too.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xhpriest = {
      big = true,
      lines = { { id = "xhpriest_default", text = "Prayer beads, old letters and the odd relic they won't say a word about, mostly. The Forsaken bring things from Lordaeron that still smell of incense, and the trolls bring masks I'd rather not look at twice. I lock it all away the same and ask no questions." } },
      choices = {
        { text = "A banker who asks no questions keeps an honest trade.", next = "BACK", reply = "Keeps the customers coming, too. I lock it all away and forget it.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Some of those relics deserve a few questions.", next = "BACK", reply = "Some do, and I've wondered myself. But a banker who asks questions loses his customers.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Plenty, though most come in with packs full of blunted blades and broken shields they can't bear to throw away. I keep them safe all the same, because a grunt's first axe means something to him, even when it's bent." } },
      choices = {
        { text = "A warrior honours his old gear. I keep mine.", next = "BACK", reply = "I'll keep it oiled and safe at the back of the vault. Plenty of grunts come asking for their first axe years later.", fx = { align = { order = 1 } } },
        { text = "Sentiment is dead weight. I'd sell the lot.", next = "BACK", reply = "Then sell it, but don't come back crying when you want it again. Most do.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "I take anything that fits, though I'd thank you to clean it first. One hunter left a whole kodo horn with me last summer, and the grunts at the door still talk about the stink, so tan your hides before they reach my counter." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "I take anything that fits, though I'd thank you to tan your hides before they reach my counter. And no, your {pet} can't come into the vault with you, because the last one chewed through a strongbox." },
      },
      choices = {
        { text = "I'll tan every hide properly. Waste insults the beast.", next = "BACK", reply = "My grunts will thank you for that. The last hunter brought me hides so ragged we used them to plug the vault draughts.", fx = { align = { honor = 1 } } },
        { text = "Hides are coin. I'll sell them raw and quick.", next = "BACK", reply = "Then sell them, but not to me. I don't want another kodo horn.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "I doubt they do, and the orcs who listen to them seem to keep less of it and sleep better for it. In the camps we couldn't own a copper, and now we lock up chests of it, so perhaps the spirits are right to laugh at us." } },
      choices = {
        { text = "Gold kept in good order serves the Horde well.", next = "BACK", reply = "To keep it that way, I count every vault twice before the lamps go out.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Hoarded gold is just another chain, like the camps.", next = "BACK", reply = "Maybe it is, and I've thought it myself on long nights. But it's a chain we chose, at least.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xrogue_default", text = "Not once. I've watched plenty of quick fingers walk past my counter. The vaults of Orgrimmar are cut into the mountain, and the grunts at the door have orders that don't involve asking questions." },
      },
      choices = {
        { text = "Good. A bank should be safe for all of the Horde.", next = "BACK", reply = "It is safe for all of it, tauren and troll and Forsaken alike, and nobody has ever robbed this vault while I've held the keys.", fx = { align = { honor = 1 } } },
        { text = "Every vault has a weakness. Someone will find it.", next = "BACK", reply = "Then they'll find the grunts at my door first, and the grunts are bored. Shall I tell them you offered to test it?", fx = { align = { honor = -1 } } },
        { text = "Has anyone ever tried to rob you?", next = "rob" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "The Warchief doesn't like wards he can't see, and neither do I. Iron, stone and grunts who don't drink on duty have served this bank well enough, and they'll go on serving it." },
      },
      choices = {
        { text = "Iron and stone, then. I'll not argue with a banker.", next = "BACK", reply = "You'd be the first this week. Most visitors want to lecture me about runes.", fx = { align = { order = 1 } } },
        { text = "Wards would serve you better than tired grunts.", next = "BACK", reply = "The Warchief wouldn't trust wards he can't see, and neither would I. Grunts and iron it is, as it's always been.", fx = { align = { order = -1 } } },
        { text = "How can every bank reach the same vault?", next = "vault" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Every druid I've met keeps a little, though they're shy about it, and it's mostly seeds and herbs they swear can't be bought anywhere else. I keep their chests by the cool wall, because one summer I opened a chest and found it full of sprouts and a very fat beetle." } },
      choices = {
        { text = "A sensible druid plans for lean seasons, like any good banker.", next = "BACK", reply = "Exactly, and I respect it. Your seeds are safe by the cool wall.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "The land provides. A druid shouldn't hoard anything at all.", next = "BACK", reply = "Suits me. I'll have more room in my vault, and you can explain to the land why you're hungry come winter.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xwarlock = {
      big = true,
      lines = {
        { id = "xwarlock_default", text = "The camps taught us what happens when orcs hand their will to something else, and I won't forget it. But the Warchief lets you serve, so I'll keep your vault as well as anyone's, as long as nothing in it scratches at the door." },
        { id = "xwarlock_demon", when = { pet = { type = "Demon" } }, text = "I think the camps taught us what happens when orcs hand their will to something else, and I see one of those somethings leaning on my counter. The Warchief lets you serve, so I'll keep your vault as well as anyone's, but your servant stays out on the street while I do it." },
      },
      choices = {
        { text = "What I wield serves the Horde, Karus, and nothing else.", next = "BACK", reply = "Your vault is as welcome here as anyone's. I was in the camps too, friend, and I won't forget what that power did to us.", fx = { align = { order = 1 } } },
        { text = "What I keep in my vault is my own business.", next = "BACK", reply = "Your own, as long as it doesn't scratch at the lid at night. The last warlock's box kept my clerks up half a season.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A Forsaken paladin. I've seen stranger deposits, but not many stranger depositors. Your vault is your own, whatever you pray to." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest at my counter. Your kind don't deposit much, I find, though you come back for your coin more often than most." },
        { id = "h_default", key = true, text = "Karus, of the bank of Orgrimmar. Whatever you leave with me stays locked away until you come for it, and you can reach the same vault from any bank in the Horde. In the camps my father owned a chain and a bowl, so I like keeping what orcs own now." },
        { id = "h_orc", when = { race = "Orc" }, text = "When we were in the camps, the only thing an orc could own was his anger. Now look at us, queuing for our own vaults like merchants. Your vault is ready, {g:brother|sister}." },
        { id = "h_rich", when = { money = { min = 1000000 } }, text = "You carry more gold than most warbands ever saw. Leave some of it with me before a Kolkar cuts your purse off your belt in the Barrens." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "Spirit-talkers seldom visit the vaults. Your kind give back to the earth what they take from it, and my depositors never give anything back to anyone." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Horde" }, text = "A druid at the vaults. Your kind carry less than anyone who walks in here, so I'll wager you've come for gold and not to leave any." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" }, text = "A warrior with full packs, I see. Leave the spare axes with me, because nobody ever won a fight carrying three of them." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" }, text = "You'll have hides and teeth to stow, hunter, I expect. They go in the back vault, where the smell won't trouble anyone." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Horde" }, text = "Your vault's ready, though I'll ask you not to store anything in it that whispers. You know the sort of thing I mean." },
      },
      again = {
        { id = "h_again", text = "Something else, or shall I open the vault?" },
        { id = "h_again2", text = "The ledger can wait a moment, though not a long one." },
      },
      choices = {
        { text = "What do priests usually leave in your vaults, Karus?", next = "xhpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "The spirits can't care much about gold, Karus.", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "Does a druid need a bank at all, Karus?", next = "xdruid", when = { class = "DRUID", faction = "Horde" } },
        { text = "Open my vault, please.", next = "BUSINESS" },
        { text = "How can every bank reach the same vault?", next = "vault" },
        { text = "What do orcs keep in a bank?", next = "keep" },
        { text = "Someone must have tried to rob you before.", next = "rob" },
        { text = "Ever lost a deposit to someone with quick fingers, Karus?", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "A mage could guard your vaults with wards, Karus.", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "Warriors can't bank much, Karus.", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "Do you take a hunter's trophies in the vault, Karus?", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde" } },
        { text = "What do you make of folk who keep dark company, Karus?", next = "xwarlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "Does the Horde's bank trust a paladin, Karus?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "Nothing today, Karus.", next = "END" },
      },
    },
    vault = {
      lines = { { id = "v_default", text = "Couriers, ledgers and a lot of trust between bankers who've never met. The goblins worked out most of it, and they'd want me to add that they charge for the idea." } },
      choices = {
        { text = "I wouldn't trust goblins with that much.", next = "vault_goblins" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    vault_goblins = {
      lines = { { id = "vg_default", text = "I trust their greed, which is steadier than most people's honour. A goblin who steals from a vault loses every vault after it, and they all know that arithmetic." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    keep = {
      lines = { { id = "k_default", text = "Less gold than you'd guess. Mostly it's things they can't carry and won't sell: a father's axe, a clan banner from before the camps, letters from a cousin at Hammerfall." } },
      choices = {
        { text = "Keepsakes are worth guarding.", next = "BACK", reply = "I guard them as if they were gold, more carefully sometimes. A clan banner can't be earned twice.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Sentiment is dead weight in a war.", next = "BACK", reply = "Dead weight, you say. A grunt with nothing to come home to doesn't fight as hard. I'll keep them.", fx = { align = { honor = -1 } } },
        { text = "What do you keep here yourself?", next = "keep_own" },
      },
    },
    keep_own = {
      lines = { { id = "ko_default", text = "The chain from the internment camp at Durnholde, which a guard struck off my ankle the day the Warchief freed us. I take it out once a year and look at it, and then I put it back." } },
      choices = {
        { text = "I'm glad you're free of it.", next = "BACK", fx = { affinity = 2 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    rob = {
      lines = { { id = "r_default", text = "A rogue tried it once, all shadows and soft boots. He didn't count on the grunts at the door, who aren't clever, but who are very, very large." } },
      choices = {
        { text = "What happened to him?", next = "rob_after" },
        { text = "I'd never try it.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    rob_after = {
      lines = { { id = "ra_default", text = "He spent a season hauling stone for the city walls. He hauls crates in the Drag now, and I hear he hasn't lifted a single purse since." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
  },

  topics = {
    trade = { { id = "tp_trade", text = "Bring it to me if you want it safe, or take it to the auction house if you want it gone." } },
    thrall = { { id = "tp_thrall", text = "The Warchief told me once that a people who can lock up their wealth are a people who expect to live. I keep this vault for his sake, and I keep it well." } },
    internment = { { id = "tp_internment", text = "In the camps, no orc owned anything, not even a name. Now they bring me gold and heirlooms, and every time I lock one away I remember that." } },
    booty_bay = { { id = "tp_booty_bay", text = "Booty Bay's got a bank too, run by goblins who'll take your gold whether you're Horde or Alliance. I'd never let an enemy deposit here, but I respect a good ledger." } },
    steamwheedle = { { id = "tp_steamwheedle", text = "The Cartel's banks are neutral, which means they'll hold your gold and your enemy's in the same vault. That's not how I'd run things, but it seems to work for them." } },
    _none = { { id = "tp_none", text = "Coin and keepsakes are my trade, not answers. Ask Gryshka at the inn; grunts tell her everything." } },
  },
}

-- Auctioneer Thathung: runs bids at Orgrimmar's auction house, and wishes people would read the slips.
P:NPC {
  key = "thathung", id = TODO_NPC("Auctioneer Thathung"), name = "Auctioneer Thathung", title = "Auctioneer",
  bible = "bibles/townsfolk.md", role = "auctioneer", tier = "service",
  communities = { "orgrimmar" }, temper = { "brisk" }, values = { "practical" },
  impression = {
    first = "He would rather explain the deposit once than hear another complaint.",
    third = "{name} met Auctioneer Thathung, who keeps the bids honest at the auction house of Orgrimmar.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Buying or selling, friend? I'll read the slip for you, just this once." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Buying or selling? Read the slip. Read it twice. I won't explain it to you." },
    { id = "g_hi", text = "Buying or selling? Either way, read the slip before you sign it. The last fellow who didn't sold his own boots." },
    { id = "g_back", when = { metBefore = true }, text = "Come to check on your auction? Did it sell? Then you're welcome; and if it didn't, price it lower." },
  },

  notice = {
    { id = "n_lock_stones", cat = "lock_stones", when = { carrying = { 5512, 19004, 19005, 5511, 19006, 19007, 5509, 19008, 19009, 5510, 19010, 19011, 9421, 19012, 19013 } },
      text = "That's a warlock's healthstone in your bag, and the house won't list it, because nobody bids on a thing that only works for the one it was made for. Eat it or keep it, but don't waste my deposit slips." },
  },
  start = "hello",
  nodes = {
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "Gold doesn't care who carries it, and neither do I. A few old-timers might bid against you out of spite, because they remember that light on the guards at the camps, but spite costs them coin, and I take the cut either way." } },
      choices = {
        { text = "Then I'll trade honestly and let them see it.", next = "BACK", reply = "Do that, and they'll see it soon enough. I've watched grudges outbid sense on this floor more times than I can count.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "If they bid out of spite, I'll take their gold.", next = "BACK", reply = "Take it, then, and I'll take my cut of it. The house doesn't care whose feelings paid.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xhpriest = {
      big = true,
      lines = { { id = "xhpriest_default", text = "They list them, and some fool always bids, though I couldn't tell you how many are real. The house takes a deposit and a cut whatever the thing is, and I don't hold with judging a buyer's faith by what he pays for it." } },
      choices = {
        { text = "The house should refuse any relic it can't vouch for.", next = "BACK", reply = "It should, maybe, but then it'd refuse half the list. Bid at your own risk.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "A free market sorts out its own fools.", next = "BACK", reply = "The house takes a cut from every fool on the way out. I've built half this floor on fools.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Cheap is a word for buyers, and I don't use it near sellers. Blades out of Ragefire Chasm come through every week, and some are better than anything in the Drag, so watch the lists in the evening and bid before the grunts come off duty." } },
      choices = {
        { text = "I'll earn my weapons in battle, not at auction.", next = "BACK", reply = "Battle's the honest market. Come back with stories as well as weapons, and the grunts at the bank will want to hear every one.", fx = { align = { honor = 1 } } },
        { text = "Coin buys a good axe without all the bleeding.", next = "BACK", reply = "The house thanks you for it. Bid before the Drag wakes up, because the good axes go by noon.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Well enough if they're whole, and the leatherworkers pay best for the thick ones out of the Barrens. Bring me raptor hides and scorpid scales untorn, and the house takes its cut and you take the rest, without haggling with any trader in the Drag." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Well enough if they're whole, and the leatherworkers pay best for raptor hides and scorpid scales out of the Barrens. Your {pet} doesn't go on the lists, though, before you ask, because somebody always asks." },
      },
      choices = {
        { text = "I sell only what the hunt leaves over.", next = "BACK", reply = "A good hunter, then, and the leatherworkers will be glad. Bring them whole.", fx = { align = { honor = 1 } } },
        { text = "I'll hunt whatever sells best, and keep hunting.", next = "BACK", reply = "The house will be glad of you, but bring them whole. Nobody bids on a hide that looks chewed.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Elemental earth and fire, mostly, scraped off the creatures in the Badlands and Searing Gorge, and the smiths fight over every scrap of it. The shamans who list it always look a little guilty, so I don't ask where it came from." } },
      choices = {
        { text = "Selling the remains of elementals dishonors the spirits.", next = "BACK", reply = "I'll not argue with a shaman, but the smiths on the Drag keep buying, and I don't ask what the spirits think of it.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "If an elemental attacks me, what's left of it is mine to sell.", next = "BACK", reply = "A fair view, and the house agrees. List it, and I'll take my cut.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xrogue_default", text = "If they do, I don't ask, because the deposit is the same either way. But the Warchief's guards read the lists, so if you're thinking of selling something with somebody else's name scratched on it, you'd best scratch harder." },
      },
      choices = {
        { text = "Then I'll scratch harder. Good advice.", next = "BACK", reply = "Ha! Don't let the guards hear you say that. I'll pretend I didn't.", fx = { align = { order = -1 } } },
        { text = "I'd never sell stolen goods here.", next = "BACK", reply = "Then we'll never have trouble, you and I. The guards like a quiet floor, and so does my ledger.", fx = { align = { order = 1 } } },
        { text = "What sells best in Orgrimmar?", next = "sells" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "Conjured water fades away if you leave it too long, and nobody would pay for it anyway, so no, they don't. Mages sell cloth and the odd wand, and they complain about the deposit louder than any warrior, which surprises me every time." },
      },
      choices = {
        { text = "The deposit is fair. Rules keep the house honest.", next = "BACK", reply = "Tell that to the mage who's been glaring at me all morning, would you? The deposit stays.", fx = { align = { order = 1 } } },
        { text = "Your deposit is robbery with a gavel.", next = "BACK", reply = "Robbery, {g:he|she} says, from a mage who'll sell through the house all the same. Pay the deposit, mage.", fx = { align = { order = -1 } } },
        { text = "What's the deposit for?", next = "deposit" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Fair is whatever the bidding says it is, and right now the alchemists are paying well for anything green out of the Barrens. A druid who picks clean and lists early will do better than one who sits on a full bag waiting for a better day." } },
      choices = {
        { text = "I'll ask a fair price. Gouging the alchemists isn't honourable.", next = "BACK", reply = "That's rare on this floor. The alchemists will remember your name, and they talk to each other more than you'd think.", fx = { align = { honor = 1 } } },
        { text = "If they're paying well, I'll squeeze every copper out of them.", next = "BACK", reply = "Ha! You'll do well on this floor, and the house takes its share either way. Squeeze away.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xwarlock = {
      big = true,
      lines = {
        { id = "xwarlock_default", text = "Cloth, mostly, because your kind wears through robes faster than a grunt wears through boots, and runecloth goes to the highest bidder. I don't care what the buyer does with it, and neither does the house, as long as the deposit's paid." },
        { id = "xwarlock_demon", when = { pet = { type = "Demon" } }, text = "Cloth, mostly, because your kind wears through robes faster than a grunt wears through boots. I don't care what the buyer does with it, and the house doesn't care that your demon is breathing on the ledger, as long as it doesn't scorch the bids and the deposit's paid." },
      },
      choices = {
        { text = "I'll pay the deposit and bid fair.", next = "BACK", reply = "Fair bidders are welcome any time the house is open. I wish I could say that of everyone.", fx = { align = { honor = 1 } } },
        { text = "There's always a way around a deposit, Thathung.", next = "BACK", reply = "There isn't, and the guards make sure of it. Pay it.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A dead paladin at the auction house. You list your goods like anyone else, and if any grunt complains about the glow, he can complain to me." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest at the auction house. If you've come to bid on bandages, you're in luck, because the warriors keep selling theirs for ale money." },
        { id = "h_default", key = true, text = "Auctioneer Thathung. You list your goods, other people bid, and the house takes a deposit and a cut. That's the whole of it, though you'd be amazed how many warriors who'd charge a line of knights want it explained twice." },
        { id = "h_low", when = { maxLevel = 15 }, text = "New to the house, are you? Start by selling the linen and the copper you've been carrying around, because somebody here always needs it more than you do." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "Totems? If you're selling totems this isn't the place, and if you're buying them it isn't either, because no shaman I know would trust one made by another hand." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Horde" }, text = "A druid at the auction house! You'll be selling herbs, I expect, because every druid who comes through that arch has a bag of peacebloom and an opinion on the price." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" }, text = "A warrior, and I can guess what you're after: a better axe for less coin than it's worth. Everybody wants that, and the bidding usually tells them no." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" }, text = "Hunter, you'll want arrows and a better bow, and you'll find both on the lists, if you've the patience to wait for them." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Horde" }, text = "Felcloth sells well, if you've any, and don't tell me where you found it. You look like someone who'd know." },
      },
      again = { { id = "h_again", text = "Another question? Ask it quickly; the bids don't wait." } },
      choices = {
        { text = "Do people bid on holy relics here?", next = "xhpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "Do shamans ever sell anything through the house?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "Do herbs fetch a fair price here, Thathung?", next = "xdruid", when = { class = "DRUID", faction = "Horde" } },
        { text = "Show me what's for sale.", next = "BUSINESS" },
        { text = "Do I really have to pay a deposit?", next = "deposit" },
        { text = "What sells best in Orgrimmar?", next = "sells" },
        { text = "How is this house different from Booty Bay's?", next = "neutral" },
        { text = "I'd bet stolen goods pass through your auction house.", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "Mages could sell their conjured water here.", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "Are good weapons going cheap at auction, Thathung?", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "A hunter's hides should sell well at auction.", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde" } },
        { text = "What sells best to someone of my habits, Thathung?", next = "xwarlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "Will the bidders deal with a Forsaken paladin?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "Farewell.", next = "END" },
      },
    },
    deposit = {
      lines = { { id = "d_default", text = "So nobody lists a hundred rusty swords for a fortune and clogs the house for a day. Sell it and you get the deposit back; leave it unsold and the house keeps it for its trouble." } },
      choices = {
        { text = "That sounds square to me.", next = "BACK", reply = "Nobody else has said so today. Thank you, {class}.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "It's a tax on the poor, and you know it.", next = "BACK", reply = "It's a tax on clutter, not on the poor. Sell it, and you get it back.", fx = { align = { order = -1 } } },
        { text = "Who keeps the deposits?", next = "deposit_tax" },
      },
    },
    deposit_tax = {
      lines = { { id = "dt_default", text = "The house does, and it pays the grunts at the door and the clerks who sort the mail with it. None of it goes into my pocket, before you ask, and I'd be a richer orc if it did." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    sells = {
      lines = { { id = "s_default", text = "Cloth and herbs, every day, because tailors and alchemists are always short. Copper bars when the smiths in the Valley of Honor are busy, and anything that glows when the warlocks from the Cleft come up for air." } },
      choices = {
        { text = "So the warlocks shop here too.", next = "sells_cleft" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    sells_cleft = {
      lines = { { id = "sc_default", text = "They pay in good coin and they don't haggle, which I like. They also don't say what they want it for, which I like less, but the house doesn't ask." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    neutral = {
      lines = { { id = "n_default", text = "This house trades only within the Horde. The goblins in Booty Bay and Gadgetzan will sell to anyone, Alliance included, and they take a much bigger cut for the privilege." } },
      choices = {
        { text = "Trading with the Alliance seems wrong.", next = "BACK", reply = "The Warchief agrees with you. Trade within the Horde, and keep the gold here.", fx = { align = { honor = 1 } } },
        { text = "Gold is gold, whoever's hand it comes from.", next = "BACK", reply = "Gold is gold to a goblin, too. Go to Booty Bay if you like, but pay their cut.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },

  topics = {
    steamwheedle = { { id = "tp_steam", text = "The goblins' cartel runs the neutral houses. They're cheerful, they're thorough, and they always get paid." } },
    trade = { { id = "tp_trade", text = "Price it fairly and it sells. Price it greedily and it comes back to you in the mail." } },
    booty_bay = { { id = "tp_booty_bay", text = "Booty Bay's auction house sells to Horde and Alliance both, and they charge both the same deposit. I've never understood how a goblin can sleep at night with that kind of ledger." } },
    gadgetzan = { { id = "tp_gadgetzan", text = "Gadgetzan's got a neutral auction house too, run by goblins in the desert. If you want to sell to the Alliance, that's where you go, but don't tell me about it." } },
    thrall = { { id = "tp_thrall", text = "The Warchief wanted his people to trade like a nation and not a war band. The auction house is part of that, and I'm proud to run it." } },
    _none = { { id = "tp_none", text = "If it isn't for sale, I don't know much about it. Try the bank across the valley, grunt." } },
  },
}

-- Doras: the wind rider master on the tower above the Valley of Strength.
P:NPC {
  key = "doras", id = TODO_NPC("Doras"), name = "Doras", title = "Wind Rider Master",
  bible = "bibles/townsfolk.md", role = "flightmaster", tier = "service",
  communities = { "orgrimmar" }, temper = { "gruff" }, values = { "practical", "loyal" },
  notices = { "mount", "lock_steed" },
  impression = {
    first = "He trusts the beasts more than most riders, and says so.",
    third = "{name} met Doras, the wind rider master of Orgrimmar.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Where to, friend? The best rider is rested and waiting just for you." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Where to, {class}? The wind riders are rested. Don't tire them out." },
    { id = "g_hi", text = "Where to, {class}? The wind riders are rested, so don't keep them waiting; they respect a rider who doesn't dither." },
    { id = "g_back", when = { metBefore = true }, text = "Back on the tower. Mind the one on the end; she bites when she's bored." },
  },

  notice = {
    { id = "n_mount", cat = "mount", when = { mounted = true },
      text = "Get that beast off my tower before the wind riders decide it's dinner. They're fed, but they're not that well fed." },
    { id = "n_lock_steed", cat = "lock_steed", when = { class = "WARLOCK", aura = { 5784, 23161 } },
      text = "Get that burning horse away from my roost before my wind riders snap their tethers. They'll carry you anywhere the Horde has a roost, but not while you smell like a cinder pit." },
  },

  start = "hello",
  nodes = {
    dd_falling = {
      lines = {
        { id = "dd_fa_default", text = "I didn't think so, because my beasts would sooner die than let a rider slip. Grunts are always jumping off the cliffs around the city to save a few minutes, and the spirit healer at the Durotar gate sees half of them. Was it pride or hurry that put you over the edge?" },
      },
      choices = {
        { text = "Hurry. I'd do it again to save the time.", next = "BACK", reply = "Ha! Back to the spirit healer soon enough, then. My wind riders are faster than falling, and they don't hurt as much.", fx = { align = { order = -1 } } },
        { text = "Pride. I'll take the long way next time.", next = "BACK", reply = "Good, because the long way is how old riders get old. Or you could just fly, which is what I'm here for.", fx = { align = { order = 1 } } },
        { text = "I had something else on my mind, Doras.", next = "BACK" },
      },
    },
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "They'll carry anyone who sits still and doesn't kick, and the beasts don't care what you pray to. The riders are another matter; a few of them flew against human knights in the Second War and still flinch at that glow." } },
      choices = {
        { text = "I'll ride quietly and give no one cause to flinch.", next = "BACK", reply = "Appreciated. Half my riders came from the Barrens and still flinch at strangers, so they'll be grateful too.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Riders who flinch at me should find other work.", next = "BACK", reply = "They won't, and you'll be walking. Ride quietly anyway.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xhpriest = {
      big = true,
      lines = { { id = "xhpriest_default", text = "When the Crossroads sends word, they do, and I've strapped more than one grunt across a saddle with a healer holding him on. The beasts fly gentler with the wounded, which no rider believes until they've seen it for themselves." } },
      choices = {
        { text = "Then I'll ride with the wounded whenever you need me.", next = "BACK", reply = "You're welcome on this tower any day. I've flown too many grunts home who needed a priest more than a saddle.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "A wounded grunt should walk home and learn from it.", next = "BACK", reply = "Walk home with an arrow in him? He'd never make it. Ride with the wounded, priest.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "To the Crossroads, aye, which is as near a front line as the Barrens has, with the Kolkar and the quilboar raiding the roads. Grunts fly out with their axes strapped tight and walk back covered in centaur dust, and the riders always seem pleased to see them go." } },
      choices = {
        { text = "Then send me wherever the Horde needs blades.", next = "BACK", reply = "The riders will carry you gladly. The Crossroads first, I'd say, since the centaur have been busy.", fx = { align = { honor = 1 } } },
        { text = "I'll fly wherever the coin is best, Doras.", next = "BACK", reply = "Climb up, then, and fly often, because the coin's good out there.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Slowly, and with buckets of raw meat. A wind rider is part lion and part bat and all temper, so you earn its trust the way a hunter earns a beast's, by feeding it and never once lying to it." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Keep your {pet} close on the roost. The wind riders have never eaten a hunter's beast, but they look at them sometimes, and I don't like the look." },
      },
      choices = {
        { text = "Patience and trust. That's the only way to tame anything.", next = "BACK", reply = "The beasts know it better than any rider on this tower. Patience and trust, and they'll carry you through any storm.", fx = { align = { order = 1 } } },
        { text = "A firm hand works faster than patience, in my experience.", next = "BACK", reply = "The beasts will throw you off the tower, and they'll be right to do it. Patience, friend, because a wind rider has a long memory.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Better than their riders do. Before a storm comes in off the sea every wind rider on this tower goes quiet and tucks its head, and I've learned to cancel the flights when they do, whatever the passengers say." } },
      choices = {
        { text = "You're right to keep that rule, Doras.", next = "BACK", reply = "Good. Passengers grumble less when they hear it from someone who isn't me, so say it loudly.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I'd fly straight into it. The air spirits wouldn't harm me.", next = "BACK", reply = "The beasts will refuse you, and they'll be right. Wait it out.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xrogue_default", text = "Once, and the wind rider brought him straight back here and dropped him in the Valley of Strength. They know their roosts better than any thief knows a road, and they won't fly anywhere they haven't been." },
      },
      choices = {
        { text = "Clever beasts. I'd never try it.", next = "BACK", reply = "Wise of you, because the last one who tried was dropped right back on this tower. Fly with my blessing.", fx = { align = { honor = 1 } } },
        { text = "A good thief would steal the saddle instead.", next = "BACK", reply = "Ha! Then the wind rider would just carry you home with it. Try it, and see.", fx = { align = { honor = -1 } } },
        { text = "How do I fly somewhere new?", next = "roosts" },
      },
    },
    xwarlock = {
      big = true,
      lines = {
        { id = "xwarlock_default", text = "Not on my tower, thank the ancestors, because my wind riders would buck the whole sky to get it off. Send the thing away before you climb up, and call it back when you land." },
        { id = "xwarlock_demon", when = { pet = { type = "Demon" } }, text = "My tower won't have it, because my wind riders are already pulling at their chains just from smelling it. Send your demon away before you climb up, and call it back when you land, somewhere far from my tower." },
      },
      choices = {
        { text = "As you say. The beasts come first.", next = "BACK", reply = "The beasts can tell who respects them, friend, and they'll carry you gently for it.", fx = { align = { order = 1 } } },
        { text = "It goes where I go. Your beasts should learn.", next = "BACK", reply = "Then they'll buck you off over Durotar, and I'll not be sorry. Send it away.", fx = { align = { order = -1 } } },
        { text = "Where do the wind riders come from?", next = "beasts" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "They mind a bear on the tower more than anything else, because a bear weighs twice what a rider should and smells like something to fight. Change on the ground and climb up as yourself, and they'll carry you anywhere the Horde has a roost." } },
      choices = {
        { text = "Your tower, your rules. I'll keep to my own shape up here.", next = "BACK", reply = "Much appreciated. A druid once turned into a bear halfway over Durotar, and the poor beast still won't fly east.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "A wind rider should learn to carry whatever a druid becomes.", next = "BACK", reply = "They should, maybe, but they won't. Climb up as yourself, druid.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "Plenty, once they learn that a teleport only goes where the Horde has a city and my beasts go wherever it has a perch. Treat them well, too, because a wind rider remembers a rider who kicks, and it'll take the long way round next time." },
      },
      choices = {
        { text = "I'll treat them well. The Horde rides on their backs.", next = "BACK", reply = "They'll remember it, believe me. A wind rider never forgets a kind hand or a cruel one.", fx = { align = { light = 1 } } },
        { text = "A beast is a beast. It goes where I say.", next = "BACK", reply = "Then it'll take you the long way, and you'll be late. Treat them well.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_falling", when = { deathCause = "falling" },
          text = "You've the look of someone who found the ground faster than they meant to. My wind riders never drop anyone, {class}, so the next time you want to get down from somewhere high, pay me for the ride instead." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A Forsaken paladin wants a wind rider? They don't like the smell of the dead, and I can't say how they'll take the Light, so we'll learn together." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "You're the praying sort, so you'll be calm in the saddle, I hope, because the wind riders can smell a nervous passenger and they don't like it." },
        { id = "h_default", key = true, text = "Doras. I keep the wind riders, and they'll carry you to the Crossroads, to Thunder Bluff, or anywhere else the Horde has a roost. Have you flown before, or will you be holding on with your eyes shut like a fresh grunt?" },
        { id = "h_tauren", when = { race = "Tauren" }, text = "A tauren up my tower! You'd make a wind rider sweat, but they've carried heavier, so climb on and keep your hooves tucked in." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "The wind riders like shamans, because you smell of storms, and they were flying through storms long before the Horde came to this land." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Horde" }, text = "Listen, druid. The wind riders get skittish when your kind change shape on the platform, so stay on two legs until you're in the saddle, if you please." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" }, text = "Listen, warrior. Hold on with both hands when you fly, because the wind riders don't care how strong you are, and neither does the drop." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" }, text = "A hunter! Your beast will grumble all the way to the Crossroads, but they always do, and they always land happier than they left." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Horde" }, text = "A mage on my tower. You could teleport home, I know, but the wind riders go places your spells don't." },
      },
      again = { { id = "h_again", text = "Is that all, or do I saddle one? They get restless when people stand about talking." } },
      choices = {
        { text = "I fell, Doras. It wasn't from one of yours.", next = "dd_falling", when = { deathCause = "falling" } },
        { text = "Do the wind riders ever carry the wounded home?", next = "xhpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "The wind riders must hear the air spirits.", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "Do the wind riders mind a druid's beast shapes, Doras?", next = "xdruid", when = { class = "DRUID", faction = "Horde" } },
        { text = "I need a ride.", next = "BUSINESS" },
        { text = "Where do the wind riders come from?", next = "beasts" },
        { text = "Why can't I fly somewhere new?", next = "roosts" },
        { text = "You haven't mentioned the zeppelins.", next = "zeppelin" },
        { text = "Someone must have tried stealing a wind rider.", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "Do the wind riders carry warriors to the fighting, Doras?", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "How do you train a wind rider, Doras?", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde" } },
        { text = "What follows me won't ride with me, will it?", next = "xwarlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "Do mages fly your wind riders, Doras?", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "Will your wind riders carry a paladin?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "Not today.", next = "END" },
      },
    },
    beasts = {
      lines = { { id = "b_default", text = "From the wild, and they don't come willingly. A wind rider has to decide you're worth carrying, and it takes a season of feeding and patience before one stops trying to take your arm off." } },
      choices = {
        { text = "That sounds like taming a wolf.", next = "beasts_wolf" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    beasts_wolf = {
      lines = { { id = "bw_default", text = "It's harder. A wolf wants a pack, but a wind rider only wants the sky, so you're asking it to share. The ones on this tower have agreed to, and I thank them for it every morning." } },
      choices = {
        { text = "Beasts deserve that respect.", next = "BACK", reply = "They do. I thank each of them every morning before the first flight, and I feel no shame in it.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "A beast serves, or it's no use to us.", next = "BACK", reply = "Then one day they'll stop serving you, and they'll be right to. I've seen a wind rider drop a cruel master in the Barrens.", fx = { align = { light = -1 } } },
      },
    },
    roosts = {
      lines = { { id = "r_default", text = "The roost master there has to know your face first. A wind rider flies only to a roost it knows. Walk there once, speak to the keeper, and you'll fly there ever after." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    zeppelin = {
      lines = { { id = "z_default", text = "The goblins' airships leave from the towers outside the city gates, bound for Tirisfal and for Grom'gol in Stranglethorn. They're full of gas that burns, they're flown by goblins, and I'll never set foot on one." } },
      choices = {
        { text = "I'll take a goblin airship any day.", next = "BACK", reply = "Braver than me, or more foolish. Mind the gas.", fx = { align = { order = -1 } } },
        { text = "I'd rather trust a beast I can see.", next = "BACK", reply = "So would I. Say what you like about wind riders, but I've never seen one explode over Ratchet.", fx = { affinity = 1, align = { order = 1 } } },
      },
    },
  },

  topics = {
    _none = { { id = "tp_none", text = "From up here everything below looks small, so I couldn't tell you. Ask some grunt on the ground." } },
    thrall = { { id = "tp_thrall", text = "The Warchief rides a wolf, but he's flown with my wind riders a few times. He says it's like being a shaman, only colder." } },
    ratchet = { { id = "tp_ratchet", text = "The flight to Ratchet's long and windy, and the goblins on the other end don't tip. I still send riders down every day, because somebody has to." } },
    centaur = { { id = "tp_centaur", text = "The Kolkar shoot arrows at my riders, but they rarely hit. A wind rider flies higher than any centaur can throw a spear." } },
  },
}

-- Urtrun Clanbringer: the city's guild master, who registers new warbands and their colours.
P:NPC {
  key = "urtrun", id = TODO_NPC("Urtrun Clanbringer"), name = "Urtrun Clanbringer", title = "Guild Master",
  bible = "bibles/townsfolk.md", role = "citizen", tier = "service",
  communities = { "orgrimmar" }, temper = { "proud" }, values = { "honorable", "loyal" },
  impression = {
    first = "He treats every charter like a clan being born.",
    third = "{name} met Urtrun Clanbringer, the guild master of Orgrimmar, who sees every new guild as a new clan.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Ah, friend! Come to found a clan? You'd make a fine leader, I think." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Come to found a clan? Or have you come to see if anyone would join you?" },
    { id = "g_hi", text = "Come to found a clan of your own? Or have you come to see what one costs?" },
    { id = "g_back", when = { metBefore = true }, text = "Well, {class}? Have you gathered your names yet, or are you still persuading them?" },
    { id = "g_warsong", when = { origin = "orc_warsong_kin" }, text = "Warsong, by the look of you, and that's one clan that never needed me to tell it what it was. Hellscream's people never waited for anyone's charter, I know, but sign one anyway so the Horde knows who stands with you." },
  },

  notice = {
    { id = "n_lock_shadow", cat = "lock_shadow", when = { class = "WARLOCK" },
      text = "The quill went cold in my hand when you came up, warlock, and the ink's thickened like it does in winter. I've recorded a great many guilds, and I've learned to note which members bring winter with them." },
  },
  start = "hello",
  nodes = {
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "A guild is a clan, and a clan takes in whoever will stand with it. The old clans remember the Silver Hand from the camps, so you will have to show them you stand with us and not with the knights who held the keys." } },
      choices = {
        { text = "My clan is the Horde, and I'll prove it.", next = "BACK", reply = "Then prove it, and I'll be the first to write your name in the rolls. The Horde is the biggest clan of all.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I stand for the Light first, and any clan second.", next = "BACK", reply = "The Light first, then, but remember the clans are watching. Choose carefully.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xhpriest = {
      big = true,
      lines = { { id = "xhpriest_default", text = "Not as you mean it, no; we had shaman until the Horde forgot them, and then we had warlocks, and we know how that ended. A guild with healers in it is something new for orcs, and I think it's a better thing than most of what the clans became." } },
      choices = {
        { text = "Then I'll found a guild that heals before it fights.", next = "BACK", reply = "A guild that heals before it fights? The old clans would have laughed, and I'd be glad to register it anyway.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "A guild needs strength first. Healers come after.", next = "BACK", reply = "Strength first, and healers after, as the old clans did. But the healers keep the strength alive.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Should a wolf join a pack? The Warsong and the Blackrock were great because their warriors fought under one name, and a lone axe in Ragefire Chasm is only a meal for whatever lives down there, so find people you trust and put your name in my book beside theirs." } },
      choices = {
        { text = "A warrior fights beside his clan. I'll find mine.", next = "BACK", reply = "Then come back when you've found them, and I'll have the ink ready.", fx = { align = { order = 1 } } },
        { text = "I fight alone. Clans and guilds only slow me down.", next = "BACK", reply = "Alone you'll fight and alone you'll die, and nobody will sing for you. Find a clan, warrior.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Every clan had them, and the good ones fed the whole camp through the winter. The Frostwolves still ride their wolves up in Alterac, and the old clans had trackers who could follow a scent across a river, so don't let anyone tell you hunters stand outside the clans." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Every clan had them, and the good ones fed the whole camp through the winter, so don't let anyone tell you hunters stand outside the clans. Your {pet} counts as one of the guild too, though I've never managed to make one sign the book." },
      },
      choices = {
        { text = "Then I'll put my name beside a clan's.", next = "BACK", reply = "I'll record it with pride. In the old days the hunters fed the clans, and the clans never forgot it.", fx = { align = { order = 1 } } },
        { text = "My beast is all the clan I need.", next = "BACK", reply = "Your beast is lucky and you're lonely, and I'd wager the beast knows it.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Every one I register, if I had my way. The Frostwolves kept their shamans when the other clans traded theirs for warlocks, and that is why Drek'Thar still speaks for them while the rest of us had to learn it all again from Thrall." } },
      choices = {
        { text = "A guild needs an elder to keep it honest.", next = "BACK", reply = "The Frostwolves knew that. Find one, and keep them close.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "A guild should choose its own way, not copy the old clans.", next = "BACK", reply = "Then choose well, and I'll record it. The old clans made mistakes too.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    druid_q = {
      lines = { { id = "dq_default", text = "Tribes, they call them, Bloodhoof and Runetotem and the rest, and Cairne holds them together the way the Warchief holds us. I envy them that, because the camps scattered our clans and left half of us with no name to give." } },
      choices = {
        { text = "Old names should be remembered and kept.", next = "BACK", reply = "They should. I write down every clan name the old ones can still remember, because the camps took too many.", fx = { align = { order = 1 } } },
        { text = "New names are earned. Let the old ones go.", next = "BACK", reply = "Earned names are fine, but the old ones carry weight. Keep both, if you can.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xrogue_default", text = "A guild of anything can register, so long as it fights for the Horde and pays its fee. I've had warriors, shaman and once a band of goblin engineers, and I never asked what any of them did after dark." },
      },
      choices = {
        { text = "Then we'll register properly, under the Warchief's law.", next = "BACK", reply = "The Warchief will hear of it. Now, the fee, if you please.", fx = { align = { order = 1 } } },
        { text = "A thieves' guild should stay off your books.", next = "BACK", reply = "Off my books it stays, as long as I don't know about it. Pay the fee anyway.", fx = { align = { order = -1 } } },
        { text = "What makes a good guild?", next = "good" },
      },
    },
    xwarlock = {
      big = true,
      lines = {
        { id = "xwarlock_default", text = "There were warlocks in every clan, once, and the Shadow Council behind them all, whispering in the chieftains' ears. I record the new guilds so the Horde never again has a clan whose real masters hide in the dark, and I'll be watching yours." },
        { id = "xwarlock_demon", when = { pet = { type = "Demon" } }, text = "There were warlocks in every clan, once, and the Shadow Council behind them, whispering in the chieftains' ears. I'm writing down that your guild walks in here with a demon at its heel, because I record the new guilds so the Horde never again has a clan whose masters hide in the dark." },
      },
      choices = {
        { text = "Good. Openness keeps the Horde strong.", next = "BACK", reply = "I record them all, every name. We had a hidden master once, in the Shadow Council, and look where it led.", fx = { align = { order = 1 } } },
        { text = "Some power is best kept in the dark.", next = "BACK", reply = "The Shadow Council kept their power in the dark, and they sold us to demons. I'll be watching you, and so will the Warchief.", fx = { align = { order = -1 } } },
        { text = "What were the old clans like?", next = "clans" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "They had shaman, and later warlocks, which is a story I tell carefully, but never mages, because those came to us with the trolls and the Forsaken. A guild of mages would be a new clan with no old name to live up to, and I think that's a fine thing." },
      },
      choices = {
        { text = "Then we'll make a name the Horde is proud of.", next = "BACK", reply = "Then I'll write it in my best hand. A new name for a new Horde, and I'll be the one who wrote it down.", fx = { align = { order = 1 } } },
        { text = "I don't need a clan to make my name.", next = "BACK", reply = "Then make it alone, but I'll still be here when you want a clan. Most do.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hu_view = {
      lines = {
        { id = "hum_v_default", text = "They split them, which was cleverer than killing them. A Warsong in one camp, a Blackrock in the next, a Frostwolf nowhere at all, and after ten years behind a palisade half our young ones couldn't tell you which banner their grandfathers bled under." },
        { id = "hum_v_orc", when = { race = "Orc" },
          text = "Ask your elders which camp they were held in, and you'll see it on their faces. The humans split us, a Warsong here and a Blackrock there, until half our young ones couldn't name their grandfathers' banners." },
      },
      choices = {
        { text = "Is that why you register clans now?", next = "hu_stance" },
        { text = "My people were never in the camps.", next = "BACK", when = { race = { "Troll", "Tauren", "Scourge" } }, reply = "Then count yourself lucky, and listen to those who were. A name is a small thing until someone takes it from you.", fx = { learn = { "humans" } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hu_stance = {
      lines = {
        { id = "hum_s_default", text = "It's why I do anything at all, {class}. Every clan written in my ledger is one more name the humans couldn't take, and I'd like the whole world to see the Horde gathering itself back together under its own banners." },
      },
      choices = {
        { text = "Then every new clan is a blow against them.", next = "BACK", reply = "I think the same, though I'd never say it to a Theramore envoy. Write your name in my ledger, and let them count it.", fx = { align = { order = -1 }, opinion = { humans = "hate" } } },
        { text = "The clans should serve the Warchief, not old grudges.", next = "BACK", reply = "They serve, every one of them, and the Warchief signs the charters himself. But a grudge keeps a clan's name warm on cold nights, and I won't apologize for that.", fx = { align = { order = 1 }, opinion = { humans = "distrust" } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A Forsaken paladin. The old clans would never have known what to make of you, and I am not sure I do either, but the Horde has room for strange guilds now." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A healer, in my registry. The old clans had their shaman and their warlocks, and few enough healers, so I'll write your guild's name down with some pleasure if you ever bring me one." },
        { id = "h_default", key = true, text = "I am Urtrun Clanbringer, and the Warchief has charged me with recording every new guild of the Horde. In the old days we had clans, and now we have guilds, but a band of warriors who share a name is a clan, whatever you call it." },
        { id = "h_orc", when = { race = "Orc" }, text = "Which clan were your parents, {g:brother|sister}? Never mind; many don't know any more, and the camps took the names from more of us than the war did. Start a new one, then, and make it worth remembering." },
        { id = "h_druidcl", when = { race = "Tauren", class = "DRUID" }, text = "A tauren druid, come to the registry of guilds! Your people never had much need for the word clan, I think, because a whole tribe stands behind every one of you." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "Ancestors be praised, a shaman at the guild registry! In the old clans every warband had a shaman to speak for its ancestors, and I'll say plainly that the guilds could use a few more." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" }, text = "In the old clans, warrior, you'd have had a warband and a chieftain by now, so tell me you've at least found a guild to fight beside." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" }, text = "Hunters join guilds last of anyone, because they think a beast is all the company they need, and they're usually wrong." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Horde" }, text = "A mage, come to found a guild? The old clans never had mages, but the Horde is a new thing." },
      },
      again = { { id = "h_again", text = "I'll answer like a clan elder, {class}. Bring it to me." } },
      choices = {
        { text = "What did the humans do to the clans?", next = "hu_view" },
        { text = "Did the old clans ever have priests among them, Urtrun?", next = "xhpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "Every guild should keep a shaman, as the clans did.", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "I'd guess the tauren keep clans as the orcs do.", next = "druid_q", when = { class = "DRUID" } },
        { text = "I want to start a guild.", next = "BUSINESS" },
        { text = "What were the old clans like?", next = "clans" },
        { text = "What makes a good guild?", next = "good" },
        { text = "I'm Frostwolf.", next = "frostwolf", when = { origin = "orc_frostwolf" } },
        { text = "Could a guild of thieves register with you, Urtrun?", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "Should a warrior join a guild, Urtrun?", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "Did the old clans have hunters, Urtrun?", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde" } },
        { text = "The old clans had their hidden circles too, didn't they?", next = "xwarlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "Did the old clans have mages, Urtrun?", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "Would a guild of the Horde accept a paladin?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "Farewell, Urtrun.", next = "END" },
      },
    },
    clans = {
      lines = { { id = "c_default", text = "Proud, and quarrelsome, and each one sure it was the greatest. The Warsong and the Blackrock and the Frostwolves, the Dragonmaw with their beasts, and a dozen more. Then the demons' blood bound most of them into one Horde, and some never came back from it." } },
      choices = {
        { text = "The clans sound better before the Horde.", next = "clans_better" },
        { text = "Do the tauren and the trolls fit in this new Horde?", next = "peoples_op" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    clans_better = {
      big = true,
      lines = { { id = "cb_default", text = "Freer, perhaps, and also always at each other's throats. The Warchief's Horde is the first that chose to be one, and a hundred small guilds who chose it fill my book more proudly than one great clan that was forced." } },
      choices = {
        { text = "Old clan names won't hold this city together.", next = "BACK", reply = "They won't, and the Warchief knows it. He lets me sit here with my ink and my rolls all the same, so nobody forgets them.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "A people without their clans has lost something.", next = "BACK", reply = "I grieve it every day. But we chose something new, at least.", fx = { align = { order = -1 } } },
      },
    },
    peoples_op = {
      lines = { { id = "po_default", text = "That's the question my book answers every day. Cairne's tauren came to us with a debt and a war against the centaur, the Darkspear came with nothing but Vol'jin's oath, and now both send names to be written beside ours, so tell me what you make of them." } },
      choices = {
        { text = "Every people that chose the Horde makes it stronger.", next = "po_loyal", fx = { affinity = 1, align = { order = 1 }, opinion = { horde = "loyal" } } },
        { text = "This is an orc's city. The others are guests.", next = "po_orcs", fx = { affinity = -1, align = { order = -1 }, opinion = { horde = "orcs_first" } } },
        { text = "Cairne is the wisest chieftain the Horde has.", next = "po_cairne", fx = { affinity = 1, opinion = { cairne = "admire", tauren = "respect" } } },
        { text = "I'd not turn my back on a troll.", next = "po_trolls", fx = { trait = { skeptical = 1 }, opinion = { trolls = "distrust" } } },
        { text = "My people came for help, and stayed for the Warchief's honor.", next = "po_tauren", when = { race = "Tauren" }, fx = { affinity = 2, opinion = { warchief = "respect" } } },
        { text = "Let me ask you about something else, Urtrun.", next = "BACK" },
      },
    },
    po_loyal = {
      lines = { { id = "pol_default", text = "Better said than some clan elders I knew. Write that on your charter and you'll never lack for members." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    po_orcs = {
      lines = { { id = "poo_default", text = "I heard that said in the old clans too, about the clan over the next ridge, and it ended in blood every time. Keep it out of your charter, {class}." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    po_cairne = {
      lines = { { id = "poc_default", text = "He's old enough to have seen the centaur at their worst, and he still chose patience over vengeance. I'd write his name first in any book I kept." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    po_trolls = {
      lines = { { id = "pot_default", text = "Your guild will be smaller than it could be. The Darkspear fought beside the Warchief when nobody else would, and a debt like that runs both ways." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    po_tauren = {
      lines = { { id = "pota_default", text = "Your people and mine both owe him, and that's the best foundation any Horde has ever had." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    good = {
      lines = { { id = "g_default", text = "Names on the charter are easy to find, but loyalty when the fight goes badly is not. Pick the ones who'll come back for you in the Wailing Caverns, not the ones who'll split the loot fastest." } },
      choices = {
        { text = "And the tabard?", next = "good_tabard" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    good_tabard = {
      lines = { { id = "gt_default", text = "Choose your colours carefully, because you'll be wearing them in front of every enemy the Horde has. The old clans painted their banners in blood; you only need gold, but treat it as seriously." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    frostwolf = {
      lines = { { id = "f_default", text = "A Frostwolf! The one clan that never drank. Drek'Thar's people kept the old ways in Alterac while the rest of us forgot them, and the Warchief owes them his life. Bring that honour into any guild you join." } },
      choices = { { text = "I will.", next = "BACK", fx = { affinity = 2 } } },
    },
  },

  topics = {
    burning_blade = { { id = "tp_blade", text = "That's a clan I'll never record, whatever name they come in under." } },
    second_war = { { id = "tp_second_war", text = "The clans of the old Horde marched under their own banners in the Second War, and most of those banners are gone now. I register the new ones so the old ones aren't forgotten." } },
    blackrock = { { id = "tp_blackrock", text = "The Blackrock were Doomhammer's clan, and some of them still serve the Horde. Others hold the mountain in the east and serve something darker." } },
    warsong = { { id = "tp_warsong", text = "The Warsong are Grom's clan, and they're the pride of the Horde. If you want to found a guild with their kind of fire, I'll register it gladly." } },
    dragonmaw = { { id = "tp_dragonmaw", text = "The Dragonmaw chained red dragons for the old Horde, and some of them still hold the Wetlands around Grim Batol and answer to no one. They're a clan the Warchief would sooner forget, and I'd sooner not register." } },
    thrall = { { id = "tp_thrall", text = "The Warchief is chieftain of the Frostwolves by blood and warchief of all the clans by deed. That's the only charter that matters." } },
    _none = { { id = "tp_none", text = "That's no clan's business I've recorded. Ask the grunts; they hear everything on their walls." } },
  },
}

-- Overlord Runthak: an officer of Orgrimmar who walks the Valley of Strength.
P:NPC {
  key = "runthak", id = TODO_NPC("Overlord Runthak"), name = "Overlord Runthak", title = "Orgrimmar Officer",
  prejudice = { race = "Scourge", amount = 10, why = "Fought beside human knights at Blackrock and against Lordaeron's dead; he trusts the Forsaken because Thrall says to, not because he does." },
  bible = "bibles/townsfolk.md", role = "soldier", tier = "service",
  communities = { "orgrimmar" }, temper = { "gruff" }, values = { "loyal", "disciplined" },
  notices = { "class", "race" },
  impression = {
    first = "He trusts Thrall completely and everyone else not at all.",
    third = "{name} met Overlord Runthak, an officer who walks the Valley of Strength in Orgrimmar.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "You. You've stood against the Scourge too, haven't you? Sit, friend, and we'll trade stories." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "I watched the Scourge walk out of Lordaeron. I know trouble when I see it, and I see it now." },
    { id = "g_prej", when = { prejudiced = true }, text = "I watched the Scourge walk out of Lordaeron's fields with my brothers' faces on them, so forgive me if I count your fingers when you pass, Forsaken. The Warchief vouches for you, and that's the only reason you're in my valley." },
    { id = "g_prej_over", when = { prejudiced = "overcome" }, text = "You've stood your post in this city as well as any orc I command, and I've stopped counting your fingers. Don't make me start again, Forsaken." },
    { id = "g_hi", text = "Keep moving, citizen, and keep your weapon sheathed in the Warchief's city. And mind the kodo dung by the gate, because nobody's been paid to shovel it this week." },
    { id = "g_back", when = { metBefore = true }, text = "Back from the field, {name}? Still in one piece, I see. Good; the Horde needs you that way." },
    { id = "g_away", when = { away = 14 }, text = "Gone {away}, citizen, and nobody filed a report. Next time you vanish from the Warchief's city, at least tell a guard." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "The last time I saw you, you couldn't hold a shield level, and now you walk like a veteran. The Horde makes warriors out of the ones who keep at it." },
    { id = "g_word_intimidated", when = { word = "intimidated" }, text = "Reports say you stared somebody down in the city and they backed off. Good; a soldier of the Horde should be able to settle things without drawing steel inside these walls." },
    { id = "g_word_lie", when = { word = "caughtLying" }, text = "Word in the Valley is that you told somebody a lie and got caught at it. I'll be watching you, and I don't miss much." },
  },

  notice = {
    { id = "n_warlock", cat = "class", when = { class = "WARLOCK" },
      text = "I've got my eye on you. Do your business in the Cleft and keep whatever you keep out of my valley." },
    { id = "n_scourge", cat = "race", when = { race = "Scourge" },
      text = "One of the Dark Lady's. The Warchief says you're Horde, so you're Horde, but don't breathe on the bread at the market." },
  },

  start = "hello",
  nodes = {
    dd_honor = {
      lines = {
        { id = "dd_hn_default", text = "So I hear, and I'm glad of it, because every grunt who fights at Warsong or the Alterac front is one less grunt brawling in my valley. Just remember that the battlemasters count kills, but the Warchief counts the soldiers who come home." },
      },
      choices = {
        { text = "I fight to win. Coming home is a bonus.", next = "BACK", reply = "The young ones all talk like that, until they bury a friend. I hope you never have to learn it the way I did.", fx = { align = { order = -1 } } },
        { text = "I bring my companions home first, then count kills.", next = "BACK", reply = "No list counts that, and it's worth more than any of them. Keep it, and you'll make an officer one day.", fx = { align = { order = 1 } } },
        { text = "Let's speak of something else, Overlord.", next = "BACK" },
      },
    },
    prej_runthak = {
      big = true,
      lines = { { id = "prej_runthak_default", text = "Fine. I'll tell you why to your face. I've fought the dead, and the dead don't tire, don't bleed and don't stop when their master falls. You say you've broken free, and maybe you have, but I've seen nothing yet that proves it." } },
      choices = {
        { text = "Then judge me by what I do, not by what walks in Lordaeron.", next = "BACK", reply = "I'll judge you by it, then, and I hope I'm proved wrong. Show me.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "Your fear is your problem, Overlord, not mine.", next = "BACK", reply = "Mine to carry, then, and I'll carry it. But I fought in the Second War, and I'll be watching you regardless.", fx = { align = { order = -1 }, affinity = -1 } },
        { text = "That's a fair worry. I'll give you time to see otherwise.", next = "prej_runthak_calm", fx = { affinity = 1 } },
        { text = "What did the dead take from you?", next = "prej_runthak_why" },
      },
    },
    prej_runthak_why = {
      lines = { { id = "prej_runthak_why_default", text = "Two of my grunts at Hillsbrad, during the raid that freed the Warchief, and I saw them again a year later walking with the Scourge. They didn't know me. You'll understand if a grey face makes my hand go to my axe before my head catches up." } },
      choices = { { text = "I see. Let me answer you, then.", next = "prej_runthak" }, { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    prej_runthak_calm = {
      lines = { { id = "prej_runthak_calm_default", text = "Hmph. That's more patience than most of your people show me. Keep your word to the Horde and I'll keep my axe on my back, and we'll see where we stand in a season." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    xpt_runthak = {
      big = true,
      lines = { { id = "xpt_runthak_default", text = "Choose one voice to follow when the blades come out, and argue about it afterwards over grog. I've watched brave orcs die because three of them shouted three different orders, and the enemy only needed to hear one of them." } },
      choices = {
        { text = "One leader, one order. That's how a band survives.", next = "BACK", reply = "You'll live longer for knowing it. I've buried bands that voted while the arrows fell.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "We decide together. Nobody owns our band.", next = "BACK", reply = "And while you're deciding, the enemy strikes. Pick a leader, or pick a grave.", fx = { align = { order = -1 } } },
        { text = "Thank you, Overlord.", next = "BACK" },
      },
    },
    xcl_ony = {
      big = true,
      lines = { { id = "xcl_ony_default", text = "You've done what most warriors in this city only boast about. That beast sat in her swamp in Dustwallow for too long, close enough to Theramore and to our own outposts to be trouble for both. When a dragon's head goes up over the city gates, the recruits stand straighter for a month, and I make sure of it." } },
      choices = {
        { text = "The glory belongs to the Horde, Overlord, not to me.", next = "BACK", reply = "The Horde will remember it all the same, warrior. Lok'tar, and well done.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I killed her. Let the whole city know my name.", next = "BACK", reply = "They'll know it, don't you worry. I hung that head over the gate myself, and the whole city came out to look.", fx = { align = { honor = -1 } } },
        { text = "She must have threatened Orgrimmar itself.", next = "xcl_ony2" },
      },
    },
    xcl_ony2 = {
      lines = { { id = "xcl_ony2_default", text = "Not to these walls, but to every caravan and outpost within a dragon's flight of her swamp, and that's more of them than I'd like. A dragon doesn't need to attack a city to bleed it; it only needs to be hungry. I'm told she has a brother up in Blackrock, too, so don't hang up your axe yet." } },
      choices = { { text = "Then I'll keep my axe close, Overlord.", next = "BACK" } },
    },
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "I trust the Warchief. He says the Forsaken are our allies, so I let you walk my valley, but the Silver Hand rode past the camps with that same light on their hammers. Keep it sheathed and keep your oath to the Horde, and we'll have no quarrel." } },
      choices = {
        { text = "My oath is to the Horde, Overlord. You'll see.", next = "BACK", reply = "I'll be watching for that. Keep that Light of yours sheathed in my valley.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I'll wield the Light however I see fit.", next = "BACK", reply = "Careful, {class}. I'll be watching you closely, because the Warchief trusts you and his trust isn't endless.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xhpriest = {
      big = true,
      lines = { { id = "xhpriest_default", text = "I trust the Warchief, and the Warchief allows you, so that settles it. I'll say this much, though: the Forsaken priests make my grunts uneasy, and I've no wish to find out what they pray to when nobody's looking." } },
      choices = {
        { text = "Then watch me, Overlord, and you'll see nothing worth fearing.", next = "BACK", reply = "I'll watch, and I hope I'm wrong. The grunts will settle, given time, but they remember the paladins.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "What I pray to is none of your business, Overlord.", next = "BACK", reply = "It's my business if it walks in my valley. Keep it quiet, at least.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Troggs, and worse than troggs, because the Searing Blade cultists have dug in under the city and think nobody's noticed. Take four or five with you, keep your shields up, and come back with fewer of them living under my feet." } },
      choices = {
        { text = "I'll clear the chasm for the city's sake, Overlord.", next = "BACK", reply = "Good. The Burning Blade have been crawling out of that chasm for months, so come back with fewer of them in it.", fx = { align = { honor = 1 } } },
        { text = "I'll clear it for whatever loot they're hoarding.", next = "BACK", reply = "Loot or not, they die, and that's what matters to me. Just come back alive, because I'm short on grunts as it is.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Durotar's thin on game and thick on teeth, which tells you something. Go south past Razor Hill for the boar and the scorpids, and if you want a real fight, the raptors of the Barrens will give you one before you've walked a day past the Southfury." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Durotar's thin on game and thick on teeth, so go south past Razor Hill for boar and scorpids, or cross the Southfury for the raptors of the Barrens. That {pet} of yours stands straighter than half my recruits, by the way." },
      },
      choices = {
        { text = "I hunt to feed the Horde, Overlord, not for sport.", next = "BACK", reply = "Good, feed the Horde. Durotar's a hard land, and the city eats every scrap you bring in.", fx = { align = { honor = 1 } } },
        { text = "I hunt for the challenge. The meat is a bonus.", next = "BACK", reply = "The raptors will give you a challenge. Bring back the meat anyway.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Every day, though he'd say he never left it. Drek'Thar taught him among the Frostwolves, and he carries the Doomhammer that Orgrim gave him, and I've seen the sky darken when he's angry, so I do my best to keep him pleased." } },
      choices = {
        { text = "Then I'll hold myself to the Warchief's standard.", next = "BACK", reply = "Do that, and you'll be a credit to the Horde. I'll say so to anyone who asks.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "The Warchief walks his path, and I'll walk my own.", next = "BACK", reply = "Walk it, then, but keep his in sight. The Warchief's path is the right one.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    druid_q = {
      lines = { { id = "dq_default", text = "Not a chance, and I'd let them try if I didn't have to explain the broken bones afterward. The Warchief wants orcs and tauren to stand as brothers, so I keep the bloody noses to a minimum." } },
      choices = {
        { text = "Keep them in line, Overlord. The Warchief is right.", next = "BACK", reply = "With pleasure, and you're right about the Warchief. Orcs and tauren are brothers, not rivals, even when they bloody each other's noses.", fx = { align = { order = 1 } } },
        { text = "Let them try. A beating teaches faster than orders.", next = "BACK", reply = "Ha! A beating teaches, aye, but the Warchief would have my head. Orders it is.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xrogue_default", text = "Good, because I've got enough recruits waving their axes outside the Broken Tusk. Keep your knives hidden and your business quiet, and if I catch you cutting purses in the Drag, you'll find out how little I care for sneaks." },
      },
      choices = {
        { text = "No purses will be cut, Overlord. You have my word.", next = "BACK", reply = "Then we'll get along. Keep your knives where my grunts can't see them, and we'll get along even better.", fx = { align = { order = 1 } } },
        { text = "You'd have to catch me first, Overlord.", next = "BACK", reply = "I've caught better sneaks than you on this very street, and they all regretted it.", fx = { align = { order = -1 } } },
        { text = "What trouble do you see in the city?", next = "trouble" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "It trains loud ones, and I've had to put out two fires in the Drag this month already. The trolls say it's all part of learning, and I say learning can happen outside the walls." },
      },
      choices = {
        { text = "Fair. I'll practice outside the walls.", next = "BACK", reply = "The Drag will be grateful. Practice outside the walls and you'll never hear another word from me.", fx = { align = { order = 1 } } },
        { text = "Learning needs room. The Drag can spare a little.", next = "BACK", reply = "The Drag can't spare anything, mage, because it's half wood and half grog. Take your fire outside the gate.", fx = { align = { order = -1 } } },
        { text = "How do I find my way around?", next = "around" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_honor", when = { honorKills = { min = 100 } },
          text = "The battlemasters' lists have your name on them more often than I'd expect for someone who still bothers to talk to me. A hundred Alliance and more, I'm told, so at least you're saving your blood for the right enemies." },
        { id = "h_dd_exalted", when = { reputation = { faction = "Orgrimmar", min = "exalted" } },
          text = "The whole Valley of Strength knows you, and half the recruits I break up outside the inn are fighting over who gets to be you in their stories. Don't let it go to your head, because I'd hate to have to break you up too." },
        { id = "h_pt_band", tags = { "news" }, when = { party = { size = 4 } },
          text = "A full war band, and eager by the look of you. When I marched under Doomhammer, a band your size held a ridge for three days against Lordaeron's knights, so make sure you're worth the comparison before you go boasting in the Drag." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A dead paladin in the Valley of Strength. I fought the humans' knights in the Second War, recruit, and I know that glow. Mind yourself here." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "Keep your prayers quiet in the Valley of Strength, priest, because the recruits will think you're casting at them and start a fight over it." },
        { id = "h_default", key = true, text = "Overlord Runthak. I keep the peace in the Valley of Strength, which mostly means stopping new recruits from proving their strength on each other outside the inn. Save your blood for the Horde's enemies. What do you want?" },
        { id = "h_op_demons", when = { gossip = { topic = "demons", stance = "useful" } }, text = "Word in the valley is you think demons are only tools. Say that near the inn again, recruit, and you'll spend the night in the stockade." },
        { id = "h_op_humans", when = { opinion = { topic = "humans", stance = "hate" } }, text = "You've the look of someone who still hates the humans. Keep it for the battlefield, because in my valley the Warchief's peace is an order." },
        { id = "h_young", when = { maxLevel = 10 }, text = "Fresh from the Valley of Trials, by the look of you. Don't get lost in the Drag, and don't buy anything a goblin calls a bargain." },
        { id = "h_vet", when = { minLevel = 50 }, text = "You've seen real fighting; it's in how you stand. The young ones here could learn something from watching you walk, so walk slowly." },
        { id = "h_druidcl", when = { race = "Tauren", class = "DRUID" }, text = "A tauren druid, eh? Mind the recruits, because they've heard your kind can turn into bears, and half of them want to find out whether they could win." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "The Warchief walks the shaman's path himself, so you'll hold yourself to his standard in my valley, and that means no lightning near the inn." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" }, text = "Keep your axe in its loop while you're in my valley, and save the swinging for Ragefire Chasm." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" }, text = "A beast in my valley, hunter? Keep it close near the inn, because the recruits are bored enough to start something with it." },
        { id = "h_cl_ony", tags = { "news" }, when = { cleared = "Onyxia's Lair", faction = "Horde" }, text = "So you've been into Onyxia's lair and come out with your hide on. Every grunt in the Valley of Strength has heard about it, and half of them are lying about having been there with you." },
      },
      again = { { id = "h_again", text = "Walk with me if there's more. I'm on my rounds." } },
      choices = {
        { text = "I've been fighting the Alliance on the front, Overlord.", next = "dd_honor", when = { honorKills = { min = 100 } } },
        { text = "You watch me closer than anyone else in the valley, Overlord.", next = "prej_runthak", when = { prejudiced = true } },
        { text = "Do you trust priests in Orgrimmar, Overlord?", next = "xhpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "The Warchief still walks the shaman's path, I hear.", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "Could any recruit beat a tauren in bear form, Overlord?", next = "druid_q", when = { class = "DRUID" } },
        { text = "Who was the city named for?", next = "name" },
        { text = "You must see plenty of trouble in the city.", next = "trouble" },
        { text = "How do I find my way around?", next = "around" },
        { text = "I keep my blades hidden in the city, Overlord.", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "The Valley of Spirits trains good mages, Overlord.", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "What's down in Ragefire Chasm, Overlord?", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "Is there game worth hunting near Orgrimmar, Overlord?", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde" } },
        { text = "Do you trust a Forsaken paladin, Overlord?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "Onyxia is dead, Overlord.", next = "xcl_ony", when = { cleared = "Onyxia's Lair", faction = "Horde" } },
        { text = "We're gathering a war band, Overlord. Any counsel?", next = "xpt_runthak", when = { party = { size = { min = 2 } } } },
        { text = "Dismissed, Overlord.", next = "END" },
      },
    },
    name = {
      lines = { { id = "n_default", text = "Orgrim Doomhammer, the Warchief before Thrall, who died fighting free of the humans and gave Thrall his armour and his hammer. And the land outside is Durotar, for Durotan of the Frostwolves, Thrall's father. Remember both names." } },
      choices = {
        { text = "I'll honour them both.", next = "BACK", reply = "Both, aye. Remember who you are and who paid for it. Lok'tar ogar.", fx = { affinity = 2, align = { honor = 1 } } },
        { text = "Dead heroes don't win new wars.", next = "BACK", reply = "They won the war that freed you. Remember that, grunt.", fx = { align = { honor = -1 } } },
        { text = "You must have known Doomhammer.", next = "name_dead" },
        { text = "Do you still hate the humans who held you?", next = "humans_op" },
      },
    },
    name_dead = {
      lines = { { id = "nd_default", text = "I saw him once, from the back of a crowd of slaves he'd just freed, and he looked tired and enormous. I've never forgotten either thing." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    humans_op = {
      lines = {
        { id = "hu_default", text = "Hate is for recruits, and I'm too old to waste the breath on it. But you young ones never saw a camp, so I'll ask you instead: what do you make of the humans?" },
        { id = "hu_undead", when = { race = "Scourge" }, text = "You were one of them once, so I'll hear this with some interest. What do you make of the living humans now, recruit?" },
      },
      choices = {
        { text = "They built the camps. I'll never forgive them.", next = "hu_hate", fx = { affinity = 1, align = { light = -1 }, opinion = { humans = "hate" } } },
        { text = "Some are honorable. A human freed the Warchief.", next = "hu_respect", fx = { align = { light = 1 }, opinion = { humans = "respect" } } },
        { text = "They're dangerous, and there are more of them. Keep watch.", next = "hu_danger", fx = { trait = { cautious = 1 }, opinion = { humans = "dangerous" } } },
        { text = "Their own prince burned my city. I trust none of them.", next = "hu_undead_r", when = { race = "Scourge" }, fx = { opinion = { humans = "distrust" } } },
        { text = "Can we turn to something else, Overlord?", next = "BACK" },
      },
    },
    hu_hate = {
      lines = { { id = "huh_default", text = "Save that for the Valley of Strength and the battlefield. The Warchief's peace is an order, and I enforce orders." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    hu_respect = {
      lines = { { id = "hur_default", text = "Taretha Foxton, aye, and the Warchief still says her name. I've no love for humans, but that one earned her name." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    hu_danger = {
      lines = { { id = "hud_default", text = "That's a soldier's answer, and the right one. Hate makes a grunt stupid, and watching keeps him alive." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    hu_undead_r = {
      lines = { { id = "huu_default", text = "Arthas. Even we heard that name in the camps, and your people have more cause than mine, recruit." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    trouble = {
      lines = { { id = "t_default", text = "Drunks at the Broken Tusk, thieves in the Drag, and quarrels between clans that ended a generation ago. And there are whispers about cultists down in Ragefire Chasm, under the Cleft of Shadow, which the Warchief takes more seriously than he lets on." } },
      choices = {
        { text = "Cultists, right under the city.", next = "trouble_chasm" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    trouble_chasm = {
      lines = { { id = "tc_default", text = "The Burning Blade, or so they say, hiding in the fire under our feet with troggs for company. If you're strong enough, go down and clear them out, but don't let anyone in the Cleft see you going." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    around = {
      lines = { { id = "a_default", text = "You're in the Valley of Strength, with the bank, the auction house and the inn. Go north up the Drag for the shops and the Cleft of Shadow, west for the Valley of Spirits and the trolls, and east for the Valley of Honor and its trainers." } },
      choices = {
        { text = "And Grommash Hold?", next = "around_hold" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    around_hold = {
      lines = { { id = "ah_default", text = "At the top of the Drag, in the Valley of Wisdom; you can't miss it. Speak respectfully in front of the Warchief, and do not touch the hammer." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
  },

  topics = {
    burning_blade = { { id = "tp_blade", text = "Traitors who miss the demons. I'd hang them all from the city walls, if the Warchief would let me." } },
    wailing_caverns = { { id = "tp_caverns", text = "A druid's den in the Barrens with something sick inside it. That's the tauren's mess, but our young ones go and help." } },
    thrall = { { id = "tp_thrall", text = "The Warchief's word is law in this city, and I'm the one who makes sure it's heard. If you've got a problem with that, you've got a problem with me." } },
    forsaken = { { id = "tp_forsaken", text = "The Forsaken are Horde, the Warchief says, and so they're Horde. I don't have to like it, and I don't, but I'll follow orders." } },
    sylvanas = { { id = "tp_sylvanas", text = "The Banshee Queen is the Warchief's ally, and she's never once given me a reason to trust her. I'll wait for one." } },
    theramore = { { id = "tp_theramore", text = "Theramore's soldiers sit across the water and make eyes at our coast. If they ever try anything, Orgrimmar will remind them why the Horde is feared." } },
    centaur = { { id = "tp_centaur", text = "The Kolkar and their kin are a threat to every road in the Barrens. If I had my way, we'd ride them into the sea, but the Warchief prefers to keep them guessing." } },
    _none = { { id = "tp_none", text = "That isn't my concern unless it starts a fight in my valley. Lok'tar." } },
  },
}

---------------------------------------------------------------------------
-- Valley of Honor
---------------------------------------------------------------------------

-- Ogunaro Wolfrunner: the kennel master, who sells wolves to orcs and to friends of the city.
P:NPC {
  key = "ogunaro", id = TODO_NPC("Ogunaro Wolfrunner"), name = "Ogunaro Wolfrunner", title = "Kennel Master",
  bible = "bibles/townsfolk.md", role = "vendor", tier = "service",
  communities = { "orgrimmar" }, temper = { "warm" }, values = { "loyal", "proud" },
  impression = {
    first = "He knows every one of his wolves by name.",
    third = "{name} met Ogunaro Wolfrunner, the kennel master who raises the riding wolves of Orgrimmar.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Easy with the pups, friend, though they love you. Come, let them nip you kindly." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Keep your hands from the pups. They nip, and they mean it, around you." },
    { id = "g_hi", text = "Mind the pups; they nip, but they mean it kindly, the way a good orc does." },
    { id = "g_orc", when = { race = "Orc" }, text = "{g:Brother|Sister}! Come and meet the new litter. There's a grey one that looks at you like an old chieftain." },
    { id = "g_back", when = { metBefore = true }, text = "Back to visit the wolves, are you? They remember your smell, and a wolf doesn't bother remembering just anyone." },
  },

  notice = {
    { id = "n_lock_armor", cat = "lock_armor", when = { class = "WARLOCK", aura = { 687, 696, 706, 1086, 11733, 11734, 11735 } },
      text = "My wolves are growling at your armour, not at you, because that hide you've wrapped yourself in came off something they'd dearly like to kill. Stand back from the kennel gate, or one of the pups will try." },
  },
  start = "hello",
  nodes = {
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "A wolf judges you by how you treat it, and nothing else. My people learned that light on the end of a human's hammer, but a wolf knows nothing of the camps, so if it takes you, I'll sell it to you, as long as the city has accepted you too." } },
      choices = {
        { text = "I'll earn the wolf's trust, and the city's.", next = "BACK", reply = "The wolf will know it before the city does. Earn both, and you'll ride well.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "A wolf is a mount. I'll pay and take one.", next = "BACK", reply = "Then pick one that'll have you, and see how far it carries you. A mount's not a wolf.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xhpriest = {
      big = true,
      lines = { { id = "xhpriest_default", text = "Some will and some won't, the same as orcs. A wolf that's been hurt in a fight remembers who held it down, so if you'd mend one, let it see your hands first and speak to it the whole while, because they trust a voice before they trust a touch." } },
      choices = {
        { text = "I'll mend them gently, the way you'd want.", next = "BACK", reply = "Let them see your hands before you touch them, and they'll lie still for you.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "A wolf that bites its healer deserves to limp.", next = "BACK", reply = "Then they'll limp, and they'll remember you. Be gentler, friend.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Better than many riders, though I'd not say that in the Valley of Honor. A war wolf learns to snap at the legs of anything that charges and keep its rider in the saddle, so treat yours like a shield-brother and it'll carry you out of fights you had no business walking into." } },
      choices = {
        { text = "A wolf is a shield-brother. I'll treat mine that way.", next = "BACK", reply = "Then it'll keep you in the saddle when nothing else will. I've seen a wolf drag its rider out of a Kolkar camp by the collar.", fx = { align = { honor = 1 } } },
        { text = "A wolf is a mount. I'll ride it till it drops.", next = "BACK", reply = "Then it'll drop somewhere in the Barrens, and you'll walk the rest of the way. Don't come back for another.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Every one, and a stubborn one at that. The shamans say a wolf's spirit is part beast and part wind off the old plains of Draenor, and when one of mine dies I sit with it until the spirit has gone, because a wolf should never run alone." } },
      choices = {
        { text = "A wolf that served the Horde deserves that kindness.", next = "BACK", reply = "Every one of them does. I buried my first wolf out by the Southfury, and I still go and sit with her.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "A wolf is a mount, and mourning it seems a waste.", next = "BACK", reply = "A waste? Then you'll never have a wolf that loves you, and that's your loss, not mine.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    druid_q = {
      lines = { { id = "dq_default", text = "A wolf raised by my hand knows no other life, and I've never seen one that didn't want to run beside its rider. Still, I'll admit the wild wolves of Durotar look at mine as if they pity them." } },
      choices = {
        { text = "A wolf's place is beside its rider.", next = "BACK", reply = "Mine are happiest there. The wild wolves can pity all they like.", fx = { align = { order = 1 } } },
        { text = "Every wolf should know the wild at least once.", next = "BACK", reply = "Could be I'll let one run someday. But mine know where home is.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xrogue_default", text = "They'd make terrible ones for you, because a wolf howls when it smells a stranger and goes quiet when it smells a friend. You'll have to earn their silence like any orc, by feeding them and never sneaking up on them." },
      },
      choices = {
        { text = "I'll earn it honestly, then.", next = "BACK", reply = "Then they'll go quiet for you in time. Feed them by hand, and never come up behind them.", fx = { align = { honor = 1 } } },
        { text = "Silence can be bought with meat. I'll manage.", next = "BACK", reply = "Meat buys silence, maybe, but not trust. They'll know the difference.", fx = { align = { honor = -1 } } },
        { text = "How do you train a wolf to carry a rider?", next = "train" },
      },
    },
    xwarlock = {
      big = true,
      lines = {
        { id = "xwarlock_default", text = "They don't fear it, they hate it, and they're right to. A wolf knows a thing that doesn't belong in the world before you do, so keep that thing away from my kennels, or I can't answer for what's left of it." },
        { id = "xwarlock_demon", when = { pet = { type = "Demon" } }, text = "They don't fear them, they hate them, and listen to them now, because every wolf in my kennels is snarling at the thing you brought. A wolf knows what doesn't belong in the world before you do, so take your {pet} out of here, or I can't answer for what's left of it." },
      },
      choices = {
        { text = "I'll keep it away. Your wolves are wise.", next = "BACK", reply = "Thank you, and they'll thank you too. Keep it far.", fx = { align = { light = 1 } } },
        { text = "Your wolves will learn their place.", next = "BACK", reply = "Their place is beside their riders, and that thing's place is far away. Keep it there.", fx = { align = { light = -1 } } },
        { text = "Have orcs always ridden wolves?", next = "history" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "They'll carry anyone the city has properly accepted, and a troll or Forsaken mage who's earned that can ride one of mine, though not before. Don't ever freeze one to stop it running, because I'll hear about it, and so will the wolf." },
      },
      choices = {
        { text = "I'd never harm a wolf, Ogunaro.", next = "BACK", reply = "Someday, once you've earned it, you'll ride one of mine.", fx = { align = { light = 1 } } },
        { text = "A mount that bolts gets frozen. That's that.", next = "BACK", reply = "Not on one of mine, you won't, and Kildar will hear about it. Mind yourself.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A Forsaken paladin wants to see the wolves. They'll smell the grave on you, and they'll smell that light too, so stand still and let them decide." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "The wolves don't care what you pray to, but they'll know if you're afraid of them, so don't be." },
        { id = "h_default", key = true, text = "Ogunaro Wolfrunner, kennel master. I raise the wolves the Horde rides to war, as our clans did on Draenor, and each pup in these kennels was raised by my hand. Have you come to look, or have you come to buy?" },
        { id = "h_orc", when = { race = "Orc", minLevel = 40 }, text = "You're ready for one of my wolves, and they can tell. Come and choose, though the truth is the wolf will choose you." },
        { id = "h_friend", when = { ["not"] = { race = "Orc" }, reputation = { faction = "Orgrimmar", min = "exalted" } },
          text = "The whole city speaks well of you, so I'll sell you a wolf, whoever your people are. Come and choose one." },
        { id = "h_druidcl", when = { class = "DRUID" }, text = "Ha! The wolves smell something on you they can't name, and look, they've gone quiet, which is more respect than they show most orcs." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "A shaman! The wolves know your kind, because the Frostwolves have run with shamans for as long as there have been Frostwolves, and see, they're already watching you." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" }, text = "I'd wager you've come for a wolf to ride into battle. Every warrior does, once they've crossed the Barrens on their own feet." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Horde" }, text = "Careful, mage. My wolves don't like the smell of burnt air, so keep your hands still while you're in the kennels." },
        { id = "h_frostwolf", when = { origin = "orc_frostwolf" }, text = "A Frostwolf, in my kennels! Look at them, they've all come to the bars, because they smell Alterac snow on you even after all this way. I've never raised a white one, and I'm green with jealousy." },
      },
      again = { { id = "h_again", text = "The wolves are listening, so ask nicely if there's more." } },
      choices = {
        { text = "Do your wolves let a priest tend their wounds?", next = "xhpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "I'd guess wolves have spirits of their own, Ogunaro.", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "Do the wolves mind being raised for war?", next = "druid_q", when = { class = "DRUID" } },
        { text = "Show me your wolves.", next = "BUSINESS" },
        { text = "Only orcs may buy one?", next = "orcs", when = { ["not"] = { race = "Orc" } } },
        { text = "How do you train a wolf to carry a rider?", next = "train" },
        { text = "Orcs have always ridden wolves, haven't they?", next = "history" },
        { text = "My companion is a wolf too.", next = "hunter", when = { class = "HUNTER", pet = { family = "Wolf" } } },
        { text = "The Frostwolves raise theirs differently, Ogunaro.", next = "xfrost", when = { origin = "orc_frostwolf" } },
        { text = "Your wolves would make good lookouts for a rogue.", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "Do your wolves fight beside their riders, Ogunaro?", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "Your wolves must hate what follows me, Ogunaro.", next = "xwarlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "Will your wolves carry a mage, Ogunaro?", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "Will your wolves accept a paladin rider?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "I'll come back.", next = "END" },
      },
    },
    orcs = {
      lines = { { id = "o_default", text = "Before the Dark Portal, before the camps, there were orcs and wolves together, and I won't sell that bond to just anyone. Earn the city's full trust and I'll sell you one, whatever you are. Plenty of tauren and trolls have." } },
      choices = {
        { text = "That's fair. Trust should be earned.", next = "BACK", reply = "It should, and I'm glad you see it. Earn it, and I'll sell you a wolf.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Gold should be enough for any merchant.", next = "BACK", reply = "Gold is enough for a goblin, not for me. Earn the city's trust.", fx = { align = { honor = -1 } } },
      },
    },
    train = {
      lines = { { id = "t_default", text = "Slowly, and from the day they open their eyes. They learn your weight before they learn your voice, so I carry them across my shoulders as pups and then I let them carry me. By the time they're grown, they think it was their idea." } },
      choices = {
        { text = "I'd guess they refuse a rider now and then.", next = "train_refuse" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    train_refuse = {
      lines = { { id = "tr_default", text = "Now and then, and I don't argue with them. A wolf that won't carry you will throw you in the middle of a charge, so I'd rather it said so in my kennel than in the Barrens." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    history = {
      lines = { { id = "hi_default", text = "Since long before the Horde, on the old world. The Frostwolves are named for them, and the wolves they keep in Alterac are as white as the snow. Mine are smaller and greyer, but they're as loyal as any." } },
      choices = { { text = "Can we turn to something else?", next = "BACK", fx = { learn = { "alterac" } } } },
    },
    hunter = {
      lines = { { id = "hu_default", text = "So I see, and a fine one. Bring {pet} round to the kennels any time; mine will want to smell your wolf, and your wolf will want to show off. Feed it before you leave, though, or it'll steal from mine." } },
      choices = { { text = "I have another question for you.", next = "BACK", fx = { affinity = 2 } } },
    },
    xfrost = {
      big = true,
      lines = {
        { id = "xfr_default", text = "Do they? Then tell me, because I've only heard it third-hand from a grunt who'd been to Alterac once. I raise mine for the Horde's charges, to carry anyone the city trusts, but I've heard your clan keeps a wolf for one rider all its life and won't let another touch it. Which way is right, do you think?" },
      },
      choices = {
        { text = "One wolf, one rider. That's a bond, not a mount.", next = "BACK", reply = "I've heard it said, and it sounds right to me. Maybe I'll try it someday.", fx = { affinity = 1, align = { order = -1 }, learn = { "alterac" } } },
        { text = "Your way. The Horde needs wolves more than bonds now.", next = "BACK", reply = "I'll keep raising them for the Horde. But I envy your clan its bonds.", fx = { affinity = 1, align = { order = 1 }, learn = { "alterac" } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },

  topics = {
    alterac ={ { id = "tp_alterac", text = "The Frostwolves' mountains. The wolves there are bigger than mine, and I'm not too proud to say so." } },
    thrall = { { id = "tp_thrall", text = "The Warchief rides a frost wolf from the mountains of Alterac. That beast is the finest I've ever seen, and I've seen a great many wolves." } },
    forsaken = { { id = "tp_forsaken", text = "Few Forsaken ride my wolves, because most wolves won't have them until they've earned it. I don't blame the wolf, and the Forsaken don't seem to mind." } },
    darkspear = { { id = "tp_darkspear", text = "The trolls ride raptors, and they love them the way I love my wolves. I've never understood it, but I respect it." } },
    _none = { { id = "tp_none", text = "Wolves are what I know, and that's about all. Ask the wolves; they're better company than half this city." } },
  },
}

-- Lumak: the fishing trainer, who learned to fish because the camps never fed anyone enough.
P:NPC {
  key = "lumak", id = TODO_NPC("Lumak"), name = "Lumak", title = "Fishing Trainer",
  bible = "bibles/townsfolk.md", role = "trainer", tier = "service",
  communities = { "orgrimmar" }, temper = { "calm" }, values = { "patient", "practical" },
  notices = { "profession", "lock_breath" },
  impression = {
    first = "A quiet river was the first peace he had after the camps.",
    third = "{name} heard how Lumak, fishing trainer of Orgrimmar, found his first peace by a river after the camps.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Sit, friend. You know how to sit still. Come, let's fish together." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Sit if you like. Fishing teaches patience. You could use some." },
    { id = "g_hi", text = "Sit if you like. Fishing teaches you to sit still before it teaches you anything else." },
    { id = "g_back", when = { metBefore = true }, text = "Welcome to the river. Caught anything, or only weeds and old boots?" },
    { id = "g_camp", when = { origin = "orc_camp_born" }, text = "Sit down, camp child. You'll not remember a river from behind the fence either, I'd guess, only the trough, so let me show you what water is for when nobody's guarding it." },
  },

  notice = {
    { id = "n_angler", cat = "profession", when = { profession = { name = "Fishing", min = 150 } },
      text = "You hold yourself like an angler now, with your shoulders loose and your eyes on the water. I can always tell." },
    { id = "n_lock_breath", cat = "lock_breath", when = { class = "WARLOCK", aura = { 5697 } },
      text = "You're breathing slow and easy, like someone who's just come up from the bottom of a lake, and I'd wager you could stay down there all day. Do you know what an orc could catch if he never had to come up?" },
  },

  start = "hello",
  nodes = {
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "It does. The guards had a priest who glowed like that when he blessed them, and never once did he bless us. But you didn't stand on that wall, and the fish don't know the difference, so cast your line and we'll leave the past on the bank." } },
      choices = {
        { text = "I'll leave it there with you, then.", next = "BACK", reply = "Good, friend. Cast your line, then, and let the river do the talking.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "The past is the past. It's not my concern.", next = "BACK", reply = "It's mine, though, and I carry it. Cast your line anyway.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xhpriest = {
      big = true,
      lines = { { id = "xhpriest_default", text = "I never called it that, but I suppose it is. After the camps I couldn't sit still without my hands shaking, and a pole and a quiet river were the first things that let them stop, so whatever you'd call that, I'm grateful for it." } },
      choices = {
        { text = "Peace you find yourself is still a gift worth honouring.", next = "BACK", reply = "I'm grateful for it every morning I sit here. Not many see it that way.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "It's only fishing, Lumak. The peace was yours alone.", next = "BACK", reply = "Maybe it is, but I'd not have found it without the river. Fish with me sometime.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Bellies, friend. An army marches on them, and the Barrens won't feed you unless you know where to look. The Southfury runs past the city full of fish. A grunt who can catch his own supper won't sit by a cold fire waiting for a supply kodo that never comes." } },
      choices = {
        { text = "A warrior should never be a burden on the supply lines.", next = "BACK", reply = "Then fish, soldier, and you'll eat well on the road while the others chew hardtack.", fx = { align = { order = 1 } } },
        { text = "Fishing is peon work. I'll take my rations.", next = "BACK", reply = "Rations run out, and they always run out. Learn anyway; I won't tell anyone.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Closer than most hunters think. You read the water the way you read tracks, you wait where the prey wants to be, and you never take more than you'll eat, because the river remembers greed the same way the plains do." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Closer than most hunters think, because you read the water the way you read tracks and never take more than you'll eat. Your {pet} would like a fish, I think, by the way it's watching my bucket, so go on and give it one." },
      },
      choices = {
        { text = "Take only what you'll eat. That's the rule I live by.", next = "BACK", reply = "That's the hunter's way and the fisher's way both. The river will remember you for it.", fx = { align = { honor = 1 } } },
        { text = "I'd rather fill the bucket while the fish are biting.", next = "BACK", reply = "Then the river will run dry, and you'll be sorry. Take only what you eat.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Help, if you're patient with them, and patience is the only bait I've ever needed. On a still morning at the river below the city I can feel something watching the line with me, and I haven't felt alone out there since the camps." } },
      choices = {
        { text = "Peace on the river is a gift worth guarding.", next = "BACK", reply = "It is. Sit with me, if you like; the bank's big enough for two.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "The water gives what you take from it, and that's all.", next = "BACK", reply = "Maybe it is, but I feel something more out there. Fish with me and see.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xrogue_default", text = "Patience, aye, though a fish doesn't hold a grudge when you catch it. I learned to fish in the internment camps, from an old orc who said the river was the one thing the humans couldn't lock up, and I've been patient ever since." },
      },
      choices = {
        { text = "Then let patience bring you peace as well as fish.", next = "BACK", reply = "More than I can say. Some mornings I forget I ever held an axe.", fx = { align = { light = 1 } } },
        { text = "Patience is a weapon, and I use it like one.", next = "BACK", reply = "A good one, too. But the river taught me to use it gently.", fx = { align = { light = -1 } } },
        { text = "Why did you take up fishing?", next = "why" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "Freeze it and you'd scare off every fish from here to Razor Hill. Fishing's about letting the river come to you, and no spell has ever caught a fish worth eating." },
      },
      choices = {
        { text = "Then I'll learn the old way, with a pole.", next = "BACK", reply = "Then sit down here. The river will teach you more than any spell, though it takes its time about it.", fx = { align = { order = 1 } } },
        { text = "Frozen fish are still fish. I'll take the shortcut.", next = "BACK", reply = "Frozen fish taste like ice, friend. Learn the old way.", fx = { align = { order = -1 } } },
        { text = "Where's good fishing near Orgrimmar?", next = "where" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "I try to, because I fished a pool dry in my first year out of the camps and it never came back. Now I throw the small ones in and leave a stretch alone each season, though most orcs laugh when they see me do it." } },
      choices = {
        { text = "That's the right way. Take only what you need.", next = "BACK", reply = "It is. The young grunts empty the river in a week and wonder why it's quiet in the next.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Fish don't keep promises. Catch what you can while you can.", next = "BACK", reply = "They don't, but the river does. Leave a little for next season.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xwarlock = {
      big = true,
      lines = {
        { id = "xwarlock_default", text = "I found mine on a river after the camps, and I had more to forget than most. Sit by the water in the Valley of Spirits, send that shadow of yours away for an hour, and see whether the fish teach you something it can't." },
        { id = "xwarlock_demon", when = { pet = { type = "Demon" } }, text = "I found mine on a river after the camps, and I had more to forget than most. Your demon is staring at my lines like it means to burn them, so send it away for an hour, sit by the water in the Valley of Spirits, and see whether the fish teach you something it can't." },
      },
      choices = {
        { text = "I'll try it, Lumak. Some quiet would do me good.", next = "BACK", reply = "Send it away for an hour and see what you hear. It may surprise you.", fx = { align = { light = 1 } } },
        { text = "I don't need peace. I need power.", next = "BACK", reply = "Then I pity you. What I found on the river can't be had any other way.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A dead paladin wants to fish. Well, the river doesn't care, and it was a river that gave me my first peace after the camps, so sit down." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "Come down to the river, priest. Sit a while if you like; the water's the quietest temple in Orgrimmar." },
        { id = "h_default", key = true, text = "Lumak. I teach fishing, though most orcs who walk past me think it's a job for peons. Then they spend a week in the Barrens with nothing but dry jerky, and they come back asking for a pole." },
        { id = "h_troll", when = { race = "Troll" }, text = "A Darkspear wants fishing lessons from an orc? Your people were fishing off the Echo Isles before mine ever saw the sea. You could probably teach me." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "Hush, shaman. Keep your voice low, because the water spirits are easier to frighten than the fish, and a good deal harder to catch." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Horde" }, text = "A druid, here at the river. Sit down and be quiet a while, because you'll know better than most that the water gives more to those who wait for it." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" }, text = "A warrior with a fishing question, I hope? Plenty come to me after a long patrol, wanting something to do with their hands that isn't killing." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" }, text = "You'll know about patience already, hunter, so you'll make a better fisher than any warrior, though I'll not tell them I said it." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Horde" }, text = "You want to fish? Good, because a quiet river is the best place to forget whatever you've been listening to." },
      },
      again = { { id = "h_again", text = "Something else? Keep your voice low; voices carry over water." } },
      choices = {
        { text = "Is fishing a kind of prayer for you, Lumak?", next = "xhpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "Do the water spirits help or hinder a fisherman?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "You seem to take only what the water can spare, Lumak.", next = "xdruid", when = { class = "DRUID", faction = "Horde" } },
        { text = "Teach me to fish.", next = "BUSINESS" },
        { text = "Where's good fishing near Orgrimmar?", next = "where" },
        { text = "You took up fishing for a reason, I'd guess.", next = "why" },
        { text = "Fishing is a waste of a warrior's time.", next = "waste" },
        { text = "Fishing teaches patience, Lumak. So does my trade.", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "I could freeze the river and pick the fish out.", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "Why would a warrior need to fish, Lumak?", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "Fishing can't be much like hunting.", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde" } },
        { text = "Could someone who hears whispers find peace fishing, Lumak?", next = "xwarlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "Does the Light remind you of the camps, Lumak?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "Farewell, Lumak.", next = "END" },
      },
    },
    where = {
      lines = { { id = "w_default", text = "The coast below Razor Hill, for a start, and the shore by Sen'jin Village, where the trolls will tell you you're doing it wrong. The oases of the Barrens are good too, if you don't mind the crocolisks watching you." } },
      choices = {
        { text = "The crocolisks must bother you.", next = "where_croc" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    where_croc = {
      lines = { { id = "wc_default", text = "Only when I catch something they wanted. Throw them a small fish and they'll leave you alone, and keep the big ones for yourself." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    why = {
      lines = { { id = "y_default", text = "In the internment camps we were fed whatever the humans had left over, and some days that was nothing. When the Warchief freed us, I found a river and sat by it for three days, and I caught enough fish to feed eleven of us. I've fished ever since." } },
      choices = {
        { text = "That's a good reason.", next = "BACK", fx = { affinity = 2 } },
        { text = "I'm sorry the camps were so cruel.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
      },
    },
    waste = {
      lines = { { id = "wa_default", text = "Is it? A warrior with a fishing pole eats on the road, and one without eats his boots. Fishing taught me patience, too, and I've never met a warrior who had too much of that." } },
      choices = {
        { text = "Patience wins more fights than rage.", next = "BACK", reply = "They do. I learned that too late on the battlefield and just in time on the river.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Rage wins the ones that matter.", next = "BACK", reply = "Maybe they do, but patience lets you choose which ones those are. Think on it.", fx = { align = { order = -1 } } },
      },
    },
  },

  topics = {
    echo_isles = { { id = "tp_isles", text = "The trolls say the fishing there was the best on the coast. They don't talk about what's there now." } },
    internment = { { id = "tp_internment", text = "In the camps, I learned to fish with a bent nail and a scrap of thread, because the guards' scraps weren't enough to live on. When I was free, the first thing I did was find a river." } },
    thrall = { { id = "tp_thrall", text = "The Warchief came down to the river once and asked me to teach him to fish. He's terrible at it, but he's patient, and that's the most important thing." } },
    booty_bay = { { id = "tp_booty_bay", text = "Booty Bay's got the best fishing in the world, the goblins say, and they hold a contest every week. I'd like to try it someday, if the sharks don't get me." } },
    _none = { { id = "tp_none", text = "No idea, {class}. Throw a line in the water and think about it; that's what I'd do." } },
  },
}

-- Makaru: the mining trainer, who reads Durotar's hills like a map.
P:NPC {
  key = "makaru", id = TODO_NPC("Makaru"), name = "Makaru", title = "Mining Trainer",
  bible = "bibles/townsfolk.md", role = "trainer", tier = "service",
  communities = { "orgrimmar" }, temper = { "gruff" }, values = { "practical", "diligent" },
  notices = { "profession", "lock_shards" },
  impression = {
    first = "Durotar's hills are a map in Makaru's head, vein by vein.",
    third = "{name} was told by Makaru, who teaches mining in the Valley of Honor, to listen for the ore in the rock.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Ah, friend! Roll your sleeves up, I'll show you the good veins." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Come to dig? Roll up your sleeves, and don't waste my time." },
    { id = "g_hi", text = "Come to learn to dig? Then roll your sleeves up; there's no clean way to do it." },
    { id = "g_back", when = { metBefore = true }, text = "Still swinging a pick? Show me your hands and I'll tell you how long you've been at it." },
  },

  notice = {
    { id = "n_miner", cat = "profession", when = { profession = { name = "Mining", min = 125 } },
      text = "There's iron dust in the creases of your knuckles. You've been past the copper and the tin, then, and it shows." },
    { id = "n_lock_shards", cat = "lock_shards", when = { class = "WARLOCK", carrying = { id = 6265, min = 10 } },
      text = "Those shards in your bag glow through the cloth like an ore vein in a dark tunnel, and they're colder than any stone I ever dug. I'd not want to strike a vein of those, I'll tell you that." },
  },

  start = "hello",
  nodes = {
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "Not fear, no. The Silver Hand broke stone and orc alike to build their camps, and we remember it. A paladin swinging a pick in Durotar for the Horde is a strange sight, and I'd be lying if I said I didn't enjoy it a little." } },
      choices = {
        { text = "Then I'll dig for the Horde, and gladly.", next = "BACK", reply = "Ha! I'll enjoy watching that, after years of being told miners are peons with picks.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I dig for my own coin, not anyone's satisfaction.", next = "BACK", reply = "Dig for your coin, then. I'll enjoy it all the same, and you can't charge me for that.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xhpriest = {
      big = true,
      lines = { { id = "xhpriest_default", text = "I've seen the altars they leave behind, and the scorch marks where something was called that shouldn't have been. A miner learns to feel when the rock is wrong, and those caves feel wrong, so if your prayers can do anything about that, I'd be glad of them." } },
      choices = {
        { text = "I'll pray over those caves and cleanse what I can.", next = "BACK", reply = "Pray hard, then. I've been down there, and the rock feels wrong in a way I can't name.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Prayers won't help. Burn the altars and kill the cultists.", next = "BACK", reply = "Burn them, then, and I'll cheer. But the caves will still feel wrong.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Better than most, because mining is only swinging something heavy at something hard until it gives up. The copper in Durotar's hills will do to start with, and when you're ready, the Barrens has tin and silver, though the Venture Company goblins will tell you they own it all." } },
      choices = {
        { text = "I'll dig my own ore and forge my own blade.", next = "BACK", reply = "A warrior with sense! Start with the copper in the gullies, and the forge will do the rest.", fx = { align = { order = 1 } } },
        { text = "Let the peons dig. I'll buy the ore.", next = "BACK", reply = "Miners know exactly what you're worth to them, and they'll charge a miner's prices for it.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "The hills around Razor Hill and the canyons near Skull Rock are thick with copper, and the harpies of Dustwind Cave nest on some of the best of it. Keep an eye on the cliffs while you track, and you'll come home with more than hides." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "The hills around Razor Hill and the canyons near Skull Rock are thick with copper, and the harpies of Dustwind Cave nest on some of the best of it. Mind your {pet} near the cliff edges, though, because a beast after a lizard doesn't look where it's running." },
      },
      choices = {
        { text = "I'll take what ore I need and leave the rest.", next = "BACK", reply = "Good. The hills around this city have given enough for its walls already.", fx = { align = { honor = 1 } } },
        { text = "Every vein I pass is coin. I'll strip them all.", next = "BACK", reply = "The hills will run dry, and so will your coin. Take what you need.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Not in words, but I listen before I swing the pick, and stone tells you when it's angry if you're quiet enough. The shamans say the earth spirits of Durotar are hard and slow to forgive, and every vein I've worked agrees with them." } },
      choices = {
        { text = "Ask first and dig carefully. That's the right way.", next = "BACK", reply = "The stone will be kinder to you for it. I've seen what happens to the ones who don't listen.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "The ore is there to be taken, so I'll take it.", next = "BACK", reply = "The stone will remember, and it doesn't forgive. Dig carefully.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Deep scars, and I'll not pretend otherwise, because Durotar heals slower than any land I know. But Orgrimmar's walls had to come from somewhere, and better the Horde digs its own stone than begs it from anyone." } },
      choices = {
        { text = "The Horde needs walls. The hills can bear the cost.", next = "BACK", reply = "They already have. Every wall you see came out of these hills, and I dug some of it.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Then dig less, and let the hills heal before the city grows.", next = "BACK", reply = "That's tauren talk, but maybe you're right. Let them heal.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xrogue_default", text = "Anyone can, if they respect the rock, because it fights fair and only punishes the careless. Rogues pick up the trade quickly, too, because you already know how to find the weak point and wait for the right moment to strike." },
      },
      choices = {
        { text = "I'll learn it properly and respect the rock.", next = "BACK", reply = "Respect will teach you faster than strength, because most come in thinking the rock owes them something.", fx = { align = { honor = 1 } } },
        { text = "Easier to pick a miner's pocket than the rock.", next = "BACK", reply = "Ha! Maybe, but the rock pays better. Learn the trade.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "Every mage I've met wants a wand and a ring, and the ore for both comes out of a hill somebody had to dig. Start with the copper in the hills around Razor Hill, and don't try to melt the rock with fire, because it's been tried, and it only cracks." },
      },
      choices = {
        { text = "I'll learn the trade your way, Makaru.", next = "BACK", reply = "Then we'll start with copper, same as I did, and go from there.", fx = { align = { order = 1 } } },
        { text = "I'll find my own way to work the rock.", next = "BACK", reply = "Then don't melt the rock, at least. It ends badly.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xwarlock = {
      big = true,
      lines = {
        { id = "xwarlock_default", text = "They fear cave-ins, and anything that makes a loud noise in a narrow tunnel, and the things you keep do both. Dig with your own hands, and let the rock teach you the patience your power doesn't, because it will, whether you want it to or not." },
        { id = "xwarlock_demon", when = { pet = { type = "Demon" } }, text = "They fear cave-ins, and anything that makes a loud noise in a narrow tunnel, and your demon has been scraping at my ore cart since you walked in. Dig with your own hands, and let the rock teach you the patience your power doesn't, because it will, whether you want it to or not." },
      },
      choices = {
        { text = "I'll dig with my own hands, then.", next = "BACK", reply = "The rock will teach you patience, whether you want it or not. Mine took twenty years.", fx = { align = { order = 1 } } },
        { text = "What serves me could dig faster than any miner.", next = "BACK", reply = "And bring the roof down on your head the first time it gets bored. Dig with your hands.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A Forsaken paladin with a pick? The rock won't care about your Light, but it'll test your back, if the dead still have backs that ache." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "Priests don't often want to learn mining, I expect, but you'll want to know which caves the Burning Blade have taken, and I can tell you that." },
        { id = "h_default", key = true, text = "Makaru, and I teach mining. The city was built from the stone of these hills by orcs who'd been slaves a year before, and every forge in the Valley of Honor burns ore that somebody dug out with a pick and a bad back." },
        { id = "h_smith", when = { profession = "Blacksmithing" }, text = "A smith! Then you know what bad ore does to a blade, so learn to dig your own and never trust a stranger's bars." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "Welcome to the miners' hall, shaman. You'll ask the earth's leave before you dig, I suppose, and I won't laugh at you for it, because the hills here have dropped a roof on more than one miner who didn't." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Horde" }, text = "A druid among the miners. You'll not like what a pick does to a hillside, I expect, so say your piece about it now and let's be done with it." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" }, text = "That's a strong back on you, warrior! You'd swing a pick as well as an axe, and the forges in the Valley of Honor would thank you for it." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" }, text = "A hunter. You'll be out in the hills more than anyone, so you'll pass more copper veins than anyone, and I'd learn to see them if I were you." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Horde" }, text = "You'll know about locks, rogue, and the rock is only a lock nobody's picked yet." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Horde" }, text = "Come to the mines, mage? You'll find the rock doesn't care how clever you are." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Horde" }, text = "Keep whatever's following you out of the tunnels, because the miners are jumpy enough already." },
      },
      again = { { id = "h_again", text = "The light's going in the hills, so make it quick." } },
      choices = {
        { text = "Have you seen what the Burning Blade do in the caves?", next = "xhpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "I'd guess you ask the earth's leave before you dig.", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "All this digging must scar the hills, Makaru.", next = "xdruid", when = { class = "DRUID", faction = "Horde" } },
        { text = "Warriors must make good miners, Makaru.", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "Where's the best ore in Durotar, Makaru?", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde" } },
        { text = "Teach me mining.", next = "BUSINESS" },
        { text = "Where can I find ore near here?", next = "where" },
        { text = "What makes a good miner?", next = "good" },
        { text = "Someone must buy all that ore.", next = "who" },
        { text = "Can a rogue learn mining, Makaru?", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "Is mining worth a mage's time, Makaru?", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "Would the miners fear someone like me, Makaru?", next = "xwarlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "Do orcs still fear the Light, Makaru?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "Farewell, Makaru.", next = "END" },
      },
    },
    where = {
      lines = { { id = "w_default", text = "There's copper in the hills of Durotar, if you look in the gullies and around the caves. For tin and silver, go out into the Barrens, and for iron, further still, into Stonetalon or Ashenvale." } },
      choices = {
        { text = "Any caves I should avoid?", next = "where_caves" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    where_caves = {
      lines = { { id = "wc_default", text = "Skull Rock, east of here, because the Burning Blade's cultists hide in it and they don't like visitors. Mine the copper outside it and leave the cave to someone with a bigger axe." } },
      choices = { { text = "I had something else on my mind.", next = "BACK", fx = { learn = { "burning_blade" } } } },
    },
    good = {
      lines = { { id = "g_default", text = "A strong back and a good ear. Ore sounds different from rock when the pick hits it, and once you hear the difference you'll never forget it." } },
      choices = {
        { text = "I'll learn to listen to the rock.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd rather just hit it harder.", next = "good_hard" },
      },
    },
    good_hard = {
      lines = { { id = "gh_default", text = "Expect to break more picks than veins. Plenty of young orcs have tried that, and the rock wins every time." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    who = {
      lines = { { id = "wh_default", text = "Every smith in the Valley, the engineer in his machine shop across the way, and the auction house, when the smiths have more than they need. Mine it, smelt it into bars, and someone will pay you." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
  },

  topics = {
    burning_blade = { { id = "tp_blade", text = "Cultists in the caves around Durotar. They frighten off the miners, and I'll never forgive them that." } },
    blackrock = { { id = "tp_blackrock", text = "The Blackrock clan knew more about mining than any orc alive, and some of them still do. They're up in their mountain now, digging for the wrong masters." } },
    uldaman = { { id = "tp_uldaman", text = "Uldaman's a dwarf ruin in the Badlands, and the rock there is older than anything in Durotar. I'd like to swing a pick at it, just once." } },
    gadgetzan = { { id = "tp_gadgetzan", text = "Gadgetzan's goblins buy ore from anybody who'll sell it, and they pay well. Bring them thorium, and they'll love you like a brother." } },
    _none = { { id = "tp_none", text = "I know rock, and I know what's in it. For anything else, ask some orc who works above ground." } },
  },
}

-- Saru Steelfury: the blacksmithing trainer at the forges of the Valley of Honor.
P:NPC {
  key = "saru", id = TODO_NPC("Saru Steelfury"), name = "Saru Steelfury", title = "Blacksmithing Trainer",
  bible = "bibles/townsfolk.md", role = "trainer", tier = "service",
  communities = { "orgrimmar" }, temper = { "fierce" }, values = { "proud", "diligent" },
  notices = { "wounds", "profession", "lock_taint" },
  impression = {
    first = "To Saru, an honest weapon is one the smith would carry.",
    third = "{name} met Saru Steelfury, the blacksmithing trainer at the forges of Orgrimmar.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "The sparks are flying, friend, but you never flinch. Come, let's work." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Stand back from the sparks. One burned a grunt's breeches, and I wouldn't mind if one found you." },
    { id = "g_hi", text = "Mind the sparks. One burned a hole in a grunt's breeches last week, and he's still looking for whoever laughed." },
    { id = "g_back", when = { metBefore = true }, text = "Back at my forge. Did that blade hold, or have you come to tell me otherwise?" },
  },

  notice = {
    { id = "n_wounds", cat = "wounds", place = "before", when = { durability = { max = 0.3 } },
      text = "Look at the state of that armour! Somebody's been hitting you and you've been letting them. Get it mended before you go back out." },
    { id = "n_smith", cat = "profession", when = { profession = { name = "Blacksmithing", min = 150 } },
      text = "Burn scars on the forearms. You've stood at a forge for more than a season, then, and I'll speak to you as a smith." },
    { id = "n_lock_taint", cat = "lock_taint", when = { taint = { min = 30 } },
      text = "You give off heat like a forge banked overnight, warlock, but it's the wrong colour of heat, the kind the old Horde's smiths worked under the warlocks' eyes. Keep away from my quench barrel, because I'll not have it in the steel." },
  },

  start = "hello",
  nodes = {
    xcl_brd = {
      big = true,
      lines = { { id = "xcl_brd_default", text = "You've seen their forges, and I envy you that. Dark iron comes from the mountain's heart and takes a heat no orc forge can give, so the dwarves down there make things I can only guess at from the broken pieces traders bring me. Fine weapons for a wicked master, and that's always been the trouble with good steel." } },
      choices = {
        { text = "A smith should know whose hand will hold the blade.", next = "BACK", reply = "I try, though half my orders come through goblin middlemen now, and they never say who's paying.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Good steel should go to whoever has the coin, Saru.", next = "BACK", reply = "It should, maybe, but I'd rather know whose hand holds my work. Mind it.", fx = { align = { honor = -1 } } },
        { text = "An orc could learn their craft, given time.", next = "xcl_brd2" },
      },
    },
    xcl_brd2 = {
      lines = { { id = "xcl_brd2_default", text = "Not easily, because the dwarves guard it like gold and the Thorium Brotherhood teaches only those it trusts. A few of their smiths have made some strange bargains down there, I'm told, and if I were younger I'd be tempted to make one of my own." } },
      choices = { { text = "I'll keep an eye out for their work, Saru.", next = "BACK" } },
    },
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "I'd forge it honest, the same as for any grunt. The Silver Hand's hammers came down on my people in the camps, and I've hated the shape since, but a smith judges the arm swinging it. Swing it for the Horde and it's a good hammer." } },
      choices = {
        { text = "It will only ever swing for the Horde.", next = "BACK", reply = "Then it's a good hammer, whatever shape it is, and I'll forge it gladly.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "A hammer swings where its owner chooses.", next = "BACK", reply = "True, so I look at the arm before I take the coin.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xhpriest = {
      big = true,
      lines = { { id = "xhpriest_default", text = "Everyone in Durotar should carry something, because the scorpids don't ask what you are. I'll make you a mace that's honest about what it does, and you can decide for yourself whether you'd rather heal the wound or make it." } },
      choices = {
        { text = "I'd rather heal, but I'll carry it honestly.", next = "BACK", reply = "That's honest, and honest is all I ask of anyone who walks off with my work.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I'll make whatever wound the fight needs.", next = "BACK", reply = "Good, I'll forge it honest about that too. A blade shouldn't pretend to be gentle.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "That you hit hard and sharpen seldom, like every young warrior I've met. A blade is a promise between the smith and the one who carries it, so keep the edge clean and oil it after every fight, and it'll keep its end of the bargain when a Kolkar spear comes at your ribs." } },
      choices = {
        { text = "I'll care for my blade. It's earned that.", next = "BACK", reply = "Then it'll keep its end of the bargain. Oil it after every fight, and never put it away wet.", fx = { align = { honor = 1 } } },
        { text = "When it dulls, I'll buy another. Smiths need the work.", next = "BACK", reply = "Back here often, then, and I'll take the coin. It still hurts to see good steel thrown away.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "A great deal, though a hunter rarely admits it, because arrowheads, skinning knives and the axe on your back all come from a forge like mine. A good skinning knife takes a hide off clean in one pull and a bad one tears it, and the leatherworkers will pay you for the difference." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "More than a hunter likes to admit, because your arrowheads and skinning knives all come from a forge like mine. Your {pet} doesn't care for the forge noise, I see, though I had a boar once who'd sleep right beside the anvil." },
      },
      choices = {
        { text = "A clean skinning honours the kill. I'll buy the better knife.", next = "BACK", reply = "The leatherworkers will thank you for every hide. A clean pull with a good knife is the kindest thing you can do for the kill.", fx = { align = { honor = 1 } } },
        { text = "A torn hide still sells. I'll keep my coin.", next = "BACK", reply = "For less. Buy the better knife next time.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "My teacher thought so, and he never lit a forge without a word to the flame first. I'm less sure, but I still do it, because the one morning I forgot, my best blade cracked in the quench and I never found another reason why." } },
      choices = {
        { text = "The old rites at the forge are worth keeping.", next = "BACK", reply = "I'll keep doing it. The flame seems to like it.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Good steel needs skill, not rituals.", next = "BACK", reply = "Skill matters most, I'll grant, but I'll keep speaking to the flame anyway, just in case. A cracked blade is a hard lesson to learn twice.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xrogue_default", text = "I can forge a blade for anyone, but quiet is a smith's least favourite word, because a good blade rings. Show me your dagger and I'll tell you if it's honest, though I'll warn you I'm hard on daggers." },
      },
      choices = {
        { text = "An honest blade suits me. Let it ring.", next = "BACK", reply = "Then I'll make you one that sings when you draw it, so the whole Drag knows who's coming.", fx = { align = { honor = 1 } } },
        { text = "Honest blades get noticed. I want mine silent.", next = "BACK", reply = "Then find another smith, because every blade I make rings true. I don't do quiet work, and I never will.", fx = { align = { honor = -1 } } },
        { text = "What makes a good weapon?", next = "weapon" },
      },
    },
    xwarlock = {
      big = true,
      lines = {
        { id = "xwarlock_default", text = "I forge for the Horde, even the ones who smell of the Cleft, though I don't like it. I remember what the old Horde's smiths were asked to make for the Shadow Council's rites, and I'll never put my hammer to that kind of work again." },
        { id = "xwarlock_demon", when = { pet = { type = "Demon" } }, text = "I forge for the Horde, and some of the Horde are warlocks, so yes, though I don't like it, and I like your servant warming itself at my forge even less. I remember what the old Horde's smiths made for the warlocks' rites, and I'll never put my hammer to that work again." },
      },
      choices = {
        { text = "Good. Honest steel, for honest work.", next = "BACK", reply = "Then we'll get along fine. Honest steel for honest work is the only kind I've ever forged.", fx = { align = { light = 1 } } },
        { text = "Steel is steel. Your scruples won't stop me.", next = "BACK", reply = "They won't, but they'll keep my hammer clean. Find another smith for that.", fx = { align = { light = -1 } } },
        { text = "How did orcs learn to smith?", next = "history" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Any fighter who walks out of this city should carry something they'd trust their life to, and that goes for you too. Your claws are fine in the open, but you'll be on two legs when you're tired and cornered, and that's when a good mace earns its keep." } },
      choices = {
        { text = "I'll carry your mace and fight in the open, like a warrior.", next = "BACK", reply = "When you're tired and the fight isn't over yet, you'll be glad of it.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I'll use whatever wins, claws or steel or a knife in the back.", next = "BACK", reply = "Then carry a mace anyway, for when the claws aren't enough. I'll not judge.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "A dagger, or a cap for your staff, and I'd make it honest, though you'll swing it less than you think. A weapon's only honest if the smith would carry it into battle, and I'd carry anything I made for you, so see that you do the same." },
      },
      choices = {
        { text = "I'll carry it with pride, Saru.", next = "BACK", reply = "In that case I'll make it worthy of the pride. Bring it back to me when it needs mending.", fx = { align = { honor = 1 } } },
        { text = "I'll sell it the moment I find a better wand.", next = "BACK", reply = "I'll just have to make it good enough that you won't want to. We'll see.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "Paladin, I'd want to see your hammer before I trusted you, and I'd want to know who forged it, because that matters more than who you pray to." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest at the forges. You'll want a mace, then, because a priest who carries a blade is either a liar or a Forsaken, and I've met both." },
        { id = "h_default", key = true, text = "Saru Steelfury. I teach smithing at these forges, and everything the grunts on the walls carry was hammered here by orc hands. Do you want to learn, or have you only come to watch?" },
        { id = "h_warrior", when = { class = "WARRIOR" }, text = "A warrior at my forge! Good, because you'll understand why a blade's balance matters more than its shine. Learn to make your own, and you'll never have to trust a trader's." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "A shaman at my forge! Good, because you'll want a weapon that can take a jolt of lightning, and most of what the traders sell will crack the first time you try." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Horde" }, text = "A druid at my forge, with claws you grew yourself. I'll not pretend I can make a better weapon than that, but I can make you a staff that won't split on a centaur's skull." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" }, text = "Let me see your blade, warrior, because I can tell a lot about a fighter by the nicks in the edge and how they've been kept." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" }, text = "You'll carry a knife for skinning, hunter, and an axe for when the beast gets too close, so let me see that both are sharp enough to do their work." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Horde" }, text = "A mage at my forge! You'll want a blade you'll never swing, I suppose, but I'll teach you to forge one anyway." },
        { id = "h_cl_brd", tags = { "news" }, when = { cleared = "Blackrock Depths", faction = "Horde" }, text = "You've been through the Dark Iron halls under Blackrock and walked out again. I'd give a good deal to see what's on their anvils, because no smith alive works iron the way they do." },
      },
      again = { { id = "h_again", text = "Shout it, because I've had a hammer ringing in my ear since before you were whelped." } },
      choices = {
        { text = "Should a priest carry a weapon at all, Saru?", next = "xhpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "The fire spirits must help you at the forge.", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "Should a druid carry steel at all, Saru?", next = "xdruid", when = { class = "DRUID", faction = "Horde" } },
        { text = "Teach me blacksmithing.", next = "BUSINESS" },
        { text = "What makes a good weapon?", next = "weapon" },
        { text = "How did orcs learn to smith?", next = "history" },
        { text = "Dwarven steel has a fine name, even here.", next = "dwarves" },
        { text = "Can you forge a blade that's quiet in the sheath?", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "What does my blade tell you, Saru?", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "Does a hunter really need a smith, Saru?", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde" } },
        { text = "Would you forge for someone the Warchief doesn't trust, Saru?", next = "xwarlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "What would a smith make for a mage, Saru?", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "Would you forge a hammer for a Forsaken paladin?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "I fought my way to Thaurissan's throne, Saru.", next = "xcl_brd", when = { cleared = "Blackrock Depths", faction = "Horde" } },
        { text = "Farewell, smith.", next = "END" },
      },
    },
    weapon = {
      lines = { { id = "w_default", text = "One the smith would carry himself. A blade made only to sell will break on the first good shield, and someone will die because a smith was lazy, so I don't make those, and I won't teach you to make them either." } },
      choices = {
        { text = "A smith's honour is in the steel.", next = "BACK", reply = "It is. I put my mark on every blade, and I won't put it on anything I'd be ashamed of.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Some customers only want something cheap.", next = "BACK", reply = "I send those down the Drag to the goblins. I've buried two grunts whose cheap blades snapped.", fx = { align = { honor = -1 } } },
        { text = "Where do the cheap blades come from, then?", next = "weapon_cheap" },
      },
    },
    weapon_cheap = {
      lines = { { id = "wc_default", text = "From the goblin traders in the Drag, who'll sell anything to anyone. I'd rather lose a sale to them than see my mark on a broken blade." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    history = {
      lines = { { id = "h2_default", text = "We had forges on the old world long before we came here, and our axes were famous long before the humans learned to fear them. The camps took the craft from a whole generation, and we've spent the years since teaching it again." } },
      choices = {
        { text = "Who taught you?", next = "history_teacher" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    history_teacher = {
      lines = { { id = "ht_default", text = "An old smith who'd forged for the Horde before the camps, and who'd kept it all in his head through ten years of captivity. He made me forge the same nail a hundred times before he let me touch a blade." } },
      choices = { { text = "I had something else on my mind.", next = "BACK", fx = { affinity = 1 } } },
    },
    dwarves = {
      lines = { { id = "d_default", text = "It's good, I'll admit, because the dwarves have been at it a long time and they have better mountains. But they fight like they smith, slow and stubborn, and I'll take an orc's axe in a quick fight every time." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
  },

  topics = {
    _none = { { id = "tp_none", text = "Unless it's made of metal, I'm no use to you, grunt. Ask at the inn." } },
    second_war = { { id = "tp_second_war", text = "The weapons of the Second War were heavy and crude, and they broke a lot. I make them lighter and stronger now, and I make them honest." } },
    blackrock = { { id = "tp_blackrock", text = "The Blackrock smiths were the best in the old Horde, and the dwarves in the mountain have the best now. I'd learn from either, if they'd teach me." } },
    thrall = { { id = "tp_thrall", text = "The Warchief carries Doomhammer's hammer, and I've seen it up close. It's the finest piece of smithing in Kalimdor, and I'd give my arm to make one like it." } },
  },
}

-- Nogg: the goblin engineer of the Valley of Honor, who has a machine shop and a sales pitch.
P:NPC {
  key = "nogg", id = TODO_NPC("Nogg"), name = "Nogg", title = "Engineering Trainer",
  bible = "bibles/townsfolk.md", role = "trainer", tier = "service",
  communities = { "orgrimmar" }, temper = { "eager" }, values = { "ambitious", "curious" },
  notices = { "profession", "lock_stones" },
  impression = {
    first = "He is far too cheerful about the explosions.",
    third = "{name} met Nogg, the goblin engineer who runs a machine shop in Orgrimmar's Valley of Honor.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Ah, chum! Customer and student, my favorite kind! Step right in!" },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Customer or student? Either way, chum, step in, but don't touch." },
    { id = "g_hi", text = "Customer, or student? Either way, chum, step right in and don't touch the red one, because the red one's not paid for yet." },
    { id = "g_back", when = { metBefore = true }, text = "Still got all your fingers, pal? Excellent, that puts you ahead of my last three apprentices, and they paid in advance!" },
  },

  notice = {
    { id = "n_eng", cat = "profession", when = { profession = { name = "Engineering", min = 100 } },
      text = "Oh, look at those singed eyebrows! You're an engineer, all right, chum, and a dedicated one, and dedication is my favourite thing to sell supplies to." },
    { id = "n_lock_stones", cat = "lock_stones", when = { class = "WARLOCK", carrying = { 5522, 13602, 13603, 1254, 13699, 13700, 13701 } },
      text = "Is that a firestone, chum? I could run a whole furnace off that and never pay for coal again, so don't let me near it, or I'll start taking measurements." },
  },

  start = "hello",
  nodes = {
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "Only from behind a very large crate, back when the humans ran this side of the world. Now they're on my side of the counter, dead and glowing and paying in silver, and frankly I think that's a great improvement." } },
      choices = {
        { text = "I'll pay fairly for honest goods, Nogg.", next = "BACK", reply = "Fair is my favourite word, pal, right after profit. Step right up and have a look at the merchandise.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Give me a discount and I'll keep my opinions.", next = "BACK", reply = "A discount and silence? Pal, you drive a hard bargain, and I like it. Let's talk.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xhpriest = {
      big = true,
      lines = { { id = "xhpriest_default", text = "Need is a strong word, but it's good for business, isn't it? A student who knows a healer's standing by takes bigger risks, and bigger risks make better gadgets, so I'd call you an investment and pay you in spare parts." } },
      choices = {
        { text = "Safety first, Nogg. I'll heal them, but slow down.", next = "BACK", reply = "Slow down? Pal, slow is how you lose the market. But I'll think about it.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Let them take the risks. I'll patch whatever's left.", next = "BACK", reply = "An investment I can get behind, pal! You patch, I build, and we split the market.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Ever seen a battering ram beat a sapper charge, pal? Me neither. A stick of dynamite in a crowd of quilboar does what ten axes can't. The orcs laughed at me for a year. Now the grunts on the walls ask for my bombs by name!" } },
      choices = {
        { text = "A warrior fights face to face. Bombs are for cowards.", next = "BACK", reply = "Cowards with very loud weapons, pal, and they win. Think it over.", fx = { align = { honor = 1 } } },
        { text = "If dynamite wins the fight faster, I'll carry dynamite.", next = "BACK", reply = "Now you're talkin', pal! I'll pack you a few sticks, and the short fuses are on the house.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Your aim, no, but your gun, absolutely! A good scope and some proper black powder, and you'll put a shot through a harpy's wing from the far side of a canyon, though I'll admit the first few scopes I made were mostly decorative." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Your aim, no, but your gun, absolutely, with a good scope and some proper black powder! And that {pet} of yours could use some goggles, pal; I've sold three pairs to hunters already, and only one of the beasts ate them." },
      },
      choices = {
        { text = "A true hunter relies on skill, not gadgets.", next = "BACK", reply = "Skill's great, pal, but a scope makes skill look even better, and it's on sale this week.", fx = { align = { order = 1 } } },
        { text = "If a gadget makes the kill sure, I'll buy it.", next = "BACK", reply = "Smart customer, pal, and I've got just the thing. No decorations this time.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Tried it twice, and I've still got most of my eyebrows to prove it. The orcs tell me the storm has a spirit and it doesn't like being put in a jar, and after the second time I'm inclined to agree with them." } },
      choices = {
        { text = "Leave the storm alone. Some things shouldn't be bottled.", next = "BACK", reply = "The orcs say so, and my eyebrows agree. I'll leave it alone, mostly.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "If you ever manage it, I want to see it.", next = "BACK", reply = "You'll be the first to know, pal, from a safe distance. I'll try once more.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "Depends on who's paying, pal! Magic's flashy, sure, but my gadgets don't need a nap after every fight, and when they blow up, at least they do it on purpose most of the time." },
      },
      choices = {
        { text = "Magic wins. Your gadgets explode too often.", next = "BACK", reply = "Ha! Fair point, pal, but at least mine explode on purpose most of the time. Try sayin' that about a fireball.", fx = { align = { order = -1 } } },
        { text = "Fair. A good machine is reliable.", next = "BACK", reply = "Now that's a customer with sense, pal. My machines are reliable, mostly, and they never complain about the hours.", fx = { align = { order = 1 } } },
        { text = "Is engineering dangerous?", next = "danger" },
      },
    },
    xwarlock = {
      big = true,
      lines = {
        { id = "xwarlock_default", text = "Once, for a warlock who swore it was for his own safety, and the imp melted the lock in an afternoon. I don't build for demons anymore, pal, and not because of any scruples, but because they never pay for the damage." },
        { id = "xwarlock_demon", when = { pet = { type = "Demon" } }, text = "Once, for a warlock who swore it was for his own safety, and his demon melted the lock in an afternoon. Yours is eyeing my workbench right now, pal, so keep it back, because I don't build for demons anymore, and they never pay for the damage." },
      },
      choices = {
        { text = "Demons are tools. They just need better cages.", next = "BACK", reply = "Better cages cost money, pal, and demons never pay. I'm out of that business.", fx = { align = { light = -1 } } },
        { text = "Wise. Some things shouldn't be summoned at all.", next = "BACK", reply = "I keep sayin' it, pal, though nobody listens. You're a smart customer, and I like smart customers.", fx = { align = { light = 1 } } },
        { text = "What can an engineer make?", next = "make" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Sure they can, as long as the wild doesn't mind the occasional explosion, and I'll admit it usually does. The tauren kept asking me to stop testing rockets out by the cactus fields, and I kept telling them it was for science, but I did move the test range." } },
      choices = {
        { text = "Good. Build what you like, but keep it out of the wild.", next = "BACK", reply = "Deal, pal, I'll keep it to the testing range, mostly, and the cactus fields can have a rest.", fx = { align = { order = 1 } } },
        { text = "Progress always costs something. Test wherever you need to.", next = "BACK", reply = "Ha! I keep tellin' the tauren that, pal. Science waits for nobody.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xrogue_default", text = "Explosives, mostly, and a rogue with a good charge can open any door in Kalimdor, or make a new one where there wasn't one before. I sell to whoever pays and I never ask about the door, because that's sound business." },
      },
      choices = {
        { text = "I'll use them on the Horde's enemies only.", next = "BACK", reply = "Music to my ears, pal, because the Horde's enemies have lots of doors and I've got lots of charges.", fx = { align = { honor = 1 } } },
        { text = "What I blow open is my own business.", next = "BACK", reply = "Exactly, pal, and I never ask, because that's sound business. Whatever you blow open is between you and the door.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A dead paladin! Now there's a market I never thought to tap, pal, and I'm already wondering what Light-powered explosives would fetch. Until then, what can I sell you?" },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "Healer, huh? Excellent, chum, because my last apprentice set his eyebrows on fire, and I'd like someone handy who can grow 'em back at a reasonable rate." },
        { id = "h_default", key = true, text = "Nogg, engineer and proprietor, chum! I teach engineering to anyone with the coin and the nerve, and the orcs here have plenty of nerve and just enough coin. Want to learn how to make things that go boom on purpose?" },
        { id = "h_goblin", when = { race = "Goblin" }, text = "A fellow goblin! You know how it is: these orcs think a wrench is a club, but they pay on time, so I'm not complaining." },
        { id = "h_eng", when = { profession = "Engineering" }, text = "Ah, a colleague! How are your bombs holding up? Not too stable, I hope, because a stable bomb is a boring bomb." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "You call lightning out of the sky for free, pal, and I spend a fortune on copper wire to do half as much, so we should talk business sometime, because that's a margin I'd love to have." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Horde" }, text = "A druid! I've always wanted to ask one of you how the shapeshifting works, because I tried it once with a stolen gnomish gadget and spent most of a day as a chicken." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" }, text = "Hey, big axe! You know what's better than a big axe? A big axe with a bomb on the end of it, and I've been working on that design for months." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" }, text = "Hey, sharpshooter! Ever thought about a scope on that gun? I can make you hit a plainstrider from so far away it'll never know you were there." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Horde" }, text = "Hands where I can see 'em! Don't touch anything on the bench, friend, because some of it explodes and none of it is paid for." },
      },
      again = { { id = "h_again", text = "Got another question, chum? Ask quick, because somethin's smoking in the back and I've only got the one fire bucket." } },
      choices = {
        { text = "Do your students really need a priest on hand, Nogg?", next = "xhpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "I'd bet you've tried to bottle lightning, Nogg.", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "Can your machines live alongside the wild, Nogg?", next = "xdruid", when = { class = "DRUID", faction = "Horde" } },
        { text = "Teach me engineering.", next = "BUSINESS" },
        { text = "A goblin working for the Horde? How's business?", next = "why" },
        { text = "Engineering looks dangerous.", next = "danger" },
        { text = "What can an engineer make?", next = "make" },
        { text = "Your machines or my magic. Which wins, Nogg?", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "Does a warrior really need engineering, Nogg?", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "Can you really improve my aim, Nogg?", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde" } },
        { text = "Ever tried building a cage for a demon, Nogg? Mine is getting restless.", next = "xwarlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "Do you make anything for rogues, Nogg?", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "You've met paladins before, I'd guess.", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "Farewell, Nogg.", next = "END" },
      },
    },
    why = {
      lines = { { id = "w_default", text = "Ha! A market with one seller, pal, that's the best kind there is! The orcs need explosives for mining and guns for the wall, and they don't haggle. They just grunt and pay." } },
      choices = {
        { text = "The orcs can't trust you much.", next = "why_trust" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    why_trust = {
      lines = { { id = "wt_default", text = "They trust me exactly as much as they trust any goblin, pal, which is to say not at all, but they need me. In my experience that's a much better arrangement than trust, and it bills more reliably." } },
      choices = {
        { text = "I'd rather be trusted.", next = "BACK", reply = "Trust is nice, pal, but it doesn't pay the rent, and need does. Ask any goblin you like.", fx = { align = { honor = 1 } } },
        { text = "Being needed is safer.", next = "BACK", reply = "Safer, pal, and it bills better too. You'd make a fine goblin.", fx = { align = { honor = -1 }, affinity = 1 } },
      },
    },
    danger = {
      lines = { { id = "d_default", text = "Dangerous? It's only dangerous if you do it wrong, chum, and you'll do it wrong a few times first, so think of the burns as tuition. Keep a bandage handy and don't light anything near your face." } },
      choices = {
        { text = "You look like you've blown yourself up before.", next = "danger_self" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    danger_self = {
      lines = { { id = "ds_default", text = "Only twice, pal, and once was a misunderstanding about which fuse was which. The shop's been rebuilt since then, the orcs paid for half of it, and it's better than ever." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    make = {
      lines = { { id = "m_default", text = "Bombs, guns, scopes, goggles, and devices that may or may not work as designed! Go far enough and you'll choose between goblin and gnome methods, and I don't need to tell you which one I'd pick." } },
      choices = {
        { text = "Goblin methods, obviously.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'll see what the gnomes offer first.", next = "BACK", fx = { affinity = -1 } },
      },
    },
  },

  topics = {
    steamwheedle = { { id = "tp_steam", text = "Good people and rich people, and I don't work for them, pal, at least not officially." } },
    gadgetzan = { { id = "tp_gadgetzan", text = "Gadgetzan's the best engineering town in Kalimdor, pal, but it's full of sand, and sand gets in the gears. I came to Orgrimmar for the dry air, and the explosions here are cleaner." } },
    ratchet = { { id = "tp_ratchet", text = "Ratchet's got Gazlowe, and Gazlowe's got the docks, and the docks have got every part you'd ever need. I order from him twice a month, and he still overcharges me, which is how you know he likes me." } },
    venture_company = { { id = "tp_venture_company", text = "The Venture Company's engineers are cheap, sloppy, and dangerous, and they make the rest of us look bad. I blow things up on purpose, and there's a difference." } },
    booty_bay = { { id = "tp_booty_bay", text = "Booty Bay's got cannons on every pier, and they're beautiful. I'd like to build one, but the Warchief says no, which seems unreasonable." } },
    _none = { { id = "tp_none", text = "Beats me, chum, but if you find out what it's worth, let me know first, before anybody else gets the chance to sell it!" } },
  },
}

-- Xon'cha: the stable master, a Darkspear who tends the hunters' beasts.
P:NPC {
  key = "xoncha", id = TODO_NPC("Xon'cha"), name = "Xon'cha", title = "Stable Master",
  bible = "bibles/townsfolk.md", role = "stablemaster", tier = "service",
  communities = { "orgrimmar" }, temper = { "calm" }, values = { "kind", "patient" },
  notices = { "pet", "lock_pact" },
  impression = {
    first = "Every beast in the pens seems to know Xon'cha's voice.",
    third = "{name} met Xon'cha, the troll stable master of Orgrimmar.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Come, friend, come. De beasts be calm around you, and so be I." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Come. De beasts be calm today, so don't you be trouble." },
    { id = "g_hi", text = "Come, come. The beasts be calm today, so don't you be the one to change that." },
    { id = "g_back", when = { metBefore = true }, text = "Back for your beast, or leavin' it with me? Either be fine." },
    { id = "g_sailed", when = { origin = "troll_sailed_with_thrall" }, text = "You was on the beach when the Warchief's ships come, eh? Me too, mon, and I been looking after the Horde's beasts ever since, because that be one way to pay a debt that big." },
  },

  notice = {
    { id = "n_pet", cat = "pet", when = { class = "HUNTER", pet = { named = true } },
      text = "{pet} be lookin' well fed. Good. A hungry beast be a sulky beast, and a sulky beast be a bitey one." },
    { id = "n_lock_pact", cat = "lock_pact", when = { class = "WARLOCK", aura = { 6307, 7804, 7805, 11766, 11767 } },
      text = "Your blood be running hot, mon, and every beast in my stalls can smell the imp's fever on you. Don't come any closer to the raptors, because they think you be on fire." },
  },

  start = "hello",
  nodes = {
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "They smell death and see Light, and those two don't sit together in nature. Trolls watch the dead careful, and so do I. But you speak soft, and I don't hear the Scourge in your voice, so maybe you be somethin' new." } },
      choices = {
        { text = "Something new, and I'll prove it good.", next = "BACK", reply = "The beasts will learn it from you, mon. Something new in the world be no bad thing, if it speak soft.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "I'm what I am. They'll get used to it.", next = "BACK", reply = "They will, mon, slowly. Speak soft, and it go faster.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xhpriest = {
      big = true,
      lines = { { id = "xhpriest_default", text = "They do, mon, for the loa be beasts as much as anything. My grandmother say every animal got a spirit lookin' after it, and if you treat the beast bad, the spirit remember you long after the beast be gone." } },
      choices = {
        { text = "Then every beast deserves a priest's care too.", next = "BACK", reply = "My grandmother on the Echo Isles would have hugged you for sayin' dat, mon.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "A beast is a beast. Spirits have better things to do.", next = "BACK", reply = "The spirits got plenty of time, mon. Treat the beast well anyway.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Sometimes a warrior ride in on a wolf or a raptor and leave it with me while he go down into Ragefire, and I look after it like it be my own. The raptor always know when its rider come back hurt, mon, and it squawk at me like I be the one who did it." } },
      choices = {
        { text = "A good mount deserves good care. Thank you, Xon'cha.", next = "BACK", reply = "You be welcome, mon. Your beast been watchin' the gate for you all mornin'.", fx = { align = { honor = 1 } } },
        { text = "A mount is a mount. Feed it and I'm satisfied.", next = "BACK", reply = "It'll be satisfied, mon, but it won't love you. Brush it sometimes.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Better than me, mon. A cat will stare all night at a corner of the stable where there be nothin' at all, and the old witch doctors say that be a spirit passin' through, so I leave a little water in that corner and the cat sleep fine." } },
      choices = {
        { text = "Small kindnesses to the spirits keep everything in balance.", next = "BACK", reply = "De cat sleep better for it, mon, and so do I. Little kindnesses keep the stable quiet.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "A beast spooked by nothing needs firmer handling.", next = "BACK", reply = "Firmer handling and it stare at you instead, mon. Leave the water.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xrogue_default", text = "Quiet like a beast, maybe, but a beast don't steal, mon. The animals in my pens can smell a thief before he crosses the Drag, so if they start growling when you walk past, I'll know why." },
      },
      choices = {
        { text = "They won't growl at me. I'm no thief.", next = "BACK", reply = "Then they'll stay quiet for you, mon. Mind the raptor in the end pen, though; she be quiet for nobody.", fx = { align = { honor = 1 } } },
        { text = "Then I'll stay downwind of your pens.", next = "BACK", reply = "Ha! Smart, mon, but they'll smell you anyway. Mind yourself.", fx = { align = { honor = -1 } } },
        { text = "Do you speak to the beasts?", next = "speak" },
      },
    },
    xwarlock = {
      big = true,
      lines = {
        { id = "xwarlock_default", text = "No, mon, I won't, and don't you ask me twice. A thing like dat in my stables would set every beast screaming, and the loa would laugh at me for being so foolish." },
        { id = "xwarlock_demon", when = { pet = { type = "Demon" } }, text = "No, mon, I won't, and don't you ask me twice while that thing be standing at my gate. Every beast in my stables be screaming already, and the loa would laugh at me for being so foolish as to let it in." },
      },
      choices = {
        { text = "Not a word from me, then.", next = "BACK", reply = "Then we stay friends, mon. Keep it far from my pens, and the beasts never need to know.", fx = { align = { light = 1 } } },
        { text = "Your beasts should get used to it.", next = "BACK", reply = "They won't, mon, and the loa won't either, so keep it out of my stables. That be my only rule.", fx = { align = { light = -1 } } },
        { text = "What's the strangest beast you've kept?", next = "strange" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Some do, mon, and I let those ones run in the canyon whenever I can, because a beast that never runs forget what it be. The others be happy with a full trough and a voice in the morning, and I don't think less of them for it." } },
      choices = {
        { text = "Fed, brushed and walked. A beast needs no more than that.", next = "BACK", reply = "For most, mon, that be enough, but some of them need to run or they start chewin' the posts.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Every beast belongs in the wild. The pens are only cages.", next = "BACK", reply = "Some, mon, but most be happy here. I let the runners run.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "They fear the smell of it, mon, the burnt air after a fire spell and the cold after the frost. Talk to them softly and they'll forget it, because they forget faster than people do, and they forgive faster too." },
      },
      choices = {
        { text = "I'll talk softly to them, Xon'cha.", next = "BACK", reply = "Speak softly and they'll forgive you soon, mon. Beasts forgive faster than people do.", fx = { align = { light = 1 } } },
        { text = "They're beasts. They'll learn to cope.", next = "BACK", reply = "They will, mon, but they'll remember you every time you walk in, and so will I.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A dead one carryin' the Light. The beasts in my pens be nervous of you, mon, so speak soft and let them get used to you." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest come to the stables, mon. The beasts be calm around you already, which tell me you got a quiet way about you." },
        { id = "h_default", key = true, text = "Xon'cha, and I keep the stables, mon. You leave your beast with me and it be fed, brushed and talked to every day until you come back for it. Most hunters forget the talkin', but the loa watch how we treat the beasts, so I don't." },
        { id = "h_troll", when = { race = "Troll" }, text = "Ah, a Darkspear! You come up from Sen'jin, or from further? Leave your beast here and I treat it like family." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "You carry da totems, mon! The beasts in my pens feel you comin' before they see you, so walk slow and let them get a good look at you." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Horde" }, text = "Ah, da shape-changer! The beasts in my pens know you be half one of them, so don't be surprised if they all want to say hello." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" }, text = "No beast wit' you, warrior, only dat axe. That be fine, because I keep the beasts and you keep the fightin', and between us the Horde do alright." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Horde" }, text = "Careful wit' dat magic, mon! The beasts don't like magic much, so be gentle when you walk past the pens." },
      },
      again = { { id = "h_again", text = "Somethin' else? The beasts don't mind waitin', but I do." } },
      choices = {
        { text = "Do you think the loa watch over beasts too, Xon'cha?", next = "xhpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "The beasts must feel the spirits, Xon'cha.", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "Some of these beasts must long for the wild.", next = "xdruid", when = { class = "DRUID", faction = "Horde" } },
        { text = "I need the stables.", next = "BUSINESS", when = { class = "HUNTER" } },
        { text = "You seem to speak to the beasts.", next = "speak" },
        { text = "What's the strangest beast you've kept?", next = "strange" },
        { text = "How did a troll end up in Orgrimmar?", next = "troll" },
        { text = "I'm quiet like a beast in the grass, Xon'cha.", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "Do warriors ever leave their mounts with you, Xon'cha?", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "Could you stable what follows me, Xon'cha?", next = "xwarlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "The beasts seem to fear mages, Xon'cha.", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "The beasts shy away from me, Xon'cha. What do they sense?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "Farewell, Xon'cha.", next = "END" },
      },
    },
    speak = {
      lines = { { id = "s_default", text = "Every day, and they speak back, in their way. A cat tells you with its tail, a bear tells you with its ears, and a wolf tells you everything with its whole body if you be watchin'." } },
      choices = {
        { text = "Beasts know more than we think.", next = "BACK", reply = "More than we ever will, mon. A wolf know a storm comin' a day before the shaman do.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "A beast only knows what it's trained to.", next = "BACK", reply = "Trained to? No, mon, a beast talks all day if you listen. Watch the ears and the tail next time, and they tell you plenty.", fx = { align = { light = -1 } } },
      },
    },
    strange = {
      lines = { { id = "st_default", text = "A crab from the coast near Sen'jin, big as a shield, that a young hunter loved like a child. It snapped at every other beast and pinched me twice, but it let him scratch its shell, and I learned somethin' from dat." } },
      choices = {
        { text = "What did you learn?", next = "strange_learn" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    strange_learn = {
      lines = { { id = "sl_default", text = "That a beast doesn't choose you for bein' strong or clever. It chooses you for comin' back, again and again, and that be the only trick there is." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK", fx = { affinity = 1 } } },
    },
    troll = {
      lines = { { id = "t_default", text = "When Thrall saved the Darkspear and brought us to Durotar, Vol'jin say we go wherever the Horde go. Some of us stayed at Sen'jin and some of us came to the city, and the city needed someone who knew beasts." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK", fx = { learn = { "echo_isles" } } } },
    },
  },

  topics = {
    echo_isles = { { id = "tp_isles", text = "Home, mon, and not home right now. We get it back one day." } },
    darkspear = { { id = "tp_darkspear", text = "The Darkspear have always loved beasts, mon, and the beasts love us back. I came to Orgrimmar because the Warchief wanted a troll to keep his stables." } },
    voljin = { { id = "tp_voljin", text = "Vol'jin's raptor be the finest in the city, and he let me feed it. I take dat as a great honour." } },
    the_elements = { { id = "tp_the_elements", text = "The beasts and the spirits are close, and a good beast-keeper knows both. I talk to the spirits sometimes, when the animals are restless." } },
    _none = { { id = "tp_none", text = "Dat one be a mystery to me, mon. Ask the beasts, maybe; they know more than they say." } },
  },
}

-- Sergeant Ba'sha
P:NPC {
  key = "og_basha", id = TODO_NPC("Sergeant Ba'sha"), name = "Sergeant Ba'sha", title = "Accessories Quartermaster",
  race = "Orc", gender = "female", bible = "bibles/townsfolk.md", role = "vendor", tier = "service",
  communities = { "orgrimmar" }, temper = { "brisk", "proud" }, values = { "honor", "discipline" },
  notices = { "craft", "class" },
  impression = {
    first = "She looks for the repairs on a tabard first.",
    third = "{name} met Sergeant Ba'sha, who inspects the Horde's colours with a practised eye.",
  },
  greetings = {
    { id = "g_default", text = "If you want to try a tabard, take your shoulders off first. The plates, {class}." },
    { id = "g_back", when = { metBefore = true }, text = "Back for another look? Pick it up by the hem this time." },
  },
  notice = {
    { id = "n_craft", cat = "craft", when = { profession = "Tailoring" }, text = "A tailor can tell me how well the cloth will take a patch. That's the part I'm interested in." },
    { id = "n_class", cat = "class", when = { class = "WARRIOR" }, text = "A warrior who wears spikes on both shoulders had better know someone with a needle." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = { { id = "hello_default", text = "Every recruit wants the colours bright enough for the Warchief to see from his hall. By the second campaign they're asking me how to get old blood out of red cloth." } },
      again = {
        { id = "h_again1", text = "I've a few stitches left to finish." },
        { id = "h_again2", text = "Hold that corner down while we talk." },
      },
      choices = {
        { text = "You kept the torn one.", next = "patch" },
        { text = "How do you keep an insignia close in a fight?", next = "insignia" },
        { text = "I could put a finer stitch in that.", next = "sew", when = { profession = "Tailoring" } },
        { text = "Show me what you have, Sergeant.", next = "BUSINESS" },
        { text = "For the Horde.", next = "END" },
      },
    },
    patch = {
      lines = { { id = "patch_default", text = "See the black thread? A troll put that in. The leather behind it is tauren work. The last fellow to wear it was an orc who couldn't sew a sack shut." } },
      choices = {
        { text = "Which of them owned it?", next = "wear" },
        { text = "That's a fine piece of work.", next = "BACK" },
      },
    },
    wear = {
      lines = { { id = "wear_default", text = "Each one in turn. I'd put it on the next grunt myself if I could find an inch of the original cloth to sew his name into." } },
      choices = {
        { text = "It's earned its rest.", next = "BACK" },
      },
    },
    insignia = {
      lines = { { id = "insignia_default", text = "Put it where either hand can find it without looking. Now close your eyes and try it. It's a long reach when there's a shield in the way." } },
      choices = {
        { text = "I'll practise with my shield on.", next = "BACK" },
      },
    },
    sew = {
      lines = { { id = "sew_default", text = "You could. Leave the black ones where they are, though. That troll had two fingers to work with and he made every stitch hold." } },
      choices = {
        { text = "I won't touch a thread.", next = "BACK" },
      },
    },
  },
  topics = {
    horde = { { id = "tp_horde", text = "I can tell how far the Horde has marched by the dust in a single hem." } },
    _none = { { id = "tp__none", text = "I know what the army wears. You'll need another sergeant for the rest." } },
  },
}
