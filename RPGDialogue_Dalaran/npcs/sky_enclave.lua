-- The skycutter landing and the Sky Enclave at Dalaran's north end: Arcanist Laurain, Denaaris Stargale,
-- Belanaa Windveil and Alfina Nightgaze. Voice: bibles/dalaran.md
local P = RPGDialogueAPI:Pack("rpgd.dalaran")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "dal_laurain", id = TODO_NPC("Arcanist Laurain"), name = "Arcanist Laurain",
  bible = "bibles/dalaran.md", role = "scholar", tier = "quest",
  communities = { "dalaran", "kirin_tor" }, temper = { "nervous", "chatty" }, values = { "kind", "dutiful" },
  notices = { "class", "skyborne" },

  impression = {
    first = "She is kinder than she is calm, and she knows it.",
    third = "{name} met Arcanist Laurain, who greets travellers at Dalaran's skycutter landing.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Oh, you're back, and I'm so glad! Nothing's exploded since your last visit, and I'd like to think you're our good luck." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh. Hello again. Mind the scaffolding, please, and perhaps keep a little further from the rune circles this time." },
    { id = "g_default", text = "Welcome to Dalaran! Mind the scaffolding, please." },
    { id = "g_back", when = { metBefore = true }, text = "Oh, hello again! Nothing's exploded since you were last here, so that's nice." },
    { id = "g_horde", when = { faction = "Horde" }, text = "Oh! Um. Hello. Welcome, I suppose, if you're expected?" },
    { id = "g_away", when = { away = 14 }, text = "Oh, you're back after {away} away, and nothing has exploded in all that time, which is the official line and also mostly true!" },
    { id = "g_word_angered", when = { word = "angered" }, text = "Oh dear, someone in the city is rather upset after speaking with you, and I'm only the greeter, so I'll just say welcome and smile very hard." },
  },

  notice = {
    { id = "n_priest", cat = "class", when = { class = "PRIEST" },
      text = "If anyone comes off the next skycutter green in the face, priest, would you see to them? The Light is gentler than my bucket." },
    { id = "n_skyborne", cat = "skyborne", when = { race = "Skyborne" },
      text = "Did you come over on the skycutter? Was it bumpy? It's always bumpy, and I tell everyone to hold on, and nobody ever does." },
  },

  react = {
    { id = "r_stealth", on = "stealth", text = "Eek! Oh, it's only you. Please don't do that near the landing; I nearly fell off it." },
  },

  start = "hello",
  nodes = {
    w8_odd = {
      lines = { { id = "w8_odd_a", text = "A crate of eggs, from Valanaar, that hatched on the landing! Little blue birds, a whole flock of them, and they flew straight up into the scaffolding and they've been nesting on the Citadel ever since." } },
      choices = {
        { text = "Do the archmagi mind?", next = "w8_odd2" },
        { text = "That's lovely, actually.", next = "w8_odd2" },
        { text = "Let's speak of something else, Arcanist.", next = "BACK" },
      },
    },
    w8_odd2 = {
      lines = { { id = "w8_odd2_a", text = "Archmage Modera says they're a delightful addition to the city, and everyone else says they sing at dawn, very loudly, right outside the windows. I filled in a form about it, which I'm told is still being read." } },
      choices = {
        { text = "I hope the form goes well.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Welcome to Dalaran, {class}, and to the skycutter landing! Pay no mind to the building work, and should anything glowing and angry come round a corner, find a magus first and the way out second, at a sensible walk." },
        { id = "h_skyborne", when = { race = "Skyborne" },
          text = "Welcome down from Zephras! Take a moment to find your feet; they always seem to arrive a little after the rest of you." },
        { id = "h_horde", when = { faction = "Horde" },
          text = "You're... Horde. Is someone expecting you? No, don't answer that; just keep to the main streets and I'll pretend I've seen nothing at all." },
        { id = "h_helped", when = { questDone = TODO_QUEST("Friend of the Kirin Tor") },
          text = "You're the one who went up through the sewers! Everyone at the landing has been talking about it, which is to say, me, to the skycutter crew." },
        { id = "h_mage", when = { class = "MAGE" },
          text = "A mage! You'll know what I mean about the anomalies, then. They're mostly harmless now, mostly, and I'm sure the last one was an accident." },
        { id = "h_warrior", when = { class = "WARRIOR" },
          text = "Oh, good, someone with a sword. Not that we need one, of course, everything's perfectly fine, but it's nice to have one about." },
        { id = "h_warlock", when = { class = "WARLOCK" },
          text = "That's... something in your shadow, isn't it? Is it yours? It's yours. Please keep it close; I've a list of procedures for things like that, and none of them are pleasant." },
        { id = "h_dd_sample", when = { questDone = TODO_QUEST("A Green Sample") },
          text = "Alfina tells me you fetched her sample from the central garden, and that you came back with all your fingers. Some of those plants have opinions now, so that's a better result than most apprentices manage." },
      },
      again = {
        { id = "h_again", text = "I've time until the next skycutter comes in, and I'd much rather talk than watch the sky." },
        { id = "h_again2", text = "Visitors are the best part of this post, so stay a moment." },
      },
      choices = {
        { text = "That skycutter is a strange-looking ship.", next = "skycutter" },
        { text = "What kind of trouble should I expect here?", next = "trouble" },
        { text = "This city doesn't look all that safe to me.", next = "safe" },
        { text = "How long have you kept this post?", next = "post" },
        { text = "Can I ride that ship home to Valanaar?", next = "xhome", when = { race = "Skyborne" } },
        { text = "Mostly harmless? Is it really that bad?", next = "xmage", when = { class = "MAGE" } },
        { text = "Does a Horde visitor frighten you, Arcanist?", next = "xhorde", when = { faction = "Horde" } },
        { text = "What's the strangest thing to come off the skycutter?", next = "w8_odd" },
        { text = "Thank you, Arcanist.", next = "END" },
      },
    },

    skycutter = {
      lines = {
        { id = "sc_default", key = true, text = "It's the ship that runs between this landing and Valanaar on Zephras Isle, which is up in Skywall, in the Plane of Air, if you can believe it. Archmage Ansirem worked a long while to make the crossing steady, and steady is a generous word for it." },
      },
      choices = {
        { text = "I'd guess not just anyone can ride it.", next = "skycutter_any" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    skycutter_any = {
      lines = {
        { id = "sa_default", text = "Anyone at all, though it's mostly Skyborne coming and going and the odd scholar who wanted to see the sky from the wrong side. Hold on to something, is my advice, and don't look down while you're between the planes." },
      },
      choices = {
        { text = "What's it like, between the planes?", next = "skycutter_between" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    skycutter_between = {
      lines = {
        { id = "sb_default", text = "I wouldn't know; I've never been! I've seen what people look like when they come off, though, and it's the face you make when a stair isn't where you thought it was, except for an hour." },
      },
      choices = {
        { text = "I'll be sure to hold on.", next = "BACK", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    trouble = {
      lines = {
        { id = "tr_default", text = "Anomalies, mostly, little knots of loose magic that wandered off from the Citadel and got into things. We had worse in the bad days, demons and so on, and I'm told that's all finished, but I keep the list of exits memorised anyway." },
      },
      choices = {
        { text = "And if one comes at you?", next = "trouble2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    trouble2 = {
      lines = {
        { id = "t2_default", text = "I scream, quite loudly and very professionally, and then a magus comes. It has worked every time so far, though I'd rather not keep testing it." },
      },
      choices = {
        { text = "Next time, shout for me as well.", next = "BACK", fx = { affinity = 2, trait = { brave = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    safe = {
      big = true,
      lines = {
        { id = "sf_default", text = "Archmage Modera says it is, and the guards say it is, and I say it is too, because that's my job. Between us, I still flinch whenever the lamps flicker." },
        { id = "sf_after", when = { killed = { name = "Shade of the Archmage", min = 1 } },
          text = "It is now, I think, truly! The lamps haven't flickered since whatever was in the Citadel stopped, and I've only flinched twice this week." },
      },
      choices = {
        { text = "Courage is flinching and staying anyway. You're doing fine.", next = "BACK", reply = "Oh, that's a lovely thing to say, and I'm going to remember it the next time the lamps go funny, though I'll probably still squeak a little.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "If you're that frightened, find a quieter post.", next = "BACK", reply = "Well, I suppose I could, but then who would tell the new arrivals where the exits are, and I've got the speech memorised, you see.", fx = { affinity = -1, align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    post = {
      lines = {
        { id = "po_default", text = "Only since the dome came down, so not long. They wanted someone cheerful at the landing, and I am cheerful, mostly, whenever the ship comes in on time." },
      },
      choices = {
        { text = "You carry yourself like a Kirin Tor magus.", next = "post_rank" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    post_rank = {
      lines = {
        { id = "pr_default", text = "An arcanist, which is one rung below the people who are allowed to argue with archmagi. I hope to climb another rung before I'm old, if the city stays in one piece that long." },
      },
      choices = {
        { text = "You'll get there.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    xhome = {
      lines = {
        { id = "xh_default", text = "Oh, yes! It goes back to Valanaar whenever it comes in. Though everyone I've seen step off it looks as if they've no intention of going back soon, so you'd be the first." },
      },
      choices = {
        { text = "There's not much left to go back to.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xmage = {
      lines = {
        { id = "xm_default", text = "Oh, that? That's just how I laugh when the honest answer is 'a little'. The Citadel's calmer than it was, and the anomalies are fewer, and I'm sure the scorch on the landing was there before." },
      },
      choices = {
        { text = "What anomalies, exactly?", next = "trouble" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xhorde = {
      big = true,
      lines = {
        { id = "xho_default", text = "A little, I admit, though Archmage Modera says you're here at her leave. I'm trying very hard to be welcoming, and I'd appreciate it if you didn't make that difficult." },
      },
      choices = {
        { text = "I'm here to help. You've nothing to fear from me.", next = "BACK", reply = "Oh, what a relief, honestly, and I'm sorry for staring, because the guidebooks don't say much about the Horde except where not to stand.", fx = { affinity = 2, align = { light = 1 } } },
        { text = "Fear's healthy, Arcanist. Keep it.", next = "BACK", reply = "Oh, I intend to, believe me, though I'd rather you didn't sound quite so pleased about it while you're standing that close to the skycutter.", fx = { affinity = -1, align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "I can tell you of the landing, the ship and the way to every exit, and a little gossip besides. What would you like?" } },
    advice = { { id = "tp_ad", text = "Walk, don't run, and always know where the nearest magus is. That's the whole of the procedure, really." } },
    dalaran = { { id = "tp_dalaran", text = "Welcome, welcome, and yes, it's still being rebuilt, and no, that tower isn't supposed to lean like that! We're doing our best, and the dome came down only lately, so mind the scaffolding and smile at the magi." } },
    kirin_tor = { { id = "tp_kirin_tor", text = "The Kirin Tor run Dalaran, and they're very wise and very busy, so please don't interrupt any of them mid-spell. I'm one rung below an archmage, which means I get all the greeting and none of the authority." } },
    scourge = { { id = "tp_scourge", when = { faction = "Horde" }, text = "I'm told we're to be polite to you, and I'm trying, so please don't make me regret it! The Scourge came within sight of these walls once, so let's keep our enemies to the dead ones." }, { id = "tp_scourge2", text = "The Scourge came within sight of these very walls, and we lost good magi stopping them. I still check the north road from the landing every morning, though I'm told that's not my job." } },
    kelthuzad = { { id = "tp_kelthuzad", text = "Oh, please don't say that name too loudly, everyone here gets twitchy. He was one of ours once, a member of the council, and he left with his necromancy and our secrets." } },
    _none = { { id = "tp_none", text = "Oh, I couldn't say! Try one of the magi in the Citadel; they know everything, or say they do." } },
  },
}

P:NPC {
  key = "dal_denaaris", id = TODO_NPC("Denaaris Stargale"), name = "Denaaris Stargale",
  bible = "bibles/dalaran.md", role = "citizen", tier = "quest",
  communities = { "dalaran", "high_order" }, temper = { "steady" }, values = { "loyal", "kind" },
  notices = { "skyborne" },

  impression = {
    first = "He is homesick and too courteous to say so unless asked.",
    third = "{name} met Denaaris Stargale of the High Order, who keeps the Skyborne portal to Stormwind in Dalaran's Sky Enclave.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Winds be with you, friend, and welcome back. It is good to see a face I know, so far from home." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Wind's greetings. The portal to Stormwind is just there, and I would be glad if you made good use of it." },
    { id = "g_default", text = "Wind's greetings, friend, and welcome to the Sky Enclave's portal." },
    { id = "g_skyborne", when = { race = "Skyborne" }, text = "Winds be with you, {g:kinsman|kinswoman}. Stormwind is only a step away." },
  },

  notice = {
    { id = "n_skyborne", cat = "skyborne", when = { race = "Skyborne", band = { "Greenhorn", "Blooded" } },
      text = "You've the look of someone fresh off the skycutter. Sit a moment if your legs are still somewhere over Skywall; everyone's are, the first time." },
  },

  start = "hello",
  nodes = {
    q7_ley = {
      lines = { { id = "q7_ley_l", text = "Much louder. On Zephras the magic sang on the wind, high and thin, but here it hums up from the stones like a great bell that never quite stops ringing. My first week I couldn't sleep at all, and I thought the city was angry with me." } },
      choices = {
        { text = "How do you sleep now?", next = "q7_ley2" },
        { text = "That sounds unsettling. Something else.", next = "BACK" },
      },
    },
    q7_ley2 = {
      lines = { { id = "q7_ley2_l", text = "With wool in my ears and my bed pushed against the outer wall, where the hum is softest. A Kirin Tor magus laughed when I told him, and then admitted he'd done the same thing his first year as an apprentice, which made me feel much better." } },
      choices = {
        { text = "So even the Kirin Tor had to get used to it.", next = "BACK", reply = "Everyone does, I think. The city just doesn't mention it to newcomers." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_idle = {
      lines = { { id = "q7_idle_l", text = "I study Common from Stormwind broadsheets that travellers leave behind, though half the words are about taxes and the other half about the Defias. I've learned a great deal about the price of grain in Westfall and very little about how to order bread." } },
      choices = {
        { text = "I could teach you a useful phrase.", next = "q7_idle2" },
        { text = "Taxes and bandits. Sounds right. Something else.", next = "BACK" },
      },
    },
    q7_idle2 = {
      lines = { { id = "q7_idle2_l", text = "Would you? Then tell me what a Stormwind person actually says in a shop, because the broadsheets are very formal, and I suspect nobody in the Trade District says hereby." } },
      choices = {
        { text = "Say 'Morning, love, what's fresh today?' Works every time.", next = "BACK", when = { race = "Human" }, reply = "Morning, love, what's fresh today? Oh, I like that. I'll try it on Belanaa first." },
        { text = "Just smile and point. It works anywhere.", next = "BACK", reply = "Smile and point. That I can manage, winds willing." },
        { text = "Maybe another time.", next = "BACK" },
      },
    },
    w8_who = {
      lines = { { id = "w8_who_a", text = "The young ones from the High Order, going to Stormwind to see the markets and coming back with their purses empty and their eyes full. And Belanaa, every week, to buy cloth, because she says Stormwind wool is the only thing that keeps out these mountains' cold." } },
      choices = {
        { text = "Do any of them stay in Stormwind?", next = "w8_who2" },
        { text = "Do their families miss them?", next = "w8_who2" },
        { text = "I'm Skyborne too. What's the trick to Stormwind?", next = "w8_who2_g", when = { race = "Skyborne" } },
        { text = "Can we turn to something else, Denaaris?", next = "BACK" },
      },
    },
    w8_who2 = {
      lines = {
        { id = "w8_who2_a", text = "One did, a girl who fell in love with the canals and now apprentices with a boatwright. Her mother writes to me to ask how she is, as if I could see her from here, and I write back that the winds are kind, which I hope is true." },
      },
      choices = {
        { text = "Winds be with her.", next = "BACK" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w8_who2_g = {
      lines = {
        { id = "w8_who2_sky", when = { race = "Skyborne" }, text = "Keep your feet on the cobbles, {g:kinsman|kinswoman}, and your purse in your hand, and don't look up at the walls too long or the humans will think you're lost. Everyone does it once, and I did it twice." },
      },
      choices = {
        { text = "Winds be with her.", next = "BACK" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Wind's greetings, friend. This portal goes to Stormwind, though I'm only permitted to send our own people through it, so if you aren't shen'dorei, I'm afraid the road is yours." },
        { id = "h_skyborne", when = { race = "Skyborne" },
          text = "Wind's greetings! The portal behind me goes straight to Stormwind whenever you need it, and between you and me, it's much warmer there than in these mountains." },
        { id = "h_arrived", tags = { "news" }, when = { questRecent = { TODO_QUEST("The Magical City of Dalaran"), days = 3 } },
          text = "You made the crossing, and in one piece! Welcome to Dalaran, and welcome to Azeroth, which I'm told is the proper way to put it." },
        { id = "h_welcome", when = { questActive = TODO_QUEST("Welcome to Azeroth") },
          text = "Go on, then, Azeroth is waiting, and it's larger than every isle we ever had put together." },
        { id = "h_human", when = { race = "Human" },
          text = "Wind's greetings. You're from Stormwind, perhaps? I'd ask you a hundred questions about it, if I didn't think it would be rude." },
      },
      again = {
        { id = "h_again", text = "I've nowhere to be but here, and the ley lines under this city are louder than anything I knew on Zephras, so I'm glad of a voice to listen to instead." },
      },
      choices = {
        { text = "Only Skyborne come through that portal, I notice.", next = "only" },
        { text = "What's this part of the city?", next = "enclave" },
        { text = "What did you make of Stormwind?", next = "stormwind" },
        { text = "Do you miss Zephras?", next = "xmiss", when = { race = "Skyborne" } },
        { text = "I'm from Stormwind, as it happens.", next = "xhuman", when = { race = "Human" } },
        { text = "Evengale expects us to bring something useful home, Denaaris.", next = "xorig_enclave", when = { origin = "skyborne_sky_enclave_student" } },
        { text = "Who comes through the portal most often?", next = "w8_who" },
        { text = "You said the ley lines here are louder than Zephras.", next = "q7_ley" },
        { text = "What do you do when nobody needs the portal?", next = "q7_idle" },
        { text = "Winds be with you.", next = "END" },
      },
    },

    xorig_enclave = {
      lines = {
        { id = "xen_default", text = "She does, and she'll ask you what it is the moment you walk in, so I'd have an answer ready. It's the word home that I keep turning over, though. When you say it, do you still mean the isle, or do you mean here?" },
      },
      choices = {
        { text = "The isle, always.", next = "BACK", fx = { affinity = 1 } },
        { text = "Wherever the High Order stands now.", next = "BACK" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    only = {
      lines = {
        { id = "on_default", text = "The Kirin Tor were generous to open a door for us at all, and they asked that it stay a door for the High Order and not a public road. I don't argue with the people holding up the roof I sleep under." },
      },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },

    enclave = {
      lines = {
        { id = "en_default", key = true, text = "The Sky Enclave, the corner of Dalaran the Kirin Tor set aside for the High Order. Belanaa takes in cloth for our people, Alfina teaches our druids, and the cats wander through as if they signed the agreement." },
      },
      choices = {
        { text = "I don't know this Alfina you mention.", next = "alfina" },
        { text = "Your people need cloth?", next = "cloth" },
        { text = "Can we turn to something else?", next = "BACK", fx = { learn = { "two_orders" } } },
      },
    },
    alfina = {
      lines = {
        { id = "al_default", text = "A night elf, if you can imagine, a druid teaching in the Kirin Tor's city. Our druids are few, and the ones we have lean toward the winds before the moon, so she has her hands full with them." },
      },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    cloth = {
      lines = {
        { id = "cl_default", text = "These mountains bite harder than any wind on Zephras, and we came down from Skywall with only what we could carry. Belanaa can tell you better than I can; it's her charge." },
      },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },

    stormwind = {
      big = true,
      lines = {
        { id = "sw_default", text = "Grey stone, enormous walls, and more people in one market than lived in all of Valanaar. They stared at us at first, and then a crier started calling us friends of the Kirin Tor, and they stared a little more politely." },
      },
      choices = {
        { text = "Give them time. Most folk are kind underneath.", next = "BACK", reply = "They are, mostly, and some of them have been very kind already, though one fishwife asked whether we could float her baskets up the stairs for her.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Let them stare. Respect is earned, not handed out.", next = "BACK", reply = "A proud answer, and perhaps a true one, but I'd rather be smiled at in the market than respected from across the street.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    xmiss = {
      big = true,
      lines = {
        { id = "xm_default", text = "Every hour, and yet I'd not go back even if the ship were free and the winds were kind. Everything there is drifting away from everything else, and here, at least, the ground stays where you left it." },
      },
      choices = {
        { text = "Zephras can still be saved. I believe that.", next = "BACK", reply = "I want to believe it as much as you do, and I'll keep the portal swept for the day someone brings us good news from home.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Let it go. Our future is down here now.", next = "BACK", reply = "Perhaps it is, and my head agrees with you, but my heart still looks up every time the wind turns, as if Valanaar might drift past.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xhuman = {
      lines = {
        { id = "xhu_default", text = "Then tell me, are the bakers by the canal as good as they smell? I've passed them twice, and both times I was too shy to buy anything." },
      },
      choices = {
        { text = "Better. Buy the honey bread next time.", next = "BACK", fx = { affinity = 2 } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    two_orders = { { id = "tp_orders", text = "Our cousins chose the Horde and the old spirits; we chose the Alliance and the arcane. I'd rather not say more than that in a city that's been kind to us." } },
    dalaran = { { id = "tp_dalaran", text = "Dalaran is a city of wonders, and I've counted every flagstone in this hall twice. The magi here are kind to us, and I'm grateful, though I do miss the winds of home." } },
    kirin_tor = { { id = "tp_kirin_tor", text = "The Kirin Tor welcomed my people when we needed allies, and I'll not forget it. They're careful, and they keep their secrets close, but they keep their word too." } },
    holy_light = { { id = "tp_holy_light", text = "The humans in Stormwind pray to the Light, and their great cathedral is full of it, warm and golden. I don't understand it, but I stood in the doorway for an hour and didn't want to leave." } },
    bolvar = { { id = "tp_bolvar", text = "The Highlord of Stormwind received our envoys himself, and he was courteous and very tired. He holds a kingdom for a boy king, and it shows in his face." } },
    _none = { { id = "tp_none", text = "I'm afraid I've only been on Azeroth a little while, and my studies so far have taught me how much I don't know. Ask one of the Kirin Tor." } },
  },
}

P:NPC {
  key = "dal_belanaa", id = TODO_NPC("Belanaa Windveil"), name = "Belanaa Windveil", title = "High Order Cloth Quartermaster",
  bible = "bibles/dalaran.md", role = "questgiver", tier = "service",
  communities = { "dalaran", "high_order" }, temper = { "steady" }, values = { "dutiful", "kind" },
  notices = { "skyborne" },

  impression = {
    first = "Her fingers test the weave while she is still thanking you.",
    third = "{name} met Belanaa Windveil, who collects cloth for the High Order in Dalaran's Sky Enclave.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Winds be with you, friend. I've kept a corner of the table clear, in case you'd brought more cloth." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. The High Order will take your cloth, but I'll not pretend to be glad of the giver." },
    { id = "g_default", text = "Have you any cloth to spare for the High Order?" },
    { id = "g_skyborne", when = { race = "Skyborne" }, text = "Winds be with you. Come to help clothe our people?" },
    { id = "g_back", when = { metBefore = true }, text = "You've come back, and I remember your last bundle, so I hope this one's been kept out of the rain." },
    { id = "g_tailor", when = { profession = "Tailoring" }, text = "You've a tailor's hands, I can see the needle calluses from here. Come in, but please don't judge my seams, for I sew them in a hurry these days." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I'm Belanaa Windveil, and I act for the High Order here on Azeroth, in matters of cloth at least. If you've any to give, we'd be most grateful, and I promise every thread of it will be looked over properly." },
        { id = "h_skyborne", when = { race = "Skyborne" },
          text = "Winds be with you. Every bolt you bring me becomes a cloak for someone still learning what snow is, so bring what you can." },
        { id = "h_mage", when = { class = "MAGE" },
          text = "You're a mage, so perhaps you can tell me why the Kirin Tor dye every curtain in this city the same violet. I've asked three of them, and each gave me a lecture instead of an answer." },
      },
      again = {
        { id = "h_again", text = "Anything else I can tell you? Winds be with you, whatever you need." },
        { id = "h_again2", text = "Go ahead, though I'll keep sorting while you talk, if you don't mind." },
        { id = "h_again3", text = "This wool won't grade itself, more's the pity. Ask." },
      },
      choices = {
        { text = "Why does the High Order need cloth?", next = "why" },
        { text = "Your people seem to set great store by clothcraft.", next = "craft" },
        { text = "What happens to the cloth once I give it?", next = "sorting" },
        { text = "What do you make of Dalaran?", next = "violet" },
        { text = "How are our people faring down here?", next = "kin", when = { race = "Skyborne" } },
        { text = "I'm a tailor. Could I learn a Skyborne stitch?", next = "stitch", when = { profession = "Tailoring" } },
        { text = "I have cloth for you.", next = "BUSINESS" },
        { text = "Winds be with you.", next = "END" },
      },
    },
    why = {
      lines = {
        { id = "wy_default", text = "Feel that wind? Azeroth's mountains are colder than any on Zephras, and we came down from Skywall with only what we could carry. Every bolt goes to someone who needs it before the next snow." },
      },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    craft = {
      lines = {
        { id = "cr_default", text = "Great store, though I'm careful not to make too much of it to outsiders. Our weavers kept the old patterns alive through every drift of the isles, and I'd like them to have something worth weaving down here." },
      },
      choices = {
        { text = "I hope they do.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    sorting = {
      lines = {
        { id = "so_default", text = "Every bundle is opened, shaken out and graded by hand, because a cloak is only as warm as its worst thread. Linen goes to wraps for the children, wool to cloaks, and silk I set aside for our weavers, who can do things with it I won't describe to you." },
      },
      choices = {
        { text = "Graded? You sound particular.", next = "sorting_fussy" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    sorting_fussy = {
      lines = {
        { id = "sf_default", text = "Particular is a kind word for it, and my own cousin uses a less kind one. I've unpicked whole hems that came to me stitched by someone in a hurry, because a seam that gives way in the first snow is worse than no seam at all." },
      },
      choices = {
        { text = "Don't people mind you unpicking their work?", next = "sorting_ask" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    sorting_ask = {
      lines = {
        { id = "sk_default", text = "They never see it, so they never mind. May I ask where your cloth tends to come from, though? Some of it reaches me with stains I'd rather not explain to a weaver." },
      },
      choices = {
        { text = "From those I've fought. They had no further use for it.", next = "sk_fought", fx = { trait = { practical = 1 } } },
        { text = "I paid good coin for it at market.", next = "sk_bought", fx = { affinity = 1, trait = { honest = 1 } } },
        { text = "Better you don't ask, I think.", next = "sk_secret", fx = { trait = { discreet = 1 } } },
      },
    },
    sk_fought = {
      lines = {
        { id = "skf_default", text = "Then I'll scrub it twice and say nothing to the weavers, and the cloak won't know the difference. Still, I'd thank you to bring me less of the bloodied kind when you can manage it." },
      },
      choices = { { text = "I'll do what I can.", next = "BACK" } },
    },
    sk_bought = {
      lines = {
        { id = "skb_default", text = "You've paid for it twice, once at market and once by giving it away, and I'm grateful for both. I'll mark your name in the ledger beside the clean bundles, which is a very short list." },
      },
      choices = { { text = "I have another question for you, Belanaa.", next = "BACK" } },
    },
    sk_secret = {
      lines = {
        { id = "sks_default", text = "Then I won't, and the snow won't ask either. I've learned a kind of tact on Azeroth, and I'm told it's mostly a matter of not looking too closely at a gift." },
      },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    violet = {
      lines = {
        { id = "vi_default", text = "It's a kind city to us, and I'd never say otherwise to the Kirin Tor's faces. But they dye every curtain, banner and robe the same violet, and after a month of it I've started to dream in purple." },
      },
      choices = {
        { text = "What's wrong with violet?", next = "violet_why" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    violet_why = {
      big = true,
      lines = {
        { id = "vw_default", text = "Nothing at all, in its place. At home a weaver chose a colour for the sky it would be worn under, pale for the high winds and dark for the storms, and here it seems colour is chosen so everyone knows who owns the building." },
      },
      choices = {
        { text = "A city should show who keeps it. That's only right.", next = "BACK", reply = "Spoken like one of the Kirin Tor's own clerks, and they mean no harm by it, but I'll keep a little sky colour in my stitching all the same.", fx = { align = { order = 1 } } },
        { text = "Colour should belong to the wearer, not the council.", next = "BACK", reply = "How refreshing that someone down here thinks so, because the High Order keeps sending back my samples with polite little notes about the right shade of violet.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    kin = {
      lines = {
        { id = "ki_default", text = "Better than when we first came down, and worse than I'd like. The young ones love the snow until their fingers go numb, and the elders ask me every day whether the isles have settled, which is not a question cloth can answer." },
      },
      choices = {
        { text = "Then we'll keep them warm in the meantime.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    stitch = {
      lines = {
        { id = "st_default", text = "Sadly, no, though it's kind of you to ask so nicely. The old patterns belong to the weavers who keep them, and I'd sooner give away my own cloak than one of their stitches." },
      },
      choices = {
        { text = "I understand. A craft is its keepers' to share.", next = "BACK", fx = { affinity = 1 } },
        { text = "Not even one small stitch?", next = "stitch_push" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    stitch_push = {
      lines = {
        { id = "sp_default", text = "Well, there's one every Skyborne child learns, a double turn at the hem so the wind can't get under it, and you'd have worked it out yourself within a week. That's all you'll have from me, and you didn't hear it here." },
      },
      choices = { { text = "My lips are sealed, Belanaa.", next = "BACK" } },
    },
  },

  topics = {
    two_orders = { { id = "tp_orders", text = "I keep the High Order's accounts, not its quarrels. Ask someone with a louder voice than mine." } },
    kirin_tor = {
      { id = "tp_kirin_tor", text = "The Kirin Tor are generous with their halls and careful with their questions, and I respect that. I gather cloth for the High Order, and they let me work in peace." },
    },
    dalaran = {
      { id = "tp_dalaran", text = "Dalaran's tailors are fine, but they've never seen silk from home. I don't speak of our crafts to outsiders, but I'll admit their stitching is very good." },
    },
    scourge = {
      { id = "tp_scourge", text = "The magi say the dead walk to the north and east of here, and I've seen the soldiers come back from it. I gather cloth for bandages too, now, and I thank everyone who brings it." },
    },
    _none = {
      { id = "tp_none", text = "Forgive me, I only know cloth and the people who need it, and I won't guess at the rest in a city where everyone else knows everything." },
    },
  },
}

P:NPC {
  key = "dal_alfina", id = TODO_NPC("Alfina Nightgaze"), name = "Alfina Nightgaze", title = "Druid Trainer",
  bible = "bibles/dalaran.md", role = "trainer", tier = "quest",
  communities = { "dalaran", "kirin_tor" }, temper = { "steady", "sharp" }, values = { "learned", "wary" },
  prejudice = { class = "WARLOCK", amount = 10, why = "Night-elf druid; her people lost a homeland to the Legion Azshara called, and fel is the worst of what she fears in this city." },
  notices = { "class", "arcane" },

  impression = {
    first = "She watches the Kirin Tor's magic like a farmer watching a flood.",
    third = "{name} met Alfina Nightgaze, a night elf druid who teaches in Dalaran's Sky Enclave.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You have stood by my seedlings many times, and not one of them has withered. Come in, friend, and sit among them." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Say what you need, and go. My seedlings and I would rather have the air to ourselves." },
    { id = "g_prejlock1", when = { prejudiced = true }, text = "My people drowned a homeland the last time someone reached for the Legion. Keep that filth away from my seedlings and away from me." },
    { id = "g_prejlock2", when = { prejudiced = true }, text = "I did not come to Dalaran to share the air with a demon-caller. Say what you need, and go." },
    { id = "g_prejlock_over", when = { prejudiced = "overcome" }, text = "You have stood by my seedlings a dozen times, and not one of them has withered. I still don't like what you are, but I'll admit I was wrong about that much." },
    { id = "g_default", text = "Wondrous, isn't it? It sets my teeth on edge." },
    { id = "g_druid", when = { class = "DRUID" }, text = "A druid among the towers! Come, stand with me a moment." },
    { id = "g_nightelf", when = { race = "NightElf" }, text = "Ishnu-alah. You're a long way from the great tree." },
  },

  notice = {
    { id = "n_mage", cat = "arcane", when = { class = "MAGE" },
      text = "Keep your hands where I can see them near my seedlings, magus. This city has made me nervous of spellwork." },
    { id = "n_druid", cat = "class", when = { class = "DRUID", race = "Skyborne" },
      text = "One of my Skyborne pupils, or soon to be. You pray to the winds before the moon, I know, and I've stopped trying to change that." },
  },

  start = "hello",
  nodes = {
    q7_apprentice = {
      lines = { { id = "q7_apprentice_l", text = "A few, out of curiosity, and one boy out of something closer to hunger. He came to me with a page of equations and asked which spell would turn him into a bear, and he was very disappointed when I laughed." } },
      choices = {
        { text = "What did you tell him?", next = "q7_apprentice2" },
        { text = "Poor boy. Something else.", next = "BACK" },
      },
    },
    q7_apprentice2 = {
      lines = { { id = "q7_apprentice2_l", text = "I told him that the shape is not cast, it is asked for, and the land decides whether to answer. He still comes by on his free days to water the seedlings, and I think he is waiting for the land to notice him, which may be the best lesson this city has to offer." } },
      choices = {
        { text = "Maybe it will, one day.", next = "BACK", reply = "Perhaps. The land is patient, and so, I am learning, is he." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_letters = {
      lines = { { id = "q7_letters_l", text = "Every week, to the Circle, about what grows here and what refuses to. The letters go by gryphon to Ironforge and by ship from Menethil to Auberdine, and the answers take so long that I've usually answered my own questions by the time they come." } },
      choices = {
        { text = "What do you ask them about?", next = "q7_letters2" },
        { text = "A long road for a letter. Something else.", next = "BACK" },
      },
    },
    q7_letters2 = {
      lines = { { id = "q7_letters2_l", text = "Lately, about the Dream, and why the green dragons' guardians have grown restless near the great trees. The Circle answers that they are watching it, which is what the Circle says when it does not know either." } },
      choices = {
        { text = "That doesn't sound reassuring.", next = "BACK", reply = "It isn't. But a druid who waits for reassurance waits forever, so I keep writing." },
        { text = "I've felt it too, in the Dream's edges.", next = "BACK", when = { class = "DRUID" }, reply = "Then I'm not imagining it. Write to Moonglade yourself; two voices are harder to ignore." },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    w8_grow = {
      lines = { { id = "w8_grow_a", text = "Peacebloom from Teldrassil, mageroyal from Elwynn, and a little silverleaf my Skyborne students brought down from Zephras, which has never once grown in the same direction twice. The Kirin Tor's ley lines pull everything slightly sideways, and the plants are learning to live with it." } },
      choices = {
        { text = "Does it harm them?", next = "w8_grow2" },
        { text = "Do you keep a close eye on them?", next = "w8_grow2" },
        { text = "I'm an herbalist. Can I see the silverleaf?", next = "w8_grow2_g", when = { profession = "Herbalism" } },
        { text = "Let me ask you about something else, Alfina.", next = "BACK" },
      },
    },
    w8_grow2 = {
      lines = {
        { id = "w8_grow2_a", text = "Not yet, but I watch them the way a Sentinel watches a tree line. If the city ever draws too hard on the land, my seedlings will tell me first, and I'll tell the Kirin Tor whether they want to hear it or not." },
      },
      choices = {
        { text = "Keep watching them.", next = "BACK" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w8_grow2_g = {
      lines = {
        { id = "w8_grow2_herb", when = { profession = "Herbalism" }, text = "Look, but don't pick, because I've only three and they sulk when they're handled. See how the leaves curl toward the Citadel? Every plant in this city leans the same way, and I don't like what it tells me." },
      },
      choices = {
        { text = "Keep watching them.", next = "BACK" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    d_roots = {
      big = true,
      lines = { { id = "dr_alr_default", text = "By keeping something growing within reach, which is why my seedlings are everywhere and the Kirin Tor's apprentices keep tripping over them. A druid who goes a week without soil under their hands starts thinking like a mage, all patterns and no seasons, and I've caught myself at it more than once." } },
      choices = {
        { text = "Then I'll keep soil under my hands, whatever the city says.", next = "BACK", reply = "Then take a cutting with you when you go. A druid with a pot of earth in their pack is never quite lost.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "The arcane has seasons of its own. I've felt them.", next = "BACK", reply = "Perhaps it does, and perhaps that's exactly what my people told themselves before the Well tore the world in two. Feel them carefully.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else, Alfina.", next = "BACK" },
      },
    },
    d_moon = {
      big = true,
      lines = { { id = "dr_alm_default", text = "It should, because Moonglade is home to every druid and Dalaran is home to nobody but mages, and only half of them. I go back when I can and sit by the lake and let Loganaar tell me I've city dust in my hair, and he's always right." } },
      choices = {
        { text = "Then teach from Moonglade, Alfina, not from here.", next = "BACK", reply = "And leave the Skyborne's druids to learn from books in a tower? The glade must come to them, then, and my feet are the ones carrying it.", fx = { align = { order = 1 } } },
        { text = "Someone must bring the glade to the cities. I'm glad it's you.", next = "BACK", reply = "You're kind to say so, though the glade grumbles about the journey. So do my knees, on all those stairs.", fx = { affinity = 1, align = { order = -1 }, opinion = { druids = "united" } } },
        { text = "Let's speak of something else, Alfina.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "dr_al_young", when = { class = "DRUID", maxLevel = 14 },
          text = "You'll be off to Moonglade soon, if you haven't gone already, and you'll find it very quiet after this city. Let the quiet frighten you a little; it's good for you after all this humming." },
        { id = "dr_al_far", when = { class = "DRUID", minLevel = 40 },
          text = "One of mine, grown tall on the long roads! You smell of Felwood ash and lake water, and I'll take that over the smell of this city any day." },
        { id = "h_prejlock", when = { class = "WARLOCK", prejudiced = true }, text = "Queen Azshara opened the door your masters walked through, and my people paid for it with the sea. Every growing thing in this room is leaning away from you, warlock, and so am I." },
        { id = "h_prejlock_over", when = { class = "WARLOCK", prejudiced = "overcome" }, text = "Ishnu-alah. The seedlings still lean away from you, but I've stopped doing the same. Sit, if you must." },
        { id = "h_default", key = true,
          text = "This city is a wonder, and I'll admit it unsettles me. My people once gathered too much magic in one place, and the sea still sits where our capital used to be, yet here I am, teaching the Skyborne's druids among the towers." },
        { id = "h_druid", when = { class = "DRUID" },
          text = "A druid, here among the towers! Sit with me a moment, and let's both remember what living ground feels like." },
        { id = "h_nightelf", when = { race = "NightElf" },
          text = "Ishnu-alah. Yes, I'm a long way from Darnassus, and no, I can't quite explain how I came to be teaching in a city of mages." },
        { id = "h_skyborne", when = { race = "Skyborne" },
          text = "Welcome. Your druids are few, and I teach any who'll come, so if you've the calling, you know where to find me." },
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" },
          text = "You tend the wound, priest, and I tend the soil under it; between us, perhaps this valley mends someday." },
        { id = "h_horde", when = { faction = "Horde" },
          text = "Horde, in the Sky Enclave. I've no quarrel with you here, so long as you leave the plants where they grow." },
      },
      again = { { id = "h_again", text = "I've seedlings to see to, but they're patient." } },
      choices = {
        { text = "Are you teaching in Dalaran too, druid?", next = "why" },
        { text = "All this magic can't be good for the land.", next = "land" },
        { text = "I didn't know the Skyborne had druids.", next = "skydruids" },
        { text = "Train me.", next = "BUSINESS", when = { class = "DRUID" } },
        { text = "Does Darnassus know you're here?", next = "xnightelf", when = { race = "NightElf" } },
        { text = "Do my spells trouble you?", next = "xmage", when = { class = "MAGE" } },
        { text = "The Circle taught me, Alfina, though I listen for the wind, not Elune.", next = "xorig_circle", when = { origin = "skyborne_circle_student" } },
        { text = "How does a druid stay rooted in a city of mages?", next = "d_roots", when = { class = "DRUID" } },
        { text = "Moonglade felt like home. Dalaran doesn't.", next = "d_moon", when = { class = "DRUID", minLevel = 10 } },
        { text = "What are you growing in the Enclave?", next = "w8_grow" },
        { text = "Do the Kirin Tor's apprentices ever ask about druidry?", next = "q7_apprentice" },
        { text = "You write to Moonglade often, by the look of that desk.", next = "q7_letters" },
        { text = "Elune keep you.", next = "END" },
      },
    },

    xorig_circle = {
      lines = {
        { id = "xci_default", text = "So did half my students, and I've stopped minding, because a forest doesn't care which name you thank it by as long as you tend it. Did your teachers ever lose patience with you over it?" },
      },
      choices = {
        { text = "We agreed not to argue about it.", next = "BACK", fx = { affinity = 1 } },
        { text = "Only once, and the wind won the argument.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    why = {
      lines = {
        { id = "wy_default", text = "These towers forget there is soil underneath them, and I mean to remind them daily. The Skyborne asked for a teacher, and few druids would agree to live inside a mage's city." },
      },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },

    land = {
      lines = {
        { id = "la_default", text = "It drinks it in, the way a field drinks floodwater, until there's too much and things grow that shouldn't. I've seen the blossoms in the Kirin Tor's central garden lately, and I don't like their colour." },
      },
      choices = {
        { text = "What colour?", next = "garden" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    garden = {
      big = true,
      lines = {
        { id = "ga_default", key = true, text = "Green, but the wrong green, the sickly kind any Sentinel who's walked Felwood would know on sight. The Kirin Tor say their garden is under control, and the Kirin Tor say a great many things." },
        { id = "ga_sample", when = { questDone = TODO_QUEST("A Green Sample") },
          text = "You've seen it yourself, then, if you cut a blossom from it. Felwood's green, in a mage's garden, and they call it botany." },
      },
      choices = {
        { text = "Cleanse it. Even tainted ground can heal.", next = "BACK", reply = "Perhaps you are right, and the Cenarion Circle has seen Felwood's edges heal before, but it takes patience, and the Kirin Tor have very little of that.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Burn it out before it spreads.", next = "BACK", reply = "Fire and arrows, the Sentinel way, and I'm half inclined to agree, though fire in a city of mages is its own kind of trouble.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    skydruids = {
      lines = {
        { id = "sd_default", text = "A handful, and more each season. They honour the winds first and Elune hardly at all, and I've decided that's between them and the Dream, not between them and me." },
      },
      choices = {
        { text = "That's generous of you.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    xnightelf = {
      lines = {
        { id = "xn_default", text = "Darnassus knows, and Darnassus sighed, which is how our elders say yes. I said the Cenarion Circle ought to know what the Skyborne druids are learning, and somehow that made me the one sent to find out." },
      },
      choices = {
        { text = "That's usually how it goes.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK", fx = { learn = { "cenarion_circle" } } },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xm_default", text = "Your spells don't, but your certainty might. Every mage I've met here believes the power will always do what it's told, and my people believed that too, once." },
      },
      choices = {
        { text = "You're right. I'll respect the limits.", next = "BACK", reply = "Wiser than most who come through here, mage. I'll trust you a little further than the rest of your order, though not by much.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Fear of power never built anything worth having.", next = "BACK", reply = "My people said much the same ten thousand years ago. Go and look at the sea where their city used to be, and then tell me again.", fx = { affinity = -1, align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },

  topics = {
    cenarion_circle = { { id = "tp_circle", text = "The Circle keeps the balance where it can, and it would like to know what grows in a city like this one." } },
    elune = { { id = "tp_elune", text = "Elune watches over us all, even in a city of mages, and I pray to her every night. The Skyborne honour her less than the winds, and I've learned to leave that between them and the Dream." } },
    emerald_dream = { { id = "tp_emerald_dream", text = "The Dream is the world as it should be, and the Cenarion Circle guards its paths. Something troubles it lately, and the magic of this city doesn't help." } },
    nordrassil = { { id = "tp_nordrassil", text = "Nordrassil is the World Tree, and it binds the Dream to the waking world. We fought the Legion beneath it, and I'll not forget the sight of it burning." } },
    tyrande = { { id = "tp_tyrande", text = "Tyrande Whisperwind leads my people, priestess and general both, and she does not trust the Kirin Tor any more than I do. I came here anyway, because the Skyborne asked and the Circle should know what they learn." } },
    green_dragons = { { id = "tp_green_dragons", text = "The green dragons guard the Dream, and lately their guardians have gone strange near the great trees. I'd like to know why, and I've written to Moonglade twice asking." } },
    _none = { { id = "tp_none", text = "I couldn't tell you. Ask the trees, if you can find one here." } },
  },
}

---------------------------------------------------------------------------
-- Toby (upstairs in the Silver Enclave) and Tycho (the Sky Enclave): house cats. Their lines are
-- what they do, written as narration in asterisks.
---------------------------------------------------------------------------
P:NPC {
  key = "dal_cat_toby", id = TODO_NPC("Toby"), name = "Toby", gender = "male",
  role = "citizen", tier = "service", temper = { "precise" }, values = { "order" },
  impression = {
    first = "A grey cat upstairs in the Silver Enclave who sits on the papers as if he had been asked to guard them.",
    third = "{name} met Toby, the cat upstairs in the Silver Enclave.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "*Toby lifts his head from the papers, regards you for a long moment, and shifts over just enough to make room for your hand.*" },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "*Toby flattens himself over the papers, tail lashing, as if you had come to steal them.*" },
    { id = "g_default", text = "*A neat grey cat sits upstairs in the Silver Enclave, squarely on top of somebody's stack of papers.*" },
  },
  start = "hello",
  nodes = {
    q7_ink = {
      lines = { { id = "q7_ink_a", text = "*An open inkwell sits at the corner of the stack, and the very tip of Toby's grey tail is black, as though it has been dipped in it more than once.*" } },
      choices = {
        { text = "Look at the margins of the papers.", next = "q7_ink2" },
        { text = "Move the inkwell out of reach.", next = "BACK" },
      },
    },
    q7_ink2 = {
      lines = { { id = "q7_ink2_a", text = "*Across the margin of the topmost sheet runs a neat line of small inky pawprints, and in one corner somebody has written, in a resigned hand, a note to recopy the page. Toby washes his paw and looks innocent.*" } },
      choices = {
        { text = "Your signature, I take it.", next = "BACK" },
      },
    },
    q7_hour = {
      lines = { { id = "q7_hour_a", text = "*Somewhere beyond the windows a bell begins to ring the hour. On the first stroke Toby opens his eyes; on the third he stands, stretches until his back trembles, and turns once in place on the papers.*" } },
      choices = {
        { text = "See what he does after.", next = "q7_hour2" },
        { text = "Let him finish his turn.", next = "BACK" },
      },
    },
    q7_hour2 = {
      lines = { { id = "q7_hour2_a", text = "*On the last stroke he settles down again, facing the other way, and tucks his paws beneath him exactly as before. It looks remarkably like a guard taking up his post at the change of the watch.*" } },
      choices = {
        { text = "The watch is changed. Carry on, Toby.", next = "BACK" },
      },
    },
    w8_app = {
      lines = { { id = "w8_app_a", text = "*The robed apprentice climbs the stairs again with a fresh cup of tea, sets it carefully beside the stack, and waits. Toby looks at the tea, looks at the apprentice, and does not move a whisker.*" } },
      choices = {
        { text = "Wait to see who gives in first.", next = "w8_app2" },
        { text = "Leave them to their standoff.", next = "BACK" },
      },
    },
    w8_app2 = {
      lines = { { id = "w8_app2_a", text = "*After a long silence the apprentice slides a single sheet from the very bottom of the stack, bows slightly to the cat, and retreats. Toby closes his eyes, the victor of a battle fought every afternoon.*" } },
      choices = {
        { text = "Well played, Toby.", next = "BACK" },
      },
    },

    xcheese = {
      lines = { { id = "xcheese_default", text = "*Toby sniffs the cheese with grave suspicion, then eats it in one bite, never once leaving the papers.*" } },
      choices = {
        { text = "Offer him another piece.", next = "xmore" },
        { text = "That's all I have.", next = "BACK", reply = "*He stares at your empty hand as though you have betrayed a sacred trust.*" },
      },
    },
    xmore = {
      lines = { { id = "xmore_default", text = "*He takes the second piece more graciously, and then he licks one paw and sets it, very deliberately, on your sleeve.*" } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    xread = {
      lines = { { id = "xread_default", text = "*You lean in to read. Toby shifts a paw over the only interesting line and gazes at you, unblinking, until you lean away again.*" } },
      choices = {
        { text = "Fine. Some secrets belong to cats.", next = "BACK", reply = "*Toby closes his eyes in what can only be approval.*", fx = { align = { order = 1 } } },
        { text = "Gently slide the paper out from under him.", next = "BACK", reply = "*Toby lets you, then sits on the next sheet instead, entirely unbothered.*", fx = { align = { order = -1 } } },
      },
    },
    xguard = {
      lines = { { id = "xguard_default", text = "*Toby looks toward the stairs, ears turned, then back at you. Whatever he is guarding, he clearly thinks you are not cleared to know.*" } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    xlight = {
      lines = { { id = "xlight_default", text = "*The little light dances across the desk. Toby watches it once around, decides it is beneath his dignity, and pretends to fall asleep.*" } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },

    hello = {
      lines = {
        { id = "h_default", text = "*Toby tucks his paws beneath him on the papers and watches you with the solemn air of a clerk on duty.*" },
      },
      again = { { id = "a_again", text = "*Toby has not moved off the papers, and he plainly never will.*" } },
      choices = {
        { text = "Follow his gaze toward the stairs.", next = "ytob_stairs" },
        { text = "Scratch him under the chin.", next = "ytob_chin" },
        { text = "Offer him a scrap of cheese.", next = "xcheese" },
        { text = "Read the paper he's sitting on.", next = "xread" },
        { text = "Toby, are you guarding something?", next = "xguard" },
        { text = "Cast a small light for him to chase.", next = "xlight", when = { class = "MAGE" } },

        { text = "I think somebody needs those papers, Toby.", next = "BACK", reply = "*Toby lies down on them more firmly, which settles the matter.*" },
        { text = "Pet his smooth grey head.", next = "BACK", reply = "*He pushes up into your hand with a small, rusty purr, still keeping one eye on the door.*" },
        { text = "Watch what he does when the apprentice comes back.", next = "w8_app" },
        { text = "Notice the inkwell beside the papers.", next = "q7_ink" },
        { text = "Wait for the Citadel bell to ring the hour.", next = "q7_hour" },
        { text = "Carry on, then. The papers are in good hands.", next = "END", reply = "*Toby gives you a slow blink, the nearest thing to a salute a cat will give.*" },
      },
    },
    ytob_stairs = {
      lines = {
        { id = "yytob_stairs_d", text = "*At the top of the stairs a robed apprentice pauses, sees Toby, sighs very quietly, and goes back down without the papers. Toby watches him go with an air of quiet triumph.*" },
      },
      choices = {
        { text = "Wait to see if the apprentice comes back.", next = "ytob_back" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    ytob_back = {
      narr = "A door shuts somewhere below, and the apprentice's footsteps fade away down the hall.",
      lines = {
        { id = "yytob_back_d", text = "*He does not. Toby rearranges himself on the stack, kneading the topmost sheet with both front paws until it crinkles, and then settles with his chin resting on the wax seal.*" },
      },
      choices = {
        { text = "Look at the seal under his chin.", next = "ytob_seal" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    ytob_seal = {
      lines = {
        { id = "yytob_seal_v0", when = { class = "MAGE" }, text = "*The seal bears the mark of the Kirin Tor, and a ward has been woven into the wax, so faint that only a mage would feel it. Toby's whiskers twitch whenever your hand comes near it, as though he feels it too.*" },
        { id = "yytob_seal_d", text = "*The seal bears the violet eye of the Kirin Tor, pressed firmly into the wax. Toby lifts his chin, glances at you, and lays it down again a little more firmly than before.*" },
      },
      choices = {
        { text = "Leave the seal alone. He's guarding it properly.", next = "BACK", reply = "*Toby blinks slowly at you, the highest honour a cat can bestow.*", fx = { align = { order = 1 } } },
        { text = "Nudge his chin off the seal for a better look.", next = "BACK", reply = "*Toby flattens his ears, then puts his chin straight back where it was.*", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    ytob_chin = {
      lines = {
        { id = "yytob_chin_d", text = "*Toby tolerates it for exactly three strokes, then leans into your fingers despite himself, and a low purr rumbles out of him like a distant enchantment warming up.*" },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },
  topics = {
    silver_enclave = { { id = "tp_ysilver_enclave", text = "*Toby twitches an ear at the name, as if to say this is his floor and you are visiting it.*" } },
    kirin_tor = { { id = "tp_ykirin_tor", text = "*At the mention of the Kirin Tor, Toby settles more firmly on the papers, as if on their business.*" } },
  },
}

P:NPC {
  key = "dal_cat_tycho", id = TODO_NPC("Tycho"), name = "Tycho", gender = "male",
  role = "citizen", tier = "service", temper = { "curious" }, values = { "curious" },
  impression = {
    first = "A star-gazing cat in the Sky Enclave who spends his nights watching the sky through the open windows.",
    third = "{name} met Tycho, the cat of the Sky Enclave.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "*Tycho turns from the window long enough to blink at you slowly, then goes back to the stars with a contented flick of his tail.*" },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "*Tycho's ears go flat, and he turns his back on you to watch the stars with great and pointed dignity.*" },
    { id = "g_default", text = "*A slim black cat sits on a windowsill in the Sky Enclave, staring upward with great seriousness.*" },
    { id = "g_night", when = { timeOfDay = "night" }, text = "*Tycho sits in the window with the stars reflected in both his eyes, and his tail twitches at every shooting star.*" },
  },
  start = "hello",
  nodes = {
    q7_scope = {
      lines = { { id = "q7_scope_a", text = "*A brass telescope stands on its tripod beside the window, angled up at the sky. Tycho hops onto the desk beside it and presses his face to the eyepiece, whiskers flattened against the brass.*" } },
      choices = {
        { text = "Look at the notes on the desk beneath him.", next = "q7_scope2" },
        { text = "Let him make his observations.", next = "BACK" },
      },
    },
    q7_scope2 = {
      lines = { { id = "q7_scope2_a", text = "*The page is covered in neat columns of figures, and beside one of them someone has written, in very small letters, that Tycho disagrees. Below it, in another hand, is the word noted.*" } },
      choices = {
        { text = "Even the astronomers take his opinion seriously.", next = "BACK" },
      },
    },
    q7_cloud = {
      lines = { { id = "q7_cloud_a", text = "*A bank of cloud slides over the mountains and swallows the stars one by one. Tycho stands up on the sill, paces from one end to the other, and makes a low, grumbling sound at the sky.*" } },
      choices = {
        { text = "Wait to see what he does.", next = "q7_cloud2" },
        { text = "Tell him the clouds will pass.", next = "BACK" },
      },
    },
    q7_cloud2 = {
      lines = { { id = "q7_cloud2_a", text = "*Having made his complaint, he climbs down into the astronomer's empty chair and curls up to sleep. When a gap opens in the cloud, one ear turns toward the window, and a moment later he is back on the sill.*" } },
      choices = {
        { text = "Nothing gets past you, does it, Tycho?", next = "BACK" },
      },
    },
    w8_shoot = {
      lines = { { id = "w8_shoot_a", text = "*A streak of light runs across the dark above the Enclave. Tycho's tail snaps straight up, his whiskers spread, and he makes a tiny chattering sound at the sky, the way cats do at birds they cannot reach.*" } },
      choices = {
        { text = "Chatter back at him.", next = "w8_shoot2" },
        { text = "Let him keep watching.", next = "BACK" },
      },
    },
    w8_shoot2 = {
      lines = { { id = "w8_shoot2_a", text = "*Tycho turns his head and stares at you with clear disapproval, as if you have spoiled a delicate measurement. Then he settles again, eyes on the sky, and leaves a little room on the sill for you.*" } },
      choices = {
        { text = "Take the spot he left you.", next = "BACK" },
      },
    },

    xstar = {
      lines = { { id = "xstar_default", text = "*Tycho follows your finger, then looks back at you as if to say he found that star hours ago and has already named it.*" } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    xsit = {
      lines = { { id = "xsit_default", text = "*He allows you the corner of the sill. After a while his tail settles across your wrist, and the two of you watch the clouds drift together.*" } },
      choices = {
        { text = "Stay quiet and keep watching.", next = "xwatch" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xwatch = {
      lines = { { id = "xwatch_default", text = "*A falling star streaks across the dark. Tycho's ears snap forward, and he makes a small chirping sound, the most excited you have ever heard a cat sound.*" } },
      choices = {
        { text = "Make a wish on it.", next = "BACK", reply = "*Tycho blinks slowly at you, as if he made his wish first.*", fx = { align = { light = 1 } } },
        { text = "Just a rock burning up, Tycho.", next = "BACK", reply = "*Tycho turns his back on you with withering contempt.*", fx = { align = { light = -1 } } },
      },
    },
    xfood = {
      lines = { { id = "xfood_default", text = "*At the word food, Tycho turns from the sky for the first time and looks at you with total attention. Then he looks pointedly at an empty dish on the floor.*" } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    xarcane = {
      lines = { { id = "xarcane_default", text = "*The glowing mote drifts up toward the window. Tycho bats at it once, misses, and then sits very still, pretending he meant to miss.*" } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },

    hello = {
      lines = {
        { id = "h_default", text = "*Tycho glances at you, then back up at the sky, as if you had interrupted an important observation.*" },
      },
      again = { { id = "a_again", text = "*Tycho has gone back to watching the sky.*" } },
      choices = {
        { text = "Ask whose cat he is.", next = "ytyc_whose" },
        { text = "Lean out and look up with him.", next = "ytyc_look" },
        { text = "Point out a bright star to him.", next = "xstar" },
        { text = "Sit beside him at the window.", next = "xsit" },
        { text = "Does an astronomer feed you, Tycho?", next = "xfood" },
        { text = "Show him a spark of arcane light.", next = "xarcane", when = { class = "MAGE" } },

        { text = "What are you looking at up there?", next = "BACK", reply = "*You follow his gaze upward and see only clouds, though Tycho's ears are pricked as if something up there were moving.*" },
        { text = "Stroke his back while he watches.", next = "BACK", reply = "*He arches into your hand without once taking his eyes off the sky.*" },
        { text = "Follow his tail when a shooting star crosses the sky.", next = "w8_shoot" },
        { text = "Look at the brass telescope behind him.", next = "q7_scope" },
        { text = "Watch him when the clouds cover the stars.", next = "q7_cloud" },
        { text = "Don't fall out of the window, now.", next = "END", reply = "*Tycho shifts his weight back an inch, purely to humour you.*" },
      },
    },
    ytyc_whose = {
      lines = {
        { id = "yytyc_whose_d", text = "*Tycho does not answer, being a cat, but his collar does. A tiny brass tag reads, in very neat script, Property of the Observatory, and beneath it, in a different and much smaller hand, Please Do Not Feed.*" },
      },
      choices = {
        { text = "Read the smaller words more closely.", next = "ytyc_small" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ytyc_small = {
      narr = "Tycho turns his head and gazes at you as though daring you to obey the tag.",
      lines = {
        { id = "yytyc_small_d", text = "*Someone has scratched a second line beneath, almost too small to see: He has already eaten. Do not believe him. Tycho looks up at you with enormous, mournful eyes, as though he has not eaten in a week.*" },
      },
      choices = {
        { text = "He looks so hungry.", next = "ytyc_hungry" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    ytyc_hungry = {
      lines = {
        { id = "yytyc_hungry_v0", when = { race = "NightElf" }, text = "*Tycho looks at you with the solemn patience of something that has watched the stars for a very long time. You know that look. You have seen it on elves who remember the world before it broke.*" },
        { id = "yytyc_hungry_d", text = "*Tycho stares at you, unblinking, as if he has all the time in the world and nowhere else to be. He seems to be weighing up whether you are a soft touch or a disciplinarian.*" },
      },
      choices = {
        { text = "Obey the tag. No food, Tycho.", next = "BACK", reply = "*Tycho turns back to the stars with a flick of his tail, deeply offended.*", fx = { align = { order = 1 } } },
        { text = "One tiny crumb won't hurt.", next = "BACK", reply = "*Tycho takes it delicately, then looks at you as though you have joined a conspiracy.*", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ytyc_look = {
      lines = {
        { id = "yytyc_look_d", text = "*You lean out beside him. Far below, the violet spires of the city gleam in the starlight, and above, the stars wheel slowly over the mountains of Alterac. Tycho's whiskers brush your cheek, and he does not move away.*" },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },
  topics = {
    observatory = { { id = "tp_yobservatory", text = "*At the word observatory, Tycho's ears prick up and he glances toward the stairs, then back at the sky.*" } },
    stars = { { id = "tp_ystars", text = "*Tycho's eyes follow the stars as if he were counting them, and perhaps he is.*" } },
  },
}
