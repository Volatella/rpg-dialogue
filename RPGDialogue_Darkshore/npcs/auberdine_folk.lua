-- Auberdine, the folk we had missed: Archaeologist Hollee (Explorers' League), Gershala Nightwhisper
-- (the corrupt brain stems), Sentinel Selarin (Raene's runner, Trek to Ashenvale), Thamarian (the docks),
-- Kurdram Stonehammer (mining trainer) and Jenna Lemkenilli (engineering trainer).
-- Classic Auberdine only. Voice: bibles/auberdine_folk.md
local P = RPGDialogueAPI:Pack("rpgd.darkshore")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Archaeologist Hollee
---------------------------------------------------------------------------
P:NPC {
  key = "hollee", id = TODO_NPC("Archaeologist Hollee"), name = "Archaeologist Hollee",
  title = "Explorers' League",
  bible = "bibles/auberdine_folk.md", role = "questgiver", tier = "quest",
  communities = { "auberdine" }, temper = { "anxious", "chatty" }, values = { "curious", "loyal" },
  notices = { "race", "class" },

  impression = {
    first = "She worships Prospector Remtravel and is plainly terrified for him.",
    third = "{name} met Archaeologist Hollee in Auberdine, a dwarf of the Explorers' League who fled the golems at Remtravel's dig.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "It's you! Oh, thank the Titans, I've been jumping at every shadow since you left, and it's a relief to see a friendly face." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. I thought you might be a golem for a moment, and I'm not sure which I'd have preferred." },
    { id = "g_hello", text = "Oh! You're not a golem, thank the Titans. Sorry, I've been jumpy ever since the dig." },
    { id = "g_back", when = { ["not"] = { questDone = TODO_QUEST("The Absent Minded Prospector") }, metBefore = true }, text = "You've returned! Have you any word from the south? Please say you've word from the south." },
    { id = "g_done", when = { questDone = TODO_QUEST("The Absent Minded Prospector") },
      text = "You found him alive, and still digging, I'd wager. I could hug you, though I'd get mud on you." },
    { id = "g_dwarf", when = { race = "Dwarf" }, text = "A face from home! You've no idea how good it is to hear a proper accent among all these tall, quiet elves." },
  },

  notice = {
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "You've the look of a Bronzebeard about you. Were you ever at the academy in Ironforge, by any chance?" },
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "Good, you've a hunter's ears. Golems don't leave tracks you'd want to follow, but at least you'd hear them coming." },
  },

  start = "hello",
  nodes = {
    dd_ameth = {
      lines = {
        { id = "dda_default", text = "Everything! Ameth'Aran was a Highborne city, and the elves will barely talk about the Highborne, so every carved stone is a page of history nobody else will read to us. A curse and a fallen city, and a ghost or two by the sound of it, which is exactly what makes for good archaeology." },
      },
      choices = {
        { text = "The elves might not want strangers digging there.", next = "BACK", reply = "Oh, they don't. Tysha has told me so in very polite and very firm words. I only look, I promise, and I take nothing that's nailed down.", fx = { align = { order = 1 } } },
        { text = "History belongs to whoever is brave enough to dig.", next = "BACK", reply = "Ha! It's the League's motto in all but name! Don't say it in front of the Sentinels, though.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hb_bones = {
      lines = {
        { id = "hb_bones_l", narr = "Her eyes go bright, and she reaches for her notebook before she can stop herself.", text = "Sea creatures, or the bones of things big enough to be mistaken for giants, rolled up on the sand north of the village. The elves say the sea gave them up in grief, and the fisherfolk say something below is killing them. I say a beast that size doesn't die of grief, and I'd give my good trowel to measure one properly." },
      },
      choices = {
        { text = "What's killing them, do you think?", next = "hb_bo_cause" },
        { text = "Have you measured one yet?", next = "hb_bo_measure" },
        { text = "The elves asked folk to leave those bones alone. You should too.", next = "hb_bo_leave", fx = { align = { order = 1 } } },
        { text = "Bones on an open beach belong to whoever studies them.", next = "hb_bo_take", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hb_bo_cause = {
      lines = { { id = "hb_bo_cause_l", text = "I've never sailed a day in my life, but I've seen the bite marks, and they're not from any shark. Something with a jaw as wide as a cart has been hunting in the deep water, or else the poor creatures were sick before they ever came ashore. Either way, I'd not swim off Auberdine at night for all the gold in Ironforge." } },
      choices = {
        { text = "Then I'll keep to the shallows.", next = "BACK", reply = "Keep to the shore, more like, and keep your boots dry while you're at it.", fx = { affinity = 1 } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    hb_bo_measure = {
      lines = { { id = "hb_bo_measure_l", text = "Twice, with a knotted rope and a very patient elf child holding the other end. The skull alone is longer than my cousin's ore cart, and he's terribly proud of that cart. I've sent the figures to the League, though I doubt anyone in Ironforge will believe a word of it." } },
      choices = {
        { text = "I believe you. That's a remarkable find.", next = "BACK", reply = "Remarkable and smelly, aye, but mostly remarkable. Thank ye kindly.", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hb_bo_leave = {
      lines = { { id = "hb_bo_leave_l", text = "Aye, and I've done as they asked, mostly, which is to say I've looked and not touched. It's their shore and their grief, and I'm a guest here. Still, looking costs nothing, and a dwarf can look for a very long time." } },
      choices = {
        { text = "Looking is fair enough.", next = "BACK", reply = "That's all a good archaeologist does, if she's honest about it." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hb_bo_take = {
      lines = { { id = "hb_bo_take_l", narr = "She laughs, then glances guiltily toward the Sentinels' post.", text = "That's the sort of talk that gets a dwarf walked to the boat by a Sentinel with a very sharp glaive. I'd love a jawbone for the Hall of Explorers, I'll not lie to you. But I'd love to keep my welcome in Auberdine more." } },
      choices = {
        { text = "Then sketch it instead. That's the next best thing.", next = "BACK", reply = "I've already filled half a notebook, and the other half is waiting." },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_ameth", tags = { "news" }, when = { questDone = TODO_QUEST("The Fall of Ameth'Aran") }, text = "Sentinel Tysha says you read the tablets at Ameth'Aran for her, and I have been sick with envy ever since! I've written to Greywhisker in Darnassus, and he'll want to hear every word you remember." },
        { id = "h_default", key = true, when = { ["not"] = { questDone = TODO_QUEST("The Absent Minded Prospector") } },
          text = "Hollee, of the Explorers' League, at your service, or at anyone's service who can swing a pick at a golem. I left Prospector Remtravel at the dig to the south when the ground opened up, and I've not slept properly since." },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("The Absent Minded Prospector") },
          text = "Follow the coast road south and keep going until you see the tents. If the prospector is still alive, he'll be the one muttering at a rock and not looking at the golem behind him." },
        { id = "h_done", when = { questDone = TODO_QUEST("The Absent Minded Prospector") },
          text = "Master Greywhisker, who runs the League's office in Darnassus, will hear how you went looking for the prospector, I promise you that. I've written him three letters already, and two of them were mostly about you." },
        { id = "h_dwarf", when = { ["not"] = { questDone = TODO_QUEST("The Absent Minded Prospector") }, race = "Dwarf" },
          text = "Another dwarf, and so far from the mountain! I'm Hollee, of the League, and I'm in a spot of trouble, so I'll skip the pleasantries if you don't mind." },
        { id = "h_gnome", when = { race = "Gnome" },
          text = "A gnome! You'll understand golems better than I do, I expect. These ones came up out of the earth like they'd been waiting, and I'd very much like a clever head to tell me why." },
      },
      again = {
        { id = "h_again", text = "I've time, at least until someone brings news from the dig." },
        { id = "h_again2", text = "Talking keeps me from pacing the jetty." },
      },
      choices = {
        { text = "What do the tablets at Ameth'Aran mean to the League?", next = "dd_ameth", when = { questDone = TODO_QUEST("The Fall of Ameth'Aran") } },
        { text = "What do you make of the bones washed up on the beach?", next = "hb_bones" },
        { text = "What happened at the dig?", next = "dig" },
        { text = "Tell me about Prospector Remtravel.", next = "remtravel" },
        { text = "How does a dwarf end up in Darkshore?", next = "league" },
        { text = "What do the elves make of you?", next = "elves" },
        { text = "What were you digging for, exactly?", next = "society", when = { race = { "Dwarf", "Gnome" } } },
        { text = "He's alive, and he was muttering at a rock when I found him.", next = "found", when = { questDone = TODO_QUEST("The Absent Minded Prospector") } },
        { text = "Give Remtravel my regards, Hollee.", next = "END", when = { questDone = TODO_QUEST("The Absent Minded Prospector") } },
        { text = "I'll leave you to your worrying.", next = "END", when = { ["not"] = { questDone = TODO_QUEST("The Absent Minded Prospector") } } },
      },
    },

    dig = {
      lines = { { id = "dig_default", text = "We'd cleared a lovely bit of worked stone, older than any elf ruin on this coast, and then the ground shook and great stone golems pulled themselves up out of the earth. I ran for help, and the prospector simply turned the page in his notebook." },
        { id = "dig_active", when = { questActive = TODO_QUEST("The Absent Minded Prospector") }, text = "You're going there, so listen: the golems are slow, but they don't tire and they don't stop. Don't let them pin you against the cliff." } },
      choices = {
        { text = "You left him there alone?", next = "dig_left" },
        { text = "Golems that rise from the earth? That's not elven work.", next = "society" },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    dig_left = {
      lines = { { id = "dl_default", text = "I begged him to come, I did, and he told me to fetch more brushes while I was in town. I'm no fighter, and one more dead dwarf in that trench wouldn't have helped him a bit." } },
      choices = {
        { text = "You did right. Running for help took sense.", next = "BACK", reply = "Thank ye, that's what I keep tellin' myself, and it's nice to hear it from someone else. One more dead dwarf in a hole wouldn't help him.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "Running saves your skin. Don't dress it up.", next = "BACK", reply = "Aye, fair, and I'll not pretend I wasn't scared. But I came for help, didn't I, and here ye are.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    remtravel = {
      lines = { { id = "re_default", text = "At the academy in Ironforge everyone knew his name, and when Master Greywhisker sent me to work under him I nearly fainted. He's brilliant, the best mind in the League by a mile, but he could lose a boot while wearing it." } },
      choices = {
        { text = "Is he really that absent-minded?", next = "rem_absent" },
        { text = "Greywhisker sent you? From Darnassus?", next = "rem_grey" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    rem_absent = {
      lines = { { id = "ra_default", text = "He once dated a pot shard while standing in the cook fire, and he only noticed when his trousers did. If the golems ever get him, he'll go on describing the craftsmanship of the fist all the way down." } },
      choices = {
        { text = "Genius is worth a little danger.", next = "BACK", reply = "He'd say so himself, if he could stop talking about pots long enough. I'd still like him to keep his trousers.", fx = { align = { order = -1 } } },
        { text = "A leader who ignores danger gets his people killed.", next = "BACK", reply = "Aye, and that's what keeps me up at night. He's a genius, but he's a genius who forgets things, and the golems don't.", fx = { align = { order = 1 } } },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    rem_grey = {
      lines = { { id = "rg_default", text = "He keeps the League's office in Darnassus, if you can call a corner of the elves' city an office. He reads every report we send, so if you ever go there, tell him Hollee's well and hasn't lost a single notebook." } },
      choices = { { text = "I'll pass it on.", next = "BACK", fx = { trait = { kind = 1 }, learn = { "explorers_league" } } } },
    },

    league = {
      lines = { { id = "le_default", text = "The League goes wherever there's old stone, and Darkshore is nothing but old stone with trees on it. King Magni wants to know where we all came from, and I suspect the answer's buried somewhere a long way from Ironforge." } },
      choices = {
        { text = "Where do you think dwarves came from?", next = "league_origin" },
        { text = "Digging up the past is a waste of good miners.", next = "league_waste" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    league_origin = {
      lines = { { id = "lo_default", text = "There are carvings in Uldaman that some say show the makers shaping us out of stone, and I'll not say more than that, because it's not my theory to spread. But I'd not be surprised to find the same hands at work here." } },
      choices = {
        { text = "Then I hope you find the answer.", next = "BACK", fx = { trait = { curious = 1 } } },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    league_waste = {
      lines = { { id = "lw_default", text = "Miners never wonder why the oldest halls under Ironforge are cut so straight. You can mine iron anywhere, but you only get one chance to find out who you are." } },
      choices = {
        { text = "The past should be remembered. Keep digging.", next = "BACK", reply = "Aye, and I will, whatever my father says. The past has more to tell us than he knows.", fx = { align = { order = 1 } } },
        { text = "The past is dead. Leave it buried.", next = "BACK", reply = "Ye sound like my father, and he's wrong, and so are ye, if ye don't mind me saying. There's a golem down at the dig that would argue the point.", fx = { align = { order = -1 } } },
      },
    },

    elves = {
      lines = { { id = "el_default", text = "They're polite, in the way a mountain is polite, and they look at our trenches the way you'd look at a muddy boot on a clean floor. Gwennyth's been kind, though, and the innkeeper keeps a stool low enough for me now." } },
      choices = {
        { text = "Do they mind you digging up their ruins?", next = "elves_mind" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    elves_mind = {
      lines = { { id = "em_default", text = "We don't touch the elf ruins, that was the bargain, and the dig is on older ground besides. Even so, a Sentinel comes by the camp now and then and counts our shovels, as if we'd steal a hillside." } },
      choices = {
        { text = "Their land, their rules. They're right to watch.", next = "BACK", reply = "Aye, and I don't begrudge them. A Sentinel with a bow by the camp keeps the golems honest, too.", fx = { align = { light = 1 } } },
        { text = "Nobody owns the past. Dig where you please.", next = "BACK", reply = "The League says so, but the Sentinels say otherwise, and they've the arrows. I'll stick to the bargain.", fx = { align = { light = -1 } } },
      },
    },

    society = {
      lines = { { id = "so_default", text = "Worked stone, cut by someone with a fine eye for an angle, under the roots of trees older than Auberdine. The prospector thinks there was a great society here before the elves, and the golems coming up out of it rather proves him right." } },
      choices = {
        { text = "The same makers as Uldaman's, you think?", next = "league_origin" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    found = {
      lines = { { id = "fo_default", text = "Muttering at rocks! That's him, that's exactly him, and I don't know whether to laugh or cry. Did he ask after me at all, or only after his brushes?" } },
      choices = {
        { text = "He asked after you first.", next = "found_kind", fx = { affinity = 1 } },
        { text = "Mostly the brushes, I'm afraid.", next = "found_true" },
      },
    },
    found_kind = {
      lines = { { id = "fk_default", text = "You're a kind liar, and I'll take it gladly. I'll go back down with the next caravan, golems or no golems, because he'd lose every page to the damp without me." } },
      choices = { { text = "Let's speak of something else, then.", next = "BACK" } },
    },
    found_true = {
      lines = { { id = "ft_default", text = "He would, the old goat. Well, I'll bring him his brushes and a stern word, and he'll listen to neither, and we'll get on with it." } },
      choices = { { text = "Can we turn to something else, then?", next = "BACK" } },
    },
  },
}

---------------------------------------------------------------------------
-- Gershala Nightwhisper
---------------------------------------------------------------------------
P:NPC {
  key = "gershala", id = TODO_NPC("Gershala Nightwhisper"), name = "Gershala Nightwhisper",
  bible = "bibles/auberdine_folk.md", role = "questgiver", tier = "quest",
  communities = { "auberdine" }, temper = { "grim", "precise" }, values = { "curious", "careful" },
  notices = { "fel", "class" },

  impression = {
    first = "He asks for satyr and naga brain stems as calmly as ink.",
    third = "{name} met Gershala Nightwhisper in Auberdine, a night elf scholar studying how magic twisted the satyr and the naga.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ishnu-alah, friend. You've returned, and I'm glad of it; sit, mind the jars, and tell me what you've found." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You've returned. Mind the jars, and be brief, if you would; I have a great deal of work to do." },
    { id = "g_hello", text = "Ishnu-alah. You have the look of someone who travels far, and I have need of such a person." },
    { id = "g_back", when = { metBefore = true }, text = "You've returned. Sit, if you like, but mind the jars." },
    { id = "g_argos", when = { questDone = TODO_QUEST("The Corruption Abroad") },
      text = "My brother sent you across the sea to me, and you came. Argos chooses his messengers well, for all his faults." },
    { id = "g_kal", when = { race = "NightElf" }, text = "Ishnu-alah. Sit, if you like, but keep your hands away from the jars, kin of mine, for some of them were kaldorei once too." },
  },

  notice = {
    { id = "n_lock", cat = "fel", when = { class = "WARLOCK" },
      text = "You carry the smell of the Nether on you, stranger. I would study you as well, if I thought you'd stand still for it." },
    { id = "n_mage", cat = "class", when = { class = "MAGE" },
      text = "You're a mage, so you know how easily the arcane gets into the blood, and how hard it is to get out again." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "visit_first", key = true, priority = 34, when = { metBefore = false,
          ["not"] = { any = { { questActive = TODO_QUEST("Researching the Corruption") }, { questDone = TODO_QUEST("Researching the Corruption") } } } },
          text = "When a satyr looks at the forest, does he see what I see? I've spent years wondering how far the corruption goes." },
        { id = "visit_curious", tags = { "news" }, once = true, priority = 35,
          when = { questReady = TODO_QUEST("Researching the Corruption"), npcFlagBefore = "gershala_intro_curious", ["not"] = { npcFlag = "gershala_report" } },
          text = "Set the samples here by my sketches. We'll start by comparing the nerves." },
        { id = "visit_skeptical", tags = { "news" }, once = true, priority = 35,
          when = { questReady = TODO_QUEST("Researching the Corruption"), npcFlagBefore = "gershala_intro_skeptical", ["not"] = { npcFlag = "gershala_report" } },
          text = "You've brought me something I can examine after all. I trust it gave you less trouble than a conversation with a satyr." },
        { id = "visit_ready", priority = 25, when = { questReady = TODO_QUEST("Researching the Corruption"), ["not"] = { npcFlag = "gershala_report" } },
          text = "You're carrying something from Blackfathom Deeps. Have you brought the samples I need?" },
        { id = "h_default", key = true,
          text = "I am Gershala Nightwhisper, and I study what magic makes of those who drink too deeply of it. The satyr were once kaldorei, and the naga were once Highborne, and I want to know what road led them there before someone else walks it." },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("Researching the Corruption"), ["not"] = { questReady = TODO_QUEST("Researching the Corruption") } },
          text = "The satyr and naga both haunt Blackfathom Deeps on the Ashenvale coast, which is a long road and a dark one. Bring me eight brain stems, and keep them out of the sun if you can." },
        { id = "h_done", when = { questDone = TODO_QUEST("Researching the Corruption") },
          text = "The stems you brought have told me much, and none of it comforting. The change begins in the mind long before it reaches the body, and the ones it happens to rarely notice." },
        { id = "h_lock", when = { class = "WARLOCK" },
          text = "You've come to the one elf in Auberdine who studies what fel magic does to a people, and you smell of it. Either you're very brave or you haven't understood my work yet." },
        { id = "h_human", when = { race = "Human" },
          text = "Ishnu-alah, human. Your kingdoms lived beside the high elves for a long time, so perhaps you've seen what their hunger for magic does to them." },
      },
      again = {
        { id = "h_again", text = "The jars keep, and so do I." },
        { id = "h_again2", text = "Questions are cheaper than brain stems." },
      },
      choices = {
        { text = "Is there a way to find out?", next = "BACK", paged = true,
          when = { metBefore = false, heardLine = "gershala.visit_first", ["not"] = { npcFlag = "gershala_intro" } },
          reply = "I'd like to examine eight corrupted brain stems from Blackfathom Deeps. A change in the nerves might tell us where to look next.",
          fx = { trait = { curious = 1 }, npcFlag = { set = { "gershala_intro", "gershala_intro_curious" } } } },
        { text = "Wouldn't it be easier to ask a satyr?", next = "BACK", paged = true,
          when = { metBefore = false, heardLine = "gershala.visit_first", ["not"] = { npcFlag = "gershala_intro" } },
          reply = "Easier, perhaps. I'd still want something from Blackfathom Deeps that I could examine for myself.",
          fx = { trait = { skeptical = 1 }, npcFlag = { set = { "gershala_intro", "gershala_intro_skeptical" } } } },
        { text = "I brought eight brain stems. What will you look for first?", next = "BACK", paged = true,
          when = { questReady = TODO_QUEST("Researching the Corruption"), ["not"] = { npcFlag = "gershala_report" } },
          reply = "Any trace of corruption in the same place on all eight. Even a spot the size of a pin would be worth finding.",
          fx = { trait = { curious = 1 }, npcFlag = "gershala_report" } },
        { text = "Here they are. What if they look perfectly ordinary?", next = "BACK", paged = true,
          when = { questReady = TODO_QUEST("Researching the Corruption"), ["not"] = { npcFlag = "gershala_report" } },
          reply = "Then I'll have to question an idea I've grown rather fond of. It would do me good.",
          fx = { trait = { skeptical = 1 }, npcFlag = "gershala_report" } },
        { text = "Brain stems? What do you hope to find?", next = "stems" },
        { text = "Who do you fear will go the same way?", next = "fear" },
        { text = "Have you any family nearby?", next = "argos" },
        { text = "What does the change look like, at the start?", next = "change", when = { questDone = TODO_QUEST("Researching the Corruption") } },
        { text = "Power is a tool. It only twists the weak.", next = "xlock", when = { class = "WARLOCK" } },
        { text = "You think the satyrs began as Highborne.", next = "kal_highborne", when = { race = "NightElf" } },
        { text = "And the naga on our coast? Were they ours too?", next = "kal_naga", when = { race = "NightElf" } },
        { text = "The beasts I hunt near Blackfathom are changing too.", next = "hnt_change", when = { class = "HUNTER" } },
        { text = "The Alliance is full of mages. Does that trouble you?", next = "mages" },
        { text = "I'm a mage. Do you see horns on me already?", next = "xmage", when = { class = "MAGE" } },
        { text = "Your brother lives among humans. Does he share your fears?", next = "argos_fears", when = { heardLine = "gershala.ar_default" } },
        { text = "I'll go.", next = "END" },
      },
    },

    stems = {
      lines = { { id = "st_default", text = "Behind the eyes, that is where the change in the satyr began; the body only followed after. The naga of the Deeps and the satyr in Ashenvale were twisted by different hands, ten thousand years apart, and I want to see whether both bear the same marks." } },
      choices = {
        { text = "That's grim work.", next = "stems_grim" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    stems_grim = {
      lines = { { id = "sg_default", text = "Grim enough that I sleep poorly because of it. But someone in Auberdine must look closely at the ugly things, or one day they'll be at our gates and we'll have no idea what they once were." } },
      choices = {
        { text = "Knowing the enemy is worth any cost.", next = "BACK", reply = "I would pay it again. But I sleep poorly for it.", fx = { align = { light = -1 } } },
        { text = "Some knowledge stains whoever gathers it. Be careful.", next = "BACK", reply = "I know, and I am careful, as careful as anyone can be. That is why I sleep so poorly.", fx = { align = { light = 1 } } },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },

    fear = {
      lines = { { id = "fe_default", text = "The high elves of Quel'Thalas, or what's left of them since the Scourge burned their land. I hear the survivors call themselves blood elves now, and that they're hungry for magic in a way that sounds very familiar to an old kaldorei." } },
      choices = {
        { text = "They're our cousins. You can't know they'll fall.", next = "fear_cousins" },
        { text = "Why would you care what happens to them?", next = "fear_care" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    fear_cousins = {
      lines = { { id = "fc_default", text = "I don't know it, and that is why I study rather than simply preach. But Azshara's court was full of clever, proud people who were certain they knew their own limits, and look at the sea where they used to live." } },
      choices = {
        { text = "Then warn them, before it's too late.", next = "BACK", reply = "I have tried, and they laugh, the way Azshara's court laughed. I will keep trying.", fx = { align = { light = 1 }, learn = { "highborne" } } },
        { text = "They made their choice. Let them pay for it.", next = "BACK", reply = "So will everyone near them. That is what frightens me.", fx = { align = { light = -1 }, learn = { "highborne" } } },
      },
    },
    fear_care = {
      lines = { { id = "fca_default", text = "We sank a continent learning that lesson, my people. I would rather understand a danger than fight it, and Azeroth cannot afford another race of monsters." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK", fx = { learn = { "queen_azshara" } } } },
    },

    argos = {
      lines = { { id = "ar_default", key = true, text = "My brother Argos went to Stormwind to find help among the humans, because he says the adventurers there will go anywhere for the right word. He was always the one who talked and I was always the one who read." } },
      choices = {
        { text = "Do you miss him?", next = "argos_miss" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    argos_miss = {
      lines = { { id = "am_default", text = "We've lived apart for longer than your grandparents were alive, so I suppose I've had time to get used to it. But his letters smell of chimney smoke and human cooking now, and I find I read them twice." } },
      choices = { { text = "Let's speak of something else, then.", next = "BACK", fx = { trait = { kind = 1 } } } },
    },

    change = {
      lines = { { id = "ch_default", text = "Pride, first, and a growing certainty that rules are for lesser minds, and then a hunger that nothing seems to feed. By the time horns grow or tails form, the one who's changing has stopped thinking of it as a change at all." } },
      choices = {
        { text = "That could describe half the scholars I know.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    -- Kaldorei factions: Gershala distrusts the arcane in the Alliance and the quel'dorei who carry it.
    mages = {
      lines = {
        { id = "ma_default", key = true,
          text = "It troubles me more than I say aloud in Auberdine. The humans of Dalaran learned their arts from the high elves, and the high elves are the children of Highborne exiles who sailed away rather than give up the Well's magic, so every mage in the Alliance drinks, at some remove, from the cup that sank Zin-Azshari.",
          fx = { learn = { "highborne" } } },
      },
      choices = {
        { text = "Magic is a tool. It's the hand that matters.", next = "BACK", reply = "Azshara's court said that nearly word for word, and theirs were very fine hands. I would sooner the tool were put down.", fx = { align = { order = -1 }, opinion = { arcane = "tool" } } },
        { text = "Then the Alliance should keep its mages on a short leash.", next = "BACK", reply = "Dalaran would never stand for it, and Darnassus hasn't the voice to insist. Still, I'd be glad to hear someone say it in Stormwind.", fx = { align = { order = 1 }, opinion = { arcane = "distrust" } } },
        { text = "The quel'dorei are our cousins. Why fear them?", next = "quel" },
      },
    },
    quel = {
      lines = {
        { id = "qu_default", text = "Their ancestors? I know exactly who they were. Malfurion's people sent the last Highborne across the sea rather than let them build another Well, and they built one anyway in Quel'Thalas. Now the Scourge has taken it from them, and I hear the survivors are starving for magic like drunkards for wine." },
        { id = "qu_mage", when = { class = "MAGE" },
          text = "Their ancestors taught yours, and I know what they were. Malfurion's people exiled the last Highborne rather than let them build another Well, they built one anyway in Quel'Thalas, and now that the Scourge has taken it, the survivors starve for magic like drunkards for wine." },
      },
      choices = {
        { text = "Exile was cruel. Perhaps we made them what they are.", next = "BACK", reply = "Perhaps we did, and I've lost sleep over it more than once. But I would sooner be cruel once than drown twice.", fx = { align = { light = 1 } } },
        { text = "They chose magic over their people. Let them live with it.", next = "BACK", reply = "They chose it, and I fear they'll keep choosing it. So I read their history as a warning and not as a grievance.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    argos_fears = {
      lines = {
        { id = "af2_default", text = "Not in the least. We argue about it in every letter. Argos says the Alliance is the only reason Darnassus has a voice beyond its own shores, but he lives a short walk from the Mage Quarter in Stormwind, and he writes that the air there tastes of copper as though that were charming." },
      },
      choices = {
        { text = "Argos is right. Darnassus needs the Alliance.", next = "BACK", reply = "Needs it, yes, the way a wounded man needs a surgeon, and I'd still count the knives. Tell him I said so, if you pass him.", fx = { align = { honor = 1 }, opinion = { alliance = "useful" } } },
        { text = "You're right to worry. Copper today, horns tomorrow.", next = "BACK", reply = "That's blunter than I would put it, but not wrong. The change always begins as a pleasant taste.", fx = { align = { honor = -1 }, opinion = { alliance = "distrust" } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xmage = {
      lines = {
        { id = "xm_default", text = "Not horns, no, only the way you glanced at my lamp just now, as if you were weighing how much power was in the flame. That glance is where it starts, and I'd ask you to notice yourself doing it." },
      },
      choices = {
        { text = "Fair warning. I'll mind my glances.", next = "BACK", reply = "Wiser than half of Dalaran already. Come back in ten years and let me look at you again.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "I control my power. That's what study is for.", next = "BACK", reply = "Every one of Azshara's court studied, and harder than you ever will. Control is the first thing it takes from you, and you never feel it go.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    xlock = {
      lines = { { id = "xl_default", text = "Every satyr in Ashenvale once believed the same thing, stranger, and they were not weak; they were the finest minds of their age. I'd take more care with that belief than you're taking now." } },
      choices = {
        { text = "I'll master it. It will never master me.", next = "BACK", reply = "So did they, every one of them. I hope you are the first to succeed.", fx = { align = { light = -1 } } },
        { text = "You may be right. I'll keep watch on myself.", next = "BACK", reply = "Few who carry it would say so. Watch closely, and come back if you need help.", fx = { align = { light = 1 } } },
      },
    },
    kal_highborne = {
      big = true,
      lines = { { id = "kh_d", text = "I do not think it, I know it; the old texts are plain. Xavius, the Queen's own counsellor, was the first to take the horns as a gift from the Legion, and those of his followers who survived the Sundering wear them still in Ashenvale and Felwood, so every satyr you put down was once one of us." } },
      choices = {
        { text = "Then killing them is a kind of mercy.", next = "BACK", reply = "You've found the kindest way to say it, and I let my students say it. I am not sure I believe it, for nothing in my jars looks grateful.", fx = { align = { light = 1 } } },
        { text = "They chose the horns. I owe them nothing.", next = "BACK", reply = "Then keep that hardness, for you will need it in Felwood. I only ask that you remember they chose because they were hungry, and hunger is not so rare among us.", fx = { align = { light = -1 } } },
        { text = "Could it happen to us again?", next = "kal_again" },
      },
    },
    kal_again = {
      lines = { { id = "ka_d", text = "It is the only question I study. The change begins with wanting magic more than one wants anything else, and our people did not stop wanting it when the Well was lost, they only stopped admitting it, and some of the young ones in Darnassus speak of the arcane with a light in their eyes I do not like." } },
      choices = { { text = "I will watch for that light. Something else.", next = "BACK", fx = { trait = { cautious = 1 } } } },
    },
    kal_naga = {
      lines = { { id = "kn_d", text = "That is what I am trying to prove, and why the brain stems matter so. The sailors' tales say the Queen's court sank with Zin-Azshari and did not drown, and the naga of Blackfathom carry themselves like courtiers even with scales on their faces, so I think the sea kept what the Sundering took." } },
      choices = {
        { text = "Then Azshara herself might live.", next = "BACK", reply = "Do not say that in the temple, and do not say it loudly here. I have thought it, and I wish I had not.", fx = { trait = { curious = 1 } } },
        { text = "Let the sea keep them. Something else.", next = "BACK" },
      },
    },
    hnt_change = {
      lines = { { id = "hc_d", text = "Sadly, yes, because they drink the same water as the naga and the cultists. A hunter sees it first in the eyes and the coat, long before it shows in the temper, so if you take a beast near Blackfathom, watch it for a season before you trust it at your back." } },
      choices = { { text = "I'll watch my companion closely. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
  },
}

---------------------------------------------------------------------------
-- Sentinel Selarin
---------------------------------------------------------------------------
P:NPC {
  key = "selarin", id = TODO_NPC("Sentinel Selarin"), name = "Sentinel Selarin",
  bible = "bibles/auberdine_folk.md", role = "soldier", tier = "quest",
  communities = { "auberdine" }, temper = { "brisk", "steady" }, values = { "dutiful", "loyal" },
  notices = { "class", "race" },

  impression = {
    first = "She wants anyone strong enough to send down the road to Ashenvale.",
    third = "{name} met Sentinel Selarin in Auberdine, who serves Raene Wolfrunner of Astranaar and sends help south to her.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Elune guided you back, {class}, and you look stronger for the road. Good; I'm glad to see you've made it this far." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Still in Auberdine? The road to Astranaar isn't getting any shorter, and I'll not hold your hand along it." },
    { id = "g_hello", text = "Stand easy, {class}. The road south is long, but you look like you could walk it." },
    { id = "g_back", when = { metBefore = true }, text = "Still in Auberdine? The road to Astranaar isn't getting any shorter, friend." },
    { id = "g_done", when = { questDone = TODO_QUEST("Trek to Ashenvale") },
      text = "You found my mistress, then. Raene doesn't send word back often, but she sent word about you." },
  },

  notice = {
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "You carry a bow, I see. Raene will like you, because she's never trusted anyone who couldn't read a trail." },
    { id = "n_human", cat = "race", when = { race = "Human" },
      text = "You're a long way from Stormwind, human. Did the boat from Menethil treat you kindly?" },
  },

  start = "hello",
  nodes = {
    sl_dig = {
      lines = {
        { id = "sl_dig_d", narr = "Her gaze drifts north along the shore, toward the broken towers.", text = "The Explorers' League came with the first boats, and now there are dwarves with shovels in half the ruins of Darkshore. Some of what they dig up are things my people walked past every day for a thousand years, and some are things no one living should touch. I watch them pass the dock with their crates and wonder which kind they carry." },
      },
      choices = {
        { text = "What kind of things shouldn't be touched?", next = "sl_danger" },
        { text = "Do the dwarves ever ask your people for leave?", next = "sl_leave" },
        { text = "They should dig only with Darnassus's leave.", next = "sl_law", fx = { align = { order = 1 } } },
        { text = "Let them dig. Buried things teach no one anything.", next = "sl_free", fx = { align = { order = -1 } } },
        { text = "Let me ask you something else, Sentinel.", next = "BACK" },
      },
    },
    sl_danger = {
      lines = { { id = "sl_danger_d", text = "Highborne work, mostly, from before the Sundering, when my people were careless with magic. There are wards in some of those stones that still hum if you put your ear to them. The dwarves call them curiosities, and I call them a reason to keep a Sentinel on every dock." } },
      choices = {
        { text = "I'll keep my ear off the stones.", next = "BACK", reply = "Wise. Your ears will thank you, and so will I.", fx = { affinity = 1 } },
        { text = "I'd like to hear about something else.", next = "BACK" },
      },
    },
    sl_leave = {
      lines = { { id = "sl_leave_d", text = "One did, an old dwarf with his beard in braids, who came to me with his hat in his hands and asked whether the tower he wished to dig was a grave. I told him it was, and he left it alone, and I have thought better of dwarves ever since. The others ask Gershala, or no one at all." } },
      choices = {
        { text = "Courtesy goes a long way.", next = "BACK", reply = "It costs nothing, which is why so few people spend it." },
        { text = "Let's speak of something else.", next = "BACK" },
      },
    },
    sl_law = {
      lines = { { id = "sl_law_d", text = "That is the law, or it would be if anyone in Darnassus had thought to write it down before the boats came. I have sent word to the Temple twice, and I am told the matter is being considered, which in Darnassus may mean a century. Until then I watch, and I write down what leaves the shore." } },
      choices = {
        { text = "Someone has to keep the record.", next = "BACK", reply = "It falls to me, it seems, and I've had worse duties.", fx = { affinity = 1 } },
        { text = "I want to ask about something else.", next = "BACK" },
      },
    },
    sl_free = {
      lines = { { id = "sl_free_d", text = "Perhaps, though a buried thing harms no one either. The dwarves mean well, I think, and they brought us friends in a hard time. But my people buried some of those things on purpose, and I'd rather they stayed in the dark until we remember why." } },
      choices = {
        { text = "Fair. Not every lesson needs digging up.", next = "BACK", reply = "No. Some are best learned from the stories alone." },
        { text = "Let me ask another thing.", next = "BACK" },
      },
    },
    x5_ask = {
      lines = {
        { id = "x5_ask_default", text = "A {class} who could make it to Astranaar, if they're careful past the Blackwood camps. Tell me, have you fought furbolgs before, or will this be your first time?" },
      },
      choices = {
        { text = "I've fought them. They're strong.", next = "x5_ask2" },
        { text = "Not yet. I'm ready to learn.", next = "x5_ask2" },
      },
    },
    x5_ask2 = {
      lines = {
        { id = "x5_ask2_default", text = "You'll do. Keep to the road, don't stop at the Master's Glaive, and when you reach Astranaar, tell Raene I sent you." },
      },
      choices = {
        { text = "I'll tell her.", next = "BACK" },
        { text = "I'll remember. Another question, Sentinel.", next = "BACK" },
      },
    },
    x5_book = {
      lines = {
        { id = "x5_book_default", text = "Under my cloak I carry the names of every traveller I've sent south who would tell me their name. Some come back and I put a mark by them, and some don't, and I leave their names as they are." },
      },
      choices = {
        { text = "You never strike out the ones who don't return?", next = "x5_book2" },
      },
    },
    x5_book2 = {
      lines = {
        { id = "x5_book2_default", text = "I'd rather think they went on, some to Stonetalon or the Barrens and some home by sea. I don't know they're dead, only that they didn't come back this way." },
      },
      choices = {
        { text = "Hope is a kindness.", next = "BACK", reply = "It's the only one I can give them.", fx = { align = { light = 1 } } },
        { text = "Better to know the truth.", next = "BACK", reply = "Perhaps, but I don't, so I hope.", fx = { align = { light = -1 } } },
        { text = "Let me ask something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_raene", when = { questDone = TODO_QUEST("Raene's Cleansing") }, text = "Raene Wolfrunner writes from Astranaar that the {class} I sent south has been of real help to her. I am glad I pointed you down that road, and gladder still that you took it." },
        { id = "h_default", key = true,
          text = "I am Sentinel Selarin, and I serve Raene Wolfrunner of Astranaar. Ashenvale is bleeding, from the orcs' axes and from the corruption both, and my mistress needs every capable hand Auberdine can send her." },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("Trek to Ashenvale") },
          text = "Head south and keep to the road, and you'll come to Astranaar on its island in the lake. If you stray into the hills, the furbolgs will remind you why you shouldn't have." },
        { id = "h_low", when = { maxLevel = 15 },
          text = "You're green yet, and I'll not send you south until you've some more seasoning. Help the folk of Auberdine first, and come back to me when the bears and murlocs stop worrying you." },
        { id = "h_nelf", when = { race = "NightElf" },
          text = "{g:Brother|Sister} of the forest, well met. Ashenvale is our oldest home and it's burning at the edges, so if you've grown strong here, I'd ask you to take that strength south." },
      },
      again = {
        { id = "h_again", text = "I'm on watch, but I can talk and watch at once." },
        { id = "h_again2", text = "Let the road wait a moment longer." },
      },
      choices = {
        { text = "Who is Raene Wolfrunner?", next = "raene" },
        { text = "What do you make of the dwarves digging in the old ruins?", next = "sl_dig" },
        { text = "What's wrong in Ashenvale?", next = "ashen" },
        { text = "What's the road south like?", next = "road" },
        { text = "Shouldn't you be with her instead of here?", next = "post" },
        { text = "I've seen orcs in Ashenvale. They'll never leave.", next = "xorcs", when = { faction = "Alliance", minLevel = 18 } },
        { text = "Cultists in Darkshore, now. The Legion's servants never truly left.", next = "kal_cult", when = { race = "NightElf" } },
        { text = "What do you hear from the travellers you send south?", next = "w_hear" },
        { text = "You're judging me for the road south. What do you see?", next = "x5_ask" },
        { text = "Tell me about the book of names.", next = "x5_book" },
        { text = "I'm on my way.", next = "END" },
      },
    },

    raene = {
      lines = { { id = "ra_default", text = "The finest tracker I've ever served under, and the stubbornest, which in Ashenvale these days is the same thing. She keeps Astranaar's watch and knows every den and every trail between the lake and the Barrens." } },
      choices = {
        { text = "What's she like to serve?", next = "raene_serve" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    raene_serve = {
      lines = { { id = "rs_default", text = "Hard, and fair, and she never asks anything of us she hasn't done twice herself. She gave me this posting because she said I was the only one patient enough to stand on a dock for a season and not go mad." } },
      choices = {
        { text = "That's a kind of compliment.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    ashen = {
      lines = { { id = "as_default", text = "The Warsong orcs cut our trees for their war, and the furbolgs of Thistlefur have gone savage, and the satyr creep out of the Felfire hills. There are moonwells in Ashenvale gone foul that I drank from as a girl." } },
      choices = {
        { text = "Then we drive the orcs out.", next = "ashen_stance" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    ashen_stance = {
      lines = { { id = "ast_default", text = "Some say that, and some say we'll never be rid of them and should hold what we can. My mistress says only that the forest must outlast them, however long that takes." } },
      choices = {
        { text = "Strike hard. Show them the forest has teeth.", next = "BACK", reply = "My mistress would agree with you on some days, the days she comes back from the Warsong camp with blood on her blade.", fx = { align = { light = -1 }, learn = { "warsong" } } },
        { text = "Protect what's left. Heal it first.", next = "BACK", reply = "That is what my mistress says, and I think she is right. Some of those burned groves will take a hundred years.", fx = { align = { light = 1 }, learn = { "warsong" } } },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },

    road = {
      lines = { { id = "ro_default", text = "Long, and quiet in the wrong places. Follow it south past the Grove of the Ancients and the Master's Glaive, and where it bends into the trees of Ashenvale, keep your eyes up, because the Thistlefur like to watch from the ridges." } },
      choices = {
        { text = "The Master's Glaive?", next = "road_glaive" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    road_glaive = {
      lines = { { id = "rg_default", text = "A great blade standing in the earth, from some battle so old even the Sentinels only sing about it. Strangers in dark robes have been seen camping in its shadow of late, so admire it from a distance." } },
      choices = { { text = "I'll keep my distance.", next = "BACK" } },
    },

    post = {
      lines = { { id = "po_default", text = "Everything lands here first: help from the human lands by boat, help from Teldrassil by hippogryph. Turn one in ten of them south to Astranaar, and I've done more than another bow on the wall ever could." } },
      choices = {
        { text = "A smart use of one Sentinel.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    xorcs = {
      lines = { { id = "xo_default", text = "Perhaps not, {class}, though the forest is patient and orcs are not. I've heard some of them are only cutting wood to build their new homes, and I've heard others boast of the demigod they killed there, so I can't tell you which kind will stay." } },
      choices = {
        { text = "An orc with an axe in our forest is an enemy.", next = "BACK", reply = "I have fought many of them. But some are only cutting wood to keep warm.", fx = { align = { honor = 1 } } },
        { text = "Some might be bargained with. Worth trying.", next = "BACK", reply = "I have heard of it, though I have never seen it. I would be glad to be proven wrong.", fx = { align = { honor = -1 } } },
      },
    },
    kal_cult = {
      lines = { { id = "kcu_d", text = "No, they never did, they only changed their faces. Balthule watches the Dark Strand at the Tower of Althalaxx on the road north, and every time he reports, there are more of them, mortals who want what the Highborne wanted and think they are cleverer than the Highborne were." } },
      choices = {
        { text = "Then they'll end the way the Highborne did.", next = "BACK", reply = "Likely. They will take a forest with them if we let them. Talk to Balthule.", fx = { learn = { "highborne" } } },
        { text = "I'd like to talk about something else, Sentinel.", next = "BACK" },
      },
    },
    w_hear = {
      lines = {
        { id = "w_hear_default", text = "Less than I would like. They go down the road with my letter and some of them come back with Raene's answer, and some of them write from Astranaar to say they stayed, and some I never hear of again." },
      },
      choices = {
        { text = "Do you keep count of them?", next = "w_hear2" },
        { text = "That must weigh on you.", next = "w_hear2" },
      },
    },
    w_hear2 = {
      lines = {
        { id = "w_hear2_default", text = "Their names go in a little book, the ones who would tell me, and I strike nothing out until I am certain. There are many names in it with no mark beside them, and I prefer it so. A Sentinel learns to live with not knowing." },
        { id = "w_hear2_w1", when = { race = "Human" }, text = "Your people came here from across the sea to fight for a forest that was never yours. I write your names a little more carefully, for that." },
      },
      choices = {
        { text = "Hope is better than a crossed-out name.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "Let's speak of something else, Sentinel.", next = "BACK" },
      },
    },
  },
}

---------------------------------------------------------------------------
-- Thamarian (the docks)
---------------------------------------------------------------------------
P:NPC {
  key = "thamarian", id = TODO_NPC("Thamarian"), name = "Thamarian",
  bible = "bibles/auberdine_folk.md", role = "citizen", tier = "service",
  communities = { "auberdine" }, temper = { "cheerful", "chatty" }, values = { "practical", "friendly" },
  notices = { "race", "drink" },

  impression = {
    first = "He knows the ships by their creaks.",
    third = "{name} met Thamarian, who gives directions to the boats on Auberdine's docks.",
  },

  greetings = {
    { id = "g_disp_warm", when = { metBefore = true, disposition = { min = 65 } }, text = "Friend! I'd know your face in any crowd on this dock. Where are you bound today? I'll set you right." },
    { id = "g_disp_cold", when = { metBefore = true, disposition = { max = 34 } }, text = "Lost again? The boats are marked. Read the signs, and you won't need me." },
    { id = "g_hello", text = "Lost, friend? Everyone on this dock is lost for the first minute, and then I set them right." },
    { id = "g_back", when = { metBefore = true }, text = "Back on the boards, are you? Coming or going this time?" },
  },

  notice = {
    { id = "n_gnome", cat = "race", when = { race = "Gnome" },
      text = "A gnome! Mind the gaps between the planks, friend, I mean no insult by it. We built this dock for longer legs, and I fished one of your kinsmen out last month." },
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "A dwarf! You'll be wanting the Bravery to Menethil, I expect, since your lot never stay on this side of the sea for long." },
    { id = "n_drunk", cat = "drink", when = { drunk = true },
      text = "Steady, now, the planks don't move half as much as you think they do. Stay away from the edge until it wears off." },
  },

  start = "hello",
  nodes = {
    landing = {
      lines = { { id = "la_default", text = "Every one, and I've a good memory for faces. Dwarves bound for the dig at Remtravel's, humans who stand and stare at the trees, and our own folk coming home from places they won't talk about. Gwennyth Bly'Leggonde stops half of them before they reach the town, to ask whether they'll look at what the sea has thrown up." } },
      choices = {
        { text = "Auberdine should welcome every traveler who lands here.", next = "BACK", reply = "That's how I see it. Every face off the boat is a new story.", fx = { align = { light = 1 } } },
        { text = "Too many strangers come through this dock. It should be watched.", next = "BACK", reply = "The Sentinels watch it well enough. I only point the way.", fx = { align = { light = -1 } } },
        { text = "What has the sea thrown up?", next = "landing2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    landing2 = {
      lines = { { id = "la2_default", text = "Threshers and great turtles, dead on the sand from here to the Twilight Vale, some of them bigger than the Moonspray. I have worked this dock a long while and I never saw the like, and the sailors have started making signs over the rail when they pass one." } },
      choices = { { text = "That would unsettle anyone. Something else.", next = "BACK" } },
    },
    cerellean = {
      lines = { { id = "ce_default", text = "That is Cerellean Whiteclaw, and he has stood there since before I took this post. He looks south toward Ameth'Aran, where someone he loved is said to walk still, and he asks the same favour of every traveler with a kind face. I bring him water and I do not ask." } },
      choices = {
        { text = "Someone should tell him to let go.", next = "BACK", reply = "Perhaps, friend, but it will not be me. A dock is a place for waiting, and he harms no one by it.", fx = { align = { light = -1 } } },
        { text = "Let him keep his vigil. Grief has no tide.", next = "BACK", reply = "Well said, and I think I shall borrow it. He would thank you, if he looked round.", fx = { align = { light = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xsailor = {
      lines = { { id = "xs_default", text = "Oh, you'll have opinions about the Bravery's crew, and I should love to hear them, because I have only my own. They reef late and they sing flat, but their captain has never been a minute behind the tide." } },
      choices = { { text = "Late reefing and flat singing. That's a human crew.", next = "BACK", fx = { trait = { witty = 1 } } } },
    },
    xnelf = {
      lines = { { id = "xn_default", text = "Mud, mostly, at Menethil, and beyond it mountains with dwarves inside them and a stone city full of humans. They live so quickly over there that a shopkeeper's grandchild will serve you on your second visit. Go and see it, but come back and tell me, since I shall not be going myself." } },
      choices = { { text = "I'll bring you the tale. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "Thamarian, at your service. The Bravery sails from the south pier to Menethil Harbor in the Wetlands, and the Moonspray runs from the long pier to Rut'theran, at the roots of Teldrassil. Which will it be?" },
        { id = "h_nelf", when = { race = "NightElf" },
          text = "Going home to the great tree, or leaving it? The Moonspray will take you to Rut'theran, and the Bravery will take you farther than most kaldorei ever care to go." },
      },
      again = {
        { id = "h_again3", text = "The tide's an hour off and the gulls are poor conversation, friend." },
        { id = "h_again", text = "I'll be here until the last boat's tied up." },
        { id = "h_again2", text = "Nobody ever asks me anything once they're on deck." },
      },
      choices = {
        { text = "Tell me about the boat to Menethil.", next = "bravery" },
        { text = "And the one to Teldrassil?", next = "moonspray" },
        { text = "Do you ever sail yourself?", next = "self" },
        { text = "You must see everyone who lands here.", next = "landing" },
        { text = "That elf at the end of the pier never moves.", next = "cerellean" },
        { text = "I've sailed worse seas than this one.", next = "xsailor", when = { race = { "Human", "Dwarf" } } },
        { text = "I've only ever known the tree. What's across the water?", next = "xnelf", when = { race = "NightElf" } },
        { text = "What's the worst crossing you've seen?", next = "w_worst" },
        { text = "Thank you, that's all.", next = "END" },
      },
    },
    bravery = {
      lines = { { id = "br_default", text = "The Bravery's a human ship, and her crew sing worse than any I've heard, but she's never once failed to make the crossing. Menethil's a damp little harbor with dwarves in the hills and murlocs on the beach, so bring a good cloak." } },
      choices = {
        { text = "Is the crossing dangerous?", next = "danger" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    danger = {
      lines = { { id = "da_default", text = "There are things under the Great Sea that could swallow a ship whole, and every sailor here has seen a shadow pass under the hull that was longer than the hull. They've never come up for the Bravery, and I say a word to Elune each time she leaves, just in case." } },
      choices = {
        { text = "Elune keeps the ships. That's good enough for me.", next = "BACK", reply = "Good enough for me, too, and for every sailor on this dock. We have never lost a ship on either crossing.", fx = { align = { order = 1 } } },
        { text = "Prayers don't patch hulls. I'll trust the carpenters.", next = "BACK", reply = "They do not, I know, and the carpenters are very good. But I pray anyway.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    moonspray = {
      lines = { { id = "mo_default", text = "The Moonspray's ours, light as a leaf and twice as quiet, and she'll set you down at Rut'theran in no time. From there it's a short walk up the hill and through the portal into Darnassus." } },
      choices = {
        { text = "Wouldn't flying be quicker?", next = "fly" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    fly = {
      lines = { { id = "fl_default", text = "Caylais, our hippogryph keeper, will happily put you on one, and plenty of folk prefer it. But you don't see the tree rise out of the sea from a hippogryph's back the way you do from the deck, and I'd not trade that sight for any amount of saved time." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    self = {
      lines = { { id = "se_default", text = "Once, to Menethil and back, and I was sick the whole way and swore I'd never do it again. So now I stand here and send other people across, which suits my stomach far better." } },
      choices = {
        { text = "A wise choice.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w_worst = {
      lines = {
        { id = "w_worst_default", text = "The night the Bravery came in with her mainsail in rags and half her crew below decks, sick from something they had pulled out of the water off the Cliffspring. The captain said they had seen eyes in the waves, and nobody laughed at him." },
      },
      choices = {
        { text = "Eyes in the waves?", next = "w_worst2" },
        { text = "Did the crew recover?", next = "w_worst2" },
      },
    },
    w_worst2 = {
      lines = {
        { id = "w_worst2_default", text = "Naga, the Sentinels said, or something worse that the naga follow. The crew mended, mostly, and two of them never sailed again. I put an extra lamp at the end of the long pier after that, and I trim it myself every evening." },
        { id = "w_worst2_w1", when = { race = "Human" }, text = "Your people crew that ship. If you know any of them, tell them old Thamarian keeps the lamp lit for them every night." },
      },
      choices = {
        { text = "A lamp is a small kindness.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "I'd like to talk about something else, Thamarian.", next = "BACK" },
      },
    },
  },
  topics = {
    sentinels = { { id = "tp_sentinels", text = "Sentinel Glynda's people check every hull that ties up here. They are polite about it, and they miss nothing." } },
    explorers_league = { { id = "tp_explorers_league", text = "The dwarves of the League land with more crates than passengers. I have learned to stand well clear when they unload." } },
    background = { { id = "tp_bg", text = "I mind Auberdine's docks and tell travelers which pier is theirs. I've not missed a sailing in years." } },
    advice = { { id = "tp_advice", text = "Be on the pier before the bell, friend. Neither captain waits, and it's a long evening in Auberdine if you miss the last boat." } },
    _none = { { id = "tp_none", text = "That's beyond my dock, I'm afraid. Ask Shaussiy at the inn, or Thundris Windweaver if it's a grave matter." } },
  },
}

---------------------------------------------------------------------------
-- Kurdram Stonehammer (mining trainer)
---------------------------------------------------------------------------
P:NPC {
  key = "kurdram", id = TODO_NPC("Kurdram Stonehammer"), name = "Kurdram Stonehammer",
  title = "Mining Trainer",
  bible = "bibles/auberdine_folk.md", role = "trainer", tier = "service",
  communities = { "auberdine" }, temper = { "gruff", "dry" }, values = { "craft", "practical" },
  notices = { "craft", "race" },

  impression = {
    first = "He grumbles about the elves, but nobody knows Darkshore's rock better.",
    third = "{name} met Kurdram Stonehammer, a dwarf who teaches mining in Auberdine.",
  },

  greetings = {
    { id = "g_disp_warm", when = { metBefore = true, disposition = { min = 65 } }, text = "Ah, it's you. Good. Pull up a crate; I'll show ye a trick wi' the pick that I don't show the soft ones." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Ye want to learn? Pay up and listen. I'll no' repeat myself today." },
    { id = "g_hello", text = "Ye want to learn the pick? Good, because nobody else in this soggy town does." },
    { id = "g_back", when = { metBefore = true }, text = "Ye're here again, and with dirt on yer hands, I hope." },
  },

  notice = {
    { id = "n_miner", cat = "craft", when = { profession = "Mining" },
      text = "Ye've the shoulders of somebody who's swung a pick, at least. Let's see if ye've learned to swing it right." },
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "A Bronzebeard face! Pull up a crate, {g:lad|lass}, and tell me something about the mountain that isn't about rain." },
  },

  start = "hello",
  nodes = {
    hello = {
      hub = true,
      lines = {
        { id = "h_dd_murk", tags = { "news" }, when = { questDone = TODO_QUEST("WANTED: Murkdeep!") }, text = "So you're the one who did for that big murloc, Murkdeep! The fishermen've been toastin' ye all week, and I've been toastin' along with them, for a dwarf never turns down a good reason." },
        { id = "h_default", key = true,
          text = "Kurdram Stonehammer, and I teach mining, for those who can stand the work. There's copper and tin in these hills if ye know where to look, and I'll teach ye where, for a price." },
        { id = "h_miner", when = { profession = "Mining" },
          text = "A miner, good! Show me how ye hold that pick, and I'll show ye where ye've been doing it wrong." },
      },
      again = {
        { id = "h_again", text = "Make it quick, the damp gets in my knees if I stand still." },
        { id = "h_again2", text = "I've opinions on everything from ore to elves, so ask." },
        { id = "h_again3", text = "More? Fine, fine, but I'm sitting down for it." },
      },
      choices = {
        { text = "Teach me mining.", next = "BUSINESS" },
        { text = "What's worth digging in Darkshore?", next = "ore" },
        { text = "How do you get on with the elves?", next = "elves" },
        { text = "Any relation to Thelgrum Stonehammer?", next = "thelgrum" },
        { text = "What's dangerous in those hills?", next = "hills" },
        { text = "Do you miss the mountain, Kurdram?", next = "home", when = { race = { "Dwarf", "Gnome" } } },
        { text = "Does it trouble you, digging in our land?", next = "kaldorei", when = { race = "NightElf" } },
        { text = "I'll leave you be.", next = "END" },
      },
    },
    ore = {
      lines = { { id = "or_default", text = "Copper and tin in the hills along the road, and the odd seam of silver if ye're lucky and nobody's looking. The trouble is getting to it, because every other vein here has a tree growing out of it, and the elves get funny when ye take a pick near a tree." } },
      choices = {
        { text = "Mining's honest work, whatever the elves think.", next = "BACK", reply = "Aye, it is. And the elves buy the copper, for all that.", fx = { align = { honor = 1 } } },
        { text = "Mining's just smashing rocks for coin.", next = "BACK", reply = "Then smash 'em yourself and see how far ye get without me.", fx = { align = { honor = -1 } } },
        { text = "Then I'll mine around the trees.", next = "ore_trees" },
        { text = "Silver, you said?", next = "ore_silver" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ore_trees = {
      lines = { { id = "ot_default", text = "Ye've found the trick of it, and the rule I give every student. Some of them listen and some of them get a Sentinel's arrow in the dirt between their boots." } },
      choices = {
        { text = "Their forest, their rules. I'll mind the trees.", next = "BACK", reply = "Good on ye, and ye'll keep yer hide that way. The Sentinels shoot first and ask the tree how it's feeling after.", fx = { align = { order = 1 } } },
        { text = "Ore is ore. A tree can grow back.", next = "BACK", reply = "Aye, in a hundred years, and the Sentinels will put an arrow in ye before then. Mind the trees, friend.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ore_silver = {
      lines = { { id = "os_default", text = "Silver, aye, threaded through the copper like a vein through a hand, and gone before ye've got a proper look at it. Ye'll find it by accident or not at all, so keep swinging at copper and let the silver find ye." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    elves = {
      lines = { { id = "el_default", text = "Well enough, once ye learn they say yes by saying nothing and no by saying it very slowly. They buy my copper and they feed me fish, and I'll not complain about either." } },
      choices = {
        { text = "Fish every day? Truly?", next = "elves_fish" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    elves_fish = {
      lines = { { id = "ef_default", text = "Every blessed day, baked and boiled and once, Light help me, raw. I'd trade a month's wages for a slab of Dun Morogh boar and a pint of something brown, but there's none of either this side of the sea." } },
      choices = {
        { text = "The inn must stock something stronger.", next = "elves_ale" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    elves_ale = {
      lines = { { id = "ea_default", text = "Moonberry wine, which tastes like a flower fell in a cup and drowned. I keep a wee cask of Thunder Ale under my bench that came over with Hollee's crates, and I'll thank ye not to tell the Sentinels." } },
      choices = { { text = "Not a word. Something else.", next = "BACK", fx = { trait = { witty = 1 } } } },
    },
    thelgrum = {
      lines = { { id = "th_default", text = "My cousin, and he sells the picks I teach folk to use, which is a better business than mine and he knows it. Buy from him, but don't let him tell ye he taught me anything." } },
      choices = {
        { text = "I'll keep the family peace.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "Did he teach you anything?", next = "thel_teach" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    thel_teach = {
      lines = { { id = "tt_default", text = "He taught me to hold a pick when we were bairns, and I've been teaching him to hold his tongue ever since, with less success. Don't ye dare tell him I said the first part." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    hills = {
      lines = { { id = "hi_default", text = "The Blackwood furbolgs up north, who've gone mad as a hatter and twice as mean, and the moonkin, who look soft and aren't. Down on the shore the murlocs will take yer boots off yer feet if ye stop to dig near the water." } },
      choices = {
        { text = "Any miners gone missing?", next = "hills_missing" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hills_missing = {
      lines = {
        { id = "hm_default", text = "Remtravel, the Explorers' League prospector, who wanders off with his head in a ruin and leaves his gear all over the coast. He's not lost so much as misplaced, and somebody always has to go and fetch him." },
        { id = "hm_found", when = { questDone = TODO_QUEST("The Absent Minded Prospector") }, text = "Remtravel, but ye found him, didn't ye? Good. The man would lose his own beard if it weren't attached, and even then I've wondered." },
      },
      choices = {
        { text = "Someone should keep him on a lead.", next = "hills_lead" },
        { text = "I had something else on my mind.", next = "BACK", fx = { learn = { "explorers_league" } } },
      },
    },
    hills_lead = {
      lines = { { id = "hl_default", text = "I've suggested it, and Hollee laughed, and Remtravel thought I was serious and asked how long the lead would be. A dwarf with no sense of direction is a sad thing, but he does find good ruins." } },
      choices = {
        { text = "Digging up elf ruins is wrong. Leave them be.", next = "BACK", fx = { align = { order = 1 } } },
        { text = "The past should be dug up. Someone should learn from it.", next = "BACK", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    home = {
      lines = { { id = "ho_default", text = "Homesick for stone that stays dry, aye, and a hall where ye can't hear rain on the roof every blessed night. But the copper's good and the work's honest, and there's worse places for an old miner to grumble." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    kaldorei = {
      lines = { { id = "ka_default", text = "It troubles me that ye would think so, {g:lad|lass}, because I take nothing your Sentinels haven't seen me take. I dig small and I fill in my holes, and that's more than most dwarves would do for anyone." } },
      choices = { { text = "Fair enough. Something else.", next = "BACK" } },
    },
  },

  topics = {
    advice = { { id = "tp_ad", text = "Dig around the trees, not through them, and keep yer pick sharp. A dull pick works ye twice as hard for half the ore." } },
    explorers_league = { { id = "tp_explorers_league", text = "Hollee and Remtravel and their lot, digging up elf ruins up and down the coast. Good folk, if ye can keep them from wandering." } },
    furbolgs = { { id = "tp_furbolgs", text = "The Blackwood up north have gone mad, and nobody can tell me why. I keep well clear of their camps." } },
    _none = { { id = "tp_none", text = "Means nothing to me. If it's not rock or rain, I've no opinion on it, and that's rare." } },
  },
}

---------------------------------------------------------------------------
-- Jenna Lemkenilli (engineering trainer)
---------------------------------------------------------------------------
P:NPC {
  key = "jenna", id = TODO_NPC("Jenna Lemkenilli"), name = "Jenna Lemkenilli",
  title = "Journeyman Engineer",
  bible = "bibles/auberdine_folk.md", role = "trainer", tier = "service",
  communities = { "auberdine" }, temper = { "eager", "chatty" }, values = { "inventive", "curious" },
  notices = { "craft", "race" },

  impression = {
    first = "After Gnomeregan, she is glad to be anywhere at all.",
    third = "{name} met Jenna Lemkenilli, a gnome who teaches engineering in Auberdine.",
  },

  greetings = {
    { id = "g_disp_warm", when = { metBefore = true, disposition = { min = 65 } }, text = "Oh, it's you! Mind the springs, though you always do. Come in, come in, I've a new gadget to show you!" },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Hello. Mind the springs. And the cog. And please don't touch anything else." },
    { id = "g_hello", text = "Hello, hello! Mind the springs, they're loose, and so is the cog by your foot." },
    { id = "g_back", when = { metBefore = true }, text = "Back again! I've adjusted the whistle on the kettle, so if it screams, that's a success." },
  },

  notice = {
    { id = "n_eng", cat = "craft", when = { profession = "Engineering" },
      text = "Oh, you've got oil on your cuffs! Engineer's oil, not the cooking sort, I can tell by the smell." },
    { id = "n_gnome", cat = "race", when = { race = "Gnome" },
      text = "A gnome! Were you down there, at the end? You needn't say, I can see you'd rather not." },
  },

  start = "hello",
  nodes = {
    hello = {
      hub = true,
      lines = {
        { id = "h_default", key = true,
          text = "Jenna Lemkenilli, journeyman engineer, and the only person in Auberdine who knows what a sprocket is for. I'll teach you the basics, and maybe a bit past the basics if you promise not to blow up the inn." },
        { id = "h_eng", when = { profession = "Engineering" },
          text = "A fellow tinker, at last! The elves here look at a gear the way you'd look at a dead fish, so you've no idea how nice it is to talk shop." },
        { id = "h_gnome", when = { race = "Gnome" },
          text = "Another gnome, so far from the mountain! There's a few of us scattered up this coast now, doing what we can, and I'm very glad you found your way here." },
      },
      again = {
        { id = "h_again", text = "I've a spring to rewind, but I can talk while I do it." },
        { id = "h_again2", text = "Every invention starts with a question!" },
        { id = "h_again3", text = "More? Wonderful, I was running out of things to say to this sprocket." },
      },
      choices = {
        { text = "Teach me engineering.", next = "BUSINESS" },
        { text = "How did a gnome come to live in Auberdine?", next = "why" },
        { text = "What do the elves think of your work?", next = "elves" },
        { text = "Do you know Gelkak Gyromast?", next = "gelkak" },
        { text = "What's engineering actually good for?", next = "what" },
        { text = "Dwarves are engineers too, you know.", next = "dwarf", when = { race = "Dwarf" } },
        { text = "I got out of Gnomeregan too.", next = "survivor", when = { race = "Gnome" } },
        { text = "I'll let you work.", next = "END" },
      },
    },
    why = {
      lines = { { id = "wh_default", text = "When Gnomeregan fell, those of us who got out went wherever there was a roof, and an elf captain offered me passage over the sea. I said yes before I'd thought about it, which is how I make most decisions, and how I make most explosions." } },
      choices = {
        { text = "Gnomeregan will be retaken someday, mark my words.", next = "BACK", reply = "Oh, I hope so! Until then, I'll keep tinkering here.", fx = { align = { order = 1 } } },
        { text = "Gnomeregan's gone. Better to build something new.", next = "BACK", reply = "It was home, though. Please mind the cog.", fx = { align = { order = -1 } } },
        { text = "Do you think Gnomeregan will be taken back?", next = "gnomeregan" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    gnomeregan = {
      lines = { { id = "gn_default", text = "The High Tinker says so, and I want to believe him. But the radiation and the troggs are still down there, and every month I tell myself next year." } },
      choices = {
        { text = "It will be taken back. Hold on to that.", next = "BACK", reply = "I will, I do, every single day! I keep a list of what I'll fix first, and it's up to forty-one items now.", fx = { align = { light = 1 }, learn = { "gnomeregan" } } },
        { text = "Build a new home. That city is gone.", next = "BACK", reply = "I've thought of it, I really have, and I even drew up plans. But Gnomeregan was home, and I'm not ready to give it up just yet.", fx = { align = { light = -1 }, learn = { "gnomeregan" } } },
        { text = "Who let the troggs in?", next = "gnomeregan_who" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    gnomeregan_who = {
      lines = { { id = "gw_default", text = "Nobody let them in, they came up from underneath, and then Thermaplugg had the clever idea of flooding the city with radiation to kill them, which killed rather more gnomes than troggs. I'd call him a fool, but fools don't usually come out on top, and he's still down there." } },
      choices = { { text = "Can we turn to something else?", next = "BACK", fx = { learn = { "troggs" } } } },
    },
    elves = {
      lines = { { id = "el_default", text = "They're very polite about it, which is worse than shouting. Thundris asked me to keep my smoke on the far side of town, away from the moonwell, and I do, because I'd rather not find out what a moonwell does to a misfiring flare." } },
      choices = {
        { text = "Has anything ever misfired here?", next = "elves_misfire" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    elves_misfire = {
      lines = { { id = "em_default", text = "One small firework, over the water, and it was a perfectly lovely green until it set a fishing net alight. The Sentinels were very understanding, and I've not been allowed to test anything on the pier since." } },
      choices = {
        { text = "Do you think they'll ever trust gnomish work?", next = "elves_trust" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    elves_trust = {
      lines = { { id = "et_default", text = "They trust my cogs more than my rockets, and they're not wrong to. They remember a lot of things going very badly when people played with power they didn't understand, so I try to show them I understand mine." } },
      choices = {
        { text = "They're right to be careful with new things.", next = "BACK", fx = { align = { order = 1 } } },
        { text = "They'll fall behind if they won't change.", next = "BACK", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    gelkak = {
      lines = { { id = "ge_default", text = "The one who calls himself a pirate and talks about his machine like it's a sweetheart? He came through asking for gears a while ago, and he paid in sea-shells, which I've decided to count as payment out of politeness." } },
      choices = {
        { text = "What sort of machine is it?", next = "gelkak_machine" },
        { text = "I would rather hear about something else.", next = "BACK", fx = { trait = { witty = 1 } } },
      },
    },
    gelkak_machine = {
      lines = { { id = "gm_default", text = "The Threshwackonator 4100, he calls it, which is a magnificent name for something held together with tar and hope. He swears it's his first mate, and from the bits he described, I'd stand well clear when he turns it on." } },
      choices = { { text = "I'll keep my distance. Something else.", next = "BACK" } },
    },
    what = {
      lines = { { id = "wa_default", text = "Explosives, mostly, at first, and then goggles so you can see what you blew up, and then all sorts of lovely gadgets for the adventurer who wants to be a little bit less dead. Everything starts with a rough blasting powder and a copper bolt." } },
      choices = {
        { text = "That sounds dangerous.", next = "what_danger" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    what_danger = {
      lines = { { id = "wd_default", text = "Oh, it's terribly dangerous, that's what makes it engineering! The trick is to be dangerous in the direction you mean to be, and I've a burn on my left thumb that reminds me of that every morning." } },
      choices = {
        { text = "How do you know which direction you mean?", next = "what_direction" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    what_direction = {
      lines = { { id = "wdi_default", text = "Measure twice, light once, and always stand behind the elf who's laughing at you. Well, no, don't do that last part, they've very long ears and they hear everything." } },
      choices = { { text = "Sound advice. Something else.", next = "BACK", fx = { trait = { witty = 1 } } } },
    },
    dwarf = {
      lines = { { id = "dw_default", text = "I do know, and I've learned a great deal from Ironforge's engineers, mostly what not to do with a boiler. Your people make sturdier guns than we do; ours just have more buttons." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    survivor = {
      lines = { { id = "su_default", text = "You know, and I needn't say any of it. If you ever want to sit here and not talk about it over a cup of something, my workbench has two stools, and one of them hardly wobbles." } },
      choices = { { text = "I'd like that. Something else.", next = "BACK", fx = { affinity = 2 } } },
    },
  },

  topics = {
    gnomeregan = { { id = "tp_gnomeregan", text = "Home, until Thermaplugg ruined it. I tell myself we'll go back next year, every year." } },
    advice = { { id = "tp_ad", text = "Wear goggles. I know they look silly, but eyebrows grow back and eyes don't." } },
    _none = { { id = "tp_none", text = "No idea! But give me an afternoon and a spanner, and I could probably build something that knows." } },
  },
}
