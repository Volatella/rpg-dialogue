-- Eastvale Logging Camp's tradesfolk: Rallic Finn the bowyer, Drake Lindgren's supply house
-- and Terry Palin at the mill. Voice: bibles/eastvale_trades.md
local P = RPGDialogueAPI:Pack("rpgd.elwynn")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Rallic Finn: bowyer, beside a house at the camp's east end.
P:NPC {
  key = "rallic", id = TODO_NPC("Rallic Finn"), name = "Rallic Finn", title = "Bowyer",
  bible = "bibles/eastvale_trades.md", role = "vendor", tier = "service",
  communities = { "eastvale" }, temper = { "quiet" }, values = { "craft", "patient" },
  notices = { "class", "craft", "lock_shards" },
  impression = {
    first = "He talks about wood the way some men talk about horses.",
    third = "{name} met Rallic Finn, the soft-spoken bowyer of Eastvale Logging Camp.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Welcome back. I've a stave of good Elwynn yew drying, and I thought of you when I cut it." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Prices are what they are. Choose your bow and go, please." },
    { id = "g_default", text = "Bows, arrows and quivers, and all of it made from Elwynn wood. Have a look." },
    { id = "g_back", when = { metBefore = true }, text = "Back again? Your string's held up, I hope, or you'd be scowling." },
    { id = "g_hunter", when = { class = "HUNTER" }, text = "A hunter. You'll want arrows, I expect, and plenty of them." },
  },
  notice = {
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "Let me see how you hold that bow. Hm, your draw is good, but you're gripping the riser like it owes you money, so loosen the hand and the arrow will thank you." },
    { id = "n_lw", cat = "craft", when = { profession = "Leatherworking" },
      text = "A leatherworker! If you ever have a good hide to spare, bring it here, because a quiver's only as good as the leather it's sewn from." },
    { id = "n_lock_shards", cat = "lock_shards", when = { class = "WARLOCK", carrying = { id = 6265, min = 5 } },
      text = "Is that your pack clinking? It sounds like a bag of glass, and every time it clinks, the hair on my arm stands up like there's a bear in the brush." },
  },
  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "I'd swear they do, the good ones at least. A bow made from a willing tree shoots straighter, and I won't be told otherwise." } },
      choices = {
        { text = "A bowyer should only sell a bow he'd shoot himself.", next = "BACK", reply = "That's how I make them. Each one goes through my own hands at full draw.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Any wood will do, if the buyer can't tell yew from willow.", next = "BACK", reply = "The buyer can tell the first time it splits in his hands. I'd rather not.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Then honour the tree, Rallic, and the bow will honour you.", next = "BACK", reply = "I always do, and the good bows know it. You'd make a fair bowyer yourself, I think.", fx = { align = { honor = 1 } } },
        { text = "Wood's just wood. Any bow is only as good as its maker.", next = "BACK", reply = "You've never felt a willing stave bend in your hands, friend, that's plain. I'll not argue it further.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "Not much, and they'd say so to your face if they weren't afraid of you. They've enough to worry about with the prowlers and bears in the woods, so if you're here to help with that, they'll mind their tongues soon enough." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "Not much, and they'd say so to your face if they weren't afraid of you, and that thing at your heel is making them more afraid by the minute. They've enough to worry about with the prowlers and bears in the woods, so if you're here to help with that, they'll mind their tongues soon enough." },
      },
      choices = {
        { text = "I'll help with the beasts and earn their trust.", next = "BACK", reply = "Good, and they'll come round once the bears stop sitting on the bundles. Start up north.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Let them be afraid. Fear keeps tongues still.", next = "BACK", reply = "It keeps them still, aye, and it keeps them from buying from you too. Think on that.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else, Rallic.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Not for the pieces that come to me, because they'd be firewood otherwise and a bow lasts a man his whole life. The mill's another matter, but the mill isn't mine, and Supervisor Raelen doesn't take advice from bowyers." } },
      choices = {
        { text = "Your bows honour the wood. The mill should learn from you.", next = "BACK", reply = "Kind of you to say, and I'll not repeat it near Raelen. The mill pays everyone's wages.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "Wood is wood. A tree cut for bows or beams is the same.", next = "BACK", reply = "It isn't, not to me, and I'll not be told otherwise. A bow remembers the tree.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "To bring one bear to you instead of three, which is the whole trick in these woods. Shoot the nearest from far off, let it come, and the others stay asleep, because the loggers who learned that are still logging." } },
      choices = {
        { text = "I'll pull them one at a time, like you say.", next = "BACK", reply = "Good, and you'll come home with all your limbs. The bears are patient, so be more patient.", fx = { align = { order = 1 } } },
        { text = "I'd rather walk in and take all three at once.", next = "BACK", reply = "Then I'll string you a bow anyway, for when you change your mind. I've seen it happen.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "A short bow is a quiet thing, quieter than a thrown knife if you know how to loose it, and plenty of scouts carry one for the long shots. I'll string you one, but don't tell Drake Lindgren next door I took his custom." } },
      choices = {
        { text = "I'll pay you fairly and tell Drake if he asks.", next = "BACK", reply = "Honest, and I'll respect you for it. Drake won't mind much, he's got honey to sell.", fx = { align = { honor = 1 } } },
        { text = "Drake won't hear a word from me about where I shop.", next = "BACK", reply = "Then I'll string you the best I've got, and we'll say no more. Drake's got enough custom.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "The grain tells me, because a straight piece wants to be a bow and a twisted one wants to be something else, and I don't fight it. The Tower of Azora sends me a request for a staff now and then, and I make it when the right piece comes up from the mill." } },
      choices = {
        { text = "Then I'll wait for the right piece. Good work takes time.", next = "BACK", reply = "That's the way of it, and the tower knows it too. I'll send word when the right piece comes.", fx = { align = { order = 1 } } },
        { text = "Wood's wood. Carve it to the order and be done.", next = "BACK", reply = "And get a stick that fights you every time you use it? I'll not do it.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Plenty, though they'll not admit it, because the bears up north have been bolder since spring, and a logger would rather bleed than walk to the Abbey. If you've any linen or prayers to spare, Raelen's crews could use both, and they'll pretend they didn't." } },
      choices = {
        { text = "Then I'll walk out to the crews myself. They needn't ask.", next = "BACK", reply = "That's kind, and they'll grumble and thank you after. The crews are up past the ridge.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "A man too proud to ask for help can bleed, then.", next = "BACK", reply = "They might, and some have, and I'd rather they didn't. Pride's a poor bandage.", fx = { align = { light = -1 } } },
        { text = "Let me take this another way, Rallic.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Every time a bear comes out of the trees, and then never again once it's gone. My father carried a pike in the Second War and came home missing three fingers, so I learned to make bows instead, which keeps the fighting at a polite distance." } },
      choices = {
        { text = "An honest bowyer serves the kingdom as well as any soldier.", next = "BACK", reply = "Kind of you to say, and my father would have liked hearing it. He made his peace with my trade.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "A man who won't fight lets others bleed for him.", next = "BACK", reply = "I'd hand you a bow and let you go first, then. My arrows have saved a few soldiers.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "Oh, you're a priest! I've no bows for you, I expect, but you're welcome to sit while I work, and you can tell me if my language offends." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "A paladin in my shop! You'll not want a bow, I know, but I'll show you anyway, because I'm proud of them." },
        { id = "h_default", text = "I'm Rallic Finn, the bowyer here. The loggers bring me the straight-grained pieces they can't sell to Stormwind, and I turn them into bows and arrows for the camp and anyone passing through." },
        { id = "h_nelf", when = { race = "NightElf" }, text = "One of the kaldorei, at my bench! Your people made bows before mine had learned to sharpen a stick, so I'll take any criticism you care to give and try not to sulk about it." },
        { id = "h_dwarf", when = { race = "Dwarf" }, text = "A dwarf! Most of your kin walk past my bows and ask where the guns are. Drake Lindgren next door sells shot, if that's what you're after." },
        { id = "h_frontier", when = { questDone = TODO_QUEST("Protect the Frontier") }, text = "You're the one who thinned out the wolves and bears around the camp. The loggers have stopped bringing me torn quivers to mend, and I'm glad of the rest for my fingers." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" },
          text = "You've a rogue's way of looking at a room, checking the windows first and the shelves second. Most rogues buy throwing knives from Drake Lindgren next door, not bows from me." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" },
          text = "A mage in a bowyer's shop. You'll be after a staff, I expect, and I'll tell you now I only make them when the wood tells me to." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "A warrior at a bowyer's bench! You'll want a bow for pulling something toward you, I expect, and that's a fair use of one." },
        { id = "h_druidcl", when = { race = "NightElf", class = "DRUID", faction = "Alliance" }, text = "A night elf, and you're looking at my staves the way I look at them, so I reckon you hear the grain as well as I do." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" }, text = "Not much call for bows in your line, I'd guess, whatever your line is. You're welcome to look while I work." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "A shaman, eh? Wood has a spirit, if you ask me, and you can feel it in a good stave." },
      },
      again = {
        { id = "h_again", text = "I'm only rubbing oil into this stave, so I can listen while I work." },
        { id = "h_again2", text = "Bowyers are patient folk, or they'd never finish a bow." },
      },
      choices = {
        { text = "Let me see your bows.", next = "BUSINESS" },
        { text = "What makes a good bow?", next = "wood" },
        { text = "I wouldn't think a logging camp buys many bows.", next = "buyers" },
        { text = "The camp looks safer these days.", next = "safe" },
        { text = "I'm a hunter. Any advice?", next = "hunter", when = { class = "HUNTER" } },
        { text = "I worked the timber here once.", next = "woodsman", when = { origin = "human_eastvale_woodsman" } },
        { text = "Would a rogue have any use for one of your bows?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "How does the wood tell you what it wants to be?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "What good is a bow to a warrior?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "The loggers must have needed a healer this season, Rallic.", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Do you ever wish you'd taken up the sword, Rallic?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Do you ever feel guilty about the trees the mill cuts?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "I'd guess the loggers don't think much of folk like me, Rallic.", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "The trees here feel as if they have spirits, Rallic.", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Good day, Rallic.", next = "END" },
      },
    },
    wood = {
      lines = { { id = "w_default", text = "Straight grain with no knots, cut in winter when the sap's down, and then a year of drying before I lay a blade to it. Most of Elwynn's trees are too twisted for it, so I fight the loggers for every good piece." } },
      choices = {
        { text = "So you fight the loggers for it.", next = "wood_fight" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    wood_fight = {
      lines = { { id = "wf_default", text = "Not with fists. Supervisor Raelen counts every log that goes to Stormwind, and a good stave looks like a good beam to her, so I have to beg the crew to set the best ones aside before she sees them." } },
      choices = {
        { text = "Stormwind's rebuilding should come first.", next = "BACK", reply = "First, maybe, and I'll not argue that, but the city can spare me a stave or two. Bows keep the bears off the beams.", fx = { align = { order = 1 } } },
        { text = "A good bowyer matters more than one more beam.", next = "BACK", reply = "I like to think so, and so do the hunters who come by. Don't tell Raelen I agreed with you.", fx = { align = { order = -1 }, affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    buyers = {
      lines = { { id = "b_default", text = "All sorts. The loggers want something to keep the wolves off, the guards along the road want arrows, and travellers bound for Redridge stop here on the way east and remember they're going somewhere dangerous." } },
      choices = {
        { text = "What's dangerous about Redridge?", next = "buyers_redridge" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    buyers_redridge = {
      lines = { { id = "br_default", text = "Gnolls in the hills and orcs beyond them, by what the travellers tell me. Lakeshire has its own fletcher, but they say she can't keep up with what the watch shoots, so I sell a fair few quivers to folk heading that way." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK", fx = { learn = { "redridge_gnolls" } } } },
    },
    safe = {
      lines = { { id = "s_default", text = "Safer than it was. The wolves and bears were growing bold enough to chase the crews off their own cut wood, and Guard Thomas on the western bridge talks about murlocs at the lake to anyone who'll listen." } },
      choices = {
        { text = "Do you believe him about the murlocs?", next = "safe_murlocs" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    safe_murlocs = {
      lines = { { id = "sm_default", text = "I've seen the tracks on the shore myself, and they aren't any animal I know. Two of Thomas's men went up there and didn't come back, so I'd say he's earned the right to be believed." } },
      choices = { { text = "I had something else on my mind.", next = "BACK", fx = { learn = { "murlocs_east" } } } },
    },
    hunter = {
      lines = { { id = "hu_default", text = "Keep your string dry, carry twice the arrows you think you'll need, and never let your beast stand between you and what you're shooting. I've mended many a bow after a boar ran straight through a hunter's wolf and into the hunter." } },
      choices = {
        { text = "My beast knows its place.", next = "BACK", fx = { trait = { proud = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    woodsman = {
      lines = { { id = "ws_default", text = "Did you, now? Then you'll know why I keep my bench at this end of camp, as far from the saws as I can get it, because a man can't hear himself think over that mill." } },
      choices = { { text = "Can we turn to something else?", next = "BACK", fx = { affinity = 1 } } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I learned the trade from an old bowyer in Stormwind's Old Town and came out to Eastvale to be closer to the wood." } },
    advice = { { id = "tp_ad", text = "Unstring your bow at night, friend. A bow left strung too long forgets how to spring back." } },
    eastvale = { { id = "tp_eastvale", text = "It's a fair place, if you can stand the noise and Supervisor Raelen's ledger." } },
    _none = { { id = "tp_none", text = "I couldn't tell you. If it isn't wood or string, I've likely never thought about it." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "When the Faire's at Goldshire, every boy in Eastvale wants a bow to show off at their games, and every mother wants me to say no. I sell to the boys, and I tell the mothers I'm out of stock." } },
    sentinels = { { id = "tp_sentinels", text = "The night elf archers they call Sentinels shoot better than any man in Stormwind, and their bows are a marvel I'd love to take apart. I've only seen one, and she wouldn't let me touch it." } },
    stonemasons = { { id = "tp_stonemasons", text = "The masons were Old Town men, same as me, and half of them still owe me for arrows. I doubt I'll see that coin now they've gone to Westfall." } },
  },
}

-- Drake Lindgren: general and trade supplies, from a home on the camp's east side.
P:NPC {
  key = "lindgren", id = TODO_NPC("Drake Lindgren"), name = "Drake Lindgren", title = "General & Trade Supplies",
  bible = "bibles/eastvale_trades.md", role = "vendor", tier = "service",
  communities = { "eastvale" }, temper = { "shrewd" }, values = { "practical", "thrift" },
  notices = { "craft", "lock_shards" },
  impression = {
    first = "He seemed to like me better once I bought something.",
    third = "{name} met Drake Lindgren, who keeps Eastvale Logging Camp in general goods and trade supplies.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, good, a customer who actually buys. I've thread and shot on the near shelf, as you'll likely want both." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "I'll sell to you, since coin is coin, but I'll not pretend to enjoy your company." },
    { id = "g_default", text = "Thread, flour, parchment, shot. If the camp needs it, I sell it." },
    { id = "g_back", when = { metBefore = true }, text = "Welcome back. Prices haven't changed since you left, more's the pity for me." },
  },
  notice = {
    { id = "n_tailor", cat = "craft", when = { profession = "Tailoring" },
      text = "You're a tailor, I can tell by the needle calluses. I keep thread and dye on the back shelf, and Sara Timberlain buys most of it, so don't dawdle." },
    { id = "n_lock_infernal", cat = "lock_shards", when = { class = "WARLOCK", carrying = 5565 },
      text = "That's no ordinary stone you're carrying, because it's black as pitch and the shop cat won't go near the counter. Whatever it calls down out of the sky, I'd rather it didn't call it down on Eastvale." },
  },
  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "It runs short of everything eventually: thread, rope, nails and patience. Your spirits won't sell me any of that, so I'll stick to coin." } },
      choices = {
        { text = "The camp's short of everything, so fair prices hold it together.", next = "BACK", reply = "Much as it pains my ledger. The loggers would string me up otherwise.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "When the camp runs short, a smart man doubles his prices.", next = "BACK", reply = "A smart man, maybe, and a lonely one by winter. I've thought about it, I'll admit.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Good stock keeps a camp running. That's worth paying for.", next = "BACK", reply = "Worth every copper, and I'll not apologise for my prices. You'll find them fair.", fx = { align = { order = 1 } } },
        { text = "I'll find what I need elsewhere for less.", next = "BACK", reply = "You might, but you'll be walking a long way for it. I'll be here when you're back.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Honey, mostly, out of the hollow oaks they fell, and they squabble over who gets to break the comb. I pay them fair for it and sell it fair, though the bees, poor things, never see a copper." } },
      choices = {
        { text = "Then leave the bees a tree or two. They've earned it.", next = "BACK", reply = "The loggers would argue with you, but I'll tell them a druid said so. I'll even believe it myself.", fx = { align = { honor = 1 } } },
        { text = "The bees will rebuild. Honey sells either way.", next = "BACK", reply = "Honey's honey, and they'll rebuild, but I'd still rather they kept a hollow or two.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Food and linen, every time. They buy a sharpening stone and think that's them ready, and then they're out by the bears with an empty pack and a sharp sword they can't eat." } },
      choices = {
        { text = "I'll buy the linen and the bread, then.", next = "BACK", reply = "That's the most sense a warrior's spoken in my shop all spring. Take a loaf extra.", fx = { align = { order = 1 } } },
        { text = "I'll buy the stone and take my chances.", next = "BACK", reply = "Come back hungry and I'll sell you bread at the same price. I always do.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Meat and bread, which your beast will eat, and that's about the end of it. Rallic Finn next door will tell you which arrows fly straight, and I'll tell you which ones are cheaper, which isn't always the same thing." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Meat and bread, which your beast will eat, and that's about the end of it. Your {pet} keeps looking at my dried meat, so you know, and I've counted that as well." },
      },
      choices = {
        { text = "I'll pay for good arrows. A clean shot's worth the coin.", next = "BACK", reply = "Good, and Rallic will be glad of it. Ask him which.", fx = { align = { honor = 1 } } },
        { text = "I'll take the cheap ones. A shot's a shot.", next = "BACK", reply = "Then they'll fly crooked and you'll need twice as many. Still, it's your coin.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "My father sold timber forty years and never once cheated a customer, and he died owning half this yard. A man who overcharges a mage gets a reputation, and a man known for honesty sells everything else in the house, so I'd rather lose your reagents than lose your trust." } },
      choices = {
        { text = "That's a fair way to keep a shop, Drake.", next = "BACK", reply = "I like to think so, and it's kept me in business twenty years. Come back any time.", fx = { align = { honor = 1 } } },
        { text = "You'd sell more if you just kept quiet about the tower.", next = "BACK", reply = "I would, for a month, and then I'd sell nothing at all. Honesty's a long game, friend.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "I'd sell you rope and lamp oil like anyone else, but I won't stock anything for summoning, because the loggers already say the woods past the mill are haunted. I'd rather not give them any more reason to believe it." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "I'd sell you rope and lamp oil like anyone else, but I won't stock anything for summoning, because the loggers already say the woods past the mill are haunted. Half of them watched your demon follow you up the road, so I'd rather not give them any more reason to believe it." },
      },
      choices = {
        { text = "That's wise, Drake. Some things shouldn't be sold over a counter.", next = "BACK", reply = "Thank you, and the loggers will thank you too, if they ever hear of it. I'll keep it that way.", fx = { align = { light = 1 } } },
        { text = "Fear's bad for trade. You're losing coin to superstition.", next = "BACK", reply = "Maybe I am, but I'd rather lose the coin than lose the loggers. They're my neighbours.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "I give, quietly, because if the loggers heard I'd given a family a sack of flour, I'd have a queue at the door by morning. There's a widow at the mill whose husband went under a falling oak in spring, and somehow her shelves never empty, though I'll swear I've no idea how." } },
      choices = {
        { text = "Quiet charity is the best kind. Bless you, Drake.", next = "BACK", reply = "Not a word to the widow, mind. I'd never hear the end of it.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Charity makes beggars. You'd do better to let them work.", next = "BACK", reply = "She works every day she can, friend, and still the shelves go bare. I'll keep doing as I do.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else, Drake.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Safe enough by day, but two of my carts were stopped near the Brackwell patch in spring, and the drivers came home with nothing but a story about red bandanas. Marshal Dughan says he's spread thin, and I believe him, though I'd believe him better with a few soldiers on my road." } },
      choices = {
        { text = "The law must reach the roads too. Dughan should hear of this.", next = "BACK", reply = "He has, and he's told me he's spread thin. Maybe he'll listen to you.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "The law won't help you. Hire swords and settle it yourself.", next = "BACK", reply = "I've thought about it, but swords cost more than carts. I'll keep asking the Marshal.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else, Drake.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "Good day, priest. I carry candles and I carry linen, and I'll sell you both at a fair price, which is a high price, because of the road." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "Paladin, you'll want oil for that plate, and I've plenty, counted, and I'll not ask what you've been smiting." },
        { id = "h_default", text = "I'm Drake Lindgren, and I sell general and trade supplies. Everything in this house came up the road from Stormwind on a cart, so if you think the prices are high, blame the road." },
        { id = "h_gnome", when = { race = "Gnome" }, text = "A gnome! I've nothing clever in stock, I'm afraid, but there's plenty of plain flux and thread if you're building something that won't explode." },
        { id = "h_rogue", when = { class = "ROGUE" }, text = "Throwing knives are on the left, and I've counted them, so you know. It's nothing personal; I count everything." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" },
          text = "Reagents for the mage, I suppose. I carry a few, but the tower charges less, which is the one thing I'll never say in front of a customer." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" },
          text = "I know what you are, and I'll tell you now that I don't carry anything your trade needs." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "Warrior, you'll want a whetstone and some linen, and I've both, counted twice." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "Hunter? Arrows are on the right, shot on the left, and before you ask, I've counted those too." },
        { id = "h_druidcl", when = { race = "NightElf", class = "DRUID", faction = "Alliance" }, text = "Kaldorei, and a long way from the sea you crossed. I've never sold to one of your people before, so tell me what a druid runs short of and I'll see if the cart brings it." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "Shaman, then. Totems need carrying, and I've packs for that. Buy something and we'll get along famously." },
      },
      again = {
        { id = "h_again", text = "Walk with me; this cart wants unloading before dark." },
        { id = "h_again2", text = "Talk costs nothing, which makes it the one thing in here I can't sell." },
      },
      choices = {
        { text = "Show me what you have.", next = "BUSINESS" },
        { text = "Loggers must go through a lot of rope.", next = "loggers" },
        { text = "How do the carts fare on the road?", next = "road" },
        { text = "Who else should I know in Eastvale?", next = "camp" },
        { text = "You'd really send customers to the tower?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "Would you sell it to me, if you did carry it?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "What do warriors forget to buy before they leave Eastvale?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "Do you sell anything for a hunter's beast?", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "You seem the sort to give to the needy quietly, Drake.", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "I'd guess the road from Stormwind is hard on your carts, Drake.", next = "xapala", when = { class = "PALADIN" } },
        { text = "Do the loggers ever bring you anything besides wood?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "A logging camp must run short of everything, Drake.", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Farewell, Drake.", next = "END" },
      },
    },
    loggers = {
      lines = { { id = "l_default", text = "Rope, whetstones and bandages, in that order, and bread when the camp cook's in a mood. Sara Timberlain buys thread for her linen, and the guards buy shot and pretend it's for the wolves." } },
      choices = {
        { text = "What else would it be for?", next = "loggers_shot" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    loggers_shot = {
      lines = { { id = "ls_default", text = "Boredom, mostly. They shoot at bottles on the fence posts when Supervisor Raelen isn't looking, and then they come back to me for more shot, so I've no complaints." } },
      choices = { { text = "Can we turn to something else?", next = "BACK", fx = { trait = { witty = 1 } } } },
    },
    road = {
      lines = { { id = "r_default", text = "Better since the marshals started paying adventurers to clear the hills, but a cart still goes missing now and then. Kobolds take the candles, of all things, and the Defias take whatever's left." } },
      choices = {
        { text = "Have you thought of hiring guards?", next = "road_guards" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    road_guards = {
      big = true,
      lines = { { id = "rg_default", text = "Priced a guard lately? One costs more than the cart's worth, and the Stormwind Guard is stretched thin enough already. Marshal Dughan says the crown will put more men on the roads, but I've heard that promise every spring." } },
      choices = {
        { text = "The crown will keep its word. Give it time.", next = "BACK", reply = "I hope you're right, and I'll keep waiting. It's the only thing I'm good at.", fx = { align = { order = 1 } } },
        { text = "Then the camp should arm its own carts.", next = "BACK", reply = "We might have to, and I've half a mind to start. Raelen won't pay for it, though.", fx = { align = { order = -1 }, affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    camp = {
      lines = { { id = "c_default", text = "Supervisor Raelen runs the camp and its quotas, Rallic Finn next door makes the bows, and the Hunters keep horses at the stables if you've the coin for one. Old Marshal Haggard lives in the manor to the south-east, though he doesn't come in much." } },
      choices = {
        { text = "Doesn't the marshal ever come in?", next = "camp_haggard" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    camp_haggard = {
      lines = { { id = "ch_default", text = "His eyes are going, and he's proud, so he'd rather sit at home than squint at a crowd. He still sends down for pipe tobacco every week, and I still carry it up myself." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "My father kept a stall in Stormwind's Trade District, and I came out here because a camp full of hungry loggers has no other shop." } },
    advice = { { id = "tp_ad", text = "Buy your bandages before you need them, friend. Nobody haggles well while bleeding." } },
    defias = { { id = "tp_defias", text = "They've robbed two of my carts this year, and both times they left the parchment, so I doubt they do much reading." } },
    _none = { { id = "tp_none", text = "If it isn't on my shelves or in my ledger, friend, I'm afraid I can't help you." } },
    stonemasons = { { id = "tp_stonemasons", text = "My father sold the masons their bread on credit while they built the walls, and when the nobles didn't pay them, they couldn't pay him. Debts roll downhill, friend, and they always land on a shopkeeper." } },
    booty_bay = { { id = "tp_booty_bay", text = "Goods from Booty Bay come up the coast at prices that would make a goblin blush, and then the goblins blush anyway and charge me more. I pass it on, I'm sorry to say." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "The Faire empties my shelves of rope, lamp oil and sweets every time it comes to Goldshire. I don't know what they do with the rope, and I've decided not to ask." } },
    varian = { { id = "tp_varian", text = "Trade was steadier when the king was in his keep. Since he went missing, every merchant in the Trade District has been pricing as if tomorrow might not come." } },
  },
}

-- Terry Palin: a lumberjack at the camp's mill.
P:NPC {
  key = "palin", id = TODO_NPC("Terry Palin"), name = "Terry Palin", title = "Lumberjack",
  bible = "bibles/eastvale_trades.md", role = "worker", tier = "service",
  communities = { "eastvale" }, temper = { "jovial" }, values = { "hardworking", "loyal" },
  impression = {
    first = "Under the jokes about his supervisor, he is proud of the work.",
    third = "{name} met Terry Palin, a cheerful lumberjack at the Eastvale mill.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Hey, it's my favourite visitor! Come and stand by the mill; you're better company than the sawdust." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. Say what you need, and don't keep an honest man from his work." },
    { id = "g_default", text = "Mind the sawdust, friend; it gets everywhere and never comes out." },
    { id = "g_back", when = { metBefore = true }, text = "Back at the lumber camp! Come to watch an honest man work, or to keep him from it?" },
  },
  notice = {
    { id = "n_lock_shadow", cat = "lock_shadow", when = { class = "WARLOCK" },
      text = "The saw's gone dull twice since you came near the mill, and the shadows on the woodpile lean toward you like the trees lean in a wind. Raelen will blame me for the blade either way, so would you stand on the far side of the stacks?" },
  },

  start = "hello",
  nodes = {
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "I joke about Supervisor Raelen, but I'm proud of the work: the trees come down, the boards go up and the kingdom gets built. Your spirits might see it differently." } },
      choices = {
        { text = "Honest work builds kingdoms, Terry. Be proud of it.", next = "BACK", reply = "I am, and it's good to hear somebody say it. Come and see the mill some time.", fx = { align = { honor = 1 } } },
        { text = "Too many trees come down. The forest should be left alone.", next = "BACK", reply = "Then where would the beams come from, friend? I'll leave the youngest standing, that's all I can do.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Every day, friend, for a spark in a sawmill takes the whole thing and the men in it besides. The wolves and bears ran the lads off the cut wood up north, so if you're handy with flame, aim it at them and not at my stacks." } },
      choices = {
        { text = "I'll be careful with fire near the mill.", next = "BACK", reply = "Thank you, and the stacks thank you too. Aim north, at the bears.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "A little fire never hurt green wood. You worry too much.", next = "BACK", reply = "Green wood's one thing, but a dry stack's another, and it all burns. Keep it away from my mill.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else, Terry.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Too often to count, because Stormwind's always building something and Raelen's always promising it beams by Tuesday. Last spring I counted the rings on one old oak and stopped at two hundred, and I didn't feel much like joking for the rest of the day." } },
      choices = {
        { text = "Plant an acorn for every oak you fell, Terry.", next = "BACK", reply = "I might, at that, and I think my ma would like it. I'll start this spring.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "The city needs beams. Old oaks can't stand forever anyway.", next = "BACK", reply = "Two hundred rings, though. I can't argue with the beams, but still.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "With an axe, once, and I don't recommend it, because an axe for trees isn't an axe for bears. I ran, and the bear ate my lunch, and Raelen docked me the morning anyway." } },
      choices = {
        { text = "Next time I'll stand between you and the bear.", next = "BACK", reply = "That's kind of you, and I'll hold you to it next time I'm up there. My lunch will thank you.", fx = { align = { honor = 1 } } },
        { text = "Running was smart. I'd have done the same.", next = "BACK", reply = "Glad to hear it, because the lads thought I was a coward. I'm still alive, which is more than the lunch can say.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else, Terry.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Bold enough that the lads won't go past the ridge without three of them together. The wolves aren't much better, mind, but the bears are the ones that sit on a bundle and won't give it back." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Bold enough that the lads won't go past the ridge without three of them together. That {pet} of yours looks like it could take a bear by itself, so could you lend it to me for a day?" },
      },
      choices = {
        { text = "I'll clear the bears so your lads can work.", next = "BACK", reply = "The lads will be grateful. They're up past the ridge.", fx = { align = { honor = 1 } } },
        { text = "I'll hunt the bears for their hides, not your lads.", next = "BACK", reply = "Fair enough, and the lads won't mind why so long as the bears are gone. Off you go.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Around these loggers, yes, because they've been jumpy since the Defias started cutting our timber at night and selling it in Westfall. A man with an axe and a fright is the most dangerous thing in this camp." } },
      choices = {
        { text = "Then I'll announce myself next time. Your safety matters.", next = "BACK", reply = "Thank you, and the lads will thank you too. Just whistle, or something.", fx = { align = { order = 1 } } },
        { text = "I'll go where I like as quietly as I like.", next = "BACK", reply = "One dark night that'll earn you an axe in the back, and I'll be sorry to hear it. Mind yourself.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "My back, friend, that's the trouble. Supervisor Raelen counts every beam, and when anything strange happens near the saw, it's my back she takes it out of. I've nothing against you personally, mind, but it has suffered enough." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "That {pet} of yours is standing right beside the saw, looking at it, and Supervisor Raelen counts every beam. I've nothing against you personally, but if a blade goes wrong with your servant this close, it's my back she takes it out of." },
      },
      choices = {
        { text = "Then I'll stand well clear of the saw, for your back's sake.", next = "BACK", reply = "Thank you, and my back thanks you too. Raelen's a hard one.", fx = { align = { light = 1 } } },
        { text = "Your back isn't my concern. I'll go where I please.", next = "BACK", reply = "It's mine, friend, and I'll thank you to remember it. Go round the long way.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "My old ma used to, every spring, and she'd plant an acorn for every oak my father felled. I don't do it myself, but I leave the youngest trees standing, and if that's a prayer then I've been saying it for twenty years." } },
      choices = {
        { text = "That's a prayer, Terry, and a good one.", next = "BACK", reply = "Thank you, I never thought of it that way. My ma would be pleased.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Trees are for cutting. Stormwind needs beams, not acorns.", next = "BACK", reply = "Aye, that's my trade. But I'll leave the young ones all the same.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else, Terry.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Real enough that the lads won't go back for the bundles, and I can't say I blame them, because I saw one open a man's arm to the bone last week. Raelen says it's the wolves pushing them down, and something's pushing the wolves, and nobody at the camp wants to find out what." } },
      choices = {
        { text = "I'll go north myself, so your lads needn't.", next = "BACK", reply = "Would you? The lads would be grateful, and so would I. Watch for what's behind the wolves.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "The lads take wages for danger. Let them earn them.", next = "BACK", reply = "Earn them every day, they do. But wages don't stitch an arm back on.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "Priest, a favour! Say a word for my back, would you? It's past saving, but a word can't hurt." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "Paladin, eh? You've the arms for an axe, friend, though I suppose you'd rather swing at something that swings back." },
        { id = "h_default", text = "Terry Palin, and before you ask, yes, I've been cutting trees since I could lift an axe. This mill turns Elwynn's oaks into beams for Stormwind, and I turn my back into knots doing it." },
        { id = "h_bundle", when = { questActive = TODO_QUEST("A Bundle of Trouble") }, text = "Out gathering the bundles we left in the woods? Bless you, because I'm not going back for them with the bears out there, and Raelen knows it." },
        { id = "h_warrior", when = { class = "WARRIOR" }, text = "You've shoulders for this work, friend. If you ever tire of the sword, Raelen pays every week and the bears only bite now and then." },
        { id = "h_tauren", when = { race = "Tauren" }, text = "By the Light, you're bigger than the logs! Don't take it the wrong way, but I'd pay good silver to see you carry a beam." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Alliance" },
          text = "You came in so quiet I nearly put my axe through you thinking you were a stump. Make a noise next time, will you?" },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Alliance" },
          text = "There's a chill come in with you that I don't like, and it's not the weather. Keep your distance from the mill, if you would." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Alliance" }, text = "Hunter, are you? Are you here for the bears? Say you're here for the bears, because I've a stack of bundles out in the woods with my name on them." },
        { id = "h_druidcl", when = { race = "NightElf", class = "DRUID", faction = "Alliance" }, text = "A night elf in a logging camp, and I can see by your face what you think of all these stumps. I'll not argue, but I'll tell you I leave the young ones standing." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Alliance" }, text = "A word, mage. Don't set any fires near my timber, because I've worked too hard on those beams to watch them go up in a flash." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "Shaman, tell me something. Can your spirits make the supervisor smile? Because nothing else has worked." },
      },
      again = {
        { id = "h_again", text = "I'm meant to be stacking, so ask quickly." },
        { id = "h_again2", text = "I've a minute before Raelen counts the pile again, so make it count." },
      },
      choices = {
        { text = "What's Supervisor Raelen like?", next = "raelen" },
        { text = "All this wood must be bound for Stormwind.", next = "wood" },
        { text = "How did the crews come to leave wood in the forest?", next = "bundles" },
        { text = "I know this work. I was a woodsman here.", next = "woodsman", when = { origin = "human_eastvale_woodsman" } },
        { text = "Should a rogue really make noise around loggers?", next = "xrogue", when = { class = "ROGUE", faction = "Alliance" } },
        { text = "Why keep me away from the mill? Afraid of what might happen?", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "You look like you've fought off a bear or two yourself.", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "The bears around the mill seem to be getting bold.", next = "xhuntcl", when = { class = "HUNTER", faction = "Alliance" } },
        { text = "Does anyone pray for the woods you cut, Terry?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "The bears up north sound like a real danger, Terry.", next = "xapala", when = { class = "PALADIN" } },
        { text = "How many trees does the mill take in a season?", next = "xdruid", when = { class = "DRUID", faction = "Alliance" } },
        { text = "Do you worry about fire at the mill, Terry?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "You seem to like working the mill, for all your grumbling.", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Back to work with you.", next = "END" },
      },
    },
    raelen = {
      lines = { { id = "r_default", text = "Strict as a sawblade and twice as sharp, but she's never once short-changed us on pay. Stormwind sets her a quota, and she counts every log because they count every log she sends." } },
      choices = {
        { text = "Does she ever ease up?", next = "raelen_ease" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    raelen_ease = {
      lines = { { id = "re_default", text = "Once a year, at harvest, she lets us finish an hour early. The rest of the time she says the city's waiting on us, and the trouble is, she's right." } },
      choices = {
        { text = "A firm hand keeps the camp fed.", next = "BACK", reply = "Fair enough, though my back doesn't agree. The city's waiting, as Raelen says.", fx = { align = { order = 1 } } },
        { text = "Nobody should be worked that hard.", next = "BACK", reply = "I keep telling myself so, but the beams don't cut themselves. Still, it's nice to hear.", fx = { align = { order = -1 }, affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    wood = {
      lines = { { id = "w_default", text = "Down the road to Stormwind, mostly, for the rebuilding. Whole streets in the city still want new roofs and walls after the orcs burned it, and every beam in them started out here." } },
      choices = {
        { text = "Do the masons pay you for it?", next = "wood_masons" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    wood_masons = {
      big = true,
      lines = { { id = "wm_default", fx = { learn = { "stonemasons" } }, text = "The crown pays Raelen, and Raelen pays us. The stonemasons weren't so lucky, from what I hear; they rebuilt Stormwind and the nobles wouldn't pay them for it, and some of them went off to Westfall angry." } },
      choices = {
        { text = "The nobles cheated honest workers. That's a crime.", next = "BACK", reply = "A crime, and I've thought so since I heard it. Somebody should answer for it.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "Angry or not, turning outlaw was their choice.", next = "BACK", reply = "Their choice, I suppose, and I'll not defend it. But I can see why they were angry.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    bundles = {
      lines = { { id = "bu_default", text = "Ever tried carrying a bundle with a bear behind you? You'd drop it quick, too. The wolves and bears got bold and came right up to the cutting, and Raelen asked Deputy Rainer for help, but Westbrook has its own troubles." } },
      choices = {
        { text = "I hope none of the crew were hurt.", next = "bundles_hurt" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    bundles_hurt = {
      lines = { { id = "bh_default", text = "Scratches and one broken arm, and one of the younger lads won't go past the treeline without a torch now, even at noon. I don't laugh at him, since I ran just as fast." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    woodsman = {
      lines = { { id = "ws_default", text = "Remember the old foreman's rule, then: you never fell a tree you haven't walked around twice. Raelen hasn't changed it, though she's changed nearly everything else." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK", fx = { affinity = 1 } } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "Eastvale born, Eastvale raised, and I expect I'll be Eastvale buried, under a very good oak." } },
    advice = { { id = "tp_ad", text = "Never stand downhill of a falling tree, and never stand near Raelen when the count comes up short." } },
    eastvale = { { id = "tp_eastvale", text = "It's loud, it's honest work, and the supper's hot. A man could do worse." } },
    _none = { { id = "tp_none", text = "Couldn't say, friend. Ask me about trees and I'll talk all day." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "I went to the Faire once and tried to beat their strongman at arm wrestling, and my right arm hasn't lifted a beam the same since. It was worth it, mind." } },
    heroes_vigil = { { id = "tp_heroes_vigil", text = "My great-grandad's name is on the stone out on Stone Cairn Lake, with the others who died when the orcs burned Goldshire. I used to row out and sit with it, before those wizards took the island." } },
    scourge = { { id = "tp_scourge", text = "A refugee came through camp last spring talking about the plague in Lordaeron, and how whole villages lay down sick and got up wrong. I didn't sleep well that week, and I keep an axe by the bed now." } },
  },
}
