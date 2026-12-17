-- Gadgetzan's tradesmen with nothing to say until now (0.39.0): the auction house, the stables,
-- the engineering hut and the mining trainer. Voice: bibles/tanaris.md ("Gadgetzan's trades")
local P = RPGDialogueAPI:Pack("rpgd.tanaris")
local TODO_NPC = P.TODO_NPC

P:NPC {
  key = "beardo", id = TODO_NPC("Auctioneer Beardo"), name = "Auctioneer Beardo",
  bible = "bibles/tanaris.md", role = "auctioneer", tier = "service",
  communities = { "gadgetzan" }, temper = { "eager" }, values = { "profit" },
  notices = { "purse", "lock_stones" },

  impression = {
    first = "He talks prices like weather, and he never once stopped smiling.",
    third = "{name} met Auctioneer Beardo, who runs the neutral auction house in Gadgetzan.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Ah, my favorite bidder! For you, pal, front row seats and a whisper on what's selling cheap." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Oh, you. The auction's open to everyone, more's the pity. Place your bid and step back." },
    { id = "o_sw_admire", when = { gossip = { topic = "steamwheedle", stance = "admire" } }, text = "I hear you're a fan of the Cartel! Smart customer, and smart customers get the best seats at the auction, figuratively speakin'." },
    { id = "g_default", text = "Buying or selling, friend? Either way the Cartel takes its little slice, and either way I'm happy to see you, because happy auctioneers get better prices." },
    { id = "g_back", when = { metBefore = true }, text = "Back again! Something of yours sold while you were out, or it didn't, and either way I've got a listing with your name on it." },
  },

  notice = {
    { id = "n_rich", cat = "purse", when = { money = { min = 2000000 } },
      text = "Now there's a purse that walks into an auction house and makes the whole room sit up straight, sweetheart! Welcome, welcome, and do browse slowly, and bid quickly." },
    { id = "n_lock_stones", cat = "lock_stones", when = { class = "WARLOCK", carrying = { 5522, 13602, 13603, 1254, 13699, 13700, 13701 } },
      text = "That glowing rock in your pack, is that a spellstone? Folks have asked me to list them, and I never can, because they won't leave the warlock who made them, which is a shame, because the bidding would be wild." },
  },

  start = "hello",
  nodes = {
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Sell well? They sell twice, friend, once when a warrior buys a new blade and again when he outgrows it and lists the old one. The Horde bids on Alliance steel and the Alliance bids on Horde axes, and I take a cut every time, smiling." } },
      choices = {
        { text = "I'd sooner earn my blade in battle than buy it.", next = "BACK", reply = "Admirable, pal, truly, and when you've earned it and outgrown it, you know exactly who'll list it for you at a very modest fifteen percent.", fx = { align = { honor = 1 } } },
        { text = "Gold buys victories as surely as steel does.", next = "BACK", reply = "Now there's a customer who understands the modern battlefield, and I've three swords up for bidding this hour that'll prove your point nicely.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "A basilisk egg once hatched in the middle of a bidding war, and the winning bidder was frozen stiff before he'd paid, which left me with an unpaid lot and a very confused basilisk. Now the Cartel's rule is that I can't list anything alive, which I think is very unfair to hunters, frankly, and to my commission." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "It hatched in the middle of a bidding war, and now the Cartel won't let me list anything alive. Not that I'd ever list {pet}, of course, so you can stop holding that lead quite so tight, friend." },
      },
      choices = {
        { text = "The Cartel's right. Live beasts shouldn't go up for bidding.", next = "BACK", reply = "Easy for you to say, friend, you weren't the one holding a lot that kept staring at the bidders, but I'll grant the paperwork's simpler now.", fx = { align = { order = 1 } } },
        { text = "If a hunter wants to sell a beast, that's his business.", next = "BACK", reply = "My thinking exactly, and if you ever feel like writing the Cartel a strongly worded letter, I'll lend you the ink at cost.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xhcast = {
      big = true,
      lines = { { id = "xhcast_default", text = "I auction off anything the Cartel doesn't forbid, friend, and the Cartel only forbids what it can't sell. The troll who consigned it swore it was harmless, the Forsaken who outbid everyone swore it was anything but, and I took fifteen percent from both of them." } },
      choices = {
        { text = "If the Cartel allows the sale, I won't argue with it.", next = "BACK", reply = "A sensible customer, pal, and sensible customers make my favourite kind of money, the quiet, regular kind.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Some things belong to the loa, whatever the Cartel says.", next = "BACK", reply = "Then the loa are welcome to come and bid like everybody else, friend, though I'd want to see their coin before I let them near the gavel.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Elemental essences, mostly, earth and fire and water, bottled by folk who don't say where they got them. Fire went up in price after somebody brought a crate in from Un'Goro, and I'm still not sure that crate's finished being on fire, so I listed the crate too." } },
      choices = {
        { text = "Bottling elements is cruel. Those essences were alive.", next = "BACK", reply = "Alive, pal? Then they were very quiet about it in the bottle, and nobody's filed a complaint, which in my business is the same as consent.", fx = { align = { honor = 1 } } },
        { text = "Supply and demand. If it's bottled, it's for sale.", next = "BACK", reply = "You've got the head of an auctioneer, friend, and if you ever want to list anything that smoulders, my door and my fire bucket are always open.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Oh, every week, I'd imagine, pal, and I'd never be able to prove it. The Cartel's rule is that a thing in my ledger belongs to whoever listed it, and I've found that rule keeps the peace better than any lock and keeps the fees flowing better still." } },
      choices = {
        { text = "Stolen goods shouldn't be sold here.", next = "BACK", reply = "Shouldn't, pal, is a very expensive word, because the day I start turning away lots is the day Booty Bay gets my commission instead.", fx = { align = { order = 1 } } },
        { text = "What's listed is listed. That's fair trade.", next = "BACK", reply = "There's a customer who'll go far in Gadgetzan, friend, and you can list anything you like with me, no questions, standard fees.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "Let's talk business instead.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Close enough for my ledger, friend, because you both turn sparkly things into gold. If you ever take up enchanting, come and see me first, because I can get you a price in Gadgetzan that Stormwind or Orgrimmar would never match." } },
      choices = {
        { text = "Arcane goods shouldn't be sold to the enemy.", next = "BACK", reply = "The enemy pays in the same gold you do, pal, and the Cartel doesn't recognise enemies, only bidders and the ones who forgot to bid.", fx = { align = { honor = 1 } } },
        { text = "Gold is gold, whoever's paying it.", next = "BACK", reply = "Music to my ears, friend, and if you ever have a bag of something sparkly, bring it here before you let it near any other house.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Turn up? Friend, half of Tanaris passes through this house sooner or later, and I don't ask a seller where his boots have been. The Cartel's rule is that a fair sale is a fair sale, and I'd be out of business by sundown if I played judge over every pair of gloves." } },
      choices = {
        { text = "Selling stolen gear without asking is no fair sale.", next = "BACK", reply = "Fair's whatever both parties sign, pal, and a dead man signs nothing, so I'll leave the asking to the Bruisers and the priests.", fx = { align = { honor = 1 } } },
        { text = "Not asking questions is good business, Beardo.", next = "BACK", reply = "Finally, a friend who understands the trade, and you'll get a warm welcome here every time you've something to unload.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Pelts from beasts that had no business being hunted, eggs from nests that should have hatched, that sort of thing. I don't hunt them, I only sell them. Turn them away and they'd be on a counter in Booty Bay by Tuesday, with someone else keeping the commission." } },
      choices = {
        { text = "Trade's trade. You didn't kill anything yourself.", next = "BACK", reply = "Exactly what I tell myself every night, pal, and most nights I even believe it before the lamp goes out.", fx = { affinity = 1, align = { light = -1 } } },
        { text = "If no one bought them, no one would hunt them.", next = "BACK", reply = "Maybe so, friend, but folks always buy, because that's what folks do, and I'd rather the commission stayed in Gadgetzan.", fx = { align = { light = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Cursed rings, haunted swords, a jar that a gnome swore had a demon in it and turned out to have a very angry beetle, which still sold for nine silver. I've learned to look at everything twice, and when in doubt, I call the Bruisers and let them open it." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Cursed rings, haunted swords, a jar that a gnome swore had a demon in it and turned out to have a very angry beetle. Yours is no beetle, though, and it's already reaching for the lot table, so keep it off the merchandise or I'll call the Bruisers to bid on it." },
      },
      choices = {
        { text = "Sensible rules. I'll keep to them.", next = "BACK", reply = "A warlock who keeps the rules, pal, now that's a rare lot, and I'll be glad to have you bidding as long as your little friend stays outside.", fx = { align = { order = 1 } } },
        { text = "Rules like that cost you the best sales, Beardo.", next = "BACK", reply = "And they save me from the worst explosions, friend, so I'll lose the odd sale and keep my eyebrows, which I'm rather attached to.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Anything that comes out of Zul'Farrak, for a start, because the trolls put curses on things the way other folk put locks. I sell them all the same, at a premium, but I write 'buyer beware' on the tag, and I mean it." } },
      choices = {
        { text = "Selling cursed goods is wrong, warning or not.", next = "BACK", reply = "Wrong, maybe, pal, but legal in Gadgetzan, and the tag's honest, which is more than you'll get from the fellow who sold it to me.", fx = { align = { light = 1 } } },
        { text = "A warning's fair. Buyers can decide for themselves.", next = "BACK", reply = "My view exactly, friend, and if every buyer read the tag like you would, I'd never have another angry ghost in my back room again.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "A shaman! Carved totems sell well, by the way, and if your spirits ever want to put anything up for auction, I'll take the usual cut and ask no questions." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest! I've had candles, holy symbols and one alleged loa mask through the auction house this week, and if you're buying, the bidding opens right now." },
        { id = "h_default", key = true,
          text = "Auctioneer Beardo, at your service, for a modest cut! This is the only house in Kalimdor where an orc can bid on a dwarf's old boots and nobody gets stabbed for it, so long as the Bruisers are watching." },
        { id = "h_night", when = { timeOfDay = "night" },
          text = "The bidding never sleeps, friend, and neither do I, mostly, because every hour asleep is an hour of commission gone. Desert nights are cool enough that the buyers come out like scorpions." },
        { id = "h_roguecl", when = { class = "ROGUE" },
          text = "A rogue! Now, I don't ask where my sellers get their goods, pal, but I'd appreciate it if they came from a long way away, because the Bruisers do ask." },
        { id = "h_magecl", when = { class = "MAGE" },
          text = "A mage! Wonderful, because enchanters' dust sells like water in a drought, and I've got bidders on both sides of the war waiting for it with open purses." },
        { id = "h_apaladin", when = { class = "PALADIN" },
          text = "A paladin at my counter! Welcome, welcome, and before you ask, everything on the block is honestly listed, or at least honestly enough for Gadgetzan." },
        { id = "h_warcl", when = { class = "WARRIOR" },
          text = "A warrior! Selling or buying, chum? Plate goes fast in this house, because every adventurer in Kalimdor thinks the next suit will be the one that stops the Sandfury." },
        { id = "h_huntcl", when = { class = "HUNTER" },
          text = "A hunter! I've got rifles, bows, quivers, and once, very briefly, a basilisk egg, until the Bruisers made me take it down." },
        { id = "h_druidcl", when = { class = "DRUID" }, text = "A druid at the auction house. I sell a lot of herbs here, and a few things you'd likely call cruel, so let's keep to the herbs, shall we?" },
        { id = "h_lockcl", when = { class = "WARLOCK" }, text = "A warlock at the auction house! Bid on what you like, friend, but if you're selling, the Cartel's rules say nothing that bites, burns or whispers goes on my block." },
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "A priest, at the auction house! Are you buying or blessing? Because I've got a few lots that could use a blessing before anyone touches them." },
      },
      again = {
        { id = "h_again", text = "The ledger's open, friend, and it's hungry." },
        { id = "h_again2", text = "Still with me? Good, because talking is free, and that makes it the only thing in here that is." },
      },
      choices = {
        { text = "What do you sell that a druid would call cruel?", next = "xdruid", when = { class = "DRUID" } },
        { text = "The elements must turn up in your auction lots now and then.", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "Show me what's up for auction.", next = "BUSINESS" },
        { text = "How is this house different from the city ones?", next = "neutral" },
        { text = "What sells best out here?", next = "sells" },
        { text = "Stolen goods must come through here now and then.", next = "stolen", when = { class = "ROGUE" } },
        { text = "Has anyone ever sold you stolen goods?", next = "xrogue", when = { class = "ROGUE" } },
        { text = "Mages and enchanters aren't the same thing, Beardo.", next = "xmage", when = { class = "MAGE" } },
        { text = "Does stolen gear ever turn up on your auction block?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Would you really auction off a loa mask, Beardo?", next = "xhcast", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "Do warriors' weapons sell well at your auction, Beardo?", next = "xwarcl", when = { class = "WARRIOR" } },
        { text = "What happened to the basilisk egg you had listed?", next = "xhuntcl", when = { class = "HUNTER" } },
        { text = "People must try to sell you all manner of strange things, Beardo.", next = "xlock", when = { class = "WARLOCK" } },
        { text = "Which lots need a blessing, Beardo?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Goodbye.", next = "END" },
      },
    },
    neutral = {
      lines = { { id = "n_default", text = "In Stormwind or Orgrimmar you only sell to your own side. Here the Cartel lists everything for everyone, Horde and Alliance alike, and charges a bigger cut for the privilege, which everybody pays and nobody likes." },
        { id = "n_horde", when = { faction = "Horde" }, text = "In Orgrimmar you'd only sell to orcs and their friends. Here the Alliance can bid on your goods too, and the Cartel takes a bigger cut for making that possible." } },
      choices = {
        { text = "That cut is much bigger than the other houses take.", next = "cut" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    cut = {
      lines = { { id = "c_default", text = "Who pays the Bruisers who keep both sides civil, friend? Who hauls your goods across a desert? The commission does. Neutrality costs money, and neutrality's the best product we sell." } },
      choices = {
        { text = "Peace between the factions is worth paying for.", next = "BACK", reply = "Now there's a customer who sees the big picture, pal, and you just keep thinking that way every time you see the fee.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Sounds like a goblin excuse for gouging.", next = "cut_gouge", fx = { affinity = -1, align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    cut_gouge = {
      lines = { { id = "cg_default", text = "Gouging is when you've got no choice, friend, and you can always walk back to your own city's house. But you came here, which tells me the price was worth it after all." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    sells = {
      lines = { { id = "s_default", text = "Water skins and potions go fast, because the dunes are thirsty work. After that it's anything people drag out of Zul'Farrak, and cloth, always cloth, because everybody needs bandages sooner or later, and sooner's better for business." } },
      choices = {
        { text = "Who buys the Zul'Farrak goods?", next = "sells_zf", fx = { trait = { curious = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    sells_zf = {
      lines = { { id = "sz_default", text = "Collectors in Booty Bay, mostly, and the odd scholar who wants a troll's idol for his shelf. I don't ask what happened to the troll, and I'd advise you not to tell me." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    stolen = {
      lines = { { id = "st_default", text = "Every item in this house was found by somebody, friend, fair and square as far as I know, and I've no reason to wonder where. If the owner turns up with a receipt, the Bruisers will take it from there, and that's all I'll say." } },
      choices = {
        { text = "I'll keep that in mind.", next = "BACK", fx = { trait = { discreet = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_ba", text = "I've called bids for the Cartel longer than you've been carrying that pack, pal, and I've never once missed a sale I could have made." } },
    advice = { { id = "tp_ad", text = "Never list something the morning after a big raid comes back, friend, because everyone else is selling the same thing and the price drops like a stone, and so does my cut." } },
    steamwheedle = { { id = "tp_cartel", text = "The Cartel makes the rules here, and the rules are simple: everybody trades, nobody fights, and the house always takes its cut." } },
    gadgetzan = { { id = "tp_gadgetzan", text = "Gadgetzan's auction house is the only place in the world where Horde and Alliance goods share a ledger, pal, and nobody's killed anybody over it yet. I count that as a success." } },
    booty_bay = { { id = "tp_booty_bay", text = "Booty Bay's auction house is busier, pal, but mine's better organized. Ask anybody who's bought from both." } },
    zul_farrak = { { id = "tp_zul_farrak", text = "The trolls' trinkets from Zul'Farrak sell like hotcakes, pal, and I take my cut of every one. Keep bringing them in." } },
    thrall = { { id = "tp_thrall", text = "The Warchief's people bid hard and pay fast, pal, and they never haggle after the hammer falls. I like doing business with orcs." } },
    bolvar = { { id = "tp_bolvar", text = "The Alliance bids high when the Highlord's tax collectors aren't looking, pal, which is most of the time. I don't ask." } },
    _none = { { id = "tp_none", text = "If it isn't up for auction, I couldn't tell you what it's worth, and if I can't price it, I don't know about it." } },
  },
}

P:NPC {
  key = "laziphus", id = TODO_NPC("Laziphus"), name = "Laziphus", title = "Stable Master",
  bible = "bibles/tanaris.md", role = "stablemaster", tier = "service",
  communities = { "gadgetzan" }, temper = { "weary" }, values = { "careful" },
  notices = { "pet", "lock_steed" },

  impression = {
    first = "He complains about the Water Company's prices to anyone who stands still.",
    third = "{name} met Laziphus, the goblin who keeps the stables in Gadgetzan.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Ah, it's you. Bring your animal round. I'll find a bit of extra water for it, the clean stuff." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Mind the troughs, pal. Water's dear. I'll stable your beast, and that's the extent of my charity." },
    { id = "g_default", text = "Mind the troughs, pal, they're full, which is more water than my purse can afford since the Water Company raised the rate." },
  },

  notice = {
    { id = "n_pet", cat = "pet", when = { pet = true },
      text = "{pet} is panting, friend. Let it have a drink before we talk business, because a hot beast is a cranky beast, and cranky beasts break stalls I have to pay for." },
    { id = "n_lock_steed", cat = "lock_steed", when = { aura = { 5784, 23161 } },
      text = "Don't try to stable that thing, pal, because a burning horse in a straw stall is how Gadgetzan loses another stable. Your other beasts are welcome in the shade, but that one stays outside the gate." },
  },

  start = "hello",
  nodes = {
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Now and then, and I have to tell them a horse from Elwynn isn't built for Tanaris, so it spends the week in the shade drinking my water bill. You warriors ride your beasts as hard as you swing, pal, and it's me who nurses them back after, at cost." } },
      choices = {
        { text = "A mount carries you into battle. It deserves better care.", next = "BACK", reply = "You're right, friend, and if every warrior thought so, I'd have a lot less work and a much lower water bill, so tell your friends.", fx = { align = { light = 1 } } },
        { text = "A mount's a mount. Keep it fed and it'll do.", next = "BACK", reply = "Fed, watered, rested and shaded, pal, and that's four things, not one, which is why I charge by the day.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xhcast = {
      big = true,
      lines = { { id = "xhcast_default", text = "I'd be grateful, friend, if your sort tends to animals, because the last priest through only blessed the riders. The fever comes from something in the old wells, I think, and the Water Company swears it's my fault for buying cheap." } },
      choices = {
        { text = "Every creature deserves care. Show me the sick ones.", next = "BACK", reply = "Bless you, friend, and the sick ones are in the back pen, the camel's the worst, and she bites, so mind your sleeves.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "A sick beast is a burden. Better to put it down.", next = "BACK", reply = "Put it down? Pal, a dead beast doesn't pay its board, and its owner never pays again, so I'll keep nursing and grumbling.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    druid_q = {
      lines = { { id = "dq_default", text = "They bear it badly, and quietly, which is worse. A raptor that stops complaining is a raptor that needs a bucket thrown over it, and the Water Company charges me for every bucket." } },
      choices = {
        { text = "Then pay it. A keeper's beasts come before his purse.", next = "BACK", reply = "You talk like my conscience, friend, and my conscience is very expensive, but the buckets get thrown all the same.", fx = { align = { honor = 1 } } },
        { text = "Ration their water. They'll toughen up soon enough.", next = "BACK", reply = "Toughen up? Pal, out here they dry up, and a dried-up raptor is just a very angry bag of bones, so the buckets keep coming.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "They hate it, and they tell me so all night. The wolves pant, the cats sulk, and the only ones who seem happy are the scorpids people keep leaving with me, which I don't trust one bit, and which never tip." } },
      choices = {
        { text = "Some beasts belong to their own lands and shouldn't be dragged here.", next = "BACK", reply = "I've thought that too, friend, every night they howl at me, but the hunters bring them and the hunters pay, so here they stay.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Beasts adapt, like the rest of us. They'll learn the desert.", next = "BACK", reply = "They'd better learn quick, pal, because the cats have been sulking for a month and I'm running low on patience and water both.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Then it did something to that shade that looked an awful lot like eating, and I'm not paying the Water Company to cool beasts that don't need cooling. Keep your demon with you, pal, and keep it out of the sun for your own sake." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Then it did something to that shade that looked an awful lot like eating, and your {pet} is giving my stable the same hungry look. I'm not paying the Water Company to cool beasts that don't need cooling, so keep it with you and out of my stalls." },
      },
      choices = {
        { text = "My demons are my business, Laziphus. Not yours.", next = "BACK", reply = "It's your business till it eats my shade, pal, and then it's my business and my invoice, so let's keep it out of my stable.", fx = { align = { order = -1 } } },
        { text = "Fair. I'll keep my servant at my side.", next = "BACK", reply = "Much obliged, friend, and the stable's yours anytime you need it, so long as the little fellow sits with you and not with my cats.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "You'd be the first mage who offered, and I'd thank you for it, because every bucket you conjure is a bucket off my bill. The heat here kills more animals than the scorpids do, and anyone who'd spare water for a beast that isn't theirs is welcome in my stable." } },
      choices = {
        { text = "Every creature deserves water in this heat.", next = "BACK", reply = "We'll get along fine, friend, because I've been saying that to the Water Company for years.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "I won't waste spells on animals.", next = "BACK", reply = "No skin off my nose, pal, but if your mount ever needs a bucket, you'll be paying the Water Company like everyone else.", fx = { align = { light = -1 } } },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Shade, water and patience, and a lot more of the last than the first two. The hunters leave me cats and wolves and scorpids and once, a turtle, and I treat every one the same, because a frightened beast in a small pen is a danger to everyone." } },
      choices = {
        { text = "Treating them all the same is fair and right.", next = "BACK", reply = "Glad you see it, friend, because the scorpids get very upset when they think they're being treated worse than the wolves.", fx = { align = { light = 1 } } },
        { text = "A scorpid isn't worth the same care as a wolf.", next = "BACK", reply = "Try telling the scorpid that, pal, and then come back and tell me where it stung you, because I'll need to know for the invoice.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Once, a goblin who wanted a hunter's cat to sell in Booty Bay, and the cat had other ideas. I found him the next morning up on the roof, and the cat asleep under it, and I've never paid for a lock on the pens since, because I've never needed one." } },
      choices = {
        { text = "I've no interest in stealing beasts. Your pens are safe.", next = "BACK", reply = "Glad to hear it, pal, and the cat's glad too, though you might not want to walk too close to her pen anyway.", fx = { align = { order = 1 } } },
        { text = "A better thief would have charmed the cat first.", next = "BACK", reply = "Ha, maybe, friend, but that cat doesn't charm, she only bites, and she's the best watchman I never hired.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Too often, because the heat gets into them, and some of the hunters leave them longer than they should. I've buried two this year whose masters never came back from the desert, and I didn't know whether to feel sorry for the beasts or the hunters." } },
      choices = {
        { text = "Both deserve mourning. I'll pray for them.", next = "BACK", reply = "Thank you, friend, and if you've a prayer to spare for the old Water Company accountant, he could use one too.", fx = { align = { light = 1 } } },
        { text = "They're only beasts. You did all you could.", next = "BACK", reply = "I did what I could, pal, and it's kind of you to say, though they still look at me from the back pens like I owe them something.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "A shaman, good. The beasts settle when your kind are about, and the Water Company's collectors set 'em kickin' every time they come round." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest, good, because two of my beasts came back from the dunes with a fever, and the Water Company won't sell me a drop extra to cool them, not for any price I can afford." },
        { id = "h_default", key = true,
          text = "Laziphus, stable master. Hunters leave their beasts with me while they travel, and I keep them fed, watered and out of the sun, which in Tanaris means a lot of buckets, a lot of bills and a lot of complaining, mostly from the raptors." },
        { id = "h_noon", when = { timeOfDay = "day" },
          text = "Come into the shade if you're talking to me, pal, because I'm not standing out in that sun for anybody, not even a paying customer. The animals have the right idea; they haven't moved since breakfast." },
        { id = "h_druidcl", when = { class = "DRUID" },
          text = "A druid? Then you'll understand when I say every animal in this stable would rather be somewhere wetter, and frankly so would I." },
        { id = "h_lockcl", when = { class = "WARLOCK" },
          text = "No, I don't stable demons, before you ask. Last warlock who left his voidwalker with me came back to find it had eaten the shade over three stalls." },
        { id = "h_magecl", when = { class = "MAGE" },
          text = "A mage! Can you conjure water? My beasts drink more than the Bruisers, and the Water Company charges me as if every horse were a dragon, with a dragon's thirst." },
        { id = "h_warcl", when = { class = "WARRIOR" },
          text = "A warrior, with no beast, which makes you my favorite kind of visitor today, buddy. You're not going to ask me to board a horse in this heat, are you?" },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "A paladin. You've got no beast for me, I suppose, unless that charger of yours needs stabling, and I'll warn you it'd hate the heat as much as you do." },
        { id = "h_roguecl", when = { class = "ROGUE" }, text = "A rogue at my stables. If you're thinking of taking a beast that isn't yours, I'll tell you now that they all bite, and the scorpids do worse." },
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "A priest. You'll find the beasts here don't care for prayers, but they do like a calm voice, and you look like you've got one." },
      },
      again = {
        { id = "h_again", text = "Anything else, pal? I've got a raptor that wants its lunch, and it doesn't take credit." },
        { id = "h_again2", text = "Quick, because the water's warming up while we chat, and warm water's money down the trough." },
      },
      choices = {
        { text = "How do the beasts in your care feel about this desert?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "These animals can't bear the heat well.", next = "druid_q", when = { class = "DRUID" } },
        { text = "I'd like to see my stabled animals.", next = "BUSINESS", when = { class = "HUNTER" } },
        { text = "How do you keep animals alive out here?", next = "heat" },
        { text = "What sort of beasts come through?", next = "beasts" },
        { text = "Do you keep mounts too?", next = "mounts" },
        { text = "Voidwalkers don't eat, Laziphus. They feed.", next = "xlock", when = { class = "WARLOCK" } },
        { text = "I could conjure water for your beasts.", next = "xmage", when = { class = "MAGE" } },
        { text = "Would you let me tend your sick beasts, Laziphus?", next = "xhcast", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "Do warriors ever leave their mounts with you, Laziphus?", next = "xwarcl", when = { class = "WARRIOR" } },
        { text = "How do you keep the beasts calm in this heat, Laziphus?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Someone must have tried to steal from your stables, Laziphus.", next = "xrogue", when = { class = "ROGUE" } },
        { text = "Do the beasts here ever fall ill, Laziphus?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Goodbye.", next = "END" },
      },
    },
    heat = {
      lines = { { id = "he_default", text = "Water, shade and wet cloth over the cages at noon. The water's the costly part, pal, because the Wastewanders hold the best wells and Chief Engineer Bilgewhizzle charges for every drop he's got left, and I'm sure he counts them." } },
      choices = {
        { text = "Surely the animals could manage with less.", next = "heat_less" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    heat_less = {
      lines = { { id = "hl_default", text = "A hunter who comes back to a dead wolf doesn't pay me, friend, and he tells all his friends not to pay me either, and that's bad business. So no, they get as much as they want, and I grumble about it." } },
      choices = {
        { text = "Good. The animals deserve it.", next = "BACK", reply = "Glad you think so, friend, because they drink like a goblin on payday and I'm still the one paying for it.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Seems a waste of water in a drought.", next = "BACK", reply = "It's a waste right up until it isn't, pal, and then you've got a dead wolf, an angry hunter and no business, so I'll keep pouring.", fx = { affinity = -1, align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    beasts = {
      lines = { { id = "b_default", text = "Wolves and cats from up north, mostly, and they hate it here. The ones caught locally, like the hyenas and the scorpids, are no trouble at all, since they think this is a lovely day." } },
      choices = {
        { text = "You keep scorpids?", next = "beasts_scorpid" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    beasts_scorpid = {
      lines = { { id = "bs_default", text = "I keep what hunters bring me, and some of them bring scorpids. You feed them with long tongs and you never, ever turn your back on one, and that's all the training I got." },
        { id = "bs_hunter", when = { class = "HUNTER" }, text = "You'd know better than me why anyone tames a scorpid. I feed them with long tongs and count my fingers afterwards, and so far I've always got ten." } },
      choices = { { text = "I have another question for you.", next = "BACK", fx = { trait = { curious = 1 } } } },
    },
    mounts = {
      lines = { { id = "m_default", text = "No, friend, I only board hunters' companions; your horse or your kodo stays with you. Besides, a mount that's left in my shade for a week forgets it was ever meant to run." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
  },

  topics = {
    background = { { id = "tp_ba", text = "I took the stables because nobody else in Gadgetzan wanted to shovel after raptors, pal, and there's always money in the work nobody wants, not much, but always some." } },
    advice = { { id = "tp_ad", text = "Water your pet before you water yourself out there, buddy. You'll live through a dry afternoon, but it might not, and I don't refund the stabling." } },
    gadgetzan = { { id = "tp_gadgetzan", text = "Gadgetzan's the hottest place in the world to keep animals, pal, and I pay the Water Company a fortune to keep them alive. Every drop goes on the bill." } },
    zul_farrak = { { id = "tp_zul_farrak", text = "The trolls of Zul'Farrak ride raptors, pal, and they treat them worse than I'd treat a dog. I'd take them all off their hands if I could." } },
    silithid = { { id = "tp_silithid", text = "The bugs to the west spook the animals, pal, even from this far. I don't know what they smell, but it's bad." } },
    centaur = { { id = "tp_centaur", text = "The centaur in Thousand Needles steal horses, pal, and they don't bring them back. I keep a close eye on anybody with four legs and a bow." } },
    _none = { { id = "tp_none", text = "Couldn't say, pal; if it doesn't eat, drink, bite or cost me water, it isn't my business." } },
  },
}

P:NPC {
  key = "buzzek", id = TODO_NPC("Buzzek Bracketswing"), name = "Buzzek Bracketswing", title = "Engineering Trainer",
  bible = "bibles/tanaris.md", role = "trainer", tier = "service",
  communities = { "gadgetzan" }, temper = { "eager" }, values = { "craft", "profit" },
  notices = { "craft", "race", "lock_stones" },

  impression = {
    first = "He respects anyone who can keep all ten fingers.",
    third = "{name} met Buzzek Bracketswing, the engineering trainer in Gadgetzan's southern hut.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Oh, hey, pal! Step anywhere you like, I'll warn ya about the live crates. I trust you not to kick 'em." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Careful where you step, pal. And I mean careful. You've got a way of finding the live crate." },
    { id = "g_default", text = "Careful where you step, pal, that crate's live! No, the other one. Actually, step around both, and don't sneeze, because I can't afford another roof this year." },
    { id = "g_back", when = { metBefore = true }, text = "Still in one piece, I see, kid! That's the first sign of a promising engineer, and the second sign is paying your fees on time." },
  },

  notice = {
    { id = "n_eng", cat = "craft", when = { profession = "Engineering" },
      text = "Scorch marks on your sleeves, and you still have your eyebrows! You're one of us, buddy, and a careful one at that, which is rare and very valuable." },
    { id = "n_gnome", cat = "race", when = { race = "Gnome" },
      text = "A gnome in my hut! I won't hold it against you, as long as you don't call my work crude in front of the customers." },
    { id = "n_lock_stones", cat = "lock_stones", when = { class = "WARLOCK", carrying = { 5522, 13602, 13603, 1254, 13699, 13700, 13701 } },
      text = "Is that a firestone glowing in your bag? Hold it near my boiler sometime, pal, because I'd love to know if it runs hotter than coal, though not so near that it takes the roof again." },
  },

  start = "hello",
  nodes = {
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "All the time, pal! A good bomb clears a line of Wastewanderers faster than any axe, and you get to stand further back while it does, which keeps all ten fingers where they belong and saves a fortune on bandages." } },
      choices = {
        { text = "My own arm does the work. I don't need bombs.", next = "BACK", reply = "Your arm, pal, sure, but my bomb works from thirty yards and doesn't need a nap after, so think about it.", fx = { align = { order = 1 } } },
        { text = "If a bomb wins the fight, I'll throw it gladly.", next = "BACK", reply = "There's a smart one, and I'll have a crate of my finest for you before sundown, priced for a warrior who likes winning.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Bit of black powder in the wrong housing, that's all, and the hunter kept his eye, which I count as a success. These days I test every scope out the back on the dune Blizrik the gunsmith isn't using, and I haven't lost a lens in a month." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Bit of black powder in the wrong housing, and the hunter kept his eye, which I count as a success. Keep {pet} away from the workbench, though, because the last curious nose in here found a fuse." },
      },
      choices = {
        { text = "Good hunting is patience and skill. Gadgets won't replace that.", next = "BACK", reply = "Patience and skill get you close, pal, and my scopes get you closer, so why not take both and keep your eye in the bargain?", fx = { align = { order = 1 } } },
        { text = "Any tool that gives me the edge, I'll use.", next = "BACK", reply = "Now you're talkin' my language, friend, and I've a scope out back that's only exploded twice, which is a record for the model.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xhcast = {
      big = true,
      lines = { { id = "xhcast_default", text = "Lost? None, friend, though a few have come back shorter in the eyebrows or the fingers, and one of them still walks funny. If you want to pray for anybody in Gadgetzan, pray for my apprentices, because they don't listen to me, the powder doesn't forgive, and I don't refund tuition." } },
      choices = {
        { text = "I'll pray for them, and patch them when the powder bites.", next = "BACK", reply = "Bless you, friend, and you'll have plenty of work, because the powder bites every day and my apprentices keep their fingers out.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Those who won't listen deserve the lesson. Let the powder teach.", next = "BACK", reply = "That's harsh, pal, and it's also my whole teaching method, though I'd like a few of them alive long enough to pay their tuition.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "I've wondered about that myself, pal. After every big blast out back, the sand settles strangely for a day or two, like it's sulking, and the scorpids come up to look at the hole. Either the earth's annoyed, or the scorpids are admirers." } },
      choices = {
        { text = "The earth will answer one day. Mind your charges.", next = "BACK", reply = "I'll mind them, friend, but if the earth wants to complain, it can file a grievance with the Cartel like everybody else.", fx = { align = { order = 1 } } },
        { text = "Keep blasting. The earth has survived worse than goblins.", next = "BACK", reply = "My thinking exactly, pal, and the earth hasn't sent me an invoice yet, so as far as I'm concerned we're square.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "True, and I tell my students so, but I've watched a rogue use blasting powder to open a strongbox and lose half a strongbox, two eyebrows and all the profit. If you want to make things go bang, learn it properly, from someone who still has all his digits and charges a fair rate." } },
      choices = {
        { text = "Patience and care. That's the right way.", next = "BACK", reply = "Now you sound like one of my good students, friend, and the good ones are the ones who still have eyebrows.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Sometimes you just need things to go bang.", next = "BACK", reply = "Oh, I know that feeling, pal, and I'll sell you the powder, but you'll stand behind the crate when you light it.", fx = { align = { order = -1 } } },
        { text = "Never mind explosives.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Ha! Maybe, pal, but when one of my gadgets goes wrong, I can take it apart and see why, and sell the parts. When a spell goes wrong, you get a crater and a lot of questions, and I've seen enough craters to know which I prefer." } },
      choices = {
        { text = "Magic is more elegant than gears.", next = "BACK", reply = "Elegant? Pal, you can't sell a crater for parts, and I've never seen a spell that came with a warranty either.", fx = { align = { order = -1 } } },
        { text = "Engineering's more reliable. You're right.", next = "BACK", reply = "A mage with sense, and I'll tell everyone in town about you, friend, because it's the only time I'll ever say that.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Probably, but the desert's creatures trouble me back, so I'd call it even. I blast at the southern end where there's nothing but sand and scorpids, and the scorpids have made their views very clear." } },
      choices = {
        { text = "Progress is noisy. The scorpids will adapt.", next = "BACK", reply = "My words exactly, pal, and they've already adapted to throwing themselves at my test dummies, so I'd call it progress.", fx = { affinity = 1, align = { light = -1 } } },
        { text = "Even scorpids deserve some peace. Blast less.", next = "BACK", reply = "Less blasting means less learning, friend, but I'll move the next one a bit further south, just for the scorpids' sake.", fx = { align = { light = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Only me, friend, and only by accident, and only when I'm working too fast. I teach every student the same thing: measure twice, light once, and stand behind something heavy, because that's the only way to get old in this trade." } },
      choices = {
        { text = "Good advice. Care keeps everyone safe.", next = "BACK", reply = "That's the lesson, friend, and if you ever take a class, you'll hear it from me about twelve times before lunch.", fx = { align = { order = 1 } } },
        { text = "Risk is the price of progress. Light the fuse.", next = "BACK", reply = "Whoa, whoa, pal, that's the kind of talk that ends with a hole in my roof, so let's measure first and light second, all right?", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "I'll admit I've wondered, because they don't mind heat, they work for nothing and they're small enough to fit into the boilers. But the one time I tried it, the imp set the bellows on fire and laughed, and I don't think it was on my side, or on my payroll." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "I'll admit I've wondered, because they don't mind heat and they work for nothing. But your demon's been staring at my boilers since you walked in, and the last one I let near them set the bellows on fire and laughed, so it stays well clear of the shop floor." },
      },
      choices = {
        { text = "Demons don't belong in workshops. Leave it be.", next = "BACK", reply = "Couldn't agree more, friend, and the bellows agree too, wherever they landed after that imp got through with them.", fx = { align = { order = 1 } } },
        { text = "I could break mine to the work, given time.", next = "BACK", reply = "You can try, pal, but you'll do it outside my workshop and well away from my bellows, because I can't afford another set.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Burns, mostly, and the odd broken finger, and once a gnome who blew himself clear over the town wall and landed in a cactus. They all come back, though, and pay for the next lesson, and that's engineers for you: they never learn, and I never run short of students." } },
      choices = {
        { text = "I'll keep bandages ready for your students.", next = "BACK", reply = "Bless you for it, friend, and keep plenty, because I've got three new students this month and none of them read the safety pamphlet.", fx = { align = { light = 1 } } },
        { text = "They choose the risk. Let them learn from it.", next = "BACK", reply = "That's the spirit, pal, and it's the only lesson in engineering you can't buy, so it comes free with every course.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "A shaman! You call down lightning for free and I spend a fortune trying to bottle it, sparks and sprockets, so I'd say that makes us colleagues, or rivals, or something in between." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest, eh? I'll bet you've patched up more engineers than any other trade, because we're the ones who stand too close to the boom." },
        { id = "h_default", key = true,
          text = "Buzzek Bracketswing, engineering trainer, at the southern end of town where the explosions don't bother the bank, much. If you've got the coin and the nerve, pal, I'll teach you how to make things go bang on purpose." },
        { id = "h_roguecl", when = { class = "ROGUE" },
          text = "A rogue! Your lot always want to know about the explosives, pal, and I always want to know how many fingers you'll have left when you're done, because fingers are how you count out my fee." },
        { id = "h_magecl", when = { class = "MAGE" },
          text = "A mage! Your lot never understand engineering, because you can just wave a hand and make things happen. We have to build them, piece by piece." },
        { id = "h_warcl", when = { class = "WARRIOR" },
          text = "A warrior! Don't touch anything on the bench, please, buddy, because you've got the hands of someone who hits first and reads the label later, and I don't insure against either." },
        { id = "h_huntcl", when = { class = "HUNTER" },
          text = "A hunter? I've got a scope that'll make your rifle see further than your beast can smell, and it only exploded the once, so I've knocked a little off the price." },
        { id = "h_druidcl", when = { class = "DRUID" }, text = "A druid! You're probably here to complain about the noise, pal, so get in line behind the vultures, because they were here first and they've filed a complaint with the Bruisers." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "A paladin! You're not here to tell me that explosives are against the Light, are you? Because I've heard that one, and the Light never seems to mind when it's an ogre on the other end." },
        { id = "h_lockcl", when = { class = "WARLOCK" }, text = "A warlock! Keep that imp away from my workbench, because it's the only thing in Gadgetzan more likely to set things on fire than my students." },
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "A priest, at the engineering hut! You're the first one who's come here without singed eyebrows, so either you're careful or you're lost." },
      },
      again = {
        { id = "h_again", text = "I've got a fuse burning somewhere, pal, I'm sure of it, and I'd like to be standing near something heavy when I find it." },
        { id = "h_again2", text = "Stand behind the crate while you talk, buddy; it's cheaper to replace than you." },
      },
      choices = {
        { text = "Do your explosions trouble the desert's creatures?", next = "xdruid", when = { class = "DRUID" } },
        { text = "All your blasting must shake the earth spirits loose.", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "Teach me engineering.", next = "BUSINESS" },
        { text = "Goblin or gnomish engineering: which is better?", next = "schools" },
        { text = "Did the bank put you out here at the edge of town?", next = "hut" },
        { text = "Can an engineer earn real money in Gadgetzan?", next = "money", when = { profession = "Engineering" } },
        { text = "Explosives are just another tool, Buzzek.", next = "xrogue", when = { class = "ROGUE" } },
        { text = "Engineering and magic aren't so different, Buzzek.", next = "xmage", when = { class = "MAGE" } },
        { text = "How many engineers have you lost to the boom, Buzzek?", next = "xhcast", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "Engineering can't be much use to a warrior, Buzzek.", next = "xwarcl", when = { class = "WARRIOR" } },
        { text = "What happened when your scope exploded, Buzzek?", next = "xhuntcl", when = { class = "HUNTER" } },
        { text = "Do your explosives ever hurt the wrong people, Buzzek?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Could an imp actually be useful to an engineer, Buzzek?", next = "xlock", when = { class = "WARLOCK" } },
        { text = "Do your students often get hurt, Buzzek?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Goodbye.", next = "END" },
      },
    },
    schools = {
      lines = { { id = "s_default", text = "Goblin engineering makes things explode, and gnomish engineering makes things that might explode, but with more gears. If you want the goblin path, Nixx Sprocketspring is right next door; for the gnomish one, you'll have to find a gnome." },
        { id = "s_gnome", when = { race = "Gnome" }, text = "You'll say gnomish, and I'll say goblin, and we'll both be right about half the time. If you want the goblin path anyway, Nixx Sprocketspring is right next door, and he won't tell your friends." } },
      choices = {
        { text = "Explosions are the honest choice.", next = "BACK", reply = "There's a goblin's heart in you, friend, and Nixx will be glad to hear it, so go tell him Buzzek sent you.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "I'd rather build things that work properly.", next = "BACK", reply = "Better find yourself a gnome, pal, because I've never built anything that worked properly and I'm not about to start.", fx = { affinity = -1, align = { order = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hut = {
      lines = { { id = "hu_default", text = "The bank asked politely, and then the Bruisers asked less politely and with an invoice. A goblin testing blasting powder doesn't make good neighbours, so I'm down here with the sand and the scorpids, who don't complain and don't charge rent." } },
      choices = {
        { text = "Has anything ever gone badly wrong?", next = "hut_wrong" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hut_wrong = {
      lines = { { id = "hw_default", text = "Define badly, pal. Nobody's died, the roof's been replaced twice at my own expense, and I can hear perfectly well out of my left ear, so I call that a good record for an engineer." } },
      choices = { { text = "Can we turn to something else?", next = "BACK", fx = { trait = { witty = 1 } } } },
    },
    money = {
      lines = { { id = "mo_default", text = "Plenty, if you sell to travelers, kid. A water-finder that half works, a scope for a hunter's rifle, a bomb for the Wastewanders, and each one sells faster than you can build it, at whatever price you like." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
  },

  topics = {
    background = { { id = "tp_ba", text = "I learned in a workshop that doesn't exist anymore, pal, for reasons I'd rather not explain to a paying customer." } },
    advice = { { id = "tp_ad", text = "Always measure the powder twice, buddy, and stand well back the first time you light it, however sure you are, because eyebrows are expensive to grow back." } },
    gadgetzan = { { id = "tp_gadgetzan", text = "Gadgetzan's a great place to teach engineering, pal, because there's plenty of open space for the explosions. I've only lost one hut so far." } },
    gnomeregan = { { id = "tp_gnomeregan", text = "The gnomes lost Gnomeregan to their own inventions, pal, and I respect the ambition, if not the safety record. I'd love to see their workshops." } },
    ratchet = { { id = "tp_ratchet", text = "Ratchet's got good engineers, pal, but they're too cautious. Engineering's about pushing things until they break, and then pushing them a little more." } },
    zul_farrak = { { id = "tp_zul_farrak", text = "The trolls of Zul'Farrak have no engineering at all, pal, so they keep losing to us. A good bomb solves most troll problems." } },
    _none = { { id = "tp_none", text = "If I can't build it, take it apart, sell it or blow it up, pal, I don't know much about it." } },
  },
}

P:NPC {
  key = "pikkle", id = TODO_NPC("Pikkle"), name = "Pikkle", title = "Mining Trainer",
  bible = "bibles/tanaris.md", role = "trainer", tier = "service",
  communities = { "gadgetzan" }, temper = { "blunt" }, values = { "profit", "craft" },
  notices = { "craft", "race", "lock_taint" },

  impression = {
    first = "He knows where the good rock is and expects thanks for sharing.",
    third = "{name} met Pikkle, the goblin who trains miners in Gadgetzan.",
  },

  greetings = {
    { id = "g_disp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "You again, pal. Good. I'll teach you the deep veins, the ones I don't show the lazy ones." },
    { id = "g_disp_cold", when = { metBefore = true, disposition = { max = 34 } }, text = "Pick, back, patience. I'll teach you, pal, but you better bring more patience than you did last time." },
    { id = "g_default", text = "Pick, a good back and a little patience, pal; that's all mining takes, and I'll teach you the rest for a fee, a fair one, by goblin reckoning." },
  },

  notice = {
    { id = "n_mine", cat = "craft", when = { profession = "Mining" },
      text = "There's rock dust in your boots, chum, and that's the right kind of dirt, the kind that turns into money. What have you been digging, and where, and how much of it?" },
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "A dwarf asking a goblin about mining? Either you're very humble or very lost, and I'll charge you the same either way." },
    { id = "n_lock_taint", cat = "lock_taint", when = { taint = { min = 30 } },
      text = "There's a green sheen on you like the one on ore that's been near something foul, pal, and miners learn to leave that ore in the ground. I'll still teach you, but scrub your hands before you touch my picks." },
  },

  start = "hello",
  nodes = {
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Anyone can learn to swing a pick, but a warrior's the one still standing when the Dunemaul come down to see who's digging in their hills. There's iron and mithril in the hills here, worth a fortune to the right buyer, and thorium west in Un'Goro if you're braver than me." } },
      choices = {
        { text = "A warrior should master more than one trade.", next = "BACK", reply = "There's a warrior with sense, pal, and I'll teach you the pick between your fights, so you'll come back from the hills with more than bruises.", fx = { align = { order = 1 } } },
        { text = "My arm is for fighting, not for digging rocks.", next = "BACK", reply = "Suit yourself, friend, but the ore's worth more than the fight, and the Dunemaul won't pay you a copper for winning.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Every day, because a basilisk will curl up on a vein of mithril like it's guarding gold, and it won't move for anybody. I've lost more good ore to sleeping basilisks than to the Wastewanderers, pal, and the basilisks don't even spend it, which is the real crime." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Every day, because a basilisk will curl up on a vein of mithril and won't move for anybody. If {pet} could learn to chase one off without getting stared stiff, I'd call it the most useful beast in Tanaris." },
      },
      choices = {
        { text = "The basilisks were there first. Mine around them.", next = "BACK", reply = "Around them? Pal, the basilisks sit right on top of it, so you'd be mining around nothing, but I'll admit they were there first.", fx = { align = { light = 1 } } },
        { text = "The ore matters more than a basilisk's nap. Drive them off.", next = "BACK", reply = "Now you're thinking like a miner, friend, and if you can shift one off my mithril without turning to stone, I'll buy you a drink.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xhcast = {
      big = true,
      lines = { { id = "xhcast_default", text = "Every miner prays, friend, mostly that the roof holds and the vein runs deeper than the last fellow's, and that the price of mithril holds too. The old troll diggings near Zul'Farrak are the worst, because the trolls left curses in the walls and the walls haven't forgotten them." } },
      choices = {
        { text = "Then I'll bless your tunnels before the next shift goes down.", next = "BACK", reply = "Do that, friend, and I'll have the boys bring you the first nugget out of the tunnel, so you know the blessing's working.", fx = { align = { light = 1 } } },
        { text = "A troll curse is just old power. I'd dig it out myself.", next = "BACK", reply = "Brave words, pal, but the last fellow who said that is still in the wall at Zul'Farrak, and he doesn't talk much now.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Up in the hills round the edges, mostly, and in the old troll ruins, which is the trouble, because something always lives on top of the good veins. The deeper you dig the warmer the rock gets, too, and nobody's explained that to me yet." } },
      choices = {
        { text = "Take what the earth offers, and never more.", next = "BACK", reply = "A shaman's way, I suppose, friend, and maybe that's why the earth likes you, but my investors would like a little more than that.", fx = { align = { honor = 1 } } },
        { text = "Dig it all out. The earth makes more.", next = "BACK", reply = "Ha! Music to my ears, pal, though between us, I'm not entirely sure it does, and I'd hate to be the one who finds out.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Maybe, but nobody ever got arrested for mining a thorium vein, pal, and nobody ever got rich picking locks. Course, the ogres in the hills might disagree, since they think every rock in Tanaris is theirs, and they're just as quick to crack your head for it." } },
      choices = {
        { text = "Honest work is still the best kind.", next = "BACK", reply = "The best kind, friend, and the kind that doesn't end with a Bruiser at your door, which is more than I can say for lockpicking.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Honest work doesn't pay as well.", next = "BACK", reply = "Maybe not, pal, but it pays every time, and it doesn't come with a noose at the end, so I'd call it a decent rate.", fx = { align = { honor = -1 } } },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "In the rich veins, where thorium grows thick, and sometimes there's a crystal locked inside it worth more than the whole vein. Un'Goro's got good veins if you can dodge the devilsaurs, and I'll teach you to mine them if you'd rather not pay someone else for the privilege." } },
      choices = {
        { text = "I'd rather earn it myself than pay.", next = "BACK", reply = "Good on you, friend, and that's exactly what I'm here for, at a very reasonable price for the lessons.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "Better to pay an expert than risk my neck.", next = "BACK", reply = "There's no shame in it, pal, and I'll happily sell you ore at a price that reflects my neck and the devilsaurs.", fx = { align = { order = 1 } } },
        { text = "Let me take this another way, Pikkle.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Not much lives in the hills where the ore is, just a few lizards and the odd basilisk, and they move along when I come. I fill the holes back in, mostly, because a rich vein is no good if the next fellow falls into it." } },
      choices = {
        { text = "Fill every hole. Leave the land as you found it.", next = "BACK", reply = "That's the plan, friend, and not just for the land's sake, because a filled hole doesn't get me sued.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Ore is ore. The land can mend itself.", next = "BACK", reply = "Maybe it can, pal, but a fellow fell in one of my holes last spring, and the land didn't pay his medical bill, I did.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Too often, and the Wastewanders are the worst, because they'll wait until you've dug out a nice vein and then take the whole lot, which is theft, not business. I tell my students to mine fast, mine quiet, and never mine alone." } },
      choices = {
        { text = "Then I'll guard the miners while they dig.", next = "BACK", reply = "That's mighty kind, friend, and the boys will appreciate it, especially the ones who've been robbed twice this month.", fx = { align = { light = 1 } } },
        { text = "Miners should learn to defend their own claims.", next = "BACK", reply = "They're learning, pal, the hard way, and I'd rather they learned it with a guard watching than a bandit teaching.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Every warlock who's tried tells me the same, so I'd guess so. Voidwalkers are strong enough, but they just stand there looking at the rock, and imps only want to set it on fire, which doesn't help anyone get the ore out." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Every warlock who's tried tells me the same, so I'd guess so. Yours is standing over my ore cart like it's thinking about it, but I've yet to see a demon swing a pick, so go ahead and prove me wrong or let it keep staring at the rock." },
      },
      choices = {
        { text = "A pick and honest sweat, then. I'll learn it properly.", next = "BACK", reply = "Now there's a smart one, friend, and I'll teach you the swing that saves your back, because the ore won't come out by itself.", fx = { align = { order = 1 } } },
        { text = "Mine could learn. It only needs the right punishment.", next = "BACK", reply = "I'll believe it when I see an imp dig without setting the hill on fire, pal, and I'll sell tickets to the show.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "It's hard everywhere, but out here it's hot too, and the sand gets into the tunnels faster than you can clear it. I lost a student last year to a collapse, a good kid, and I've made everyone mine in pairs ever since, whatever it costs in shares." } },
      choices = {
        { text = "I'll pray for him, and dig carefully.", next = "BACK", reply = "Thank you, friend, and if you dig careful and dig in pairs, he'd say you'd learned the only lesson that matters.", fx = { align = { light = 1 } } },
        { text = "Accidents happen. You can't save everyone.", next = "BACK", reply = "Maybe not, pal, but I can stop sending them down alone, and that's the least a fellow can do for his own kids.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "A shaman, eh? You'll be telling me the earth has feelings, pal, and I'll be telling you it has thorium, and we'll both be right, but only one of us gets paid." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest! Spend enough time down a mine and you'll start praying too, so I'll not laugh at you, but I'll not stop digging while you do it, either." },
        { id = "h_default", key = true,
          text = "Pikkle, mining trainer for Gadgetzan, pal. The desert looks like nothing but sand, but there's money under it and in the hills, in the shape of metal, and I'll teach you how to get it out." },
        { id = "h_roguecl", when = { class = "ROGUE" },
          text = "A rogue. You pick locks, pal, I pick rock, and I'd wager my picks see a lot more honest work than yours do, and turn a better profit." },
        { id = "h_magecl", when = { class = "MAGE" },
          text = "A mage! You'll be after arcane crystals, then, because every mage who comes through asks me where the rich thorium is. Don't look so surprised, it's always the same question." },
        { id = "h_warcl", when = { class = "WARRIOR" },
          text = "A warrior? You've got the shoulders for a pick, buddy, I'll give you that, and the patience of someone who hits things for fun, and that's most of the trade." },
        { id = "h_huntcl", when = { class = "HUNTER" },
          text = "A hunter, and you're looking at the hills instead of at me, which means you've already spotted something worth digging up or worth shooting." },
        { id = "h_druidcl", when = { class = "DRUID" }, text = "A druid! I know your kind don't love a pick in the ground, but I only dig where nothing grows, and out here that's nearly everywhere." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "A paladin! Good, because there's ogres and bandits in every hill worth mining around here, and I'd sooner send students with someone like you than on their own." },
        { id = "h_lockcl", when = { class = "WARLOCK" }, text = "A warlock! You won't need a pick, I suppose, with a demon to do the digging, though I've never yet seen one that would." },
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "A priest, wanting to learn mining? Well, I've taught stranger, and the ore doesn't care who's swinging the pick." },
      },
      again = {
        { id = "h_again", text = "Anything else you want to know, pal, or shall I get back to my ore samples? They're worth more than this conversation, no offense." },
        { id = "h_again2", text = "My time's not free, pal, but my opinions very nearly are." },
      },
      choices = {
        { text = "Does mining here harm anything still living?", next = "xdruid", when = { class = "DRUID" } },
        { text = "Where's the good ore in Tanaris, and what guards it?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "Teach me what you know.", next = "BUSINESS" },
        { text = "Where's the good ore around Tanaris?", next = "ore" },
        { text = "Is mining in the desert dangerous?", next = "danger" },
        { text = "Picking a lock takes more skill than mining.", next = "xrogue", when = { class = "ROGUE" } },
        { text = "Where would someone find arcane crystals?", next = "xmage", when = { class = "MAGE" } },
        { text = "Do miners pray when they're deep in the earth, Pikkle?", next = "xhcast", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "Could a warrior learn mining from you, Pikkle?", next = "xwarcl", when = { class = "WARRIOR" } },
        { text = "Do the beasts out in the hills bother your miners, Pikkle?", next = "xhuntcl", when = { class = "HUNTER" } },
        { text = "Do the miners often get attacked, Pikkle?", next = "xapala", when = { class = "PALADIN" } },
        { text = "They say a demon will refuse to dig, Pikkle. Mine wouldn't dare.", next = "xlock", when = { class = "WARLOCK" } },
        { text = "Is mining hard work out here, Pikkle?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Goodbye.", next = "END" },
      },
    },
    ore = {
      lines = { { id = "o_default", text = "Mithril and a little truesilver in the rocky hills around Tanaris, and you'll find it where the sand thins out to stone. For thorium, go west into Un'Goro Crater, where the rock is newer, the ore's richer and so are the things that live there." } },
      choices = {
        { text = "Un'Goro sounds like a dangerous place to dig.", next = "ore_ungoro" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ore_ungoro = {
      lines = { { id = "ou_default", text = "Big lizards with teeth like pickaxes, friend, and plants that bite back. The folk at Marshal's Refuge will tell you more, but take a good sword along with your pick." } },
      choices = { { text = "I had something else on my mind.", next = "BACK", fx = { trait = { cautious = 1 } } } },
    },
    danger = {
      lines = { { id = "d_default", text = "The rock won't hurt you, but the bandits will, because the Wastewanders like a miner who's already done the digging for them. Bring a friend, pal, or dig fast, or both, and split the profits after." } },
      choices = {
        { text = "I'll dig where I please and fight who comes.", next = "BACK", reply = "That's a warrior's answer, friend, and you'll want to dig quick between fights, because the bandits won't wait for a rest.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I'd sooner sneak in, grab the ore and run.", next = "BACK", reply = "Now there's a plan I can respect, pal, and it's half of how I got rich, though I'll never admit which half.", fx = { affinity = -1, align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_ba", text = "I dug for the Cartel before I taught for it, and teaching pays almost as well without the cave-ins or the blasting accidents." } },
    advice = { { id = "tp_ad", text = "Sell your ore raw if you're in a hurry, pal, but smelt it if you want to get paid properly." } },
    gadgetzan = { { id = "tp_gadgetzan", text = "Gadgetzan's surrounded by good rock, pal, if you know where to dig. I know where, and I'll tell you for a price." } },
    zul_farrak = { { id = "tp_zul_farrak", text = "The trolls of Zul'Farrak are sitting on a mountain of good ore, pal, and they don't even mine it. What a waste." } },
    uldaman = { { id = "tp_uldaman", text = "Uldaman's got the oldest mines in the world, pal, I hear, and the dwarves are digging them up as fast as they can. I'd love to see the veins down there." } },
    silithid = { { id = "tp_silithid", text = "The bugs to the west dig better than any miner I know, pal, and they don't even get paid. I'd hire them if they didn't eat people." } },
    _none = { { id = "tp_none", text = "Not a rock, not my business, pal, and not my money." } },
  },
}
