-- Blasted Lands: the unnamed garrison of Nethergarde Keep a roster scan found with no conversation yet. Voice: bibles/blastedlands.md
local P = RPGDialogueAPI:Pack("rpgd.blastedlands")
local TODO_NPC = P.TODO_NPC

-- Nethergarde Soldier: a soldier on the walls of Nethergarde Keep.
P:NPC {
  key = "bla_nethergarde_soldier", id = TODO_NPC("Nethergarde Soldier"), name = "Nethergarde Soldier",
  bible = "bibles/blastedlands.md", role = "soldier", tier = "service",
  communities = { "nethergarde" }, temper = { "tired", "dutiful" }, values = { "duty", "alliance" },
  notices = { "race" },
  impression = {
    first = "A soldier of Nethergarde Keep, sunburned and red with the dust of the Blasted Lands. He kept glancing south toward the Portal while we talked.",
    third = "{name} spoke with a soldier of Nethergarde Keep.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Good to see you again; the whole guard says so. Go on through; you've earned the right to skip my questions." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Halt. I remember you, and I'll be keeping my hand on my sword until you're out of my sight." },
    { id = "g_default", text = "Halt, and state your business. Nethergarde doesn't get many visitors, and the ones we get are usually lost or mad." },
    { id = "g_back", when = { metBefore = true }, text = "Back at the Keep, are you? Good to see a face that isn't red with dust or covered in scales." },
  },
  notice = {
    { id = "n_orc", cat = "race", when = { faction = "Horde" },
      text = "Horde, this close to the Portal your people came through. I'll keep my sword sheathed, but I'll keep my eye on you." },
  },
  start = "hello",
  nodes = {

    ns_cmd = {
      lines = { { id = "nsc_1", text = "The Kirin Tor mages in the tower, on paper, and Watch Commander Netherwane on the wall, which is where it counts. The mages decide what we guard, and the commander decides how many of us die doing it." } },
      choices = {
        { text = "Do the mages and the commander agree?", next = "ns_cmd2" },
        { text = "Sounds like the mages get the easier half.", next = "BACK", reply = "The safer half, aye, though they'd call it the wiser one. Nobody's asked the men on the wall." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    ns_cmd2 = {
      lines = { { id = "nsc2_1", text = "They agree the Portal must be watched, and they argue about everything else, mostly supplies. Quartermaster Lungertz sits between them with his ledger, and I'd not trade places with him for a year's leave." } },
      choices = {
        { text = "I'll mind my manners around Lungertz.", next = "BACK", reply = "Do, because he remembers every favour and every slight, and he's in charge of the boots." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    ns_beasts = {
      lines = { { id = "nsb_1", text = "Half-mad is generous, friend. The hyenas, the boars and the basilisks all drank from this land after the fel soaked in, and they came out bigger and meaner than anything back in Redridge." } },
      choices = {
        { text = "Does anyone at the Keep make use of them?", next = "ns_beasts2" },
        { text = "I'm a hunter. Those boars would make fierce companions.", next = "BACK", when = { class = "HUNTER" }, reply = "Fierce, aye, if you don't mind one that might turn on you at supper. Better you than me, friend." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    ns_beasts2 = {
      lines = { { id = "nsb2_1", text = "The bloodmages do, Lynnore and Drazial, who pay for hearts and brains and teeth and brew them into tonics. The lads who've drunk them swear they work, and I believe them, but I've seen what's left on the table after, and I'll stick to ale." } },
      choices = {
        { text = "Then I'll go and see the bloodmages.", next = "BACK" },
        { text = "Ale it is, then.", next = "BACK", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "We hold Nethergarde for the Alliance and the mages, and we keep watch on the Dark Portal in case anything ever tries to come through it again. Most days it's ogres and dust, and most nights it's worse." } },
      again = { { id = "h_again", text = "I'm due back on the wall soon, so be quick." } },
      choices = {
        { text = "A soldier who deserts the Portal wall betrays everyone behind it.", next = "BACK", reply = "Aye, and every one of us knows it. The wall's still standing, isn't it?", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Better a live deserter than a dead hero on that wall.", next = "BACK", reply = "Maybe, but if we all thought that, the orcs would be in Stormwind by now.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Could the Dark Portal ever open again?", next = "portal" },
        { text = "What's the worst of the Blasted Lands?", next = "worst" },
        { text = "This posting must be miserable.", next = "posting" },
        { text = "Where are you from originally?", next = "xfrom" },
        { text = "Have you fought the Dreadmaul?", next = "xogres" },
        { text = "What do you do to stay awake on watch?", next = "xawake" },
        { text = "I'm an orc. Does that worry you?", next = "BACK", when = { race = "Orc" }, reply = "Aye, it worries me, but I'll say this: you're the first orc to talk to me instead of charging. I'll take that as a good sign." },
        { text = "Who actually gives the orders at Nethergarde?", next = "ns_cmd" },
        { text = "The beasts out in the dust look half-mad.", next = "ns_beasts" },
        { text = "Have you ever seen the Dark Portal up close?", next = "w9_portal" },
        { text = "Stay sharp, soldier.", next = "END" },
      },
    },

    w9_portal = {
      lines = { { id = "w9_portal_d", text = "Once, on a patrol to the Tainted Scar, and close enough to feel it humming in my teeth. It's taller than the Cathedral in Stormwind, black stone carved with things I don't want to remember, and the air around it smells like a struck flint." } },
      choices = {
        { text = "Did anything come through?", next = "w9_portal2" },
        { text = "Does it still frighten you?", next = "w9_portal2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    w9_portal2 = {
      lines = { { id = "w9_portal2_d", text = "Nothing, thank the Light, just dust and a lot of very quiet soldiers on the way back. The mages say it's dead, and I believe them in daylight, but at night on the wall I watch it like it might blink." } },
      choices = {
        { text = "Keep watching it.", next = "BACK", reply = "I will. That's the whole job, really, watching and hoping." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    portal = {
      lines = { { id = "p_default", text = "The mages swear it's dead and broken, and I believe them by day. At night, though, the air near it hums, and I'd rather be here watching than home wondering." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    worst = {
      lines = { { id = "w_default", text = "The Dreadmaul ogres raid our supply lines from their holds to the north, and there are demons wandering the Tainted Scar still, left over from wars nobody wants to remember. The heat is the least of it." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    posting = {
      lines = { { id = "ps_default", text = "Hard duty, and every soldier here would tell you so. My father fought the Horde when they first came through, and I'd not see that happen again while I've a spear between the Portal and Stormwind." } },
      choices = {
        { text = "That's a duty worth any misery. Stormwind thanks you.", next = "BACK", reply = "Stormwind forgets us, mostly, but I'll take the thanks.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Guarding a dead gate is a waste of good soldiers.", next = "BACK", reply = "Go and explain that to the next demon that walks out of the Scar.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xfrom = {
      lines = {
        { id = "xxfrom_0", text = "Lakeshire, in Redridge. My family keeps an inn by the water. I joined up to see the world, and the world turned out to be red dust." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xogres = {
      lines = {
        { id = "xxogres_0", text = "Twice, on the supply road. They're slow and stupid and hit like a falling wall. The second time I lost my shield and nearly my arm." },
      },
      choices = {
        { text = "What would you do about them?", next = "xogre2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xogre2 = {
      lines = {
        { id = "xxogre2_0", text = "Some say hit their holds hard and burn them out. Others say guard the road and leave the ogres be. What would you do?" },
      },
      choices = {
        { text = "Burn their holds. Teach them to fear us.", next = "BACK", reply = "Aye, I'd like to see it. If we ever get enough men.", fx = { align = { order = -1 } } },
        { text = "Guard the road. Don't start a war you can't finish.", next = "BACK", reply = "Aye, a war we can't finish is the last thing this keep needs.", fx = { align = { order = 1 } } },
      },
    },
    xawake = {
      lines = {
        { id = "xxawake_0", text = "Songs from home, mostly under my breath. The officer pretends he doesn't hear, and the other lads join in when it's late enough." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },
  topics = {
    lakeshire = { { id = "tp_xlakeshire", text = "Home. Blue water and green hills, nothing like this." } },
    dreadmaul = { { id = "tp_xdreadmaul", text = "Ogres. Big, angry and hungry. Stay off the north road at night." } },
    background = { { id = "tp_bg", text = "I'm a soldier of the Nethergarde garrison, and I've stood this wall longer than I care to count." } },
    _none = { { id = "tp_none", text = "Couldn't tell you. Ask the quartermaster, he knows everything that passes the gate." } },
  },
}

-- Nethergarde Officer: an officer of the Keep's garrison.
P:NPC {
  key = "bla_nethergarde_officer", id = TODO_NPC("Nethergarde Officer"), name = "Nethergarde Officer",
  bible = "bibles/blastedlands.md", role = "soldier", tier = "service",
  communities = { "nethergarde" }, temper = { "stern", "clipped" }, values = { "order", "duty" },
  notices = { "class" },
  impression = {
    first = "An officer of Nethergarde Keep, armor polished despite the dust, and plainly a believer in standards for their own sake.",
    third = "{name} spoke with an officer of the Nethergarde garrison.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, a capable face. You're welcome at Nethergarde, and I'll see the north road lads hear your name." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. Report to the quartermaster if you must be here, and stay out of my soldiers' way." },
    { id = "g_default", text = "You're not one of mine, so you must be a volunteer, a merchant or a fool. Which is it, then?" },
    { id = "g_back", when = { metBefore = true }, text = "Back at the Keep, I see. If you're here to help, report to the quartermaster, and if you're here to talk, be brief." },
  },
  notice = {
    { id = "n_warrior", cat = "class", when = { class = { "WARRIOR", "PALADIN" } },
      text = "A {class}, and a capable one, by the look of you. I could use a dozen like you on the north road." },
  },
  start = "hello",
  nodes = {
    x8_dread = {
      lines = {
        { id = "x8_dread_1", text = "They have the run of everything we don't stand on, which is most of it. Dreadmaul Hold sits up in the northwest, and they've taken the old garrison armory on the road as well, so every supply column from the Swamp of Sorrows has to pass under their noses." },
        { id = "x8_dread_2", when = { minLevel = 50 }, text = "They have the run of everything we don't stand on, though a {class} of your seasoning could change that. Dreadmaul Hold sits in the northwest and they've taken the old garrison armory on the road, so every supply column has to pass under their noses." },
      },
      choices = {
        { text = "Can't you take the armory back?", next = "x8_dread2" },
        { text = "Ogres in an armory. That's an expensive mistake.", next = "BACK", reply = "Expensive, and Stormwind won't pay to fix it. So we escort the wagons and grit our teeth." },
        { text = "Leave the ogres. I'd ask about something else.", next = "BACK" },
      },
    },
    x8_dread2 = {
      lines = {
        { id = "x8_dread2_1", text = "With what, the men I have? I can hold walls or I can storm a fort, and Stormwind gave me enough for one of those. So we escort the wagons in strength and count it a good week when every driver comes home with both arms." },
      },
      choices = {
        { text = "Then hire adventurers to thin them out.", next = "x8_dread3" },
        { text = "A good week is still a war you aren't winning.", next = "x8_dread3" },
      },
    },
    x8_dread3 = {
      lines = {
        { id = "x8_dread3_1", text = "I'd hire you myself if the paymaster let me, and plenty of your sort come through anyway for the bounties. Every ogre one of you puts down is one fewer my soldiers have to face, and I'm not too proud to say I'm grateful for it." },
      },
      choices = {
        { text = "Glad to be useful, officer. Let's talk of something else.", next = "BACK" },
      },
    },
    x8_size = {
      big = true,
      lines = {
        { id = "x8_size_1", text = "Habit. Every stranger who comes through that gate is either a help or a problem, and I like to know which before they reach the barracks. So tell me plainly, {class}, what brings you to the edge of the world?" },
      },
      choices = {
        { text = "I'm here to fight whatever comes out of that Portal.", next = "BACK", reply = "Good, that's the kind I want on my walls, and I'll make sure the sergeants know your face.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "Profit, mostly. There's coin in these wastes for the bold.", next = "BACK", reply = "Honest, at least. Spend it in the Keep and keep your blade out of my soldiers' backs, and we'll get along.", fx = { align = { honor = -1 } } },
        { text = "Why do you need to know?", next = "x8_size2" },
      },
    },
    x8_size2 = {
      lines = {
        { id = "x8_size2_1", text = "The last stranger who wouldn't say turned out to be selling our watch rotations to the Dreadmaul for a sack of trinkets. The mages found him out, and I hanged him. I'd rather not do that twice in one year." },
      },
      choices = {
        { text = "Fair enough. I'd have asked the same. Back to the rest.", next = "BACK" },
      },
    },

    yworst = {
      lines = {
        { id = "ybblanethergardeofficer1", text = "A patrol of six that went south toward the Tainted Scar and came back as one, raving about demons and fire. The mages took him away, and I never saw him again. I put his name in my report, and nothing else." },
        { id = "ybblanethergardeofficer2", when = { class = "WARLOCK" }, text = "You'll know what's down there better than I do, I expect. I'd rather you didn't tell me." },
      },
      choices = {
        { text = "A soldier's word to his commander is worth more than his sword.", next = "BACK", reply = "Well said. Discipline is what keeps the Portal from becoming an open door.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "A clever soldier lies to his officers and lives longer.", next = "BACK", reply = "Then I'll be watching you closely, and so will my sergeants, I assure you.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    yfrom = {
      lines = {
        { id = "yblanethergardeofficer1", text = "Lakeshire, in Redridge. My father was a fisherman on the lake, and I joined the army to get away from the smell of fish. Now I'm in a wasteland that smells of brimstone, and I'd give a year's pay for that fish smell." },
        { id = "yblanethergardeofficer2", when = { race = "Human" }, text = "You'll know Redridge, perhaps. The lake's the prettiest thing in the kingdom, when the orcs aren't burning it." },
      },
      choices = {
        { text = "Will you go back?", next = "yback" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    yback = {
      lines = {
        { id = "yblanethergardeofficer3", text = "When Stormwind relieves us. Which they promise every season, and never do. I've written to the Marshal three times. I'll write a fourth." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "I command a watch on the walls of Nethergarde, and I keep the soldiers awake, armed and sober, which out here is three separate battles. The Keep stands because we never stop standing." } },
      again = { { id = "h_again", text = "Briefly, if you've more." } },
      choices = {
        { text = "How do you keep morale up out here?", next = "morale" },
        { text = "Who actually runs Nethergarde?", next = "runs" },
        { text = "Your soldiers seem worn thin.", next = "worn" },
        { text = "How long have you been posted here?", next = "xlong" },
        { text = "Do you trust the Kirin Tor mages?", next = "xmages" },
        { text = "What do you think of the Horde in Stonard?", next = "xstonard" },
        { text = "I'm a warrior. Need another sword on the wall?", next = "BACK", when = { class = "WARRIOR" }, reply = "Always. Report to the barracks, and tell them I sent you. You'll stand the night watch, which is the honest test." },
        { text = "Where are you from?", next = "yfrom" },
        { text = "What's the worst thing you've seen here?", next = "yworst" },
        { text = "What do you do with a soldier who breaks?", next = "w9_break" },
        { text = "The Dreadmaul seem to have the run of these hills.", next = "x8_dread" },
        { text = "You've been sizing me up since I walked in.", next = "x8_size" },
        { text = "I'll be on my way.", next = "END" },
      },
    },

    w9_break = {
      lines = { { id = "w9_break_d", text = "Send him to the cleric first, then to the mines, where the work is hard and steady and nobody hands him a sword. Some mend and come back to the wall, and some never do, and I write both kinds the same report." } },
      choices = {
        { text = "That's merciful of you.", next = "w9_break2" },
        { text = "Shouldn't he face discipline?", next = "w9_break2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    w9_break2 = {
      lines = { { id = "w9_break2_d", text = "It's practical. A broken soldier on the wall gets three others killed, and a broken soldier in the mines still digs iron for the armoury. Stormwind wants discipline in the reports, so I give them discipline in the reports." } },
      choices = {
        { text = "Practical mercy is still mercy.", next = "BACK", fx = { align = { order = -1 } }, reply = "Don't call it that where the men can hear. They'll get soft." },
        { text = "Rules are rules. He should be punished.", next = "BACK", fx = { align = { order = 1 } }, reply = "On paper, he is. Out here, I need iron more than examples." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    morale = {
      lines = { { id = "m_default", text = "Drill, rations and letters from home, in that order, and the occasional ogre head on a pike to remind them we're winning. The Blasted Lands kill hope faster than anything with teeth." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    runs = {
      lines = { { id = "r_default", text = "The mages of the Kirin Tor watch the Portal, and the soldiers watch the mages, and Stormwind pays for both, when it remembers. We answer to the Keep and the Keep answers to the Alliance." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    worn = {
      lines = { { id = "w_default", text = "I'll not pretend otherwise to a stranger. Half of them were sent here because someone in Stormwind wanted them out of sight, and they've done better than anyone expected." } },
      choices = {
        { text = "Then give them rest. Exhausted soldiers die.", next = "BACK", reply = "Rest is a luxury I'll give them when the Dreadmaul stop raiding.", fx = { align = { honor = 1 } } },
        { text = "Push them harder. Discipline holds walls.", next = "BACK", reply = "Up to a point. I've found that point twice already.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xlong = {
      lines = {
        { id = "xxlong_0", text = "Four years, three months, and nine days. I count because the soldiers count, and they need to see I'm in it with them." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xmages = {
      lines = {
        { id = "xxmages_0", text = "I trust them to do magic. I don't trust them to understand soldiers. They'd keep us here forever if they could, watching a gate that may never open." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xstonard = {
      lines = {
        { id = "xxstonard_0", text = "They're north of us across the swamp, and they watch us as we watch them. Some of my men want to strike first, before the orcs think of it. Others say we'd only bleed for it. What's your view?" },
      },
      choices = {
        { text = "Strike first. Don't wait for them to come.", next = "BACK", reply = "Bold. I'd need orders from Stormwind, which won't come.", fx = { align = { order = -1 } } },
        { text = "Hold the wall. Our task is the Portal.", next = "BACK", reply = "Exactly my thinking. We're here for the Portal, nothing else.", fx = { align = { order = 1 } } },
      },
    },
  },
  topics = {
    lakeshire = { { id = "yblanethergardeofficer4", text = "Home. My father fishes the lake still, I hope." } },
    kirin_tor = { { id = "tp_xkirin_tor", text = "Clever folk who think soldiers are furniture." } },
    dark_portal = { { id = "tp_xdark_portal", text = "Dead and broken. I'll keep watching it anyway." } },
    background = { { id = "tp_bg", text = "I'm an officer of Stormwind's army, posted to Nethergarde, and I intend to bring every one of my soldiers home." } },
    _none = { { id = "tp_none", text = "Not my concern. Take it to the quartermaster." } },
  },
}

-- Nethergarde Cleric: a priest of the Keep's garrison.
P:NPC {
  key = "bla_nethergarde_cleric", id = TODO_NPC("Nethergarde Cleric"), name = "Nethergarde Cleric",
  bible = "bibles/blastedlands.md", role = "priest", tier = "service",
  communities = { "nethergarde" }, temper = { "gentle", "weary" }, values = { "faith", "mercy" },
  notices = { "class" },
  impression = {
    first = "A cleric of Nethergarde Keep, with bandages in one hand and a prayer book in the other. Not a moment passed without a soldier needing something.",
    third = "{name} spoke with one of the clerics of Nethergarde Keep.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Welcome back, friend, and whole again, the Light be thanked. Come sit a moment; the infirmary can spare me for that long." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You've come back. The Light bids me tend you, and I will, though I'd rather tend those who've earned it." },
    { id = "g_default", text = "The Light keep you, traveller. Are you hurt? Everyone who comes to Nethergarde is hurt somewhere, whether they know it or not." },
    { id = "g_back", when = { metBefore = true }, text = "Welcome back, and whole, I hope. The Light is generous, but I'd rather not test it." },
  },
  notice = {
    { id = "n_priest", cat = "class", when = { class = { "PRIEST", "PALADIN" } },
      text = "Another servant of the Light, and here of all places! If you've a prayer to spare, the infirmary is never empty." },
  },
  start = "hello",
  nodes = {

    nc_blood = {
      lines = { { id = "ncb_1", text = "They take what the hunters bring in from the beasts and render it down into draughts that make a soldier stronger, or quicker, or harder to kill. I treat the men who drink them, and I've learned to tell by their eyes which draught they took." } },
      choices = {
        { text = "Do the draughts do harm?", next = "nc_blood2" },
        { text = "I'm a warlock. Do these draughts do any harm?", next = "nc_blood2", when = { class = "WARLOCK" } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    nc_blood2 = {
      lines = { { id = "ncb2_1", text = "Not that I can prove, which is why I keep my peace. But this land is soaked in demon magic, child, and whatever runs in these beasts' blood runs in the soldiers' after, and the Light alone knows what it will do to them in ten years." } },
      choices = {
        { text = "Then watch them closely. You're their best ward.", next = "BACK", fx = { affinity = 1 } },
        { text = "A soldier must live through today before worrying about ten years on.", next = "BACK", reply = "The bloodmages say the same, and on the worst nights I can't fault them." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    nc_sleep = {
      lines = { { id = "ncs_1", text = "Is it so plain? The infirmary keeps its own hours, child, and the Dreadmaul like to raid at dusk, so my nights begin when everyone else's end. I sleep in the chapel between patients, when the Light allows it." } },
      choices = {
        { text = "Who helps you in the infirmary?", next = "nc_sleep2" },
        { text = "The garrison's lucky to have you.", next = "BACK", reply = "The garrison is lucky to have each other. I only set the bones." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    nc_sleep2 = {
      lines = { { id = "ncs2_1", text = "The soldiers themselves, mostly, who hold each other down while I set the bones, and write letters home for the ones who can't. A boy from Lakeshire writes the best of them, and I've begun to think he missed his calling." } },
      choices = {
        { text = "I'll say a prayer for your patients.", next = "BACK", reply = "Bless you, child. The Light hears every voice, but it does seem to hear more when there are more of them." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "I tend the wounded of Nethergarde, and I pray over the Portal each night, for whatever good it does. This land was torn by demon magic, and you can feel it in the soil and the air." } },
      again = { { id = "h_again", text = "Is something else troubling you, child?" } },
      choices = {
        { text = "Even here, beside the Portal, the Light shelters us.", next = "BACK", reply = "Some nights I need you to remind me of it.", fx = { align = { light = 1 } } }, -- dp_stance
        { text = "The Light abandoned this place when the Portal opened.", next = "BACK", reply = "I've heard that said by dying men, and I held their hands anyway. It's still here.", fx = { align = { light = -1 } } }, -- dp_stance
        { text = "Can the Light heal this land?", next = "heal" },
        { text = "What wounds do you see most?", next = "wounds" },
        { text = "Do you ever regret coming here?", next = "regret" },
        { text = "What do you pray for over the Portal?", next = "xpray" },
        { text = "Do the mages and the clergy get along?", next = "xmages" },
        { text = "Who sent you here?", next = "xsent" },
        { text = "I'm a paladin. Put me to work.", next = "BACK", when = { class = "PALADIN" }, reply = "Gladly, and the Light be thanked for you. The infirmary is past the armoury, and every cot in it is full." },
        { text = "What do the bloodmages do in their tower?", next = "nc_blood" },
        { text = "You look as if you haven't slept in days.", next = "nc_sleep" },
        { text = "What's in your prayer book?", next = "w9_book" },
        { text = "Light be with you.", next = "END" },
      },
    },

    w9_book = {
      lines = { { id = "w9_book_d", text = "Prayers, of course, and between the pages, the names of every soldier I've lost here, written small so they'll all fit. Some nights I read the prayers, and some nights I only read the names, and I think the Light hears both." } },
      choices = {
        { text = "How many names are there?", next = "w9_book2" },
        { text = "That's a heavy book.", next = "BACK", reply = "Heavy, and I carry it gladly. Every name in it belonged to someone who stood on that wall." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    w9_book2 = {
      lines = { { id = "w9_book2_d", text = "Forty-one, and room for many more, though I pray every night there won't be need. When I go home to Stormwind, I'll give the book to the Cathedral, so someone there remembers that Nethergarde held." } },
      choices = {
        { text = "They'll remember.", next = "BACK", reply = "I hope so, child. The Light remembers, at least." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    heal = {
      lines = { { id = "h2_default", text = "In time, perhaps, though I doubt I'll live to see it. The Light heals people far faster than it heals land, and this land drank in a great deal of fel." } },
      choices = {
        { text = "Everything can be redeemed through the Light.", next = "BACK", reply = "I believe that, on my better days. Thank you for reminding me.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Some places are lost. Burn it and move on.", next = "BACK", reply = "Then where would we stand to guard the Portal? No, we stay and pray.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    wounds = {
      lines = { { id = "w_default", text = "Ogre clubs and sunstroke, mostly, and the strange burns from things out in the Tainted Scar that I cannot name. Those burns don't heal clean, and they itch long after the scar has closed." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    regret = {
      lines = { { id = "r_default", text = "Every morning, for a moment, and then the first soldier comes to my door and the moment passes. The Light sent me where I was needed, not where I was comfortable." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    xpray = {
      lines = {
        { id = "xxpray_0", text = "That it stays shut, mostly, and that the souls of the soldiers who died holding it the first time have found their rest. The ground here remembers them, I think." },
      },
      choices = {
        { text = "Do you sense them?", next = "xsense" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xsense = {
      lines = {
        { id = "xxsense_0", text = "Sometimes, on the wind from the south, a voice that might be a prayer or might be the dust. Some here say I should ask the mages to banish whatever lingers. Others say leave the dead in peace. What would you do?" },
      },
      choices = {
        { text = "Leave them be. Pray for them, nothing more.", next = "BACK", reply = "My heart answers the same. Thank you.", fx = { align = { light = 1 } } },
        { text = "Let the mages clear it. Safety first.", next = "BACK", reply = "Practical. The Kirin Tor would agree, I think.", fx = { align = { light = -1 } } },
      },
    },
    xmages = {
      lines = {
        { id = "xxmages_0", text = "Politely, and at arm's length. They think prayer is superstition, and I think their wards are vanity. But we both want the Portal closed, and that's enough." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xsent = {
      lines = {
        { id = "xxsent_0", text = "The Cathedral of Light in Stormwind, when the garrison asked for a healer and nobody older wanted the post. I was young enough to say yes before I understood the question." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },
  topics = {
    dark_portal = { { id = "tp_xdark_portal", text = "A wound in the world. I pray over it every night." } },
    cathedral_of_light = { { id = "tp_xcathedral_of_light", text = "Home, and a long way from this dust." } },
    background = { { id = "tp_bg", text = "I'm a cleric of the Church of the Holy Light, sent to tend the garrison at Nethergarde." } },
    _none = { { id = "tp_none", text = "The Light hasn't shown me that, child. Ask the officers." } },
  },
}

-- Nethergarde Foreman: oversees the Keep's mines.
P:NPC {
  key = "bla_nethergarde_foreman", id = TODO_NPC("Nethergarde Foreman"), name = "Nethergarde Foreman",
  bible = "bibles/blastedlands.md", role = "worker", tier = "service",
  communities = { "nethergarde" }, temper = { "brusque", "harried" }, values = { "practical", "work" },
  notices = { "craft" },
  impression = {
    first = "The Nethergarde foreman, red dust caked into his beard and a tally board in his hand. He counted heads while he talked.",
    third = "{name} spoke with the foreman of the Nethergarde mines.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, the one who actually swung a pick! You're welcome on my tally any day, friend, and I'll tell the lads so." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back underfoot, are you? Stay clear of the carts, and stop distracting my miners from their quotas." },
    { id = "g_default", text = "If you're here to work, grab a pick, and if you're not, get out of the way of the carts." },
    { id = "g_back", when = { metBefore = true }, text = "Still not holding a pick, I see. What is it this time?" },
  },
  notice = {
    { id = "n_miner", cat = "craft", when = { profession = "Mining" },
      text = "A miner! Now that's useful, which is more than I can say for most of the heroes who wander through here." },
  },
  start = "hello",
  nodes = {

    nf_shaft = {
      lines = { { id = "nfs_1", text = "The lower shaft, where the seam runs deepest and the rock's rotten with old fel. The timbers there swell and split twice as fast as they should, and I've got half the timber I need, so I'm shoring a mountain with toothpicks." } },
      choices = {
        { text = "Is timber really that short here?", next = "nf_shaft2" },
        { text = "I'm a miner. I could look at those supports.", next = "BACK", when = { profession = "Mining" }, reply = "Could you? Then go down and tell me what you see, and if you come back up saying it's fine, I'll know you're lying." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    nf_shaft2 = {
      lines = { { id = "nfs2_1", text = "Nothing grows in this dust taller than a thornbush. Every beam comes down the road from Stormwind, and every load gets counted twice by Quartermaster Lungertz before I see a splinter of it. He's not a bad man, but he's a careful one, and careful is slow." } },
      choices = {
        { text = "Careful keeps the Keep standing too.", next = "BACK", reply = "So he tells me, every time, in exactly those words." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    nf_carts = {
      lines = { { id = "nfc_1", text = "Have to, or the Dreadmaul take the lot. They come down from their hold to the north and wait in the rocks by the road, and an ogre can tip a full cart with one hand and eat the mule with the other." } },
      choices = {
        { text = "Where do the carts go?", next = "nf_carts2" },
        { text = "Ogres who steal ore must want it for something.", next = "BACK", reply = "Clubs, mostly, beaten out badly. I've had my own iron swung at my head." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    nf_carts2 = {
      lines = { { id = "nfc2_1", text = "Up to the Keep's smiths, and some to the Garrison Armory on the old road, where the soldiers swap broken blades for whole ones. As for the ogres, they beat the iron into clubs, badly, and I've had my own ore swung at my head, which is a special kind of insult." } },
      choices = {
        { text = "Then I'll thin out a few of those clubs.", next = "BACK", reply = "Do, and bring me back the iron if it's not too bent. Waste not.", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "I keep the Nethergarde mines working, which means iron for the armory and stone for the walls, and as few dead miners as I can manage. The Keep doesn't run on prayer, whatever the clerics tell you." } },
      again = { { id = "h_again", text = "Quick now, the carts are backing up." } },
      choices = {
        { text = "What do the mines produce?", next = "ore" },
        { text = "What's the danger down there?", next = "danger" },
        { text = "Do the miners get paid fairly?", next = "pay" },
        { text = "How many miners have you lost?", next = "xlost" },
        { text = "What do you think of the clerics?", next = "xclerics" },
        { text = "How did you become foreman?", next = "xrise" },
        { text = "I'm a dwarf, and I know a mine when I see one.", next = "BACK", when = { race = "Dwarf" }, reply = "Aye? This one's poor rock and bad air. I could use a dwarf's eye on the supports, if you've an hour." },
        { text = "Which part of the mine gives you the most grief?", next = "nf_shaft" },
        { text = "Your ore carts go out under heavy guard.", next = "nf_carts" },
        { text = "Who's your best miner?", next = "w9_best" },
        { text = "I'll get out of your way.", next = "END" },
      },
    },

    w9_best = {
      lines = { { id = "w9_best_d", text = "The fellow from Goldshire, on the second seam, who complains every minute and never stops swinging. He's dug more iron than any two others, and he talks about his wife's baking so much that the whole crew can describe her pies." } },
      choices = {
        { text = "Have you told him he's the best?", next = "w9_best2" },
        { text = "Complaining doesn't slow him down?", next = "w9_best2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    w9_best2 = {
      lines = { { id = "w9_best2_d", text = "Nothing slows him, and I'll never tell him he's the best, or he'd ask for a raise, and Stormwind doesn't send raises, only more red dust. I put him on the easier shift when I can, and he thinks it's luck, and I let him think so." } },
      choices = {
        { text = "Your secret's safe.", next = "BACK", reply = "Good. Now get out of the cart lane before you're flattened." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    ore = {
      lines = { { id = "o_default", text = "Iron and coal, mostly, enough to keep the Keep's smiths busy without waiting on Stormwind's caravans. Supplies from the north come slow and get raided, so we dig for ourselves." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    danger = {
      lines = { { id = "d_default", text = "Cave-ins, bad air, and the Dreadmaul ogres, who think anything dug out of the ground belongs to them. I've lost good men to all three this year." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    pay = {
      lines = { { id = "p_default", text = "They get paid what Stormwind sends, which is late and short, and I make up the rest in promises. They work anyway, because the Keep needs the iron." } },
      choices = {
        { text = "They deserve better. Someone should petition Stormwind.", next = "BACK", reply = "Someone has, twice. The letters are probably still sitting on a clerk's desk.", fx = { align = { honor = 1 } } },
        { text = "Work is work. They chose to come here.", next = "BACK", reply = "Some did. Others were told to. Either way, the iron gets dug.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xlost = {
      lines = {
        { id = "xxlost_0", text = "Seven this year. Two to cave-ins, three to the Dreadmaul and two to the red cough. I write the letters myself, because a clerk would get the names wrong." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xclerics = {
      lines = {
        { id = "xxclerics_0", text = "Good folk with soft hands. They pray for my miners and patch them up after, and I'm grateful, even if I'd sooner have more timber for the shafts." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xrise = {
      lines = {
        { id = "xxrise_0", text = "The last foreman ran off one night with the payroll and a mule. I was the only man left who could read the tally board, so here I am." },
      },
      choices = {
        { text = "Did anyone chase him?", next = "xchase" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xchase = {
      lines = {
        { id = "xxchase_0", text = "Nobody had the time. Some say I should've sent men after him to set an example. Others say let the coward go. What would you have done?" },
      },
      choices = {
        { text = "Send men after him. A thief must answer.", next = "BACK", reply = "Aye, maybe. Too late now, but I'll remember.", fx = { align = { order = 1 } } },
        { text = "Let him go. The mine needed the men more.", next = "BACK", reply = "My thought exactly. Good riddance to him and the mule.", fx = { align = { order = -1 } } },
      },
    },
  },
  topics = {
    dreadmaul = { { id = "tp_xdreadmaul", text = "Ogres with clubs and no manners. They think the ore's theirs." } },
    stormwind = { { id = "tp_xstormwind", text = "Late with the pay and short with the timber." } },
    background = { { id = "tp_bg", text = "I'm the foreman of the Nethergarde mines, and I've been digging since before I could grow a beard." } },
    _none = { { id = "tp_none", text = "Don't know, don't care, got carts to move." } },
  },
}

-- Nethergarde Miner: one of the miners who dig for the Keep.
P:NPC {
  key = "bla_nethergarde_miner", id = TODO_NPC("Nethergarde Miner"), name = "Nethergarde Miner",
  bible = "bibles/blastedlands.md", role = "worker", tier = "service",
  communities = { "nethergarde" }, temper = { "tired", "grumbling" }, values = { "practical", "work" },
  notices = { "craft" },
  impression = {
    first = "A Nethergarde miner, red dust in every crease and a pick worn smooth at the haft. He was glad of any excuse to stop swinging.",
    third = "{name} spoke with one of the miners of Nethergarde Keep.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You came back to see me! Sit, friend, that gives me a good excuse to set this pick down a while." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. Go bother the foreman, friend, because I've a quota to meet and no time for your sort." },
    { id = "g_default", text = "Oh, a visitor! Talk slow, friend, it gives me a reason to rest my arms." },
    { id = "g_back", when = { metBefore = true }, text = "You came back! Nobody comes back to the mines unless they owe somebody money." },
  },
  notice = {
    { id = "n_miner", cat = "craft", when = { profession = "Mining" },
      text = "You've got miner's hands, I can tell. Then you know what it's like to dig all day and see the sky for an hour." },
  },
  start = "hello",
  nodes = {
    x8_ore = {
      lines = {
        { id = "x8_ore_1", text = "To the smithy in the Keep, friend, every ingot of it, and from there into spearheads, rivets for the gate and shoes for the horses. Nethergarde can't wait on wagons from Stormwind for every nail, so whatever we dig is what the Keep fights with." },
        { id = "x8_ore_2", when = { profession = "Blacksmithing" }, text = "To the smithy in the Keep, and you'd like the forge, being a smith yourself, though the coal's poor stuff and it burns sulphur-yellow. Whatever we dig turns into spearheads and gate rivets, because Nethergarde can't wait on wagons for every nail." },
      },
      choices = {
        { text = "So the Keep's walls rest on your back.", next = "x8_ore2" },
        { text = "Is the ore any good out here?", next = "x8_ore2" },
        { text = "Good honest work. I'll let you get back to it.", next = "BACK" },
      },
    },
    x8_ore2 = {
      lines = {
        { id = "x8_ore2_1", text = "Ha, don't let the officer hear you say that, he thinks they rest on his. The iron's good enough, though it comes up rust-red and stinks of the burnt land, and the smiths swear at it the whole time they're working it." },
      },
      choices = {
        { text = "Swearing smiths make the strongest steel, I'm told.", next = "BACK" },
      },
    },
    x8_waste = {
      lines = {
        { id = "x8_waste_1", text = "Hard on anyone, friend. Back home a field is green and a dog is a dog, and out here the boars have ash for bristles and the hyenas laugh at you from the ridges at night. Nothing grows that you'd want to eat, either." },
      },
      choices = {
        { text = "What creatures should I watch for?", next = "x8_waste2" },
        { text = "Ash-bristled boars sound like good bacon to me.", next = "BACK", reply = "Ha! Try it once and you'll taste ash for a week, friend. The cook's given up on them." },
      },
    },
    x8_waste2 = {
      lines = {
        { id = "x8_waste2_1", text = "The scorpids, mostly, the big red ones that come right up to the quarry, and the Snickerfang hyenas, which hunt in packs and never seem to sleep. The bloodmages in the Keep pay for bits of them, so you'll see adventurers dragging jowls and stingers back through the gate." },
      },
      choices = {
        { text = "Then I'll keep an eye on the ridges. Something else, now.", next = "BACK" },
      },
    },

    yogres = {
      lines = {
        { id = "ybblanethergardeminer1", text = "Twice this season. The Dreadmaul come down from the hills for the ore carts, and the guards drive them off. Last time an ogre picked up a cart with a miner still in it. We got him back, mostly." },
        { id = "ybblanethergardeminer2", when = { race = "Dwarf" }, text = "Your kin would know how to deal with ogres, I'd wager. Ironforge ought to send us a few riflemen." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    yfamily = {
      lines = {
        { id = "yblanethergardeminer1", text = "Mary bakes at the Goldshire inn, and Tom is seven, and he wants to be a miner like his da. I tell him no, be a baker like your mum, it's warmer. He'll do what he likes, I expect, same as I did." },
        { id = "yblanethergardeminer2", when = { class = { "PRIEST", "PALADIN" } }, text = "If you pass through Goldshire, would you say a prayer for them? I'd be grateful." },
      },
      choices = {
        { text = "Do you plan to go home?", next = "yhome" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    yhome = {
      lines = {
        { id = "yblanethergardeminer3", text = "When my contract ends, next spring. Unless the Keep asks me to stay, and pays double. Mary says come home. The foreman says the Keep needs every pick. I don't know." },
      },
      choices = {
        { text = "Stay. The Keep needs your iron.", next = "BACK", reply = "Aye. The money would help, at least.", fx = { align = { order = 1 } } },
        { text = "Go home. Family matters more.", next = "BACK", reply = "Aye, it does. I'll tell the foreman in spring.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "I dig iron and coal for the Keep, same as every day, and I'll dig tomorrow too unless an ogre gets me first. It's honest work, if you don't count the red dust that gets into your lungs." } },
      again = { { id = "h_again", text = "Something else? Take your time, please." } },
      choices = {
        { text = "How did you end up here?", next = "how" },
        { text = "Have you seen anything strange down there?", next = "strange" },
        { text = "The foreman says you're paid late.", next = "pay" },
        { text = "What's Goldshire like these days?", next = "xgold" },
        { text = "What do you do when you're not digging?", next = "xoff" },
        { text = "Are the green crystals dangerous?", next = "xcrystal" },
        { text = "I'm a dwarf. I'd dig with you any day.", next = "BACK", when = { race = "Dwarf" }, reply = "Ha! Then grab a pick, friend. Dwarves always seem to find the good seam first, and I'd like to learn how." },
        { text = "Tell me about your wife and son.", next = "yfamily" },
        { text = "Do the ogres bother the mine?", next = "yogres" },
        { text = "What's the hardest part of the work?", next = "w9_hard" },
        { text = "Where does all the ore you dig end up?", next = "x8_ore" },
        { text = "These wastes must be hard on a man from Elwynn.", next = "x8_waste" },
        { text = "Back to work with you.", next = "END" },
      },
    },

    w9_hard = {
      lines = { { id = "w9_hard_d", text = "The dust, friend, more than the ogres or the cave-ins. It gets into your lungs and your bread and your blankets, and every miner here coughs red in the mornings, and the cleric gives us tea that tastes like boiled boots." } },
      choices = {
        { text = "Does the tea help?", next = "w9_hard2" },
        { text = "You could leave when your contract ends.", next = "w9_hard2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    w9_hard2 = {
      lines = { { id = "w9_hard2_d", text = "It helps the cough, though it hurts the tongue. And I will leave, come spring, and go home to Mary's bread and Tom's chatter, and I won't look at a pick for a month, and then I'll miss it, because I'm a fool that way." } },
      choices = {
        { text = "That's not foolish.", next = "BACK", reply = "You've not met my wife. She'll tell you it is." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    how = {
      lines = { { id = "hw_default", text = "I was a miner in the hills above Goldshire until the Defias took the mines, and the army said they'd pay a man to dig here instead. I didn't ask enough questions, I suppose." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    strange = {
      lines = { { id = "s_default", text = "Green crystals in the deep seams, glowing like they're alive, and the old-timers won't touch them. The mages took a few away and we never heard another word about it." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    pay = {
      lines = { { id = "p_default", text = "Late and light, aye, but the foreman covers us out of his own pocket when he can. He's a hard man, but he's our hard man." } },
      choices = {
        { text = "You should all walk out until Stormwind pays.", next = "BACK", reply = "And leave the Keep without iron? No, friend, the Portal doesn't wait for wages.", fx = { align = { order = -1 } } },
        { text = "Good. Duty first, wages second.", next = "BACK", reply = "Easy for you to say with coin in your purse, but aye, I suppose.", fx = { align = { order = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xgold = {
      lines = {
        { id = "xxgold_0", text = "Last I saw it, still the same inn, the same blacksmith and kobolds in every hole. My wife and boy are there. I send money when it comes, which isn't often." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xoff = {
      lines = {
        { id = "xxoff_0", text = "Sleep, mostly, and dice with the lads. Some of them drink, but the officer doesn't like it, and the cleric gives you a look that's worse than any punishment." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xcrystal = {
      lines = {
        { id = "xxcrystal_0", text = "The old-timers say they make you ill, and the mages want them anyway. Some of us think we should smash them and seal the seam. Others want to sell them to the mages. Which would you do?" },
      },
      choices = {
        { text = "Seal the seam. Some things belong underground.", next = "BACK", reply = "I'd sleep better with it sealed. I'll talk to the foreman.", fx = { align = { light = 1 } } },
        { text = "Sell them. The mages pay well.", next = "BACK", reply = "Aye, and coin's coin. I'll think on it.", fx = { align = { light = -1 } } },
      },
    },
  },
  topics = {
    mary = { { id = "yblanethergardeminer4", text = "My wife, in Goldshire. She bakes the best bread in Elwynn." } },
    goldshire = { { id = "tp_xgoldshire", text = "Home. I miss the smell of the bakery more than anything." } },
    defias = { { id = "tp_xdefias", text = "They took my old mine. I'll not forgive them for it." } },
    background = { { id = "tp_bg", text = "I'm a Stormwind miner, far from home, digging for the Keep." } },
    _none = { { id = "tp_none", text = "Couldn't say, friend. I only see the inside of a mine." } },
  },
}

-- Nethergarde Engineer: one of the gnome engineers working the mines and armoury of Nethergarde Keep.
P:NPC {
  key = "bla_nethergarde_engineer", id = 5997, name = "Nethergarde Engineer", gender = "male",
  role = "engineer", tier = "service",
  temper = { "busy", "nervous" }, values = { "work", "safety" },
  notices = { "race" },
  impression = {
    first = "A soot-smudged gnome engineer fiddles with a drill and glances often towards the Portal.",
    third = "{name} spoke with a Nethergarde Engineer in the mines of Nethergarde Keep.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Hello, hello! You're back, which by my count brings your survival rate to a solid one hundred percent. Excellent work!" },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh. You again. Please keep your hands off the boilers this time, because I've only just finished recalibrating them." },
    { id = "g_default", text = "Oh! Careful there, that's a live boiler. Nethergarde Keep, engineering division, at your service." },
    { id = "g_back", when = { metBefore = true }, text = "Hello again! Still in one piece? Good, good. That's always nice to see out here." },
  },
  notice = {
    { id = "n_gnome", cat = "race", when = { race = "Gnome" }, text = "A fellow gnome! Wonderful. Nobody else here understands a pressure valve." },
  },
  start = "hello",
  nodes = {
    yworst = {
      lines = {
        { id = "ybblanethergardeengineer1", text = "The main gate winch, the night the Dreadmaul came. It jammed halfway, and I had to climb inside with a hammer while the soldiers held the ogres off. I fixed it in four minutes. My hands didn't stop shaking for two days." },
        { id = "ybblanethergardeengineer2", when = { class = { "WARRIOR", "PALADIN" } }, text = "You'd have been on the other side of that gate, holding the line. Thank you for that, whoever you were." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    ytrain = {
      lines = {
        { id = "yblanethergardeengineer1", text = "At the Gnomeregan Academy of Applied Pressure, top of my class in boilers and second in valves. The fellow who beat me in valves is somewhere in Gnomeregan still, I think. I hope he's well, whatever he's become." },
        { id = "yblanethergardeengineer2", when = { race = "Gnome" }, text = "You'll have known the Academy, perhaps. The cafeteria had the best sprocket stew anywhere." },
      },
      choices = {
        { text = "Will you go back?", next = "yback" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    yback = {
      lines = {
        { id = "yblanethergardeengineer3", text = "When the King calls, aye. Mekkatorque says we'll retake the city. Some say we should rebuild elsewhere and leave Gnomeregan to the troggs. I'd rather go home, radiation and all." },
      },
      choices = {
        { text = "Follow the King. Gnomeregan will be retaken.", next = "BACK", reply = "Yes, yes, absolutely! I'll bring my best wrench.", fx = { align = { order = 1 } } },
        { text = "Build anew. The past is poisoned.", next = "BACK", reply = "Hmph. Perhaps. But I'd miss the old pipes.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "We keep the drills turning in the mines and the machines running in the armoury. The keep needs ore for weapons, and weapons for whatever comes out of the Dark Portal." } },
      again = { { id = "h_again", text = "This valve won't tighten itself, so talk while I work." } },
      choices = {
        { text = "What comes through the Dark Portal?", next = "portal" },
        { text = "Gnomes, so far from Ironforge?", next = "gnomes" },
        { text = "What's the most useful machine here?", next = "xdrill" },
        { text = "Do the soldiers appreciate your work?", next = "xsoldiers" },
        { text = "What would you build, if funds allowed?", next = "xdream" },
        { text = "Dwarves and gnomes, building together again?", next = "BACK", when = { race = "Dwarf" }, reply = "Always, friend! Your lot bring the stubbornness and we bring the springs. The walls stay up, so somebody's doing something right." },
        { text = "Where did you train?", next = "ytrain" },
        { text = "What's the worst thing that's broken here?", next = "yworst" },
        { text = "That drill is making a very strange noise.", next = "w9_noise" },
        { text = "Good luck with the boiler.", next = "END" },
      },
    },

    w9_noise = {
      lines = { { id = "w9_noise_d", text = "Oh! Yes, that's the governor, it whistles when the dust gets into the bearings, which is roughly always. I've rebuilt it four times, and each time it whistles a slightly different note, so by now it can nearly play a tune." } },
      choices = {
        { text = "What tune?", next = "w9_noise2" },
        { text = "Do the miners mind the whistling?", next = "w9_noise2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    w9_noise2 = {
      lines = { { id = "w9_noise2_d", text = "The first four notes of the Gnomeregan Academy anthem, if you listen generously, which I do, because it reminds me of home. The miners hate it, but they've stopped asking me to fix it, since I think they've started humming along." } },
      choices = {
        { text = "Leave it whistling.", next = "BACK", reply = "I will! Engineering with morale benefits. I'll put it in my report." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    portal = {
      lines = { { id = "p_default", text = "Nothing, for now, but the Kirin Tor sent mages here to watch it all the same. The demons in the south of the Blasted Lands are proof enough that something stirs." } },
      choices = {
        { text = "Then the keep must be held at all costs.", next = "BACK", reply = "Quite! We're on double shifts, and the coffee is dreadful.", fx = { align = { honor = 1 } } },
        { text = "Sounds like a good place to leave quickly.", next = "BACK", reply = "Ha! I've thought the same, believe me.", fx = { align = { honor = -1 } } },
      },
    },
    gnomes = {
      lines = { { id = "gn_default", text = "Since Gnomeregan fell, plenty of us took work wherever our skills were needed. Nethergarde pays well and the machines are interesting, even if the scenery is dreadful." } },
      choices = {
        { text = "Do you miss Gnomeregan?", next = "miss" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    miss = {
      lines = { { id = "m_default", text = "Every day. But we'll take it back one day, and until then, I'll build things here that keep people safe." } },
      choices = { { text = "That's a good way to think. Something else.", next = "BACK" } },
    },
    xdrill = {
      lines = {
        { id = "xxdrill_0", text = "The steam drill, by a mile. It does the work of ten miners and only explodes once a month, which by Nethergarde standards is extremely reliable." },
      },
      choices = {
        { text = "Once a month?", next = "xexplode" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xexplode = {
      lines = {
        { id = "xxexplode_0", text = "Ah, well, the dust gets into the gears. The foreman wants me to slow it down to keep his miners safe. I say a faster drill means more iron and fewer shifts underground. What do you think?" },
      },
      choices = {
        { text = "Slow it down. Lives come before quotas.", next = "BACK", reply = "Hmph, very well. I'll try a gentler setting, for the foreman's sake.", fx = { align = { honor = 1 } } },
        { text = "Keep it fast. The Keep needs iron.", next = "BACK", reply = "Fast it is! Speed is safety, in its own way.", fx = { align = { honor = -1 } } },
      },
    },
    xsoldiers = {
      lines = {
        { id = "xxsoldiers_0", text = "Only when something breaks. Nobody thanks the gnome for the gate that works, only curses her for the one that doesn't." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xdream = {
      lines = {
        { id = "xxdream_0", text = "A mechanical wall-walker, to patrol the battlements so the soldiers can sleep. I've drawn plans, but Stormwind sends ore, not gold." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },
  topics = {
    mekkatorque = { { id = "yblanethergardeengineer4", text = "High Tinker Mekkatorque. He'll lead us home." } },
    gnomeregan = { { id = "tp_xgnomeregan", text = "Home. We'll get it back. I've a wrench with the trogg king's name on it." } },
    dark_portal = { { id = "tp_xdark_portal", text = "A broken gate. I check the readings twice a day all the same." } },
    _none = { { id = "tp_none", text = "Not my field, I'm afraid. Try one of the advisors." } },
  },
}
