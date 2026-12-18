-- Haughty Modiste, fashion procurer at Steamwheedle Port (0.72.0). Voice: bibles/haughty_modiste.md
-- Sells style to kings and warchiefs at a scandalous markup; pirate hats are this season's look.
local P = RPGDialogueAPI:Pack("rpgd.tanaris")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "haughty_modiste", id = TODO_NPC("Haughty Modiste"), name = "Haughty Modiste",
  bible = "bibles/haughty_modiste.md", role = "vendor", tier = "quest",
  communities = { "steamwheedle_port" }, temper = { "smooth", "sharp" }, values = { "profit", "proud" },
  notices = { "kit", "craft" },
  impression = {
    first = "She calls everyone sweetie, and none of them kindly.",
    third = "{name} met the Haughty Modiste, a goblin fashion procurer at Steamwheedle Port with expensive taste in pirate hats.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Oh, my favourite courier, and you look positively stylish today, sweetie! Come in, come in, I've a new hat to show you." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you, sweetie. If you're buying, come in, and if you're not, do try not to drip sand on my velvet." },
    { id = "o_pir_admire", when = { gossip = { topic = "pirates", stance = "admire" } }, text = "I hear you fancy the pirate life, sweetie. Do try to steal something with a little taste, because the Southsea dress like a bilge on fire." },
    { id = "g_default", text = "Yes? If you're buying, sweetie, come in, and if you're browsing, browse quickly, because my time is billed by the minute and you can't afford many." },
    { id = "g_hats", when = { questActive = TODO_QUEST("Pirate Hats Ahoy!") }, text = "Do you have all twenty hats, sweetie? I don't believe you, so let me see them, and let me count them, twice." },
    { id = "g_hats_done", when = { questDone = TODO_QUEST("Pirate Hats Ahoy!") }, text = "Ah, my hat courier! You look almost presentable today, sweetie. Almost." },
    { id = "g_away", when = { away = 14 }, text = "Gone {away}, and wearing the same thing you left in, I see. We'll talk about that, sweetie, and the talk will cost you." },
    { id = "g_word_pleased", when = { word = "pleased" }, text = "People are saying nice things about you, sweetie. Imagine what they'd say if you dressed better, and imagine what I'd charge to make it happen." },
  },

  notice = {
    { id = "n_rags", cat = "kit", when = { durability = { max = 0.25 } },
      text = "Oh, sweetie, no. Those aren't clothes any more, those are a cry for help." },
    { id = "n_tailor", cat = "craft", when = { profession = "Tailoring" },
      text = "A tailor! Then you'll understand that what I do is art, sweetie, and what you do is sewing, and art sells for thirty times as much. Don't take it personally." },
  },

  start = "hello",
  nodes = {
    x8_wear = {
      lines = {
        { id = "x8_wear_1", text = "Never, sweetie, and I'm offended that you'd ask. A procurer does not wear the trend, she sells it, and the moment I put one on, everyone would think it was over. My own taste is far too refined for anything that's been on a pirate." },
        { id = "x8_wear_2", when = { class = "ROGUE" }, text = "Never, sweetie, and from the look of your fingers you'd steal it off my head before I'd tied it. A procurer does not wear the trend, she sells it, and my own taste is far too refined for anything that's been on a pirate." },
      },
      choices = {
        { text = "Then what do you wear?", next = "x8_wear2" },
        { text = "Selling what you'd never wear. That's very honest of you.", next = "BACK", reply = "Honest, sweetie? I prefer to call it discerning." },
        { text = "I'll keep my hat to myself. Something else.", next = "BACK" },
      },
    },
    x8_wear2 = {
      lines = {
        { id = "x8_wear2_1", text = "Whatever won't be in fashion for another two seasons, sweetie, so that by the time it is, everyone remembers that I wore it first. That is the whole secret of the trade, and I've just told it to you for nothing, which is very unlike me." },
      },
      choices = {
        { text = "I'll keep the secret.", next = "BACK", reply = "Do, sweetie. It's worth more than anything in your bags." },
      },
    },
    x8_silk = {
      lines = {
        { id = "x8_silk_1", text = "Booty Bay, by the Cartel's ships, and some from Ratchet when the captains have taste, which is rarely. The good silk comes from far across the sea, and I'll not tell you how, but it involves a captain who owes me a very large favour." },
        { id = "x8_silk_2", when = { profession = "Tailoring" }, text = "Booty Bay, sweetie, on the Cartel's ships, and you'll want to know the real source, being a tailor. I'll not tell you, but it involves a captain who owes me a very large favour and a cargo hold nobody inspects." },
      },
      choices = {
        { text = "What favour does he owe you?", next = "x8_silk2" },
        { text = "Silk and secrets. That's your trade, isn't it?", next = "x8_silk2" },
      },
    },
    x8_silk2 = {
      lines = {
        { id = "x8_silk2_1", text = "I dressed his wife for a duke's ball, sweetie, and she looked better than the duchess, and the duke noticed. The captain says I saved his marriage, which I didn't, but I did save his reputation, and in my trade that is much more valuable." },
      },
      choices = {
        { text = "Reputation is everything, then.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am a procurer of fashionable apparel for the elite of Azerothian society. Kings and queens and warchiefs all wear what I decide is in style, and they pay through the nose for it, which is the best part." },
        { id = "h_before", when = { questBefore = TODO_QUEST("Pirate Hats Ahoy!") },
          text = "You're the help the Cartel sent? I suppose you'll do, sweetie, so listen carefully, because this season's look is pirate, I'm short on hats, and every day without them is gold walking out the door." },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("Pirate Hats Ahoy!") },
          text = "Lost Rigger Cove, down the coast, and a great many pirate hats by whatever means you like. In pristine condition, darling, because blood doesn't come out of felt and stained felt doesn't sell." },
        { id = "h_recent", tags = { "news" }, when = { questRecent = { TODO_QUEST("Pirate Hats Ahoy!"), days = 3 } },
          text = "Oh, you're a darling, even if it took longer than I'm used to. Once they're cleaned and personalized, these hats will make me a small fortune. Do spend some of your reward on a bath, sweetie." },
        { id = "h_nelf", when = { race = "NightElf" },
          text = "A night elf, and with those ears you can carry off a hat most people can't. Don't let it go to your head, there's barely room as it is." },
        { id = "h_tauren", when = { race = "Tauren" },
          text = "Oh my, the horns. Nothing I sell will fit you, sweetie, but you're welcome to stand there and admire it." },
      },
      again = {
        { id = "h_again", text = "Something else, sweetie? I charge for consultations, normally, and handsomely." },
        { id = "h_again2", text = "You have until I lose interest, and my interest is very expensive." },
      },
      choices = {
        { text = "What's in fashion this season?", next = "hats" },
        { text = "I doubt kings really buy from you.", next = "kings" },
        { text = "Is there a reason you set up shop here at the port?", next = "port" },
        { text = "What's wrong with how I dress?", next = "dress" },
        { text = "As a tailor, what's your secret?", next = "tailor", when = { profession = "Tailoring" } },
        { text = "Let me see what you sell.", next = "BUSINESS" },
        { text = "Surely you have rivals in this trade.", next = "w9_rival" },
        { text = "Do you ever wear a pirate hat yourself?", next = "x8_wear" },
        { text = "Where do you get your silks, sweetie?", next = "x8_silk" },
        { text = "I'll be going.", next = "END" },
      },
    },

    w9_rival = {
      lines = { { id = "w9_rival_d", text = "Rivals, sweetie? I have imitators, which is a different thing entirely. There's a gnome in Booty Bay selling \"pirate chic\" off a cart, and a goblin in Ratchet who dyes old hats and calls them new, and neither of them would know a good brim if it bit them." } },
      choices = {
        { text = "What makes yours better?", next = "w9_rival2" },
        { text = "A hat is a hat.", next = "w9_rival2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    w9_rival2 = {
      lines = { { id = "w9_rival2_d", text = "Mine are authentic, sweetie, taken from genuine pirates by genuine adventurers, cleaned, blocked and given a story, and the story is what the nobles pay for. My imitators sell cloth, and I sell the idea of danger to people who would faint at the real thing." } },
      choices = {
        { text = "That's surprisingly honest of you.", next = "BACK", reply = "Don't spread it about. Honesty is terrible for my image, sweetie." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hats = {
      lines = { { id = "ht_default", text = "Pirate hats, sweetie, because everyone wears what I've told them to. A pirate hat says danger and adventure and a certain disregard for the law, and the pirates of Lost Rigger Cove won't be needing theirs once the Cartel is done with them." } },
      choices = {
        { text = "You're selling stolen hats to the rich?", next = "hats_stance" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hats_stance = {
      big = true,
      lines = { { id = "hs_default", text = "Stolen is such an ugly word, sweetie. The pirates stole everything they own, I'm simply returning a little of it to polite society, with a markup for my trouble, a generous one." } },
      choices = {
        { text = "Fair. Pirates have no claim on anything.", next = "BACK", reply = "Finally, someone with taste and sense both, sweetie, and you'd look divine in that feathered number from the Wavestrider haul.", fx = { align = { honor = -1 } } },
        { text = "Profiting from the dead is low, even for you.", next = "BACK", reply = "Low? Darling, I prefer the word thrifty, and the dead aren't complaining about their hats, so I don't see why you should.", fx = { affinity = -1, align = { honor = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    kings = {
      lines = { { id = "k_default", text = "Kings, queens and warchiefs, sweetie, all of them. Not personally, of course, but through very discreet buyers who never tell their masters where the hat came from." } },
      choices = {
        { text = "So you've never met one?", next = "kings_met" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    kings_met = {
      lines = { { id = "km_default", text = "A good procurer is never seen, sweetie, only her work is. Now stop asking such impertinent questions, or I'll start asking where you got those boots." } },
      choices = { { text = "Point taken.", next = "BACK", fx = { trait = { witty = 1 } } } },
    },
    port = {
      lines = { { id = "p_default", text = "Ships come in here from Booty Bay and Ratchet and everywhere else that matters, and that's where my buyers send their orders, with deposits. The sand is dreadful for the fabrics, but the shipping rates are divine." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    dress = {
      lines = { { id = "d_default", text = "Where to begin, sweetie? You dress for fighting things, which is fine for fighting things, but nobody will ever invite you anywhere twice." } },
      choices = {
        { text = "I'm happy as I am, thank you.", next = "BACK", fx = { trait = { brave = 1 } } },
        { text = "I suppose you have a suggestion.", next = "dress_suggest" },
      },
    },
    dress_suggest = {
      lines = { { id = "ds_default", text = "A hat, obviously, and a bath, even more obviously. After that we can talk about colour, though I suspect you'll ignore me." } },
      choices = { { text = "I probably will.", next = "BACK", fx = { affinity = 1 } } },
    },
    tailor = {
      lines = { { id = "ta_default", text = "My secret, sweetie, is that anyone can sew, but very few can convince a duke that a hat is worth what he paid for it. Learn to sell, and the sewing will look after itself." } },
      choices = { { text = "I'll keep that in mind.", next = "BACK", fx = { affinity = 1 } } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "A goblin of taste in a world that has none, sweetie. It's a lonely calling, but it pays, and it pays very well." } },
    advice = { { id = "tp_ad", text = "Charge what it's worth to them, not what it cost you. That's the only rule in fashion, and in life." } },
    bloodsail = { { id = "tp_bloodsail", text = "Dreadful pirates with dreadful hats, nothing like the Southsea ones. Red is so obvious." } },
    gadgetzan = { { id = "tp_gadgetzan", text = "Gadgetzan is a fashion desert, sweetie, in every sense, and I'm the only oasis. Everyone here dresses as though the sand chose their wardrobe." } },
    booty_bay = { { id = "tp_booty_bay", text = "Booty Bay has a certain pirate charm, sweetie, but the hats are a disgrace. I've offered to help, and they keep throwing me off the docks." } },
    prestor = { { id = "tp_prestor", text = "Lady Prestor is the best-dressed woman in Stormwind, sweetie, and I've heard she has her gowns made specially. I'd give anything to know who her tailor is." } },
    jaina = { { id = "tp_jaina", text = "Lady Proudmoore dresses like a sensible mage, sweetie, all blues and practical sleeves. It's a crime, with a face like that." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "The Darkmoon Faire has the most dreadful costumes, sweetie, all patches and tassels. I've offered to redesign them, and Silas laughed at me." } },
    _none = { { id = "tp_none", text = "I don't concern myself with that, sweetie. Is it wearable? Is it sellable? No? Then it isn't my problem." } },
  },
}
