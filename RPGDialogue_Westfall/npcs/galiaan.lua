-- Scout Galiaan, Sentinel Hill. Voice: bibles/galiaan.md
-- Tracks a front that won't stay still, by the colour of its bandanas.
local P = RPGDialogueAPI:Pack("rpgd.westfall")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "galiaan", id = TODO_NPC("Scout Galiaan"), name = "Scout Galiaan",
  bible = "bibles/galiaan.md", role = "questgiver", tier = "quest",
  communities = { "sentinel_hill" }, temper = { "sharp" }, values = { "curious", "lawful" },
  notices = { "stealth", "red" },
  impression = {
    first = "He asked me not to stand on his maps before anything else.",
    third = "{name} met Scout Galiaan of the People's Militia, who tracks the shifting Defias front on his map.",
  },

  greetings = {
    { id = "dp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "You. Good. I've stopped looking east, but I'm glad to look at you." },
    { id = "dp_cold", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. I've stopped looking east, and I'll stop looking at you too." },
    { id = "g_op_westfall_help", when = { opinion = { topic = "westfall", stance = "self_reliance" } }, text = "Ah, the one who said Westfall should look after itself. I've thought on it, and I've stopped looking east for the king's soldiers." },
    { id = "g_map", text = "Don't stand on the map." },
    { id = "g_bandanas", when = { questActive = TODO_QUEST("Red Leather Bandanas"), ["not"] = { questReady = TODO_QUEST("Red Leather Bandanas") } }, text = "Bandanas? Count them out on the table; every one's a pin on my map." },
    { id = "g_after", when = { questDone = TODO_QUEST("Red Leather Bandanas") }, text = "My map's half red now, and that's your doing. It's a good red, too." },
  },

  notice = {
    { id = "n_stealth", cat = "stealth", place = "replace", when = { stealthed = true },
      text = "Not bad; you'd fool a farmer. You won't fool a Defias lookout, though, because they're paid to be paranoid, so try it again, slower." },
    { id = "n_rogue", cat = "stealth", when = { class = "ROGUE" },
      text = "You move like somebody taught you to. Who that was, I'll not ask, not today." },
    { id = "n_red", cat = "red", when = { questObjective = { TODO_QUEST("Red Leather Bandanas"), left = { max = 3 } } },
      text = "That's nearly a full count, and you've got red on your gloves. Theirs, I hope." },
  },

  react = {
    { id = "r_stealth", on = "stealth", text = "I saw that, but keep practising." },
  },

  start = "hello",
  nodes = {
    op_westfall = {
      lines = {
        { id = "op_westfall_a", text = "Some of them in Stormwind don't, and they say so by sending nothing. We built their walls, then they let our farms go to dust and called the men who complained thieves. So you tell me: is Westfall worth saving, or should we stop waiting for the king?" },
      },
      choices = {
        { text = "The crown will set it right. Hold the line until then.", next = "op_westfall_1", fx = { opinion = { westfall = "patience" }, align = { order = 1 }, affinity = 1 } },
        { text = "Stop waiting. The militia is all Westfall needs.", next = "op_westfall_2", fx = { opinion = { westfall = "self_reliance" }, align = { order = -1 }, affinity = 1 } },
        { text = "Stormwind abandoned you. That's the plain truth of it.", next = "op_westfall_3", fx = { opinion = { westfall = "abandoned" }, align = { order = -1 }, trait = { honest = 1 } } },
        { text = "That's for Gryan and the king to settle, not me.", next = "BACK" },
      },
    },
    op_westfall_1 = {
      lines = { { id = "op_westfall_r1", text = "Maybe so, and I'm tired of waiting anyway. I'll keep my pins in the map, then, and my temper in my pocket." } },
      choices = { { text = "Let me take this another way, scout.", next = "BACK" } },
    },
    op_westfall_2 = {
      lines = { { id = "op_westfall_r2", text = "Half the hill would cheer you for that. Farmers with pitchforks and a scout with a map, and somehow we're still here, so maybe you're right." } },
      choices = { { text = "Let me ask you about something else, scout.", next = "BACK" } },
    },
    op_westfall_3 = {
      lines = { { id = "op_westfall_r3", text = "Few outsiders say it, and fewer mean it. Remember it the next time someone in Stormwind calls this place a nest of thieves, and remind them who drove the farmers out." } },
      choices = { { text = "Can we turn to something else, scout?", next = "BACK" } },
    },
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "They show Defias camps, gnoll dens and roads that cross too often, and my notes are precise. I'd be curious whether your spirits would agree with them." } },
      choices = {
        { text = "Precise maps save lives, Galiaan. Keep them exact.", next = "BACK", reply = "They will be exact, shaman, for as long as I hold the pins. I am glad to hear a shaman value ink as well as wind.", fx = { align = { order = 1 } } },
        { text = "Maps miss what the spirits see. Trust the wind instead.", next = "BACK", reply = "The wind does not tell me which bandana fell where, and that is what keeps the hill alive. Trust it if you like, but read my map before you go.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "By following my maps and striking where they're heading, not where they were. They pull back toward Moonbrook each time, and a warrior who chases them blindly ends up in a ditch with an arrow in him." } },
      choices = {
        { text = "I'll follow your maps and strike where you say.", next = "BACK", reply = "Follow them close and you may yet stay out of a ditch. Strike at the river crossings near Moonbrook, and strike fast.", fx = { align = { order = 1 } } },
        { text = "I'll go straight at them and break the line.", next = "BACK", reply = "The place you fall gets a small pin on my map, warrior, and a large sigh. I hope you prove my map wrong.", fx = { align = { order = -1 } } },
        { text = "I have another question for you, Galiaan.", next = "BACK" },
      },
    },
    xmage = {
      lines = { { id = "xma_default", text = "Farmers remember what the Dalaran sort did when they came through in the war, so yes, I watch your hands when you cast. But I've seen a human mage pin a Defias runner to the coast road with frost, and that was precise work, which I respect." } },
      choices = {
        { text = "Magic is a tool, scout, and tools need rules.", next = "BACK", reply = "Wiser words than most mages manage, and I shall watch your hands a little less closely for it.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Magic should be free, whatever farmers fear.", next = "BACK", reply = "Free magic is how Lordaeron got the plague, from what I hear, so forgive me if I side with the farmers. Cast precisely, and we will not need to argue.", fx = { align = { order = -1 } } },
        { text = "How did you come to scouting?", next = "scouting_learn" },
      },
    },
    xlock = {
      lines = { { id = "xlo_default", text = "I have, in the war, when the orcs brought their warlocks over the mountains, and I saw what those things did to them. Keep whatever walks with you away from my maps, and we'll get along well enough." } },
      choices = {
        { text = "Their power is mine now, scout, not theirs.", next = "BACK", reply = "That is precisely what the orc casters told themselves, and look where it got them. Keep it away from my maps.", fx = { align = { light = -1 } } },
        { text = "I hold it so it can't hold anyone else.", next = "BACK", reply = "A noble purpose, if it holds, and I hope it does. I will still keep the thing away from my pins.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "What are you watching for out there?", next = "watchers" },
      },
    },
    druid_talk = {
      lines = { { id = "dt_default", text = "I grew up two hills from here, so it's my farmland too. When the Defias came I had a choice between a pitchfork and a map, and I've a better eye than arm." } },
      choices = {
        { text = "Then the land's lucky to have you. I'll help.", next = "BACK", reply = "Welcome on the hill, druid, and I'm glad of the company. The soil here could use someone who listens to it.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Land this poisoned should be left to heal alone.", next = "BACK", reply = "Perhaps it should, but the families on it can't wait that long. Until they can, I'm staying.", fx = { align = { honor = -1 } } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Whoever is nearest, which is usually me, and I am a far better scout than a healer. The Light knows the hill could use a priest, and I would mark your name on my map gladly." } },
      choices = {
        { text = "Then I'll tend them. Every wounded farmer deserves the care.", next = "BACK", reply = "The Light guide your hands, and I will mark your name on the map gladly. The farmers will remember you.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Healing farmers is wasted effort. Train real soldiers instead.", next = "BACK", reply = "Real soldiers come from those farmers, priest, or they come from nowhere. You do not know this hill as well as you think.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else, scout.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Strike where my pins cluster thickest, and strike before dusk, because they scatter at night and gather again by dawn. Gryan prefers to wait until he is certain, and I respect that, but the front does not wait for certainty." } },
      choices = {
        { text = "Gryan commands here. We wait for his word.", next = "BACK", reply = "Then I will mark my pins and wait with you, though I will not enjoy it. Gryan has earned that much patience from me.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Waiting loses ground. I'll strike now, without orders.", next = "BACK", reply = "Bold, and perhaps right, though Gryan will not thank you for it. Strike before dusk, then, and come back to tell me what moved.", fx = { align = { order = -1 } } },
        { text = "Back to the map, then.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "visit_first", key = true, priority = 34, when = { metBefore = false,
          ["not"] = { any = { { questActive = TODO_QUEST("Red Leather Bandanas") }, { questDone = TODO_QUEST("Red Leather Bandanas") } } } },
          text = "Every red mark on this map is a place the Defias have struck. I'm running short of ink. Have you been out on the roads?" },
        { id = "visit_curious", tags = { "news" }, once = true, priority = 35,
          when = { questReady = TODO_QUEST("Red Leather Bandanas"), npcFlagBefore = "galiaan_intro_curious", ["not"] = { npcFlag = "galiaan_report" } },
          text = "Are those Defias bandanas? Lay them along the edge of the map where I can count them." },
        { id = "visit_witty", tags = { "news" }, once = true, priority = 35,
          when = { questReady = TODO_QUEST("Red Leather Bandanas"), npcFlagBefore = "galiaan_intro_witty", ["not"] = { npcFlag = "galiaan_report" } },
          text = "I see you brought some red leather to go with my red ink. Shall we risk another look at the map?" },
        { id = "visit_ready", priority = 25, when = { questReady = TODO_QUEST("Red Leather Bandanas"), ["not"] = { npcFlag = "galiaan_report" } },
          text = "I see red leather in your pack. How many of the Defias does that account for?" },
        { id = "h_druidx", when = { class = "DRUID" },
          text = "A druid, in Westfall? The land could use you; nothing's grown right here since the Defias came." },
        { id = "h_default", text = "I'm Galiaan, scout for the militia. The Defias front moves every few days, so I move with it and write down where it's been." },
        { id = "h_before", when = { questBefore = TODO_QUEST("Red Leather Bandanas") },
          text = "They wear red leather on their faces and they're proud of it, and that pride is how I track them. Bring me their bandanas and I'll tell you where they've been." },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("Red Leather Bandanas"), ["not"] = { questReady = TODO_QUEST("Red Leather Bandanas") } },
          text = "Fifteen. Mark where you took each one if you can; even a rough guess helps the map." },
        { id = "h_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("Red Leather Bandanas"), days = 3 } },
          text = "There's a pattern to it: they pull back toward Moonbrook every time we push. Gryan will want to hear that." },
        { id = "h_willem", when = { heardLine = "willem.t_default" },
          text = "Red bandanas in Northshire's vineyards too? Then they've spread further east than my map says. I'll need more pins." },
        { id = "h_skyborne", when = { race = "Skyborne" },
          text = "You walk light, like someone used to wind in your face, and that's useful in a scout. I'm not recruiting, mind; I'm only noticing." },
        { id = "h_human_hunter", when = { race = "Human", class = "HUNTER" },
          text = "A human who tracks with a beast at heel. Not many of our folk take to it. The ones who do make the best scouts I've seen." },
        { id = "h_dust", when = { metBefore = true }, text = "Westfall hides nothing from a patient eye, though it hides everything under dust. I've dust in my boots, my bedroll, and my bread, and I've stopped minding." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Alliance" }, text = "The Defias front moves, so I hope you move with it, rather than standing in one place to be found." },
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" }, text = "The militia lose more men to fever and wounds than to the Defias, so you are welcome on my side of the map." },
        { id = "h_apaladin", when = { class = "PALADIN" }, text = "You will want to charge the Defias front, I expect, so let me show you where it actually is first." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "Don't stand on my maps, shaman. Do your spirits know these roads better than my pins do?" },
      },
      again = {
        { id = "h_again", text = "Be quick about it, since I lose the light at dusk." },
        { id = "h_again2", text = "More questions? Fine, but mind the pins." },
      },
      choices = {
        { text = "How do you know which attacks were theirs?", next = "BACK", paged = true,
          when = { metBefore = false, heardLine = "galiaan.visit_first", ["not"] = { npcFlag = "galiaan_intro" } },
          reply = "The red leather bandanas give them away. Bring me the ones you take off the Defias and I'll add them to my count.",
          fx = { trait = { curious = 1 }, npcFlag = { set = { "galiaan_intro", "galiaan_intro_curious" } } } },
        { text = "If we turn the map over, do the roads get any safer?", next = "BACK", paged = true,
          when = { metBefore = false, heardLine = "galiaan.visit_first", ["not"] = { npcFlag = "galiaan_intro" } },
          reply = "Only till you see what's on the back. That's where I keep the names of the missing.",
          fx = { trait = { witty = 1 }, npcFlag = { set = { "galiaan_intro", "galiaan_intro_witty" } } } },
        { text = "Fifteen bandanas, all taken from the Defias.", next = "BACK", paged = true,
          when = { questReady = TODO_QUEST("Red Leather Bandanas"), ["not"] = { npcFlag = "galiaan_report" } },
          reply = "I'll get that number to the captain. He's got men on three roads who'll be glad to hear it.",
          fx = { trait = { stern = 1 }, npcFlag = "galiaan_report" } },
        { text = "Fifteen bandanas. How many more have they got?", next = "BACK", paged = true,
          when = { questReady = TODO_QUEST("Red Leather Bandanas"), ["not"] = { npcFlag = "galiaan_report" } },
          reply = "More than we have scouts. That's why I'm trying to learn which roads matter most to them.",
          fx = { trait = { skeptical = 1 }, npcFlag = "galiaan_report" } },
        { text = "Westfall should keep faith with Stormwind and wait for the king's soldiers.", next = "BACK", reply = "I waited three years, friend, watching that eastern road, and no soldiers ever came down it.", fx = { align = { order = 1 } } }, -- dp_stance
        { text = "Westfall should look after itself now.", next = "BACK", reply = "Gryan's been saying that since the farms emptied, and I'm coming round to it.", fx = { align = { order = -1 } } }, -- dp_stance
        { text = "Nobody else will guard this farmland. What makes you?", next = "druid_talk", when = { class = "DRUID" } },
        { text = "Show me your map.", next = "map" },
        { text = "They all seem to wear red.", next = "bandanas" },
        { text = "Teach me something about scouting.", next = "scouting" },
        { text = "Those walking scarecrows didn't build themselves.", next = "watchers" },
        { text = "I could get closer to their camps than you.", next = "rogue", when = { class = "ROGUE" } },
        { text = "My beast could follow their trail by scent.", next = "hunter", when = { class = "HUNTER" } },
        { text = "My people have scouted forests for ten thousand years.", next = "kaldorei", when = { race = "NightElf" } },
        { text = "Westfall folk distrust magic like mine, don't they?", next = "xmage", when = { class = "MAGE", faction = "Alliance" } },
        { text = "You look at me like you've seen my kind before.", next = "xlock", when = { class = "WARLOCK", faction = "Alliance" } },
        { text = "How should a warrior fight a front that keeps moving?", next = "xwarcl", when = { class = "WARRIOR", faction = "Alliance" } },
        { text = "Who tends the militia's wounded after your scouting runs?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Should the militia strike the Defias front now, or wait?", next = "xapala", when = { class = "PALADIN" } },
        { text = "What do your maps show of Westfall, Galiaan?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Good hunting, scout.", next = "END" },
      },
    },
    map = {
      lines = {
        { id = "m_default", text = "Pins for their camps and thread for their roads. See how the thread all runs one way? South, to Moonbrook." },
      },
      choices = {
        { text = "Then that's where it ends.", next = "BACK", fx = { learn = { "moonbrook" }, trait = { brave = 1 } } },
        { text = "Or where they want you to look.", next = "look", fx = { trait = { skeptical = 1 }, affinity = 1 } },
      },
    },
    look = {
      lines = { { id = "l_default", text = "Hm, that's the first clever thing anyone's said to me this week. I'll have a look at the coast." } },
      choices = {
        { text = "What would you expect to find there?", next = "coast" },
        { text = "Glad to help. Something else.", next = "BACK" },
      },
    },
    coast = {
      lines = { { id = "co_default", text = "Smugglers, I'd expect, running dark past the lighthouse. The ghost who keeps it claims he's watched them for years. I don't believe in ghosts, but my eyes agree with him." } },
      choices = {
        { text = "A ghost?", next = "BACK", fx = { trait = { curious = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    bandanas = {
      lines = { { id = "ba_default", text = "Most of them wear red leather like a uniform, and pride's a weakness in a thief, and I collect weaknesses." } },
      choices = {
        { text = "Do their leaders wear something different?", next = "silk" },
        { text = "So that's why you want fifteen.", next = "BACK", fx = { learn = { "defias" } } },
      },
    },
    silk = {
      lines = { { id = "si_default", text = "The cloth's the rank: leather on the road, silk on the ones who give orders. Silk never comes up to the farms. It stays under Moonbrook and sends the leather out." } },
      choices = {
        { text = "Does Stormwind think Westfall is worth the trouble?", next = "op_westfall" },
        { text = "Then I'll stick to asking about the silk.", next = "BACK", fx = { learn = { "moonbrook" }, trait = { curious = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    scouting = {
      lines = { { id = "sc_default", text = "Walk where the ground's hard, and stop where the wind can't carry your smell. Never cross a skyline, because every Defias lookout watches the hills." } },
      choices = {
        { text = "You must have learned all that somewhere.", next = "scouting_learn" },
        { text = "I'll remember it.", next = "BACK", fx = { affinity = 1, trait = { cautious = 1 } } },
      },
    },
    scouting_learn = {
      lines = { { id = "sl_default", text = "From getting each one wrong once. That's how everyone learns it out here. The ones who get it wrong twice don't need teaching." } },
      choices = { { text = "Grim. Something else.", next = "BACK" } },
    },
    watchers = {
      lines = {
        { id = "wa_default", key = true, text = "They're machines, and machines don't wake up angry by themselves. Someone wound them up and set them loose on the farms, and I've a guess who, because the guess wears red.",
          fx = { hear = "watchers_set_loose", learn = { "harvest_watchers" } } },
      },
      choices = {
        { text = "Can you prove it?", next = "watchers_proof" },
        { text = "The farmers say nobody knows.", next = "BACK", fx = { trait = { skeptical = 1 } } },
      },
    },
    watchers_proof = {
      lines = { { id = "wp_default", text = "I can't, so it stays a guess, and I keep it off the map. Don't say it to Saldean, either; he's angry enough already." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    rogue = {
      lines = { { id = "ro_default", text = "Probably, and that's exactly what worries me about you." } },
      choices = {
        { text = "Then use me. Point me at a camp.", next = "BACK", fx = { affinity = 1, standing = { sentinel_hill = 1 } } },
        { text = "Worried? I'm on your side.", next = "rogue_side" },
      },
    },
    rogue_side = {
      big = true,
      lines = { { id = "rs_default", text = "On your side today, yes. Plenty of these thieves were Stormwind men once, and some laid its stones, I hear, so sides do change." } },
      choices = {
        { text = "Mine won't.", next = "BACK", reply = "I will mark you as fixed, which is rare on this front. Do not make me move the pin.", fx = { affinity = 1, align = { honor = 1 }, learn = { "defias" } } },
        { text = "Fair. Watch me, then.", next = "BACK", reply = "Watch I shall, carefully, as I watch every pin on this map. You will find I seldom miss a thing.", fx = { align = { honor = -1 }, affinity = 2, trait = { witty = 1 }, learn = { "defias" } } },
      },
    },
    hunter = {
      lines = { { id = "hn_default", text = "Then walk it past the Molsen farm at dusk, and if it stiffens, there's a camp. Animals know before maps do." } },
      choices = { { text = "I'll bring you a pin's worth.", next = "BACK", fx = { affinity = 2 } } },
    },
    kaldorei = {
      lines = { { id = "kaldorei_l", text = "And you're welcome to my map, but Westfall's not a forest, it's a field with nowhere to hide, and that changes everything. Here, a scout hides in plain sight, among the scarecrows and the wheat." } },
      choices = {
        { text = "I'll learn to hide among the wheat.", next = "BACK", fx = { affinity = 1 } },
        { text = "A field is just a forest without trees.", next = "BACK", fx = { trait = { witty = 1 } } },
      },
    },
  },

  topics = {
    regard = {
      { id = "dp_rg", text = "You're steady, and Westfall needs steady." },
    },
    grievance = {
      { id = "dp_gv", text = "You've given me cause to doubt, and I doubt hard." },
    },
    deadmines = { { id = "tp_deadmines", text = "The Deadmines are under Moonbrook, and every pin on my map that goes red seems to lead down into them. I've drawn the entrance three times, and every time I'm less sure the mine has only one door." } },
    bloodsail = { { id = "tp_bloodsail", text = "The Bloodsail Buccaneers have been seen along the coast near the lighthouse, and I've started marking their sails. If they ever make common cause with the Defias, I'll need a bigger map and a lot more pins." } },
    si7 = { { id = "tp_si7", text = "SI:7 sends a man to ask for my maps now and then, and he never says why or gives them back. I've started making a second copy, and I'd advise any scout to do the same." } },
    the_stockade = { { id = "tp_the_stockade", text = "Every Defias I've ever seen taken in for the Stockade has been back in Westfall within the season. I mark it on my map with a little black pin, and I'm running out of black pins." } },
    background = { { id = "tp_bg", text = "Before the militia made me a scout, I was a farmer's son who liked walking more than ploughing. They found a use for the walking." } },
    advice = { { id = "tp_ad", text = "Count the bandanas in a camp before you go in, then count them again, because someone's always lying down." } },
    defias = { { id = "tp_defias", text = "They wear red bandanas and good boots, and they've better discipline than they've any right to." } },
    moonbrook = {
      { id = "tp_moonbrook", text = "Every road on my map ends there. That's not a coincidence." },
      { id = "tp_moonbrook2", text = "It's where every thread on my map ends. Want to see?", next = "map" },
    },
    harvest_watchers = {
      { id = "tp_watchers", text = "They don't move like gnolls or men, so I don't map them; I avoid them." },
      { id = "tp_watchers2", text = "Machines in a farmer's field, and I've thoughts on that.", next = "watchers" },
    },
    people_militia = { { id = "tp_militia", text = "They're farmers, mostly, and I'm the one who tells them where not to walk." } },
    _none = { { id = "tp_none", text = "I wouldn't know. My business ends where the coast does." } },
  },
}
