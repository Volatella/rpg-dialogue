-- The wandering Darkmoon Faire at Goldshire and Thunder Bluff.
local P = RPGDialogueAPI:Pack("rpgd.world")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Chronos: a Forsaken with the Darkmoon Faire who takes leather goods and armour kits at both Faire sites.
P:NPC {
  key = "elw_chronos", id = 14833, name = "Chronos", title = "He Who Never Forgets!", gender = "male",
  role = "questgiver", tier = "quest",
  communities = {}, temper = { "dry", "showman" }, values = { "practical", "memory" },
  notices = { "craft", "race" },
  impression = {
    first = "A Forsaken in a carnival coat, ledger open, who seems to recall every face that passes.",
    third = "{name} met Chronos, the Forsaken of the Darkmoon Faire who never forgets.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Step right up, and welcome back to the Faire. I never forget a face, friend, though yours is one I'm actually glad to remember." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ah, a returning patron. I never forget a face, as you know, and I've a particularly clear memory of yours, I'm afraid." },
    { id = "g_default", text = "Step closer, friend, and don't flinch, because the Faire makes room for every sort of face, even one like mine." },
    { id = "g_back", when = { metBefore = true }, text = "A familiar face, as promised. I told you I never forget, and I meant it, though I'll admit it's less a gift than a habit of the grave." },
  },
  notice = {
    { id = "n_lw", cat = "craft", when = { profession = "Leatherworking" },
      text = "Leather on your fingers and a knife at your belt, so you're exactly the sort of guest I hoped the Faire would bring me." },
    { id = "n_undead", cat = "race", when = { race = "Scourge", zone = "Elwynn Forest" },
      text = "One of the Dark Lady's, this far into human country? We are a pair of curiosities, you and I, and the crowd will stare twice." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Chronos, He Who Never Forgets, at your service. I keep the Faire's accounts of leather and hide, which means I remember every boot and jerkin owed to Silas Darkmoon, and every worker who sold his own in a game of chance." },
        { id = "h_elwynn", when = { zone = "Elwynn Forest" }, text = "Chronos, at your service. Every time we visit Goldshire I find another pair of worn boots on my doorstep. Have you any leather for the Faire?" },
        { id = "h_mulgore", when = { zone = "Mulgore" }, text = "The grass of Mulgore is kind to tired feet. The stones on the way here were less obliging, so I'm taking in leather for the Faire again." },
      },
      narr = "He taps a long grey finger on a ledger crowded with tiny, careful script.",
      again = {
        { id = "h_again", text = "Something more? I have all the time in the world, which is rather the point of being dead." },
        { id = "h_again2", text = "I'll remember the question long after you've forgotten it." },
      },
      choices = {
        { text = "What work do you have for me?", next = "work" },
        { text = "A Forsaken with a travelling carnival?", next = "dead" },
        { text = "Do you truly never forget?", next = "forget" },
        { text = "I work leather myself. Can I help?", next = "lw", when = { profession = "Leatherworking" } },
        { text = "What do you remember of Lordaeron's fall?", next = "yfall" },
        { text = "Do you ever wish you could forget?", next = "ywish" },
        { text = "What's the oldest entry in your ledger?", next = "e3_ledger" },
        { text = "Where does the Faire travel, between seasons?", next = "q7_route" },
        { text = "What will you remember of me?", next = "q7_mem" },
        { text = "Enjoy the Faire, Chronos.", next = "END" },
      },
    },
    work = {
      lines = { { id = "w_default", text = "The carnies wear through their boots and jerkins faster than you'd credit, and the Faire's tents need patching besides. Bring me leather goods and armour kits, and I'll mark you down for Darkmoon prize tickets in a hand that never fades.", fx = { learn = { "darkmoon_faire" } } } },
      choices = {
        { text = "Do the carnies really go through that much?", next = "carnies" },
        { text = "I'll bring what I can.", next = "BACK" },
      },
    },
    carnies = {
      lines = { { id = "c_default", text = "Stilts, crocolisks and angry customers, friend, and leather is the first thing to give. Last season the Crocolisk Boy wore out four jerkins in a week, and the Bearded Murloc chewed a fifth." } },
      choices = {
        { text = "Hard work deserves good gear, paid fairly.", next = "BACK", reply = "An honest tradesman talking. Silas would like you; he pays fairly too, after his fashion.", fx = { align = { honor = 1 } } },
        { text = "Fools who wrestle crocolisks deserve what they get.", next = "BACK", reply = "Deserve it? Possibly. Fools also fill the tents, and full tents keep me in ledgers.", fx = { align = { honor = -1 } } },
      },
    },
    dead = {
      lines = { { id = "d_default", text = "The Faire asks no questions about where you came from, only whether you can work, and I could. Stormwind's guards don't love me, but they don't trouble anyone under Silas Darkmoon's flag, and so I travel safer here than I ever could alone." } },
      choices = {
        { text = "Do you remember your life before?", next = "before" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    before = {
      lines = { { id = "b_default", text = "Every hour of it, which is the trouble with my particular gift. I was a clerk in Lordaeron, counting grain for men who are all dead now, and I remember their names even though none of them would remember mine." } },
      narr = "He closes the ledger gently, as though it might wake something.",
      choices = {
        { text = "Some things are worth carrying forward.", next = "BACK", reply = "Kindly said, and I'll remember that you said it.", fx = { align = { order = 1 } } },
        { text = "Better to let the dead past go.", next = "BACK", reply = "Easy advice from someone with a heartbeat, but I'll consider it.", fx = { align = { order = -1 } } },
      },
    },
    forget = {
      lines = { { id = "f_default", text = "Never, not a face, not a debt, not a promise. Ask me the colour of the shirt the third customer wore on the Faire's first night in Goldshire, and I'll tell you it was mustard, and badly darned at the elbow." } },
      choices = { { text = "Remarkable. Something else.", next = "BACK" } },
    },
    lw = {
      lines = { { id = "lw_default", text = "Gladly! Carnival boots and jerkins are plain enough work, and armour kits plainer still, but the Faire is always short of hands who can make them." } },
      choices = { { text = "Then I'll get stitching.", next = "BACK", fx = { affinity = 1 } } },
    },
    yfall = {
      narr = "His jaw, more wire than bone, works silently for a moment.",
      lines = {
        { id = "yf_default", text = "Everything, which is precisely the trouble. The grain carts stopped coming, then the grain came tainted, then the people who ate it stopped being people. I counted the dead in my ledger until I was one of them, and then I simply kept counting." },
        { id = "yf_human", when = { race = "Human" }, text = "Everything. The tainted grain, the neighbours who ate it, the ledger I kept until I joined the column of the dead. Your kind ask me that more than anyone, as if I might tell them it wasn't so bad. It was worse." },
      },
      choices = { { text = "I'm sorry. Something else.", next = "BACK" } },
    },
    ywish = {
      lines = { { id = "yw_default", text = "Every night, if the dead may be said to have nights. Some of my kind drink the Apothecaries' draughts to dull it. I could, and the ledgers would suffer for it. Should I keep the memories, or be free of them?" } },
      choices = {
        { text = "Keep them. Someone must remember.", next = "BACK", reply = "I shall, and I'll curse you a little for it.", fx = { align = { light = 1 } } },
        { text = "Be free. You owe the dead nothing.", next = "BACK", reply = "A cold comfort, but comfort nonetheless. I'll think on it.", fx = { align = { light = -1 } } },
      },
    },
    e3_ledger = {
      lines = {
        { id = "e3_ledger_l0", text = "A pair of boots, resoled for a juggler in the Faire's first season with me, priced at four coppers and still unpaid. He fell from his stilts in Mulgore and broke his neck, and I keep the debt open because closing it would mean he'd been forgotten." },
      },
      choices = {
        { text = "That's almost sentimental, for a Forsaken.", next = "e3_ledger2" },
        { text = "Four coppers is a small debt.", next = "BACK" },
      },
    },
    e3_ledger2 = {
      lines = {
        { id = "e3_ledger2_l0", text = "Almost, yes, and I'll thank you not to spread it about the Faire. The dead are supposed to be past such things, and I prefer to be thought efficient rather than fond." },
      },
      choices = {
        { text = "Your secret is kept. Something else.", next = "BACK" },
        { text = "Efficient suits you better.", next = "BACK" },
      },
    },
    q7_route = {
      lines = {
        { id = "q7_route_l0", text = "From Goldshire to Mulgore and back again, a wagon's season apart, and the Faire asks no one's leave to cross from one to the other. How Silas manages it I have never been told, and it is the only gap in my books." },
      },
      choices = {
        { text = "Doesn't that gap trouble you?", next = "q7_route2" },
        { text = "Even Chronos has a blank page. Comforting.", next = "BACK", reply = "For you, perhaps. For me it is a draught under a door I cannot find." },
      },
    },
    q7_route2 = {
      lines = {
        { id = "q7_route2_l0", text = "Every night, in a small way, like a pebble in a boot. I have decided it is Silas's one kindness to me, to leave me a thing I cannot remember because I was never told it." },
      },
      choices = {
        { text = "An odd kindness, but a kindness.", next = "BACK" },
        { text = "Some gaps are best left. I've another question.", next = "BACK" },
      },
    },
    q7_mem = {
      lines = {
        { id = "q7_mem_l0", text = "Everything, of course, but I may choose what to write beside your name. So tell me, living one: what would you have me write?" },
      },
      choices = {
        { text = "That I paid my debts.", next = "q7_mem2", fx = { trait = { stern = 1 } }, reply = "A rare entry. I shall underline it." },
        { text = "That I was kind to a dead man.", next = "q7_mem2", fx = { trait = { kind = 1 } }, reply = "How very living of you. I shall write it, and pretend I was not touched." },
        { text = "Nothing. Leave my page blank.", next = "q7_mem2", fx = { trait = { discreet = 1 } }, reply = "A blank page in my ledger. You have no idea how rare that is." },
      },
    },
    q7_mem2 = {
      lines = {
        { id = "q7_mem2_l0", text = "It is written, and it will outlast us both, which is a small comfort to one of us. When the Faire comes back this way, I shall read it to you, and you may tell me whether you were honest." },
      },
      choices = {
        { text = "I'll look forward to it, oddly.", next = "BACK" },
        { text = "We'll see if it holds. Something else, Chronos.", next = "BACK" },
      },
    },
  },
  topics = {
    lordaeron = { { id = "yt_lord", text = "I counted grain in Lordaeron's granaries for twelve years. I remember every sack, and which ones killed us." } },
    silas = { { id = "yt_silas", text = "Silas Darkmoon hired a dead clerk without blinking. I've never quite worked out whether that was kindness or salesmanship." } },
    darkmoon_faire = { { id = "tp_dmf", text = "A travelling city of tents and tricks, and the only place in the world I've been welcomed since my death." } },
    _none = { { id = "tp_none", text = "Not a thing I've ever heard, and I'd know, believe me." } },
  },
}

-- Selina Dourman
P:NPC {
  key = "event_selina_dourman", id = TODO_NPC("Selina Dourman"), name = "Selina Dourman",
  title = "Darkmoon Faire Information", role = "herald", tier = "service",
  impression = {
    first = "She can point in three directions without dropping her smile.",
    third = "{name} spoke with Selina Dourman.",
  },
  greetings = {
    { id = "g_first", text = "If it's your first visit, start with something to eat." },
    { id = "g_back", when = { metBefore = true }, text = "Come in again, there's plenty left to see!" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "If it's your first visit, start with something to eat. The cannon can wait till it's settled." },
        { id = "h_return", when = { metBefore = true }, text = "I see you made it back from the tents. Shall I point you towards the next attraction?" },
      },
      again = { { id = "h_again", text = "Mind the ropes while we talk." }, { id = "h_more", text = "Keep an ear out for the drums." } },
      choices = {
        { text = "Who takes the tickets?", next = "detail" },
        { text = "Where can I hear my fortune?", next = "place" },
        { text = "Does Gelvas mind the wait?", next = "story" },
        { text = "I'll take a look around.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Gelvas Grimegate looks after the prizes. Count your tickets before you see him or you'll be there all afternoon deciding." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Find Sayge and give him an honest answer. He can usually tell when you're describing somebody you'd like to be." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "I'll take a look around.", next = "END" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "He likes to watch people change their minds. Sometimes he moves a prize into the light just to see them do it." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "Try asking around the other tents." } } },
}

-- Sayge
P:NPC {
  key = "event_sayge", id = TODO_NPC("Sayge"), name = "Sayge",
  role = "scholar", tier = "service",
  impression = {
    first = "Incense curls between the gnoll's claws.",
    third = "{name} spoke with Sayge.",
  },
  greetings = {
    { id = "g_first", text = "Sit where I can see your eyes." },
    { id = "g_back", when = { metBefore = true }, text = "I remember you. Come a little closer." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Sit where I can see your eyes. A fortune begins in the little pause before an answer." },
        { id = "h_return", when = { metBefore = true }, text = "I remember the face. Shall we see whether the answer has changed?" },
      },
      again = { { id = "h_again", text = "There's time yet." }, { id = "h_more", text = "What would you know?" } },
      choices = {
        { text = "Can I change what you see?", next = "detail" },
        { text = "What if I lie?", next = "place" },
        { text = "Which path did you take?", next = "story" },
        { text = "Read my fortune, Sayge.", next = "BUSINESS" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "A path through the grass tells me where others have gone. You may yet put your foot down elsewhere." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Then I learn what you wish me to believe. That tells me a great deal about you." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "I followed a little man with a great laugh and a wagon full of promises. You can see where it led." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "For once the cards have nothing to say." } } },
}

-- Silas Darkmoon
P:NPC {
  key = "event_silas_darkmoon", id = TODO_NPC("Silas Darkmoon"), name = "Silas Darkmoon",
  role = "citizen", tier = "service",
  impression = {
    first = "His hat keeps bobbing above the crowd.",
    third = "{name} spoke with Silas Darkmoon.",
  },
  greetings = {
    { id = "g_first", text = "Look at the fellow beside you." },
    { id = "g_back", when = { metBefore = true }, text = "Come in again, there's plenty left to see!" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Look at the fellow beside you. I wager you'd have passed him on the road, and here you are laughing at the same thing." },
        { id = "h_return", when = { metBefore = true }, text = "I was hoping you'd come by again. What did you make of my little company?" },
      },
      again = { { id = "h_again", text = "Mind the ropes while we talk." }, { id = "h_more", text = "Keep an ear out for the drums." } },
      choices = {
        { text = "How do you choose your performers?", next = "detail" },
        { text = "Do the crowds differ from town to town?", next = "place" },
        { text = "What do you perform, Silas?", next = "story" },
        { text = "I'll take a look around.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "I ask them to show me something twice. If the second time draws a bigger crowd, I find them room in a wagon." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "At Goldshire the children run ahead to meet us. On the plains of Mulgore we can see their parents running too." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
        { text = "I'll take a look around.", next = "END" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "Every few weeks I make a whole fair disappear. The trick is remembering which wagon holds the tent pegs." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "Try asking around the other tents." } } },
}

-- Burth
P:NPC {
  key = "event_burth", id = TODO_NPC("Burth"), name = "Burth",
  role = "guard", tier = "service",
  impression = {
    first = "He keeps one immense shoulder between Silas and the crowd.",
    third = "{name} spoke with Burth.",
  },
  greetings = {
    { id = "g_first", text = "Burth watches the boss." },
    { id = "g_back", when = { metBefore = true }, text = "Burth remembers you." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Burth watches the boss. You can watch the show from over there." },
        { id = "h_return", when = { metBefore = true }, text = "Burth remembers you. Boss is still busy and Burth is still watching." },
      },
      again = { { id = "h_again", text = "Burth is still watching." }, { id = "h_more", text = "You have another question for Burth?" } },
      choices = {
        { text = "Can I see better from your shoulders?", next = "detail" },
        { text = "How do you keep track of Silas?", next = "place" },
        { text = "I'll take a look around.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Burth gets paid to carry the boss out of trouble. You get in trouble on your own feet." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Burth listens for laughing. When everybody else stops, little boss laughs one more time." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
        { text = "I'll take a look around.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "Burth only looks after the boss." } } },
}

-- Gelvas Grimegate — 5 Tickets - Darkmoon Flower
P:NPC {
  key = "event_gelvas_grimegate", id = TODO_NPC("Gelvas Grimegate"), name = "Gelvas Grimegate",
  title = "Darkmoon Faire Ticket Redemption", role = "questgiver", tier = "quest",
  impression = {
    first = "His fingers never stop counting prize tickets.",
    third = "{name} spoke with Gelvas Grimegate.",
  },
  greetings = {
    { id = "g_first", text = "Flatten those tickets out for me, pal." },
    { id = "g_back", when = { metBefore = true }, text = "Back for a better price, friend?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Flatten those tickets out for me, pal. Last customer folded one into a frog and it took me ten minutes to count it." },
        { id = "h_return", when = { metBefore = true }, text = "Let's have another look at those tickets, friend. Dry hands this time, please." },
      },
      again = { { id = "h_again", text = "Go ahead, the first question's free." }, { id = "h_more", text = "I'm listening, pal." } },
      choices = {
        { text = "What can a few tickets buy?", next = "detail" },
        { text = "Who needs a hand?", next = "place" },
        { text = "Which prize would you take?", next = "story" },
        { text = "I've been here before. Any advice this time?", next = "closer", when = { metBefore = true } },
        { text = "Good luck with business.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Five gets you a Darkmoon Flower or a little prize. You want the big stuff, you keep doing favours for the crew." } },
      choices = {
        { text = "Can I save them for another visit?", next = "more" },
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Try Kerri for smithing or Yebb for things with fur. Tell 'em Gelvas sent you and leave out the bit about the frog." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "The one nearest the front. I spent all morning getting that pile to balance." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "Sure, just keep 'em dry. I'm in the prize business, not the business of piecing wet paper back together." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "Good luck with business.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "Decide what you want before you look at the next shelf. That's where I keep the expensive temptations." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
        { text = "Good luck with business.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "That information would cost me more than I could charge you." } } },
}

-- Yebb Neblegear — Small Furry Paws
P:NPC {
  key = "event_yebb_neblegear", id = TODO_NPC("Yebb Neblegear"), name = "Yebb Neblegear",
  role = "questgiver", tier = "quest",
  impression = {
    first = "A measuring tape is tangled in soft fur.",
    third = "{name} spoke with Yebb Neblegear.",
  },
  greetings = {
    { id = "g_first", text = "Mind where you set your pack." },
    { id = "g_back", when = { metBefore = true }, text = "Come in again, there's plenty left to see!" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Mind where you set your pack. I've only just finished sorting the paws from the tails." },
        { id = "h_return", when = { metBefore = true }, text = "Care to help me with the sorting? I've worked out a better system for the tails." },
      },
      again = { { id = "h_again", text = "Mind the ropes while we talk." }, { id = "h_more", text = "Keep an ear out for the drums." } },
      choices = {
        { text = "What are you collecting?", next = "detail" },
        { text = "What about those jars?", next = "place" },
        { text = "Do I get paid?", next = "story" },
        { text = "I hunt for a living. What should I save?", next = "closer", when = { class = "HUNTER" } },
        { text = "I'll take a look around.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Small furry paws, torn bear pelts and soft bushy tails all have their uses. Ask me which we're short of before you go hunting." } },
      choices = {
        { text = "Must the pelts be whole?", next = "more" },
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Bat eyes, every one of them. Turn the jar round and the whole front row appears to follow you." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "You'll earn tickets for the things we need. Gelvas has all the prizes and most of the good shelves." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "I can cut around a tear. You'd be surprised how little fur a pair of false eyebrows takes." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
        { text = "I'll take a look around.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "Keep the tail clear of the rest of your catch. There's no comb in the world that'll get dried blood out of that fluff." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
        { text = "I'll take a look around.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "Try asking around the other tents." } } },
}

-- Kerri Hicks — Coarse Weightstone
P:NPC {
  key = "event_kerri_hicks", id = TODO_NPC("Kerri Hicks"), name = "Kerri Hicks",
  title = "The Strongest Woman Alive!", role = "questgiver", tier = "quest",
  impression = {
    first = "She balances a hammer lightly on one palm.",
    third = "{name} spoke with Kerri Hicks.",
  },
  greetings = {
    { id = "g_first", text = "Give me a moment to finish this lift." },
    { id = "g_back", when = { metBefore = true }, text = "Come in again, there's plenty left to see!" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Give me a moment to finish this lift. If I stop at nine the children will insist I start again." },
        { id = "h_return", when = { metBefore = true }, text = "You've come back just in time to help me count. Start with the next lift." },
      },
      again = { { id = "h_again", text = "Mind the ropes while we talk." }, { id = "h_more", text = "Keep an ear out for the drums." } },
      choices = {
        { text = "What does the strongest woman alive need from a smith?", next = "detail" },
        { text = "Will you lift that with one arm?", next = "place" },
        { text = "How do I get tickets?", next = "story" },
        { text = "Any advice for a warrior's grip?", next = "closer", when = { class = "WARRIOR" } },
        { text = "I'll take a look around.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Weightstones and grinding stones wear out fast around here. I can use good iron bracers too." } },
      choices = {
        { text = "Do you ever break a bracer?", next = "more" },
        { text = "There was something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "With either arm, if you like. Most folk forget their left until the right one's in a sling." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "Bring the work I'm asking for and we'll settle up. Gelvas handles the prizes." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "I split one clean through once. It flew into the seats and got the biggest cheer of the night." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
        { text = "I'll take a look around.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "Relax your fingers between blows. You waste a lot of strength trying to strangle a hammer." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "I'll take a look around.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "Try asking around the other tents." } } },
}

-- Sylannia
P:NPC {
  key = "event_sylannia", id = TODO_NPC("Sylannia"), name = "Sylannia",
  title = "Darkmoon Faire Drink Vendor", role = "vendor", tier = "service",
  impression = {
    first = "Her cups are stacked higher than a dwarf.",
    third = "{name} spoke with Sylannia.",
  },
  greetings = {
    { id = "g_first", text = "Mind the top cup, friend." },
    { id = "g_back", when = { metBefore = true }, text = "Come in again, there's plenty left to see!" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Mind the top cup, friend. I've just enough left in that jug for one thirsty traveller." },
        { id = "h_return", when = { metBefore = true }, text = "Your timing is excellent. I've just washed the last of the cups." },
      },
      again = { { id = "h_again", text = "Mind the ropes while we talk." }, { id = "h_more", text = "Keep an ear out for the drums." } },
      choices = {
        { text = "What do you drink after a show?", next = "detail" },
        { text = "Do the performers pay?", next = "place" },
        { text = "May I see your wares?", next = "BUSINESS" },
        { text = "I'll take a look around.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Water, and plenty of it. Try calling out the price of ale over a cannon all afternoon." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "In coin when they have it, in songs when they don't. I've heard enough songs for one evening." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
        { text = "I'll take a look around.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "Try asking around the other tents." } } },
}

-- Lhara
P:NPC {
  key = "event_lhara", id = TODO_NPC("Lhara"), name = "Lhara",
  title = "Darkmoon Faire Exotic Goods", role = "vendor", tier = "service",
  impression = {
    first = "She knows which parcel caught your eye.",
    third = "{name} spoke with Lhara.",
  },
  greetings = {
    { id = "g_first", text = "Pick it up if you like." },
    { id = "g_back", when = { metBefore = true }, text = "Come in again, there's plenty left to see!" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Pick it up if you like. Half the pleasure of rare goods is finding out what they weigh." },
        { id = "h_return", when = { metBefore = true }, text = "Take another look round. Which piece caught your eye this time?" },
      },
      again = { { id = "h_again", text = "Mind the ropes while we talk." }, { id = "h_more", text = "Keep an ear out for the drums." } },
      choices = {
        { text = "Where do you find these things?", next = "detail" },
        { text = "What won't you buy?", next = "place" },
        { text = "Let me see your stock.", next = "BUSINESS" },
        { text = "I'll take a look around.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "I trade along the road. A thing every hunter owns on one side of the sea can draw a crowd on the other." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Anything that needs feeding between here and the next camp. Silas has quite enough mouths to feed." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
        { text = "I'll take a look around.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "Try asking around the other tents." } } },
}

-- Professor Thaddeus Paleo — Darkmoon Beast Deck
P:NPC {
  key = "event_professor_thaddeus_paleo", id = TODO_NPC("Professor Thaddeus Paleo"), name = "Professor Thaddeus Paleo",
  title = "Darkmoon Faire Cards & Exotic Goods", role = "vendor", tier = "quest",
  impression = {
    first = "He handles each card by its edges.",
    third = "{name} spoke with Professor Thaddeus Paleo.",
  },
  greetings = {
    { id = "g_first", text = "Please keep your drink well away from the cards." },
    { id = "g_back", when = { metBefore = true }, text = "Come in again, there's plenty left to see!" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Please keep your drink well away from the cards. A complete Darkmoon deck deserves a dry table." },
        { id = "h_return", when = { metBefore = true }, text = "I've a space on the table for you again. Mind the edges of the cards." },
      },
      again = { { id = "h_again", text = "Mind the ropes while we talk." }, { id = "h_more", text = "Keep an ear out for the drums." } },
      choices = {
        { text = "What makes a complete deck?", next = "detail" },
        { text = "Which sets do you study?", next = "place" },
        { text = "Do you sell anything besides cards?", next = "story" },
        { text = "Can a mage sense the enchantment?", next = "closer", when = { class = "MAGE" } },
        { text = "I came to buy. What have you got?", next = "BUSINESS" },
        { text = "I'll take a look around.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Lay out the ace through the eight of the same set. Beasts go with Beasts, even if a Portal would make a prettier finish." } },
      choices = {
        { text = "Can I substitute a second ace?", next = "more" },
        { text = "There was something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Beasts, Elementals, Portals and Warlords. I have spent most of my working life trying to keep them in that order." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "Naturally. An expedition brings back all manner of curiosities, and the next expedition must be paid for." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "Only if you want me to spend the evening looking for the missing number. I have enough puzzles already." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
        { text = "I'll take a look around.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "Hold the last card just above the others. There is a moment when the hair on your wrist rises before the cards touch." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "I'll take a look around.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "Try asking around the other tents." } } },
}

-- Darkmoon Faire Carnie
P:NPC {
  key = "event_darkmoon_faire_carnie", id = TODO_NPC("Darkmoon Faire Carnie"), name = "Darkmoon Faire Carnie",
  role = "worker", tier = "service",
  impression = {
    first = "The carnie ties a knot without looking down.",
    third = "{name} spoke with Darkmoon Faire Carnie.",
  },
  greetings = {
    { id = "g_first", text = "Give that rope a little slack, would you?" },
    { id = "g_back", when = { metBefore = true }, text = "Come in again, there's plenty left to see!" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Give that rope a little slack, would you? The whole tent shifts when the wind gets under it." },
        { id = "h_return", when = { metBefore = true }, text = "You know your way round the ropes by now. Give that peg a tap as you come in." },
      },
      again = { { id = "h_again", text = "Mind the ropes while we talk." }, { id = "h_more", text = "Keep an ear out for the drums." } },
      choices = {
        { text = "How quickly can you pack all this?", next = "detail" },
        { text = "What's the hardest thing to move?", next = "place" },
        { text = "I'll take a look around.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "By dawn if the ground's dry. If it's wet, the last fellow pulling stakes misses breakfast." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Burth, once he's decided which side of a wagon he wants to stand on." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
        { text = "I'll take a look around.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "Try asking around the other tents." } } },
}

-- Flik
P:NPC {
  key = "event_flik", id = TODO_NPC("Flik"), name = "Flik",
  role = "vendor", tier = "service",
  impression = {
    first = "A little orc races after a much smaller frog.",
    third = "{name} spoke with Flik.",
  },
  greetings = {
    { id = "g_first", text = "Wait till I catch up with him!" },
    { id = "g_back", when = { metBefore = true }, text = "You came back! Did you see anything good on the way?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Wait till I catch up with him! He always runs when somebody wants to buy a frog." },
        { id = "h_return", when = { metBefore = true }, text = "Did you see which way he went this time? I only looked away for a moment." },
      },
      again = { { id = "h_again", text = "I can keep talking if you can." }, { id = "h_more", text = "What else do you want to know?" } },
      choices = {
        { text = "Is that one for sale?", next = "detail" },
        { text = "How can you tell them apart?", next = "place" },
        { text = "Show me your frogs.", next = "BUSINESS" },
        { text = "I'll see you later.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "He's my best racer. I've got others who'll sit still on your hand long enough to learn your name." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Watch the way they jump. That one goes left every third hop, unless there's a fly." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "I'll see you later.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I've never heard of that. Is it far from here?" } } },
}

-- Flik's Frog
P:NPC {
  key = "event_fliks_frog", id = TODO_NPC("Flik's Frog"), name = "Flik's Frog",
  role = "beast", tier = "service",
  nonverbal = true,
  impression = {
    first = "A very small throat swells with a very loud croak.",
    third = "{name} paused beside Flik's Frog.",
  },
  greetings = {
    { id = "g_first", text = "*The frog lands neatly between your feet.*" },
    { id = "g_back", when = { metBefore = true }, text = "*The little creature stirs at your approach.*" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "*The frog lands neatly between your feet. Somewhere behind you Flik calls out in triumph.*" },
        { id = "h_return", when = { metBefore = true }, text = "*The little frog springs over your approaching boot without missing a beat.*" },
      },
      again = { { id = "h_again", text = "*The movement subsides.*" }, { id = "h_more", text = "*All is quiet for a moment.*" } },
      choices = {
        { text = "I cup my hands in front of it.", next = "detail" },
        { text = "I look for the next landing spot.", next = "place" },
        { text = "I move away carefully.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "*It settles for a heartbeat, then sails over both thumbs and out of reach.*" } },
      choices = {
        { text = "I take a closer look.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "*A fly circles the nearest tent peg. The frog's eyes are already there.*" } },
      choices = {
        { text = "I turn my attention elsewhere.", next = "BACK" },
        { text = "I move away carefully.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "*There is no answering sound.*" } } },
}

-- Morja — Spawn of Jubjub
P:NPC {
  key = "event_morja", id = TODO_NPC("Morja"), name = "Morja",
  role = "questgiver", tier = "quest",
  impression = {
    first = "She searches under every passing pair of boots.",
    third = "{name} spoke with Morja.",
  },
  greetings = {
    { id = "g_first", text = "Have you seen Jubjub?" },
    { id = "g_back", when = { metBefore = true }, text = "Come in again, there's plenty left to see!" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Have you seen Jubjub? She's green, she's quick and she's far too fond of a certain kind of ale." },
        { id = "h_return", when = { metBefore = true }, text = "Is that you I can hear coming, or has Jubjub learnt to wear boots?" },
      },
      again = { { id = "h_again", text = "Mind the ropes while we talk." }, { id = "h_more", text = "Keep an ear out for the drums." } },
      choices = {
        { text = "What sort of ale?", next = "detail" },
        { text = "How will I know she's yours?", next = "place" },
        { text = "Has she wandered off before?", next = "story" },
        { text = "Should I bring another mug?", next = "closer", when = { questActive = TODO_QUEST("Spawn of Jubjub") } },
        { text = "I'll take a look around.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Dark Iron, in a mug. She can smell it from the far side of a crowded tent." } },
      choices = {
        { text = "Where could I find a mug?", next = "more" },
        { text = "I had another question.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Set the mug down and stand back. If a frog goes straight for it without a glance at the flies, that's my girl." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "Once she rode halfway to the next camp in a cook's pot. He was as surprised as she was." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "I've heard they pour it at the Grim Guzzler, down in Blackrock Depths. I wish she'd taken a liking to milk." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
        { text = "I'll take a look around.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "That would be wise. By the time she gets back there won't be much in the first one." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
        { text = "I'll take a look around.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "Try asking around the other tents." } } },
}

-- Maxima Blastenheimer
P:NPC {
  key = "event_maxima_blastenheimer", id = TODO_NPC("Maxima Blastenheimer"), name = "Maxima Blastenheimer",
  title = "Darkmoon Faire Cannoneer", role = "citizen", tier = "service",
  impression = {
    first = "She squints along a barrel wider than her shoulders.",
    third = "{name} spoke with Maxima Blastenheimer.",
  },
  greetings = {
    { id = "g_first", text = "Step up to the Blastenheimer cannon!" },
    { id = "g_back", when = { metBefore = true }, text = "Come in again, there's plenty left to see!" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Step up to the Blastenheimer cannon! Kindly empty your pockets first, as loose change has quite a head start on the way down." },
        { id = "h_return", when = { metBefore = true }, text = "Welcome back to the cannon! Do you still have everything you arrived with?" },
      },
      again = { { id = "h_again", text = "Mind the ropes while we talk." }, { id = "h_more", text = "Keep an ear out for the drums." } },
      choices = {
        { text = "Where am I meant to land?", next = "detail" },
        { text = "Have you tried it yourself?", next = "place" },
        { text = "What happens to the change?", next = "story" },
        { text = "Tell me about the cannon.", next = "BUSINESS" },
        { text = "I'll take a look around.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Aim for the water and keep the target in sight. Waving to the crowd can wait till you're afloat." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Of course! The difficulty was finding someone to light the fuse who could follow directions while laughing." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
        { text = "I'll take a look around.", next = "END" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "We used to give it back, but have you ever tried matching a copper to its owner from a hundred paces?" } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "Try asking around the other tents." } } },
}

-- Khaz Modan Ram
P:NPC {
  key = "event_khaz_modan_ram", id = TODO_NPC("Khaz Modan Ram"), name = "Khaz Modan Ram",
  role = "beast", tier = "service",
  nonverbal = true,
  impression = {
    first = "A painted bell hangs from a woolly neck.",
    third = "{name} paused beside Khaz Modan Ram.",
  },
  greetings = {
    { id = "g_first", text = "*The ram lowers a magnificent pair of horns.*" },
    { id = "g_back", when = { metBefore = true }, text = "*A familiar scent draws a second look.*" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "*The ram lowers a magnificent pair of horns. A very small bell gives the gesture an unexpectedly cheerful sound.*" },
        { id = "h_return", when = { metBefore = true }, text = "*The ram lifts its horns at the sound of your approach. The bell rings once.*" },
      },
      again = { { id = "h_again", text = "*An ear twitches.*" }, { id = "h_more", text = "*The animal waits.*" } },
      choices = {
        { text = "I hold still and wait.", next = "detail" },
        { text = "I look for the source of the bell.", next = "place" },
        { text = "I give the animal some room.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "*After a long considering look the ram presents the side of its head for a scratch.*" } },
      choices = {
        { text = "I look again.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "*A neat little painting of the mountains of Khaz Modan covers the brass. Two chips mark the spot where the horns strike it.*" } },
      choices = {
        { text = "I step back a little.", next = "BACK" },
        { text = "I give the animal some room.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "*Only the steady sound of breathing answers you.*" } } },
}

-- Felinni
P:NPC {
  key = "event_felinni", id = TODO_NPC("Felinni"), name = "Felinni",
  role = "beast", tier = "service",
  nonverbal = true,
  impression = {
    first = "A dark tail hangs over the edge of the straw.",
    third = "{name} paused beside Felinni.",
  },
  greetings = {
    { id = "g_first", text = "*Felinni stretches out one paw and draws it back beneath a sleek black chin.*" },
    { id = "g_back", when = { metBefore = true }, text = "*A familiar scent draws a second look.*" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "*Felinni stretches out one paw and draws it back beneath a sleek black chin. The tip of the panther's tail keeps time with the Faire music.*" },
        { id = "h_return", when = { metBefore = true }, text = "*Felinni's tail marks the beat of a different tune.*" },
      },
      again = { { id = "h_again", text = "*An ear twitches.*" }, { id = "h_more", text = "*The animal waits.*" } },
      choices = {
        { text = "I crouch at a respectful distance.", next = "detail" },
        { text = "I watch the tail.", next = "place" },
        { text = "I give the animal some room.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "*A golden eye opens to inspect the new arrival. The inspection is brief and apparently satisfactory.*" } },
      choices = {
        { text = "I step back a little.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "*The music stops abruptly. The tail gives one last flick as though the musicians had missed a beat.*" } },
      choices = {
        { text = "I take a closer look.", next = "BACK" },
        { text = "I give the animal some room.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "*Only the steady sound of breathing answers you.*" } } },
}

-- Jubjub
P:NPC {
  key = "event_jubjub", id = TODO_NPC("Jubjub"), name = "Jubjub",
  role = "beast", tier = "service",
  nonverbal = true,
  impression = {
    first = "The frog's gaze is fixed on a nearby mug.",
    third = "{name} paused beside Jubjub.",
  },
  greetings = {
    { id = "g_first", text = "*Jubjub sits very straight on her hind legs.*" },
    { id = "g_back", when = { metBefore = true }, text = "*The little creature stirs at your approach.*" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "*Jubjub sits very straight on her hind legs. The scent of Dark Iron Ale has her undivided attention.*" },
        { id = "h_return", when = { metBefore = true }, text = "*Jubjub has found a drop of ale on the grass and is watching it intently.*" },
      },
      again = { { id = "h_again", text = "*The movement subsides.*" }, { id = "h_more", text = "*All is quiet for a moment.*" } },
      choices = {
        { text = "I look towards Morja.", next = "detail" },
        { text = "I bend to inspect the mug.", next = "place" },
        { text = "I move away carefully.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "*The frog hops a little closer to her keeper, using a route that takes her directly past the mug.*" } },
      choices = {
        { text = "I turn my attention elsewhere.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "*Two wet front feet grip the rim. A green nose appears beside yours and sneezes a bubble of foam.*" } },
      choices = {
        { text = "I look again.", next = "BACK" },
        { text = "I move away carefully.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "*There is no answering sound.*" } } },
}

-- Hornsley
P:NPC {
  key = "event_hornsley", id = TODO_NPC("Hornsley"), name = "Hornsley",
  role = "beast", tier = "service",
  nonverbal = true,
  impression = {
    first = "A blue spark skips between two horns.",
    third = "{name} paused beside Hornsley.",
  },
  greetings = {
    { id = "g_first", text = "*Hornsley shifts an enormous foot in the straw.*" },
    { id = "g_back", when = { metBefore = true }, text = "*A familiar scent draws a second look.*" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "*Hornsley shifts an enormous foot in the straw. The hair on your arms rises a moment before the thunder lizard snorts.*" },
        { id = "h_return", when = { metBefore = true }, text = "*Hornsley stamps again, setting the straw astir in a widening circle.*" },
      },
      again = { { id = "h_again", text = "*An ear twitches.*" }, { id = "h_more", text = "*The animal waits.*" } },
      choices = {
        { text = "I stand well clear of the horns.", next = "detail" },
        { text = "I watch the straw.", next = "place" },
        { text = "I give the animal some room.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "*A small crackle passes from tip to tip, met with delighted squeals from the other side of the pen.*" } },
      choices = {
        { text = "I look again.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "*Loose stalks stand upright along the great creature's flank. A shake brings them down in a little yellow shower.*" } },
      choices = {
        { text = "I step back a little.", next = "BACK" },
        { text = "I give the animal some room.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "*Only the steady sound of breathing answers you.*" } } },
}

-- Pygmy Cockatrice
P:NPC {
  key = "event_pygmy_cockatrice", id = TODO_NPC("Pygmy Cockatrice"), name = "Pygmy Cockatrice",
  role = "beast", tier = "service",
  nonverbal = true,
  impression = {
    first = "A tiny bird displays a very grand crest.",
    third = "{name} paused beside Pygmy Cockatrice.",
  },
  greetings = {
    { id = "g_first", text = "*The cockatrice marches up and down as though inspecting a parade.*" },
    { id = "g_back", when = { metBefore = true }, text = "*The little creature stirs at your approach.*" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "*The cockatrice marches up and down as though inspecting a parade. Every turn involves an elaborate shuffle of feathers.*" },
        { id = "h_return", when = { metBefore = true }, text = "*The little bird inspects your boots and resumes its parade.*" },
      },
      again = { { id = "h_again", text = "*The movement subsides.*" }, { id = "h_more", text = "*All is quiet for a moment.*" } },
      choices = {
        { text = "I copy the strut.", next = "detail" },
        { text = "I look down at the grass.", next = "place" },
        { text = "I move away carefully.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "*The bird draws itself up until it nearly topples backwards, then pretends to have spotted something in the grass.*" } },
      choices = {
        { text = "I step back a little.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "*A single seed lies among the stems. The cockatrice snatches it up before you can show any further interest.*" } },
      choices = {
        { text = "I take a closer look.", next = "BACK" },
        { text = "I move away carefully.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "*There is no answering sound.*" } } },
}

-- Jubling
P:NPC {
  key = "event_jubling", id = TODO_NPC("Jubling"), name = "Jubling",
  role = "beast", tier = "service",
  nonverbal = true,
  impression = {
    first = "A bead of moisture glistens on a tiny chin.",
    third = "{name} paused beside Jubling.",
  },
  greetings = {
    { id = "g_first", text = "*The little frog hops out to inspect a patch of sunlight and lands with all four feet together.*" },
    { id = "g_back", when = { metBefore = true }, text = "*The little creature stirs at your approach.*" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "*The little frog hops out to inspect a patch of sunlight and lands with all four feet together.*" },
        { id = "h_return", when = { metBefore = true }, text = "*A small green head peers over the toe of your boot.*" },
      },
      again = { { id = "h_again", text = "*The movement subsides.*" }, { id = "h_more", text = "*All is quiet for a moment.*" } },
      choices = {
        { text = "I tap a finger on the ground.", next = "detail" },
        { text = "I watch for a fly.", next = "place" },
        { text = "I move away carefully.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "*Jubling hops over it with something to spare. A second leap ends on the toe of your boot.*" } },
      choices = {
        { text = "I take a closer look.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "*A pink tongue flashes out before the insect has quite settled. The little frog swallows and looks pleased.*" } },
      choices = {
        { text = "I turn my attention elsewhere.", next = "BACK" },
        { text = "I move away carefully.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "*There is no answering sound.*" } } },
}
