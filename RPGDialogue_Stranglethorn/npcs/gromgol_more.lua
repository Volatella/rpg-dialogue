-- Grom'gol, the rest of the camp: the zeppelin tower, the wind riders and the supply tent. Voice: bibles/stranglethorn.md
local P = RPGDialogueAPI:Pack("rpgd.stranglethorn")
local TODO_NPC = P.TODO_NPC

P:NPC {
  key = "nezraz", id = TODO_NPC("Nez'raz"), name = "Nez'raz",
  bible = "bibles/gromgol_more.md", role = "flightmaster", tier = "service",
  communities = { "gromgol" }, temper = { "chatty" }, values = { "greedy", "practical" },
  notices = { "race", "weary" },

  impression = {
    first = "He swears the zeppelins are perfectly safe a little too often.",
    third = "{name} met Nez'raz, the goblin zeppelin master at Grom'gol.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back again, pal, my most loyal flyer! You've ridden this tower so often I oughta name a ballast bag after ya." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. Ticket, tower, zeppelin, pal, in that order, and no chit-chat on the way up." },
    { id = "g_default", text = "The zeppelin to Orgrimmar leaves soon, or late, or soon-ish anyway, pal, so stay near the tower and keep your ticket where you can find it!" },
    { id = "g_back", when = { metBefore = true }, text = "Back again! You're a regular, pal, and regulars get my best smile, which is free." },
  },

  notice = {
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "Whoa, whoa, a big one! Stand in the middle of the deck when you ride, pal, so the zeppelin doesn't list to one side, because the Cartel bills me for every degree." },
    { id = "n_weary", cat = "weary", place = "before", when = { resSick = true },
      text = "You look rough, buddy. Sit at the top of the tower while you wait, because nothing in the jungle climbs this high, mostly, and the view's free." },
  },

  start = "hello",
  nodes = {
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "Absolutely! You don't get airsick, you don't panic, and if anything happens, which it won't, you can heal yourself, which saves me on the paperwork. I'd put you on a poster if I thought the Horde would buy it, but the orcs get nervous about the Light, I've noticed." } },
      choices = {
        { text = "Don't sell anyone false promises about your zeppelins.", next = "BACK", reply = "False? Pal, I'd never! Everything I promise is true right up until it isn't, and then it's an act of the elements, which is in the small print.", fx = { align = { honor = 1 } } },
        { text = "Put me on the poster. A little legend never hurt.", next = "BACK", reply = "Now you're talkin', pal! Big smile, glowing hand, and the caption says the Horde's safest zeppelin, I'm seein' it already.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "We patched it with goblin genius and a lot of spare rope, and the zeppelin only dipped a bit over the Barrens. Warriors always get restless on the ride, so stand at the rail and glare at the clouds, and you'll reach Orgrimmar with every rope where it should be." } },
      choices = {
        { text = "Fair. A warrior keeps discipline, even on a zeppelin.", next = "BACK", reply = "Exactly, pal, and a disciplined warrior is a warrior who doesn't put an axe through my envelope. I like you already.", fx = { align = { order = 1 } } },
        { text = "If I'm bored, I'll swing my axe wherever I please.", next = "BACK", reply = "Whoa, whoa, not in my gondola, buddy! You swing that axe near the gasbag and you're payin' for a whole new zeppelin.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Some do, and raptors are the worst, because they panic when the ground goes away and then they bite whoever's nearest. Keep your beast low and close, talk to it the whole way, and it'll land in Orgrimmar a happier animal than it took off." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Some do, and raptors are the worst, because they panic when the ground goes away and bite whoever's nearest. Keep your beast low and close, talk to it the whole way, and it'll land in Orgrimmar a happier animal. And {pet} looks sturdy enough, but I'll stand well back during the launch, pal, no offense meant." },
      },
      choices = {
        { text = "I'll keep my beast close and calm the whole way.", next = "BACK", reply = "Smart passenger, pal. A calm beast is a happy beast, and a happy beast doesn't bite my crew.", fx = { align = { order = 1 } } },
        { text = "My beast'll ride how it likes. It's a wild animal.", next = "BACK", reply = "Wild animal, sure, and a wild bill if it bites my crew, pal. Keep it on a short leash or keep it on the ground.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xhcast = {
      big = true,
      lines = { { id = "xhcast_default", text = "Better have a spell that floats, pal, because the jungle down there is all teeth. We had one come down hard over the coast once, nothing exploded, much, and the crew who walked out of the trees didn't want to talk about the walk." } },
      choices = {
        { text = "Then let's make sure it doesn't. Check those engines.", next = "BACK", reply = "Pal, I check those engines every day, twice, with a very large wrench. Go on, you're welcome to watch, but don't touch the red lever.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "If it goes down, I'm jumping first and asking later.", next = "BACK", reply = "That's the spirit, pal, though you'll be jumpin' into the jungle, which is worse. Let's just say I appreciate a passenger with a plan.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "All the time, and I tell the passengers it's perfectly safe, which is a lie I'm paid very well to tell. Put a shaman aboard, though, and the storms seem to step aside, so I've started giving your lot the good seats at no extra charge." } },
      choices = {
        { text = "Tell your passengers the truth about the storms, Nez'raz.", next = "BACK", reply = "The truth? Pal, the truth makes them scream and the screaming makes me lose customers. I'll stick with perfectly safe, thanks.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "A comforting lie keeps passengers calm. Keep telling it.", next = "BACK", reply = "You understand the business, pal! Calm passengers pay, scared ones throw up on the deck, and I charge extra for the mop.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Perfectly, pal, almost entirely, and I've only lost one crate over the side in the last month, and it was insured. The engine makes a funny noise now and then, but that's just it singing, and a happy engine is a safe engine." } },
      choices = {
        { text = "I'll trust your word. You know your zeppelin.", next = "BACK", reply = "A passenger with faith! It's an investment that pays off right up to the landing.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I'll check the engine myself, just in case.", next = "BACK", reply = "Sure, pal, go ahead, but if anything falls off, you're payin' for it. It probably wasn't important anyway.", fx = { align = { order = -1 } } },
        { text = "I have another question for you, Nez'raz.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Every mage who knows the spell, and they never even say goodbye, or pay a fare. I tell them the view's better from the zeppelin, and it's true, but they'd rather blink and be home than spend an afternoon looking at the sea." } },
      choices = {
        { text = "I'll take the zeppelin. The view's worth it.", next = "BACK", reply = "Finally, somebody who appreciates the view! Pay the fare and enjoy it, pal, because the mages don't know what they're missing.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "I'll teleport. Time is too precious to waste.", next = "BACK", reply = "Precious? Pal, you're missing out on the finest sky in Azeroth, and you're costing me a fare. Suit yourself, but you'll be sorry.", fx = { align = { light = -1 } } },
        { text = "I'll ask about something else.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Oh, they ride all the time, pal, because Thunder Bluff's a long way from anywhere and even the Earth Mother's own get tired of walking. One of your elders rode up top the whole way to Orgrimmar once, and I swear the gas bags were happier for it." } },
      choices = {
        { text = "Your zeppelins are clever, but I'd rather walk the earth, friend.", next = "BACK", reply = "Your ancestors had the sky first, sure, but we've got the fares, pal. Hop aboard, and we'll call it a rental.", fx = { align = { order = -1 } } },
        { text = "Your zeppelins haven't dropped me in the jungle yet. I respect that.", next = "BACK", reply = "Respect, now that's music to a goblin's ears, pal. A happy customer is a returning customer, and I'll take returning over dead any day.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "A shaman! You wouldn't put in a word with the air spirits about the crosswinds, would you, buddy? The last crossing nearly put us in the sea, and seawater does terrible things to an engine." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest! Say a little something for the engine, would you, pal? It's been coughing since the last crossing." },
        { id = "h_hlock", when = { class = "WARLOCK", race = { "Orc", "Scourge" } }, text = "A warlock! Your little buddy rides in the hold, pal, because the last imp we let up top set the balloon smoking." },
        { id = "h_default", key = true,
          text = "Nez'raz, zeppelin master! The ship from this tower drops off at Orgrimmar, and the sun here beats the dust there any day of the week. It's the best post on the line, if you ask me, and nobody ever does, so I've started chargin' for my opinions." },
        { id = "h_night", when = { timeOfDay = "night" },
          text = "Night runs are the quiet ones, pal, and the jungle down there sounds like it's eating itself. Up here you just hear the engine and the wind and the coins in the fare box, and that's how I like it." },
        { id = "h_roguecl", when = { class = "ROGUE" }, text = "A rogue! Now, the zeppelin's perfectly safe, pal, and I'll thank you not to go poking around the engine, because it doesn't like being poked." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Horde" }, text = "A mage! You'll be teleporting to Orgrimmar, I suppose, and leaving my zeppelin empty, which is a crying shame and a lost fare, pal." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" }, text = "A warrior! Keep that axe sheathed on the deck, pal, because the last fellow who practiced his swings up there cut through a rope we really needed." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" }, text = "A hunter! Beasts ride free on my zeppelin, pal, but if yours gets airsick, you're the one cleaning the deck." },
        { id = "h_druidcl", when = { race = "Tauren", class = "DRUID", faction = "Horde" }, text = "A tauren druid! I'll warn you now, the zeppelin's no place for a bear, chum, but if you turn into something small you could ride the rigging and save me a seat to sell." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A Forsaken paladin! Perfectly safe zeppelins, perfectly safe, and even if they weren't, you're already dead, so really you're my ideal passenger." },
      },
      again = {
        { id = "h_again", text = "Anything else, pal? The zeppelin waits for nobody, except when it does." },
        { id = "h_again2", text = "Stick around while we wait, buddy. I love a chat, and chatting's free, unlike the zeppelin." },
      },
      choices = {
        { text = "Do the zeppelins ever fly through storms on the way?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "What happens if the zeppelin goes down over the jungle?", next = "xhcast", when = { class = { "PRIEST", "WARLOCK" }, race = { "Orc", "Troll", "Scourge" } } },
        { text = "Are these zeppelins safe?", next = "safe" },
        { text = "You seem fond of this place. What's the appeal?", next = "sun" },
        { text = "You must see the whole coast from up here.", next = "view" },
        { text = "Is the zeppelin really perfectly safe, Nez'raz?", next = "xrogue", when = { class = "ROGUE" } },
        { text = "Plenty of mages must skip the zeppelin, Nez'raz.", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "What happened to the rope, Nez'raz?", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "Do beasts really get airsick on your zeppelin, Nez'raz?", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde" } },
        { text = "Do druids ride your zeppelins much, Nez'raz?", next = "xdruid", when = { class = "DRUID", faction = "Horde" } },
        { text = "Am I really your ideal passenger, Nez'raz?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "I'll catch the next one.", next = "END" },
      },
    },
    safe = {
      lines = {
        { id = "sa_default", text = "Safe as houses, pal, and goblin houses at that, which only explode on holidays! The engines hum, the bags hold, and if anything goes wrong, well, you'll be the first to know, and you'll have a great view." },
        { id = "sa_gnome", when = { race = "Gnome" },
          text = "You're a gnome, so you'll look at the engine and frown, and I'll tell you right now it works, so don't touch it. Safe as houses, really." },
      },
      choices = {
        { text = "That isn't reassuring.", next = "safe_reassure" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    safe_reassure = {
      lines = {
        { id = "sr_default", text = "It wasn't meant to be, pal, it was meant to be honest, which is rarer for a goblin. The Horde pays us well, and nobody pays well for a ship that falls down." },
      },
      choices = { { text = "Fair point. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    sun = {
      lines = {
        { id = "su_default", text = "The sun, the sea, the breeze off the coast, and nobody asking for a bribe, which is a savings all by itself. Out in Durotar the wind blows sand into the gearbox, but here it just blows the smell of the jungle into your face, and I've gotten fond of it." },
      },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    view = {
      lines = {
        { id = "vi_default", text = "Everything, pal! Trolls on the ridges, the ruins in the jungle, the Commander pacing his walls, and once a raptor that tried to climb the tower. It didn't make it, which is the best story I've got." },
      },
      choices = {
        { text = "The trolls come close?", next = "view_trolls" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    view_trolls = {
      lines = {
        { id = "vt_default", text = "They come and look and go away again. They don't like the zeppelin, I think, and I don't blame them, kid, because a big bag of gas flying over your home would make anybody nervous, especially if they'd seen one go up." },
      },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
  },

  topics = {
    background = { { id = "tp_ba", text = "I'm a goblin with a good job, a nice view, a steady wage and a tower all my own. Not much else to say, pal." } },
    advice = { { id = "tp_ad", text = "Don't lean over the rail, pal. The ones who do always find out how far down it is." } },
    booty_bay = { { id = "tp_booty_bay", text = "Booty Bay's a good town, pal, but the zeppelin here is better, and it gets you out of Booty Bay faster. That's my sales pitch, and it hasn't failed yet." } },
    ratchet = { { id = "tp_ratchet", text = "Ratchet's where a lot of zeppelin engineers got their start, pal, and most of them still have all their limbs. That's what I call a good school." } },
    thrall = { { id = "tp_thrall", text = "The Warchief signed off on these zeppelins personally, pal, and he's never once complained about the service. That's practically an endorsement." } },
    gadgetzan = { { id = "tp_gadgetzan", text = "Gadgetzan's got a few zeppelin men, but none as good as me, pal. I'd swear to it, and I'd swear to it twice." } },
    _none = { { id = "tp_none", text = "Never heard of it, pal, and if it can't ride a zeppelin, I can't help." } },
  },
}

P:NPC {
  key = "thysta", id = TODO_NPC("Thysta"), name = "Thysta",
  bible = "bibles/gromgol_more.md", role = "flightmaster", tier = "service",
  communities = { "gromgol" }, temper = { "calm" }, values = { "dutiful", "patient" },
  notices = { "race", "class", "lock_steed" },

  impression = {
    first = "She watches the ridge trolls more closely than she lets on.",
    third = "{name} met Thysta, the wind rider master at Grom'gol.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Welcome back, {class}. The riders know you now, and they lift their heads when you come up the tower." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "The riders will carry you, because they carry the Horde. Do not expect me to be pleased about it." },
    { id = "g_default", text = "The riders are ready when you are, {class}, so tell me where in the Horde's lands you need to go." },
    { id = "g_back", when = { metBefore = true }, text = "Welcome back. The riders are rested and fed, and so am I, for once, which is a small victory in this heat." },
  },

  notice = {
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "If you've a beast with you, keep it back from my riders. They've no love for strange animals." },
    { id = "n_troll", cat = "race", when = { race = "Troll" },
      text = "Darkspear. The jungle trolls on the ridges watch everyone who comes and goes from this camp, so keep your head low when you leave." },
    { id = "n_lock_steed", cat = "lock_steed", when = { aura = { 5784, 23161 } },
      text = "Every wind rider on the tower is screaming at that burning horse you left at the bottom, {class}. They saw fire like that over the old battlefields and they don't forget it, so send the beast away before you climb up." },
  },

  start = "hello",
  nodes = {
    w8_wet = {
      lines = { { id = "w8_wet_a", text = "Oil for the wings, smoke for the ticks, and dry meat, never jungle meat, because something in the raptor flesh here sours their stomachs. Durik thinks I fuss over them, and he is right, but a sick wind rider does not land gently." } },
      choices = {
        { text = "Do you sing to them, as Durik says?", next = "w8_wet2" },
        { text = "They're just beasts, surely.", next = "BACK", reply = "Beasts, yes, and so are the grunts, but a beast that trusts its handler lands gently. I sing to them, and they settle when I do." },
        { text = "I'd like to talk about something else, Thysta.", next = "BACK" },
      },
    },
    w8_wet2 = {
      lines = { { id = "w8_wet2_a", text = "I sing to them, old songs from the Valley of Spirits, and they settle when I do, which is more than the grunts do. Tell Durik that a raptor might learn some manners if he sang to his, and watch his face when you say it." } },
      choices = {
        { text = "I'll tell him.", next = "BACK" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "It doesn't worry me, but it interests the trolls on the ridges, and that worries me. Out here anything bright draws eyes, and the Bloodscalp have no love for the Light or the dead, so they'll have twice the reason to come for you." } },
      choices = {
        { text = "Let them come. I won't hide what I am.", next = "BACK", reply = "Strong words, and honorable ones, and I would expect nothing less from you. But the trolls do not care for honor, so shine if you must and keep your back to a wall.", fx = { align = { honor = 1 } } },
        { text = "I'll keep it dim and strike before they see me.", next = "BACK", reply = "That is a soldier's thinking, and it will keep you breathing. A shield that does not shine is a shield that lives to fight another day.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "They threaten everyone on the road, but they test warriors first, to see whether you'll chase them up into the ridges. Don't, because that's exactly where they want you, with spears above you and nothing behind you." } },
      choices = {
        { text = "I'll hold the road and let them come down to me.", next = "BACK", reply = "That is the warrior's way, and the right one here. Let them come down to the road and learn what the Horde is made of.", fx = { align = { order = 1 } } },
        { text = "If they test me, I'll go up and teach them a lesson.", next = "BACK", reply = "Then they will teach you instead, as they taught the last three who tried it. Stay on the road, warrior, and make them fight on your ground.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Since the walls went up, and they've never once come down while the wind riders are in the air, which tells me they're smarter than the grunts believe. A good hunter could learn their paths, and I'd sleep better knowing which way they go home." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Since the walls went up, and they've never once come down while the wind riders are aloft, so they're smarter than the grunts believe. A good hunter could learn their paths, and I'd sleep better knowing which way they go home. Your {pet} keeps looking up at the ridges, and I trust a beast's nose over a grunt's eyes." },
      },
      choices = {
        { text = "I'll scout their paths and report them plainly to the Commander.", next = "BACK", reply = "The Commander needs eyes like yours, and he will listen to a hunter sooner than to me. Report plainly, and the wind riders will fly safer for it.", fx = { align = { order = 1 } } },
        { text = "I'd rather pick them off one by one up there.", next = "BACK", reply = "Brave, but the ridges are theirs and they know every rock and root. Pick them off from below, and live to report what you saw.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xhcast = {
      big = true,
      lines = { { id = "xhcast_default", text = "Safe enough in the air, but the landings are another matter. The swamp at Stonard has things in the water, and the Badlands around Kargath have ogres and worse, so keep a spell ready when you climb down." } },
      choices = {
        { text = "I'll go ready and careful, then. Thank you.", next = "BACK", reply = "Careful riders are the ones my beasts carry home. Go well, and watch the water at Stonard, because not everything in it is a log.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I'll take my chances. Nothing out there is faster than me.", next = "BACK", reply = "Many have said that to me, and some of them are bones on the Badlands road now. Go, if you must, but do not say Thysta never warned you.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "More than to most, and I think it's because you listen to the wind instead of shouting at it. Most riders shout, and the beasts carry them anyway, but they carry a shaman as if they were glad to." } },
      choices = {
        { text = "Listening is the better way, with beasts and with spirits.", next = "BACK", reply = "You understand them, then. The beasts know who listens and who only pulls the reins, and they carry the listeners gently.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "A beast is a tool. It should carry whoever pays.", next = "BACK", reply = "A tool carries a burden, but a wind rider carries a life. Treat one like a cart and it will remember, usually over the deepest part of the jungle.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Everything that comes and goes from Grom'gol, including the wind riders, so I fly them low and fast. The Bloodscalp have archers who can hit a rider at a hundred paces, and I've lost a beast to them already." } },
      choices = {
        { text = "I'll clear the archers from the ridges.", next = "BACK", reply = "Do that and every rider here will owe you a drink. Bring me their bows and I will hang them by the roost for the trolls to see.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Fly higher. That's the simplest answer.", next = "BACK", reply = "Higher means colder, and the beasts tire, and the wind pushes us off course over the sea. I will keep flying low and fast, and pray the archers sleep.", fx = { align = { order = -1 } } },
        { text = "Let me take this another way, Thysta.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "A wind rider never forgets a smell. They remember the old Horde, when the orcs drank demon blood and the skies were full of fel fire, and they've been nervous of anything fel ever since." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "They remember the old Horde, when the orcs drank demon blood and the skies were full of fel fire. Hear them screaming in the roost now that your demon is standing here? A wind rider never forgets a smell, and neither do I." },
      },
      choices = {
        { text = "I'll keep what I carry away. The beasts deserve calm.", next = "BACK", reply = "You have my thanks for that, warlock. The beasts remember the old fire, and an old memory bites hardest.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "The beasts will learn. Times have changed.", next = "BACK", reply = "Times change, but a beast's memory does not, and neither does mine. Keep your demon away from my roost, or walk to Stonard.", fx = { align = { light = -1 } } },
        { text = "I'll ask about something else.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Gathering, mostly, and burning things in the old ruins, and once I saw a fire go green and not come back. The riders won't fly low over Zul'Gurub anymore, and wind riders aren't easy beasts to frighten." } },
      choices = {
        { text = "Whatever burns green up there must be stopped before it spreads.", next = "BACK", reply = "It must, and I would sleep easier if you were the one who stopped it. The riders will not go near those ruins, and I do not blame them.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Leave the trolls to their ruins. It isn't the Horde's fight.", next = "BACK", reply = "Perhaps, but green fire does not ask whose fight it is before it spreads. When it reaches our walls, it will be the Horde's fight soon enough.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "dd_fall_thysta", when = { deathCause = "falling" },
          text = "You fell from a height and died of it, I can see it in how you step near the edge of my tower. My wind riders don't drop anyone, so ride with them and leave the cliffs to the trolls." },

        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "A shaman. The wind riders feel the air before we do, and they've been restless all morning, so perhaps you can tell me why." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest. The riders are uneasy around the dead and the loa alike, but they'll carry you, because I ask them to." },
        { id = "h_hmage", when = { class = "MAGE", race = { "Troll", "Scourge" } }, text = "A mage. Some of you can teleport, I know, but the riders go where your spells don't reach, which is most places." },
        { id = "h_default", key = true,
          text = "Thysta, wind rider master. From Grom'gol the riders go to Kargath and Stonard, and to the goblins at Booty Bay if you've any business that far south. They are proud beasts and they carry warriors proudly, so treat them with respect." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Horde" }, text = "A rogue. You'll be wanting to scout the ridges, I suppose, and I'll warn you that the trolls up there see more than they let on." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Horde" }, text = "The wind riders don't care for your companion, so I'll ask you to keep it on the ground while I saddle your mount." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" }, text = "A warrior. The wind riders don't mind your armor, but they hate the noise of it, so climb on slowly and try not to clank." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" }, text = "A hunter. You'll have noticed the trolls on the ridges watching us, I expect, since your kind usually does." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Horde" }, text = "A druid of the Earth Mother. The jungle here isn't like Mulgore, friend; the trees have teeth, and the trolls on the ridges watch everything." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A Forsaken paladin, glowing at my perch. The trolls on the ridges will see you from a mile off, so stand behind the beasts while you wait." },
      },
      again = {
        { id = "h_again", text = "The wind riders are fed and resting, so I have time for you. An orc who keeps beasts learns patience or loses fingers." },
        { id = "h_again2", text = "Anything more? The riders are waiting, but patiently." },
      },
      choices = {
        { text = "Do the wind riders take to shamans more than to others?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "Are the routes to Stonard and Kargath safe for a lone caster?", next = "xhcast", when = { class = { "PRIEST", "MAGE" }, race = { "Orc", "Troll", "Scourge" } } },
        { text = "How do the riders like the jungle?", next = "jungle" },
        { text = "Who watches your pens from the jungle?", next = "trolls" },
        { text = "Show me where I can fly.", next = "BUSINESS" },
        { text = "What do the trolls on the ridges see, Thysta?", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "Why don't wind riders like demons, Thysta?", next = "xlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "The ridge trolls must threaten warriors on the road, Thysta.", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "How long have the ridge trolls been watching, Thysta?", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde" } },
        { text = "What do you see the trolls doing up on the ridges, Thysta?", next = "xdruid", when = { class = "DRUID", faction = "Horde" } },
        { text = "Does the Light on me worry you, Thysta?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "How do you keep the wind riders healthy in this damp?", next = "w8_wet" },
        { text = "Not now.", next = "END" },
      },
    },
    jungle = {
      lines = {
        { id = "ju_default", text = "Not at all, and they shy at every shadow in the canopy. Something in that green is always waiting to drop on them, and they know it better than we do." },
      },
      choices = {
        { text = "Do they ever get taken?", next = "jungle_taken" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    jungle_taken = {
      lines = {
        { id = "jt_default", text = "Not yet, and not while I'm watching. I keep them in the open, on high ground, and I keep my axe by the pen." },
      },
      choices = { { text = "Let me take this in another direction.", next = "BACK", fx = { trait = { cautious = 1 } } } },
    },
    trolls = {
      lines = {
        { id = "tr_default", text = "Bloodscalp, mostly, sometimes Skullsplitter. They watch us and we watch them, and so far nobody's been fool enough to start anything at this end of the camp." },
      },
      choices = {
        { text = "They should be driven off.", next = "BACK", reply = "Maybe so. But they have watched this coast longer than any orc has lived, and they will not leave quietly.", fx = { align = { light = -1 } } },
        { text = "Let them watch. It's their jungle, after all.", next = "BACK", reply = "A guest's way of thinking, and maybe that is the wiser way to live here. But they watch with spears in their hands, so I keep watching back.", fx = { align = { light = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK", fx = { learn = { "yenniku" } } },
      },
    },
  },

  topics = {
    background = { { id = "tp_ba", text = "I keep the riders, as my mother kept them for the clans before me. That's my work, and I do it well." } },
    advice = { { id = "tp_ad", text = "Fly high over the jungle, because the Bloodscalp throw spears and the gorillas throw worse." } },
    thrall = { { id = "tp_thrall", text = "The Warchief sent us to the jungle and we came, and we've held this camp under worse than rain. I'd go anywhere he asked." } },
    darkspear = { { id = "tp_darkspear", text = "The Darkspear trolls here in camp know this jungle, and the riders trust them more than they trust the orcs. That should tell you something." } },
    zul_gurub = { { id = "tp_zul_gurub", text = "The trolls at Zul'Gurub keep great bats, and some nights those bats fly over the ridge. My riders hate them, and so do I." } },
    booty_bay = { { id = "tp_booty_bay", text = "I've flown to Booty Bay more times than I can count, and every time the goblins try to sell me something before my feet touch the ground. They never succeed." } },
    _none = { { id = "tp_none", text = "I don't know that one, and I won't pretend to. Ask the Commander; he knows the camp better than I do." } },
  },
}

P:NPC {
  key = "uthok", id = TODO_NPC("Uthok"), name = "Uthok",
  bible = "bibles/gromgol_more.md", role = "vendor", tier = "service",
  communities = { "gromgol" }, temper = { "gruff" }, values = { "practical" },
  notices = { "weary", "class" },

  impression = {
    first = "He is gruff, quick and watches his stock like a hawk.",
    third = "{name} met Uthok, who sells general supplies at Grom'gol.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back for more, and I am glad of it, grunt. You buy what you need and use it well, and that is all I ask of anyone." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. Name what you want, pay for it, and go." },
    { id = "g_default", text = "Bags, ammunition and drink, all of it off the zeppelin from Orgrimmar, so tell me what you need, grunt." },
    { id = "g_back", when = { metBefore = true }, text = "Back for more, then. Good, the jungle eats supplies faster than a warband eats a boar, and I can't stock them fast enough." },
  },

  notice = {
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "Low on arrows? The jungle swallows every one you shoot, so buy double." },
    { id = "n_weary", cat = "weary", place = "before", when = { resSick = true },
      text = "You've been dead recently, by the look of you. Buy some drink and rest before you head out again." },
  },

  start = "hello",
  nodes = {
    w8_cust = {
      lines = { { id = "w8_cust_a", text = "The scouts who go out to the Mosh'Ogg mound, because they buy bags, rope and drink, and they pay quickly because they want to leave quickly. The worst are the peons, who want everything on credit and have never once repaid it." } },
      choices = {
        { text = "Peons get credit here? That seems generous of you.", next = "w8_cust2" },
        { text = "A camp needs its peons.", next = "w8_cust2" },
        { text = "Let's speak of something else, Uthok.", next = "BACK" },
      },
    },
    w8_cust2 = {
      lines = { { id = "w8_cust2_a", text = "No walls, no merchant. The peons build them, so they get credit. I write their debts on a board behind the tent. One day the Commander will see it, and then we will both be shouting." } },
      choices = {
        { text = "Good luck with the Commander.", next = "BACK" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "Less than anyone else, which is a pity for me. The jungle rots everything I sell, and you're the only customer who doesn't rot any faster than you already have, so take what you need and leave the rest for the living." } },
      choices = {
        { text = "Supplies should go where they're needed, not to the loudest grunt.", next = "BACK", reply = "Good. The loud ones always want first pick, and the quiet ones are the ones still alive at the end of the season.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Sell to whoever pays most; the rest can wait for the next zeppelin.", next = "BACK", reply = "That is goblin talk, and you are in an orc camp. Here, a warrior with no arrows is the whole camp's problem.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "I'll take only what I need. Leave the rest for the living.", next = "BACK", reply = "That is more care than most of the living show my shelves. Take what you need, and leave the rest to rot with the others.", fx = { align = { honor = 1 } } },
        { text = "My coin's as good as theirs. I'll take what I please.", next = "BACK", reply = "Your coin spends the same as theirs, I won't deny it. I only wonder what a dead traveller does with all my bandages.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "More bandages than you think, because the trolls coat their spears with something nasty, and a cut left open turns green by morning. Whetstones too, since the damp blunts an edge in a day, and nobody believes me until they're facing a raptor." } },
      choices = {
        { text = "Good. A warrior who prepares properly lives longer.", next = "BACK", reply = "That is the warrior who comes back through the gate, and I have watched plenty who didn't. The trolls test the unprepared first.", fx = { align = { order = 1 } } },
        { text = "I travel light. Speed matters more than supplies.", next = "BACK", reply = "Speed is good until a troll spear finds your leg in the dark. Then you will wish you had packed more bandages, and I will still be here to sell them.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Count the hunters at this camp who fire at every leaf that moves, then count the crates on the zeppelin. Everything comes in by air, and the goblins charge by the crate. Buy enough for a week and aim properly. Then you won't need to come back to me complaining." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Everything comes in by zeppelin, the goblins charge by the crate, and the hunters here fire at anything that moves in the trees. Buy enough for a week and aim properly. Food for {pet} as well, unless it's learned to hunt for itself, which out here it had better." },
      },
      choices = {
        { text = "Every arrow should count. I don't waste shots.", next = "BACK", reply = "A rare hunter in this camp, and the goblins will hate you for it. Every wasted shot is coin straight into their pockets.", fx = { align = { order = 1 } } },
        { text = "I'll shoot as much as I need. The jungle's full of targets.", next = "BACK", reply = "Then I will sell you more arrows, and the goblins will laugh all the way to Booty Bay. Shoot well, at least, so the grunts eat.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xhcast = {
      big = true,
      lines = { { id = "xhcast_default", text = "Reagents first, because the damp spoils them, and then clean water, because the jungle water gives you the shakes. Bring your own if you can, and if you can't, buy mine and don't complain about the price." } },
      choices = {
        { text = "I'll pay your price. You've earned it out here.", next = "BACK", reply = "You are kind to say it, and few customers do. Keeping reagents dry in this damp is a battle of its own.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I'll haggle, and you'll take less, Uthok.", next = "BACK", reply = "Try it, but the goblins never let me haggle with them, so I do not let others haggle with me. My prices come down only when theirs do.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "The zeppelin does, along with everything else, and the goblins mark them up twice before they reach me. I mark them up once more, so don't look at me like that, because I'm the cheapest of the three." } },
      choices = {
        { text = "Supplying the Horde should be a duty and never a trade.", next = "BACK", reply = "A duty, yes, and I do it, but even duty must eat. I mark them up once and no more, and I sleep well enough beside the crates.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Everyone profits off the war. Take your cut.", next = "BACK", reply = "Everyone does, and the goblins most of all, so I take my small share and keep the camp stocked. That is as honest as war gets.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Trolls, mostly, who sneak down from the ridges at night and take whatever they can carry. I've started sleeping beside the crates, and I've a club close at hand, so the next one who tries will have a headache." } },
      choices = {
        { text = "I'll help you guard the crates.", next = "BACK", reply = "A strong arm is always welcome beside the crates. The trolls do not expect a guard who stays awake, so we will surprise them.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "A few lost crates won't sink Grom'gol.", next = "BACK", reply = "Not one, perhaps, but enough of them would, and every crate lost is a grunt who goes without. I will keep sleeping beside mine.", fx = { align = { order = -1 } } },
        { text = "Let me take this another way, Uthok.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "A little, but not as much as you'd think, since conjured food doesn't keep and most folk still want something real at the end of the day. The zeppelin brings in fresh supplies every week, and they always sell out." } },
      choices = {
        { text = "Real food is worth paying for. I'll buy some.", next = "BACK", reply = "You will taste the difference, I promise you that. Real food sits in the belly, and conjured bread is a memory by morning.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Conjured food is free. Your trade will suffer.", next = "BACK", reply = "It does suffer, a little, but nobody wants conjured bread every night of the year. They come back to me when they want something real.", fx = { align = { order = -1 } } },
        { text = "I'll ask about something else.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "The last picker I paid was eaten by a panther, and the herbs rot faster than I can sell them anyway. Druids pick their own and don't get eaten. Everyone else can buy a bandage and stop complaining." } },
      choices = {
        { text = "The jungle is generous to those who respect it. Learn that.", next = "BACK", reply = "You are right, and the jungle has taught me that lesson more than once with teeth. Perhaps I will learn it properly one day.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Bandages don't rot, and nobody gets eaten picking them. Sold.", next = "BACK", reply = "Now that is a sensible druid, and a rare one. The last one tried to pay me in mushrooms.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "A shaman. You'll want ankhs, then, and shiny scales, though the jungle turns my stock green as fast as I unpack it." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest. Candles, cloth and bandages, that's what your lot buy, and the jungle eats the candles." },
        { id = "h_hlock", when = { class = "WARLOCK", race = { "Orc", "Scourge" } }, text = "A warlock. I've got what you need for your rituals, and I don't ask what you need it for." },
        { id = "h_default", key = true,
          text = "Uthok, general supplies. Everything I sell came off a zeppelin from Orgrimmar, and the jungle will rot it or eat it in a week, so buy what you need and use it fast, the way an orc should." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Horde" }, text = "A rogue. I'll be watching my stock while you're here, so don't take it personally, because I watch everyone." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Horde" }, text = "A mage. You'll want food and water, I'd guess, unless you're the kind who conjures {g:his|her} own and leaves honest merchants with nothing to sell." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" }, text = "A warrior. You'll want bandages, rations and a whetstone, and you'll want them now, before the jungle eats my stock." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" }, text = "A hunter. Arrows and shot are in the back, and they're dearer here than in Orgrimmar, so don't waste them on monkeys." },
        { id = "h_druidcl", when = { class = "DRUID", faction = "Horde" }, text = "A druid. You'll be wanting herbs, then, and I don't stock them, because the jungle's full of them and anyone who can't pick their own shouldn't be here." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A Forsaken paladin. You won't need food, I suppose, so you'll be wanting bags and arrows and nothing that rots, which makes you my favourite kind of customer." },
      },
      again = {
        { id = "h_again", text = "Say it straight out. I've no patience for haggling." },
        { id = "h_again2", text = "Anything more? I've got crates to open." },
      },
      choices = {
        { text = "Who supplies your ankhs this far from Orgrimmar?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "What supplies run short in Grom'gol for casters?", next = "xhcast", when = { class = { "PRIEST", "WARLOCK" }, race = { "Orc", "Troll", "Scourge" } } },
        { text = "What's the hardest thing to keep in stock?", next = "stock" },
        { text = "Do the trolls ever try to steal from you?", next = "thieves" },
        { text = "Show me what you have.", next = "BUSINESS" },
        { text = "Somebody must have stolen from you at Grom'gol, Uthok.", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "Does conjured food hurt your trade, Uthok?", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "What should a warrior carry in this jungle, Uthok?", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "Arrows cost a fortune at Grom'gol, Uthok. What's the trouble?", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde" } },
        { text = "Why don't you stock herbs, Uthok, with the jungle right outside?", next = "xdruid", when = { class = "DRUID", faction = "Horde" } },
        { text = "What does a Forsaken paladin need from your stock, Uthok?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "Who are your best customers in camp?", next = "w8_cust" },
        { text = "Nothing today.", next = "END" },
      },
    },
    stock = {
      lines = {
        { id = "st_default", text = "Arrows and shot, because every hunter in camp goes out after raptors and comes back with an empty quiver. After that, anything made of cloth, because the damp turns it green in three days." },
      },
      choices = {
        { text = "Surely the zeppelin could bring more.", next = "stock_zep" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    stock_zep = {
      lines = {
        { id = "sz_default", text = "It could, and the goblins charge the Horde for every crate as if it were gold. I complain to the Commander, and he complains to Orgrimmar, and nothing changes." },
      },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    thieves = {
      lines = {
        { id = "th_default", text = "The Bloodscalp have stolen rations from the caravans, so the Commander says, and they've tried my tent too. I sleep on my crates now, and they know it." },
      },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
  },

  topics = {
    background = { { id = "tp_ba", text = "I sell supplies. I came with the Commander, I'll leave with him, and until then I keep his grunts in rations." } },
    advice = { { id = "tp_ad", text = "Keep your bags dry, or everything in them rots. I opened a sack of flour last week, and something in it opened its eyes at me." } },
    thrall = { { id = "tp_thrall", text = "The Warchief keeps us supplied, and I keep the stock, and the jungle tries to eat both. So far we're winning." } },
    booty_bay = { { id = "tp_booty_bay", text = "Booty Bay sells everything, at a price, and I don't pay their prices if I can help it. I'd rather wait for the next zeppelin." } },
    venture_company = { { id = "tp_venture_company", text = "The Venture Company buys up everything in the jungle and sells it back at triple the price. I've told the Commander we should burn their camps, and he's thinking about it." } },
    second_war = { { id = "tp_second_war", text = "I hauled supplies in the Second War, and I'm hauling them now, and nothing about it has changed. The grunts still complain about the bread." } },
    _none = { { id = "tp_none", text = "Don't know. I sell supplies, not stories, and an orc who wants stories goes to Thulbek at the inn." } },
  },
}
