-- Nighthaven's small market: Geenia Sunshadow (robes), Darnall (tailoring supplies), Meliri (weapons), Kharedon (light armor).
-- Voice: bibles/nighthaven_market.md
local P = RPGDialogueAPI:Pack("rpgd.moonglade")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Geenia Sunshadow
---------------------------------------------------------------------------
P:NPC {
  key = "geenia", id = TODO_NPC("Geenia Sunshadow"), name = "Geenia Sunshadow", title = "Speciality Dress Maker",
  bible = "bibles/nighthaven_market.md", role = "vendor", tier = "service",
  communities = { "nighthaven" }, temper = { "warm", "chatty" }, values = { "craft", "friendly" },
  notices = { "druid", "naked" },

  impression = {
    first = "She measures every visitor with her eyes before they've said hello.",
    third = "{name} met Geenia Sunshadow, the dressmaker of Nighthaven.",
  },

  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Oh, it's you, it's you! Come here, let me look. I've been saving a bolt of moonweave in your colors, just in case." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Robes are on the rack. You'll find your size, I'm sure. I'm rather busy today, so do call if you need me." },
    { id = "g_default", text = "Oh, come in, come in! Let me see you in the light. Yes, I thought so; you need a new robe." },
    { id = "g_back", when = { metBefore = true }, text = "There you are! I knew that color would bring you back to me." },
  },

  notice = {
    { id = "n_druid", cat = "druid", when = { class = "DRUID", form = { "bear", "cat" } },
      text = "Oh, druid, please don't shed on my bolts! Change back, there's a dear, and then I'll show you something beautiful." },
    { id = "n_naked", cat = "naked", when = { nearlyNaked = true },
      text = "My goodness, you need me more than anyone who has walked through that door this year. Come here and let me find you something before the Keeper sees you." },
  },

  start = "hello",
  nodes = {
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true,
          text = "I'm Geenia Sunshadow, and I make robes for the druids who come to Nighthaven, and for anyone else with the good sense to want one. Moonglade is the most beautiful place in the world, and I don't see why the people in it should dress like they've been sleeping in a barrow den." },
        { id = "h_tauren", when = { race = "Tauren" },
          text = "A tauren! I've had to learn to cut for your shoulders, and I'm still not sure I've got the horns right on the hoods. Come and stand by the window and let me take a proper look at you." },
      },
      again = {
        { id = "h_again", text = "I've a hem half-finished, dear, but I can talk while I sew." },
        { id = "h_again2", text = "I'm listening; turn a little to the left while you talk, there's a dear." },
        { id = "h_again3", text = "Anything more? You can't rush a good hem or a good chat." },
      },
      choices = {
        { text = "Show me your robes.", next = "BUSINESS" },
        { text = "Who buys robes in Moonglade?", next = "who" },
        { text = "Where do you get your cloth?", next = "cloth" },
        { text = "You were measuring me before I said hello.", next = "measure" },
        { text = "Do the druids really care what they wear?", next = "druids" },
        { text = "Do my robes survive when I change shape?", next = "shift", when = { class = "DRUID" } },
        { text = "What's the trouble with horns and hoods?", next = "horns", when = { race = "Tauren" } },
        { text = "What's the most difficult robe you've ever made?", next = "w_hard" },
        { text = "Goodbye, Geenia.", next = "END" },
      },
    },
    who = {
      lines = { { id = "wh_default", text = "Druids, mostly, from both the Horde and the Alliance, and the Keeper's peace means I sell to both and nobody minds. The tauren like heavy cloth and the night elves like it light, and I've stopped trying to make one robe that pleases both of them." } },
      choices = {
        { text = "Does the Horde ever give you trouble?", next = "who_horde" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    who_horde = {
      big = true,
      lines = { { id = "wh2_default", text = "Not once, in Moonglade, though I hear the stories from Ashenvale like everyone else. Some of my neighbours say I shouldn't sell to them at all, peace or no peace." } },
      choices = {
        { text = "The peace here is sacred. Sell to anyone.", next = "BACK", reply = "That's how I've always felt, and the Keeper agrees with us both. A dress doesn't know which side its wearer fights for.", fx = { align = { order = 1 } } },
        { text = "Your neighbours have a point. Ashenvale is still bleeding.", next = "BACK", reply = "I won't pretend I haven't wondered myself. But Moonglade is the one place the bleeding stops, and I'd like to keep it so.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    cloth = {
      lines = { { id = "cl_default", text = "Darnall brings in thread and cloth from Darnassus, and I buy wool from a Horde trader who'd rather I didn't say his name. The dyes I make myself, from Moonglade flowers, and those are a secret, so don't ask." } },
      choices = {
        { text = "I won't ask. Something else.", next = "BACK", fx = { trait = { discreet = 1 } } },
        { text = "A Horde trader hiding his name? Who's he hiding from?", next = "cloth_trader" },
      },
    },
    cloth_trader = {
      lines = { { id = "ct_default", text = "Neither of us wants that conversation. His own people would ask why he's selling to an elf, and mine would ask why I'm buying from an orc. In Moonglade we can simply be two people who like good wool." } },
      choices = {
        { text = "Is that peace real, or only pretending?", next = "cloth_peace" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    cloth_peace = {
      lines = { { id = "cp_default", text = "Real here, at least, for as long as the Keeper keeps it and the wardens keep the road. Whether it would last a day in Ashenvale I couldn't tell you, and I'd rather not be the one to find out." } },
      choices = { { text = "I had something else on my mind.", next = "BACK", fx = { learn = { "cenarion_circle" } } } },
    },
    measure = {
      lines = {
        { id = "me_default", text = "Of course I was, dear; it's terribly rude not to. You carry your weight on your right side and you've been wearing that collar too tight, and I could fix both of those things by tomorrow evening." },
        { id = "me_plate", when = { class = { "WARRIOR", "PALADIN" } }, text = "Of course I was, though under all that metal I had to guess. Even a warrior wants something soft to wear when the armor comes off, and I'd make it in a colour that doesn't rust." },
      },
      choices = {
        { text = "Do you size up everyone who comes in?", next = "measure_all" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    measure_all = {
      lines = { { id = "ma_default", text = "Everyone, even the Keeper, though I've never dared offer him a robe. He's half a stag, and I wouldn't know where to begin, and I suspect the forest dresses him well enough." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK", fx = { trait = { witty = 1 } } } },
    },
    druids = {
      lines = { { id = "dr_default", text = "The young ones do, desperately, though they pretend otherwise. The old ones wear the same robe for centuries and call it humility, and I call it the reason I have to stand upwind of them at the Moonwell." } },
      choices = {
        { text = "Surely the old ones have earned some humility.", next = "druids_old" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    druids_old = {
      lines = { { id = "do_default", text = "They've earned anything they like, dear, and they've slept through more of history than I've lived. I only think a druid can be humble and well hemmed at once, and so far nobody's proved me wrong." } },
      choices = {
        { text = "Simple robes suit a druid. Leave the old ones be.", next = "BACK", fx = { align = { light = 1 } } },
        { text = "A little pride in one's look never hurt anyone.", next = "BACK", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    shift = {
      lines = { { id = "sh_default", text = "They go wherever you go when you change, and come back with you, though Kharedon will tell you how a bear's shoulders strain the seams. I leave a little ease in the back of every druid's robe, just in case." } },
      choices = { { text = "Thoughtful. Something else.", next = "BACK" } },
    },
    horns = {
      lines = { { id = "ho_default", text = "Every tauren's horns curve differently, and a hood that fits one splits on the next, so I've started cutting slits and hoping. The Bluff tailors would laugh at me, I'm sure, but none of them have to dress a Runetotem and a Bloodhoof on the same afternoon." } },
      choices = { { text = "Slits work for me. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    w_hard = {
      lines = {
        { id = "w_hard_default", text = "A ceremonial robe for a tauren archdruid, dear, with a hood for horns as wide as my outstretched arms. I made the pattern three times, and on the fourth try he came in and simply knelt so I could measure him properly. I nearly cried." },
      },
      choices = {
        { text = "He knelt for you?", next = "w_hard2" },
        { text = "Horns that wide?", next = "sa_horns" },
      },
    },
    sa_horns = {
      lines = {
        { id = "sa_horns_a", text = "Wider, if anything, for I was being polite. Tauren horns were never made with hoods in mind, and every pattern I drew either caught on the tips or sat on his brow like a grain sack." },
      },
      choices = { { text = "I can picture it.", next = "BACK" } },
    },
    w_hard2 = {
      lines = {
        { id = "w_hard2_default", text = "He did, very gravely, as if it were nothing at all. He said that a tailor should be able to see the whole of what she is dressing. I have never forgotten it, and now I ask every tauren to sit down for the hood, and they all do, and they all look a little surprised." },
        { id = "w_hard2_w1", when = { race = "Tauren" }, text = "Would you sit for me a moment, dear? Just to see. I promise I won't make you buy anything." },
      },
      choices = {
        { text = "A wise archdruid.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "Can we turn to something else, Geenia?", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Robes, cloth, color, and who in Nighthaven needs a new hem." } },
    cenarion_circle = { { id = "tp_cc", text = "They're my best customers, dear, though they always want green." } },
    advice = { { id = "tp_ad", text = "Wear something you can move in. You never know when you'll need to run, or turn into a bear." } },
    _none = { { id = "tp_none", text = "Oh, I wouldn't know about that. Ask me about something I can sew." } },
  },
}
