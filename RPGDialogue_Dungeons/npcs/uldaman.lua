-- Uldaman: the titan vault beneath the Badlands. Ironaya, the stone keeper who speaks before she
-- wakes to fight, and Archaedas, the ancient stone watcher of the Titans' disc chamber.
-- Voices: bibles/dg_ironaya.md, bibles/dg_archaedas.md
local P = RPGDialogueAPI:Pack("rpgd.dungeons")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Annora: a master enchanter hiding in a scorpid-infested chamber of Uldaman.
---------------------------------------------------------------------------
P:NPC {
  key = "dg_annora", id = 11073, name = "Annora", title = "Master Enchanter", role = "trainer", tier = "service",
  temper = { "reclusive", "sharp" }, values = { "craft", "solitude" },
  notices = { "craft" },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You found your way through the scorpids again. I'll admit I've started looking forward to your visits, which surprises me more than you." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back down my cave, are you? The scorpids have better manners than you, and I'd rather be talking to them." },
    { id = "g_default", text = "So you got past my scorpids. That's more than most manage, and I suppose it earns you a moment of my time." },
  },
  notice = {
    { id = "n_ench", cat = "craft", when = { profession = { "Enchanting" } },
      text = "An enchanter. I thought as much, since nobody else would bother coming this far to find me." },
  },
  start = "hello",
  nodes = {
    x6_hardest = {
      lines = {
        { id = "x6_hardest_l0", text = "A runed bracer for a Theramore captain who wanted it to stop arrows, which no enchantment can do, so I made it turn them, ever so slightly, which is far more difficult. It took me nine days, three arcane crystals and most of my patience." },
      },
      choices = {
        { text = "Did it work?", next = "x6_hardest2" },
        { text = "Turning instead of stopping. That's clever.", next = "x6_hardest2" },
      },
    },
    x6_hardest2 = {
      lines = {
        { id = "x6_hardest2_l0", text = "He wrote to say an arrow meant for his throat took his ear instead, and that he was grateful, if lopsided. I consider that a success, and so does he, though his wife apparently does not." },
      },
      choices = {
        { text = "An ear for a throat. Fair trade.", next = "BACK" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    x6_guardian = {
      lines = {
        { id = "x6_guardian_l0", text = "I've felt him, which is enough. There's a stone keeper in the deepest chamber that the League calls Archaedas, and when I lay my hand on the walls near his hall I can feel something vast and patient waiting to be woken, so I take my hand away again." },
      },
      choices = {
        { text = "Have the League tried to wake him?", next = "x6_guardian2" },
        { text = "Wise to leave him sleeping.", next = "BACK", reply = "Wise, yes, and nobody has ever accused the League of wisdom. They've tried everything short of knocking." },
      },
    },
    x6_guardian2 = {
      lines = {
        { id = "x6_guardian2_l0", text = "They've tried everything short of knocking, and I suspect they'll knock eventually. When they do, I'd very much like to be in the Badlands buying reagents, a long way from here." },
      },
      choices = {
        { text = "I'll warn you if I'm going to knock.", next = "BACK", reply = "Please do. I'll pack my tea first." },
        { text = "I had something else on my mind, Annora.", next = "BACK" },
      },
    },
    w8_eat = {
      lines = { { id = "w8_eat_a", text = "Whatever I carry in from Kargath or the dwarven camp at the dig, and dried fruit, and a great deal of tea. The League's cooks leave a pot out by the entrance some nights, and I pretend it's for the troggs and take it anyway." } },
      choices = {
        { text = "Do the League know you take it?", next = "w8_eat2" },
        { text = "You could just ask them for a meal.", next = "BACK", reply = "If I asked, they'd want conversation with it, and I've come a long way to avoid conversation." },
        { text = "I had something else on my mind, Annora.", next = "BACK" },
      },
    },
    w8_eat2 = {
      lines = { { id = "w8_eat2_a", text = "Of course they do, and they pretend not to, and that's the most civilised arrangement I've had with anyone in years. If I asked, they'd want conversation with it, and I've come a long way to avoid conversation." } },
      choices = {
        { text = "And yet here we are, talking.", next = "BACK", reply = "Yes, well, you got past the scorpids, so I'll allow it. Don't make a habit of it." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    hello = {
      lines = { { id = "h_default", key = true, text = "I'm Annora, and I teach the higher arts of enchanting to those who are clever and brave enough to find me. These ruins are quiet, the scorpids keep the curious away, and the titans' stone hums with old magic." } },
      again = {
        { id = "h_again", text = "Make it quick; I was in the middle of something." },
        { id = "xh_again2", text = "You're still here, which means you either want training or you've lost your way back to the gate." },
        { id = "xh_again3", when = { profession = { "Enchanting" } }, text = "Well, enchanter? Ask your question before the dust settles on it." },
      },
      choices = {
        { text = "I'd rather learn the art properly than buy shortcuts from charlatans.", next = "BACK", reply = "Good. The cheap enchanters in the cities cut corners, and their runes fade before the season's out.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "If a cheap rune sells, don't bother with the hard ones.", next = "BACK", reply = "You will never sell to me, because I can tell a cheap rune from across the room, and so can anyone worth enchanting for.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Uldaman seems a strange place to set up shop.", next = "hide" },
        { text = "The titans' stone hums?", next = "stone" },
        { text = "Teach me.", next = "BUSINESS", when = { profession = { "Enchanting" } } },
        { text = "How did you get past the scorpids yourself?", next = "xscorp" },
        { text = "The Explorers' League must bother you.", next = "xleague" },
        { text = "What do you make of the troggs down here?", next = "xtrogg" },
        { text = "I'm a mage. Could I learn enchanting from you?", next = "xmage", when = { class = "MAGE" } },
        { text = "These are my people's halls. You're a guest.", next = "xdwarf", when = { race = "Dwarf" } },
        { text = "What do you eat, down here in the ruins?", next = "w8_eat" },
        { text = "What's the hardest enchantment you've ever done?", next = "x6_hardest" },
        { text = "Have you seen the guardian in the deep chamber?", next = "x6_guardian" },
        { text = "I'll leave you be.", next = "END" },
      },
    },
    hide = {
      lines = { { id = "h2_default", text = "Free boots, that's what a city wants from me: everyone asking me to enchant theirs for nothing. Here the only interruptions are troggs and dwarves of the Explorers' League, and the scorpids handle both nicely." } },
      choices = {
        { text = "Knowledge should be shared, not hidden.", next = "BACK", reply = "I share it, with those who come looking. That's a test, not a wall.", fx = { align = { order = 1 } } },
        { text = "I'd hide too, if I were you.", next = "BACK", reply = "Hmph. You understand me better than most.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    stone = {
      lines = { { id = "s_default", text = "The titans built this place to hold something, and their magic still runs through every carved wall. An enchanter can feel it in her fingers, like the air before a storm." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    xscorp = {
      narr = "She flicks a fingernail against a scorpid husk on the shelf, and it rings like tin.",
      lines = { { id = "xsc_default", text = "I didn't get past them, I invited them in. A scorpid will leave you alone if you smell of arcane dust and nothing tastier, and I've smelt of nothing else for twenty years." } },
      choices = {
        { text = "Do you ever leave this place?", next = "xleave" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xleave = {
      lines = { { id = "xle_default", text = "When I need reagents the ruins can't give me, I walk out to the Badlands and back again. I don't linger, because every time I do someone recognises me and asks for a discount." } },
      choices = {
        { text = "A teacher ought to live among her students.", next = "BACK", reply = "My students are the ones who make the journey, and that's the only kind I want.", fx = { align = { order = 1 } } },
        { text = "Solitude suits real craft. You chose well.", next = "BACK", reply = "Finally, someone who doesn't lecture me about loneliness.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xleague = {
      lines = { { id = "xlg_default", text = "They tramp through with their lanterns and their pickaxes, arguing about discs and platinum and whatever the titans left behind. I leave them to it, so long as nobody chips my workbench for a sample." } },
      choices = {
        { text = "They say the titans made the dwarves here.", next = "xtitans" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xtitans = {
      lines = { { id = "xti_default", text = "That's their theory, and they're welcome to it. I only know that the stone here takes an enchantment better than any I've ever worked, and that whoever carved it understood magic better than any of us do now." } },
      choices = {
        { text = "Then the League is right to dig.", next = "BACK", reply = "Perhaps, though I'd rather they dug quietly.", fx = { align = { light = 1 } } },
        { text = "Some doors are better left sealed.", next = "BACK", reply = "Now there's a sensible thought, and you won't hear many of those in Uldaman.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xtrogg = {
      lines = { { id = "xtr_default", text = "Ugly, stubborn and drawn to the deep places like moths to a lamp. The League thinks they're something the titans got wrong, and after watching them for a few years, I'm inclined to agree." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    xmage = {
      lines = { { id = "xma_default", text = "Plenty of magi try, and most of them treat it like spellcraft with extra steps. Enchanting is patience, a steady rod and a great deal of dust, so if you can bear to be slow, you might be good at it." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    xdwarf = {
      lines = { { id = "xdw_default", text = "Your people's, or the titans'? The League can't agree on that, and I've heard them shout about it till the bats fled. I'll be a polite guest, dwarf, as long as you're a quiet host." } },
      choices = { { text = "Fair enough. Something else.", next = "BACK" } },
    },
  },
  topics = {
    uldaman = { { id = "xtp_uld", text = "A vault of the titans, or so the dwarves say, and the best workshop I've ever had, though the neighbours bite." } },
    explorers_league = { { id = "xtp_league", text = "Loud, dusty and convinced they're on the edge of a great discovery, every single one of them." } },
    _none = { { id = "tp_none", text = "I came here to be left alone, so I don't keep up with gossip." } } },
}
