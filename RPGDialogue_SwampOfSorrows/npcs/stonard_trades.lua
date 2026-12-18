-- Stonard's tradesfolk: Hekkru (stable master), Thultash (food and drink), Rartar (alchemy supplies), Banalash (trade supplies),
-- Thralosh (cloth and leather), Grimnal (mail and plate), Hartash (weapons), Gharash (blacksmithing supplies).
-- Voice: bibles/stonard_trades.md
local P = RPGDialogueAPI:Pack("rpgd.swampofsorrows")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Hekkru, stable master
---------------------------------------------------------------------------
P:NPC {
  key = "hekkru", id = TODO_NPC("Hekkru"), name = "Hekkru", title = "Stable Master",
  bible = "bibles/stonard_trades.md", role = "stablemaster", tier = "service",
  communities = { "stonard" }, temper = { "patient", "gruff" }, values = { "practical", "loyal" },
  notices = { "pet", "class" },

  impression = {
    first = "He guards the one patch of ground that never floods.",
    third = "{name} met Hekkru, the stable master at Stonard, who keeps the beasts dry in a swamp that never is.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back again, and your beast's been fed and grumbling. Wipe your boots and come under the roof, friend." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Wipe your boots, say what you need, and keep your voice down, because the beasts don't like you." },
    { id = "g_default", text = "Wipe your boots before you come under my roof, because this is the only dry straw in the whole swamp and I mean to keep it that way." },
    { id = "g_back", when = { metBefore = true }, text = "Back again? Your beast's been fed and grumbling, which is how I like them." },
    { id = "g_rain", when = { timeOfDay = "night" }, text = "The frogs are loud tonight, and the beasts hate it, so speak softly if you're coming in." },
  },

  notice = {
    { id = "n_pet", cat = "pet", when = { pet = { type = "Beast" } },
      text = "Your {pet} has swamp mud between its toes, and that mud breeds rot if you leave it, so let me see that paw before you go anywhere." },
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "A hunter, and your beast looks well kept, and most who come through that gate can't say as much for their wolves." },
  },

  start = "hello",
  nodes = {
    x8_wind = {
      lines = {
        { id = "x8_wind_1", text = "Breyk keeps them, and he'd bite my hand off if I tried to take them from him, but I mend their feet when they come down lame. A wind rider lands hard in this mud, and the swamp gets into the cracks of their claws faster than you'd believe." },
      },
      choices = {
        { text = "Are wind riders hard to handle?", next = "x8_wind2" },
        { text = "So you and Breyk share the beasts between you.", next = "BACK", reply = "Share is a kind word for it. Breyk keeps them and I mend their feet, and the beasts decide for themselves which of us they'll bite." },
        { text = "I'll leave the wind riders to Breyk. Something else.", next = "BACK" },
      },
    },
    x8_wind2 = {
      lines = {
        { id = "x8_wind2_1", text = "Hard as any beast that knows it's stronger than you. You don't command a wind rider, you come to an understanding with it, and the understanding is mostly that you bring the meat and it decides not to eat you." },
      },
      choices = {
        { text = "That sounds like most understandings in the Horde.", next = "BACK", reply = "Ha! Don't let Breyk hear you say it, or he'll make you muck out the roost." },
      },
    },
    x8_hurt = {
      lines = {
        { id = "x8_hurt_1", text = "Clean the wound before anything else, even before you get yourself out of the mud, because the swamp's rot gets into a cut within the hour. Then keep it moving a little, not too much, so it doesn't stiffen, and feed it something it likes." },
        { id = "x8_hurt_2", when = { class = "HUNTER" }, text = "Clean the wound first, before you tend yourself, because swamp rot gets in within the hour, and you know your {pet} trusts you to do it. Then keep it moving a little so it doesn't stiffen, and feed it something it likes." },
      },
      choices = {
        { text = "What if it won't let me near the wound?", next = "x8_hurt2" },
        { text = "Beasts first, then yourself. That's sound.", next = "BACK", reply = "It is, though the beast won't always thank you for it. If it won't let you near the wound, sit with it and say nothing until it does." },
      },
    },
    x8_hurt2 = {
      lines = {
        { id = "x8_hurt2_1", text = "Then sit with it and say nothing until it does. A hurt beast is frightened, and a frightened beast needs to know you're not going anywhere, which takes longer than most people have patience for. I've sat a whole night beside a wolf before." },
      },
      choices = {
        { text = "I'd sit the night too.", next = "BACK", reply = "You've the makings of a stable master, whatever else you are.", fx = { trait = { kind = 1 } } },
        { text = "A whole night is too long for me.", next = "BACK", reply = "Then hope your beast never needs it, because one day it will." },
      },
    },

    w8_trbl = {
      lines = { { id = "w8_trbl_a", text = "A wolf from the Frostwolf lands, brought down by a hunter who went south into the Blasted Lands and hasn't come back for it. He hates the wet, he hates the frogs, and he howls every night at a moon he can't see through the mist." } },
      choices = {
        { text = "Will the hunter come back?", next = "w8_trbl2" },
        { text = "Poor beast.", next = "BACK", reply = "Poor beast indeed. I feed him as though his hunter will come back, because a beast knows when you've given up on its master." },
        { text = "I'm a hunter. Would he come with me?", next = "w8_trbl2_g", when = { class = "HUNTER" } },
        { text = "I had something else on my mind, Hekkru.", next = "BACK" },
      },
    },
    w8_trbl2 = {
      lines = {
        { id = "w8_trbl2_a", text = "I've stopped expecting it, but I feed the wolf as though he will, because a beast knows when you've given up on its master. If nobody comes by the next new moon, I'll send him north with the riders to Kargath, where at least it's dry." },
      },
      choices = {
        { text = "I hope his master returns.", next = "BACK" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w8_trbl2_g = {
      lines = {
        { id = "w8_trbl2_hu", when = { class = "HUNTER" }, text = "He'd go with nobody, I think, not while he's still waiting. But sit by his pen a while, hunter, and talk to him, because he's lonely, and a beast that's lonely gets sick in this swamp." },
      },
      choices = {
        { text = "I hope his master returns.", next = "BACK" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_dd_crocs", when = { killed = { name = "Sawtooth", min = 30 } },
          text = "You've been killing the crocolisks along the river, haven't you? They're nasty brutes, I'll grant you, but they were here first, and I'd rather you didn't brag about it near my stables." },
        { id = "h_default", key = true,
          text = "I'm Hekkru, and I keep the stables for Stonard. If you've a beast that needs rest, I'll keep it dry and fed while you go and get yourself bitten by something." },
        { id = "h_hunter", when = { class = "HUNTER" },
          text = "A hunter, good, because you'll understand why I don't let anyone else feed the beasts. Do you need one stabled, or one brought out?" },
        { id = "h_pet", when = { pet = { type = "Beast" } },
          text = "That {pet} of yours has the look of a beast that's been dragged through every bog between here and the Blasted Lands. I'll look after it, if you want it looked after." },
        { id = "h_tauren", when = { race = "Tauren" },
          text = "A tauren, and the beasts are calm already, because they always are around your people. I've never learned the trick of it, though I've watched for years." },
      },
      again = {
        { id = "h_again", text = "The beasts want their supper soon, so ask." },
        { id = "h_again2", text = "Keep your voice low near the pens." },
      },
      choices = {
        { text = "I need to stable a beast.", next = "BUSINESS" },
        { text = "How do you keep anything dry in this swamp?", next = "dry" },
        { text = "What lives out there that a beast should fear?", next = "wilds" },
        { text = "Do you think beasts belong in war?", next = "war" },
        { text = "Why do tauren calm the beasts, do you think?", next = "xtauren", when = { race = "Tauren" } },
        { text = "My beast has never been ill a day in its life.", next = "xhunter", when = { class = "HUNTER" } },
        { text = "Which beast in your stables gives you the most trouble?", next = "w8_trbl" },
        { text = "Do you tend Breyk's wind riders as well?", next = "x8_wind" },
        { text = "How should I care for a beast that's been hurt?", next = "x8_hurt" },
        { text = "I'll leave you to the pens.", next = "END" },
      },
    },

    dry = {
      lines = { { id = "dr_default", text = "I don't, not truly dry, but this corner of town sits on old stone the first Horde laid down, and the water only reaches it in the worst rains. I raise the straw on planks, I burn the damp out with a brazier, and I check every hoof and paw twice a day." } },
      choices = {
        { text = "Old stone from the first Horde?", next = "dry_stone" },
        { text = "What happens if you miss a day?", next = "dry_rot" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    dry_stone = {
      lines = { { id = "drs_default", text = "Aye, there's footings under this town older than any of us, laid when the Horde first came through the Portal. Somebody built them well, and I don't know his name, but I thank him every time it rains." } },
      choices = { { text = "I have another question for you, then.", next = "BACK" } },
    },
    dry_rot = {
      lines = { { id = "drr_default", text = "Then the swamp gets into the feet, and a wolf with foot rot is a wolf that limps for a month and bites whoever tries to help. I lost a good worg to it my first season here, and I haven't missed a day since." } },
      choices = {
        { text = "That's hard work for one orc.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    wilds = {
      lines = { { id = "wi_default", text = "Crocolisks, first, because they lie still in the shallows until a beast stops to drink, and then it's gone. After them, the swamp jaguars, who hunt from the trees, and the dragonkin around the sunken temple, which nobody sensible goes near." } },
      choices = {
        { text = "Dragonkin? Here?", next = "wilds_dragon" },
        { text = "How do you teach a beast to fear a log?", next = "wilds_log" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    wilds_dragon = {
      lines = { { id = "wid_default", text = "Green ones, around the sunken temple in the Pool of Tears, and they don't sleep the way they ought to. Fel'zerul, our troll who watches the temple, says the trolls in the temple are behind something, so if you want the rest of that story, ask him and not me." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    wilds_log = {
      lines = { { id = "wil_default", text = "You don't, because a thirsty beast forgets everything you've taught it the moment it smells water. You teach yourself instead, and you walk to the bank first and look at every log until it either blinks or doesn't." } },
      choices = { { text = "Good advice. Something else.", next = "BACK", fx = { trait = { patient = 1 } } } },
    },

    war = {
      big = true,
      lines = { { id = "wa_default", text = "The Horde has always fought beside wolves, and the wolves have never complained, but I've buried enough of them to wonder. A beast follows because it trusts you, and that trust is a heavy thing to spend." } },
      choices = {
        { text = "A beast that trusts you deserves to be kept from harm.", next = "BACK", reply = "I've tried to keep them so. You speak like someone who has had a beast of their own.", fx = { align = { light = 1 } } },
        { text = "A beast is a weapon. Weapons get used.", next = "BACK", reply = "A weapon, yes, until it looks at you the morning before a battle. Then tell me it's only a weapon.", fx = { align = { light = -1 } } },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },

    xtauren = {
      lines = { { id = "xt_default", text = "My guess is you never once look at them as food, and they know it, in whatever way beasts know things. An orc can't help measuring a boar for the spit, and the boar sees it in his eyes." } },
      choices = { { text = "Maybe so. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    xhunter = {
      lines = { { id = "xh_default", text = "Lucky or careful, and in this swamp the difference doesn't matter until the day it does. Bring it to me when you're passing and I'll look at its feet, and we'll see how long your luck holds." } },
      choices = { { text = "Fair enough. I have another question.", next = "BACK" } },
    },
  },

  topics = {
    background = { { id = "tp_ba", text = "I kept wolves for a raiding band in the Barrens, and when the band settled down, the wolves and I came east together. Only one of those wolves is left, and she's too old to leave the straw." } },
    _none = { { id = "tp_none", text = "I know beasts, not that. Ask in the hall, where they talk about everything." } },
  },
}

---------------------------------------------------------------------------
-- Rartar, alchemy supplies
---------------------------------------------------------------------------
P:NPC {
  key = "rartar", id = TODO_NPC("Rartar"), name = "Rartar", title = "Alchemy Supplies",
  bible = "bibles/stonard_trades.md", role = "vendor", tier = "service",
  communities = { "stonard" }, temper = { "fussy" }, values = { "careful", "practical" },
  notices = { "craft" },

  impression = {
    first = "He keeps his vials in an order only he understands.",
    third = "{name} met Rartar, who sells vials and reagents to Stonard's alchemists.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, good, it's you. You always take from the front of the shelf, and I appreciate that more than you know." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Don't touch the shelf. Point at what you want, pay for it, and I'll hand it to you myself." },
    { id = "g_default", text = "Don't touch the shelf, please, because everything on it is in order and the order matters." },
    { id = "g_back", when = { metBefore = true }, text = "Back for more vials? Good, but take them from the front, not the back." },
  },

  notice = {
    { id = "n_herb", cat = "craft", when = { profession = "Herbalism" },
      text = "There's green under your fingernails, so you gather. If you've brought anything in, show me before the damp gets at it." },
    { id = "n_big", cat = "race", when = { race = "Tauren" },
      text = "Careful, please. These shelves were built for orcs, and you're a good deal wider than an orc." },
    { id = "n_shaman", cat = "class", when = { class = "SHAMAN" },
      text = "A shaman. Haromm buys his powders here, and he never knocks anything over, so I'm disposed to like your kind." },
    { id = "n_alch", cat = "craft", when = { profession = "Alchemy" },
      text = "An alchemist, by the stains on your fingers, and you'll be wanting my vials, so ask before you reach for anything." },
  },

  start = "hello",
  nodes = {
    rt_pois = {
      lines = {
        { id = "rt_pois_d", narr = "He straightens a vial that was already perfectly straight.", text = "Every week, and I tell them all the same thing: I sell the bottle, not what goes into it. The rogues buy my thinnest vials, and I know very well what they fill them with in the back of the inn. So long as it isn't done on my shelf, it's none of my business." },
      },
      choices = {
        { text = "Do the rogues really prefer the thin vials?", next = "rt_po_thin" },
        { text = "Has anyone ever been poisoned by mistake?", next = "rt_po_mistake" },
        { text = "Poison is a coward's weapon. You shouldn't sell to them.", next = "rt_po_coward", fx = { align = { honor = 1 } } },
        { text = "A blade's a blade. Sell them whatever they want.", next = "rt_po_sell", fx = { align = { honor = -1 } } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    rt_po_thin = {
      lines = { { id = "rt_po_thin_d", text = "Quick, or so I'm told. A narrow neck lets them coat a blade without wasting a drop. I don't ask for details. I only order more from the caravans and charge a little extra for the trouble." } },
      choices = {
        { text = "A sensible way to stay out of it.", next = "BACK", reply = "It's kept me out of a good deal more than poison.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    rt_po_mistake = {
      lines = { { id = "rt_po_mistake_d", text = "Once, in the camps, when a guard mixed up a tonic and a rat bane because the labels had washed off in the rain. He lived, but only just, and he never trusted anything I handed him again. That's why I wax my labels now, and why I'll shout at you if you touch them." } },
      choices = {
        { text = "Then I'll keep my hands off the labels.", next = "BACK", reply = "Good. Your elbows too, while you're at it.", fx = { affinity = 1 } },
        { text = "Let's speak of something else.", next = "BACK" },
      },
    },
    rt_po_coward = {
      lines = { { id = "rt_po_coward_d", text = "Some of the old warriors in the hall say the same, and they say it loudly. But the Horde has fewer of us than it has enemies, and I'd sooner a rogue came home with a coward's dagger than didn't come home at all. I'll keep selling the bottles." } },
      choices = {
        { text = "That's a fair answer, Rartar.", next = "BACK", reply = "It's a practical one, which is the only kind I keep on this shelf.", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    rt_po_sell = {
      lines = { { id = "rt_po_sell_d", text = "Whatever they want, so long as they pay and they label it. I'll not have an unmarked vial leave this shelf, whatever's in it. A rogue who forgets which flask is which has a very short career." } },
      choices = {
        { text = "Labels first, then.", next = "BACK", reply = "Always labels first. You're learning, and I'm almost pleased.", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hall = {
      lines = {
        { id = "hl_default", text = "Rogvar brews at the back, Thultazor sells reagents two tables down, and Banalash has the trade goods by the door. Kartosh the warlock comes by for things I'd rather not name, and he always pays in exact coin, which I appreciate." },
      },
      choices = {
        { text = "Every vial should be exactly what its label says.", next = "BACK", reply = "Yes! A label is a promise, and I keep every one of mine in order.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Swap the labels; nobody can tell one green vial from another.", next = "BACK", reply = "I can tell, and so can whoever drinks it. Get away from my shelf.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "You and Thultazor sell much the same wares.", next = "hall_thultazor" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hall_thultazor = {
      lines = {
        { id = "ht_default", text = "We do not, and he'd say the same. He sells what goes into a spell, and I sell what goes into a bottle, and we agreed long ago that anyone who asks for both gets sent to the nearer table. It has kept the peace." },
      },
      choices = {
        { text = "A sensible treaty.", next = "BACK", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    herbs = {
      lines = {
        { id = "hb_default", text = "Plenty, if you know where to look. Blindweed comes up along the water's edge, liferoot grows on the banks, and there's a good deal of swamp moss if you can stand the smell. The trouble is everything that lives beside them." },
      },
      choices = {
        { text = "What lives beside them?", next = "herbs_danger" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    herbs_danger = {
      lines = {
        { id = "hd_default", text = "Crocolisks in the shallows, jaguars in the reeds, and the Lost Ones at the Fallow Sanctuary, who take a gatherer for a trespasser. I've had three herbalists stop coming, and only one of them told me why." },
      },
      choices = {
        { text = "Then your stock is hard won.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xherb = {
      lines = {
        { id = "xh_default", text = "Blindweed along the Misty Reed shore and the pools west of the gate, and liferoot wherever the bank is steep. Cut it clean, wrap it in oilcloth the moment it's out of the mud, and bring it here the same day." },
      },
      choices = {
        { text = "Oilcloth, and the same day. Understood.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xwar = {
      lines = {
        { id = "xwr_default", text = "I did, and so did every orc my age. I carried the healers' satchels and kept the salves from spilling while warlocks shouted over my head. It taught me to label everything, and to stand well back from anyone who glows." },
      },
      choices = {
        { text = "Careful hands were worth as much as axes.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Rartar, and these are my supplies: vials, flasks, a few reagents that keep in the damp. If you're an alchemist, you'll know what you need, and if you're not, you'll want to ask Rogvar the alchemist first." },
        { id = "h_alch", when = { profession = "Alchemy" },
          text = "An alchemist, and a working one by the look of you, so you'll know that the swamp air ruins anything that isn't stoppered. I keep the stoppers tight, so what do you need?" },
        { id = "h_lock", when = { class = "WARLOCK" },
          text = "A warlock, and I can see you eyeing the dark bottles, but those are for Rogvar's work and not for whatever you're summoning. The ordinary vials are on the left." },
      },
      again = {
        { id = "h_again", text = "Carefully, now. Nothing on these shelves likes to be rushed." },
        { id = "h_again2", text = "Tuck your elbows in, and I'll answer." },
        { id = "h_again3", text = "Yes? Mind the lower shelf while you ask." },
      },
      choices = {
        { text = "Let me see your stock.", next = "BUSINESS" },
        { text = "Do folk ever come to you asking for poisons?", next = "rt_pois" },
        { text = "Does the order of the shelf really matter so much?", next = "order" },
        { text = "What's Rogvar like to work beside?", next = "rogvar" },
        { text = "What does the swamp do to reagents?", next = "damp" },
        { text = "Do you stock anything rare for an alchemist?", next = "xalch", when = { profession = "Alchemy" } },
        { text = "Who else works out of this hall?", next = "hall" },
        { text = "Something useful must grow in all this mud.", next = "herbs" },
        { text = "I gather my own herbs. What grows near Stonard?", next = "xherb", when = { profession = "Herbalism" } },
        { text = "Did you serve in the war, Rartar?", next = "xwar", when = { race = "Orc" } },
        { text = "I'll keep my elbows to myself.", next = "END" },
      },
    },

    order = {
      lines = { { id = "or_default", text = "Ask anyone about the day of the smoke. A grunt knocked a jar of firebloom into a crate of swamp moss, and the smoke closed the hall for a day. Since then, everything that burns sits far from everything that's damp, and everything that's both sits under my bed." } },
      choices = {
        { text = "Under your bed?", next = "order_bed" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    order_bed = {
      lines = { { id = "orb_default", text = "Where I can keep an eye on it, yes, and before you laugh, I've slept beside worse things in the war. A bottle that might catch fire is a quiet neighbour next to some of the orcs I shared a tent with." } },
      choices = { { text = "That's fair. Something else.", next = "BACK", fx = { trait = { witty = 1 } } } },
    },

    rogvar = {
      big = true,
      lines = { { id = "ro_default", text = "Rogvar is the finest alchemist in Stonard and the messiest, and he'll tell you the mess is where the discoveries live. I sweep up after him and say nothing, mostly, though I do keep a count of the scorch marks." } },
      choices = {
        { text = "Discoveries need a little chaos. Let him work.", next = "BACK", reply = "Let him, I do, and I sweep. But somebody has to count what he's broken before it breaks someone.", fx = { align = { order = -1 } } },
        { text = "Careful work saves lives. You're right to keep count.", next = "BACK", reply = "Someone agrees with me at last! Don't tell Rogvar, or he'll sulk in the fumes for a week.", fx = { align = { order = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    damp = {
      lines = { { id = "da_default", text = "It gets into everything, so powders cake, oils turn and dried herbs go black in a week if they're left open. I wax the corks and keep the crates up off the floor, and still I lose a tenth of what comes in." } },
      choices = {
        { text = "Can anything be done about it?", next = "damp_fix" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    damp_fix = {
      lines = { { id = "daf_default", text = "Buy what you need and use it quickly, which is good advice for an alchemist anywhere and the only advice that works in this swamp. Whatever you carry out into those reeds, carry it stoppered." } },
      choices = { { text = "Understood. Something else.", next = "BACK" } },
    },

    xalch = {
      lines = { { id = "xa_default", text = "Rare is a big word for a shelf in a swamp, but I keep the good vials when the caravans bring them, and Rogvar teaches the hard recipes to those who've earned them. If you're past what I sell, he's the one to see." } },
      choices = { { text = "I'll talk to Rogvar. Something else.", next = "BACK" } },
    },
  },

  topics = {
    background = { { id = "tp_ba", text = "I mixed salves for the healers in the camps, and when they let us out I kept mixing. Rogvar does the clever work now, and I make sure he has something to do it with." } },
    _none = { { id = "tp_none", text = "That's not on my shelf. Try Rogvar, or try the hall." } },
  },
}

---------------------------------------------------------------------------
-- Banalash, trade supplies
---------------------------------------------------------------------------
P:NPC {
  key = "banalash", id = TODO_NPC("Banalash"), name = "Banalash", title = "Trade Supplies",
  bible = "bibles/stonard_trades.md", role = "vendor", tier = "service",
  communities = { "stonard" }, temper = { "shrewd" }, values = { "practical", "ambitious" },
  notices = { "craft", "purse" },

  impression = {
    first = "He keeps a running tally of who owes him what.",
    third = "{name} met Banalash, the trade supplier at Stonard.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back again! I've thread, flux and dye fresh off the long road, and you're the first to see it." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Everything here came a long way and the price knows it, so don't waste my time haggling." },
    { id = "g_default", text = "Thread, flux, dye, salt and needles, and all of it came a long way to get here, so the prices know it." },
    { id = "g_back", when = { metBefore = true }, text = "Back again! You'll be wanting more of the same, I suppose, and I've got it, at the same price as last time, near enough." },
  },

  notice = {
    { id = "n_craft", cat = "craft", when = { profession = { "Tailoring", "Leatherworking", "Blacksmithing" } },
      text = "A crafter, and your hands say you've been working, so you'll be wanting supplies and not small talk." },
    { id = "n_rich", cat = "purse", when = { money = { min = 200000 } },
      text = "That's a heavy purse for a swamp road, friend, so keep it closer, and spend some of it here where it's safe." },
  },

  start = "hello",
  nodes = {
    w8_odd = {
      lines = { { id = "w8_odd_a", text = "A warlock wanted forty yards of black silk and a bushel of salt, and paid in advance, which nobody does. I didn't ask, and two days later the mist over the town turned purple for an evening, and I still didn't ask." } },
      choices = {
        { text = "Was it Greshka's doing?", next = "w8_odd2" },
        { text = "Some questions aren't worth asking.", next = "w8_odd2" },
        { text = "I'm a tailor. Forty yards of silk is a fortune.", next = "w8_odd2_g", when = { profession = "Tailoring" } },
        { text = "I'd like to talk about something else, Banalash.", next = "BACK" },
      },
    },
    w8_odd2 = {
      lines = {
        { id = "w8_odd2_a", text = "I don't name names, as I've said, but the ledger says the coin was warm and smelled of brimstone. A trader learns which questions cost money and which cost more than money, and I never ask the second kind." },
      },
      choices = {
        { text = "I'll stay out of it.", next = "BACK" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    w8_odd2_g = {
      lines = {
        { id = "w8_odd2_tl", when = { profession = "Tailoring" }, text = "It was, and I'd have charged double if I'd known what it was for. Next time a buyer wants silk by the forty yards, I'll send them to you, and you can find out what the purple was." },
      },
      choices = {
        { text = "I'll stay out of it.", next = "BACK" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    ban_cr1 = {
      lines = {
        { id = "ban_cr1_1", text = "By heart, because what a body buys tells you more than what they say. Thralosh buys thread by the spool and complains about every spool, Gharash buys flux and never complains about anything, and Rogvar's alchemists buy empty vials as if they meant to bottle the whole swamp." },
      },
      choices = {
        { text = "What does Thralosh complain about?", next = "ban_cr2" },
        { text = "Let's speak of something else, Banalash.", next = "BACK" },
      },
    },
    ban_cr2 = {
      lines = {
        { id = "ban_cr2_1", text = "The colour, the twist, the wax, and the price, in that order, every time. Then he buys twice what he needs, because he knows the next caravan might not come, and that's the closest he'll ever get to admitting I'm worth the trouble." },
      },
      choices = {
        { text = "So you two are friends, in your way.", next = "ban_cr3" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    ban_cr3 = {
      lines = {
        { id = "ban_cr3_1", text = "We're traders, which is better than friends, because a friend can let you down and a trader always has to come back. I'd stand with him if the ogres came over the wall, mind, and he'd pretend he hadn't seen me there." },
      },
      choices = {
        { text = "Let's speak of something else, then.", next = "BACK" },
      },
    },
    ban_car1 = {
      lines = {
        { id = "ban_car1_1", text = "Rough is a kind word for it. The road from Grom'gol runs through the jungle, past the trolls and the raptors, and then up through Deadwind Pass, where the drivers whip the kodos hard and don't look at the tower." },
      },
      choices = {
        { text = "What do they fear in the pass?", next = "ban_car2" },
        { text = "I've driven that road myself.", next = "BACK", reply = "Then you've felt the silence in that pass, which is worse than any ambush. Every driver has a story about it, and none of them will tell it twice.", when = { faction = "Horde", minLevel = 35 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    ban_car2 = {
      lines = {
        { id = "ban_car2_1", text = "The silence, they say, which is worse than any ambush, because you can't fight it. Every driver I know has a story about that pass, and none of them will tell it twice, so I've stopped asking and just pay them extra." },
      },
      choices = {
        { text = "That's a fair price for fear. Something else.", next = "BACK" },
      },
    },
    bn_learn = {
      lines = {
        { id = "bn_learn_l", narr = "He sets down his tally-board and gives you a long, flat look.", text = "In the internment camps, when the humans kept us penned like livestock. A guard would sell you a blanket for a carved bone, or for a straight answer about who was planning what. I learned what a thing was worth to the one who didn't have it, and I've been learning it ever since." },
      },
      choices = {
        { text = "What did you trade, in the camps?", next = "bn_le_camp" },
        { text = "Do you still deal with humans?", next = "bn_le_humans" },
        { text = "Selling secrets to camp guards was no honest trade.", next = "bn_le_shame", fx = { align = { honor = 1 } } },
        { text = "You did what kept you alive. Nothing else matters.", next = "bn_le_alive", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else, Banalash.", next = "BACK" },
      },
    },
    bn_le_camp = {
      lines = { { id = "bn_le_camp_l", text = "Carvings, mostly, and the odd rabbit snared under the fence. I never sold out another orc, whatever the others whispered. The guards wanted names, so I sold them gossip about their own sergeants instead, and they paid better for that." } },
      choices = {
        { text = "Clever. Their own sergeants.", next = "BACK", reply = "Guards hate sergeants more than they hate orcs. That was the first lesson of the camps.", fx = { affinity = 1 } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    bn_le_humans = {
      lines = { { id = "bn_le_humans_l", text = "When the price is right, through the goblins, who will sell anything to anyone. A bolt of linen doesn't remember what flag it was woven under. I do, though, and I charge them double for the memory." } },
      choices = {
        { text = "Double seems fair.", next = "BACK", reply = "Thralosh says it should be triple. I'm the soft one, apparently." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    bn_le_shame = {
      lines = { { id = "bn_le_shame_l", narr = "His jaw tightens, but his voice stays level.", text = "Easy words from a full belly. When the Warchief broke the camps, every orc walked out with nothing but what they had kept, and I had kept my wits. I've never told a lie over this counter, and that is my honour, whatever you think of the rest." } },
      choices = {
        { text = "Fair enough. Your counter is honest.", next = "BACK", reply = "It is. Check the scales yourself, if you like." },
        { text = "Let's speak of something else.", next = "BACK" },
      },
    },
    bn_le_alive = {
      lines = { { id = "bn_le_alive_l", text = "Nothing else? There is always something else, or we'd be no better than the humans who penned us. I kept myself alive and I kept my word to my own, and that line mattered. Remember it, if you ever have to bargain from a cage." } },
      choices = {
        { text = "I'll remember that.", next = "BACK", reply = "Good. It's the only free advice I give." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Banalash, trade supplies. Anything a crafter needs I can sell you, and anything I can't sell you, I can tell you who's got it and what they'll charge." },
        { id = "h_tailor", when = { profession = { "Tailoring", "Leatherworking" } },
          text = "A tailor or a tanner, and you'll want thread that doesn't rot in the damp, which I've got, and dye that doesn't run, which I've mostly got." },
        { id = "h_troll", when = { race = "Troll" },
          text = "A troll, and you'll be wanting needles for fishing line as much as for cloth, I expect. I keep both, and I charge the same for both, which is a bargain if you're a troll and a robbery if you're a tailor." },
      },
      again = {
        { id = "h_again", text = "Something else? Every question's free, but the thread isn't." },
        { id = "h_again2", text = "I'm listening, and I'm counting." },
      },
      choices = {
        { text = "Goods carried this far deserve a fair price, not a gouging one.", next = "BACK", reply = "That's the balance I try to strike, and it's harder than it sounds out here.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Nobody else out here sells thread, so name your price.", next = "BACK", reply = "I could, and then the caravans would stop coming, and nobody would sell anything at all.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "What have you got?", next = "BUSINESS" },
        { text = "Where did an orc learn to haggle like you do?", next = "bn_learn" },
        { text = "Where do your goods come from?", next = "goods" },
        { text = "Who owes you the most in Stonard?", next = "ledger" },
        { text = "Your prices run high, don't they?", next = "prices" },
        { text = "Does your thread really hold up in the damp?", next = "xtailor", when = { profession = { "Tailoring", "Leatherworking" } } },
        { text = "You know every crafter in Stonard by their purchases.", next = "ban_cr1" },
        { text = "The caravans pass through some rough country.", next = "ban_car1" },
        { text = "What's the strangest order you've ever filled?", next = "w8_odd" },
        { text = "I'll be on my way.", next = "END" },
      },
    },

    goods = {
      lines = { { id = "go_default", text = "Booty Bay, mostly, by way of the caravans to Grom'gol, and a little from Kargath when the riders bring it. The goblins sell to everyone and charge the Horde the same as the Alliance, which I've always thought was the most honest thing about them." } },
      choices = {
        { text = "You like dealing with goblins?", next = "goods_goblins" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    goods_goblins = {
      lines = { { id = "gog_default", text = "I like that I always know where I stand with a goblin, which is a step behind him and two coins short. Once you know that, you can plan around it, and I plan very carefully." } },
      choices = { { text = "Smart. Something else.", next = "BACK", fx = { trait = { witty = 1 } } } },
    },

    ledger = {
      lines = { { id = "le_default", text = "I don't name names, but I'll say that a certain cook buys more salt than any orc could eat and pays for it in stew. And a certain smith pays on time to the day, so he gets the good flux." } },
      choices = {
        { text = "This cook pays you in stew?", next = "ledger_stew" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    ledger_stew = {
      lines = { { id = "les_default", text = "Aye, and it's good stew, though you didn't hear it from me. My ledger says he owes me forty bowls, and I'm eating my way through the debt." } },
      choices = { { text = "Sounds like a good bargain. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },

    prices = {
      big = true,
      lines = { { id = "pr_default", text = "Follow that thread back with me: across the sea, down the coast, through the jungle and up the swamp road, with a toll on every leg. I could sell cheaper, I suppose, if I didn't want to eat." } },
      choices = {
        { text = "A merchant has a right to his margin. Charge what you must.", next = "BACK", reply = "Thank you. You'd be amazed how many grunts think thread grows on trees in the swamp.", fx = { align = { honor = -1 } } },
        { text = "The Horde's soldiers shouldn't pay a merchant's margin.", next = "BACK", reply = "They shouldn't, and I'd lower it if the tolls came down. Take it up with the trolls on the coast, not me.", fx = { align = { honor = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    xtailor = {
      lines = { { id = "xt_default", text = "It holds up better than anything else you'll find south of Kargath, because I buy the waxed spools that sailors use for their sails. It costs more, and it's worth it, and I'll say that to anyone who asks." } },
      choices = { { text = "I'll take your word. Something else.", next = "BACK" } },
    },
  },

  topics = {
    background = { { id = "tp_ba", text = "I ran supplies for a war band once, and found I liked counting the crates better than carrying them. So now I count them here." } },
    _none = { { id = "tp_none", text = "I don't deal in that. If it comes on a caravan, though, I'll let you know the price." } },
  },
}

---------------------------------------------------------------------------
-- Gharash, blacksmithing supplies
---------------------------------------------------------------------------
P:NPC {
  key = "gharash", id = TODO_NPC("Gharash"), name = "Gharash", title = "Blacksmithing Supplies",
  bible = "bibles/stonard_trades.md", role = "vendor", tier = "service",
  communities = { "stonard" }, temper = { "steady" }, values = { "craft", "practical" },
  notices = { "craft" },

  impression = {
    first = "He calls the swamp the worst place for ironwork, then works it.",
    third = "{name} met Gharash, who sells blacksmithing supplies at Stonard.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back at my forge! The coal's dry today, and I'd sooner sell it to you than to anyone else in Stonard." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Take your coal and flux and go; the rain's coming, and I don't want you under my awning." },
    { id = "g_default", text = "Flux, coal, whetstones and hammers, so if you need to work iron, you've come to the right orc." },
    { id = "g_back", when = { metBefore = true }, text = "Back at my forge, good, because the coal's dry today and I want to sell it before the rain gets to it." },
  },

  notice = {
    { id = "n_rust", cat = "kit", when = { durability = { max = 0.3 } },
      text = "Your gear's gone orange at the rivets, which is the swamp's doing. See to it today, because tomorrow it'll be worse." },
    { id = "n_orc", cat = "race", when = { race = "Orc" },
      text = "An orc who looks after {g:his|her} own steel, I hope. Half the grunts here wait until the axe head falls off." },
    { id = "n_miner", cat = "craft", when = { profession = "Mining" },
      text = "That's a miner's pick on your pack, and it's seen use. If you've ore to sell, I'm listening." },
    { id = "n_smith", cat = "craft", when = { profession = { "Blacksmithing", "Mining" } },
      text = "A smith, by your forearms, and a good one, I'd guess, since you've still got all your fingers." },
  },

  start = "hello",
  nodes = {
    gh_appr = {
      lines = {
        { id = "gh_appr_d", narr = "He sets his hammer down and wipes his brow with a sooty wrist.", text = "Two of them at the moment, and both were born in the internment camps. They'd never held anything heavier than a camp shovel until they came here, and they swing a hammer as though someone might still take it from them. I like them both, though I'll not tell them so." },
      },
      choices = {
        { text = "What are their names?", next = "gh_ap_names" },
        { text = "Are they any good yet?", next = "gh_ap_good" },
        { text = "Teach them the old clan ways of the forge.", next = "gh_ap_old", fx = { align = { order = 1 } } },
        { text = "Teach them what works. Old ways nearly ruined our people.", next = "gh_ap_new", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    gh_ap_names = {
      lines = { { id = "gh_ap_names_d", text = "Murg and Tagga, brother and sister, and they argue over the bellows like two crows over a fish. Tagga has the better eye and Murg the stronger arm, and if they ever stop arguing long enough to work together, they'll outdo me." } },
      choices = {
        { text = "You sound proud of them.", next = "BACK", reply = "Proud enough. Don't repeat it near the forge, or I'll never get any work out of them.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    gh_ap_good = {
      lines = { { id = "gh_ap_good_d", text = "Not yet, and there's no shame in that. Murg cracked a whole bar last week by quenching it too fast, and he sulked for a day. I told him I've cracked a hundred, and he looked at me as though I'd confessed to a murder." } },
      choices = {
        { text = "Every smith has cracked a bar.", next = "BACK", reply = "Every smith worth the name, aye. The ones who say otherwise are lying or idle.", fx = { affinity = 1 } },
        { text = "Let's speak of something else.", next = "BACK" },
      },
    },
    gh_ap_old = {
      lines = { { id = "gh_ap_old_d", text = "Some of them, aye. My father's clan sang at the anvil to keep time, and I've taught them the songs, because the rhythm matters more than the words. But I'll not teach them the blood marks my grandfather cut into his blades, and we're well rid of that part." } },
      choices = {
        { text = "The songs are worth keeping.", next = "BACK", reply = "They are. Tagga sings flat, mind you, but she keeps the beat.", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    gh_ap_new = {
      lines = { { id = "gh_ap_new_d", text = "There's truth in that, and I'll not pretend otherwise. They learn what keeps steel sound in a swamp, and if that isn't how a clan forge did it, so be it. Still, a smith with no songs is a lonely smith, and I'd not wish that on them." } },
      choices = {
        { text = "Then give them a few new songs.", next = "BACK", reply = "Ha! I've no voice for making songs, but perhaps they'll make their own.", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    stonard = {
      lines = {
        { id = "sn_default", text = "Busy enough, for an outpost. Hartash makes the weapons and Grimnal sells the mail and plate, and both of them need coal, flux and whetstones every day. Thralosh has the cloth and leather, so he needs nothing from me and says so often." },
      },
      choices = {
        { text = "Honest iron starts with honest coal.", next = "BACK", reply = "Now that's a smith's thinking. Bad coal makes brittle steel, and brittle steel breaks in battle.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Mix a little wet coal in; nobody weighs it twice.", next = "BACK", reply = "I weigh it twice, and so does every smith in this camp. Try it and see.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Who decides what the forge makes first?", next = "stonard_ruag" },
        { text = "A town this size, and three armourers.", next = "stonard_why" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    stonard_ruag = {
      lines = {
        { id = "sr_default", text = "Dispatch Commander Ruag does, and it's always the same order: the grunts on the wall first, the scouts second, and everyone else when there's iron left. I don't argue, because he's the one who counts the dead." },
      },
      choices = {
        { text = "The wall first is the right order.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    stonard_why = {
      lines = {
        { id = "sy_default", text = "Safe? Stonard has never once been safe, and it was the Horde's first stronghold on this world. There are Lost Ones in the marsh, murlocs on the coast, and the humans' keep watching us from the Blasted Lands. So we stay armed, and three forges stay busy." },
      },
      choices = {
        { text = "Then your coal matters more than most.", next = "BACK", fx = { affinity = 1 } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    caravans = {
      lines = {
        { id = "cv_default", text = "Goblins out of Booty Bay, with mules up to their bellies in mud by the time they reach the gate. They charge for the mud too. Banalash deals with them for the trade goods, and I stand behind him and look at the ore before he pays." },
      },
      choices = {
        { text = "Do they ever try to cheat you?", next = "caravans_cheat" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    caravans_cheat = {
      lines = {
        { id = "cc_default", text = "Once. There was slag at the bottom of every sack, under a hand's depth of good iron. I emptied the sacks at their feet, and they have brought clean ore ever since, and smiled while they did it." },
      },
      choices = {
        { text = "A goblin respects a buyer who checks the sack.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xmine = {
      lines = {
        { id = "xm_default", text = "There's iron in the southern hills and mithril deeper in, but the Dreadmaul ogres sit on it. Go if you must, and go quietly, and if you come back with more than you need, I'll pay better than any goblin." },
      },
      choices = {
        { text = "I'll bring you the first sack.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xwar = {
      lines = {
        { id = "xw_default", text = "Oil, every night, and a dry rag before the oil. Hang your mail by the fire and never leave it in a pack. It's dull work, but a link that rusts through is the one the spear finds." },
      },
      choices = {
        { text = "Then sell me oil and a whetstone.", next = "BUSINESS" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Gharash, and I keep the forge supplies for the town. If you're a smith, you'll find what you need here, and if you're not, I'll sell you a whetstone and you can pretend." },
        { id = "h_smith", when = { profession = "Blacksmithing" },
          text = "A smith, good, because I like talking to someone who knows what flux is for. What do you need, and how much of it?" },
        { id = "h_dwarf", when = { race = "Dwarf" },
          text = "A dwarf at an orc's forge, in Stonard? I won't ask how you got through the gate, but I'll admit your people know iron, and I'll sell to you if you're quick." },
      },
      again = {
        { id = "h_again", text = "Something else? The coal's waiting." },
        { id = "h_again2", text = "I'll keep the fire going while you talk." },
        { id = "h_again3", text = "Talk over the bellows if you must." },
      },
      choices = {
        { text = "Let me see the supplies.", next = "BUSINESS" },
        { text = "Do you take on apprentices at the forge?", next = "gh_appr" },
        { text = "Is the swamp a bad place to work iron?", next = "swamp" },
        { text = "Where does your ore come from?", next = "ore" },
        { text = "Do you work with Hartash, the weaponsmith?", next = "hartash" },
        { text = "What's the secret to working iron in the damp?", next = "xsmith", when = { profession = "Blacksmithing" } },
        { text = "Stonard keeps a good many smiths busy.", next = "stonard" },
        { text = "Where does your ore come from, Gharash?", next = "caravans" },
        { text = "I mine my own ore. Is there iron worth the risk?", next = "xmine", when = { profession = "Mining" } },
        { text = "My armour takes a beating. What keeps rust off?", next = "xwar", when = { class = { "WARRIOR", "SHAMAN", "HUNTER" } } },
        { text = "I'll be going.", next = "END" },
      },
    },

    swamp = {
      lines = { { id = "sw_default", text = "Damp coal smokes instead of burning, and the iron rusts between the forge and the quench. I spend my mornings keeping things dry and my evenings fixing what got wet anyway." } },
      choices = {
        { text = "Couldn't you move the forge somewhere drier?", next = "swamp_move" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    swamp_move = {
      lines = { { id = "swm_default", text = "And leave Stonard without one? There's no drier ground for a day in any direction, except the Blasted Lands, and I'd sooner have the damp than the demons." } },
      choices = { { text = "Fair point. Something else.", next = "BACK" } },
    },

    ore = {
      big = true,
      lines = { { id = "or_default", text = "From the caravans, mostly, though there's iron in the hills to the south, under Dreadmaul ground. The Commander won't send miners there, and I don't blame him, though it galls me to buy ore from goblins when there's ore a day's walk away." } },
      choices = {
        { text = "Send the miners in with guards. Take what's yours.", next = "BACK", reply = "With guards, aye, and that's what I keep telling the Commander. He keeps saying no, and I keep running short.", fx = { align = { order = -1 } } },
        { text = "The Commander's right to keep them safe.", next = "BACK", reply = "Safe and poor, aye, and that's Stonard. I'll keep working with what the caravans bring.", fx = { align = { order = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    hartash = {
      lines = { { id = "ha_default", text = "When the caravans bring good ore, aye, and we make blades between us that are better than either of us makes alone. He'll tell you he does the real work, and I let him, because he's got the louder voice." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },

    xsmith = {
      lines = { { id = "xs_default", text = "Keep your coal under oiled hide and your flux in a sealed jar, and quench in oil instead of water when you can afford it. The swamp wants everything you make, so give it nothing it can reach." } },
      choices = { { text = "I'll remember that. Something else.", next = "BACK", fx = { trait = { patient = 1 } } } },
    },
  },

  topics = {
    background = { { id = "tp_ba", text = "I worked a forge for a war band, and when the war band settled, so did I. The forge is all I've ever really wanted." } },
    _none = { { id = "tp_none", text = "I know iron. Ask Thultash the cook about the rest, because he'll talk for hours." } },
  },
}
