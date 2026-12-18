-- Nilith Lokrav: a human warlock and tailor camped near Blackrock Mountain, guarding the gorge's shadow silk spiders and hunting the Undermarket. Voice: bibles/nilith.md
local P = RPGDialogueAPI:Pack("rpgd.searinggorge")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "nilith", id = TODO_NPC("Nilith Lokrav"), name = "Nilith Lokrav",
  bible = "bibles/nilith.md", role = "questgiver", tier = "quest",
  communities = { "searing_gorge_wilds" }, temper = { "cool", "precise" }, values = { "craft", "ruthless" },
  notices = { "profession", "class" },

  impression = {
    first = "She is quite willing to have people killed over a thread.",
    third = "{name} met Nilith Lokrav, a warlock tailor camped near Blackrock Mountain who guards the Searing Gorge's shadow silk.",
  },

  greetings = {
    { id = "dp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, you. Come, mind the spiders, and I'll show you the finest silk this side of the Undermarket." },
    { id = "dp_cold", when = { metBefore = true, disposition = { max = 34 } }, text = "You. State your business, and keep your hands off my spiders." },
    { id = "g_op_hammer", when = { gossip = { topic = "twilights_hammer", stance = "redeemable" } }, text = "Zamael, the caged ghost up on Firewatch Ridge, tells anyone who'll listen that you think the Hammer's idolaters can be saved. I'd sooner save the spiders, but it's your time to waste." },
    { id = "g_default", text = "Mind Raze; he's harmless unless I say otherwise, and I rarely say otherwise to people who are useful." },
    { id = "g_back", when = { metBefore = true }, text = "There you are, and still in one piece. Good, I prefer my helpers that way." },
    { id = "g_away", when = { away = 14 }, text = "You've been away {away}, and the spiders have spun whole sheets of silk in that time. Someone always comes to take it, so I'm glad you're back." },
    { id = "g_word_angered", when = { word = "angered" }, text = "Word is you've annoyed someone in the Gorge. That's fine, so long as it wasn't one of my spiders." },
  },

  notice = {
    { id = "n_tailor", cat = "profession", when = { profession = "Tailoring" },
      text = "You're a tailor; I can see it in how you look at my bolts before you look at me. Good, then you'll understand why I'm so protective of them." },
    { id = "n_lock", cat = "class", when = { class = "WARLOCK" },
      text = "A fellow warlock, and you've brought your own companion. Keep it away from Raze, because he doesn't like to share his fire." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Nilith Lokrav. I work shadow silk, the finest cloth a tailor can put a needle to, and the spiders of the Searing Gorge are the only reason I'd live in this furnace." },
        { id = "h_poach_active", tags = { "news" }, when = { questActive = TODO_QUEST("Shadoweaver") },
          text = "Five poachers, by my count, wandering the gorge and slaughtering spiders by the dozen without a thought for next season. Start north, and take Raze if you need him." },
        { id = "h_poach_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("Shadoweaver"), days = 3 } },
          text = "The poachers are gone, and the spiders have already started spinning again in the north. You've done the craft a service, whether or not you sew." },
        { id = "h_market_active", tags = { "news" }, when = { questActive = TODO_QUEST("The Undermarket") },
          text = "Trade Master Kovic and his brute Clunk, down at the Cauldron with their Dark Iron friends. Kill them both and bring me Kovic's satchel, and the Undermarket will think twice about sending more." },
        { id = "h_market_done", tags = { "news" }, when = { questDone = TODO_QUEST("The Undermarket") },
          text = "Kovic is dead, and his satchel held nothing worth my time, which is a pity. Has Vizzklick in Gadgetzan had his good news yet?" },
        { id = "h_tailor", when = { profession = "Tailoring" },
          text = "Another tailor, and one who's come a long way to find me, by the look of your boots. Shadow silk is worth the walk, though the gorge will tell you otherwise." },
      },
      again = {
        { id = "h_again", text = "Be brief; the light is good for close work just now." },
        { id = "h_again2", text = "Something more? Raze is listening as well, and he's never liked a long-winded guest." },
      },
      choices = {
        { text = "What is shadow silk?", next = "silk" },
        { text = "Who else troubles your trade here?", next = "market" },
        { text = "Tell me about Raze.", next = "raze" },
        { text = "Isn't it dangerous living so near Blackrock Mountain?", next = "camp" },
        { text = "How do you weave shadow silk?", next = "xtailor", when = { profession = "Tailoring" } },
        { text = "Few warlocks have the nerve to bind an infernal.", next = "xlock", when = { class = "WARLOCK" } },
        { text = "Who buys your shadow silk?", next = "w9_buy" },
        { text = "I'll leave you to your silk.", next = "END" },
      },
    },

    w9_buy = {
      lines = { { id = "w9_buy_d", text = "Vizzklick, in Gadgetzan, who pays well and asks nothing, and a handful of tailors in Stormwind and Undercity who think it's spun by ghosts. I let them believe it, because mystery adds a third to the price." } },
      choices = {
        { text = "Doesn't Vizzklick ask where it comes from?", next = "w9_buy2" },
        { text = "That's dishonest.", next = "BACK", reply = "It's selling, friend. Every merchant from here to Gadgetzan tells a better story than I do." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    w9_buy2 = {
      lines = { { id = "w9_buy2_d", text = "Vizzklick knows exactly where it comes from, which is why he pays without haggling and why he never sends anyone else to find me. A good buyer protects his supplier, and a good supplier keeps her spiders alive, and everyone else can believe what they like." } },
      choices = {
        { text = "A sensible arrangement.", next = "BACK", reply = "It is. I like sensible people, which is why you're still here." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    silk = {
      lines = {
        { id = "si_default", text = "The thread the gorge spiders spin, dark as a moonless night and stronger than it has any right to be, and every serious artisan in our trade wants it. It holds an enchantment better than any cloth I know of." },
      },
      choices = {
        { text = "Why coddle the spiders? Just take the silk.", next = "silk_poach" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    silk_poach = {
      lines = {
        { id = "sp_default", text = "Dead spiders spin nothing. The poachers kill whole nests for one season's thread, and I harvest carefully so there's silk next year. I'm not sentimental about it; I simply prefer to have a supply." },
      },
      choices = {
        { text = "So you had the poachers killed for profit.", next = "silk_judge" },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    silk_judge = {
      lines = {
        { id = "sj_default", text = "For the craft, and for the spiders, and yes, for profit, in no particular order. I asked you to end them, not to like it, and you're free to think what you please about me." },
      },
      choices = {
        { text = "Poachers knew the risk. Their deaths are on them.", next = "BACK", reply = "They knew it and came anyway, so I'll waste no tears, and I'm glad you won't either. The northern nests are spinning again already.", fx = { align = { light = -1 } } },
        { text = "Killing men over thread is too much.", next = "BACK", reply = "Too much for you, perhaps, and I'll not ask you to like it. They were killing the spiders for less.", fx = { align = { light = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    market = {
      lines = {
        { id = "ma_default", text = "The Undermarket, cutthroat traders who'll sell, move or trade anything for the right price, and they've set up a base here with close ties to the Dark Iron. Trade Master Kovic runs it, with a great lump named Clunk to do his lifting." },
      },
      choices = {
        { text = "What's your quarrel with the traders?", next = "market_why" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    market_why = {
      lines = {
        { id = "mw_default", text = "They undercut every honest merchant from here to Gadgetzan, they buy from the poachers, and anyone who does business with the Dark Iron is helping them arm. Vizzklick in Gadgetzan has hated Kovic for years, and he'll be glad to hear he's dead." },
        { id = "mw_done", when = { questDone = TODO_QUEST("The Undermarket") },
          text = "They undercut honest merchants, they bought from my poachers, and they armed the Dark Iron. You struck them a decisive blow, and their leaders will think twice before sending more cronies to this gorge." },
      },
      choices = {
        { text = "An honest trade deserves protecting.", next = "BACK", reply = "I'm glad someone outside the trade understands it. Vizzklick will drink to you.", fx = { align = { order = 1 } } },
        { text = "Honest? You're just clearing out rivals.", next = "BACK", reply = "Rivals who sell to the Dark Iron, yes, and I'll not apologise for it. Think what you like.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    raze = {
      lines = {
        { id = "ra_default", text = "An infernal, bound to me some years ago, and the best guard I've ever had, since he doesn't sleep, drink or ask for wages. He's helped more than one of my errand-runners when the poachers turned out to be more than they could manage." },
      },
      choices = {
        { text = "A demon seems a dangerous thing to keep.", next = "raze_danger" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    raze_danger = {
      lines = {
        { id = "rd_default", text = "Everything worth keeping is dangerous, including shadow silk, which will cut your fingers to ribbons if you hurry. Raze knows who holds his leash, and I never forget it, which is the whole of the trick." },
      },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },

    camp = {
      lines = {
        { id = "ca_default", text = "Feel the rock under your boots. The best spiders nest in the hottest stone, and the hottest is here, near the mountain's door. The Dark Iron leave me alone, mostly, since Raze is bigger than they are and they've learned to count." },
      },
      choices = {
        { text = "Don't you fear what's inside the mountain?", next = "camp_fear" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    camp_fear = {
      lines = {
        { id = "cf_default", text = "Fear is wasted effort when you can't change a thing. The Dark Iron called something out of the fire in there long ago, and if it ever cared about my tent, Raze and I would be ash before we noticed." },
      },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },

    xtailor = {
      big = true,
      lines = {
        { id = "xt_default", text = "Slowly, with a cold needle and a colder temper, and you must spin it while it's still a little warm from the rock, or it frays. I'll not tell you more than that for free, since a tailor's secrets are her living." },
      },
      choices = {
        { text = "Then I'll earn them, a stitch at a time.", next = "BACK", reply = "That's the only way it's ever learned, and I'll respect you for trying. Come back when your fingers bleed.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "Craft should be shared, not hoarded.", next = "BACK", reply = "Shared with whom, the poachers? My craft keeps me alive, and I'll keep it close.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xl_default", text = "The same way you bound yours, only with more patience and a much bigger circle. Infernals respect strength and nothing else, so the binding is the easy part, and convincing him he's still bound every morning is the work." },
      },
      choices = {
        { text = "Power is for using. I'd bind one too.", next = "BACK", reply = "Then mind the circle, and your patience, because he'll test both every morning. If it goes wrong, I won't be the one sweeping up your ashes.", fx = { align = { light = -1 } } },
        { text = "Some powers are best left uncalled.", next = "BACK", reply = "Some are, and I'll not argue with you. But someone has to keep the gorge's beasts in line, and mine is very good at it.", fx = { align = { light = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    regard = {
      { id = "dp_rg", text = "You're precise, and you're patient, and those are the only virtues I care about." },
    },
    grievance = {
      { id = "dp_gv", text = "You've been careless with my spiders, and they don't forgive carelessness." },
    },
    background = { { id = "tp_ba", text = "A tailor first and a warlock second, though the second has been very useful to the first." } },
    advice = { { id = "tp_ad", text = "Never buy silk from someone who can't tell you which nest it came from." } },
    burning_legion = { { id = "tp_burning_legion", text = "The Legion's servants are useful, and Raze is the most useful of all. I don't worship them, I employ them." } },
    blackrock_depths = { { id = "tp_blackrock_depths", text = "The Dark Irons under the mountain spin no silk worth having, but their spiders are excellent. I've sent people to fetch me some." } },
    dalaran = { { id = "tp_dalaran", text = "Dalaran's mages would have called me a heretic, and they'd have been right. Their city's in ruins now, and I'm still sewing." } },
    _none = { { id = "tp_none", text = "I know thread and spiders and the people who steal both, and that's the end of my expertise." } },
  },
}
