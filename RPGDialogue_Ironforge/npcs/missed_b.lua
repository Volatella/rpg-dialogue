-- Ironforge folk the first passes missed, part one: the Quikswitch apprentices at Springspindle's Gadgets,
-- Stonebrow's Clothier, Timberline Arms, the Hall of Arms, the Library, the Forlorn Cavern's gnome warlock,
-- Lomac Gearstrip, and the armour and robe sellers of the Military Ward, the Mystic Ward and the Commons.
-- Voices: bibles/missed_b.md
local P = RPGDialogueAPI:Pack("rpgd.ironforge")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Jemma Quikswitch: apprentice engineer at Springspindle's Gadgets, Tinker Town. (Forever: Data Hoarders.)
P:NPC {
  key = "if_jemma", id = TODO_NPC("Jemma Quikswitch"), name = "Jemma Quikswitch", title = "Apprentice Engineer", gender = "female",
  bible = "bibles/missed_b.md", role = "worker", tier = "quest",
  communities = { "ironforge", "gnomeregan" }, temper = { "eager", "exact" }, values = { "knowledge", "family" },
  notices = { "craft", "gnome" },
  impression = {
    first = "Jemma Quikswitch is an apprentice at Springspindle's Gadgets, and she writes down every measurement twice in a notebook that's nearly full. She talks about Gnomeregan's lost records the way other people talk about lost relatives.",
    third = "{name} met Jemma Quikswitch, an apprentice engineer at Springspindle's Gadgets in Tinker Town.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Oh, it's you, and I'm so pleased! I've written your name in my notebook under 'reliable', which is the shortest list I keep." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh. You again. Please don't touch the bench, because I've laid out forty-one gear teeth in order and I'd rather not count them twice." },
    { id = "g_default", text = "Oh, hello! Mind the bench, please, because I've forty-one gear teeth laid out in order and I only want to count them the once." },
    { id = "g_back", when = { metBefore = true }, text = "Oh, hello again! I've filled eleven more pages since you left, so that's progress of a kind." },
    { id = "g_data", when = { questActive = TODO_QUEST("Data Hoarders") }, text = "You're here about the data, aren't you? Come in, come in, and please tell me you were careful with it." },
  },
  notice = {
    { id = "n_eng", cat = "craft", when = { profession = "Engineering" },
      text = "You've got solder burns on your fingers, the same as mine! Master Springspindle says they're the only diploma that counts." },
    { id = "n_gnome", cat = "gnome", when = { race = "Gnome" },
      text = "Another one of us, and all in one piece. I keep a count of the gnomes I see in Tinker Town each day, and it's never as many as I'd like." },
  },
  start = "hello",
  nodes = {
    w2_full = {
      lines = {
        { id = "w2_full_l0", text = "Start another, of course, and number it. This is number nine. Numbers one to four were lost in Gnomeregan, and I've been trying to rewrite them from memory ever since, but memory is a dreadful measuring instrument." },
      },
      choices = {
        { text = "What was in the first four?", next = "w2_full_lost" },
        { text = "Nine notebooks is a lot of counting.", next = "BACK" },
      },
    },
    w2_full_lost = {
      lines = {
        { id = "w2_full_lost_l0", text = "My first apprentice days. Every mistake I ever made, with the date. Trixie says it's a mercy they're gone, but I'd give a great deal to know exactly how wrong I used to be. You can't measure progress without the starting point." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "I'm Jemma Quikswitch, apprentice engineer, and that's my sister Trixie making sparks at the other bench. Master Springspindle teaches us both, though he says I measure too much and she doesn't measure at all." },
        { id = "h_data", tags = { "news" }, when = { questActive = TODO_QUEST("Data Hoarders") },
          text = "Every punch card and schematic that comes out of Gnomeregan is something we don't have to invent twice. Show me what you've brought, and I'll start a fresh page for it." },
      },
      again = {
        { id = "h_again", text = "There's a list somewhere of things worth telling, if I can find it." },
        { id = "h_again2", text = "I can count and listen at the same time, more or less." },
      },
      choices = {
        { text = "What's in the notebook?", next = "notebook" },
        { text = "You and your sister work very differently.", next = "trixie" },
        { text = "What is Springspindle like to learn from?", next = "master" },
        { text = "I'm an engineer myself.", next = "engineer", when = { profession = "Engineering" } },
        { text = "Where do you and Trixie live now?", next = "d0_live" },
        { text = "Your bench is tidier than any other in here.", next = "d0_bench" },
        { text = "What will you do when the notebook's full?", next = "w2_full" },
        { text = "I'll leave you to your counting.", next = "END" },
      },
    },
    d0_live = {
      lines = { { id = "d0li_default", text = "In Tinker Town, in a room above a repair shop, which is very noisy and very convenient. Trixie sleeps through anything and I sleep through nothing, so I've started using the hours to copy my notebook out fair." } },
      choices = {
        { text = "What will happen to the notebook?", next = "d0_live_notebook" },
        { text = "A noisy room makes for long nights.", next = "BACK" },
      },
    },
    d0_live_notebook = {
      lines = { { id = "d0ln_default", text = "It goes to the High Tinker's people, when it's finished. Mekkatorque is planning for the day we go back, and he'll need to know which corridor leads where, and which doors were sealed, and why." } },
      choices = {
        { text = "Have you ever met Mekkatorque?", next = "d0_live_mekk" },
        { text = "Let's speak of something else, Jemma.", next = "BACK" },
      },
    },
    d0_live_mekk = {
      lines = { { id = "d0lm_default", text = "Once! He came through Tinker Town shaking hands, and he asked what I was writing, and when I showed him he read three whole pages standing up. Then he said 'Keep going,' and I've been keeping going ever since." } },
      choices = {
        { text = "Then you have the High Tinker's own orders.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    d0_bench = {
      lines = { { id = "d0be_default", text = "Thank you! Everything on it is laid out in the order I'll use it, left to right, because if I can't find a part in two seconds I've lost my place in the sum. Master Springspindle says it's the only bench in the workshop he's never set on fire." } },
      choices = {
        { text = "He's set fire to the others?", next = "BACK", reply = "Only twice each, and always on purpose, he says. Trixie's has been on fire four times, but she does that herself." },
        { text = "My workshop at home was arranged the same way.", next = "d0_bench_home", when = { race = "Gnome" } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    d0_bench_home = {
      lines = { { id = "d0bh_default", text = "Was it? Then you'll know how it feels to walk into a room where everything's in the wrong place. I dreamed about my old bench for a month after we got out, and in the dream all the drawers were labelled in someone else's hand." } },
      choices = {
        { text = "We'll put our own labels back one day.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    notebook = {
      lines = { { id = "nb_default", text = "Everything I can remember of the workshops back home, and everything the other refugees remember when I ask them nicely. The libraries are still down there with the troggs and the radiation, so I'm writing it all out again, one page at a time.", fx = { learn = { "gnomeregan_records" } } } },
      choices = {
        { text = "How much have you saved so far?", next = "notebook2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    notebook2 = {
      lines = { { id = "nb2_default", text = "Three hundred and twelve pages, of which I trust about two hundred, because people misremember tolerances something awful. I mark the doubtful ones with a little cog in the margin and test them when the bench is free." } },
      choices = {
        { text = "And when Gnomeregan is retaken?", next = "notebook3" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    notebook3 = {
      lines = { { id = "nb3_default", text = "Then I'll walk straight to the archive on the third level and check every page against the originals. I expect to be wrong about a great deal, and I can't tell you how much I'm looking forward to finding out." } },
      choices = { { text = "I hope you get the chance. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    trixie = {
      lines = { { id = "tx_default", text = "Trixie builds a thing first and finds out afterwards why it caught fire, and I'd rather know why before I build it. Between us we make one very good engineer, which is what Mother always said." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    master = {
      lines = { { id = "ms_default", text = "He's patient about mistakes and impatient about everything else, and he's quite certain the wheel will be obsolete within his lifetime. I've stopped arguing with him about it, because he keeps drawing me diagrams." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    engineer = {
      lines = { { id = "en_default", text = "Oh, you'll know how it feels to lose a schematic you were halfway through! If you ever come across gnomish plans out in the world, read the tolerances twice before you trust them, because the copies are never as good as ours were." } },
      choices = { { text = "I'll remember that. Something else.", next = "BACK" } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I was an apprentice in Gnomeregan too, for exactly nineteen days before the evacuation, so I've had to start again here." } },
    gnomeregan_records = { { id = "tp_rec", text = "The archives are still down there, and every month they sit in that air does them no good at all." } },
    _none = { { id = "tp_none", text = "I haven't a page on that, I'm afraid. Master Springspindle might know, if you catch him between lectures." } },
  },
}

-- Trixie Quikswitch: apprentice engineer at Springspindle's Gadgets; Jemma's sister.
P:NPC {
  key = "if_trixie", id = TODO_NPC("Trixie Quikswitch"), name = "Trixie Quikswitch", title = "Apprentice Engineer", gender = "female",
  bible = "bibles/missed_b.md", role = "worker", tier = "service",
  communities = { "ironforge", "gnomeregan" }, temper = { "cheerful", "reckless" }, values = { "invention", "family" },
  notices = { "craft" },
  impression = {
    first = "Trixie Quikswitch works at the scorched end of the bench at Springspindle's Gadgets, with her goggles pushed up and one eyebrow shorter than the other. She seems delighted by every bang, including the ones she didn't plan.",
    third = "{name} met Trixie Quikswitch, the louder of the two apprentices at Springspindle's Gadgets.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Oh good, it's you, my favourite test-day visitor! You've never once flinched when something went off, and I've noted that in my logbook." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh! Um. You. Stand well back, please, and I mean further back than usual, for reasons I'd rather not explain." },
    { id = "g_default", text = "Hello! Stand a little to the left, would you, because I'm about sixty percent sure which way this one goes off." },
    { id = "g_back", when = { metBefore = true }, text = "Oh good, it's you, and you've still got both eyebrows, so you can't have been standing here yesterday." },
  },
  notice = {
    { id = "n_eng", cat = "craft", when = { profession = "Engineering" },
      text = "An engineer! Quick, tell me honestly, how many of your first ten devices exploded? Mine was nine, and the tenth only smoked." },
  },
  start = "hello",
  nodes = {
    q4_school = {
      lines = {
        { id = "q4_school_l", text = "Gnomish, obviously, and Tinkmaster Overspark down the way will tell you why for an hour if you let him! Goblin engineering is mostly about making things explode on purpose, and gnomish engineering is about making things that might explode, but in very interesting ways." },
      },
      choices = {
        { text = "That sounds like the same thing.", next = "q4_school2" },
        { text = "I'm an engineer. Which should I choose?", next = "q4_school2_g", when = { profession = "Engineering" } },
      },
    },
    q4_school2 = {
      lines = {
        { id = "q4_school2_l", text = "It isn't! Well, it is a bit. The goblins in Gadgetzan want results, and we want discoveries, and you have to pick one or the other, because no master will teach you both, which Jemma says is the only sensible rule in the whole profession." },
      },
      choices = {
        { text = "Discoveries over results, then.", next = "BACK", reply = "Exactly! That's the spirit, and the spirit of my left eyebrow." },
        { text = "I'd rather have results.", next = "BACK", reply = "Results, is it? Go to Gadgetzan and bring me back one of their exploding sheep to study." },
      },
    },
    q4_school2_g = {
      lines = {
        { id = "q4_school2_en", when = { profession = "Engineering" }, text = "Gnomish, if you like surprises and don't mind a few of them being on fire. Go and see Tinkmaster Overspark when you're skilled enough, but remember you can only walk one road, gnomish or goblin, and the other masters will never teach you after." },
      },
      choices = {
        { text = "Discoveries over results, then.", next = "BACK", reply = "Exactly! That's the spirit, and the spirit of my left eyebrow." },
        { text = "I'd rather have results.", next = "BACK", reply = "Results, is it? Go to Gadgetzan and bring me back one of their exploding sheep to study." },
      },
    },
    q4_jemma = {
      lines = {
        { id = "q4_jemma_l", text = "Everything I do, with the time and the measurements and the result, which is usually 'smoke'. She says one day my notes will be worth more than my inventions, because they'll tell the next gnome what not to try, and I'm almost sure that's a compliment." },
      },
      choices = {
        { text = "It is a compliment, of a sort.", next = "BACK", reply = "I've decided it is, mostly. Jemma underlines anything that worked by accident in red, and Master Springspindle says the red lines are the most valuable thing in the shop." },
        { text = "Do you ever read them yourself?", next = "q4_jemma2" },
      },
    },
    q4_jemma2 = {
      lines = {
        { id = "q4_jemma2_l", text = "Sometimes, when I can't sleep, and I've found three things that worked by accident that I never noticed at the time. Jemma underlines those in red, and Master Springspindle says the red lines are the most valuable thing in the shop." },
      },
      choices = {
        { text = "You two make a good team.", next = "BACK", reply = "We do. She'd never set anything off, and I'd never write anything down.", fx = { affinity = 1 } },
        { text = "Read the red lines more often.", next = "BACK", reply = "Good idea! I'll write that down. No, I'll ask Jemma to." },
      },
    },
    w2_biggest = {
      lines = {
        { id = "w2_biggest_l0", text = "Professionally or personally? Professionally, a pressure tank on the fourth level of Gnomeregan, which was meant to happen, mostly. Personally, Jemma's sixth notebook, which was not, and she still hasn't forgiven me." },
      },
      choices = {
        { text = "How did the notebook explode?", next = "w2_biggest_book" },
        { text = "Pressure tanks shouldn't be blown up on purpose.", next = "BACK" },
      },
    },
    w2_biggest_book = {
      lines = {
        { id = "w2_biggest_book_l0", text = "I'd left a fuse on her bench, and she'd used it as a bookmark. Neither of us noticed till it was lit. She rewrote the whole thing in a week, and it's better now, but I'm not allowed near her bench without supervision." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Trixie Quikswitch, apprentice engineer, and that tidy person over there is my sister Jemma. She writes things down and I set things off, and Master Springspindle says he can't decide which of us worries him more." },
      },
      again = {
        { id = "h_again", text = "The fuse is a long one, so we've time." },
        { id = "h_again2", text = "This needs to cool anyway, so talk away." },
        { id = "h_again_x0", when = { profession = "Engineering" }, text = "Oh good, it's you! I've a new prototype, and it hasn't exploded yet." },
      },
      choices = {
        { text = "What are you building?", next = "building" },
        { text = "Your eyebrow has seen better days.", next = "eyebrow" },
        { text = "How did you and Jemma get out of Gnomeregan?", next = "escape" },
        { text = "What's Springspindle like as a master?", next = "master" },
        { text = "Need a second pair of hands?", next = "help", when = { profession = "Engineering" } },
        { text = "Did you know my family in Gnomeregan?", next = "BACK", when = { race = "Gnome" }, reply = "Maybe! There were rather a lot of us, and I mostly knew the ones who lived near the steam vents. Tell me your clan someday and I'll check Jemma's notes." },
        { text = "What's the biggest thing you've ever blown up?", next = "w2_biggest" },
        { text = "Gnomish engineering or goblin engineering, Trixie?", next = "q4_school" },
        { text = "What does Jemma write in all those notebooks?", next = "q4_jemma" },
        { text = "I'll give you some room.", next = "END" },
      },
    },
    building = {
      lines = { { id = "b_default", text = "It's meant to be a self-winding spring box, so a mechanical squirrel can run all day without anyone turning the key. So far it winds itself beautifully for eight seconds and then unwinds itself all over the ceiling." } },
      choices = {
        { text = "What does Jemma say about it?", next = "building2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    building2 = {
      lines = { { id = "b2_default", text = "She says the spring is four percent too strong for the casing, and she's probably right, because she usually is. I'd just rather find it out with a bang than a sum, and it's my half of the bench." } },
      choices = { { text = "Fair enough. Something else.", next = "BACK" } },
    },
    eyebrow = {
      lines = { { id = "e_default", text = "That was Tuesday's prototype, and it taught me a great deal about venting. Back in Gnomeregan they'd have called it a learning opportunity and given me a bigger workshop, and I do miss that attitude." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    escape = {
      narr = "For a moment her hands stop moving on the bench.",
      lines = { { id = "xescape_default", text = "We ran, mostly, along with everyone else when the alarms went and the troggs came up through the lower levels. Jemma had a map in her head and I had a lantern, and between us we found the road up to Ironforge before the gas did." } },
      choices = {
        { text = "Was it the radiation that drove you out?", next = "rad" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    rad = {
      lines = { { id = "xrad_default", text = "The troggs first, and then the High Tinker flooded the lower levels with radiation to stop them, and then Thermaplugg turned out to be helping the troggs all along. It was a very bad week, and some of us are still counting the people who didn't come out." } },
      choices = {
        { text = "Should gnomes try to retake it now?", next = "retake" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    retake = {
      lines = { { id = "xretake_default", text = "Half of Tinker Town wants to march back tomorrow, and the other half says we wait for Mekkatorque's plan, whatever it turns out to be. Jemma's for waiting, and I'm about fifty-five percent for going. What would you say?" } },
      choices = {
        { text = "Wait for Mekkatorque. A rushed attack wastes lives.", next = "BACK", reply = "That's Jemma's argument, almost word for word. She'll be insufferable when I tell her.", fx = { align = { order = 1 } } },
        { text = "Go now, before the troggs dig in deeper.", next = "BACK", reply = "Yes! That's what I keep saying! Fifty-five percent just became sixty.", fx = { align = { order = -1 }, affinity = 1 } },
      },
    },
    master = {
      lines = { { id = "xmaster_default", text = "Springspindle Fizzlegear runs the shop, and he's brilliant and terrifying in about equal measure. He told me my last device had the structural integrity of a damp biscuit, and then he showed me how to fix it, which is the best kind of teacher." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    help = {
      lines = { { id = "xhelp_default", text = "Oh, would you? Hold this end, and don't let go, and whatever you do, don't touch the blue wire. Jemma says I should never let a stranger near the blue wire, but you look careful." } },
      choices = { { text = "Which one's the blue wire?", next = "BACK", reply = "Ah. That's actually a very good question, and I'm going to ask Jemma.", fx = { affinity = 1 } } },
    },
  },
  topics = {
    gnomeregan = { { id = "tp_xgnomeregan", text = "We came out of Gnomeregan together, Jemma and I. I still dream about the alarms." } },
    tinker_town = { { id = "tp_xtinker_town", text = "Tinker Town is home now, more or less. It smells of oil and burnt toast, and nobody minds an explosion." } },
    background = { { id = "tp_bg", text = "Jemma and I came out of Gnomeregan together, with one bag between us and most of it her notebooks." } },
    _none = { { id = "tp_none", text = "No idea! Ask Jemma, she's probably got it written down under a heading." } },
  },
}

-- Kelv Sternhammer: warrior trainer, Hall of Arms. Classic: The Islander (30), A Troubled Spirit (50).
P:NPC {
  key = "if_kelv", id = TODO_NPC("Kelv Sternhammer"), name = "Kelv Sternhammer", title = "Warrior Trainer", gender = "male",
  bible = "bibles/missed_b.md", role = "trainer", tier = "quest",
  communities = { "ironforge" }, temper = { "stern", "fair" }, values = { "discipline", "duty" },
  notices = { "class", "greenness", "kit" },
  impression = {
    first = "Kelv Sternhammer drills warriors in the Hall of Arms with his arms folded and his voice level, and nobody in the hall seems to want to disappoint him. He corrects a stance with the toe of his boot and has never been heard to praise anyone twice.",
    third = "{name} met Kelv Sternhammer, a warrior trainer in Ironforge's Hall of Arms.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back in the hall, warrior, an' standin' like ye mean it. Ye've done well, an' I'll no' pretend I'm no' glad tae see it." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ye're back, an' still slouchin'. Feet apart, shoulders down, an' tell me quick what brings ye, for I've drills tae run." },
    { id = "g_default", text = "Ye're standin' in a drill hall, so stand like ye mean it. What brings ye tae the Hall of Arms?" },
    { id = "g_war", when = { class = "WARRIOR" }, text = "Feet apart an' shoulders down, warrior, an' the shield arm higher than that. Good, now tell me what ye've come tae learn." },
    { id = "g_back", when = { metBefore = true }, text = "Back in the hall, I see, an' still breathin', so somethin' I said must have stuck. Let's find out whether ye practised or only meant tae." },
    { id = "g_islander", when = { questActive = TODO_QUEST("The Islander") }, text = "Ye've no' sailed for Fray Island yet? Klannoc doesnae wait on anyone, {g:lad|lass}, so don't keep him." },
    { id = "g_spirit", when = { questActive = TODO_QUEST("A Troubled Spirit") }, text = "The swamp's a long road, an' that ghost's waited years already, but I'd still sooner ye didnae dawdle." },
  },
  notice = {
    { id = "n_green", cat = "greenness", when = { class = "WARRIOR", maxLevel = 12 },
      text = "Ye grip that like ye're afraid it'll bite. Loosen the hand an' tighten the wrist, an' come back when it feels wrong the other way." },
    { id = "n_gnome", cat = "class", when = { class = "WARRIOR", race = "Gnome" },
      text = "A gnome in mail! Bilban'll be pleased, for he's forever tellin' me the best warriors in this hall come up tae my belt." },
    { id = "n_kit", cat = "kit", when = { class = "WARRIOR", durability = { max = 0.3 } },
      text = "Look at the state o' that gear, warrior, for a fighter who neglects his kit is only a corpse wi' a delay on it. See an armourer at the Great Forge today, before ye see me again." },
  },
  start = "hello",
  nodes = {
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true, text = "Kelv Sternhammer, an' I train warriors for Ironforge. Kelstrum teaches them tae hit an' Bilban teaches them tae be quick, but I teach them tae hold a line when everythin' in them wants tae run, an' I'll no' flatter ye while I do it." },
        { id = "h_notwar", when = { ["not"] = { class = "WARRIOR" } },
          text = "Kelv Sternhammer, warrior trainer. Ye're no' one o' mine, by the look o' ye, but ye're welcome tae watch the drills so long as ye keep off the sand." },
        { id = "h_stance", when = { class = "WARRIOR", minLevel = 10, maxLevel = 19 },
          text = "Ye've the look o' someone who's just been handed a second stance an' doesnae trust it yet. Good, for trust is earned in this hall, even by a stance." },
        { id = "h_islander", tags = { "news" }, when = { class = "WARRIOR", minLevel = 30, maxLevel = 39 },
          text = "Ye're ready for somethin' harder than my sand, {g:lad|lass}, an' I've a name for ye across the sea. Ask me about it when ye've a moment." },
        { id = "h_plate", when = { class = "WARRIOR", minLevel = 40, maxLevel = 59 },
          text = "Plate on ye, an' worn proper, wi' the straps tight an' the shoulders square. I'll say it once, as is my habit: that's adequate." },
        { id = "h_sixty", when = { class = "WARRIOR", minLevel = 60 },
          text = "There's nothin' left in this hall that ye couldnae teach better than me, an' the recruits know it, for they've all stopped drillin' tae stare. Stand there a moment an' let them look." },
      },
      again = {
        { id = "h_again", text = "The recruits are slackin' while I talk, so be quick about it." },
        { id = "h_again2", text = "Keep it short, for my patience is drilled as hard as they are." },
        { id = "h_again3", when = { class = "WARRIOR" }, text = "Ask, warrior, an' keep yer shield arm up while ye do it. I'm watchin'." },
      },
      choices = {
        { text = "Train me.", next = "BUSINESS", when = { class = "WARRIOR" } },
        { text = "What do you teach a recruit first?", next = "first" },
        { text = "What does holding a line take?", next = "line" },
        { text = "Your recruits look worn out.", next = "recruits" },
        { text = "You don't hand out much praise, drill master.", next = "praise" },
        { text = "I've earned Defensive Stance from Muren.", next = "k_stance", when = { class = "WARRIOR", minLevel = 10, maxLevel = 29 } },
        { text = "What should I be drilling now, at my age?", next = "k_mid", when = { class = "WARRIOR", minLevel = 20, maxLevel = 39 } },
        { text = "Is there a harder test than the drill hall?", next = "islander", when = { class = "WARRIOR", minLevel = 30 } },
        { text = "I've earned my plate, drill master.", next = "k_plate", when = { class = "WARRIOR", minLevel = 40 } },
        { text = "You look troubled, trainer.", next = "spirit", when = { class = "WARRIOR", minLevel = 50 } },
        { text = "A gnome warrior trainer must have surprised you.", next = "bilban", when = { race = "Gnome" } },
        { text = "I came up from Stormwind to train under dwarves.", next = "k_human", when = { race = "Human", class = "WARRIOR" } },
        { text = "I'll leave you to your drills.", next = "END" },
      },
    },
    first = {
      lines = { { id = "f_default", text = "How tae stand, an' then how tae take a blow, an' no' a word about hittin' anythin' for the first week. A warrior who cannae keep his feet is only a heavy thing for his friends tae carry home." } },
      choices = {
        { text = "And after the first week?", next = "first2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    first2 = {
      lines = { { id = "f2_default", text = "Then the shield, for it's the shield that keeps the dwarf beside ye alive, an' that's the whole o' the job. The axe comes last, an' by then they've wanted it so long they treat it wi' some respect." } },
      choices = {
        { text = "The warrior stands for the others, then.", next = "first3" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    first3 = {
      lines = { { id = "f3_default", text = "Aye, that's it said plainly. The priest heals an' the mage burns, an' neither does it for long unless somebody stubborn is standin' in front o' them, an' stubborn is somethin' Ironforge has never run short o'." } },
      choices = { { text = "Stubborn I can manage. Something else.", next = "BACK" } },
    },
    line = {
      lines = { { id = "li_default", text = "Trust in the dwarf on yer left, an' nothin' else. Yer shield covers him an' his covers ye, an' the moment one o' ye steps back the whole wall becomes a row o' dead heroes, so I drill it till they can do it asleep." } },
      choices = {
        { text = "Have you ever seen a line break?", next = "line_break" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    line_break = {
      big = true,
      lines = { { id = "lb_default", text = "Once, at the gates o' Dun Modr, when one lad ran an' eleven died for it. He lived, an' he came tae me after, askin' tae be drilled again, an' I've never decided whether I was right tae take him back." } },
      choices = {
        { text = "You were. Everyone deserves a second stand.", next = "BACK", reply = "He's a sergeant now, an' he's never stepped back since. Maybe ye're right.", fx = { align = { light = 1 } } },
        { text = "You weren't. Eleven dead is past forgiving.", next = "BACK", reply = "Their mothers would say the same, an' I hear them most nights.", fx = { align = { light = -1 } } },
        { text = "I'd rather not judge that, drill master.", next = "BACK" },
      },
    },
    recruits = {
      lines = { { id = "r_default", text = "Good, they should be. The troggs under Dun Morogh don't rest an' the Dark Irons don't rest, so I'd sooner these lads were tired in my hall than fresh an' dead in the Searing Gorge." } },
      choices = {
        { text = "Do many of them wash out?", next = "recruits2" },
        { text = "Which of them make the best warriors?", next = "recruits_best" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    recruits2 = {
      lines = { { id = "r2_default", text = "Fewer than ye'd think, for a dwarf will bleed before he'll quit in front o' his cousins. The ones who go usually find they've better hands for the forge or the rifle, an' there's nae shame in either." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    recruits_best = {
      lines = { { id = "rb_default", text = "The ones who are a wee bit feared, for the fearless ones break formation tae be heroes, an' I've buried enough o' those. Give me a lad who kens he can die, an' I'll make him a wall." } },
      choices = {
        { text = "And what becomes of the fearless ones?", next = "recruits_fearless" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    recruits_fearless = {
      lines = { { id = "rf_default", text = "I send them tae Kelstrum, who'll put them on the floor till they've learned some fear. If that doesnae take, there's always the siege brigade, for they like a dwarf wi' nae sense." } },
      choices = { { text = "A place for everyone, then.", next = "BACK", fx = { affinity = 1 } }, { text = "Let me take this in another direction.", next = "BACK" } },
    },
    praise = {
      lines = { { id = "pr_default", text = "No, I don't, for praise makes a recruit think he's finished learnin', an' the day he thinks that is the day before his funeral. I tell them when they've done a thing right, once, an' they remember it better for the rarity." } },
      choices = {
        { text = "Who was the last to earn it?", next = "praise_last" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    praise_last = {
      lines = { { id = "pl_default", text = "A human lass up from Stormwind, half my weight, who held the centre against six o' my best for the count of a hundred. I told her it was adequate, an' she grinned as if I'd handed her a medal." } },
      choices = { { text = "From you, it was one.", next = "BACK", fx = { affinity = 1 } }, { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    bilban = {
      lines = { { id = "bi_default", text = "He did, an' I laughed, an' then he put me on the floor by goin' between my knees. He fights like a ferret in a pipe, an' there's lessons in it for dwarves who think height is strength." } },
      choices = { { text = "You learned something from a gnome.", next = "BACK", reply = "I did, an' if ye repeat that in this hall I'll have ye runnin' laps till Winter Veil.", fx = { trait = { witty = 1 } } }, { text = "I had something else on my mind.", next = "BACK" } },
    },
    k_stance = {
      big = true,
      lines = {
        { id = "ks_default", text = "So ye have, an' Muren doesnae hand it out for nothin', so ye'll have brought him Vejrek's head from Frostmane Hold. Now ye'll learn that takin' a stance is the easy bit, an' holdin' it while three troggs try tae walk round ye is the work." },
        { id = "ks_gnome", when = { race = "Gnome" }, text = "So ye have, an' Muren tells me ye went up against Vejrek at Frostmane Hold when the troll stood three times yer height. Now ye'll learn that takin' a stance is the easy bit, an' holdin' it is the work." },
      },
      choices = {
        { text = "Then I'll hold it, whatever walks round me.", next = "k_stance_hold", reply = "Brave words, an' ye'll need more than words when the third troll's at yer back. So listen.", fx = { align = { order = 1 } } },
        { text = "I'd sooner kill them fast than hold anything.", next = "BACK", reply = "Then ye'll kill two, an' the third'll be eatin' yer healer. Think on it.", fx = { align = { order = -1 } } },
        { text = "How do I keep them from walking round me?", next = "k_stance_hold" },
      },
    },
    k_stance_hold = {
      lines = { { id = "ksh_default", text = "Taunt the one that strays, an' Sunder the one ye want them all tae follow, an' put yer back tae a wall whenever there's a wall tae be had. Ironforge was built by folk who understood walls, an' ye'd do well tae think like them." } },
      choices = { { text = "Back to the wall. Something else.", next = "BACK", fx = { trait = { stern = 1 } } } },
    },
    k_mid = {
      lines = {
        { id = "km_default", text = "Shield Bash, for the shaman who thinks he'll heal his friends while ye're busy, an' Disarm, for the brute wi' the bigger axe. By twenty-eight ye'll have Shield Wall too, an' that's the one I want ye practisin' till yer arm forgets how tae drop." },
        { id = "km_dwarf", when = { race = "Dwarf" }, text = "Shield Bash an' Disarm, an' then Shield Wall when it comes, for a dwarf who cannae stand still under a hammer is a disgrace tae the clan. I want ye practisin' till Kelstrum himself cannae move ye." },
      },
      choices = {
        { text = "Klockmort in Tinker Town is making gauntlets for warriors.", next = "k_klockmort", when = { minLevel = 25 } },
        { text = "I'll drill Shield Wall until my arm aches.", next = "BACK", fx = { affinity = 1, trait = { stern = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    k_klockmort = {
      lines = { { id = "kk_default", text = "He is, an' they're good, which I'll no' say twice, for he wants searing coral off the Wetlands coast south o' Menethil, an' a deal o' patience before he'll make them. Gnomish work fits a fist better than ye'd think, an' it's never once caught fire on me, which is more than I can say for their other inventions." } },
      choices = { { text = "Searing coral, then. Something else.", next = "BACK" } },
    },
    islander = {
      lines = {
        { id = "i_default", text = "There is, an' ye're near ready for it. Off the coast by Ratchet, in the Barrens, there's a wee rock called Fray Island where a man named Klannoc Macleod tests warriors against all comers, an' I send him the ones I think can stand." },
        { id = "i_done", when = { questDone = TODO_QUEST("The Affray") }, text = "Ye've stood Klannoc's Affray already, an' come back wi' the berserker's stance on ye like a fever. I'll no' pretend tae love it, but I'll teach ye tae use it without losin' yer head." },
      },
      choices = {
        { text = "What will Klannoc teach me that you can't?", next = "islander_berserk" },
        { text = "Then I'll look for his island. Something else.", next = "BACK" },
      },
    },
    islander_berserk = {
      big = true,
      lines = { { id = "ib_default", text = "Berserker Stance, an' how tae fight wi' nae shield in yer heart, which isnae a thing I'm fit tae teach. A dwarf in that stance hits like a falling mountain an' bleeds like a cut barrel, so ye'll need tae decide what ye are when ye're angry." },
      },
      choices = {
        { text = "I'll keep the shield in my heart, stance or no.", next = "BACK", reply = "Then ye'll be a fine warrior, an' a long-lived one. Go wi' my blessin'.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "When I'm angry, I'm a mountain falling. Good.", next = "BACK", reply = "Aye, an' mountains bury their own as often as their enemies. Mind that.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind, drill master.", next = "BACK" },
      },
    },
    k_plate = {
      lines = {
        { id = "kp_default", text = "Ye have, an' it'll change how ye fight whether ye like it or no', for a warrior in plate stops dodgin' an' starts leanin' intae the blow. Lean too far an' ye'll fall, so drill yer feet as if ye still wore leather." },
        { id = "kp_dwarf", when = { race = "Dwarf" }, text = "Ye have, an' it sits on ye like it was forged at the Great Forge for yer shoulders alone, which perhaps it was. Mind ye don't stop movin' just because ye're hard tae hurt, for a dwarf who stands too still gets surrounded." },
      },
      choices = {
        { text = "I'll move as if I wore none.", next = "BACK", reply = "Adequate. Ye'll note I said that once.", fx = { align = { order = 1 }, affinity = 1 } },
        { text = "Plate is for standing still and taking it.", next = "BACK", reply = "Plate is for livin' through the blows ye couldnae avoid, an' that's a different thing.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    spirit = {
      lines = { { id = "sp_default", text = "I've had word of a warrior's ghost that cannae rest, down where the Swamp of Sorrows meets the Blasted Lands. It's one o' the other side's dead, an orc, but a restless warrior troubles me whatever banner he fell under." } },
      choices = {
        { text = "An orc? Why should a dwarf care?", next = "spirit_why" },
        { text = "A warrior's rest is worth the road. Something else.", next = "BACK" },
      },
    },
    spirit_why = {
      big = true,
      lines = { { id = "spw_default", text = "Thirty years I fought orcs, an' I ken what they were like at their best, which was brave, an' at their worst, which was the demons' doin'. A warrior who died fightin' the right enemy deserves tae be heard, an' I'd want the same if it were me." },
      },
      choices = {
        { text = "Then I'll hear him out, for a warrior's sake.", next = "BACK", reply = "Good. Come back an' tell me what he wanted, if ye can bear tae.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "A dead orc is one less orc. I'll leave him.", next = "BACK", reply = "That's how I'd have answered at yer age, an' I was wrong then too.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    k_human = {
      lines = { { id = "kh_default", text = "Ye're no' the first, for the last human I praised was a Stormwind lass who held the centre against six o' my best. Humans reach too far an' dwarves don't reach far enough, an' between the two there's a decent warrior." } },
      choices = {
        { text = "Then I'll learn to reach less.", next = "BACK", reply = "Good, an' I'll teach ye tae reach when it counts. Back tae the sand.", fx = { affinity = 1 } },
        { text = "Wu Shen taught me differently.", next = "BACK", reply = "Wu Shen's a fine teacher an' a stubborn one. So am I. Take what works from both.", fx = { trait = { witty = 1 } } },
      },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I carried a shield for Ironforge through the Second War, thirty years in the line in all, an' I've been teachin' others tae carry one ever since." } },
    fray_island = { { id = "tp_fray", text = "Klannoc Macleod keeps it, off Ratchet, an' he's a hard judge, which is why I trust his word on a warrior." } },
    hall_of_arms = { { id = "tp_hall", text = "It's where Ironforge makes its soldiers, an' it's loud an' it stinks o' sweat an' ram, an' I'd have it nae other way." } },
    kelstrum = { { id = "tp_kelstrum", text = "Kelstrum Stonebreaker's the senior o' us, an' he hits like a rockslide, so go tae him when ye want tae learn how tae end a fight." } },
    muren = { { id = "tp_muren", text = "Muren Stormpike sets the tests for the ones who think they're ready, an' most find out they werenae." } },
    _none = { { id = "tp_none", text = "That's no' a thing I can drill intae ye, so ask someone wi' more books an' fewer bruises." } },
  },
}

-- Krom Stoutarm: Explorers' League digger in the Library; a warlock on the quiet. Classic: Tome of the Cabal.
P:NPC {
  key = "if_krom", id = TODO_NPC("Krom Stoutarm"), name = "Krom Stoutarm", gender = "male",
  bible = "bibles/missed_b.md", role = "scholar", tier = "quest",
  communities = { "ironforge" }, temper = { "guarded", "wry" }, values = { "knowledge", "discretion" },
  notices = { "class", "lore" },
  impression = {
    first = "Krom Stoutarm sits among the Library's shelves with dig dust still in his beard and a book held a little too close to his chest. He has a digger's shoulders and a habit of glancing at the door before he answers anything.",
    third = "{name} met Krom Stoutarm, an Explorers' League digger who reads in the Library at Ironforge.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, it's you. Sit close, friend, for ye're one o' the few I'd trust tae keep their voice down about what I study." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "So ye've come back. Mind what ye say an' how loudly ye say it, for there are ears in this Library an' I'd rather keep my secrets." },
    { id = "g_default", text = "Keep yer voice down, friend, for the librarians have ears like bats. Were ye lookin' for a book, or for me?" },
    { id = "g_lock", when = { class = "WARLOCK", faction = "Alliance" }, text = "Ah, I know that smell o' brimstone, for I carry it myself. Sit down an' speak quietly, for no' everyone in this hall needs tae know our business." },
    { id = "g_back", when = { metBefore = true }, text = "Back, are ye? Sit, then, an' mind what ye say near the curator." },
    { id = "g_tome", when = { questActive = TODO_QUEST("Tome of the Cabal") }, text = "So Strahad sent ye after the Tome, did he? I had a feelin' that old debt would walk through the door one day." },
  },
  notice = {
    { id = "n_digger", cat = "lore", when = { race = "Dwarf", ["not"] = { class = "WARLOCK" } },
      text = "A fellow dwarf, an' ye've the look o' someone who's held a shovel. Have ye dug for the League, or only for ore?" },
  },
  start = "hello",
  nodes = {
    w2_know = {
      lines = {
        { id = "w2_know_l0", text = "Some suspect. None ask. A digger who can tell ye what a cursed tomb's carvin's mean before ye break the seal is worth a great deal tae them, an' they're careful no' tae wonder how I learned it." },
      },
      choices = {
        { text = "Is that honest?", next = "w2_know_honest" },
        { text = "Knowledge is knowledge, whatever its source.", next = "BACK", reply = "Now ye sound like a digger. I'll drink tae that, quietly.", fx = { align = { light = -1 } } },
        { text = "Some knowledge is best left buried.", next = "BACK", reply = "Aye, an' I've buried some myself, deeper than ye'd think.", fx = { align = { light = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w2_know_honest = {
      lines = {
        { id = "w2_know_honest_l0", text = "Honest enough. I've never lied tae them, an' I've saved more diggers from cursed tombs than any League priest. If they ask straight, I'll answer straight. They never have." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Krom Stoutarm, digger for the Explorers' League. I'm between sites just now, so I read, an' ye'd be surprised what a dwarf can learn in a library if he looks on the shelves nobody dusts." },
        { id = "h_lock", when = { class = "WARLOCK", faction = "Alliance" },
          text = "Krom Stoutarm, digger for the League, an' somethin' else besides, as ye've guessed. The League pays for the diggin', an' what I study after hours is my own affair an' yours." },
      },
      again = {
        { id = "h_again", text = "Quietly, mind. What is it?" },
        { id = "h_again2", text = "The curator's lookin' the other way. Ask." },
      },
      choices = {
        { text = "Where have you dug?", next = "digs" },
        { text = "Which shelves does nobody dust?", next = "shelves" },
        { text = "You keep watching the door.", next = "door" },
        { text = "Tell me about the Tome of the Cabal.", next = "tome", when = { class = "WARLOCK", minLevel = 30 } },
        { text = "What's the Hall of Explorers like to work in?", next = "d0_hall" },
        { text = "You read more than any digger I've met.", next = "d0_read" },
        { text = "Does the League know what you study in private?", next = "w2_know" },
        { text = "I'll let you read.", next = "END" },
      },
    },
    d0_hall = {
      lines = { { id = "d0ha_default", text = "Quiet, an' full o' things that would rather have stayed buried. Prospector Stormpike sends the diggers out, Historian Karnik argues wi' them when they come back, an' the curators dust the bones an' tell nobody what they think." } },
      choices = {
        { text = "Where would the League send you next?", next = "d0_hall_next" },
        { text = "A hall full of arguments and bones.", next = "BACK" },
      },
    },
    d0_hall_next = {
      lines = { { id = "d0hn_default", text = "Uldaman, if I ask nicely, an' back tae Loch Modan if I don't, where Ironband's lads still dig wi' troggs boilin' up at one end o' the site. But Uldaman's where the answers are, an' every digger in this hall kens it." } },
      choices = {
        { text = "I hope they send you to Uldaman.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let's speak of something else, Krom.", next = "BACK" },
      },
    },
    d0_read = {
      lines = { { id = "d0rd_default", text = "I'm the only Stoutarm who does, an' my family thinks it's a sickness. But a dig wi'out readin' is just a dwarf makin' a hole, an' I'd like tae ken what I'm standin' on before I put a pick through it." } },
      choices = {
        { text = "What are you reading now?", next = "d0_read_now" },
        { text = "The Kirin Tor's old books are dangerous reading.", next = "BACK", when = { class = "MAGE" }, reply = "Aye, an' that's why I read them wi' the door in sight. Ye'd ken better than me which ones bite." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    d0_read_now = {
      lines = { { id = "d0rn_default", text = "A survey o' the Badlands written by a Dalaran scholar who never went there, which is a fine way tae write a survey. Half of it's wrong, an' the half that's right is about Uldaman's doors, so I'm copyin' that half out." } },
      choices = {
        { text = "Wrong books can still point the way.", next = "BACK", fx = { trait = { curious = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    digs = {
      lines = { { id = "d_default", text = "Loch Modan, mostly, at Ironband's site, till the troggs came boilin' up out o' the ground an' we ran wi' what we could carry. I left a good strongbox behind in that hole, an' I think about it more than is healthy." } },
      choices = {
        { text = "What were you digging for?", next = "digs2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    digs2 = {
      lines = { { id = "d2_default", text = "The same as every dwarf since Uldaman was opened, which is some sign o' the titans an' where we came from. The others want tablets an' discs for the Hall, an' I'll admit I kept an eye out for older, stranger things as well." } },
      choices = {
        { text = "Stranger than the titans?", next = "digs3" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    digs3 = {
      lines = { { id = "d3_default", text = "The earth holds more than one sort o' secret, {class}, an' no' all o' it was put there by makers who meant us well. A careful dwarf learns tae tell which stones tae hand tae the curator an' which tae wrap in a cloth an' say nothin' about." } },
      choices = { { text = "I'll say nothing either. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    shelves = {
      lines = { { id = "s_default", text = "The ones at the back, where the Kirin Tor's cast-offs ended up after Dalaran fell. Mae Paledust knows every book on them an' would rather she didn't, so if ye borrow from there, tell her it's for the history." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    door = {
      lines = { { id = "dr_default", text = "A habit from the digs, where the thing comin' through the tunnel was never good news. That, an' there are senators who'd take a dim view o' some o' my readin', so I like tae know who's behind me." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    tome = {
      lines = { { id = "t_default", text = "It's an old book o' bindin's, an' it teaches how tae call a felhunter an' keep it leashed. I had pages of it once, an' they're in the strongbox I left at Ironband's dig in Loch Modan when the troggs overran us.", fx = { learn = { "tome_of_the_cabal" } } } },
      choices = {
        { text = "Then the troggs are sitting on it.", next = "tome2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    tome2 = {
      lines = { { id = "t2_default", text = "Aye, an' they've nae notion what it is, which is the one mercy in the whole business. Bring out what's in that box an' ye'll have my share o' the Tome, though I'll warn ye that mine was never the whole o' it." } },
      choices = { { text = "I'll find your strongbox. Something else.", next = "BACK" } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "Stoutarms have dug for the League since it was founded. I'm the only one who reads what we dig up, mind." } },
    tome_of_the_cabal = { { id = "tp_tome", text = "A book o' bindin's for the felhunter, scattered in pieces. My piece is under a great many troggs in Loch Modan." } },
    _none = { { id = "tp_none", text = "I've no' read that far, friend. Try the librarian, an' ask her nicely." } },
  },
}

-- Lago Blackwrench: gnome warlock in the Forlorn Cavern. Classic: sends young gnome warlocks to Gakin in Stormwind.
P:NPC {
  key = "if_lago", id = TODO_NPC("Lago Blackwrench"), name = "Lago Blackwrench", gender = "male",
  bible = "bibles/missed_b.md", role = "questgiver", tier = "quest",
  communities = { "ironforge", "gnomeregan" }, temper = { "dry", "watchful" }, values = { "knowledge", "caution" },
  notices = { "class", "gnome" },
  impression = {
    first = "Lago Blackwrench stands in the dim of the Forlorn Cavern with his hands clasped behind him, watching who comes down the tunnel. He speaks like an engineer giving a safety lecture, which is roughly how he thinks of demons.",
    third = "{name} met Lago Blackwrench, a gnome warlock who keeps watch in Ironforge's Forlorn Cavern.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, you're back, and I'm genuinely pleased. You're one of the few who listened to my safety lecture and then actually followed it." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Returned. I'll remind you that nothing should follow you down here, and that includes your manners, if you've left them anywhere." },
    { id = "g_default", text = "Good day. If you've lost your way to the fishing pool, it's behind you, and if you haven't lost your way, then I'm curious what you want with me." },
    { id = "g_lock", when = { class = "WARLOCK", race = "Gnome" }, text = "There you are, and about time too. I've been watching for young gnomes with that particular scorch on their sleeves, and you're the third this month." },
    { id = "g_back", when = { metBefore = true }, text = "Back again, and nothing has followed you down here, which I always check." },
    { id = "g_lamb", when = { questActive = TODO_QUEST("The Slaughtered Lamb") }, text = "You're still in Ironforge? Gakin is expecting you in Stormwind, and he's not a man who enjoys expecting." },
    { id = "g_void", when = { class = "WARLOCK", pet = { family = "Voidwalker" } }, text = "You've a voidwalker at your heel, so Gakin did his part and you did yours. Let me have a look at the binding, if it'll hold still for me." },
  },
  notice = {
    { id = "n_lock", cat = "class", when = { class = "WARLOCK", ["not"] = { race = "Gnome" } },
      text = "You're a practitioner, though not one of mine. Calder teaches the tall ones in the back of Bonegrip's shop, if that's who you came for." },
    { id = "n_gnome", cat = "gnome", when = { race = "Gnome", ["not"] = { class = "WARLOCK" } },
      text = "You're a long way from the bright end of Tinker Town, cousin. Most of our people prefer not to know this cavern exists." },
    { id = "n_taint", cat = "class", when = { class = "WARLOCK", taint = { min = 40 } },
      text = "Hold your hand out flat for me a moment. That tremor in the fingers isn't cold, and you'd do well to go a week without summoning anything larger than an imp." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Lago Blackwrench. I study a branch of the sciences that the High Tinker's council would rather not fund, and I do it down here, where the ventilation is poor and so is the gossip." },
        { id = "h_lock", when = { class = "WARLOCK", race = "Gnome" },
          text = "Lago Blackwrench, and I look out for our people who take up the dark arts, because somebody ought to. A demon is a machine that wants to kill its operator, and I'd like you to learn that from me and not from the demon." },
        { id = "h_lockh", when = { class = "WARLOCK", race = "Human" },
          text = "Lago Blackwrench. I look after the gnomes who come down here with a demon on a leash, but a binding is a binding whoever holds it, so I'll answer your questions too." },
      },
      again = {
        { id = "h_again", text = "I've nothing but time and darkness down here." },
        { id = "h_again2", text = "Do keep your voice at a reasonable volume, and continue." },
        { id = "h_again3", when = { class = "WARLOCK" }, text = "Anything further? I'd rather answer ten questions now than one after an accident." },
      },
      choices = {
        { text = "Who can teach me to bind a voidwalker?", next = "gakin", when = { class = "WARLOCK", race = "Gnome", minLevel = 10 } },
        { text = "Gakin's summoned me again. What does he want?", next = "succubus", when = { class = "WARLOCK", minLevel = 20 } },
        { text = "I've heard of a book called the Tome of the Cabal.", next = "cabal", when = { class = "WARLOCK", minLevel = 30 } },
        { text = "Give me your safety lecture, then.", next = "rules", when = { class = "WARLOCK" } },
        { text = "What exactly do you study?", next = "study" },
        { text = "This seems a gloomy place to hide.", next = "cavern" },
        { text = "A gnome warlock seems an odd thing to be.", next = "odd" },
        { text = "Who can teach me to bind a demon, and keep it bound?", next = "gakin", when = { class = "WARLOCK", race = "Gnome" } },
        { text = "I'll leave you to the dark.", next = "END" },
      },
    },
    study = {
      lines = { { id = "s_default", text = "Summoning, binding and the careful measurement of both. My people approach everything as a problem of engineering, and I've found that a summoning circle has tolerances just as a boiler does, with rather worse consequences for exceeding them." } },
      choices = {
        { text = "What happens when one fails?", next = "study2" },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    study2 = {
      lines = { { id = "s2_default", text = "With a boiler you lose the workshop, and with a circle you may lose the person and keep the workshop, which is worse to come home to. I've seen one failure and I don't intend to see a second, so I write every step down." } },
      choices = {
        { text = "Whose failure was it?", next = "study3" },
        { text = "Writing it down seems wise.", next = "BACK" },
      },
    },
    study3 = {
      narr = "He unclasps his hands from behind his back and looks at them, as if checking they're both still there.",
      lines = { { id = "s3_default", text = "A colleague's, in Gnomeregan, some while before the troggs. She skipped a step because she'd done it a hundred times, and the thing she was holding noticed before she did, and that's the reason I stand in this tunnel stopping young warlocks before they try anything clever on their own." } },
      choices = {
        { text = "Then it's good that you do.", next = "BACK", fx = { affinity = 1 } },
        { text = "Everyone skips a step eventually.", next = "BACK", reply = "Yes, which is why I'd like you to skip yours here, in front of me, while I'm holding the chalk." },
      },
    },
    cavern = {
      lines = { { id = "c_default", text = "The dwarves have a practical arrangement, which is that anything they'd rather not look at goes in the Forlorn Cavern. The rogues are on one side and Bonegrip's shop is on the other, and nobody asks anybody anything." } },
      choices = {
        { text = "The dwarves don't take up warlockry themselves?", next = "dwarves" },
        { text = "Fair enough. Something else.", next = "BACK" },
      },
    },
    dwarves = {
      lines = { { id = "dw_default", text = "Hardly ever, and the one or two who do keep very quiet about it, because to a dwarf a demon smells of the Dark Iron and Thaurissan's ruin. I know of one in the Library who digs for the Explorers' League and has never once said the word aloud, and I'll not tell you his name." } },
      choices = { { text = "I wouldn't ask you to.", next = "BACK", fx = { trait = { discreet = 1 } } }, { text = "Back to you, then.", next = "BACK" } },
    },
    odd = {
      lines = { { id = "o_default", text = "Is it? We are the most curious people on Azeroth, and curiosity doesn't stop politely at the edge of what's approved. Since the fall there are a good many more of us than there were, which I put down to grief more than to curiosity." } },
      choices = {
        { text = "Grief is a poor reason to call up demons.", next = "odd2" },
        { text = "Let me ask you about something else, then.", next = "BACK" },
      },
    },
    odd2 = {
      big = true,
      lines = { { id = "o2_default", text = "The commonest one I see, too. So tell me, since you've an opinion, what should I do with a grieving young gnome who's already called something up?" } },
      choices = {
        { text = "Teach them properly. They'll do it anyway.", next = "BACK", reply = "That's my policy too, and the High Tinker's council calls it encouragement.", fx = { align = { order = -1 } } },
        { text = "Report them. The city has a right to know.", next = "BACK", reply = "Then they'd hide, and a hidden warlock is the dangerous sort, but I take your point.", fx = { align = { order = 1 } } },
        { text = "I don't know. That's a hard question.", next = "BACK", reply = "Two years I've been asking it, without an answer." },
      },
    },
    rules = {
      lines = { { id = "r_default", text = "Rule one, chalk your circle fresh every time, because old chalk is where things get out. Rule two, never summon tired, and rule three, if your demon is being agreeable, stop and ask yourself what it wants." } },
      choices = {
        { text = "What if it's agreeable and I can't tell why?", next = "rules2" },
        { text = "Fresh chalk, rested, suspicious. Understood.", next = "BACK", fx = { trait = { cautious = 1 } } },
      },
    },
    rules2 = {
      lines = {
        { id = "r2_imp", when = { pet = { family = "Imp" } }, text = "Then send it back and call it fresh, and see whether the new one is quite so pleasant. Your imp is listening to this, by the way, and it's not pleased with me." },
        { id = "r2_default", text = "Then send it back and call it fresh, and see whether the new one is quite so pleasant. Nine times in ten the cure is as dull as that, and the tenth time you'll be glad you did it." },
      },
      choices = { { text = "Back to my other questions.", next = "BACK" } },
    },
    gakin = {
      lines = { { id = "gk_default", text = "Not I, because I watch and I warn and that is the extent of it. You want Gakin the Darkbinder, who keeps to the cellar of a tavern called the Slaughtered Lamb in Stormwind's Mage Quarter, and he'll set you your first true binding.", fx = { learn = { "slaughtered_lamb" } } } },
      choices = {
        { text = "A tavern cellar in Stormwind?", next = "gakin2" },
        { text = "What sort of man is Gakin?", next = "gakin3" },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    gakin2 = {
      lines = { { id = "g2_default", text = "The humans hide their warlocks under a public house, and we hide ours behind a fishing pool, so nobody may sneer. Take the tram from Tinker Town, be polite to Gakin, and don't touch anything on his shelves." } },
      choices = { { text = "I'll keep my hands to myself.", next = "BACK" } },
    },
    gakin3 = {
      lines = { { id = "g3_default", text = "Exacting, and a little vain about it, and very good at what he does. He'll send you out into Elwynn for something a voidwalker needs before he lets you near his circle, so go with a full belly and a spare shard." } },
      choices = { { text = "A spare shard. I'll remember.", next = "BACK" } },
    },
    succubus = {
      lines = { { id = "su_default", text = "If Gakin's sent for you a second time, it'll be about the succubus, and I'd sooner give you my warning before he gives you his instructions. A voidwalker wants to be left alone, but a succubus wants to be wanted, and she'll find the soft place in you faster than you'll find it yourself." } },
      choices = {
        { text = "How do I guard against that?", next = "succubus2" },
        { text = "I'm not that easily charmed.", next = "BACK", reply = "Everybody says that the day before, and nobody says it the day after.", fx = { trait = { witty = 1 } } },
      },
    },
    succubus2 = {
      lines = { { id = "su2_default", text = "Keep a written note of every order you give her, and read it back at night. If you find you've been giving fewer orders and more explanations, send her back to the Nether for a week, and don't let her persuade you it's cruel." } },
      choices = { { text = "Orders, not explanations. Back to the rest.", next = "BACK", fx = { trait = { cautious = 1 } } } },
    },
    cabal = {
      lines = { { id = "cb_default", text = "You've been talking to Strahad Farsan in Ratchet, or to somebody who has. The Tome teaches the felhunter, and it was torn up and scattered on purpose, which tells you how much its last owners trusted their successors." } },
      choices = {
        { text = "Where are the pieces?", next = "cabal2" },
        { text = "Another time, then.", next = "BACK" },
      },
    },
    cabal2 = {
      lines = { { id = "cb2_default", text = "In more than one place, and I'll only point you at the nearest. Krom Stoutarm in the Library knows where a piece of it went, though he'll look at the floor for a good while before he admits it.", fx = { learn = { "tome_of_the_cabal" } } } },
      choices = { { text = "I'll ask him gently.", next = "BACK", fx = { trait = { discreet = 1 } } } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "Gnomeregan employed me as a boiler inspector, which is better training for this work than you'd suppose." } },
    slaughtered_lamb = { { id = "tp_lamb", text = "A tavern in Stormwind's Mage Quarter with a cellar full of warlocks. Ask for Gakin the Darkbinder." } },
    tome_of_the_cabal = { { id = "tp_tome", text = "The book that teaches the felhunter, torn up and scattered by people who didn't trust their heirs. Krom Stoutarm knows something about one piece." } },
    _none = { { id = "tp_none", text = "I've no data on that, and I don't speculate without data." } },
  },
}

-- Lissyphus Finespindle: light armor merchant, Military Ward.
P:NPC {
  key = "if_lissyphus", id = TODO_NPC("Lissyphus Finespindle"), name = "Lissyphus Finespindle", title = "Light Armor Merchant", gender = "female",
  bible = "bibles/missed_b.md", role = "vendor", tier = "service",
  communities = { "ironforge", "gnomeregan" }, temper = { "bright", "precise" }, values = { "craft", "good sense" },
  notices = { "class", "kit" },
  impression = {
    first = "Lissyphus Finespindle sells leather and cloth armour in the Military Ward, standing on a crate so she can see over her own counter. She measures customers by eye and announces the result before they've asked.",
    third = "{name} met Lissyphus Finespindle, a gnome who sells light armor in Ironforge's Military Ward.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Welcome back! I'd know your measurements in the dark by now, and I've been thinking about which leathers would suit you." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ah, the returning customer. Your measurements are on file, so you needn't stay long while I fetch something." },
    { id = "g_default", text = "Hello! You're a thirty-eight in the chest, or near enough, and I've leather and cloth to fit it if you don't mind something that bends." },
    { id = "g_back", when = { metBefore = true }, text = "Welcome back! You've lost a little off the waist since last time, which is what marching does." },
  },
  notice = {
    { id = "n_plate", cat = "kit", when = { class = { "WARRIOR", "PALADIN" } },
      text = "You clank when you walk, so I expect you're only passing through to the Craghelms. Do come back when your shoulders are tired of it." },
    { id = "n_rogue", cat = "class", when = { class = { "ROGUE", "HUNTER" } },
      text = "Now you look like someone who needs to move quietly. I oil all my leather so it doesn't creak, and I test each piece by sneaking up on the neighbours." },
  },
  start = "hello",
  nodes = {
    q4_hides = {
      lines = {
        { id = "q4_hides_l", text = "From Balthus Stoneflayer's students, mostly, for Balthus teaches skinning over at Finespindle's Leather Goods and won't let a torn hide out of his sight. His sister Bonnie collects for the war effort now, and between the two of them, the good leather in this city is spoken for before it's dry." },
      },
      choices = {
        { text = "So you compete with the war effort?", next = "q4_hides2" },
        { text = "Good leather costs good coin.", next = "BACK", reply = "Dear as anything, and the best leather goes to the war effort first. I buy what Bonnie turns down, so I've become very good at stitching around a scar." },
      },
    },
    q4_hides2 = {
      lines = {
        { id = "q4_hides2_l", text = "I try not to, which means I buy what Bonnie turns down, which means I've become very good at stitching around a scar. A hide with a scar on it has lived through something, I tell my customers, and so will you if you wear it." },
      },
      choices = {
        { text = "That's a good sales line.", next = "BACK", reply = "It's also true, which is the best kind of sales line." },
        { text = "I'll take the scarred one, then.", next = "BACK", reply = "Excellent choice. It's tougher, in my measured opinion.", fx = { affinity = 1 } },
      },
    },
    q4_size = {
      lines = {
        { id = "q4_size_l", text = "Hold still, and look at the door, and breathe normally. Hmm, medium in the chest, long in the arm, and you'll want the shoulders cut loose, because you carry your weight forward like someone who's always about to run." },
        { id = "q4_size_dw", when = { race = "Dwarf" }, text = "Hold still, and look at the door. Broad in the chest, short in the arm, and you'll want an extra hand of room at the waist, which is not a criticism, it's a dwarven measurement and a very common one." },
        { id = "q4_size_ne", when = { race = "NightElf" }, text = "Hold still, and look at the door, and goodness, you'll have to look down at it. Long everywhere, narrow at the waist, and I'll need the ladder for your collar, which is the third time this month." },
      },
      choices = {
        { text = "That's remarkably accurate.", next = "q4_size2" },
        { text = "I'm not sure I like being measured by eye.", next = "q4_size2" },
      },
    },
    q4_size2 = {
      lines = {
        { id = "q4_size2_l", text = "Nobody does, but everyone likes a jerkin that fits, and you can't have one without the other. I'm right about nine times in ten, and the tenth time I ask politely and pretend it was the light." },
      },
      choices = {
        { text = "Nine in ten is impressive.", next = "BACK", reply = "Kind of you. The tenth was the dwarf full of Thunderbrew." },
        { text = "Then I'll come back for a fitting.", next = "BACK", reply = "Do, and I'll have the crate ready to stand on." },
      },
    },
    w2_fit = {
      lines = {
        { id = "w2_fit_l0", text = "A tauren envoy, once, passing through on Alliance business, and he wanted leather. I had to stand on two crates and a ladder, and I used every hide in the shop and three borrowed from Fimble." },
      },
      choices = {
        { text = "A tauren in Ironforge?", next = "w2_fit_tauren" },
        { text = "And did it fit?", next = "BACK" },
      },
    },
    w2_fit_tauren = {
      lines = {
        { id = "w2_fit_tauren_l0", text = "With the Cenarion Circle, under a flag of peace, and very polite. He said it was the finest jerkin he'd ever owned and that he'd remember the little tailor. I've still got his measurements pinned up, just in case." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Lissyphus Finespindle, light armour, which in this ward makes me the only shop that isn't selling a hundredweight of steel. A soldier who can't run is only brave, I always say, and I sell the running kind." },
      },
      again = {
        { id = "h_again", text = "Was there something else? I've a jerkin to restitch, but it can wait." },
        { id = "h_again2", text = "Yes? Go on, I'm listening with at least one ear." },
        { id = "h_again_x0", when = { class = { "ROGUE", "HUNTER" } }, text = "Here again? Has the leather held up, or have you been crawling through something unpleasant?" },
      },
      choices = {
        { text = "Leather should be cured properly, even if it takes twice as long.", next = "BACK", reply = "Twice as long and three times as durable, which I can show you on a chart if you like.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Sell the green leather now. By the time it cracks, you're paid.", next = "BACK", reply = "And by the time it cracks, the buyer's in the Badlands without a jerkin, which is a terrible review.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Show me what you have.", next = "BUSINESS" },
        { text = "A gnome selling armor to dwarf soldiers?", next = "dwarves" },
        { text = "Light armor, in a ward full of plate?", next = "light" },
        { text = "How do you size people by eye?", next = "measure" },
        { text = "You made safety aprons in Gnomeregan?", next = "aprons" },
        { text = "Do you sell anything for night work?", next = "nightwork", when = { class = { "ROGUE", "HUNTER" } } },
        { text = "Why should a dwarf wear leather?", next = "BACK", when = { race = "Dwarf" }, reply = "You'll walk twice as far in it, and you'll still be standing when the plate-wearers sit down for a rest. Try a jerkin, and see." },
        { text = "Who's the hardest customer you've ever had to fit?", next = "w2_fit" },
        { text = "Where does your leather come from?", next = "q4_hides" },
        { text = "Go on, then. What size am I?", next = "q4_size" },
        { text = "Thank you, Lissyphus.", next = "END" },
      },
    },
    dwarves = {
      lines = { { id = "d_default", text = "They were doubtful for the first month, and then the scouts and riflemen worked out that I stock their sizes and the Craghelms only stock plate. Now the mountaineers send their recruits to me before the first snow patrol." } },
      choices = {
        { text = "What do the Craghelms make of you?", next = "dwarves2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    dwarves2 = {
      lines = { { id = "d2_default", text = "Olthran says leather is what you wear under real armour, and I say plate is what you wear when you've given up on dodging. We send each other customers all the same, because neither of us wants the other's stock." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    light = {
      lines = { { id = "l_default", text = "Seven percent, roughly: that's how much more swearing every extra pound costs over a mile. I worked it out afterwards, having carried my whole workshop out of Gnomeregan on my back." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    measure = {
      lines = { { id = "xmeasure_default", text = "Practice, mostly, and a good deal of staring. I measured every engineer in my old workshop for their aprons, and after the first few hundred I could do it while they were walking past." } },
      choices = {
        { text = "Have you ever been wrong?", next = "wrong" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    wrong = {
      lines = { { id = "xwrong_default", text = "Once, on a dwarf who'd been at the Thunderbrew all night, and I'm still not sure if it was his chest or the ale. I've learned to ask now, politely, before I start pinning." } },
      choices = {
        { text = "How do you compete with the Craghelms?", next = "rivals" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    rivals = {
      lines = { { id = "xrivals_default", text = "Quality, mostly, though a dwarf down the ward tells me I ought to undercut them till they're selling at a loss. It works for some merchants, but it doesn't feel right to me. What would you do?" } },
      choices = {
        { text = "Compete on quality. Tricks win nothing lasting.", next = "BACK", reply = "That's my thinking too, and the scouts keep coming back, so it must work.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "Undercut them. Trade's a battle, and you want to win.", next = "BACK", reply = "Hmm, maybe. Olthran would never forgive me, but he'd never forgive me anyway.", fx = { align = { honor = -1 } } },
      },
    },
    aprons = {
      lines = { { id = "xaprons_default", text = "Leather and treated canvas, double-stitched and fireproofed, because engineering is mostly a matter of what happens when something goes wrong. Armour is the same idea, only the accidents are on purpose." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    nightwork = {
      lines = { { id = "xnightwork_default", text = "Soft-soled boots and dark leather, oiled so it won't creak, and I won't ask what you'll be doing in them. A gnome who's spent her life in workshops knows the value of not making noise." } },
      choices = { { text = "I appreciate your discretion.", next = "BACK", reply = "Discretion costs nothing, and it's good for business." } },
    },
  },
  topics = {
    gnomeregan = { { id = "tp_xgnomeregan", text = "I carried my whole workshop out of Gnomeregan on my back. It's why I sell light armour now." } },
    military_ward = { { id = "tp_xmilitary_ward", text = "Mine's the only shop in the Military Ward that isn't selling a hundredweight of steel, and I like it that way." } },
    background = { { id = "tp_bg", text = "I made safety aprons for the workshops back home. Armour is the same idea, only the accidents are on purpose." } },
    _none = { { id = "tp_none", text = "I couldn't tell you, I'm afraid. If it doesn't have a seam, I haven't studied it." } },
  },
}

-- Lyon Mountainheart: a dwarf who reads in the Library, Hall of Explorers.
P:NPC {
  key = "if_lyon", id = TODO_NPC("Lyon Mountainheart"), name = "Lyon Mountainheart", gender = "male",
  bible = "bibles/missed_b.md", role = "scholar", tier = "service",
  communities = { "ironforge" }, temper = { "thoughtful", "kindly" }, values = { "history", "patience" },
  notices = { "lore", "race" },
  impression = {
    first = "Lyon Mountainheart stands at a reading desk in the Library with three books open at once and a cold mug at his elbow. He looks up slowly, like a dwarf surfacing from a very deep shaft.",
    third = "{name} met Lyon Mountainheart, a dwarf scholar who reads in the Library at Ironforge.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, it's yourself! Sit a moment, for I've come across a passage about the titans I've been dyin' tae share wi' someone." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Hm? Oh, it's you. I'll go back tae my book, if ye dinnae mind, an' ye can go back tae whatever it is ye do." },
    { id = "g_default", text = "Hm? Oh, good day tae ye. Forgive me, I was three hundred years away, an' it takes a moment tae climb back." },
    { id = "g_back", when = { metBefore = true }, text = "Ah, it's yourself again. I'm on the same page as when ye left, I'm ashamed tae say." },
  },
  notice = {
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "Which clan are ye, {g:lad|lass}? Never mind, ye needn't say, but I've a shelf here on every hold in Khaz Modan if ye're ever curious about yer own clan." },
    { id = "n_mage", cat = "lore", when = { class = "MAGE" },
      text = "A mage in the Library, an' I'd guess ye read faster than I do. Leave some o' the books for the rest of us." },
  },
  start = "hello",
  nodes = {
    q4_thorius = {
      lines = {
        { id = "q4_thorius_l", text = "Kind, an' tired, an' forever lookin' at the door for a letter from his brother Dorius, who's off diggin' in the Searing Gorge after somethin' called the Suntara Stones. Thorius keeps the museum here like a garden, an' I think it's the only thing that stops him worryin'." },
      },
      choices = {
        { text = "Has Dorius written lately?", next = "q4_thorius2" },
        { text = "The Searing Gorge is dangerous ground.", next = "BACK", reply = "Aye, that it is, an' Thorius has started readin' Dorius's old letters again, which is never a good sign. If ye're ever down that way, ask after his diggers for him." },
      },
    },
    q4_thorius2 = {
      lines = {
        { id = "q4_thorius2_l", text = "No' for a good while, an' Thorius has started readin' the old letters again, which is never a good sign in a dwarf. If ye're ever down in the Gorge, ask after Dorius's diggers for him, for he'll no' ask anyone himself." },
      },
      choices = {
        { text = "I'll ask, if I go that way.", next = "BACK", reply = "Thank ye. He'd never say so, but it would mean the world.", fx = { affinity = 1 } },
        { text = "Maybe no news is good news.", next = "BACK", reply = "Maybe. That's what I tell him, an' he looks at me like I'm a book wi' the last page torn out." },
      },
    },
    q4_mug = {
      lines = {
        { id = "q4_mug_l", text = "Never, an' it's no' ale, before ye ask, for the curators would have my beard for bringin' ale near the books. It's tea, an' I pour it every mornin' an' forget it every mornin', an' by noon it's as cold as Dun Morogh." },
      },
      choices = {
        { text = "Why pour it at all, then?", next = "q4_mug2" },
        { text = "Tea, in Ironforge? Scandalous.", next = "BACK", reply = "Scandalous, aye, an' I've had forty years o' Senate mornings tae get used tae the looks. A dwarf needs somethin' in his hand while the thanes argue." },
      },
    },
    q4_mug2 = {
      lines = {
        { id = "q4_mug2_l", text = "Habit, from forty years o' Senate mornings, when ye needed somethin' in yer hand while the thanes argued. The mug reminds me there's a world outside the page, an' the cold tea reminds me how long I've been away from it." },
      },
      choices = {
        { text = "A good reminder to keep.", next = "BACK", reply = "Aye. I'll keep forgettin' it, an' it'll keep remindin' me." },
        { text = "Drink it warm once, for a change.", next = "BACK", reply = "Ha! Maybe tomorrow. I say that every day." },
      },
    },
    w2_surprise = {
      lines = {
        { id = "w2_surprise_l0", text = "A note in the margin of a Senate record from three hundred years back, in a clerk's hand: \"Thane Gorrum fell asleep again.\" The whole record's a dry account o' a tax dispute, an' that one line made the clerk come alive for me." },
      },
      choices = {
        { text = "Did you find more of his notes?", next = "w2_surprise_more" },
        { text = "History is full of sleeping thanes.", next = "BACK" },
      },
    },
    w2_surprise_more = {
      lines = {
        { id = "w2_surprise_more_l0", text = "Forty-one, over twenty years o' records. He was funny, an' bored, an' fond o' a lass in the kitchens. I've come tae think o' him as a friend, an' I clerked forty years myself, so I've left a few notes o' my own for whoever comes after." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Lyon Mountainheart. I'm no' a prospector nor a curator, only a dwarf who likes tae know how things came tae be, an' the League is good enough tae let me stand here an' find out." },
      },
      again = {
        { id = "h_again", text = "Tell me what ye'd like tae know, an' I'll find ye the book for it." },
        { id = "h_again2", text = "Those books will keep a while yet." },
        { id = "h_again_x0", when = { race = "Dwarf" }, text = "Hullo, {g:lad|lass}! Have ye found out which clan ye're from yet?" },
      },
      choices = {
        { text = "What are you reading?", next = "reading" },
        { text = "The Library seems busier than a dig site.", next = "library" },
        { text = "You clerked for the Senate for forty years?", next = "senate" },
        { text = "What do you know of Uldaman?", next = "uldaman" },
        { text = "Which clan keeps the oldest records?", next = "clans", when = { race = "Dwarf" } },
        { text = "Do you read any arcane works?", next = "BACK", when = { class = "MAGE" }, reply = "A few, though I'll confess I mostly look at the pictures. The script makes my eyes water, an' I've no' the patience for footnotes." },
        { text = "What's the most surprising thing you've found in a book?", next = "w2_surprise" },
        { text = "What's Curator Thorius like to work beside?", next = "q4_thorius" },
        { text = "Do you ever finish that mug before it goes cold?", next = "q4_mug" },
        { text = "I'll leave you to your books.", next = "END" },
      },
    },
    reading = {
      lines = { { id = "r_default", text = "Three accounts o' the War of the Three Hammers, an' no two o' them agree on who struck first. A Bronzebeard wrote one, a Wildhammer another, an' the third was copied from a Dark Iron stone, which is the one I trust least an' learn most from.", fx = { learn = { "three_hammers" } } } },
      choices = {
        { text = "You learn most from the account you trust least?", next = "reading2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    reading2 = {
      lines = { { id = "r2_default", text = "Look at what the Dark Iron account leaves out: it never once mentions how Thaurissan's summonin' ended, an' that silence is louder than a page o' boastin'. A liar still tells ye what he's ashamed of." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    library = {
      lines = { { id = "l_default", text = "It always is when the passes are snowed in, for every prospector home from the field comes tae argue over his findin's. Curator Thorius keeps the peace, an' Mae Paledust keeps the books from walkin' out the door under somebody's cloak." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    senate = {
      lines = { { id = "xsenate_default", text = "Aye, forty years o' writin' down what other dwarves said, an' most o' it was the same argument wearin' a different beard. Still, I saw how this kingdom works from the inside, which few get tae see." } },
      choices = {
        { text = "What did the minutes leave out?", next = "minutes" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    minutes = {
      narr = "He closes one of the books, carefully, with a finger left in to keep the page.",
      lines = { { id = "xminutes_default", text = "The shouting, mostly, an' the votes that were decided in the tavern the night before. The Senate's minutes make it look orderly, but there were days when it took three guards tae keep two senators apart." } },
      choices = {
        { text = "Does King Magni heed the Senate?", next = "magni" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    magni = {
      lines = { { id = "xmagni_default", text = "Most days, an' when he doesnae, the Senate grumbles an' the city carries on. Some say the Senate should bind the king, an' some say a king should rule as his gut tells him. Where do ye stand?" } },
      choices = {
        { text = "The Senate's law should bind the king.", next = "BACK", reply = "A clerk's view, an' I mean that kindly. I wrote down a great many laws, an' I'd like tae think they mattered.", fx = { align = { order = 1 } } },
        { text = "Let Magni rule. A king shouldn't wait on talkers.", next = "BACK", reply = "Ye'd have been popular in the taverns, if no' in the chamber. Magni would like ye, I think.", fx = { align = { order = -1 }, affinity = 1 } },
      },
    },
    uldaman = {
      lines = { { id = "xuldaman_default", text = "It's a titan vault out in the Badlands, an' the League has been diggin' at it for years. The prospectors tell me it's full o' troggs an' Dark Irons, which is a fine reason tae read about it from here." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    clans = {
      lines = { { id = "xclans_default", text = "The Bronzebeards, by right o' rule, but the oldest scrolls I've seen came from a minor hold out by the Thandol Span. Most clans keep their histories in their heads an' their songs, an' that's a sore trial tae a librarian." } },
      choices = { { text = "Maybe someone should write them down.", next = "BACK", reply = "Aye, an' I'm too old an' too slow for it. Perhaps ye'll do it, {g:lad|lass}." } },
    },
  },
  topics = {
    magni = { { id = "tp_xmagni", text = "King Magni listens tae the Senate when it suits him, an' tae his own gut the rest o' the time. It's served us well enough." } },
    uldaman = { { id = "tp_xuldaman", text = "The League's titan vault in the Badlands. I've read every report on it, an' I'll never set foot there." } },
    explorers_league = { { id = "tp_xexplorers_league", text = "The League keeps me in books, an' I keep them in criticism. It's a fair trade." } },
    background = { { id = "tp_bg", text = "Forty years I clerked for the Senate, an' when I retired I came here tae read what the minutes left out." } },
    three_hammers = { { id = "tp_th", text = "Bronzebeard, Wildhammer an' Dark Iron fought for this mountain after old King Anvilmar died. We won, an' we've been payin' for it since." } },
    _none = { { id = "tp_none", text = "I've no' come tae that chapter yet, I fear. Ask the librarian, for she's read further than I have." } },
  },
}

-- Maeva Snowbraid: robe merchant, Maeva's Mystical Apparel, Mystic Ward.
P:NPC {
  key = "if_maeva", id = TODO_NPC("Maeva Snowbraid"), name = "Maeva Snowbraid", title = "Robe Merchant", gender = "female",
  bible = "bibles/missed_b.md", role = "vendor", tier = "service",
  communities = { "ironforge" }, temper = { "warm", "frank" }, values = { "craft", "family" },
  notices = { "class" },
  impression = {
    first = "Maeva Snowbraid keeps Maeva's Mystical Apparel in the Mystic Ward, where the robes hang in rows by colour and every one has deeper pockets than it looks. She has a white braid down to her belt and an eye that sizes a customer in one pass.",
    third = "{name} met Maeva Snowbraid, who sells robes at Maeva's Mystical Apparel in Ironforge.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Hello again, dear! Ye're one o' the few who brings my robes back wi' the sleeves still on, an' I do love ye for it." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "I'll sell ye a robe, dear, since I'd no' see anyone freeze. But I'll no' be pretendin' we're friends." },
    { id = "g_default", text = "Come in out o' the draught, dear. Robes for priests an' mages an' anyone else who'd sooner be comfortable than armoured." },
    { id = "g_back", when = { metBefore = true }, text = "Hello again, dear. Has it held up, or did ye go an' set fire tae the sleeves like the rest o' them?" },
  },
  notice = {
    { id = "n_caster", cat = "class", when = { class = { "MAGE", "PRIEST", "WARLOCK" } },
      text = "Now there's someone who'll appreciate a proper robe. Turn round an' let me see how that one hangs, for I can tell from here it was cut for someone taller." },
    { id = "n_plate", cat = "class", when = { class = { "WARRIOR", "PALADIN" } },
      text = "Ye'll no' fit a robe over all that iron, dear, but ye're welcome tae look. Even a soldier needs somethin' soft for the feast days." },
  },
  start = "hello",
  nodes = {
    q4_silk = {
      lines = {
        { id = "q4_silk_l", text = "Does she now? Well, she's right, an' I'll no' be ashamed of it. Silk takes an enchantment better than wool, an' it moves when a mage moves, an' a caster who feels grand in her robe casts like she means it, which Ingrys calls nonsense an' I call experience." },
      },
      choices = {
        { text = "Who's right, then?", next = "q4_silk2" },
        { text = "Confidence does matter in a fight.", next = "BACK", reply = "Oh, it matters, dear, though Ingrys would tell ye warm fingers matter more. My silk on the outside an' her wool on the inside, an' the Mystic Ward gets both." },
      },
    },
    q4_silk2 = {
      lines = {
        { id = "q4_silk2_l", text = "Both of us, dear, which is why she's worked beside me all these years. My silk on the outside an' her wool on the inside, an' the mages o' the Mystic Ward go out warm an' bonny both, an' come back wi' fewer frostbitten fingers than any shop in the city." },
      },
      choices = {
        { text = "A good partnership.", next = "BACK", reply = "The best. Dinnae tell her I said so, she'll want a raise." },
        { text = "Silk outside, wool inside. I'll remember.", next = "BACK", reply = "Good, dear. That's the whole secret, in one sentence.", fx = { affinity = 1 } },
      },
    },
    q4_colour = {
      lines = {
        { id = "q4_colour_l", text = "Whatever they tell ye, casters choose by colour first an' cut second. Priests go for white an' cream, mages for blue an' violet, an' the warlocks always drift tae the black end an' pretend they're only lookin'." },
      },
      choices = {
        { text = "And what does that tell you about them?", next = "q4_colour2" },
        { text = "What colour would you put me in?", next = "q4_colour2" },
      },
    },
    q4_colour2 = {
      lines = {
        { id = "q4_colour2_l", text = "That everyone wants tae look like what they think they are, dear, which is a kind o' prayer in itself. I've dressed shy priests in bold red an' watched them stand taller, so I always tell folk tae try one colour they'd never choose." },
        { id = "q4_colour2_wl", when = { class = "WARLOCK" }, text = "That everyone wants tae look like what they think they are, dear, an' ye're already lookin' at the black end, I see. Try somethin' deep green for once, an' see whether the folk in the Mystic Ward still step aside for ye." },
      },
      choices = {
        { text = "I'll try something unexpected.", next = "BACK", reply = "Good. Ye'll surprise yerself, an' that's worth the coin." },
        { text = "I'll stick to what I know.", next = "BACK", reply = "Suit yerself, dear. Most do, an' they look very nice in it." },
      },
    },
    w2_mend = {
      lines = {
        { id = "w2_mend_l0", text = "Scorched cuffs, dear, from the mages, an' muddy hems from the priests who will kneel in the road. Warlocks bring me singed collars an' never say how, an' I never ask. They tip well." },
      },
      choices = {
        { text = "Do they all burn their cuffs?", next = "w2_mend_cuffs" },
        { text = "You must know every caster in the ward.", next = "BACK" },
      },
    },
    w2_mend_cuffs = {
      lines = {
        { id = "w2_mend_cuffs_l0", text = "Every young mage, aye, for they point wi' their whole arm. I've started linin' the cuffs wi' a thread that doesnae catch, an' I tell them it's enchanted. It isnae, but they point more careful, thinkin' it's precious." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Maeva Snowbraid, an' the shop's my own, name over the door an' all. The priests o' the Hall of Mysteries are my best customers, an' the mages are my most frequent, because the mages keep scorchin' theirs." },
      },
      again = {
        { id = "h_again", text = "Can I do anything more for ye, dear?" },
        { id = "h_again2", text = "It's only a hem I'm pinnin', so ask away." },
        { id = "h_again_x0", when = { class = { "MAGE", "PRIEST" } }, text = "Back again, dear? Let me see how the sleeves are holdin' up." },
      },
      choices = {
        { text = "A robe's price should match the work, not the buyer's purse.", next = "BACK", reply = "That's how I've always kept the shop, dear, whether it's a priest or a prince at the counter.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Charge the mages double. They've more gold than sense anyway.", next = "BACK", reply = "They've more gold than sense, aye, but I've more sense than that, dear.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Show me your robes.", next = "BUSINESS" },
        { text = "What makes a good robe?", next = "robe" },
        { text = "Is Poranna Snowbraid a relation of yours?", next = "poranna" },
        { text = "Your brothers were miners, you said?", next = "brothers" },
        { text = "Do you sell to warlocks?", next = "warlocks" },
        { text = "Could you add pockets to my robe?", next = "pockets", when = { class = { "MAGE", "PRIEST", "WARLOCK" } } },
        { text = "Do you cut robes for gnomes?", next = "BACK", when = { race = "Gnome" }, reply = "Of course, dear, an' I've a whole rail for the wee folk now. The mages from Tinker Town keep me busy wi' their hems." },
        { text = "What's the most common thing casters bring back to mend?", next = "w2_mend" },
        { text = "Ingrys says you love silk a bit too much.", next = "q4_silk" },
        { text = "Do casters really choose robes by colour?", next = "q4_colour" },
        { text = "Good day, Maeva.", next = "END" },
      },
    },
    robe = {
      lines = { { id = "r_default", text = "Pockets, dear, an' more o' them than ye think ye need. After that it's a hem that clears the ground by two fingers, for I've seen a mage trip on his own skirts in the middle of a spell, an' the wall still has the mark." } },
      choices = {
        { text = "What do priests ask for?", next = "robe2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    robe2 = {
      lines = { { id = "r2_default", text = "Somethin' plain that doesnae show the blood, bless them, for they're forever kneelin' beside the wounded. High Priest Rohan has worn the same cut for thirty years, an' I've stopped tryin' tae talk him intae a bit o' trim." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    poranna = {
      lines = { { id = "p_default", text = "She's kin, aye, an' she keeps the tailorin' supplies at Stonebrow's by the Great Forge. I buy my thread from her an' she tells me I'm overchargin' for my robes, an' that's how Snowbraids show affection." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    brothers = {
      lines = { { id = "xbrothers_default", text = "Four o' them, an' every one came home wi' his shirt torn tae ribbons. I was mendin' them before I could read, an' I swore I'd make somethin' that didnae smell o' rock dust one day." } },
      choices = {
        { text = "Are they still mining?", next = "still" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    still = {
      lines = { { id = "xstill_default", text = "Two are, out by Thelsamar in Loch Modan, an' one went tae the Wetlands wi' the Explorers' League an' writes when he remembers. The youngest stayed home, an' he's a cook now, bless him." } },
      choices = {
        { text = "Do they write often?", next = "letters" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    letters = {
      narr = "She smooths a hem that doesn't need smoothing.",
      lines = { { id = "xletters_default", text = "No' often enough, an' when they do it's all about the rock they found. I keep every letter in a drawer, an' I'll tell ye a secret: I read them aloud tae the robes, for company." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    warlocks = {
      lines = { { id = "xwarlocks_default", text = "I sell tae anyone wi' coin, dear, an' some in the Mystic Ward think I shouldnae. The priests say a robe for a demon-caller is a robe for the enemy, an' I say cloth is cloth. What would ye do?" } },
      choices = {
        { text = "Cloth is cloth. Sell to anyone who pays.", next = "BACK", reply = "That's my view, an' I'll keep it. A warlock still needs a hem that clears the ground.", fx = { align = { light = -1 } } },
        { text = "Turn them away. Demons are no customer.", next = "BACK", reply = "Ye sound like the priests, dear. Maybe they're right, but I've never had a warlock skip a bill.", fx = { align = { light = 1 } } },
      },
    },
    pockets = {
      lines = { { id = "xpockets_default", text = "I'd want tae see it first, dear, for I'll no' cut intae somethin' I didnae make wi'out lookin' at the seams. But if it's yer robe an' ye want pockets, I'd say three on the left an' two on the right." } },
      choices = { { text = "Why more on the left?", next = "BACK", reply = "Ye cast wi' yer right, I'd wager. Ye'll want the left free for reagents, dear." } },
    },
  },
  topics = {
    hall_of_mysteries = { { id = "tp_xhall_of_mysteries", text = "The priests in the Hall of Mysteries are my best customers. They're forever kneelin', so the knees wear first." } },
    holy_light = { { id = "tp_xholy_light", text = "Devout? No' me, dear, but I've dressed enough priests tae know the Light makes folk kinder." } },
    background = { { id = "tp_bg", text = "I learned tae sew mendin' my brothers' minin' shirts, an' robes are a good deal more pleasant tae handle." } },
    _none = { { id = "tp_none", text = "I couldnae say, dear. Ask one o' the priests in the Hall, for they know more than a seamstress does." } },
  },
}

-- Mangorn Flinthammer: heavy armor merchant in the Commons. Stands with Raena.
P:NPC {
  key = "if_mangorn", id = TODO_NPC("Mangorn Flinthammer"), name = "Mangorn Flinthammer", title = "Heavy Armor Merchant", gender = "male",
  bible = "bibles/missed_b.md", role = "vendor", tier = "service",
  communities = { "ironforge" }, temper = { "gruff", "steady" }, values = { "craft", "family" },
  notices = { "class", "kit" },
  impression = {
    first = "Mangorn Flinthammer sells mail and plate in the Commons, and he raps each breastplate with his knuckles to let the customer hear it ring. He is a broad, slow-spoken dwarf who looks at his wife before he names a price.",
    third = "{name} met Mangorn Flinthammer, who sells heavy armor in the Commons of Ironforge.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ye're back, an' ye clank proper now! Come in, friend, for Raena's no' the only one in this family who likes ye." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "The plate's for sale, same as always. I'll frown at ye no more than I frown at anyone, an' that's the best ye'll get." },
    { id = "g_default", text = "Welcome, friend. Mail an' plate on my side, an' if ye want somethin' lighter, Raena has the leather an' cloth." },
    { id = "g_back", when = { metBefore = true }, text = "Ye're back, an' still in one piece, so the armour's doin' its work." },
  },
  notice = {
    { id = "n_heavy", cat = "kit", when = { class = { "WARRIOR", "PALADIN" } },
      text = "That pauldron's sittin' low on the left, {class}. Somebody's hit ye there more than once, an' the strap's stretched." },
    { id = "n_green", cat = "class", when = { maxLevel = 10 },
      text = "First trip tae the city, is it? Don't buy more steel than ye can carry up the hill tae Kharanos, for I've seen lads try." },
  },
  start = "hello",
  nodes = {
    q4_bromiir = {
      lines = {
        { id = "q4_bromiir_l", text = "Aye, an' he'll tell ye he does it louder, which is a lie. Bromiir learned it from Thorgrum Flintbeard an' I learned it from my grandfather, an' we've argued for twenty years about whose knock came first an' who stole it from whom." },
      },
      choices = {
        { text = "Who did steal it?", next = "q4_bromiir2" },
        { text = "Two rival knocks. That's very dwarven.", next = "BACK", reply = "Very dwarven, an' we're proud o' it. Likely we both got it from some older smith whose name nobody kept, which we agreed on last winter an' forgot by mornin'." },
      },
    },
    q4_bromiir2 = {
      lines = {
        { id = "q4_bromiir2_l", text = "Raena says my grandfather an' Thorgrum drank together every feast day, an' likely they both got it from some older smith whose name nobody kept. Bromiir an' I agreed on that last winter, over three ales, an' then went back tae arguin' in the mornin'." },
      },
      choices = {
        { text = "The argument's the real tradition.", next = "BACK", reply = "Aye, it is. It's kept us both honest, an' loud." },
        { text = "I'll judge whose knock is louder.", next = "BACK", reply = "Then come back on a quiet day, an' bring cotton for yer ears." },
      },
    },
    q4_knock = {
      lines = {
        { id = "q4_knock_l", text = "Stand still, then. Hm. Hear that? It's ringin', but there's a wee flat note under it, which means somethin's loose at the back, a strap or a rivet that's tired o' its job." },
        { id = "q4_knock_cl", when = { class = { "MAGE", "PRIEST", "WARLOCK" } }, text = "Stand still, then. Hm. That's cloth, so there's naethin' tae ring, an' I'm knockin' on ye for nothin' but the habit of it. Ye might think about a leather jerkin from Raena, for a trogg's club doesnae care about yer spells." },
      },
      choices = {
        { text = "What should I do about it?", next = "q4_knock2" },
        { text = "It's held up well enough so far.", next = "q4_knock2" },
      },
    },
    q4_knock2 = {
      lines = {
        { id = "q4_knock2_l", text = "Have it seen tae before the next long road, by me or any smith at the Great Forge, an' dinnae wait for it tae fail, for armour always fails at the worst moment. That's the one rule my grandfather said twice." },
      },
      choices = {
        { text = "I'll get it looked at.", next = "BACK", reply = "Good. An' come back so I can hear it ring true." },
        { text = "You just want the business.", next = "BACK", reply = "Aye, I do. But I'd rather ye came back alive tae give it me." },
      },
    },
    w2_grand = {
      lines = {
        { id = "w2_grand_l0", text = "That a breastplate's no' finished when it's shaped, but when it's been struck. He'd hit every piece wi' a war hammer before it left the shop, an' if it dented, he'd melt it an' start again." },
      },
      choices = {
        { text = "Do you still do that?", next = "w2_grand_still" },
        { text = "A harsh test.", next = "BACK" },
      },
    },
    w2_grand_still = {
      lines = {
        { id = "w2_grand_still_l0", text = "Every piece, wi' his own hammer. Raena says the noise frightens the customers. I say a customer who flinches at the test will thank me when the orc's axe comes down." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Mangorn Flinthammer, an' I sell armour that turns a blade, right here by the gates where every recruit passes on the way in. My wife Raena has the other half o' the shop an' the better half o' the wits." },
      },
      again = {
        { id = "h_again", text = "Aye, what else?" },
        { id = "h_again2", text = "Think on it, an' I'll knock on a breastplate while ye do." },
        { id = "h_again_x0", when = { class = { "WARRIOR", "PALADIN" } }, text = "Step up, {class}, an' let me hear the plate ring." },
      },
      choices = {
        { text = "A smith should stand behind every piece he sells.", next = "BACK", reply = "Aye, an' I'll stand behind mine till my beard's white, an' it's gettin' there.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Once it's sold, the dents are the buyer's problem.", next = "BACK", reply = "Raena would clout ye for that, an' I'd hold her shawl while she did it.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Show me your armor.", next = "BUSINESS" },
        { text = "I'd have expected you in the Military Ward, not the Commons.", next = "commons" },
        { text = "You and Raena split the shop between you.", next = "raena" },
        { text = "Five generations of Flinthammers?", next = "gens" },
        { text = "What's the traffic like at the gates?", next = "gates" },
        { text = "My pauldron strap has stretched.", next = "strap", when = { class = { "WARRIOR", "PALADIN" } } },
        { text = "Do you have plate in my size?", next = "BACK", when = { race = "Gnome" }, reply = "A few pieces, aye, but plate on a gnome is a heavy thing. Raena's leather might suit ye better, friend." },
        { text = "What did your grandfather teach you about armour?", next = "w2_grand" },
        { text = "Bromiir Ormsen raps his breastplates too.", next = "q4_bromiir" },
        { text = "Knock on my armour, then. How does it ring?", next = "q4_knock" },
        { text = "Good day, Mangorn.", next = "END" },
      },
    },
    commons = {
      lines = { { id = "c_default", text = "Picture a {g:lad|lass} walkin' in from Coldridge wi' a wooden shield an' a brave face. The first thing they see is us. The soldiers in the Military Ward already have their kit, an' the ones comin' through the gates don't." } },
      choices = {
        { text = "What do you tell the new ones?", next = "commons2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    commons2 = {
      lines = { { id = "c2_default", text = "Tae buy the helmet first an' the fancy shoulders last, for a trogg's club comes down on the head an' doesnae care how ye look. Most o' them buy the shoulders anyway, an' come back for the helmet wi' a bandage on." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    raena = {
      lines = { { id = "r_default", text = "Aye, an' it's kept the peace for a good many years. I thought leather was for boots when I married her, an' she's sold more o' it tae hunters an' scouts than I've sold plate, so I've learned tae hold my tongue." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    gens = {
      lines = { { id = "xgens_default", text = "Aye, an' every one o' them fitted armour for this city. My grandfather made mail for the dwarves who held the passes in the Second War, an' his father taught him on the same anvil." } },
      choices = {
        { text = "Did the Horde ever reach the gates?", next = "horde" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    horde = {
      narr = "He raps a breastplate once with his knuckles and listens to it ring.",
      lines = { { id = "xhorde_default", text = "They reached the foot o' the mountain, but they never got through the gates, an' my grandfather was proud o' that till his last day. He said a hundred thousand orcs couldnae get past good dwarven steel." } },
      choices = {
        { text = "And now there are free orcs again, in Kalimdor.", next = "orcs" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    orcs = {
      lines = { { id = "xorcs_default", text = "So I hear, under a new warchief who says they've changed. Some say they should have stayed in the camps, an' some say they deserve the chance tae prove it. I've no' made up my mind. Have ye?" } },
      choices = {
        { text = "They deserve a chance to prove themselves.", next = "BACK", reply = "Aye, maybe. I'd want tae see it wi' my own eyes, mind, an' I'd want a good breastplate while I looked.", fx = { align = { light = 1 } } },
        { text = "They should have stayed in the camps.", next = "BACK", reply = "Many in this city would cheer that. I'll keep sellin' armour, either way.", fx = { align = { light = -1 } } },
      },
    },
    gates = {
      lines = { { id = "xgates_default", text = "Recruits up from Dun Morogh, refugees from Gnomeregan, an' humans off the tram who stare at the ceiling. They all need somethin' tae wear, an' most o' them need it before they know they do." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    strap = {
      lines = { { id = "xstrap_default", text = "Aye, I noticed. Take it tae a smith at the Great Forge an' have them put a new strap on it, for a stretched strap means the plate shifts, an' a shiftin' plate is no' doin' its work." } },
      choices = { { text = "I'll see to it.", next = "BACK", reply = "Do, {class}. I'd sooner ye came back for new armour than no' at all." } },
    },
  },
  topics = {
    second_war = { { id = "tp_xsecond_war", text = "My grandfather made mail for the dwarves who held the passes. The Horde never got through the gates." } },
    hall_of_arms = { { id = "tp_xhall_of_arms", text = "The Hall of Arms trains them, an' then they come down tae the Commons lookin' for armour. I see every recruit twice." } },
    background = { { id = "tp_bg", text = "Flinthammers have fitted armour in Ironforge for five generations, an' I was hammerin' rivets before I could grow a beard." } },
    _none = { { id = "tp_none", text = "I dinnae ken, friend. Ask Raena, for she hears all the talk at the gates." } },
  },
}

-- Raena Flinthammer: light armor merchant in the Commons. Stands with Mangorn.
P:NPC {
  key = "if_raena", id = TODO_NPC("Raena Flinthammer"), name = "Raena Flinthammer", title = "Light Armor Merchant", gender = "female",
  bible = "bibles/missed_b.md", role = "vendor", tier = "service",
  communities = { "ironforge" }, temper = { "quick", "cheerful" }, values = { "family", "good sense" },
  notices = { "class" },
  impression = {
    first = "Raena Flinthammer sells leather and cloth armour in the Commons, across the shop from her husband's plate. She talks twice as fast as he does and seems to know the business of everyone who has come through the gates this week.",
    third = "{name} met Raena Flinthammer, who sells light armor in the Commons of Ironforge.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "There ye are again, dear! I've won another pint off Mangorn, for I told him ye'd be back before the week was out." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's yerself. I'll sell ye leather, dear, but I'll no' be makin' bets on ye wi' Mangorn any more." },
    { id = "g_default", text = "Hello, dear! Leather an' cloth on this side, an' ye can ignore my husband frownin' at ye, for he frowns at everyone who doesnae clank." },
    { id = "g_back", when = { metBefore = true }, text = "There ye are again! I told Mangorn ye'd be back, an' he owes me a pint." },
  },
  notice = {
    { id = "n_hunter", cat = "class", when = { class = { "HUNTER", "ROGUE" } },
      text = "Ye walk soft, I see, so ye'll be one o' mine. Come an' feel this hide, for it came off a Dun Morogh bear an' it'll outlast ye." },
    { id = "n_cloth", cat = "class", when = { class = { "MAGE", "PRIEST" } },
      text = "Ye'll want the cloth, dear, an' I've some fine wool in. Maeva in the Mystic Ward has the grand robes, but mine'll keep ye warm on the road." },
  },
  start = "hello",
  nodes = {
    q4_gossip = {
      lines = {
        { id = "q4_gossip_l", text = "Ha! Cheeky, but fair. Gwenna Firebrew at the Stonefire, for every traveller who comes through the tram tells her his whole life over a pint, an' then she tells me over the counter, an' between us there's no' a secret in the Commons that lasts past supper." },
      },
      choices = {
        { text = "Do you ever keep anything to yourself?", next = "q4_gossip2" },
        { text = "Remind me never to tell you a secret.", next = "BACK", reply = "Tell me one an' see, for I keep the ones that matter. A good blether shares what folk would want shared, an' keeps the rest." },
      },
    },
    q4_gossip2 = {
      lines = {
        { id = "q4_gossip2_l", text = "Aye, the ones that matter, an' that's the trick. A good blether shares what folk would want shared, an' keeps the rest, an' Gwenna an' I have kept more than we've told, though ye'd never believe it from the noise." },
      },
      choices = {
        { text = "I believe you.", next = "BACK", reply = "Then ye're one o' the few, dear, an' I'll keep that tae myself." },
        { text = "I'm not sure I do.", next = "BACK", reply = "Good. Ye're a sensible one, then." },
      },
    },
    q4_scouts = {
      lines = {
        { id = "q4_scouts_l", text = "Soft boots an' oiled leather that doesnae creak, for a scout who creaks is a scout who's found, an' gloves wi' the fingertips cut so they can feel a bowstring. The hunters want it all in colours that disappear on a snowfield, which is harder than ye'd think." },
      },
      choices = {
        { text = "I'm a hunter. What would you put me in?", next = "q4_scouts2_g", when = { class = "HUNTER" } },
        { text = "How do you dye leather to match snow?", next = "q4_scouts2" },
      },
    },
    q4_scouts2 = {
      lines = {
        { id = "q4_scouts2_l", text = "Ye bleach it in the cold an' rub it wi' chalk, an' even then it's more grey than white, but grey's what snow looks like in the shadows, which is where a scout wants tae be. Mangorn says I'm makin' ghosts, an' I say that's the idea." },
      },
      choices = {
        { text = "Ghosts in grey leather. I like it.", next = "BACK", reply = "Good, then ye'll be my best-dressed ghost." },
        { text = "I'll take whatever doesn't creak.", next = "BACK", reply = "That's all of it, dear. I'll no' sell leather that creaks." },
      },
    },
    q4_scouts2_g = {
      lines = {
        { id = "q4_scouts2_hu", when = { class = "HUNTER" }, text = "Grey, dear, chalked an' bleached in the cold, for snow's grey in the shadows where ye'll be lyin'. An' cut the gloves at the fingers, for ye'll want tae feel the string, an' yer beast won't mind what colour ye are." },
      },
      choices = {
        { text = "Ghosts in grey leather. I like it.", next = "BACK", reply = "Good, then ye'll be my best-dressed ghost." },
        { text = "I'll take whatever doesn't creak.", next = "BACK", reply = "That's all of it, dear. I'll no' sell leather that creaks." },
      },
    },
    w2_meet = {
      lines = {
        { id = "w2_meet_l0", text = "He came tae my father's tannery in Kharanos tae buy straps for his armour, an' he spent so long choosin' that my father charged him rent. Three months later he asked for my hand an' a dozen straps on the same day." },
      },
      choices = {
        { text = "Which did he get first?", next = "w2_meet_first" },
        { text = "A romantic story.", next = "BACK" },
      },
    },
    w2_meet_first = {
      lines = {
        { id = "w2_meet_first_l0", text = "The straps, for he paid in advance. I'd have said yes either way, but I made him wait a week, so he'd know I wasnae a strap tae be picked off a shelf. He's never forgotten it, an' neither have I." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Raena Flinthammer, an' I sell the armour ye can actually run in. Mangorn has the mail an' plate over there, an' between us there's no' a soul comes through the gates we cannae dress." },
      },
      again = {
        { id = "h_again", text = "Quick, dear, before Mangorn starts hammerin' again." },
        { id = "h_again2", text = "I've always time for a blether." },
        { id = "h_again_x0", when = { class = { "HUNTER", "ROGUE" } }, text = "Back again, dear? Let me see the leather, an' I'll tell ye if it'll last." },
      },
      choices = {
        { text = "Fair weights and fair prices keep a stall honest.", next = "BACK", reply = "Mangorn checks my scales every mornin', dear, just tae make sure.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "A thumb on the scale never hurt anyone who didn't notice.", next = "BACK", reply = "It hurt my mother's good name, dear, an' it took her twenty years tae win it back.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Show me what you have.", next = "BUSINESS" },
        { text = "What's the talk at the gates this week?", next = "talk" },
        { text = "Mangorn says you have the better half of the wits.", next = "mangorn" },
        { text = "A tanner's daughter from Kharanos?", next = "tanner" },
        { text = "Any word from the Military Ward?", next = "ward" },
        { text = "Does Dun Morogh bear hide hold up?", next = "bear", when = { class = { "HUNTER", "ROGUE" } } },
        { text = "How did you and Mangorn meet?", next = "w2_meet" },
        { text = "Who's the biggest gossip in Ironforge, if not you?", next = "q4_gossip" },
        { text = "What do hunters and scouts buy from you?", next = "q4_scouts" },
        { text = "Good day, Raena.", next = "END" },
      },
    },
    talk = {
      lines = { { id = "t_default", text = "Troggs, dear, the same as last week, for they've dug intae another quarry out past Gol'Bolar an' the miners are furious. An' the gnomes are sayin' there's lights movin' behind the gates o' Gnomeregan again, though the gnomes say a great many things." } },
      choices = {
        { text = "Do you believe the gnomes?", next = "talk2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    talk2 = {
      lines = { { id = "t2_default", text = "I believe they want their home back, the poor wee things, an' wantin' makes folk see lights. I sold a jerkin tae one who's goin' back in tae look, an' I put an extra layer in the chest an' didnae tell him." } },
      choices = { { text = "That was kindly done. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    mangorn = {
      lines = { { id = "m_default", text = "He said that tae a stranger? Well, he's right, but don't tell him I agreed. He's the best armourer in the Commons an' the worst haggler in Khaz Modan, so I do the sums an' he does the hammerin'." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    tanner = {
      lines = { { id = "xtanner_default", text = "Aye, an' I could tan a hide before I could spell it. My father had the yard behind the Thunderbrew Distillery, an' the smell o' tannin an' malt is the smell o' home tae me." } },
      choices = {
        { text = "How did you meet Mangorn?", next = "met" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    met = {
      narr = "She laughs, then lowers her voice as if Mangorn might hear.",
      lines = { { id = "xmet_default", text = "He came tae buy hides for his straps an' tried tae haggle my father down, an' he was so bad at it my father took pity on him. I took pity on him too, an' I've been doin' the hagglin' ever since." } },
      choices = {
        { text = "Is it honest to haggle hard?", next = "haggle" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    haggle = {
      lines = { { id = "xhaggle_default", text = "Mangorn says a fair price is a fair price an' ye shouldnae squeeze. I say a hard bargain is only good sense, an' the other fellow can always walk away. Who's right?" } },
      choices = {
        { text = "Pay a fair price. Squeezing people isn't honest.", next = "BACK", reply = "That's Mangorn's line, an' ye sound just like him. He'll be pleased, an' I'll be outvoted.", fx = { align = { honor = 1 } } },
        { text = "A hard bargain is just good sense.", next = "BACK", reply = "Ha, now ye're talkin', {g:lad|lass}! I knew I liked ye the moment ye walked in.", fx = { align = { honor = -1 }, affinity = 1 } },
      },
    },
    ward = {
      lines = { { id = "xward_default", text = "The trainers are complainin' about the recruits, the riflemen are complainin' about the trainers, an' everyone's complainin' about the Senate. Same as every week, dear." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    bear = {
      lines = { { id = "xbear_default", text = "If it's tanned right, an' mine is. A Dun Morogh bear lives through winters that would kill a lesser beast, an' its hide remembers every one o' them." } },
      choices = { { text = "I'll take your word for it.", next = "BACK", reply = "Take a jerkin as well, dear, an' ye'll see for yerself." } },
    },
  },
  topics = {
    kharanos = { { id = "tp_xkharanos", text = "I grew up in Kharanos, behind the distillery. The smell o' malt still makes me homesick." } },
    gnomeregan = { { id = "tp_xgnomeregan", text = "The poor wee folk come through the gates every week. I sell them what they need an' try no' tae stare." } },
    background = { { id = "tp_bg", text = "I was a tanner's daughter from Kharanos before I was a Flinthammer, so I've had my hands in hides all my life." } },
    _none = { { id = "tp_none", text = "Now that I havenae heard, an' it's no' often I say so. Ask at the inn, dear." } },
  },
}
