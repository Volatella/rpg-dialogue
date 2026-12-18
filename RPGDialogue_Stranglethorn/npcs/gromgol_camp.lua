-- Grom'gol, the camp's working hands: Durik (stable master), Squibby Overspeck (zeppelin master, the Undercity line),
-- Vharr (weaponsmith), Mudduk (cook) and Nerrist (trade goods).
-- Voice: bibles/gromgol_camp.md
local P = RPGDialogueAPI:Pack("rpgd.stranglethorn")
local TODO_QUEST = P.TODO_QUEST
local TODO_NPC = P.TODO_NPC

---------------------------------------------------------------------------
-- Durik, stable master
---------------------------------------------------------------------------
P:NPC {
  key = "durik", id = TODO_NPC("Durik"), name = "Durik",
  title = "Stable Master",
  bible = "bibles/gromgol_camp.md", role = "stablemaster", tier = "service",
  communities = { "gromgol" }, temper = { "gruff", "patient" }, values = { "beasts", "duty" },
  notices = { "pet", "race" },

  impression = {
    first = "He speaks more gently to a raptor than to me.",
    third = "{name} met Durik, the orc who stables hunters' beasts at Grom'gol and keeps the raptors fed.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Welcome back, and your beast was glad to smell you coming, and so am I. Come in; the raptors have stopped hissing at your step." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Your beast is fed and rested. It is a better creature than you, so take it and go." },
    { id = "g_default", text = "Mind the stakes and keep your hands where the raptors can see them, because they bite what surprises them." },
    { id = "g_back", when = { metBefore = true }, text = "You again. Your beast remembers me, even if you have forgotten my name, so come in." },
    { id = "g_alliance", when = { faction = "Alliance" }, text = "You are a long way from your own kind, and the grunts at the gate are watching you. Say what you want and go." },
  },

  notice = {
    { id = "n_pet", cat = "pet", when = { pet = { type = "Beast" } },
      text = "{pet} has jungle mud to the shoulders and a thorn in the left forefoot, I would wager. Let me look before you go anywhere." },
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "A tauren keeps a beast the way it should be kept, as kin and not as a tool. I can always tell whose animals have been raised in Mulgore." },
  },

  start = "hello",
  nodes = {
    du_left = {
      lines = {
        { id = "dul_default", narr = "He looks over at a scarred wolf dozing alone at the end of the pens.", text = "They stay with me, and they wait. That grey wolf belonged to a hunter from the Barrens who went toward Zul'Gurub in the spring, and he still lifts his head every time the gate opens. I have four like him now, and the jungle gives me another every season." },
      },
      choices = {
        { text = "How long do you wait before you decide?", next = "du_le_wait" },
        { text = "Does the grey wolf let you near him?", next = "du_le_grey" },
        { text = "Give them to new hunters. The Horde needs every beast.", next = "du_le_horde", fx = { align = { order = 1 } } },
        { text = "Set them free. They owe nobody anything now.", next = "du_le_free", fx = { align = { order = -1 } } },
        { text = "I'd like to ask about something else.", next = "BACK" },
      },
    },
    du_le_wait = {
      lines = {
        { id = "dulw_default", text = "A season, which is longer than the commander likes, because they eat what the living hunters' beasts could eat. Some hunters come back from a long road thinner and older than when they left, and I would not want one of them to find his wolf given away." },
      },
      choices = {
        { text = "A season is a fair wait.", next = "BACK", reply = "The commander does not think so. The wolves do.", fx = { affinity = 1 } },
        { text = "Can we speak of something else, Durik?", next = "BACK" },
      },
    },
    du_le_grey = {
      lines = {
        { id = "dulg_default", text = "Only to bring the food, and he waits until I have stepped back before he eats it. A wolf bonded to one hand does not take easily to another, and I would think less of him if he did. Some nights I sit by his pen and tell him his hunter was brave, though I do not know if it is true." },
      },
      choices = {
        { text = "It's kind of you to tell him that.", next = "BACK", reply = "Kind or foolish. The wolf does not seem to mind which.", fx = { affinity = 1 } },
        { text = "Let me turn to another matter.", next = "BACK" },
      },
    },
    du_le_horde = {
      lines = {
        { id = "dulh_default", narr = "He grunts, and it sounds like agreement.", text = "That is what the commander says, and it is what I usually do in the end. A young hunter fresh off the zeppelin with no beast of his own gets a wolf who already knows the jungle, and the wolf gets something to do besides wait. It is not the bond they had, but it is a bond." },
      },
      choices = {
        { text = "A wolf without work grows sad.", next = "BACK", reply = "It does. Work is how a beast forgets." },
        { text = "I'll ask about something else.", next = "BACK" },
      },
    },
    du_le_free = {
      lines = {
        { id = "dulf_default", text = "Free, here? A wolf from Durotar would last a week in this jungle before the panthers had him, and a tame raptor would only walk back to my gate. I understand the thought, and in the Barrens I might do it, but I will not set a beast loose to die and call it freedom." },
      },
      choices = {
        { text = "Fair enough. The jungle isn't Durotar.", next = "BACK" },
        { text = "Let me ask you about something different.", next = "BACK" },
      },
    },
    w8_wr = {
      lines = { { id = "w8_wr_a", text = "No, and I am glad of it. Thysta keeps the wind riders on the tower, and a wyvern in this damp is a sour beast, with a sting that weeps and wings that will not dry." } },
      choices = {
        { text = "What does Thysta do about the damp?", next = "w8_wr2" },
        { text = "A wyvern is no harder than a raptor, surely.", next = "BACK", reply = "A raptor bites and is done with it, but a wyvern remembers who was rough with it for a long time. Ask Thysta, if you doubt me." },
        { text = "My people raise kodo. These beasts are strange to me.", next = "w8_wr2_g", when = { race = "Tauren" } },
        { text = "I had something else on my mind, Durik.", next = "BACK" },
      },
    },
    w8_wr2 = {
      lines = {
        { id = "w8_wr2_a", text = "She rubs their wings with oil and sings to them in the evenings, which the grunts laugh at until they hear it. I keep to my raptors, because a raptor bites and is done with it, but a wyvern remembers who was rough with it for a long time." },
      },
      choices = {
        { text = "I'll be careful at the tower.", next = "BACK" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w8_wr2_g = {
      lines = {
        { id = "w8_wr2_tau", when = { race = "Tauren" }, text = "Strange to me too, and I have kept beasts all my life. A kodo is slow and kind and forgives, and nothing in this jungle forgives, so go gently with all of them, and gentlest with Thysta's wyverns." },
      },
      choices = {
        { text = "I'll be careful at the tower.", next = "BACK" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    d6_mok = {
      lines = { { id = "d6_mok_a", text = "He does, and I pay for it in bandages. Mok'thardin sends them out for crocolisk skins and stalker feathers for his enchantments, and the beasts come back to me with bites the hunters never noticed them take." } },
      choices = {
        { text = "Which beast here do you fear most?", next = "d6_mok2" },
        { text = "The Far Seer's work matters more than a few bites.", next = "BACK", reply = "It matters, yes, but it is not the Far Seer's arm in my bandages. A small bite in this jungle turns bad by morning." },
        { text = "Let's speak of something else, Durik.", next = "BACK" },
      },
    },
    d6_mok2 = {
      lines = { { id = "d6_mok2_a", text = "The crocolisk, and it is not close. A raptor screams before it strikes and a tiger at least lets you smell it, but a snapjaw lies in the river like a log until a wolf goes down to drink, and then there is no wolf." } },
      choices = {
        { text = "I'll keep my beast away from the riverbank.", next = "BACK", fx = { affinity = 1 } },
        { text = "Enough of crocolisks. Something else.", next = "BACK" },
      },
    },
    d6_zep = {
      lines = { { id = "d6_zep_a", text = "Badly, every one of them. A wolf paces the deck from Tirisfal to this coast and howls at the clouds, and Squibby charges the owner extra for the noise, which I think is the only joke a goblin has ever told me." } },
      choices = {
        { text = "Do the Forsaken bring beasts down on that line?", next = "d6_zep2" },
        { text = "I keep a bat. Will you see to it?", next = "d6_zep2_g", when = { race = "Scourge" } },
        { text = "A wolf should run, not fly. Something else.", next = "BACK" },
      },
    },
    d6_zep2 = {
      lines = {
        { id = "d6_zep2_a", text = "Bats and spiders, mostly, and the grunts are always surprised that they are alive and warm. A beast does not care if its master's heart beats, only that it is fed, and some of the dead feed theirs better than the living do." },
      },
      choices = {
        { text = "You're fairer to the Forsaken than most orcs.", next = "BACK" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    d6_zep2_g = {
      lines = {
        { id = "d6_zep2_scourge", when = { race = "Scourge" }, text = "I will, and I will not flinch at your hands when you pass me the leash. A bat does not care if its master's heart beats, only that it is fed, and yours looks well fed, so you have done that much right." },
      },
      choices = {
        { text = "You're fairer to the Forsaken than most orcs.", next = "BACK" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    dd_durik_b = {
      lines = {
        { id = "dd_durik_b_a", text = "Maybe, and maybe he'd have taken my arm off, which is how most taming begins. A beast like that respects strength and patience both, and the humans at their camp only bring strength, so they come back with skins instead of friends." },
      },
      choices = {
        { text = "A beast that kills raptors deserves death, not a collar.", next = "dd_durik_b2", fx = { align = { order = 1 } } },
        { text = "I'd rather have seen him run free in the jungle.", next = "dd_durik_b2", fx = { align = { order = -1 } } },
      },
    },
    dd_durik_b2 = {
      lines = {
        { id = "dd_durik_b2a", text = "Both are honest answers, and I've had both thoughts on the same night. Come and see the raptors before you go, because they settle when someone strong is near, and you smell of a good hunt." },
      },
      choices = { { text = "I'll do that. Something else.", next = "BACK" } },
    },

    hello = {
      lines = {
        { id = "dd_bangalash_durik", when = { killed = { name = "Bangalash" } },
          text = "You killed the great white tiger that the dwarf hunter wanted, Bangalash. I'd have tamed him, given a season, but I won't pretend he didn't need killing, because he'd taken three of our raptors off the jungle trail." },

        { id = "h_default", key = true,
          text = "Durik, stable master of Grom'gol. I keep beasts fed, rested and out of the jaws of what lives in this jungle, and that last part is most of the work." },
        { id = "h_hunter", when = { class = "HUNTER" },
          text = "Good, you've a beast with you. Leave your beast with me if you need to, and I will feed it raptor flank and keep the flies out of its eyes until you come back for it." },
        { id = "h_hunter_pet", when = { class = "HUNTER", pet = { type = "Beast" } },
          text = "That beast of yours has been running too long in this heat, hunter, and I can see it in the way {pet} holds its tongue. Let it rest a night here and it will thank you for it." },
        { id = "h_troll", when = { race = "Troll" },
          text = "A Darkspear. Your people knew these beasts before the Horde ever set foot here, so if you see me doing something wrong with the raptors, tell me now." },
      },
      again = {
        { id = "h_again", text = "Something else? Speak, but quietly, because the young raptor startles." },
        { id = "h_again2", text = "The beasts are fed and I have a little time, so say what you came to say." },
      },
      choices = {
        { text = "What happens to beasts whose hunters never come back?", next = "du_left" },
        { text = "Could you really have tamed Bangalash, Durik?", next = "dd_durik_b", when = { killed = { name = "Bangalash" } } },

        { text = "I need to stable a beast.", next = "BUSINESS", when = { class = "HUNTER" } },
        { text = "How do you keep beasts alive in this jungle?", next = "jungle" },
        { text = "Do you keep raptors of your own?", next = "raptors" },
        { text = "What do you think of Nesingwary's hunters?", next = "nesingwary" },
        { text = "The Far Seer must keep your hunters busy.", next = "d6_mok" },
        { text = "How does a beast stand the zeppelin?", next = "d6_zep" },
        { text = "Do you look after the wind riders too?", next = "w8_wr" },
        { text = "I'll leave you to your beasts.", next = "END" },
      },
    },

    jungle = {
      lines = { { id = "ju_default", text = "Clean water, shade, and a fence the panthers cannot climb, which took three tries to build. The heat kills more beasts than the tigers do, and the fever that comes off the swamp water kills more than both." } },
      choices = {
        { text = "Three tries? What happened to the first two?", next = "fence" },
        { text = "Let me ask you about something else, Durik.", next = "BACK" },
      },
    },
    fence = {
      lines = { { id = "fe_default", text = "A shadowmaw panther went over the first one in the night and took a wolf that belonged to a grunt from Durotar. The second one I built higher, and a gorilla pulled it down for no reason I have ever understood, so now the stakes are sharp and the gorillas stay away." } },
      choices = {
        { text = "The grunt must have taken the wolf's death hard.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    raptors = {
      big = true,
      lines = { { id = "ra_default", text = "Two hatchlings, taken from a nest the lashtails left behind outside the gate. Some of the grunts say we should crack the eggs before they hatch and be done with it, but a raptor raised by an orc hand will run for the Horde one day." } },
      choices = {
        { text = "Tame them. The jungle's beasts should serve the Horde.", next = "BACK", reply = "A tame raptor is a strong friend, and a fed one even better. I'll raise them well, and the grunts who wanted eggs for breakfast can find their own.", fx = { align = { order = 1 } } },
        { text = "Leave them wild. A raptor isn't meant for a pen.", next = "BACK", reply = "Wild they'd like to be, and I won't pretend they'll ever love a fence. But two hatchlings alone outside the gate are panther food by morning, so the pen is kinder.", fx = { align = { order = -1 } } },
        { text = "Has anyone ever ridden one?", next = "ride" },
      },
    },
    ride = {
      lines = { { id = "ri_default", text = "The Darkspear say their people rode them long ago, and old Kin'weelay, the Darkspear here in camp, tells it as though it were yesterday. I have tried once, and I have the scar on my thigh to show you how that went." } },
      choices = {
        { text = "Keep trying, and you'll get there.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    nesingwary = {
      lines = { { id = "ne_default", text = "They kill the jungle's beasts for trophies and leave the meat for the flies, and I have no love for that. Still, every tiger they shoot is one less that comes sniffing at my fence at night, so I do not curse them as loudly as I could." } },
      choices = {
        { text = "Hunting for sport is a waste of good meat.", next = "BACK", fx = { trait = { stern = 1 } } },
        { text = "Let me ask you about something else, Durik.", next = "BACK" },
      },
    },
  },

  topics = {
    _none = { { id = "tp_none", text = "Ask the commander about that. I know beasts, and beasts do not gossip." } },
  },
}

---------------------------------------------------------------------------
-- Squibby Overspeck, zeppelin master (the Undercity line)
---------------------------------------------------------------------------
P:NPC {
  key = "squibby", id = TODO_NPC("Squibby Overspeck"), name = "Squibby Overspeck",
  title = "Zeppelin Master",
  bible = "bibles/gromgol_camp.md", role = "flightmaster", tier = "service",
  communities = { "gromgol" }, temper = { "chatty", "nervous" }, values = { "profit", "schedule" },
  notices = { "race", "weary" },

  impression = {
    first = "He says the Undercity pays on time but never smiles.",
    third = "{name} met Squibby Overspeck, the goblin who sends the zeppelin north from Grom'gol to the Undercity.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "My favourite repeat customer, top of the list now, pal, no competition! The gas bags are behavin' and so are you, so we're both havin' a good day." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you, pal. She leaves when she leaves, and frankly I'm hopin' she leaves without ya." },
    { id = "g_x1", when = { timeOfDay = "night" }, text = "Night flight, pal, best view of nothin' you'll ever pay for! She leaves when she leaves, so stay close to the tower." },
    { id = "g_default", text = "Tirisfal Glades, pal, the Undercity line, leaving from the top of the tower whenever the wind and the Cartel agree, which is about twice a day if the gas bags behave!" },
    { id = "g_back", when = { metBefore = true }, text = "My favorite repeat customer! Well, top five, but the list is short and you're on it." },
  },

  notice = {
    { id = "n_x1", cat = "weary", when = { minLevel = 40 },
      text = "You look like a frequent flyer, friend. I oughta start a ledger for folks like you, ten trips and the eleventh costs exactly the same." },
    { id = "n_x2", cat = "race", when = { race = "Troll" },
      text = "A Darkspear headin' north! The Forsaken don't say much to your people, pal, but they don't say much to anybody, so don't take it personal." },
    { id = "n_undead", cat = "race", when = { race = "Scourge" },
      text = "Going home, are ya? Lovely, lovely, and listen, you folks don't breathe, so you won't need a seat by the rail for the air, and I'll sell that one to a troll." },
    { id = "n_weary", cat = "weary", place = "before", when = { resSick = true },
      text = "Whoa, you look like you've been run through the Spirit Healer twice, buddy. Sit down at the top of the tower and don't fall off, because the paperwork's murder." },
  },

  start = "hello",
  nodes = {
    x7_trolls = {
      lines = { { id = "x7_trolls_l", text = "Every landing, pal! The Bloodscalp throw spears at the gas bag like it's a big angry fruit, and they never get within forty feet, but the pilot ducks every time, and ducking costs fuel." } },
      choices = {
        { text = "Has one ever hit?", next = "x7_trolls2" },
        { text = "Ducking costs fuel?", next = "sa_fuel" },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    sa_fuel = {
      lines = {
        { id = "sa_fuel_1", text = "Every duck tips the bag, pal, and every tip means the pilot burns more gas to level her out. I've started billing the Bloodscalp for it, in my head, where they can't argue." },
      },
      choices = {
        { text = "Put it on their tab, then.", next = "BACK" },
      },
    },
    x7_trolls2 = {
      lines = { { id = "x7_trolls2_l", text = "One, once, and it stuck in the cargo net and rode all the way to Tirisfal, and a Forsaken apothecary bought it off me at the tower for six silver as a curiosity. So on my books, pal, the Bloodscalp are technically suppliers." } },
      choices = {
        { text = "Only a goblin would profit from an attack.", next = "BACK", reply = "Only a goblin would think not to! Write that down, it's free advice, the only free thing on this tower." },
        { text = "I'd like to talk about something else, Squibby.", next = "BACK" },
      },
    },
    x7_nerves = {
      lines = {
        { id = "x7_nerves_l", text = "Professional habit, friend! I can tell who's gonna be sick over the rail before they've paid. So level with me: how do you feel about flying, honestly?" },
        { id = "x7_nerves_s", when = { race = "Scourge" }, text = "Professional habit, friend! The Forsaken never get sick over the rail, which I appreciate, but some of you fall to pieces in the wind, if you take my meaning. So level with me: how do you feel about flying?" },
      },
      choices = {
        { text = "I love it. Best view in the world.", next = "x7_nerves2", fx = { trait = { brave = 1 } } },
        { text = "I'll survive it, but I won't enjoy it.", next = "x7_nerves2", fx = { trait = { cautious = 1 } } },
        { text = "I'd trust a wind rider before a goblin balloon.", next = "x7_nerves2", fx = { trait = { skeptical = 1 } } },
      },
    },
    x7_nerves2 = {
      lines = { { id = "x7_nerves2_l", text = "Whatever you say, stand amidships, keep one hand on the rope, and don't look at the patches on the gas bag; that's the advice I give everybody, and it's worth exactly what you paid for it, which is nothing." } },
      choices = {
        { text = "Amidships, hand on rope. Got it.", next = "BACK", reply = "Atta {g:boy|girl}. You'll be fine. Probably!" },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    w8_crg = {
      lines = { { id = "w8_crg_a", text = "Oh, pal, don't get me started, but since you asked: forty sealed crates for the Royal Apothecary Society, all sloshing, all humming a little, and a label that said 'do not jostle' in three languages. We flew through a storm over Hillsbrad and I didn't breathe for six hours." } },
      choices = {
        { text = "What was in the crates?", next = "w8_crg2" },
        { text = "You fly for the Apothecaries? That's a risk.", next = "w8_crg2" },
        { text = "The Apothecaries pay well for discretion, goblin.", next = "w8_crg2_g", when = { race = "Scourge" } },
        { text = "Let's speak of something else, Squibby.", next = "BACK" },
      },
    },
    w8_crg2 = {
      lines = {
        { id = "w8_crg2_a", text = "I don't ask, pal, and that's not cowardice, that's a business model. The Forsaken pay on time and the crates never leak, mostly, and the one that did ate a hole clean through the deck, so now we've got a little window to look at the swamp through." },
      },
      choices = {
        { text = "I'll keep clear of the cargo hold.", next = "BACK" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    w8_crg2_g = {
      lines = {
        { id = "w8_crg2_und", when = { race = "Scourge" }, text = "They do, friend, they do, and I'm very discreet, ask anybody, actually don't ask anybody. The crates go up, the coin comes down, and nobody on my ship opens a lid, because the one fella who tried still has a funny green tint." },
      },
      choices = {
        { text = "I'll keep clear of the cargo hold.", next = "BACK" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Squibby Overspeck, Steamwheedle Cartel, zeppelin master of the Tirisfal run. Nez'raz has the Orgrimmar ship and the nice view, and I've got the long haul north to the gloomiest port in the world, so ask me anything, friend, it passes the time." },
        { id = "h_undead", when = { race = "Scourge" },
          text = "Ahh, one of the Forsaken, a valued customer, a very valued customer! You folks never get airsick, you never eat the ship's biscuits, and you never complain about the cold, so frankly you're my favorite cargo." },
        { id = "h_tauren", when = { race = "Tauren" },
          text = "A tauren for the northern run! Stand in the middle, big fella, because the last time a tauren leaned on the starboard rail we came down in Hillsbrad with a lot of explaining to do." },
      },
      again = {
        { id = "h_x_again1", text = "She's not in yet, pal, so I'm all yours till she docks." },
        { id = "h_again", text = "Ship's late again, pal, so I've got nothing but time and opinions." },
        { id = "h_again2", text = "Questions are free, pal, right up until they turn into a ticket." },
      },
      choices = {
        { text = "Is the zeppelin really safe?", next = "safe" },
        { text = "What's the Undercity like to deal with?", next = "undercity" },
        { text = "How did a goblin end up running Horde zeppelins?", next = "cartel" },
        { text = "How long is the run to Tirisfal?", next = "run" },
        { text = "You and Nez'raz split the towers.", next = "nezraz" },
        { text = "I'd sooner march than fly in that thing.", next = "march", when = { race = "Orc", class = "WARRIOR" } },
        { text = "What's the worst cargo you've ever flown north?", next = "w8_crg" },
        { text = "Do the jungle trolls ever take a shot at the zeppelin?", next = "x7_trolls" },
        { text = "You look like you're sizing up my nerves.", next = "x7_nerves" },
        { text = "I'll go and wait for the zeppelin.", next = "END" },
      },
    },

    safe = {
      lines = { { id = "sa_default", text = "Safe as houses, pal, and in Booty Bay the houses only fall in the water about once a year. The gas bag's patched, the ropes are new, the pilot's mostly sober, and if anything does go wrong you'll have a lovely view on the way down." } },
      choices = {
        { text = "Mostly sober?", next = "pilot" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    pilot = {
      big = true,
      lines = { { id = "pi_default", text = "He drinks a little to calm his nerves, and he flies a little better calm, so I call it a safety measure and I bill it as one. You want a nervous pilot over Arathi with the wind coming off the mountains? I didn't think so." } },
      choices = {
        { text = "A pilot who drinks shouldn't fly. Ground him.", next = "BACK", reply = "Ground him? Pal, do you know what a grounded pilot costs me per day in idle zeppelin? I'll take a calm drunk over an empty sky every time, and so will my ledger.", fx = { align = { order = 1 } } },
        { text = "If he gets us there, I don't care what he drinks.", next = "BACK", reply = "Now that's a customer I can work with, friend! Arrival's what you paid for, and arrival's what you get, give or take a bit of tree on the gondola.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    undercity = {
      lines = { { id = "uc_default", text = "Cold, quiet and very particular about the paperwork, which I respect, being a goblin. The Forsaken pay on time to the copper, and they never haggle, and then they look at you with those eyes and you start offering discounts just to make 'em stop." } },
      choices = {
        { text = "They frighten you, then.", next = "uc_fear" },
        { text = "Let me take this another way, Squibby.", next = "BACK" },
      },
    },
    uc_fear = {
      lines = { { id = "uf_default", text = "Frighten? No, no, no, I'm a professional, pal. I just keep a ledger of every Forsaken passenger's name, and I make sure every one of 'em gets off at the other end, so nobody can say I lost one on the way and owe their next of kin, if they've got any." } },
      choices = {
        { text = "That's careful bookkeeping.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    cartel = {
      lines = { { id = "ca_default", text = "Simple business, pal: the Horde needed ships that fly, the Cartel needed customers who pay, and neither of us much cared what the other looked like. The orcs built the towers, we built the zeppelins, and every ticket goes in a ledger in Booty Bay, where the Baron reads 'em like poetry." } },
      choices = {
        { text = "So you'd fly the Alliance too, for the right price.", next = "BACK", fx = { learn = { "steamwheedle" } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    run = {
      lines = {
        { id = "run_1", text = "Depends on the wind and the pilot, friend, and whether we go round the storm or through it. Call it long enough to regret your lunch and short enough that you can't ask for your money back." },
      },
      choices = {
        { text = "What's below, on the way?", next = "below" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    below = {
      lines = {
        { id = "below_1", text = "Jungle, then swamp, then mountains with dwarves in 'em who'd love a shot at us, then a whole lot of dead farmland. I tell passengers to look at the clouds, on account of the clouds haven't got opinions." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    nezraz = {
      lines = {
        { id = "nezraz_1", text = "We flipped a coin for Orgrimmar and I'd like it on record that it was his coin. He gets warriors goin' home happy, and I get folks goin' to the Undercity, who tip like they're already dead." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    march = {
      lines = {
        { id = "march_1", text = "From here to Tirisfal? Pal, that's through Duskwood, Stormwind's whole kingdom, three dwarf lands and the plague, and I admire the spirit, I do. The zeppelin's faster and the only thing shootin' at you is weather." },
      },
      choices = {
        { text = "You make a fair case. Something else.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_x_background", text = "Steamwheedle through and through, pal. I started on the Booty Bay docks countin' crates, and now I count passengers, which complain more." } },
    rumors = { { id = "tp_x_rumors", text = "Word from the Tirisfal tower is the apothecaries are shipping crates south marked \"do not open\". I do not open 'em, friend, and I charge extra for not openin' 'em." } },
    gromgol = { { id = "tp_x_gromgol", text = "Nice little camp, good customers, terrible weather for canvas. I patch that gas bag more than I patch my trousers." } },
    advice = { { id = "tp_x_advice", text = "Stand in the middle of the deck, hold the rail, and don't lean out to wave. I've lost two hats and one passenger that way." } },
    _none = { { id = "tp_none", text = "No idea, pal, and I don't charge for not knowing, so you're getting a bargain." } },
  },
}

---------------------------------------------------------------------------
-- Vharr, weaponsmith
---------------------------------------------------------------------------
P:NPC {
  key = "vharr", id = TODO_NPC("Vharr"), name = "Vharr",
  title = "Superior Weaponsmith",
  bible = "bibles/gromgol_camp.md", role = "vendor", tier = "service",
  communities = { "gromgol" }, temper = { "proud", "blunt" }, values = { "strength", "craft" },
  notices = { "class", "kit" },

  impression = {
    first = "His thumb has more scars than mine from testing edges.",
    third = "{name} met Vharr, the orc who sells blades and axes to the soldiers at Grom'gol.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back, and still carrying my steel with pride. Come, {class}, look over the new edges; I want a fighter's eye on them." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back for steel? Buy what you need, and keep your hands off my edges." },
    { id = "g_default", text = "Blades, axes and maces, and each will hold an edge through a troll's skull. Look, but do not touch the edges." },
    { id = "g_back", when = { metBefore = true }, text = "Back, and still in one piece, so the steel I sold you did its work." },
  },

  notice = {
    { id = "n_warrior", cat = "class", when = { class = "WARRIOR" },
      text = "A warrior with a notched blade is a warrior who will be dead by the next moon. Show me what you carry." },
    { id = "n_kit", cat = "kit", when = { durability = { max = 0.25 } },
      text = "Your gear is falling off you. Buy a weapon from me, and then go and find someone to fix the rest." },
  },

  start = "hello",
  nodes = {
    w8_rust = {
      lines = { { id = "w8_rust_a", text = "Crocolisk fat, rubbed into every blade at dusk, and a dry cloth over the rack before the night mists come off the river. Mudduk says I steal his fat, and he is right, but a rusted axe gets a grunt killed and a thin stew does not." } },
      choices = {
        { text = "Does Mudduk ever catch you at it?", next = "w8_rust2" },
        { text = "A good warrior oils their own blade.", next = "BACK", reply = "He does, with Mudduk's fat, which is why Mudduk shouts every night. We are old men of the Horde, and shouting is how we say hello." },
        { text = "I smith too. Fat or oil, which is better?", next = "w8_rust2_g", when = { profession = "Blacksmithing" } },
        { text = "I had something else on my mind, Vharr.", next = "BACK" },
      },
    },
    w8_rust2 = {
      lines = {
        { id = "w8_rust2_a", text = "Every night, and every night he shouts, and every night I take it anyway. We are old men of the Horde, both of us, and shouting is how we say we are glad the other one is still alive." },
      },
      choices = {
        { text = "I'll oil my weapon before I sleep tonight.", next = "BACK" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w8_rust2_g = {
      lines = {
        { id = "w8_rust2_bs", when = { profession = "Blacksmithing" }, text = "Fat, here, because the goblins' oil thins in this heat and runs off by midnight. In Orgrimmar I would say oil, but Orgrimmar is dry and honest, and this jungle is neither." },
      },
      choices = {
        { text = "I'll oil my weapon before I sleep tonight.", next = "BACK" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    dd_vharr_b = {
      lines = {
        { id = "dd_vharr_b_a", text = "Good, because the Bloodscalp raid our supply lines every week and take heads for their shrines. The Darkspear in this camp say they were kin once, long ago, but kin who takes your head is no kin of yours." },
      },
      choices = {
        { text = "A warrior should win with the strength of their own arm.", next = "BACK", reply = "Orcs believe the same, and the steel only helps the arm. Trolls who poison their blades fight like cowards, and they die like them too.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Poison your blade; honor won't help you against a troll.", next = "BACK", reply = "The Skullsplitters fight that way, and they would welcome you. Here, we leave poison to the shadows.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Kin or not, they chose blood. They get blood back.", next = "dd_vharr_b2", fx = { align = { light = -1 } } },
        { text = "If they were kin, maybe some could still be turned.", next = "dd_vharr_b2", fx = { align = { light = 1 } } },
      },
    },
    dd_vharr_b2 = {
      lines = {
        { id = "dd_vharr_b2a", text = "Talk to the Darkspear about that, not to me, because I only sell steel and keep it sharp. Whatever you choose, carry a good blade while you choose it." },
      },
      choices = { { text = "I have another question for you, Vharr.", next = "BACK" } },
    },

    hello = {
      lines = {
        { id = "dd_bloodscalp_vharr", when = { killed = { name = "Bloodscalp", min = 50 } },
          text = "Your blade's notched with Bloodscalp bone, I can see it from here, and a lot of it. They're trolls who forgot the Darkspear were ever their cousins, so I'll not mourn a single one of them, and I'll sharpen that edge for the next." },

        { id = "h_default", key = true,
          text = "I am Vharr, and I arm Grom'gol. The steel comes on the zeppelin from Orgrimmar, and the rest comes from goblins in Booty Bay who charge too much and smile while they do it." },
        { id = "h_orc", when = { race = "Orc" },
          text = "An orc who knows what a good axe is worth, I hope. The grunts here buy whatever is cheapest, and then they come back missing fingers and blame my steel." },
        { id = "h_troll", when = { race = "Troll" },
          text = "Darkspear, you will want something light that throws well, I think. Your people kill from the trees, and I have learned to stock for it." },
      },
      again = {
        { id = "h_again", text = "I have steel to sharpen, so speak while the stone turns." },
        { id = "h_again2", text = "Let the grindstone cool a little while we talk." },
      },
      choices = {
        { text = "I've cut down many Bloodscalp, Vharr.", next = "dd_vharr_b", when = { killed = { name = "Bloodscalp", min = 50 } } },

        { text = "Show me your weapons.", next = "BUSINESS" },
        { text = "What weapon works best against the trolls here?", next = "trolls" },
        { text = "You don't think much of the goblins.", next = "goblins" },
        { text = "Your thumb has more scars than mine.", next = "thumb" },
        { text = "What about the ogres in the Mosh'Ogg mound?", next = "ogres" },
        { text = "I need a blade that bites, smith. What do you have?", next = "warrior", when = { class = { "WARRIOR", "ROGUE" } } },
        { text = "Do Forsaken hands suit an orc's axe?", next = "undead", when = { race = "Scourge" } },
        { text = "How do you keep steel from rusting in this damp?", next = "w8_rust" },
        { text = "I'll be on my way.", next = "END" },
      },
    },

    trolls = {
      lines = { { id = "tr_default", text = "Something heavy, because the Bloodscalp and the Skullsplitter come at you fast and wild, and a light blade only makes them angry. An axe takes the arm off before the spear reaches you, and that is the whole of my advice." } },
      choices = {
        { text = "And the Darkspear among us?", next = "darkspear" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    darkspear = {
      big = true,
      lines = { { id = "da_default", text = "The Darkspear are Horde, and I sell to them gladly. But a troll is a troll in the jungle at night, and some of the grunts here have trouble telling one kind from another when the screaming starts." } },
      choices = {
        { text = "The Darkspear are our brothers. Tell your grunts to learn the difference.", next = "BACK", reply = "I have told them, and I will tell them again, louder. A Darkspear speared by a grunt in the dark is a shame on the whole camp.", fx = { align = { honor = 1 } } },
        { text = "Then the Darkspear should keep clear of the fighting.", next = "BACK", reply = "That would be easier, but it would not be Horde. Thrall made them our brothers, and we will learn to see in the dark before we send them away.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    thumb = {
      lines = { { id = "th_default", text = "Every scar is a blade I would not sell. If it cuts my thumb with no weight behind it, it will cut a troll with my arm behind it, and if it does not, it goes back on the zeppelin to the smith who made it." } },
      choices = {
        { text = "Who makes your steel in Orgrimmar?", next = "th_smith" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    th_smith = {
      lines = { { id = "ths_default", text = "The forges in the Valley of Honor, where the smiths remember the old ways from before the demon blood. The steel there is honest, and I send them back the bad blades with a note so they remember Vharr's thumb." } },
      choices = {
        { text = "Do you ever forge your own?", next = "th_own" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    th_own = {
      lines = { { id = "tho_default", text = "Not here; the damp would rust my anvil in a week. One day, when the jungle is ours and the camp has stone walls, I will build a forge here, and the grunts will carry Grom'gol steel. Until then I sharpen and I sell." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },

    ogres = {
      lines = { { id = "og_default", text = "Big, slow and stupid, until one of their mages throws fire at you, and then only big and slow. A mace for an ogre, because their hides turn a blade, and aim for the knees, because you will not reach the head." } },
      choices = {
        { text = "Some ogres fight for the Horde now.", next = "BACK", fx = { learn = { "mosh_ogg" } },
          reply = "Some do, the Stonemaul down in the Dustwallow marsh. These do not, and they will learn the difference from my maces." },
        { text = "I had something else on my mind.", next = "BACK", fx = { learn = { "mosh_ogg" } } },
      },
    },

    warrior = {
      lines = { { id = "wa_default", text = "Then hold out your hand and let me see how you grip. Too tight, and the blade will turn in your palm the first time it strikes bone. Loosen it, {class}, and let the weight do the work." } },
      choices = { { text = "Can we turn to something else?", next = "BACK", fx = { trait = { practical = 1 } } } },
    },

    undead = {
      lines = { { id = "un_default", text = "Forsaken hands are weaker and colder, but they do not flinch, and that counts for a great deal. Take something lighter than an orc would carry and strike more often, and do not let the troll's spear reach what is left of your ribs." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },

    goblins = {
      lines = { { id = "go_default", text = "They make good steel and they sell it to anyone, Horde or Alliance, and then they sit in Booty Bay counting it while we bleed for this ground. An orc forges for his own people, and a goblin forges for his purse, and I know which I trust in battle." } },
      choices = {
        { text = "Their steel spends just as well as yours.", next = "BACK", fx = { trait = { skeptical = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },

  topics = {
    _none = { { id = "tp_none", text = "I sell weapons. Ask someone who sells talk." } },
    mosh_ogg = { { id = "tp_moshogg", text = "Take a mace and aim for the knees. You will not reach the head." } },
    goblins = { { id = "tp_goblins", text = "They forge for their purse, and they sell to anyone. I trust orc steel." } },
  },
}

---------------------------------------------------------------------------
-- Mudduk, cook
---------------------------------------------------------------------------
P:NPC {
  key = "mudduk", id = TODO_NPC("Mudduk"), name = "Mudduk",
  title = "Superior Cook",
  bible = "bibles/gromgol_camp.md", role = "trainer", tier = "service",
  communities = { "gromgol" }, temper = { "cheerful", "proud" }, values = { "food", "comfort" },
  notices = { "craft", "race" },

  impression = {
    first = "He hands you a spiced bowl before he tells you his name.",
    third = "{name} ate from Mudduk's pot at Grom'gol, where the orc cook teaches anyone who will stand still long enough.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You came back, and you came back hungry, I can see it. Sit at my fire; the rule still holds, eat first and talk after." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You will eat, because nobody in Grom'gol goes hungry. But you eat at the edge of my fire, and you eat quietly." },
    { id = "g_default", text = "Eat first and talk after, that is the rule at my fire, and nobody in this camp has broken it and kept their supper." },
    { id = "g_back", when = { metBefore = true }, text = "You came back for the stew, I knew it. Everyone comes back for the stew." },
  },

  notice = {
    { id = "n_cook", cat = "craft", when = { profession = "Cooking" },
      text = "You smell of woodsmoke and raptor fat, so you cook. Good, then you will understand why I do not let the grunts near my spices." },
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "Do not look in the pot, friend. There is no kodo in it, I promise, but you will feel better if you do not look." },
  },

  start = "hello",
  nodes = {
    x7_nargatt = {
      lines = { { id = "x7_nargatt_l", text = "Ha! His bread is good bread, and I will say so to anyone except Nargatt. But bread is for walking, and stew is for coming home, and a grunt who comes back from the Mosh'Ogg mound wants my pot, not a heel of crust." } },
      choices = {
        { text = "So you both feed the camp.", next = "x7_nargatt2" },
        { text = "His bread travels, though. Your pot doesn't.", next = "x7_nargatt2" },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    x7_nargatt2 = {
      lines = { { id = "x7_nargatt2_l", text = "That is true, and it is why I send him a bowl every night, and he sends me a loaf every morning, and we tell everyone we cannot stand each other. The grunts believe it, which keeps them entertained." } },
      choices = {
        { text = "Your secret's safe with me.", next = "BACK", reply = "Good. If Nargatt hears that I told you, I will deny everything and put more pepper in his bowl." },
        { text = "Let me ask you about something else, Mudduk.", next = "BACK" },
      },
    },
    x7_help = {
      lines = { { id = "x7_help_l", text = "A peon called Grizz, who stirs and says nothing but zug zug, and a Darkspear boy who brings me roots and steals the raptor ribs. I pretend not to see the ribs, because he is growing, and because the roots are good." } },
      choices = {
        { text = "That's kind of you.", next = "x7_help2" },
        { text = "A thief in the kitchen? You should stop him.", next = "x7_help2" },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    x7_help2 = {
      lines = {
        { id = "x7_help2_l", text = "In the camps, I stole bread from the guards' kitchen, and the human cook pretended not to see me too. I have never forgotten him, so the boy can have his ribs, and one day perhaps he will remember an orc cook." },
        { id = "x7_help2_tr", when = { race = "Troll" }, text = "He is one of your people, from Sen'jin, and he laughs like you do, mon. In the camps I stole bread from the guards' kitchen and the human cook pretended not to see, so the boy can have his ribs, and one day perhaps he will remember an orc cook." },
      },
      choices = {
        { text = "Kindness given is kindness kept.", next = "BACK", reply = "That is what the pot teaches, if you stand over it long enough." },
        { text = "Can we turn to something else, then?", next = "BACK" },
      },
    },
    w8_dur = {
      lines = { { id = "w8_dur_a", text = "Scorpid, roasted in the shell on hot stones, and cactus apples split open with the juice running down your arm. Nothing in this jungle tastes of sun and dust, and an orc's belly remembers Durotar even when his feet have forgotten it." } },
      choices = {
        { text = "Could you get scorpid on the zeppelin?", next = "w8_dur2" },
        { text = "Raptor is good enough for any orc.", next = "BACK", reply = "Good enough to fill a belly, yes, but not to remind a grunt of home. I tried bringing scorpid south once, and the goblin on the zeppelin lost them over the Badlands." },
        { text = "My mother cooked scorpid every harvest festival.", next = "w8_dur2_g", when = { race = "Orc" } },
        { text = "Let's speak of something else, Mudduk.", next = "BACK" },
      },
    },
    w8_dur2 = {
      lines = {
        { id = "w8_dur2_a", text = "I tried once, and the goblin on the ship let them out over the Badlands, or so he says, and I think he ate them. Now I ask the grunts coming south to bring me a sack of cactus apples, and one in three remembers, and I feed that one first." },
      },
      choices = {
        { text = "I'll remember the cactus apples.", next = "BACK" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w8_dur2_g = {
      lines = {
        { id = "w8_dur2_orc", when = { race = "Orc" }, text = "Then you know! Bring me a scorpid from home the next time you come south, and I will cook it the way your mother did, and the whole fire will be jealous of you." },
      },
      choices = {
        { text = "I'll remember the cactus apples.", next = "BACK" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "dd_defense_mudduk", when = { questDone = TODO_QUEST("The Defense of Grom'gol") },
          text = "Commander Aggro'gosh says you helped hold Grom'gol against the jungle beasts, so you'll eat first tonight. I'll put an extra piece of meat in the bowl, because a warrior who bleeds for the camp should be fed like one." },

        { id = "h_default", key = true,
          text = "Mudduk, cook of Grom'gol, and I feed every grunt, every shaman and every wind rider in this camp. Soldiers fight on their bellies, and in this jungle there is always something new to put in the pot." },
        { id = "h_cook", when = { profession = "Cooking" },
          text = "Another cook! Come, come, I will teach you what I know, and you will tell me what they are eating in Orgrimmar these days, because the zeppelin brings me nothing but salt pork." },
      },
      again = {
        { id = "h_again", text = "Stir while you ask; it keeps the bottom from burning." },
        { id = "h_again2", text = "This stew is not going anywhere, and neither am I, so talk on." },
      },
      choices = {
        { text = "A cook should share the pot fairly, grunt and chieftain alike.", next = "BACK", reply = "My rule exactly, and the Warchief himself would get the same bowl. A grunt who fights on an empty belly is a grunt I have failed.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Save the best cuts for whoever brings you the most meat.", next = "BACK", reply = "Goblins cook that way, for whoever pays. In my camp the best cuts go to the wounded, and that does not change.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Teach me to cook.", next = "BUSINESS" },
        { text = "What's in the stew?", next = "stew" },
        { text = "What's the strangest thing you've cooked here?", next = "strange" },
        { text = "Who eats at your fire?", next = "who" },
        { text = "Your pot looks older than the camp.", next = "pot" },
        { text = "Is there really no kodo in that pot?", next = "kodo", when = { race = "Tauren" } },
        { text = "There's a Darkspear root in that stew, mon. I know the smell.", next = "troll", when = { race = "Troll" } },
        { text = "What do you miss cooking from Durotar?", next = "w8_dur" },
        { text = "Nargatt says it's his bread that feeds the jungle.", next = "x7_nargatt" },
        { text = "Who helps you at the fire?", next = "x7_help" },
        { text = "I'm not hungry, thanks.", next = "END" },
      },
    },

    stew = {
      lines = { { id = "st_default", text = "Raptor, mostly, and river crocolisk when the hunters bring it, and a root the Darkspear showed me that makes your tongue go numb for a moment. Nobody has died of it yet, so I keep using it." } },
      choices = {
        { text = "Yet?", next = "yet" },
        { text = "I have another question for you, Mudduk.", next = "BACK" },
      },
    },
    yet = {
      big = true,
      lines = { { id = "ye_default", text = "One grunt went very quiet for a day, but he was a quiet one already, so I do not count him. The commander says I am to tell the grunts what goes in the pot, and I say a cook who explains himself never gets to cook anything new." } },
      choices = {
        { text = "The commander's right. Tell them what they're eating.", next = "BACK", reply = "The commander's right about many things, but not about my pot. Tell a grunt what he eats and he stops eating it, and a hungry grunt is a weak one.", fx = { align = { honor = 1 } } },
        { text = "They'll eat what you give them. Keep your secrets.", next = "BACK", reply = "Ha! Now you talk like a cook, and I like you for it. Full bellies ask no questions, and that is how the camp stays strong.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    who = {
      lines = { { id = "wh_default", text = "Every grunt, every scout back from the Mosh'Ogg mound, and Commander Aggro'gosh himself, who eats standing up so no one thinks he is resting. The Far Seer eats last and least, and I save him the best of the pot, though he never notices." } },
      choices = {
        { text = "The Far Seer barely touches his food. Is something wrong?", next = "wh_seer" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    wh_seer = {
      lines = { { id = "whs_default", text = "Mok'thardin says the spirits speak more clearly to an empty belly. I say the spirits would speak more kindly to a full one, and we have had this argument every night since we landed on this shore." } },
      choices = {
        { text = "Who wins the argument?", next = "wh_win" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    wh_win = {
      lines = { { id = "whw_default", text = "He does, because he is a Far Seer and I am a cook. But I notice his bowl comes back empty, and the spirits have never once complained about my stew." } },
      choices = { { text = "I have another question for you.", next = "BACK", fx = { trait = { witty = 1 } } } },
    },

    pot = {
      lines = { { id = "po_default", text = "It is older than the camp and older than me, almost. It hung over a fire in the internment camps, and when Thrall freed us I carried it out on my back, because a cook without his pot is just another orc with a spoon." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },

    kodo = {
      lines = { { id = "ko_default", text = "No kodo, I swear it on my pot. There is no kodo in all of Stranglethorn, and if there were I would leave it for your people to honour. Raptor only, and a little crocolisk, and the root." } },
      choices = { { text = "Can we turn to something else?", next = "BACK", fx = { affinity = 1 } } },
    },

    troll = {
      lines = { { id = "tr_default", text = "Of course you know it, it was a Darkspear who showed it to me, and he laughed for an hour when I tasted it raw. Tell me, how much do your people put in? I have been guessing, and the grunts have been paying for my guesses." } },
      choices = {
        { text = "A pinch only. You're using far too much.", next = "BACK",
          reply = "A pinch! That explains the quiet grunt. Thank you, friend." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    strange = {
      lines = { { id = "sr_default", text = "A basilisk, from up by the crystal mines, and the meat glittered in the pot like it was full of little stones. It tasted of nothing at all, and Kin'weelay, the Darkspear by the north gate, would not touch it, which tells you something." } },
      choices = {
        { text = "I'll take the raptor, then.", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },

  topics = {
    _none = { { id = "tp_none", text = "I do not know that, but I know you look hungry. Eat something." } },
    advice = { { id = "tp_ad", text = "Never go into the jungle hungry. The jungle is always hungry too." } },
    mokthardin = { { id = "tp_seer", text = "He says the spirits like an empty belly. His bowl always comes back empty, though." } },
  },
}

---------------------------------------------------------------------------
-- Nerrist, trade goods
---------------------------------------------------------------------------
P:NPC {
  key = "nerrist", id = TODO_NPC("Nerrist"), name = "Nerrist",
  title = "Trade Goods",
  bible = "bibles/gromgol_camp.md", role = "vendor", tier = "service",
  communities = { "gromgol" }, temper = { "sharp", "dry" }, values = { "order", "thrift" },
  notices = { "craft" },

  impression = {
    first = "She knows to the last spool what is in each crate.",
    third = "{name} bought from Nerrist, the orc who keeps the trade goods at Grom'gol in good order.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back, and with nothing rotted in your pack, I see. You keep your goods the way an orc should, and I respect that." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. Tell me the crate, pay, and go, because I have rot to fight and no time for you." },
    { id = "g_default", text = "Thread, flux, vials and salt, and none of it is free. Tell me what you need and I will tell you which crate." },
    { id = "g_back", when = { metBefore = true }, text = "Back already? What did you run out of this time?" },
  },

  notice = {
    { id = "n_craft", cat = "craft", when = { profession = { "Tailoring", "Leatherworking", "Alchemy", "Blacksmithing" } },
      text = "A crafter. Then you know that thread rots in this damp, so buy what you need for a week and no more." },
  },

  start = "hello",
  nodes = {
    x7_squibby = {
      lines = { { id = "x7_squibby_l", text = "Never lost, but sometimes delayed, and sometimes lighter than the ledger says. The goblin swears the weight is lost to the damp, and I tell him the damp does not drink rum, and we both smile and count it again." } },
      choices = {
        { text = "You think he skims.", next = "x7_squibby2" },
        { text = "Damp can be expensive.", next = "x7_squibby2" },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    x7_squibby2 = {
      lines = { { id = "x7_squibby2_l", text = "Every crate that passes through a goblin's hands comes out a little lighter, the way a river comes out of a mountain a little colder. I count what lands, I write down what is missing, and the commander reads it every month and sighs." } },
      choices = {
        { text = "Honest counting is its own victory.", next = "BACK", reply = "It is the only kind of victory a quartermaster gets, so I take it." },
        { text = "I have another question for you, Nerrist.", next = "BACK" },
      },
    },
    x7_after = {
      lines = { { id = "x7_after_l", text = "Open a stall in the Drag, in Orgrimmar, somewhere dry, where nothing grows a beard overnight. I would sell rope and salt and lamp oil to old grunts, and count my own coin, and nobody would count me." } },
      choices = {
        { text = "That sounds like a good life.", next = "x7_after2" },
        { text = "Do you think the war will ever be done?", next = "x7_after2" },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    x7_after2 = {
      lines = {
        { id = "x7_after2_l", text = "It would be. But there is always another camp somewhere that needs its stores counted, and I am good at it, so I expect I will be counting crates in some jungle when I am grey." },
        { id = "x7_after2_o", when = { race = "Orc" }, text = "You remember the camps too, perhaps, and know why a dry stall in Orgrimmar sounds like paradise. But there is always another camp somewhere that needs its stores counted, and I expect I will be counting when I am grey." },
      },
      choices = {
        { text = "Then save a corner of the Drag for yourself.", next = "BACK", reply = "I will. A small one, by a window." },
        { text = "I have another question for you, then.", next = "BACK" },
      },
    },
    w8_thf = {
      lines = { { id = "w8_thf_a", text = "The monkeys, the rats and the grunts, in that order, and the monkeys are the only ones honest enough to run when they are caught. A jungle monkey can untie a knot faster than any goblin, and it takes the salt, which nobody else would think to steal." } },
      choices = {
        { text = "Why would a monkey want salt?", next = "w8_thf2" },
        { text = "Set a trap, and the problem's solved.", next = "BACK", reply = "I tried a trap once and caught a grunt, which settled who was taking the dried meat, but not who was taking the salt." },
        { text = "The jungle monkeys are clever, mon. Don't fight them.", next = "w8_thf2_g", when = { race = "Troll" } },
        { text = "I'd like to talk about something else, Nerrist.", next = "BACK" },
      },
    },
    w8_thf2 = {
      lines = {
        { id = "w8_thf2_a", text = "The same reason the raptors lick the stones by the river, I think, because the jungle sweats it out of everything that lives here. I tried a trap once and caught a grunt, which settled the question of who was taking the dried meat." },
      },
      choices = {
        { text = "You caught a grunt? What did you do?", next = "BACK", reply = "I counted what he owed and took it out of his rations for a month, and now he carries my crates for nothing and thinks it was his idea." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w8_thf2_g = {
      lines = {
        { id = "w8_thf2_tr", when = { race = "Troll" }, text = "Your people say that, and the Darkspear in camp leave a little salt out for them on purpose. I think it is foolishness, but my crates have been safer since they started, so I count it and say nothing." },
      },
      choices = {
        { text = "You caught a grunt? What did you do?", next = "BACK", reply = "I counted what he owed and took it out of his rations for a month, and now he carries my crates for nothing and thinks it was his idea." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Nerrist. I keep the trade goods for Grom'gol, and I keep them dry, which in this jungle is a war of its own. The rot gets into everything if you let it, and I do not let it." },
        { id = "h_goblin", when = { race = "Goblin" },
          text = "A goblin, come to see what an orc charges. Less than Booty Bay, and you may tell them so." },
      },
      again = {
        { id = "h_again", text = "I have a crate to count, but I can count around you." },
        { id = "h_again2", text = "Be quick about it, because the damp does not wait for anyone." },
      },
      choices = {
        { text = "Count the stores honestly, even when the quartermaster wants more.", next = "BACK", reply = "I count them to the last spool and I say what I count. A lie in the ledger is a grunt with no salt for his wounds.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Skim a little from the crates; nobody counts the rot.", next = "BACK", reply = "I count the rot, and I count the thieves who blame it. Say that again in this camp and you will learn how.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Show me what you have.", next = "BUSINESS" },
        { text = "How do you keep anything dry here?", next = "damp" },
        { text = "Where do your goods come from?", next = "supply" },
        { text = "What sells fastest in a war camp?", next = "sells" },
        { text = "You count those crates like a quartermaster.", next = "count" },
        { text = "I came down on the zeppelin from the Undercity.", next = "undead", when = { race = "Scourge" } },
        { text = "How do you keep silk from rotting?", next = "silk", when = { profession = "Tailoring" } },
        { text = "Does anything in this camp steal from your stores?", next = "w8_thf" },
        { text = "Does Squibby ever lose your crates?", next = "x7_squibby" },
        { text = "What will you do when this war is done?", next = "x7_after" },
        { text = "Nothing today.", next = "END" },
      },
    },

    damp = {
      lines = { { id = "dm_default", text = "Salt in the bottom of every crate, oilcloth over the top, and nothing ever touches the ground, and so my stall stands on stones. A grunt laughed at my stones once, and then his tent flooded in the rains, and he has not laughed since." } },
      choices = {
        { text = "That's careful work.", next = "BACK", fx = { trait = { patient = 1 } } },
        { text = "What rots the worst?", next = "dm_worst" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    dm_worst = {
      lines = { { id = "dmw_default", text = "Leather, then thread, then the grunts' boots, and the boots I cannot help. A hide left out for one night grows a green fur by morning, so the hunters bring their skins to me before they bring them to the fire." } },
      choices = {
        { text = "And the vials? Does the damp spoil them?", next = "dm_vials" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    dm_vials = {
      lines = { { id = "dmv_default", text = "The glass does not rot, but the corks swell and split, and then whatever is inside turns to swamp water. I seal them with wax from the Undercity, which the Forsaken make from things I do not ask about." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },

    sells = {
      lines = { { id = "se_default", text = "Linen for bandages, before everything else, and after that salt for the meat and flux for the smiths. A camp at war bleeds and eats and breaks things, and I sell to all three." } },
      choices = {
        { text = "Do the wounded pay for their own bandages?", next = "se_pay" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    se_pay = {
      lines = { { id = "sep_default", text = "The commander's purse pays for the grunts, and the travellers pay for themselves, and that is the rule. Some say the Horde should give freely to any who bleed for it, and some say a trader who gives freely has nothing left to give." } },
      choices = {
        { text = "Give the wounded what they need. The Horde is family.", next = "BACK", fx = { align = { light = 1 } },
          reply = "Family still needs thread, and thread still costs coin. But I will not turn away a bleeding grunt." },
        { text = "Charge everyone. Free goods make soft warriors.", next = "BACK", fx = { align = { light = -1 } },
          reply = "Then we agree, and my crates stay full." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    count = {
      lines = { { id = "co_default", text = "I was one, at the internment camps, before Thrall broke them open. A camp guard counted us every morning, and when I was free I swore that I would do the counting from then on, and I have counted ever since." } },
      choices = { { text = "I have another question for you.", next = "BACK", fx = { trait = { stern = 1 } } } },
    },

    undead = {
      lines = { { id = "un_default", text = "Then the zeppelin's oil stink and the endless rain won't surprise you. Keep your bandages in oilcloth, Forsaken; you heal slower than we do, and the jungle knows it." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },

    silk = {
      lines = { { id = "si_default", text = "Wrap it in linen, pack it in salt, and keep it off the ground, the same as everything else. Silk is costly and rot is cheap, so do not trust a trader who keeps silk in a basket." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK", fx = { trait = { practical = 1 } } } },
    },

    supply = {
      big = true,
      lines = { { id = "su_default", text = "Most of it comes by zeppelin from Orgrimmar and the Undercity, and the rest I buy from goblins on the coast road who do not ask where I am taking it. The commander says I should buy only from the Horde, but the Horde does not make enough thread to sew a sail." } },
      choices = {
        { text = "Buy from the Horde first. Our coin should stay with our own.", next = "BACK", reply = "I think the same, and I do it when I can. But Orgrimmar's thread rots in this damp as fast as any goblin's, so I buy what lasts.", fx = { align = { order = 1 } } },
        { text = "Buy wherever it's cheapest. The commander needn't know.", next = "BACK", reply = "The commander knows more than he says, and he would say I am being sneaky if he caught me. Still, a dry tent matters more to the grunts than where the thread came from.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    _none = { { id = "tp_none", text = "I sell goods. I do not sell answers." } },
    knows = { { id = "tp_knows", text = "Every crate in Grom'gol, and what is in it, and how long before it rots." } },
    advice = { { id = "tp_ad", text = "Keep everything off the ground. Everything." } },
    aggrogosh = { { id = "tp_aggro", text = "The commander pays for the grunts' bandages and asks me to buy Horde thread. I do one of those." } },
  },
}
