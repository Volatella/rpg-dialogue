-- Stranglethorn folk a roster scan found missing: Corporal Kaleb (the Rebel Camp's cook), Cowardly
-- Crosby on the Wild Shore, Riggle Bassbait and Jang of the fishing contest, Jaxin Chong and McGavan in
-- Booty Bay, Knaz Blunderflame on his hill by the ogre mound, Krakk at Grom'gol and Maywiki of Zuldazar
-- on Yojamba Isle. Voice: bibles/missed.md
local P = RPGDialogueAPI:Pack("rpgd.stranglethorn")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Jang: Riggle Bassbait's apprentice; buys tastyfish from anglers who didn't win.
P:NPC {
  key = "jang", id = TODO_NPC("Jang"), name = "Jang", title = "Fishmaster Apprentice", gender = "female",
  bible = "bibles/missed.md", role = "questgiver", tier = "quest",
  communities = { "booty_bay" }, temper = { "sharp", "dry" }, values = { "profit", "ambition" },
  notices = { "craft" },
  impression = {
    first = "Jang counts fish beside Riggle Bassbait on the Booty Bay dock and buys the catch of everyone who didn't win. She is quieter than her boss and a good deal more exact, and she plainly knows what his job is worth.",
    third = "{name} met Jang, the Fishmaster's apprentice at Booty Bay's fishing contest.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back on the dock, and still counting honest. Good. You're one of the few on this dock I'd trust with a fish scale." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "More fish? Count them yourself before you hand them over, because I'll know if you've slipped me four and a boot." },
    { id = "g_default", text = "Tastyfish in lots of five, pal, and I count 'em myself. Don't hand me four and a boot." },
    { id = "g_back", when = { metBefore = true }, text = "Ah, you. Good, you count honest, and that puts you ahead of half this dock." },
  },
  notice = {
    { id = "n_fisher", cat = "craft", when = { profession = "Fishing" },
      text = "You hold that pole like you've done it before. Keep it quiet, though, or the boss'll put you on a poster." },
  },
  start = "hello",
  nodes = {
    x7_tasty = {
      lines = { { id = "x7_tasty_l", text = "Nobody knows, pal, and that's the beauty of it! They only bite one afternoon a week, in this water, and anything that's rare and only shows up on a schedule sells itself; I just stand here and take the margin." } },
      choices = {
        { text = "Have you ever eaten one?", next = "x7_tasty2" },
        { text = "I've fished for them myself.", next = "x7_tasty2_g", when = { profession = "Fishing" } },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    x7_tasty2 = {
      lines = {
        { id = "x7_tasty2_l", text = "Once, and honestly, sweetheart, it tastes like fish. Don't tell anybody I said that, because the whole contest runs on folks believing it's the best thing they'll ever put in their mouths." },
      },
      choices = {
        { text = "Your secret's safe.", next = "BACK", reply = "It better be, pal. That secret's worth more than the fish." },
        { text = "Can we turn to something else, Jang?", next = "BACK" },
      },
    },
    x7_tasty2_g = {
      lines = {
        { id = "x7_tasty2_f", when = { profession = "Fishing" }, text = "Then you know it's mostly luck and stubbornness, pal, and I respect both. I ate one once, and honestly it tastes like fish, but don't tell anybody, because the whole contest runs on folks believing otherwise." },
      },
      choices = {
        { text = "Your secret's safe.", next = "BACK", reply = "It better be, pal. That secret's worth more than the fish." },
        { text = "Can we turn to something else, Jang?", next = "BACK" },
      },
    },
    x7_ratchet = {
      lines = { { id = "x7_ratchet_l", text = "A goblin with a smokehouse on the edge of town and very good locks. He pays me in coin and never haggles, which tells you he's selling them on for a lot more than I'm getting." } },
      choices = {
        { text = "Who do you think he sells to?", next = "x7_ratchet2" },
        { text = "You could cut him out and sell direct.", next = "BACK", reply = "I'll cut him out one day, pal, the year my contract runs out. He'll know it's coming, and he'll respect me for it." },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    x7_ratchet2 = {
      lines = { { id = "x7_ratchet2_l", text = "Somebody rich who doesn't want anyone knowing they eat contest fish, is my guess, a trade prince or somebody's admiral. I'll cut him out one day, pal, the year my contract runs out, and he'll know it's coming, and he'll respect me for it." } },
      choices = {
        { text = "Goblins respect anyone who out-deals them.", next = "BACK", reply = "Now you're talkin' my language, friend." },
        { text = "Let's speak of something else, then.", next = "BACK" },
      },
    },
    w8_fish = {
      lines = { { id = "w8_fish_a", text = "Fish? Pal, I count fish, I buy fish and I sell fish, and the one thing I don't do is stand in the water waitin' for one. The boss says an apprentice ought to know the rod, so I own one, and it's in the back with the price tag still on it." } },
      choices = {
        { text = "You might be good at it.", next = "w8_fish2" },
        { text = "Smart. The money's in the buying.", next = "w8_fish2" },
        { text = "I had something else on my mind, Jang.", next = "BACK" },
      },
    },
    w8_fish2 = {
      lines = { { id = "w8_fish2_a", text = "Maybe, and maybe one Sunday I'll enter the contest and win it, and then who buys the losers' fish? Nobody, sweetheart, and that's a whole week's margin gone, so the rod stays in the back." } },
      choices = {
        { text = "Spoken like a true goblin.", next = "BACK" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    gt_price = {
      lines = { { id = "gt_price_l", text = "Fair coin for five, and no haggling on contest day, because I've got a line of anglers behind you. Bring 'em fresh, though, since the boss can smell a two-day fish from the docks." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    gt_goblin = {
      lines = { { id = "gt_goblin_l", text = "Not often, pal, because our kind are too busy sellin' bait to the people fishin'. You and I both know where the money in this bay is, and it ain't in the trophy." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    hello = {
      lines = { { id = "h_default", key = true, text = "Jang, Fishmaster's apprentice. The boss does the shoutin' and hands out the glory, and I buy up every tastyfish that didn't win, which is where the actual margin is." } },
      again = {
        { id = "h_again", text = "I've got a tally runnin', so make it worth the lost count." },
        { id = "h_again2", text = "I can tally the master's catch and hear you out at the same time, and I'll not lose count." },
      },
      choices = {
        { text = "You buy the losers' fish?", next = "buy" },
        { text = "What's it like working for Riggle?", next = "boss" },
        { text = "You sound like you want his job.", next = "job" },
        { text = "Who cheats worst on contest day?", next = "cheats" },
        { text = "I've hauled a few tastyfish myself. What do you pay?", next = "gt_price", when = { profession = "Fishing" } },
        { text = "Do goblins ever win the contest?", next = "gt_goblin", when = { race = "Goblin" } },
        { text = "Do you ever fish yourself, Jang?", next = "w8_fish" },
        { text = "What makes a tastyfish so tasty, anyway?", next = "x7_tasty" },
        { text = "Who's the fella in Ratchet who smokes your fish?", next = "x7_ratchet" },
        { text = "Keep counting, Jang.", next = "END" },
      },
    },
    buy = {
      lines = { { id = "b_default", text = "Three hundred sour faces, sweetheart, that's what a contest leaves on my dock, since one guy wins and the rest don't. Every one of 'em's holding a sack of fish. I take 'em five at a time for fair coin, they leave happy, and they come back next Sunday. Everybody wins but the fish." } },
      choices = {
        { text = "And what happens to all that fish?", next = "fish" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    fish = {
      lines = { { id = "f_default", text = "The inn, the ships' cooks, and a fella in Ratchet who smokes 'em and won't say who buys it. By Monday mornin' I've sold every tail for more than I paid, and the boss still thinks the contest is the business." } },
      choices = {
        { text = "The contest is only the bait.", next = "bait" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    bait = {
      lines = { { id = "ba_default", text = "Now you're thinkin' like a goblin. Keep that under your hat, pal, because I've got another year on my contract and I'd like to finish it on good terms." } },
      choices = { { text = "Not a word from me. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    boss = {
      lines = { { id = "bo_default", text = "Loud, mostly. But he talked the Baron into lettin' strangers flood the town once a week, and nobody else on this wharf could've sold that, so I listen when he talks, and I write some of it down." } },
      choices = { { text = "He sounds worth studying. Something else.", next = "BACK" } },
    },
    job = {
      lines = { { id = "j_default", text = "Sure I do, and he knows it, and he'd think less of me if I didn't. That's what an apprentice is, friend: somebody who's learnin' your business so they can take it off you politely." } },
      choices = { { text = "Honest, in a goblin way. Something else.", next = "BACK" } },
    },
    cheats = {
      lines = { { id = "c_default", text = "It ain't the pirates, if you can believe that, because they just want to win. It's the respectable ones, who pad a lot of five with a mackerel in the middle and act hurt when I find it." } },
      choices = { { text = "It's always the respectable ones. Something else.", next = "BACK" } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I'm apprenticed to the Fishmaster, on contract. I count the fish and I learn the trade, and both are goin' fine." } },
    _none = { { id = "tp_none", text = "Not my department, pal. If it don't come in lots of five, I can't price it." } },
  },
}

-- Maywiki of Zuldazar: Zandalari on Yojamba Isle who speaks for the tribe to druids and shaman.
P:NPC {
  key = "maywiki", id = TODO_NPC("Maywiki of Zuldazar"), name = "Maywiki of Zuldazar", gender = "female",
  bible = "bibles/missed.md", role = "questgiver", tier = "quest",
  communities = {}, temper = { "serene", "sly" }, values = { "devout", "balance" },
  notices = { "race" },
  impression = {
    first = "Maywiki of Zuldazar sits a little apart on Yojamba Isle, and speaks for the Zandalar to those who walk with spirits and wild things. She laughed softly before she answered anything, as though she'd heard my questions on the wind already.",
    third = "{name} met Maywiki of Zuldazar, who speaks for the Zandalar tribe to druids and shaman on Yojamba Isle.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, here be one de spirits whisper about with fondness! Come and sit, child, for Maywiki has been waitin' to see you again." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You return, and de spirits be quiet about you today. Maywiki will listen, but she will not pretend to be pleased." },
    { id = "g_default", when = { ["not"] = { class = { "DRUID", "SHAMAN" } } }, text = "De spirits did not send you to Maywiki, {class}, but sit if you like. Dere be others on dis isle who trade wit' your kind." },
    { id = "g_wild", when = { class = { "DRUID", "SHAMAN" } }, text = "Ah, here be one de wind was whispering about. Come and sit, child of de wild, for Maywiki has been waiting on you." },
    { id = "g_back", when = { metBefore = true }, text = "You return, and de jungle has not eaten you yet. Dat is good, and de spirits be pleased wit' it." },
  },
  notice = {
    { id = "n_troll", cat = "race", when = { race = "Troll" },
      text = "A Darkspear, far from de islands. Your tribe is young, little cousin, but de loa remember your name, and so does Maywiki." },
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "De big ones from de grasslands always walk softly here. Your Earth Mother and our loa would have much to say to each other, I think." },
    { id = "n_elf", cat = "race", when = { race = "NightElf" },
      text = "Your people and mine were old before de others learned to speak, and we have not always been kind to each other. Today we share an enemy, and dat is enough." },
  },
  start = "hello",
  nodes = {
    x7_hex = {
      lines = { { id = "x7_hex_l", text = "He says dat because he cannot keep dem himself; his hands shake when he holds a hex doll. Maywiki keeps de charms dat ward de isle at night, and de little hexes dat tell us when a Gurubashi spy has come across de water." } },
      choices = {
        { text = "How does a hex tell you that?", next = "x7_hex2" },
        { text = "Do the Gurubashi send many spies?", next = "x7_hex2" },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    x7_hex2 = {
      lines = { { id = "x7_hex2_l", text = "A bundle of feathers and bone hangs at every landing, and when one of Hakkar's people passes, de feathers turn black by mornin'. Two turned last moon, {class}, and Falthir smelled de blood on de wind de same night." } },
      choices = {
        { text = "Then the isle is watched.", next = "BACK", reply = "Watched, and it watches back. Dat is what charms are for." },
        { text = "I had something else on my mind, Maywiki.", next = "BACK" },
      },
    },
    x7_loud = {
      lines = {
        { id = "x7_loud_l", text = "De tiger, always. She is bound in Zul'Gurub and she paces in her chains all night, and Maywiki hears her claws on de stones even here. What of you, {class}, when you listen, what do you hear?" },
        { id = "x7_loud_dr", when = { class = { "DRUID", "SHAMAN" } }, text = "De tiger, always; she paces in her chains in Zul'Gurub all night, and Maywiki hears her claws even here. You hear dem too, I tink, so tell me, {class}: which one speaks loudest to you?" },
      },
      choices = {
        { text = "The bat. Something restless in the air.", next = "x7_loud2", fx = { trait = { curious = 1 } } },
        { text = "The snake. Something waiting, very still.", next = "x7_loud2", fx = { trait = { cautious = 1 } } },
        { text = "I hear nothing at all, I'm afraid.", next = "x7_loud2", fx = { trait = { skeptical = 1 } } },
      },
    },
    x7_loud2 = {
      lines = { { id = "x7_loud2_l", text = "Whatever you hear, or do not, de loa hear you, and dey remember who comes to free dem. Go carefully into dat city, {class}, for a bound spirit cannot always tell a friend from a jailer when de chains first fall." } },
      choices = {
        { text = "I'll remember that, Maywiki.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    w8_hear = {
      lines = { { id = "w8_hear_a", text = "De same way as you, {class}, by sitting still in de wild until de wild forgot I was dere and started talking. On Zuldazar, de young ones are sent into de jungle for a moon wit' nothing, and some come back hearing, and some come back hungry." } },
      choices = {
        { text = "And some don't come back.", next = "w8_hear2" },
        { text = "That sounds like a hard way to learn.", next = "w8_hear2" },
        { text = "Let me take this another way, Maywiki.", next = "BACK" },
      },
    },
    w8_hear2 = {
      lines = { { id = "w8_hear2_a", text = "And some do not, yes, and de spirits keep dem, which is not de worst fate. Maywiki came back hearing and a little hungry both, and she has never once regretted it, though she still cannot look at a mango." } },
      choices = {
        { text = "I'll keep my mangoes away from you.", next = "BACK" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_default", key = true, when = { ["not"] = { class = { "DRUID", "SHAMAN" } } }, text = "I be Maywiki of Zuldazar. I listen to de spirits of dis jungle for my people, and I deal wit' those outsiders who can hear dem too, so you may ask, but my trade is not for you." },
        { id = "h_wild", when = { class = { "DRUID", "SHAMAN" } }, text = "I be Maywiki of Zuldazar. De king's speakers deal wit' warriors and priests, and I deal wit' your kind, because you can hear what is wrong in Zul'Gurub witout being told." },
      },
      again = {
        { id = "h_again", text = "De spirits be patient, and so is Maywiki." },
        { id = "h_again2", text = "I listen wit' both ears, so tell me more." },
      },
      choices = {
        { text = "What do the spirits say of Zul'Gurub?", next = "spirits" },
        { text = "Do the Zandalar really trust outsiders?", next = "outsiders" },
        { text = "What do you ask of my kind?", next = "ask", when = { class = { "DRUID", "SHAMAN" } } },
        { text = "Tell me of Zuldazar.", next = "zuldazar" },
        { text = "The elements here are troubled.", next = "elements", when = { class = "SHAMAN" } },
        { text = "The wild things here are afraid.", next = "beasts", when = { class = "DRUID" } },
        { text = "How did you come to hear the spirits, Maywiki?", next = "w8_hear" },
        { text = "Al'tabim says you keep the hexes and charms.", next = "x7_hex" },
        { text = "Which spirit of this jungle do you hear loudest?", next = "x7_loud" },
        { text = "Spirits keep you, Maywiki.", next = "END" },
      },
    },
    spirits = {
      lines = { { id = "s_default", text = "Dey do not say, dey scream. De loa of dis land be bound by de priests of Hakkar, tiger and snake and bat and all de rest, and deir power is poured into de Blood God like water into a pit." } },
      choices = {
        { text = "Can a bound loa be freed?", next = "freed" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    freed = {
      lines = { { id = "f_default", text = "When de priest dat holds it falls, de binding breaks, and de loa goes home angry. I would not wish to be standing in dat temple when it happens, but I would very much like someone to be." } },
      choices = {
        { text = "And you would like it to be me.", next = "me" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    me = {
      lines = { { id = "m_default", text = "Maywiki would never say so. Maywiki only tells you where de door is, and what is behind it, and den she watches which way your feet point." } },
      choices = { { text = "A sly answer. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    outsiders = {
      lines = { { id = "o_default", text = "Trust is a big word, {class}. We be few on dis isle and de Gurubashi be many, and a wise hunter does not ask de spear what tribe its wood came from." } },
      choices = { { text = "Honest enough. Something else.", next = "BACK" } },
    },
    ask = {
      lines = { { id = "a_default", text = "De Hakkari carry tokens of deir god, coins and bijous and stranger things, and each one is a small piece of his strength. Bring dem out of de city and into Zandalari hands, and you weaken him while my people learn your worth." } },
      choices = {
        { text = "And what does your tribe give in return?", next = "reward" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    reward = {
      lines = { { id = "r_default", text = "Dat is between you and de tribe, and it grows wit' de tribe's regard for you. Zandalari do not forget a friend, but we be slow to name one, so do de work first and ask de price after." } },
      choices = { { text = "Work first, then. Something else.", next = "BACK" } },
    },
    zuldazar = {
      lines = { { id = "z_default", text = "It is de first city of the first tribe, on an island far to the south, where King Rastakhan sits and the loa walk closer dan they do here. Every troll people in dis world came out of Zandalar once, and that is why the shame in Zul'Gurub is ours to mend." } },
      choices = { { text = "A long way from home. Something else.", next = "BACK" } },
    },
    elements = {
      lines = { { id = "e_default", text = "You feel it too, den. The water near de city tastes of iron and the wind will not go over the walls, and when the elements shun a place, a shaman should ask what dey know that she does not." } },
      choices = { { text = "I mean to ask them. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    beasts = {
      lines = { { id = "b_default", text = "Dey are, and well dey should be. De tigers and de raptors near Zul'Gurub have gone lean and strange, for de Blood God drinks from everyting dat lives in his shadow, and de wild knows a sickness before we do." } },
      choices = { { text = "Then it must be cut out. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
  },
  topics = {
    background = { { id = "tp_bg", text = "I be of Zuldazar, of de Zandalar, and I came nort' wit' my people to see Hakkar put down again. I speak wit' de ones who hear de spirits." } },
    _none = { { id = "tp_none", text = "De spirits be silent on dat, and so Maywiki is silent too. Ask Molthor, who knows de king's mind." } },
  },
}
