-- Western Plaguelands: Caer Darrow's nameless ghosts a roster scan found with no conversation yet: a guardsman,
-- a cannoneer, a horseman and a citizen, all seen only with the Spectral Essence. Voice: bibles/more_folk.md
local P = RPGDialogueAPI:Pack("rpgd.westernplaguelands")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Caer Darrow Guardsman: a ghostly guard still walking his rounds.
P:NPC {
  key = "wpl_cd_guardsman", id = TODO_NPC("Caer Darrow Guardsman"), name = "Caer Darrow Guardsman",
  bible = "bibles/more_folk.md", role = "guard", tier = "service",
  communities = { "caer_darrow" }, temper = { "dutiful", "confused" }, values = { "duty", "loyal" },
  notices = { "class" },
  impression = {
    first = "A ghostly guardsman of Caer Darrow, still walking his rounds as if nothing had happened, though the town around him is full of the dead.",
    third = "{name} spoke with the ghost of one of Caer Darrow's guardsmen.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, you again, traveller, and welcome. Lord Barov's peace holds, so pass freely, and good day to you." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Halt. I remember you, traveller, and I'll be watching you closely while you're in Caer Darrow." },
    { id = "g_default", text = "Halt, in the name of Lord Barov! State your business in Caer Darrow, traveller." },
    { id = "g_back", when = { metBefore = true }, text = "Traveller? Strange, I can't remember the last time anyone came twice." },
  },
  notice = {
    { id = "n_paladin", cat = "class", when = { class = "PALADIN" },
      text = "A knight of the Silver Hand! Welcome, {g:sir|madam}, Lord Barov will be glad to have one of Uther's own in the keep." },
  },
  start = "hello",
  nodes = {
    x3_post = {
      lines = {
        { id = "x3_post_1", text = "Smugglers off the Darrowmere in the old days, and the odd drunk ferryman, and now and then a bear that swam over from the shore wanting the fishmonger's stall. It's a quiet posting, which is how a man likes it when he's got a wife at home." },
      },
      choices = {
        { text = "And now? What do you watch for now?", next = "x3_post2" },
        { text = "Bears and drunks. A peaceful post. Something else.", next = "BACK" },
      },
    },
    x3_post2 = {
      lines = {
        { id = "x3_post2_1", text = "Now? I watch the keep, though I couldn't tell you what for, only that the lads on the wall have turned their cannon round to face it, and nobody gave that order. I keep meaning to ask the sergeant about it, when I see him." },
      },
      choices = {
        { text = "Someone should ask. Tell me about something else.", next = "BACK" },
        { text = "They turned it for good reason. Leave it facing the keep.", next = "BACK", reply = "Do you think so? Well, I'll not touch it, then. A cannon pointing the wrong way is a sergeant's worry, not mine." },
      },
    },
    x3_mainland = {
      lines = {
        { id = "x3_mainland_1", text = "Have you, now? Then you'll have news, and nobody brings me any these days. My wife's cousin keeps a shop in Andorhal, near the granary, so tell me, how is the old town faring?" },
      },
      choices = {
        { text = "Andorhal has fallen. The dead hold it now.", next = "BACK", reply = "Fallen? No, that can't be right, I'd have heard... I would have heard. I'll not tell my wife yet, friend, if it's all the same to you.", fx = { align = { honor = 1 } } },
        { text = "It's faring well. The granary's full.", next = "BACK", reply = "That's good to hear, that is. I'll tell the wife tonight, when I find my way home.", fx = { align = { honor = -1 } } },
        { text = "I'd rather not say. Why Andorhal?", next = "x3_mainland2" },
      },
    },
    x3_mainland2 = {
      lines = {
        { id = "x3_mainland2_1", text = "I've been fretting anyway, quietly, the way a guardsman does. Lord Barov said it was only a blight on the wheat and nothing to fret over when the carts stopped coming, but the grain for the whole lakeshore came through Andorhal." },
      },
      choices = {
        { text = "Keep fretting. That's sense, not weakness. Something else?", next = "BACK" },
        { text = "I'll leave you to your rounds, guardsman.", next = "END" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "I keep the peace in Caer Darrow, same as every day, though the town's been terribly quiet of late. The Barovs keep to the keep and the folk keep to their houses, and nobody tells a guardsman why." } },
      again = { { id = "h_again", text = "Anything else, traveller? I've my rounds to walk." } },
      choices = {
        { text = "Lord Barov's law keeps Caer Darrow peaceful. I'll respect it.", next = "BACK", reply = "A good guest, then. Keep to it, and the town will keep you safe.", fx = { align = { order = 1 } } }, -- dp_stance
        { text = "Barov's laws only protect Barov. I'll do as I please here.", next = "BACK", reply = "In the stocks, traveller, is where you'll do it, and I'll be glad to put you there.", fx = { align = { order = -1 } } }, -- dp_stance
        { text = "When did you last see Lord Barov?", next = "xbarov" },
        { text = "What do you do when your shift ends?", next = "xshift" },
        { text = "You are dead. Look at your hands.", next = "xhands" },
        { text = "I'm a priest. I could help you rest.", next = "xrest", when = { class = "PRIEST" } },
        { text = "You know you're dead, don't you?", next = "dead" },
        { text = "What happened to the Barovs?", next = "barov" },
        { text = "Who lives in the keep now?", next = "keep" },
        { text = "Do you know a boy named Sammy?", next = "w9_sammy" },
        { text = "What does a guardsman guard against, on an island?", next = "x3_post" },
        { text = "I've just come across from the mainland.", next = "x3_mainland" },
        { text = "Carry on, guardsman.", next = "END" },
      },
    },

    w9_sammy = {
      lines = { { id = "w9_sammy_d", text = "Young Sammy, the one forever racing round the fountain? Course I do, his uncle stands the wall with me, by the big cannon. The lad brings him bread every noon, though I've not seen him do it for a while now, come to think of it." } },
      choices = {
        { text = "Where is his uncle now?", next = "w9_sammy2" },
        { text = "The boy is still racing.", next = "BACK", reply = "Is he? Good. His uncle's on the wall, I expect, though I can't picture his face right now, which is strange." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    w9_sammy2 = {
      lines = { { id = "w9_sammy2_d", text = "On the wall, same as always, I expect, though I'll confess I can't picture his face right now, which is strange, we've stood a hundred watches together. It'll come back to me, traveller. Everything comes back to me eventually, except the ferry." } },
      choices = {
        { text = "I'll tell Sammy his uncle is near.", next = "BACK", reply = "Do that, and tell him to keep off the fountain wall, it's slippery." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    dead = {
      lines = { { id = "d_default", text = "Dead? Don't be foolish, I'm standing right here, aren't I? Although now you mention it, I can't recall when I last ate, or slept, or saw the sun come up properly." } },
      choices = {
        { text = "Let him keep his rounds. He's at peace.", next = "BACK", reply = "Peace? Yes, I suppose it is peaceful, in a way.", fx = { align = { order = 1 } } },
        { text = "He deserves the truth, however hard it is.", next = "BACK", reply = "The truth? I... no. No, I have my rounds to walk.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    barov = {
      lines = { { id = "b_default", text = "Lord Barov had dealings with some strange men from the north, men in dark robes, and after that, he stopped coming down to the town. I didn't ask, because a guardsman doesn't ask his lord's business." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    keep = {
      lines = { { id = "k_default", text = "The Barovs, of course, and their guests, though I've not seen a living servant go in or out for some time. There's a cold that comes off those walls at night that I don't like at all." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    xbarov = {
      lines = {
        { id = "xb1", text = "Lord Alexei rides in from the keep every morning, or he did, until the morning he didn't. There were strange folk in robes with him in his last visits, scholars, he said, invited to teach in the keep." },
      },
      choices = {
        { text = "Those scholars were the Cult of the Damned.", next = "xcult" },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    xcult = {
      lines = {
        { id = "xc1", text = "The what? Lord Barov would never... no, he'd not have let such people into Caer Darrow. You've got your facts muddled, friend, and I'll thank you not to slander the family." },
      },
      choices = {
        { text = "The Barovs sold their people to the Scourge.", next = "BACK", reply = "That's a lie, and I'd strike you for it, if my arm would only move.", fx = { align = { honor = -1 } } },
        { text = "Maybe the Barovs were deceived, like the rest.", next = "BACK", reply = "Deceived. Yes. That must be it, mustn't it?", fx = { align = { honor = 1 } } },
      },
    },
    xshift = {
      lines = {
        { id = "xs1", text = "Home to my wife and a bowl of stew, same as always. Only it's been a long shift, now I think of it, and I can't recall the way home." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xhands = {
      narr = "He lifts his hands and stares through them at the cobbles beneath.",
      lines = {
        { id = "xh1", text = "Oh, Light, you're right, I can see the stones through my palms. How long has it been?" },
      },
      choices = {
        { text = "Years. I'm sorry.", next = "BACK", reply = "Years. And still I keep the gate. Leave me to it, then, because I don't know what else to do." },
      },
    },
    xrest = {
      lines = {
        { id = "xr1", text = "Rest? I'll rest when Lord Barov dismisses me, and not before, thank you. Though it's kind of you to offer, and I don't recall the last time someone was kind." },
      },
      choices = {
        { text = "The offer stands.", next = "BACK" },
      },
    },
  },
  topics = {
    barov = { { id = "xtp_ba", text = "The Barov family rule Caer Darrow. Fine people, generous with the harvest." } },
    scholomance = { { id = "xtp_sc", text = "Scholars in the keep? I've not been inside in some time, now that you ask." } },
    background = { { id = "tp_bg", text = "I wear Caer Darrow's colours, and I'm sworn to Lord Barov." } },
    _none = { { id = "tp_none", text = "I couldn't say, traveller. Ask at the keep." } },
  },
}

-- Caer Darrow Cannoneer: a ghostly gunner still at the town's cannons.
P:NPC {
  key = "wpl_cd_cannoneer", id = TODO_NPC("Caer Darrow Cannoneer"), name = "Caer Darrow Cannoneer",
  bible = "bibles/more_folk.md", role = "soldier", tier = "service",
  communities = { "caer_darrow" }, temper = { "gruff", "anxious" }, values = { "duty" },
  notices = { "class" },
  impression = {
    first = "A ghostly cannoneer of Caer Darrow, still standing by his gun and staring out over Darrowmere Lake for an enemy that never came by water.",
    third = "{name} spoke with the ghost of one of Caer Darrow's cannoneers.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, it's you, friend! Stand by me awhile; she's quiet today, and I'd like the company while I watch the water." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back at my battery? Stand well clear of my gun, and I mean well clear, because I don't trust you near the powder." },
    { id = "g_default", text = "Stand clear of the gun, friend! She's loaded and she's touchy, and so am I." },
    { id = "g_back", when = { metBefore = true }, text = "Stand clear, same as before, and keep your torch away from the powder." },
  },
  notice = {
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "You've the eye of a marksman, friend. Could you hit a boat at five hundred yards? I could, once." },
  },
  start = "hello",
  nodes = {

    cn_crew = {
      lines = { { id = "cnc_1", text = "Four guns on this wall, friend, and a crew of three to each, with a powder boy running between. My loader went up to the keep for fresh powder the grey morning, and he must have been kept there, because he's not come back." } },
      choices = {
        { text = "Who kept the guns in good repair?", next = "cn_crew2" },
        { text = "The keep is no place to send a boy now.", next = "BACK", reply = "Nonsense, traveller, the boy loves the guns. Frostwake the smith keeps them in good repair, and he'll look after him." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    cn_crew2 = {
      lines = { { id = "cnc2_1", text = "The dwarf smith, Frostwake, mends the carriages and grumbles about how we treat them. You'll find him at his forge in town, and if you tell him the left wheel's squeaking again, he'll know whose gun it is." } },
      choices = {
        { text = "I'll pass on the message about the wheel.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    cn_water = {
      lines = { { id = "cnw_1", text = "Moving? Where? Ah, that's only the reeds, or the fish, or the mist rolling off Darrowmere. I've learned not to fire at mist, friend, because the sergeant docks your pay for wasted shot." } },
      choices = {
        { text = "What lies on the far shore?", next = "cn_water2" },
        { text = "I'm a hunter. Show me where you'd aim.", next = "cn_aim", when = { class = "HUNTER" } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    cn_water2 = {
      lines = { { id = "cnw2_1", text = "Hills, mostly, and the old farm roads up toward Andorhal, and a cave on the west side the fishermen won't go near. They say you can hear it weeping on still nights, though I always took that for the wind." } },
      choices = {
        { text = "A weeping cave. I'll keep clear of it.", next = "BACK" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    cn_aim = {
      lines = { { id = "cna_1", text = "There, at the point where the water darkens, because a boat coming for us would have to round it. I've got the elevation marked on the carriage in chalk, and I've checked that chalk every morning for longer than I care to count." } },
      choices = {
        { text = "That's a fine line of fire.", next = "BACK", reply = "Finest on the island. Wasted on an empty lake, but it's fine for all that.", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "I man the cannons of Caer Darrow, and I watch the lake for raiders, as Lord Barov ordered. Nothing has come across the water in a very long time, but I keep watching, because those are my orders." } },
      again = { { id = "h_again", text = "Make it quick, I'm on watch." } },
      choices = {
        { text = "A gunner who sleeps at his post betrays the whole town.", next = "BACK", reply = "Aye, and I've never slept once at mine. Not once, in all the years I've stood here.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Nobody attacks by water. You could nap, and no one would know.", next = "BACK", reply = "I would know, friend, and if the boats ever come, the town would know too.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "When did you last fire the cannon?", next = "xfire2" },
        { text = "Who gives you your orders now?", next = "xorders" },
        { text = "I'm a dwarf. That's a fine gun.", next = "xdwarf", when = { race = "Dwarf" } },
        { text = "What did you expect to come across the lake?", next = "lake" },
        { text = "The danger came from inside the walls.", next = "inside" },
        { text = "When did you last fire that cannon?", next = "fire" },
        { text = "Who else crewed the guns with you?", next = "cn_crew" },
        { text = "Something is moving in the water by the shore.", next = "cn_water" },
        { text = "Keep watching, then.", next = "END" },
      },
    },
    lake = {
      lines = { { id = "l_default", text = "Trolls, maybe, or bandits, or the Horde come back again from the old wars. We never thought to watch the town behind us, and I suppose that was our mistake." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    inside = {
      lines = { { id = "i_default", text = "Inside? I don't follow you, friend. The keep is Lord Barov's, and nothing comes out of it but orders, and the orders say watch the lake." } },
      choices = {
        { text = "Orders are orders. You did your duty.", next = "BACK", reply = "I did, didn't I? I did my duty.", fx = { align = { order = 1 } } },
        { text = "Blind obedience got this whole town killed.", next = "BACK", reply = "Killed? I... I don't understand you, friend. Leave me be.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    fire = {
      lines = { { id = "f_default", text = "The night the screaming started in the town, I think, though I can't remember what I was aiming at. It's all mist after that, and I've been standing here ever since." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    xfire2 = {
      lines = {
        { id = "xf1", text = "At a troll raft in the Second War, and I sank it too, square amidships. Since then, salutes on Lord Barov's birthday, and nothing else, though I keep her loaded, just in case." },
      },
      choices = {
        { text = "Do you still hear the town behind you?", next = "xtown" },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    xtown = {
      lines = {
        { id = "xt1", text = "Bells, sometimes, and screaming, but always behind me, and when I turn round there's nothing. I've stopped turning round, because orders say to watch the lake." },
      },
      choices = {
        { text = "You should turn around and face it.", next = "BACK", reply = "Face what? There's nothing there. There's never anything there.", fx = { align = { order = -1 } } },
        { text = "Orders are orders. Watch the lake.", next = "BACK", reply = "Exactly so. A good soldier keeps to his post, whatever happens.", fx = { align = { order = 1 } } },
      },
    },
    xorders = {
      lines = {
        { id = "xo1", text = "The sergeant, though I haven't seen him since the grey morning. Lord Barov before that, and the king before him, Light keep King Terenas on his throne." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xdwarf = {
      lines = {
        { id = "xd1", text = "She's Ironforge make, you've a good eye! Bought from your people before the Second War, and she's never misfired once, which is more than I can say for myself." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },
  topics = {
    terenas = { { id = "xtp_te", text = "Long live the king! He sent us these guns himself, or his quartermaster did." } },
    lake = { { id = "xtp_lk", text = "Darrowmere. Calm as glass, always. Too calm, some days." } },
    background = { { id = "tp_bg", text = "The guns of Caer Darrow are my charge, and I keep them loaded." } },
    _none = { { id = "tp_none", text = "Don't know anything about that, friend. Just the guns." } },
  },
}

-- Caer Darrow Horseman: a ghostly rider on a spectral horse.
P:NPC {
  key = "wpl_cd_horseman", id = TODO_NPC("Caer Darrow Horseman"), name = "Caer Darrow Horseman",
  bible = "bibles/more_folk.md", role = "soldier", tier = "service",
  communities = { "caer_darrow" }, temper = { "proud", "melancholy" }, values = { "duty", "honor" },
  notices = { "class" },
  impression = {
    first = "A ghostly horseman of Caer Darrow, riding a spectral steed around the town in endless circles, as if patrolling a border that no longer exists.",
    third = "{name} spoke with the ghost of one of Caer Darrow's horsemen.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "There you are, traveller! My steed tossed her head when she saw you, and she's a good judge of folk." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Make way! Stand aside from the road, traveller, because I'll not slow for you twice." },
    { id = "g_default", text = "Whoa, steady there! You came up so quiet, traveller, I nearly rode you down." },
    { id = "g_back", when = { metBefore = true }, text = "Well met again, traveller! Have you come to ride with me, or just to stare?" },
  },
  notice = {
    { id = "n_paladin", cat = "class", when = { class = "PALADIN" },
      text = "I always dreamed of riding with the Silver Hand, paladin, and Lord Barov said one day I might." },
  },
  start = "hello",
  nodes = {

    hm_guard = {
      lines = { { id = "hmg_1", text = "Forty riders in the Barov blue, once, with a captain who could split an apple off a post at a gallop. We kept the roads clear of bandits and the lords' coaches clear of mud, and Lord Barov paid us in good silver every month." } },
      choices = {
        { text = "What became of the other riders?", next = "hm_guard2" },
        { text = "Fine pay for keeping coaches clean.", next = "hm_guard2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hm_guard2 = {
      lines = { { id = "hmg2_1", text = "Laugh if you like, traveller, it was honest work. The captain went up to the keep to ask after our missing pay, and the dwarf smith, Frostwake, said he never came down again, and Bramble's not had new shoes since." } },
      choices = {
        { text = "Then the smith may know more than he says.", next = "BACK" },
        { text = "I'm sorry about your captain.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hm_beyond = {
      lines = { { id = "hmb_1", text = "Farm country, traveller, the Dalson place and Felstone Field and the road up to Andorhal where the grain came from. I used to ride out that way on market days, though Bramble always turns back before the bridge now." } },
      choices = {
        { text = "Why won't Bramble cross the bridge?", next = "hm_beyond2" },
        { text = "My people ride nightsabers, not horses.", next = "BACK", when = { race = "NightElf" }, reply = "Great cats? Bramble would throw me into the lake if one came near her, and I'd not blame her." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    hm_beyond2 = {
      lines = { { id = "hmb2_1", text = "Horses know things riders don't, my father used to say. She stops dead at the first plank and stares at the far shore, shaking, and I've stopped asking her why, because I'm afraid she'd tell me." } },
      choices = {
        { text = "Trust her. She's kept you safe so far.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "I ride the patrol around Caer Darrow, the same circle as always, the shore, the gate, the keep and round again. My horse knows the way so well I could sleep in the saddle, and maybe I do." } },
      again = { { id = "h_again", text = "Anything else, traveller? My horse is restless." } },
      choices = {
        { text = "A rider who swears to guard a border should guard it.", next = "BACK", reply = "Aye, and I'll ride it till my horse drops, and then I'll walk it.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Ride somewhere better. No one will ever check your circuit.", next = "BACK", reply = "Lord Barov would, traveller, and so would my own conscience, which is worse.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "What's your horse's name?", next = "xname" },
        { text = "Who rides with you on patrol?", next = "xwho" },
        { text = "I'm a paladin. Your horse is a spirit too.", next = "xpal", when = { class = "PALADIN" } },
        { text = "Your horse looks like a ghost too.", next = "horse" },
        { text = "You keep riding in circles.", next = "circles" },
        { text = "Have you seen anything strange?", next = "strange" },
        { text = "Tell me about the Barov guard.", next = "hm_guard" },
        { text = "What lies past the end of your circuit?", next = "hm_beyond" },
        { text = "What does Bramble eat now?", next = "w9_eat" },
        { text = "Ride on, horseman.", next = "END" },
      },
    },

    w9_eat = {
      lines = { { id = "w9_eat_d", text = "Nothing, traveller, and that's what frightens me more than the robed men. She was always mad for apples, would steal them from the Dalson cart, and now she won't touch the feed bag, and she never seems to grow thin." } },
      choices = {
        { text = "Horses know things, your father said.", next = "w9_eat2" },
        { text = "Maybe she's simply tired.", next = "w9_eat2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    w9_eat2 = {
      lines = { { id = "w9_eat2_d", text = "Aye, he did, and I think she knows what I won't say aloud. So I don't ask her to eat, and she doesn't ask me to stop riding, and we keep the circle together, the two of us, as long as it lasts." } },
      choices = {
        { text = "That's loyalty, horseman.", next = "BACK", reply = "It's all we have left, traveller, and it's not nothing." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    horse = {
      lines = { { id = "h2_default", text = "She's pale, I'll grant you, and she doesn't eat much anymore, but she's never thrown me once. We've been together since I joined the Barov guard, and I'll not ride another." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    circles = {
      lines = { { id = "c_default", text = "Orders are orders. And I can't seem to find the road out of town: every time I turn for the bridge, I find myself back at the gate." } },
      choices = {
        { text = "Then keep riding. Someone has to guard this place.", next = "BACK", reply = "Aye. I've nowhere better to be.", fx = { align = { light = -1 } } },
        { text = "You should be at rest. I'll pray for you.", next = "BACK", reply = "Rest? That sounds... very fine, traveller. Thank you.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    strange = {
      lines = { { id = "s_default", text = "Men in black robes, coming and going from the keep, and lights in the windows that aren't candles. Lord Barov told us to look the other way, and so we did." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    xname = {
      lines = {
        { id = "xn1", text = "Bramble, on account of how she went through a hedge her first day and never looked back. She was a farm horse, really, too stubborn for the plough and just stubborn enough for soldiering." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xwho = {
      lines = {
        { id = "xw1", text = "There were six of us once, riding the circle in pairs. The others stopped coming out, one by one, and the sergeant said they'd been taken sick, and then the sergeant stopped coming out too." },
      },
      choices = {
        { text = "What do you think happened?", next = "xthink" },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    xthink = {
      lines = {
        { id = "xt1", text = "Sickness, like he said, from the grain. But a sick man doesn't stop being a man, and I've seen things in the keep's windows that don't move like men." },
      },
      choices = {
        { text = "Ride out, and don't come back here.", next = "BACK", reply = "Leave my post? I couldn't, even if Bramble would carry me past the gate.", fx = { align = { honor = -1 } } },
        { text = "Keep your patrol. Someone should watch.", next = "BACK", reply = "Aye, someone should. I suppose that's me.", fx = { align = { honor = 1 } } },
      },
    },
    xpal = {
      narr = "He reaches down to pat the mare's neck, and his hand passes through her mane like smoke.",
      lines = {
        { id = "xp1", text = "She's still warm to me, {class}. Don't tell me otherwise, please." },
      },
      choices = {
        { text = "I won't.", next = "BACK" },
      },
    },
  },
  topics = {
    barov = { { id = "xtp_ba", text = "The family pays us and feeds the horses. Or they did." } },
    bramble = { { id = "xtp_br", text = "My horse. Best mare in Caer Darrow." } },
    background = { { id = "tp_bg", text = "I'm a horseman of the Barov guard, and I've ridden this patrol longer than I can remember." } },
    _none = { { id = "tp_none", text = "Not mine to know, traveller. I only know the patrol." } },
  },
}

-- Caer Darrow Citizen: one of the town's ghostly folk.
P:NPC {
  key = "wpl_cd_citizen", id = TODO_NPC("Caer Darrow Citizen"), name = "Caer Darrow Citizen",
  bible = "bibles/more_folk.md", role = "citizen", tier = "service",
  communities = { "caer_darrow" }, temper = { "wistful", "skittish" }, values = { "memory", "family" },
  notices = { "race" },
  impression = {
    first = "A ghostly citizen of Caer Darrow, going about errands that ended long ago, with a basket that holds nothing at all.",
    third = "{name} spoke with the ghost of one of Caer Darrow's townsfolk.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Oh, it's you, and how lovely! I'd give you something from my basket, dear, if I could just remember what I put in it." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh. It's you. Good day, I suppose, though I'd rather you didn't follow me to market today." },
    { id = "g_default", text = "Oh! Good day to you, stranger, I didn't hear you on the cobbles. It's been so long since we had visitors in town." },
    { id = "g_back", when = { metBefore = true }, text = "You came back! How nice, nobody ever comes back to Caer Darrow." },
  },
  notice = {
    { id = "n_undead", cat = "race", when = { race = "Scourge" },
      text = "Oh, you poor thing, you look terribly unwell. Is it the sickness from the grain? So many in town have it now." },
  },
  start = "hello",
  nodes = {

    ct_bake = {
      lines = { { id = "ctb_1", text = "Seed cakes, dear, hundreds of them, and honey loaves for the Barov table, and little bread horses for the children. The whole town smelled of my ovens for a week, and folk came across the lake from the farms just to buy them." } },
      choices = {
        { text = "Where did the honey come from?", next = "ct_bake2" },
        { text = "It sounds like a happy festival.", next = "BACK", reply = "The happiest of the year, and the honey cakes go first. Funny, I've not had a jar of honey from the Dalsons since the grain came." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    ct_bake2 = {
      lines = { { id = "ctb2_1", text = "From the Dalson farm up the north road, and very dear it was, but worth every copper. Funny, I've not had a jar from them since the grain came, and I keep meaning to send the boy up to ask why." } },
      choices = {
        { text = "The Dalson farm is empty now.", next = "BACK", reply = "Empty? No, dear, the Dalsons have three children and a dog. You must be thinking of some other farm." },
        { text = "I'll ask after them for you.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    ct_neigh = {
      lines = { { id = "ctn_1", text = "The smith, Master Frostwake, on the corner, who's terribly gruff but always buys two cakes and pretends the second is for his horse. And down by the water there's Mistress Sarkhoff and her husband, who are very learned and very kind." } },
      choices = {
        { text = "Magnus is a dwarf, like me. Gruff runs in us.", next = "BACK", when = { race = "Dwarf" }, reply = "Oh, does it? Then I'll stop taking it personally, dear. He's a sweet man underneath, though he'd hate me for saying so." },
        { text = "Tell me about the Sarkhoffs.", next = "ct_neigh2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    ct_neigh2 = {
      lines = { { id = "ctn2_1", text = "Eva Sarkhoff gave me a salve for my burns once and wouldn't take a penny for it. She told me not to eat the northern bread, now I come to think of it, and I laughed, because who turns down good bread?" } },
      choices = {
        { text = "Eva was trying to warn you.", next = "BACK", reply = "Warn me? About bread? Oh, you do say the strangest things, stranger." },
        { text = "She sounds like a good neighbour.", next = "BACK" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "I'm just on my way to the market, though I can't seem to find it, which is very silly in a town this small. Everyone's been so quiet lately, and nobody answers their door." } },
      again = { { id = "h_again", text = "Was there something else, dear? I really must find that market before all the good bread's gone." } },
      choices = {
        { text = "What's your name?", next = "xname" },
        { text = "Who are the Barovs to you?", next = "xbarov" },
        { text = "You've been dead a long time.", next = "xdead" },
        { text = "What sickness was in the grain?", next = "grain" },
        { text = "Do you remember your family?", next = "family" },
        { text = "There is no market anymore.", next = "market" },
        { text = "What did you bake for the harvest festival?", next = "ct_bake" },
        { text = "Who lives near your bakery?", next = "ct_neigh" },
        { text = "Your basket is empty.", next = "w9_basket" },
        { text = "Good day to you.", next = "END" },
      },
    },

    w9_basket = {
      lines = { { id = "w9_basket_d", text = "Empty? Don't be silly, dear, it's full of eggs, a dozen of them, from the Dalson hens, and I've carried them so carefully all the way from the bridge. Look, you can see the straw." } },
      choices = {
        { text = "There's nothing there.", next = "w9_basket2" },
        { text = "Forgive me. They're lovely eggs.", next = "w9_basket2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    w9_basket2 = {
      lines = { { id = "w9_basket2_d", text = "I can feel the weight of them, dear, I'm sure I can, and I'm sure I'll find the market around the very next corner. You mustn't upset an old woman, it isn't kind, and Caer Darrow has always been a kind town." } },
      choices = {
        { text = "Telling the truth is kinder.", next = "BACK", fx = { align = { order = -1 } }, reply = "Is it? Then why does it feel so cold, dear?" },
        { text = "(Let her keep believing. It harms no one.)", next = "BACK", fx = { align = { order = 1 } }, reply = "There, you see. You're a kind one too. Off to the market, then." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    grain = {
      lines = { { id = "g2_default", text = "The grain from the north came in sacks marked from Andorhal, and after we ate the bread, people started falling ill. The priests said it would pass, and then the priests fell ill too." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    family = {
      lines = { { id = "f_default", text = "My husband went to work at the keep and didn't come home, and my little ones were sleeping when I went out. I should get back to them, I really should, but I can't seem to find the way." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    market = {
      lines = { { id = "m_default", text = "No market? But I go every week, stranger, I'm sure of it, and the baker always saves me a loaf. You must be mistaken." } },
      choices = {
        { text = "You're right. I must be mistaken.", next = "BACK", reply = "There, you see? Now, if you'll excuse me.", fx = { align = { honor = -1 } } },
        { text = "I'm sorry. Caer Darrow fell to the plague.", next = "BACK", reply = "Fell? No, no, it can't have. I'd have noticed, wouldn't I?", fx = { align = { honor = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xname = {
      lines = {
        { id = "xn1", text = "Maudie, of the bakery by the bridge. Everyone knows my seed cakes, though now I come to think of it, I can't remember when I last lit the oven." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xbarov = {
      lines = {
        { id = "xb1", text = "Lord Alexei and his lady, and their children, Alexi and Weldon and the girl. They held a harvest festival every autumn and gave a loaf to every house, and we all loved them for it." },
      },
      choices = {
        { text = "The Barovs traded your town to the Scourge.", next = "xtrade" },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    xtrade = {
      lines = {
        { id = "xt1", text = "No, no. They wouldn't. They gave us bread. They gave us the bread from the north, the good grain, as a gift." },
      },
      choices = {
        { text = "They gave you plague. They knew what they did.", next = "BACK", reply = "<Her face crumples, and she turns away toward the empty market.>", fx = { align = { light = -1 } } },
        { text = "I'm sure they didn't know.", next = "BACK", reply = "No. Of course they didn't. Thank you for saying so.", fx = { align = { light = 1 } } },
      },
    },
    xdead = {
      lines = {
        { id = "xd1", text = "Don't be cruel, dear. I'm only a little tired, and the fog's very thick today, and it's been thick for so long." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    barov = { { id = "xtp_ba", text = "Good lords. They gave every house a loaf at harvest." } },
    andorhal = { { id = "xtp_an", text = "The grain came from Andorhal. It was such fine flour." } },
    background = { { id = "tp_bg", text = "I've lived in Caer Darrow all my life, and I'll not leave it now." } },
    _none = { { id = "tp_none", text = "I'm sure I don't know, stranger. Ask the guardsman." } },
  },
}

-- Deathguard Bartholomew: a Forsaken guard of Brill who gives directions and keeps watch on the road.
P:NPC {
  key = "wpl_deathguard_bartholomew", id = 1742, name = "Deathguard Bartholomew", gender = "male",
  role = "guard", tier = "quest",
  communities = { "brill" }, temper = { "dry", "dutiful" }, values = { "duty", "forsaken" },
  notices = { "race", "level" },
  impression = {
    first = "A Forsaken guard with a dry voice and a soldier's habit of pointing out the road.",
    third = "{name} met Deathguard Bartholomew, who guards Brill in Tirisfal Glades.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back in Brill, are you? Good. The town's not improved, but it's better with you in it, and I'll say so plainly." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back in Brill. If you are lost, I can point the way, and I'd gladly point it away from me." },
    { id = "g_default", text = "Welcome to Brill, such as it is. If you are lost, I can point the way, and if you are Scarlet, I can point my blade." },
    { id = "g_back", when = { metBefore = true }, text = "Back in Brill, are you? The town hasn't improved, but it hasn't burned either, so we count that a good week." },
  },
  notice = {
    { id = "n_low", cat = "level", when = { maxLevel = 10 }, text = "Fresh from Deathknell, by the look of you. Stay on the road and away from the Scarlet camps, and you might last the month." },
    { id = "n_living", cat = "race", when = { race = "Orc" }, text = "An orc in Brill. The Dark Lady's allies are welcome, though the townsfolk may stare; they've not seen many faces with skin on lately." },
  },
  start = "hello",
  nodes = {
    x3_hall = {
      lines = {
        { id = "x3_hall_1", text = "Executor Zygand, from the town hall, and Magistrate Sevren beside him, which makes two masters and one Deathguard to carry messages between them. The Executor wants the Scarlets driven out of the north and the Magistrate wants the roads kept and the accounts square, and both of them are right, which is the inconvenient part." },
      },
      choices = {
        { text = "Do they ever disagree?", next = "x3_hall2" },
        { text = "Two masters is one too many. What else, Deathguard?", next = "BACK" },
      },
    },
    x3_hall2 = {
      lines = {
        { id = "x3_hall2_1", text = "Daily, though never in front of the town, because the Dark Lady does not care to see Forsaken quarrelling in the open. I find it easiest to do whatever Zygand asks and then tell Sevren it was his idea, and so far nobody has noticed." },
      },
      choices = {
        { text = "Clever. Your secret's safe with me. Something else.", next = "BACK", fx = { trait = { discreet = 1 } } },
        { text = "That sounds like a fine way to get yourself hanged.", next = "BACK", reply = "The Forsaken make poor candidates for hanging, friend, but I take your point and I'll keep doing it anyway." },
      },
    },
    x3_agamand = {
      lines = {
        { id = "x3_agamand_1", text = "Agamand Mills, and abandoned is a kind word for them. The Agamands were the richest family in these parts, and now they walk their own fields among the Scourge, with the family crypt beneath thick with servants, which is why the Executor keeps sending young Forsaken up there with swords." },
      },
      choices = {
        { text = "Did you know the Agamands, in life?", next = "x3_agamand2" },
        { text = "I'll steer clear of the mills. Something else.", next = "BACK" },
      },
    },
    x3_agamand2 = {
      lines = {
        { id = "x3_agamand2_1", text = "Only to tip my cap to when their carriage came through Brill, which it did often, and fast. Gregor Agamand once paid me a silver to clear a farmer's cart out of his road, and I find I resent it more now than I did at the time." },
      },
      choices = {
        { text = "Death sharpens old grudges, it seems. Another question.", next = "BACK" },
        { text = "I'll leave you to your post, Bartholomew.", next = "END" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "Bartholomew, of the Deathguard. I keep the peace in Brill and tell newcomers where things are, since nobody else here has the patience for it." } },
      again = { { id = "h_again", text = "I've nothing but time, and a great deal of road to watch." }, { id = "h_again2", text = "The dead are better listeners than the living." } },
      choices = {
        { text = "Where should I go, around here?", next = "directions" },
        { text = "What threatens Brill?", next = "threats" },
        { text = "Do you remember your life before?", next = "before", when = { race = "Scourge" } },
        { text = "This town feels like a graveyard.", next = "graveyard" },
        { text = "Who were your neighbours in life?", next = "yneigh" },
        { text = "Do you ever see the living you knew?", next = "yseen" },
        { text = "A fellow Forsaken asks your counsel.", next = "BACK", when = { race = "Scourge" }, reply = "Then hear it: find a task and keep it. The ones who drift become what we fled." },
        { text = "What do you make of the Gallows' End?", next = "w9_inn" },
        { text = "Who gives the orders in Brill?", next = "x3_hall" },
        { text = "The mills north of town look abandoned.", next = "x3_agamand" },
        { text = "Farewell, Deathguard.", next = "END" },
      },
    },

    w9_inn = {
      lines = { { id = "w9_inn_d", text = "It's the busiest building in Brill, and the only one where the living and the dead drink under the same roof without anybody being sick, mostly. Innkeeper Renee keeps it tidy, and she charges the living a little extra, which I suspect is the only justice they'll find here." } },
      choices = {
        { text = "Do you drink there yourself?", next = "w9_inn2" },
        { text = "The living pay more?", next = "sa_pay" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    sa_pay = {
      lines = { { id = "sa_pay_d", text = "A copper or two a cup, and Renee calls it a tax on having a pulse. The living grumble and pay it anyway, because hers is the only honest ale in Tirisfal." } },
      choices = { { text = "Fair enough. Something else.", next = "BACK" } },
    },
    w9_inn2 = {
      lines = { { id = "w9_inn2_d", text = "I sit there of an evening, for the habit of it, and order a cup of something I can no longer taste. It reminds me of who I was, which some Forsaken avoid, but I would rather remember badly than forget entirely." } },
      choices = {
        { text = "That's a fine habit.", next = "BACK", reply = "It's a sad one, but it's mine." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    directions = {
      lines = { { id = "d_default", text = "The inn is the Gallows' End, where Innkeeper Renee will rent you a bed you don't need. The Undercity lies east through the ruins of Lordaeron, and the Apothecaries in the cellar of the town hall always want errands run." } },
      choices = {
        { text = "What do the Apothecaries want?", next = "apothecary" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    apothecary = {
      lines = { { id = "a_default", text = "Ingredients, mostly, and they are not particular about where those ingredients were walking yesterday. Master Apothecary Faranell's people are working on something for the Dark Lady, and they'll tell you as much as they think you need." } },
      choices = {
        { text = "Whatever they brew, the Scourge deserve it.", next = "BACK", reply = "You will get along with the Society, then.", fx = { align = { order = -1 } } },
        { text = "Secret brews make me uneasy.", next = "BACK", reply = "They make me uneasy too, but I keep that between myself and the road.", fx = { align = { order = 1 } } },
      },
    },
    threats = {
      lines = { { id = "t_default", text = "The Scarlet Crusade, chiefly, who think every Forsaken is a ghoul to be burned. The Scourge still wander out of the north fields, and there are wolves and worse in the woods toward Agamand Mills." } },
      choices = {
        { text = "The Crusade really hates you?", next = "crusade" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    crusade = {
      lines = { { id = "c_default", text = "Tiresome, isn't it? Hating the dead is easier than mourning them, and we remind them of what they lost. Some of us were their neighbours, once." } },
      choices = { { text = "Then the fault is theirs. Something else.", next = "BACK" } },
    },
    before = {
      lines = { { id = "b_default", text = "I was a guardsman here when Brill was a living town, and I died in the same uniform. The Dark Lady gave me my will back, and I find I chose the same work twice." } },
      choices = { { text = "Some habits outlast death. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    graveyard = {
      lines = { { id = "graveyard_default", text = "A busy one, which is more than most villages in Lordaeron can say now. The dead here keep shop, brew potions and pour ale, so you may judge for yourself whether that is better or worse." } },
      choices = { { text = "Better, I think. Something else.", next = "BACK" } },
    },
  
    yneigh = {
      lines = {
        { id = "ydeathg_yneigh_d", text = "The baker Tomas, the smith's widow, a family of six by the old mill. I patrolled their street for eleven years. Most of them are ghouls now, wandering the fields. I put two down myself, and I recognised both." },
      },
      choices = {
        { text = "How do you bear it?", next = "ybear" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ybear = {
      lines = {
        { id = "ydeathg_ybear_d", text = "By telling myself they were gone already, and the thing I struck was only a husk. Some Deathguard say we should try to raise them free, as the Dark Lady freed us. The apothecaries say it cannot be done, and should not be tried." },
      },
      choices = {
        { text = "Try to free them. Everyone deserves a choice.", next = "BACK", reply = "A noble thought. I'll mention it at muster, though the captain will laugh.", fx = { align = { light = 1 } } },
        { text = "Put them down. Mercy is a clean end.", next = "BACK", reply = "Yes. I tell myself that every time, and it is true enough.", fx = { align = { light = -1 } } },
      },
    },
    yseen = {
      lines = {
        { id = "ydeathg_yseen_d", text = "Once, a human woman from the Crusade, riding past on the north road. She was my sister's daughter. She looked at me, and did not know me, and I let her ride on. I have not told the captain." },
        { id = "ydeathg_yseen_v0", when = { race = "Human" }, text = "Once, my sister's daughter, riding with the Crusade. She looked at me with your eyes, the eyes of the living, and did not know me. I let her ride on." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },
  topics = {
    brill = { { id = "ydeathg_tp_brill", text = "Brill is a dead town that keeps shop. I find that more comforting than I should." } },
    scarlet = { { id = "ydeathg_tp_scarlet", text = "The Scarlet Crusade burn what they fear. They fear us most of all." } },

    background = { { id = "tp_bg", text = "Guard of Brill in life, guard of Brill in death. I'm nothing if not consistent." } },
    _none = { { id = "tp_none", text = "Not my concern, I'm afraid. Ask at the Gallows' End; somebody there will pretend to know." } },
  },
}

-- Deathguard Morris: a Forsaken guard of Brill who worries over the town's supplies.
P:NPC {
  key = "wpl_deathguard_morris", id = 1745, name = "Deathguard Morris", gender = "male",
  role = "guard", tier = "quest",
  communities = { "brill" }, temper = { "grim", "practical" }, values = { "duty", "forsaken" },
  notices = { "race", "class" },
  impression = {
    first = "A grim Forsaken guard who looks at every traveller as a possible pair of hands.",
    third = "{name} met Deathguard Morris, who guards Brill in Tirisfal Glades.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back, and still able-bodied. Good. Brill could use more like you, and I'm glad to see you." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. If you're here to work, Brill could use you. If not, you're in the way of those who are." },
    { id = "g_default", text = "Another traveller in Brill. If you're able-bodied, and that's no small thing around here, the town could use you." },
    { id = "g_back", when = { metBefore = true }, text = "You came back. That's two more times than most people manage." },
  },
  notice = {
    { id = "n_mage", cat = "class", when = { class = "MAGE" }, text = "A mage. Good; the Scarlet Crusade burns easily, and you look like you'd enjoy it." },
  },
  start = "hello",
  nodes = {
    x3_living = {
      lines = {
        { id = "x3_living_1", text = "More every month, since the Warchief made his pact with the Dark Lady: orcs with axes, trolls with grins, and now and then a tauren who has to stoop for the inn door. They eat, which plays havoc with my stores, because nobody in Brill thought to keep bread until the living came asking for it." },
        { id = "x3_living_2", when = { race = { "Orc", "Troll", "Tauren" } }, text = "More every month, as you'd know, being one of them, and I mean no offence by it. You lot eat, which plays havoc with my stores, because nobody in Brill thought to keep bread until the living came asking for it." },
      },
      choices = {
        { text = "Do the Forsaken welcome them?", next = "x3_living2" },
        { text = "So the living cost you bread. Something else?", next = "BACK" },
      },
    },
    x3_living2 = {
      lines = {
        { id = "x3_living2_1", text = "Welcome is a strong word; we tolerate one another, which in Brill is the warmest feeling going. The ones who stay on the road and fight the Scarlets earn a nod from the Deathguard, and the ones who complain about the smell earn a very long walk to the Undercity." },
      },
      choices = {
        { text = "Fair terms, I'd say. What else, Morris?", next = "BACK" },
        { text = "I'll try to earn the nod, then. Something else.", next = "BACK" },
      },
    },
    x3_andorhal = {
      lines = {
        { id = "x3_andorhal_1", text = "Not willingly. Andorhal was where the grain came from, the grain that carried the plague into every larder in Lordaeron, and I counted the sacks and signed for them. The Scourge hold the town now, and I hear our own people and the Argent Dawn both send folk to burn what's left of the granaries." },
      },
      choices = {
        { text = "Do you blame yourself for those sacks?", next = "x3_andorhal2" },
        { text = "Nobody could have known what was in them.", next = "BACK", reply = "Kel'Thuzad knew, and somebody in Andorhal took his coin for the carts. Thank you, though." },
      },
    },
    x3_andorhal2 = {
      lines = {
        { id = "x3_andorhal2_1", text = "Some nights, and then I remind myself that a clerk who refused to sign would only have been replaced by one who would, since the cult had a hundred willing hands in that town. So you tell me, since you're standing here: is a man who did his duty blind still guilty?" },
      },
      choices = {
        { text = "No. You did your duty, and the cult did the rest.", next = "BACK", reply = "The Executor tells me the same, more or less. I'd like to believe it on the days it's quiet.", fx = { align = { order = 1 } } },
        { text = "Yes. Duty doesn't excuse what you put your name to.", next = "BACK", reply = "Hard, but it's nothing I haven't lain awake over. I'll keep standing this post, then, by way of paying it off.", fx = { align = { order = -1 } } },
        { text = "I won't judge that. Let's talk of something else.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "Morris, Deathguard of Brill. I watch the road and count the supplies, and lately the second job worries me more than the first." } },
      again = { { id = "h_again", text = "More? Fine, but be quick; the carts don't count themselves." }, { id = "h_again2", text = "I'll keep one eye on the road while you talk." } },
      choices = {
        { text = "What's wrong with the supplies?", next = "supplies" },
        { text = "How do the Deathguard keep discipline?", next = "discipline" },
        { text = "Do you still feel the Lich King's call?", next = "call", when = { race = "Scourge" } },
        { text = "You seem tired, for a corpse.", next = "tired" },
        { text = "What grows in the fields now?", next = "yfields" },
        { text = "What did you do in life?", next = "ylife" },
        { text = "Who do you trust in the supply line?", next = "ytrust" },
        { text = "A priest of the Forsaken offers you guidance.", next = "BACK", when = { race = "Scourge", class = "PRIEST" }, reply = "Guidance, from the Shadow? I'll take it, and I'll be suspicious of it, which I think is the point." },
        { text = "What do the Deathguard do with deserters?", next = "w9_desert" },
        { text = "You must get plenty of the living passing through Brill.", next = "x3_living" },
        { text = "You died in Andorhal. Would you ever go back?", next = "x3_andorhal" },
        { text = "I'll be going.", next = "END" },
      },
    },

    w9_desert = {
      lines = { { id = "w9_desert_d", text = "Hunt them down, usually, because a Forsaken who walks away from Brill rarely walks anywhere good. Some go to the Scourge, some to the Scarlets with a story to sell, and a few just wander into the hills and stand there until something eats them." } },
      choices = {
        { text = "Do you ever let one go?", next = "w9_desert2" },
        { text = "That's a cold way to treat your own.", next = "BACK", reply = "Cold is what the Dark Lady asks of us. Still, I looked the other way once, for a farmer's daughter, and I've wondered since whether it was mercy." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    w9_desert2 = {
      lines = { { id = "w9_desert2_d", text = "Once, a girl who'd been a farmer's daughter and couldn't bear the fields, and I looked the other way when she took the north road. I've wondered since whether that was mercy or a mistake, and the Dark Lady would say it was both." } },
      choices = {
        { text = "A deserter is a danger. Bring them back.", next = "BACK", fx = { align = { order = 1 } }, reply = "That's the rule, and I keep it. Most days." },
        { text = "You did right. Let her go.", next = "BACK", fx = { align = { order = -1 } }, reply = "Perhaps. Don't tell the executor, and I won't tell him you said so." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    supplies = {
      lines = { { id = "s_default", text = "Everything comes from the Undercity or the fields, and the fields are crawling with Scourge and Scarlet scouts. Carts go missing, crates arrive half-empty, and a town of dead folk still needs cloth, tools and reagents." } },
      choices = {
        { text = "Who's taking it, do you think?", next = "who" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    who = {
      lines = { { id = "w_default", text = "Gnolls in the hills, Scarlet raiders on the north road, and I'd not swear to every Forsaken in the supply line, either. Hunger doesn't end with death; it only changes what you're hungry for." } },
      choices = {
        { text = "Hang the thieves, whoever they are.", next = "BACK", reply = "That's the Deathguard's way. I'll pass your opinion on.", fx = { align = { order = 1 } } },
        { text = "Hungry people steal. Feed them first.", next = "BACK", reply = "Kind thought. Strange one, for Brill, but kind.", fx = { align = { order = -1 } } },
      },
    },
    discipline = {
      lines = { { id = "d_default", text = "Strictly, because a Forsaken who stops caring is a ghoul with better manners. We drill, we stand watch, and we remember that we chose this, which the Scourge never could." } },
      choices = { { text = "Choice is what separates you. Something else.", next = "BACK" } },
    },
    call = {
      narr = "He goes still, and for a moment he seems to be listening to something far away.",
      lines = { { id = "c_default", text = "Sometimes, on quiet nights, a whisper at the back of the skull. I answer it the way the Dark Lady taught us, by ignoring it and finding something to kill." } },
      choices = { { text = "Good advice. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    tired = {
      lines = { { id = "t_default", text = "The body doesn't tire, but the mind does, and mine has stood this post a long while. Still, it beats lying in a field with crows for company." } },
      choices = { { text = "That it does. Something else.", next = "BACK" } },
    },
  
    ylife = {
      lines = {
        { id = "ydeathg_ylife_d", text = "A quartermaster in the Lordaeron army, counting grain sacks for men who are now counting nothing. I died in Andorhal, behind a supply wagon, and woke with the same ledger in my hand. Some habits outlast the body." },
        { id = "ydeathg_ylife_v0", when = { race = "Scourge" }, text = "A quartermaster, counting grain sacks. Died in Andorhal, woke with the ledger still in my hand. You'll know how it is. Some habits cling harder than flesh." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    ytrust = {
      lines = {
        { id = "ydeathg_ytrust_d", text = "Hardly anyone. Last week a crate of Apothecary reagents arrived with the seals broken. The carter swore he never touched it. I believed him, and I wrote it up as theft by gnolls. Now I'm not sure." },
      },
      choices = {
        { text = "Should you report the carter?", next = "yreport" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    yreport = {
      lines = {
        { id = "ydeathg_yreport_d", text = "If I report him, the Apothecaries will have him in their cells, and they don't let people out whole. If I don't, and it was him, I've let a thief walk. Some say the law must be served. Others say the Apothecaries are worse than any thief." },
      },
      choices = {
        { text = "Report him. The supply line needs discipline.", next = "BACK", reply = "Yes. I'll write it up tonight, and pray to nothing that I'm wrong.", fx = { align = { order = 1 } } },
        { text = "Protect him. The Apothecaries are worse.", next = "BACK", reply = "A dangerous thing to say aloud. But you may not be wrong.", fx = { align = { order = -1 } } },
      },
    },
    yfields = {
      lines = {
        { id = "ydeathg_yfields_d", text = "North of Brill, past the windmill, the Scourge still wander. They don't eat, but they trample everything. Our farmers plant blightcaps and corpseweed now. Nothing else grows." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },
  topics = {
    apothecaries = { { id = "ydeathg_tp_apothecaries", text = "The Royal Apothecary Society brews for the Dark Lady. I count their crates and ask no questions." } },
    andorhal = { { id = "ydeathg_tp_andorhal", text = "Andorhal is where I died. I'd not go back for any reason." } },

    background = { { id = "tp_bg", text = "A Deathguard of Brill. Before that, I'd rather not say." } },
    _none = { { id = "tp_none", text = "No idea. I count crates, not rumours." } },
  },
}

-- Lysta Bancroft: a Forsaken of the Undercity's War Quarter who brings out captives for the warriors to fight.
P:NPC {
  key = "wpl_lysta_bancroft", id = 5679, name = "Lysta Bancroft", gender = "female",
  role = "citizen", tier = "service",
  temper = { "cold", "wry" }, values = { "forsaken" },
  notices = { "class" },
  impression = {
    first = "A thin Forsaken woman with a ring of keys and an unpleasant smile.",
    third = "{name} met Lysta Bancroft in the War Quarter of the Undercity.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, my favourite spectator. Brother Malach's students are bleeding nicely today, so do come closer and enjoy it." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ah, my favourite volunteer. I keep the somethings the students hit, and I've been wondering whether you'd do as one." },
    { id = "g_default", text = "Come to watch the sparring, have you? Brother Malach's students need something to hit, and I keep the somethings." },
    { id = "g_back", when = { metBefore = true }, text = "Another visit. You do enjoy a show, don't you?" },
  },
  notice = {
    { id = "n_warrior", cat = "class", when = { class = "WARRIOR" }, text = "I could bring you out something with teeth, warrior, if you've a mind to practise." },
  },
  start = "hello",
  nodes = {

    ly_quarter = {
      lines = { { id = "lyq_1", text = "Day and night, and that's how the Dark Lady likes it. Every Forsaken who can hold a blade comes through here to learn from Austil de Mon and the others, and every one of them needs a living thing to practise on, eventually." } },
      choices = {
        { text = "Austil de Mon trains the warriors?", next = "ly_quarter2" },
        { text = "I'm a warrior. Bring out something with teeth.", next = "ly_spar", when = { class = "WARRIOR" } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    ly_quarter2 = {
      lines = { { id = "lyq2_1", text = "Austil's a stickler for footwork, which is a fine joke when half his pupils are missing toes. Malach blooded them, Austil drills them, and the Deathguard takes whatever's left to the Plaguelands." } },
      choices = {
        { text = "Efficient, the way you run things down here.", next = "BACK", reply = "We had a whole kingdom's worth of practice at dying. Living was never this organized." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ly_spar = {
      lines = { { id = "lys_1", text = "Not today; the abomination's sulking and the ghouls have just been fed. Come back when Brother Malach's in a mood, and I'll open the third cell, which is the one I don't let the pupils near." } },
      choices = {
        { text = "I'll hold you to the third cell.", next = "BACK", reply = "Do. It's been bored for weeks, and a bored thing in a cage is a dangerous thing.", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    ly_feed = {
      lines = { { id = "lyf_1", text = "Whatever the butchers throw out, and you don't want to know what the butchers keep. The Apothecarium sends down a tonic for the ones that need to stay strong, and I don't drink from the bucket after them." } },
      choices = {
        { text = "The apothecaries send a tonic for captives?", next = "ly_feed2" },
        { text = "I'd not trust anything the apothecaries brew.", next = "ly_feed2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ly_feed2 = {
      lines = { { id = "lyf2_1", text = "Nor would I. They write down how long each one lasts, which tells you what the tonic is really for. Master Faranell's people come down with their ledgers every week, and I've learned to stand well back when they open the vials." } },
      choices = {
        { text = "So your cages are their laboratory too.", next = "BACK", reply = "Everything in the Undercity is somebody's laboratory, dear. I just hold the keys." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "I am Lysta Bancroft, and I tend the captives of the War Quarter: humans, ghouls, the odd abomination. When Brother Malach calls, I bring one out for his pupils to fight." } },
      again = { { id = "h_again", text = "Be quick; my charges get restless if I leave them." } },
      choices = {
        { text = "Who is Brother Malach?", next = "xmalach" },
        { text = "Do the captives ever escape?", next = "xescape" },
        { text = "You're living, aren't you? Why work here?", next = "xliving", when = { race = "Scourge" } },
        { text = "Where do the captives come from?", next = "captives" },
        { text = "Isn't that cruel?", next = "cruel" },
        { text = "The War Quarter never stops ringing with steel.", next = "ly_quarter" },
        { text = "What does one feed a ghoul?", next = "ly_feed" },
        { text = "I'll leave you to it.", next = "END" },
      },
    },
    captives = {
      lines = { { id = "c_default", text = "The Scourge ones are dragged in from the Plaguelands, and the living ones are Scarlet scouts and other trespassers. The Deathguard sends them down, and I keep them fed enough to put up a fight." } },
      choices = {
        { text = "And when they can't fight anymore?", next = "after" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    after = {
      lines = { { id = "a_default", text = "Then the Apothecaries have a use for them, and I don't ask what. Nothing in the Undercity goes to waste, you'll find." } },
      choices = { { text = "Grim, but practical. Something else.", next = "BACK" } },
    },
    cruel = {
      lines = { { id = "cr_default", text = "The living burned my family in their beds and called it mercy. You'll forgive me if I don't lose sleep, since I no longer sleep at all." } },
      choices = {
        { text = "They earned it. Let them bleed.", next = "BACK", reply = "At last, a living tongue that doesn't lecture me. How very refreshing.", fx = { align = { order = -1 } } },
        { text = "Cruelty makes us no better than them.", next = "BACK", reply = "We were never better than them, dear. Only more honest.", fx = { align = { order = 1 } } },
      },
    },
    xmalach = {
      lines = {
        { id = "xm1", text = "A Forsaken who trains our warriors and believes every one of them should kill a living enemy before they're sent to the front. He says it settles the hands, and he's usually right." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xescape = {
      lines = {
        { id = "xe1", text = "Once, a Scarlet scout picked his lock with a fish bone and got as far as the sewers. The bats found him before the guards did, and I've checked the cells twice a night since." },
      },
      choices = {
        { text = "Do you feel anything for them?", next = "xfeel" },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    xfeel = {
      lines = {
        { id = "xf1", text = "For the ghouls, nothing; they were Scourge the moment they rose. For the Scarlets, I remember they'd burn me without a second thought, and that does wonders for the conscience." },
      },
      choices = {
        { text = "Prisoners deserve better than to be sparring dummies.", next = "BACK", reply = "You'd better keep that sentiment far from Malach.", fx = { align = { honor = 1 } } },
        { text = "They'd do worse to us. Let them bleed.", next = "BACK", reply = "Now you're talking like a Forsaken.", fx = { align = { honor = -1 } } },
      },
    },
    xliving = {
      lines = {
        { id = "xl1", text = "Living? Me? No, friend, I died in the Undercity sewers when it was still the capital's drain, and I woke up with a set of keys in my hand. I've been the jailer ever since." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },
  topics = {
    scarlet = { { id = "xtp_sc", text = "Fanatics. They make good sparring partners, at least." } },
    malach = { { id = "xtp_ma", text = "Brother Malach. He trains our warriors on whatever I bring him." } },
    background = { { id = "tp_bg", text = "A Lordaeron girl once, and now the keeper of the War Quarter's cages. A promotion, of sorts." } },
    _none = { { id = "tp_none", text = "I keep cages, not secrets. Ask Brother Malach." } },
  },
}

-- Elder Meadowrun: a night elf elder honoured near the Weeping Cave, Western Plaguelands, during the Lunar Festival.
P:NPC {
  key = "wpl_elder_meadowrun", id = 15602, name = "Elder Meadowrun", gender = "female",
  role = "elder", tier = "quest",
  temper = { "calm", "sorrowful" }, values = { "ancestors", "tradition" },
  notices = { "race", "season" },
  impression = {
    first = "A night elf elder glowing softly in a land of plague and ash.",
    third = "{name} paid respects to Elder Meadowrun in the Western Plaguelands during the Lunar Festival.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You walked through the plague again to stand with me, and the ancestors smile on you, friend. Be welcome." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You come again. The land weeps, and I find I have little to say to you that it has not already said." },
    { id = "g_default", text = "Even here, where the land weeps, the ancestors come at the turning of the year. Welcome, traveller." },
    { id = "g_done", when = { questDone = TODO_QUEST("Meadowrun the Elder") }, text = "You honoured me already, and walked through the plague to do it. The ancestors saw." },
  },
  notice = {
    { id = "n_nelf", cat = "race", when = { race = "NightElf" }, text = "A child of Teldrassil in these sick lands. Keep your spirit close; this place hungers for it." },
    { id = "n_lunar", cat = "season", when = { holiday = "lunar" }, text = "The Lunar Festival brings elders to every corner of the world, even the dark ones." },
  },
  start = "hello",
  nodes = {
    x3_sisters = {
      lines = {
        { id = "x3_sisters_1", text = "Several, child, for the ancestors scattered us across the old kingdom like seeds on a hard wind. Moonstrike keeps her vigil at the very doors of Scholomance, which is braver than I could manage, and others stand in the east among the burned towns, where the plague first took root." },
      },
      choices = {
        { text = "Do the elders speak to one another?", next = "x3_sisters2" },
        { text = "Brave, all of you. Let me ask something else, elder.", next = "BACK" },
      },
    },
    x3_sisters2 = {
      lines = {
        { id = "x3_sisters2_1", text = "In the way of spirits, which is to say through the travellers who carry our blessings from one post to the next. Each seeker who comes to me brings a little of Moonstrike's sorrow with them and leaves with a little of my patience, and so none of us is wholly alone." },
      },
      choices = {
        { text = "Then I'm a messenger too. Something else, elder.", next = "BACK" },
        { text = "I'll carry your patience on to her.", next = "BACK", when = { questActive = TODO_QUEST("Moonstrike the Elder") }, reply = "Go carefully, child, for her doorstep is a darker place than mine. Tell her the grass still remembers us here." },
      },
    },
    x3_honor = {
      lines = {
        { id = "x3_honor_1", text = "Whomever taught you to stand on your own feet, child, living or gone, for that is all an elder truly is. Tell me, whom do you carry with you when you walk these roads?" },
      },
      choices = {
        { text = "My parents. Everything I am began with them.", next = "BACK", reply = "Then they walk beside you here, and the plague cannot touch that. Honour them by coming home.", fx = { trait = { kind = 1 } } },
        { text = "No one, really. Is that so strange?", next = "x3_honor2" },
        { text = "The Dark Lady, who gave me back my will.", next = "BACK", when = { race = "Scourge" }, reply = "A strange elder to carry, but she gave you a second life, and that is no small gift. I will not quarrel with your gratitude." },
      },
    },
    x3_honor2 = {
      lines = {
        { id = "x3_honor2_1", text = "Not strange, only lonely, and loneliness is something this land knows well. Then honour the ones you have yet to meet, child, the farmers who once worked this grey soil, and you may find the festival gives you more elders than you knew you had." },
      },
      choices = {
        { text = "I'll think on that. Something else, elder.", next = "BACK" },
        { text = "Elune keep you, elder.", next = "END" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "I am Meadowrun, an elder, and I stand here because the ancestors wished someone to bear witness to this broken land. Seekers who come to me carry honour from elder to elder through the festival." } },
      again = { { id = "h_again", text = "Child, the dark does not hurry me." }, { id = "h_again2", text = "Your mind is yours to share; the ancestors are listening as well." } },
      choices = {
        { text = "You'd stand vigil in such a cursed place?", next = "why" },
        { text = "I come to honour you, elder.", next = "honour", when = { questActive = TODO_QUEST("Meadowrun the Elder") } },
        { text = "Can this land ever heal?", next = "heal" },
        { text = "I see you're a Kaldorei, like me. Why come so far east?", next = "kaldorei", when = { race = "NightElf" } },
        { text = "What do you remember of the war at Hyjal?", next = "yhyjal" },
        { text = "Are you afraid here, elder?", next = "yafraid" },
        { text = "A Forsaken pays respects. Will you accept them?", next = "BACK", when = { race = "Scourge" }, reply = "Gladly, child. You were made to walk against your will, and yet you came here to honour the dead. That is enough." },
        { text = "What will you tell the ancestors of this place?", next = "w9_tell" },
        { text = "Are there other elders keeping watch in these lands?", next = "x3_sisters" },
        { text = "Whom should I honour, at a festival like this?", next = "x3_honor" },
        { text = "Elune keep you, elder.", next = "END" },
      },
    },

    w9_tell = {
      lines = { { id = "w9_tell_d", text = "I will tell them that the people who lived here loved their fields, child, for I can feel it still in the grey earth, beneath the plague. The ancestors of my people do not know the humans of Lordaeron, and someone should speak for them, even an elf who never met them." } },
      choices = {
        { text = "Why you, of all people?", next = "w9_tell2" },
        { text = "They'd want to be remembered well.", next = "BACK", reply = "So I remember them. I stood at Hyjal and learned that the only cruelty worse than death is being forgotten after it." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    w9_tell2 = {
      lines = { { id = "w9_tell2_d", text = "I stood at Hyjal and saw my own people burned, and I learned that the only cruelty worse than death is being forgotten after it. Grief needs a witness, and I have no living kin left who need my watching." } },
      choices = {
        { text = "Then I'll remember them too.", next = "BACK", reply = "A gift, child. Carry it gently." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    why = {
      lines = { { id = "w_default", text = "Farmers and children and soldiers, that is what they were, not what the Scourge made them. The dead here were never honoured, only raised and made to walk, and I will not let that be the last thing said of them." } },
      choices = {
        { text = "Do the ancestors of the humans come too?", next = "humans" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    humans = {
      lines = { { id = "hu_default", text = "I feel them at the edges, confused and grieving, unsure whether they are welcome. I tell them every spirit is welcome at the festival, whatever banner it marched under." } },
      choices = {
        { text = "That's generous of you, elder.", next = "BACK", reply = "It is only right. Grief knows no faction.", fx = { align = { order = -1 } } },
        { text = "Their kingdom brought this on itself.", next = "BACK", reply = "Their children did not choose it.", fx = { align = { order = 1 } } },
      },
    },
    honour = {
      lines = { { id = "ho_default", text = "Then take my blessing and a coin of the ancestors, and go on to the next elder. Walk carefully; the plague does not respect the festival." } },
      choices = { { text = "Thank you, elder.", next = "BACK", fx = { affinity = 1 } } },
    },
    heal = {
      lines = { { id = "he_default", text = "Elune is patient, and the land has healed deeper wounds than this. But it will take many lifetimes, and those who fight the Scourge must win first." } },
      choices = {
        { text = "Who is fighting the Scourge here?", next = "fighters" },
        { text = "Then I'll fight. Something else.", next = "BACK" },
      },
    },
    fighters = {
      lines = { { id = "fi_default", text = "The Argent Dawn holds Chillwind Camp to the south, and at Felstone and Dalson's farm the brave and the desperate still plant what little will grow. They do not all trust one another, but they all fight." } },
      choices = { { text = "Then I'll join them. Something else.", next = "BACK" } },
    },
    kaldorei = {
      lines = { { id = "ka_default", text = "We lost Hyjal's forests to the same Legion that sent the Scourge here. Grief is grief, whatever land it falls on, and I would not have these people mourn alone." } },
      choices = { { text = "Ishnu-alah, elder. Something else.", next = "BACK" } },
    },
  
    yhyjal = {
      lines = {
        { id = "yelderm_yhyjal_d", text = "Fire on the mountain, the sky black with demons, and the World Tree trembling. I was there, as a healer, and I bound wounds until my hands bled. We won, but the forests we lost still haunt my dreams." },
      },
      choices = {
        { text = "Was the cost worth it?", next = "ycost" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ycost = {
      lines = {
        { id = "yelderm_ycost_d", text = "The druids say yes, for the world survived. Some of my sisters say no, that we should have fought sooner, before the Legion ever reached Hyjal. I have never decided which I believe." },
      },
      choices = {
        { text = "The druids were right. The world survived.", next = "BACK", reply = "Yes. I hold to that, on most nights.", fx = { align = { order = 1 } } },
        { text = "Your sisters were right. Waiting cost too much.", next = "BACK", reply = "Perhaps. Their grief is as true as the druids' wisdom.", fx = { align = { order = -1 } } },
      },
    },
    yafraid = {
      lines = {
        { id = "yelderm_yafraid_d", text = "No, child, for there is little left here that can harm a spirit. But I am sad, and the sadness is heavier than fear. Every spirit I meet here asks me why no one came to help them." },
        { id = "yelderm_yafraid_v0", when = { race = "NightElf" }, text = "No, sister. There is little left here that can harm a spirit. But I am sad. Every spirit I meet asks me why no one came, and I have no answer." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },
  topics = {
    hyjal = { { id = "yelderm_tp_hyjal", text = "Hyjal is sacred to my people. We defended it against the Legion, at great cost." } },
    plague = { { id = "yelderm_tp_plague", text = "The plague is a wound in the world itself. Elune will heal it, slowly." } },

    background = { { id = "tp_bg", text = "An elder of the Kaldorei, sent where the ancestors willed. This year, they willed here." } },
    _none = { { id = "tp_none", text = "The ancestors have not told me that, child, and I would not guess." } },
  },
}

---------------------------------------------------------------------------
-- Elder Moonstrike: a kaldorei ancestor honoured at the Lunar Festival, whose
-- spirit waits at the doors of Scholomance.
---------------------------------------------------------------------------
P:NPC {
  key = "wpl_elder_moonstrike", id = 15594, name = "Elder Moonstrike", gender = "female",
  role = "questgiver", tier = "quest",
  temper = { "calm", "sorrowful" }, values = { "tradition", "memory" },
  notices = { "race", "class" },
  impression = {
    first = "The shade of an old night elf woman glows softly in the dark at Scholomance's doors, untouched by the foulness around her.",
    third = "{name} paid respects to Elder Moonstrike of the Lunar Festival, at the gates of Scholomance.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return to an old spirit's vigil, and the dark of this place recedes a little. Ishnu-alah, friend; I am glad of you." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You return. I will keep the festival's courtesy, traveller, though I sense little honour in you today." },
    { id = "g_default", text = "Ishnu-alah, traveller. Few come to this place with honour in their hearts, so I am glad of you." },
    { id = "g_festival", when = { holiday = "lunar" }, text = "The Lunar Festival has come again, and you have found me even here. The ancestors are pleased." },
    { id = "g_back", when = { metBefore = true }, text = "You return to an old spirit's vigil. Sit a while; the dark here does not touch us." },
  },
  notice = {
    { id = "n_nelf", cat = "race", when = { race = "NightElf" }, text = "A child of my own people, so far from the forests. Elune walks with you even here, little one." },
    { id = "n_priest", cat = "class", when = { class = "PRIEST" }, text = "You carry light in your hands, priest. This school was built to snuff such light out, so hold yours close." },
  },
  start = "hello",
  nodes = {
    x3_town = {
      lines = {
        { id = "x3_town_1", text = "Most of them do not, and I would not hurry them, though it grieves me to watch. When the Cult took the keep its shadow fell on the town as well, and so the guardsman walks his rounds and the children race their fountain, because the people simply went on being where they were." },
      },
      choices = {
        { text = "Could you lead them on, as an elder?", next = "x3_town2" },
        { text = "Some things are better left undisturbed. Something else, elder.", next = "BACK" },
      },
    },
    x3_town2 = {
      lines = {
        { id = "x3_town2_1", text = "I have tried, young one, but a spirit must want to be led, and they are waiting for something that will never come, a ferry or a supper bell. Perhaps when the school is broken and the shadow lifts, they will look up and see the moon again, and go." },
      },
      choices = {
        { text = "Then the school must fall. Let me ask of something else.", next = "BACK" },
        { text = "I'll remember them when I cross the square. Another question.", next = "BACK" },
      },
    },
    x3_gandling = {
      lines = {
        { id = "x3_gandling_1", text = "A man called Gandling, whom the students name Darkmaster, though I doubt he has been only a man for some time. He walks the halls at night as if he owned every soul in them, and I can feel the cold of him from all the way out here at the doors." },
      },
      choices = {
        { text = "Does he know you keep vigil here?", next = "x3_gandling2" },
        { text = "Elune's light outlasts any darkmaster, elder.", next = "BACK", when = { race = "NightElf" }, reply = "Always, little sister, but it must be carried in by someone. Remember that, if you ever pass those doors." },
        { text = "Then someone should cut him down. Something else.", next = "BACK" },
      },
    },
    x3_gandling2 = {
      lines = {
        { id = "x3_gandling2_1", text = "He knows, and it amuses him, I think, an old elf woman glowing on his doorstep like a forgotten lantern. But amusement is a kind of attention, and while he spends a little of it on me, he spends a little less on the children behind the windows." },
      },
      choices = {
        { text = "A quiet sort of battle. Something else, elder.", next = "BACK" },
        { text = "Elune keep your light, elder.", next = "END" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Moonstrike, and I am one of the elders the festival remembers. My spirit keeps watch at Scholomance, where the Cult of the Damned teaches its students to raise the dead." },
        { id = "h_q", when = { questActive = TODO_QUEST("Moonstrike the Elder") }, text = "A long and dangerous way to honour the elders, and you walked it. Take this coin of ancestry, and remember me kindly." },
      },
      again = { { id = "h_again", text = "Gently, young one; the dead behind these doors do not sleep." } },
      choices = {
        { text = "What holds your spirit here, of all places?", next = "why" },
        { text = "What is the Lunar Festival?", next = "festival" },
        { text = "What happens inside Scholomance?", next = "school" },
        { text = "A priest of the Light can't abide that school.", next = "priest", when = { class = "PRIEST" } },
        { text = "What did you do in life?", next = "ylife" },
        { text = "Do you see the students inside?", next = "ystudents" },
        { text = "A night elf honours you, elder.", next = "BACK", when = { race = "NightElf" }, reply = "Ishnu-alah, child of the moon. It warms me to see one of my own here, even in this dark place." },
        { text = "How do you keep the dark from touching you?", next = "w9_dark" },
        { text = "The ghosts in the town below don't seem to know they're dead.", next = "x3_town" },
        { text = "Who rules the school, inside those doors?", next = "x3_gandling" },
        { text = "Elune-adore, Elder.", next = "END" },
      },
    },

    w9_dark = {
      lines = {
        { id = "w9_dark_d", text = "By remembering the moon, young one, every hour of every night, as I was taught as a novice in the temple. The foulness of this school presses at me like cold water, but Elune's light was in me before it, and it has older roots." },
        { id = "w9_dark_v1", when = { class = "PRIEST" }, text = "The way you would, priest: by holding to the light I was given and refusing to set it down. My goddess is Elune and yours is the Light, but this school's darkness presses at us both, and it finds no purchase on a heart that keeps its vigil." },
      },
      choices = {
        { text = "Does it ever get through?", next = "w9_dark2" },
        { text = "Could the students learn that?", next = "sa_students" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    sa_students = {
      lines = { { id = "sa_students_d", text = "Some of them might, young one, if anyone in that school still wished to be taught such things. The students I see have already chosen their teachers, and the moon is not among them." } },
      choices = { { text = "I understand. Something else, Elder.", next = "BACK" } },
    },
    w9_dark2 = {
      lines = { { id = "w9_dark2_d", text = "Once, in the first year, when I heard a child weeping beyond those doors and could not go to it. That was the closest the dark came, for grief opens doors that fear does not, and I learned to grieve with my eyes on the sky." } },
      choices = {
        { text = "You bear a heavy vigil.", next = "BACK", reply = "Lighter for being shared, even for a moment." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    why = {
      lines = { { id = "wh_default", text = "While I keep vigil, the necromancers cannot claim that every soul here belongs to them. I would have one voice in this place speak of the dead as people, not as tools." } },
      choices = {
        { text = "That is a noble vigil.", next = "BACK", reply = "Only a quiet one. But I am grateful you see it so.", fx = { affinity = 1 } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    festival = {
      lines = { { id = "fe_default", text = "The druids remember the night Omen was defeated at Moonglade, and all the peoples are asked to honour their elders. In the festival season, those who seek us out are given coins of ancestry, so the memory is passed on." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    barov = {
      lines = { { id = "ba_default", text = "Lord Alexei Barov and his kin, nobles of Lordaeron who gave their keep at Caer Darrow to the Cult for the promise of unlife. Two of his children squabble over his lands still, one among the Forsaken and one at Chillwind Camp, as if anything were left to inherit." } },
      choices = {
        { text = "And the Barovs themselves?", next = "barovs2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    barovs2 = {
      lines = { { id = "b2_default", text = "They walk the school's halls as servants of the Cult, bound to the bargain they made. Greed is a chain, young one, and it does not unlock at death." } },
      choices = { { text = "A grim lesson. Something else.", next = "BACK" } },
    },
    priest = {
      lines = { { id = "pr_default", text = "Nor can I, though my goddess is Elune and yours is the Light. They twist the line between life and death, and every healer who walks near that place feels it like a wound." } },
      choices = { { text = "Then I will mend what I can. Something else.", next = "BACK" } },
    },
    school = {
      lines = { { id = "sc_default", text = "The Barov family gave their own keep to the Cult, and the Cult made it a school of death. The students practise on the living and the dead alike. I hear them at night, and I grieve." } },
      choices = {
        { text = "It should be burned to the ground.", next = "BACK", reply = "Fire cleanses, but it does not remember. Take care what you burn.", fx = { align = { light = 1 } } },
        { text = "Knowledge is knowledge, even dark knowledge.", next = "BACK", reply = "So said the Highborne, once. I remember how that ended.", fx = { align = { light = -1 } } },
        { text = "Who are the Barovs?", next = "barov" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  
    ylife = {
      lines = {
        { id = "yelderm_ylife_d", text = "In Ashenvale I served as a priestess of Elune and a teacher of young healers. I trained hundreds over the centuries. I keep vigil at a school of death because I could not bear to watch another school go unwatched." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ystudents = {
      lines = {
        { id = "yelderm_ystudents_d", text = "Young humans, mostly, who came to learn power and stayed to become something else. Some of them weep at night, behind the windows. I hear them. I cannot help them, but I can listen." },
      },
      choices = {
        { text = "Can any of them be saved?", next = "ysaved" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ysaved = {
      lines = {
        { id = "yelderm_ysaved_d", text = "Some, perhaps, if they were taken out before the Cult finished its work. The Argent Dawn says every student is lost. I say a weeping child is not yet lost, though I do not know how to reach them." },
      },
      choices = {
        { text = "Save the weeping ones. They're not lost yet.", next = "BACK", reply = "Watch their eyes, then, and go carefully. The lost ones do not weep.", fx = { align = { light = 1 } } },
        { text = "The Dawn is right. Better to purge it all.", next = "BACK", reply = "Perhaps. But I will keep listening, just in case.", fx = { align = { light = -1 } } },
      },
    },
  },
  topics = {
    scholomance = { { id = "yelderm_tp_scholomance", text = "Scholomance is a school of death. The Cult teaches necromancy there, and the dead walk its halls." } },
    elune = { { id = "yelderm_tp_elune", text = "Elune watches over even this place, though her light is very faint here." } },
  },
}

-- Jeziba
P:NPC {
  key = "wpl_jeziba", id = TODO_NPC("Jeziba"), name = "Jeziba",
  race = "HighElf", gender = "male", bible = "bibles/westernplaguelands.md", role = "scholar", tier = "quest",
  communities = {}, temper = { "patient", "exacting" }, values = { "wisdom", "courage" },
  notices = { "class", "craft" },
  impression = {
    first = "He watches the reader more closely than the page.",
    third = "{name} met Jeziba beside the Catalogue of the Wayward in Andorhal.",
  },
  greetings = {
    { id = "g_default", text = "Take a moment for your eyes to settle. The hand grows very small toward the bottom of the page." },
    { id = "g_back", when = { metBefore = true }, text = "Has a passage troubled you enough to bring you back?" },
  },
  notice = {
    { id = "n_class", cat = "class", when = { class = "MAGE" }, text = "A mage often begins by trying to decipher the symbols. Consider the spaces the scribe left between them." },
    { id = "n_craft", cat = "craft", when = { profession = "Blacksmithing" }, text = "A smith will recognise some of the marks here. A curious place to find the language of the forge, is it not?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "hello_default", text = "I am Jeziba. Many have come through Andorhal in search of a book. Very few have sat down to read once they learned what the reading might cost." },
        { id = "hello_haleh", when = { questActive = TODO_QUEST("Wrath of the Blue Flight") }, tags = { "news" }, text = "If Haleh has sent you to Andorhal, you have come far indeed. Let us see what use you can make of the trust of the blue flight." },
        { id = "hello_book", when = { questActive = TODO_QUEST("Catalogue of the Wayward") }, tags = { "news" }, text = "The Catalogue lies ready for you. Read it for yourself, even where the signs escape you. I should like to know where your hand stops turning the pages." },
      },
      again = {
        { id = "h_again1", text = "You may keep your place with a finger." },
        { id = "h_again2", text = "We have time for another question." },
      },
      choices = {
        { text = "What can reading a book cost me?", next = "cost" },
        { text = "How do you know Haleh?", next = "flight" },
        { text = "Someone has written in the margin.", next = "margin" },
        { text = "I know that mark from the forge.", next = "smith", when = { profession = "Blacksmithing" } },
        { text = "I'll leave you to your reading.", next = "END" },
      },
    },
    cost = {
      big = true,
      lines = { { id = "cost_default", text = "Once you know what is happening under Blackrock Mountain, you must decide what to do with the knowledge. Would you have preferred to pass by this door in ignorance?" } },
      choices = {
        { text = "I'd rather know, even if I have to go back there.", next = "BACK", reply = "Then read slowly. The mountain will demand a good deal more of you than haste.", fx = { align = { honor = 1 } } },
        { text = "I'd sooner leave that burden to the dragons.", next = "BACK", reply = "A reasonable wish. It was a small dragon that bore it first.", fx = { align = { honor = -1 } } },
        { text = "I'd like to read before I answer.", next = "BACK" },
      },
    },
    flight = {
      lines = { { id = "flight_default", text = "I have the good fortune to be useful to her. Where the blue flight has difficulty reaching, a mortal with a book may sometimes go quite unremarked." } },
      choices = {
        { text = "Even here in Andorhal?", next = "inn" },
        { text = "I won't pry into her affairs.", next = "BACK" },
      },
    },
    inn = {
      lines = { { id = "inn_default", text = "Especially here. The dead have little interest in an innkeeper's accounts, and a closed book looks much like a ledger from the street." } },
      choices = {
        { text = "I'll keep my voice down.", next = "BACK" },
      },
    },
    margin = {
      lines = { { id = "margin_default", text = "A reader long ago marked every passage he meant to return to. See how fresh the ink looks on the last page he reached." } },
      choices = {
        { text = "I'll be careful with the pages.", next = "BACK" },
      },
    },
    smith = {
      lines = { { id = "smith_default", text = "Then you have an advantage over the scholars. You know the difference between drawing a perfect curve and persuading metal to keep it under a blow." } },
      choices = {
        { text = "I'd want to see the work tested.", next = "BACK" },
      },
    },
  },
  topics = {
    nefarian = { { id = "tp_nefarian", text = "He has set himself to combine powers that even their keepers do not entirely understand. The cost falls first on the young." } },
    _none = { { id = "tp__none", text = "I should need a different volume to give you a trustworthy answer." } },
  },
}

-- The Scourge Cauldron
P:NPC {
  key = "road_the_scourge_cauldron", id = TODO_NPC("The Scourge Cauldron"), name = "The Scourge Cauldron",
  role = "quiet", tier = "service",
  nonverbal = true,
  impression = {
    first = "A greasy film coats the nearest leaves.",
    third = "{name} paused beside The Scourge Cauldron.",
  },
  greetings = {
    { id = "g_first", text = "*A bubble breaks on the surface of the Scourge cauldron.*" },
    { id = "g_back", when = { metBefore = true }, text = "*You recognise the markings.*" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "*A bubble breaks on the surface of the Scourge cauldron. The wind pushes the vapour out across the field.*" },
        { id = "h_return", when = { metBefore = true }, text = "*A fresh plume of vapour rolls down the side of the cauldron.*" },
      },
      again = { { id = "h_again", text = "*You draw back for a better view.*" }, { id = "h_more", text = "*There is more to see.*" } },
      choices = {
        { text = "I move upwind.", next = "detail" },
        { text = "I inspect the fittings from a distance.", next = "place" },
        { text = "I step away.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "*The air clears a little. A dark line of residue marks the path the vapour takes through the crops.*" } },
      choices = {
        { text = "I look again.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "*A heavy lock holds the mechanism in place. The metal around the keyhole has been rubbed bright.*" } },
      choices = {
        { text = "I step back a little.", next = "BACK" },
        { text = "I step away.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "*Nothing here sheds light on that.*" } } },
}

-- Lord Tirion Fordring — In Dreams
P:NPC {
  key = "road_lord_tirion_fordring", id = TODO_NPC("Lord Tirion Fordring"), name = "Lord Tirion Fordring",
  title = "Order of the Silver Hand", role = "noble", tier = "quest",
  impression = {
    first = "His hand trembles against his son's armour.",
    third = "{name} spoke with Lord Tirion Fordring.",
  },
  greetings = {
    { id = "g_first", text = "Give me a moment here with Taelan." },
    { id = "g_back", when = { metBefore = true }, text = "I remember you. Come a little closer." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Give me a moment here with Taelan. I have spent years choosing what to say to my son and now every word seems small." },
        { id = "h_return", when = { metBefore = true }, text = "Stay with me a little longer, if you can spare the time. It helps to speak of him." },
      },
      again = { { id = "h_again", text = "There's time yet." }, { id = "h_more", text = "What would you know?" } },
      choices = {
        { text = "Did he know you were coming?", next = "detail" },
        { text = "What will you do now?", next = "place" },
        { text = "What should I tell his friends?", next = "story" },
        { text = "How do we serve the Light after this?", next = "closer", when = { class = "PALADIN" } },
        { text = "I'll take my leave.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "I hoped to tell him myself. A father can be very foolish about the time he thinks he has left." } },
      choices = {
        { text = "What would you have said?", next = "more" },
        { text = "I had another question.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "There are others who still believe in the good my son sought. I have been absent from their company too long." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "Tell them he found the courage to turn from a lie even when everyone around him called it truth." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "That I was proud of him. I should have found a way to say it long ago." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "Stand beside the next soul who tries to turn back. No one should have to make that walk alone." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I have no answer to give you." } } },
}
