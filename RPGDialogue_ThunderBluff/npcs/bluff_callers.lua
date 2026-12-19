-- Voices that call people onward from the bluffs: Xanis Flameweaver, who sends young shaman to
-- their elements; Bluff Runner Windstrider, the town crier; and Ghede, barking at soil piles on
-- the Elder Rise. Voices: bibles/bluff_callers.md
local P = RPGDialogueAPI:Pack("rpgd.thunderbluff")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Xanis Flameweaver: sends shaman out to Kranal, Islen and Prate.
---------------------------------------------------------------------------
P:NPC {
  key = "xanis", id = TODO_NPC("Xanis Flameweaver"), name = "Xanis Flameweaver",
  bible = "bibles/bluff_callers.md", role = "questgiver", tier = "quest",
  communities = { "thunder_bluff" }, temper = { "warm", "calm" }, values = { "loyal", "honest" },
  notices = { "class", "race" },
  impression = {
    first = "He knows a shaman is ready before they do.",
    third = "{name} met Xanis Flameweaver, a shaman on Thunder Bluff's Spirit Rise who sends young shaman to their elements.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "The fire leaps a little higher when you come, {class}. Sit with me again, and let us talk of what the elements have shown you." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You've come back to my fire. Sit if you must, but the elements are quiet around you today, and I have nothing to add to them." },
    { id = "g_hi", text = "Sit by the fire a while, {class}. It has been burning since morning and it likes company." },
    { id = "g_shaman", when = { class = "SHAMAN" }, text = "The earth is steady under you now, I can see it in the way you stand. Come, let us talk about what comes next." },
  },

  notice = {
    { id = "n_orc", cat = "race", when = { race = "Orc", class = "SHAMAN" },
      text = "An orc shaman, here on the Spirit Rise. Thrall's people relearned the elements from us and from their own grandmothers both, and I'm glad to see it." },
    { id = "n_lock", cat = "class", when = { class = "WARLOCK" },
      text = "The fire leans away from you, stranger. It knows the other kind of flame when it smells it." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Xanis Flameweaver, and I tend the fire on the Spirit Rise and the young shaman who come to sit by it. Earth, fire, water and air each teach a different lesson, and none of them teach it gently." },
        { id = "h_fire", when = { class = "SHAMAN", minLevel = 10, questBefore = TODO_QUEST("Call of Fire") },
          text = "Long has it been since you were last tested, {name}, and I think you are strong enough in the ways of earth to learn fire. Find Kranal Fiss in the Barrens, north of the Crossroads, and tell him I sent you." },
        { id = "h_water", when = { class = "SHAMAN", minLevel = 20, questDone = TODO_QUEST("Call of Fire"), questBefore = TODO_QUEST("Call of Water") },
          text = "Your spirit is already warmed by fire, so it is time to learn about the purity of water. Islen Waterseer keeps a fishing hut on the Barrens coast, south of Ratchet, and she is waiting for you, whether she knows it or not." },
        { id = "h_air", when = { class = "SHAMAN", minLevel = 30, questBefore = TODO_QUEST("Call of Air") },
          text = "The winds of Kalimdor rush to meet you now, and air is the hardest element to hold. Go to the very south of the Barrens and into Thousand Needles, and find Prate Cloudseer." },
      },
      again = {
        { id = "h_again", text = "The fire isn't going anywhere, and neither am I." },
        { id = "h_again2", text = "The flames are listening too, {class}." },
      },
      choices = {
        { text = "What does each element teach?", next = "elements" },
        { text = "How did you earn the name Flameweaver?", next = "name" },
        { text = "What is the Spirit Rise?", next = "rise" },
        { text = "Tell me about Kranal Fiss.", next = "kranal", when = { class = "SHAMAN" } },
        { text = "Tell me about Islen Waterseer.", next = "islen", when = { class = "SHAMAN", minLevel = 20 } },
        { text = "What happens to a shaman who fails a trial?", next = "fail" },
        { text = "Your fire burns without wood.", next = "nowood" },
        { text = "Thrall taught the orcs the old ways again.", next = "thrall_ways", when = { race = "Orc" } },
        { text = "Which element is hardest to teach?", next = "w5_hardest" },
        { text = "I'll leave you to your fire.", next = "END" },
      },
    },
    w5_hardest = {
      lines = { { id = "w5_hardest_l", text = "Air. Fire is eager, earth is patient, water is honest. Air does not want to be taught at all. It comes and goes as it pleases, and a young shaman who tries to hold it ends up holding nothing, and weeping with frustration." } },
      choices = {
        { text = "How do you teach it, then?", next = "w5_hardest2" },
        { text = "The wind has never answered me. What am I doing wrong?", next = "BACK", when = { class = "SHAMAN" }, reply = "Asking. Stop asking, and wait. Air comes to those who have stopped expecting it." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w5_hardest2 = {
      lines = { { id = "w5_hardest2_l", text = "I do not. I bring them to the edge of Spirit Rise on a windy morning and tell them to stand there until they stop trying. Some stand a day. Some stand a season. Then one morning they look up, and the wind is on their shoulder, and they have no idea when it arrived." } },
      choices = {
        { text = "So the lesson is to stop trying to learn.", next = "BACK", reply = "The lesson is to stop forcing. It is a different thing, though it looks the same from outside." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    fail = {
      lines = { { id = "fail_d", text = "They come back to the fire, and they sit with it, and they try again. The elements do not punish failure, {class}, but they do not forget it either, and the second trial is always harder than the first." } },
      choices = {
        { text = "Harder? Why?", next = "fail_harder" },
        { text = "So failure is only a lesson.", next = "BACK", reply = "If you learn it. If you do not, it becomes a habit." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    fail_harder = {
      lines = { { id = "fail_harder_d", text = "A stone in the chest, that is what failure leaves behind. The elements test the heart before they test the hands, and no heart is harder to calm than a frightened one." } },
      choices = {
        { text = "Then I'll calm my heart first.", next = "BACK", reply = "The whole of the lesson, said in a breath." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    nowood = {
      lines = { { id = "nowood_d", text = "It burns on the spirit of fire, which I have asked to stay with me. The wood is only for those who cannot speak to the flame, and once you can, you will never need to gather kindling again." } },
      choices = {
        { text = "Can anyone learn to do it?", next = "nowood_learn" },
        { text = "That must save you a great deal of trouble.", next = "BACK", reply = "A great deal, though I sometimes miss the smell of cedar." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    nowood_learn = {
      lines = { { id = "nowood_learn_d", text = "Any shaman who has earned the fire, yes. But a shaman who asks the flame to stay must also be willing to let it go, and that is harder than it sounds, for fire loves to be kept." } },
      choices = {
        { text = "Fire loves to be kept. I'll remember.", next = "BACK" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    thrall_ways = {
      lines = { { id = "thrall_ways_d", text = "The elements were glad of it when he did. The orcs forgot the spirits when the demons came to them, and Thrall brought them back, and now orc and tauren sit by the same fire and learn the same lessons." } },
      choices = {
        { text = "The spirits forgive, then.", next = "BACK", reply = "They forgive those who return. That is all they have ever asked." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    elements = {
      lines = { { id = "el_default", text = "Earth teaches patience and stubbornness, fire teaches that destruction and creation are one breath, water teaches renewal, and air teaches that nothing can be held for long. A shaman who learns only one lesson is a danger to everyone near him." } },
      choices = {
        { text = "Fire seems the most dangerous lesson.", next = "fire" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    fire = {
      big = true,
      lines = { { id = "fi_default", text = "Fire is the one young shaman love best and understand least. Some think fire must be mastered and held tight, and others say it must be let run, because a fire held too tightly goes out." } },
      choices = {
        { text = "A shaman must master the fire, always.", next = "BACK", reply = "Many shaman have said so, and the fire has burned many of them for it. Hold it firmly if you must, but never so tightly that it has nothing left to give you.", fx = { align = { order = 1 } } },
        { text = "Fire has to run free, or it isn't fire.", next = "BACK", reply = "You speak like someone the fire has already chosen. Let it run, then, but run beside it, or you will find it has run straight through your village.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    name = {
      lines = { { id = "na_default", text = "When I was young I tried to weave a fire into a rope to show off for a girl at Bloodhoof, and I burned down half her family's tent. The name was a joke, and then it stuck, and now the young ones think it means something grand." } },
      choices = { { text = "I'd like to talk about something else, Xanis.", next = "BACK" } },
    },
    rise = {
      lines = { { id = "ri_default", text = "The Spirit Rise is where we keep the Pools of Vision and where the dead are remembered, and lately it is also where the Forsaken come to study with the shaman. Some of the elders don't like that, but the spirits haven't complained." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    kranal = {
      lines = { { id = "kr_default", text = "Kranal Fiss is an orc who lives north of the Crossroads, strong in the ways of the elements and stronger in his opinions. He will send you to Telf Joolam at the Shrine of the Dormant Flame in Durotar, and then you'll walk a long way for a little fire." } },
      choices = { { text = "I'd like to talk about something else, Xanis.", next = "BACK" } },
    },
    islen = {
      lines = { { id = "is_default", text = "Islen Waterseer is the oldest friend I have, and the spirits of water listen to her the way children listen to a grandmother. She lives alone on the coast, among the humans' patrols, and she says she has never once been afraid of them." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I walked the four elements when the tauren still wandered, and I've been sending others after them ever since." } },
    advice = { { id = "tp_ad", text = "Never call on an element you haven't thanked, {class}. They remember rudeness longer than we do." } },
    _none = { { id = "tp_none", text = "The fire hasn't told me about that, and I haven't asked it." } },
  },
}

---------------------------------------------------------------------------
-- Bluff Runner Windstrider: Thunder Bluff's town crier.
---------------------------------------------------------------------------
P:NPC {
  key = "windstrider", id = TODO_NPC("Bluff Runner Windstrider"), name = "Bluff Runner Windstrider",
  bible = "bibles/bluff_callers.md", role = "questgiver", tier = "quest",
  communities = { "thunder_bluff" }, temper = { "cheerful", "proud" }, values = { "loyal" },
  notices = { "class", "weary" },
  impression = {
    first = "He is breathless, cheerful and very proud of how fast he is.",
    third = "{name} met Bluff Runner Windstrider, the town crier of Thunder Bluff.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "There you are, hero! I've run the rises twice today just to find you, and I've the freshest news in all of Kalimdor." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Here for the news, hero? I've news for everyone, so listen if you like, but don't expect me to slow down for you." },
    { id = "g_hi", text = "Hear ye, hero, hear ye! I've fresh news from both continents and further besides, and it's yours for the listening!" },
    { id = "g_back", when = { metBefore = true }, text = "Oh, it's you! I've run the rises twice since we last spoke, and there's fresh news, I promise." },
  },

  notice = {
    { id = "n_weary", cat = "weary", when = { minLevel = 20 },
      text = "You look like you've walked further than I've run, and I've run a long way. Where have you been?" },
  },

  start = "hello",
  nodes = {
    x7_deso = {
      lines = { { id = "x7_deso_l", text = "Grim news, hero! The centaur clans of Desolace are at war with each other, the Kolkar against the Gelkis against the Magram, and Shadowprey Village on the coast sends word that the Horde could use the quarrel, if anyone is bold enough." } },
      choices = {
        { text = "Use it? Play one clan against the other?", next = "x7_deso2" },
        { text = "I've been to Shadowprey. It's as bleak as they say.", next = "x7_deso2", when = { minLevel = 30 } },
        { text = "Let me take this another way, Windstrider.", next = "BACK" },
      },
    },
    x7_deso2 = {
      lines = {
        { id = "x7_deso2_l", text = "The traders say so, though the elders don't like the sound of it. Centaur killed half the tribes' grandparents, so there's no love lost, but setting them on each other sits ill with some." },
        { id = "x7_deso2_hi", when = { minLevel = 30 }, text = "Then you've seen the grey dust and the dead trees for yourself, and the clans circling each other. The traders say the Horde should set them at each other's throats, and the elders don't like the sound of it." },
      },
      choices = {
        { text = "Let the centaur bleed each other dry.", next = "BACK", reply = "Plenty on the bluff agree with you! I'll keep shouting the news, and someone else can decide.", fx = { align = { light = -1 } } },
        { text = "The Horde should fight its own battles.", next = "BACK", reply = "The old warriors on Hunter Rise say the same. Honour won't win Desolace, they're told, and they say it'll keep it.", fx = { align = { light = 1 } } },
        { text = "Let me hear about something else.", next = "BACK" },
      },
    },
    x7_source = {
      lines = { { id = "x7_source_l", text = "From Tal's wind riders, mostly, who carry the letters in from the Crossroads and Orgrimmar. I meet every flight at the High Rise, and the riders have learned that if they tell me first, they won't be asked the same thing a hundred times on the way to the inn." } },
      choices = {
        { text = "Do you ever get the news wrong?", next = "x7_source2" },
        { text = "So you're the riders' shield against questions.", next = "BACK", reply = "Their shield, and their echo! I got it wrong only once, when a quilboar raid became the fall of the Crossroads, and the elders made me run every rise again with the truth." },
        { text = "Never mind where it comes from.", next = "BACK" },
      },
    },
    x7_source2 = {
      lines = { { id = "x7_source2_l", text = "Once! A rider said the Crossroads had been overrun, and I ran every rise with it before the next flight came in to say it was only a quilboar raid on the watering hole. The elders made me run them all again with the truth, slower, which was the worst part." } },
      choices = {
        { text = "Wait for the second rider next time.", next = "BACK", reply = "Now I always do, hero! Well, nearly always." },
        { text = "I have another question for you, then.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Bluff Runner Windstrider, and I carry word from the lifts to the rises and back again faster than anyone on the bluff. The Horde is pushing outward on every side, and every outpost wants strong hands." },
        { id = "h_young", when = { minLevel = 20, maxLevel = 30 },
          text = "Attention, young adventurer! The wilds of Ashenvale await you, and the Horde has outposts at Splintertree and on the Zoram Strand. Senani Thunderheart at Splintertree Post is looking for those who would join the hunt." },
        { id = "h_feralas", when = { minLevel = 40, maxLevel = 50 },
          text = "News from the south! Camp Mojache stands in Feralas now, and the frontier there is wide open for those with the nerve for it." },
        { id = "h_plague", when = { minLevel = 50 },
          text = "A call to arms! The Plaguelands need every strong arm the Horde can send, and the Forsaken would welcome help against the Scourge." },
      },
      again = {
        { id = "h_again", text = "More news? I have plenty, and I talk as fast as I run!" },
        { id = "h_again2", text = "I've heard it all this morning, hero, so try me." },
      },
      choices = {
        { text = "What's the news from Ashenvale?", next = "ashenvale" },
        { text = "What's happening in Feralas?", next = "feralas" },
        { text = "What about the Plaguelands?", next = "plague" },
        { text = "What exactly is a Bluff Runner?", next = "runner" },
        { text = "I could run these rises faster than you.", next = "race", when = { race = "Tauren" } },
        { text = "Is there any word out of Orgrimmar?", next = "org", when = { race = { "Orc", "Troll" } } },
        { text = "Do you carry news down to the Pools of Vision?", next = "pools", when = { race = "Scourge" } },
        { text = "How fast have you run the rises, at your best?", next = "w5_fast" },
        { text = "Any news out of Desolace?", next = "x7_deso" },
        { text = "Where does all your news come from?", next = "x7_source" },
        { text = "Thanks for the news.", next = "END" },
      },
    },
    w5_fast = {
      lines = { { id = "w5_fast_l", text = "From the lift to Hunter Rise and back to the Elder Rise before the Honor Guard finished their morning greeting. That's three bridges, two climbs and one very startled Bluffwatcher. I still have the bruise from the corner I took too fast." } },
      choices = {
        { text = "Who timed you?", next = "w5_fast2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    w5_fast2 = {
      lines = { { id = "w5_fast2_l", text = "Nobody, which is the trouble! Everyone says they believe me, and then they smile in that tauren way. One day I'll find someone with a good sand-glass and a slow mind and run it again. Then they'll put it in the songs." } },
      choices = {
        { text = "Run it again, and I'll count for you.", next = "BACK", reply = "You will? Wonderful! I'll tell everyone I have a witness. Don't blink." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ashenvale = {
      lines = { { id = "as_default", text = "Splintertree Post stands strong north of the Barrens, and the Warsong cut timber for the Horde under the night elves' very noses. Senani Thunderheart runs a hunt there for those who want to prove themselves, and she's always short of hunters." } },
      choices = {
        { text = "Should we be cutting the night elves' forest?", next = "forest" },
        { text = "I'd like to talk about something else.", next = "BACK", fx = { learn = { "warsong" } } },
      },
    },
    forest = {
      big = true,
      lines = { { id = "fo_default", text = "The elders argue about it every evening, and I only carry the news, I don't choose it. The Warchief says the Horde needs timber to live, and the night elves say every tree is sacred, and somebody always ends up dead." } },
      choices = {
        { text = "The Horde needs timber. Ashenvale has plenty.", next = "BACK", reply = "Many in the Horde agree, and the Warchief must feed and house his people. Only remember that the Sentinels count every tree, and they count the dead as well.", fx = { align = { light = -1 } } },
        { text = "We should leave their forest alone.", next = "BACK", reply = "Half the elders would cheer to hear you, and the other half would call you soft. I only cry the news, but I would be glad to cry less of it from Ashenvale.", fx = { align = { light = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK", fx = { learn = { "warsong" } } },
      },
    },
    feralas = {
      lines = { { id = "fe_default", text = "Camp Mojache stands among the Grimtotem's old haunts and the ogres of Dire Maul, and they say the forests there grow trees taller than the bluff. It's a new frontier, and the Horde wants it held." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    plague = {
      lines = { { id = "pl_default", text = "The Scourge still holds the east of Lordaeron, and the Forsaken fight it every day from their outposts. The Horde has called for heroes to go and help, and those who return speak of it very quietly." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    runner = {
      lines = { { id = "ru_default", text = "We carry word up and down the rises, because the lifts are slow and the elders are impatient. I've run from the Elder Rise to the Hunter Rise and back before the kettle boiled, and I'll do it again for anyone who doubts me." } },
      choices = {
        { text = "I doubt you.", next = "doubt" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    doubt = {
      lines = { { id = "do_default", text = "Then watch the Hunter Rise bridge at sunset, hero, and you'll see a blur, and that blur will be me. I won't wave, though, because the wind would knock me clean off the bridge." } },
      choices = { { text = "Can we turn to something else, Windstrider?", next = "BACK" } },
    },
    race = {
      lines = {
        { id = "race_d", text = "Ha! Every calf on the bluff has tried, and every one of them is bent double by the second bridge. Meet me at the totem on the high rise at dawn some day, and we will see which of us still has breath to call the news at the far end." },
      },
      choices = {
        { text = "At dawn, then. Bring water.", next = "BACK", fx = { affinity = 1, trait = { brave = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    org = {
      lines = {
        { id = "org_d", text = "Word comes in faster than I can call it. The Warchief's riders say the city grows by the week, and that there is work for every pair of hands in the Barrens and beyond, so nobody up here need sit idle." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    pools = {
      lines = {
        { id = "pools_d", text = "As far as the top of the ramp, and then I shout it down. Your apothecaries listen politely and never ask me to repeat anything, which makes them the best audience on the bluff." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I ran messages for Cairne's war bands when we still lived on the plains. The bluff is smaller, but the stairs are worse." } },
    advice = { { id = "tp_ad", text = "Never stop at the top of a lift to catch your breath, hero, someone will always walk into you." } },
    _none = { { id = "tp_none", text = "No news on that, I'm afraid, but ask me tomorrow, because I'll have run past someone who knows." } },
  },
}

---------------------------------------------------------------------------
-- Ghede: barks at Un'Goro soil on the Elder Rise for the Cenarion Circle.
---------------------------------------------------------------------------
P:NPC {
  key = "ghede", id = TODO_NPC("Ghede"), name = "Ghede",
  bible = "bibles/bluff_callers.md", role = "questgiver", tier = "quest",
  communities = { "thunder_bluff" }, temper = { "gruff", "sharp" }, values = { "practical", "loyal" },
  notices = { "class", "kit" },
  impression = {
    first = "He calls everyone Private and is sarcastic about everything.",
    third = "{name} met Ghede, who keeps the Cenarion Circle's Un'Goro soil piles on Thunder Bluff's Elder Rise.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Private! You came back with dirt on your boots! That's the closest thing to a compliment you'll get from me." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back on my dig, Private? Don't stand there admiring my dirt, because it still won't pile itself, and you're no help to it." },
    { id = "g_hi", text = "You there, Private! Don't just stand there admiring my dirt, it won't pile itself." },
    { id = "g_soil", when = { questActive = TODO_QUEST("Un'Goro Soil") }, text = "Twenty samples, Private, not nineteen, not twenty-one, and dirt from Un'Goro, not dirt from my own rise." },
  },

  notice = {
    { id = "n_druid", cat = "class", when = { class = "DRUID" },
      text = "You're one of Hamuul's druids, and you'll want to tell me how to pile soil properly. Don't." },
    { id = "n_kit", cat = "kit", when = { durability = { max = 0.3 } },
      text = "Your gear's in tatters, Private. Did somebody's dirt fight back?" },
  },

  start = "hello",
  nodes = {
    gd_brave = {
      lines = {
        { id = "gd_brave_l", narr = "He leans on his shovel, and for once the scowl softens.", text = "A young one from Bloodhoof named Teshka, who could not march in a straight line to save her life. She fell over her own spear for a month, and then she held the gate at Camp Taurajo against a Kolkar raid with three other braves. I shouted at her more than any brave I ever had, Private, and I was right to." },
      },
      choices = {
        { text = "Where is she now?", next = "gd_br_now" },
        { text = "You shouted at her more than the others?", next = "gd_br_shout" },
        { text = "Drill makes a brave. You did right by her.", next = "gd_br_drill", fx = { align = { order = 1 } } },
        { text = "Courage can't be drilled in. She had it already.", next = "gd_br_spirit", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else, Ghede.", next = "BACK" },
      },
    },
    gd_br_now = {
      lines = { { id = "gd_br_now_l", text = "Leading her own patrol out of Taurajo, and sending me a letter every spring to tell me how she shouts at her own braves. That's how you know you did the job, Private. They take the shouting with them and pass it down." } },
      choices = {
        { text = "That's a fine legacy.", next = "BACK", reply = "A loud one, anyway, which is the same thing in the army.", fx = { affinity = 1 } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    gd_br_shout = {
      lines = { { id = "gd_br_shout_l", text = "Worth every bellow, Private. Nobody wastes breath on a brave who'll quit; you save it for the ones who might be great with a push. Worry the day I go quiet on you." } },
      choices = {
        { text = "Then shout away.", next = "BACK", reply = "Oh, I intend to, Private. I've thirty years of it saved up.", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    gd_br_drill = {
      lines = { { id = "gd_br_drill_l", narr = "He thumps the shovel's handle against the ground in approval.", text = "Finally, a Private who listens! Drill is what keeps a brave standing when everything in them wants to run. Teshka didn't hold that gate on talent; she held it because she had done it a thousand times in the mud with me bellowing at her." } },
      choices = {
        { text = "Mud and bellowing. I'll remember that.", next = "BACK", reply = "See that you do. There will be a test, and it will involve dirt." },
        { text = "Let me ask you another question.", next = "BACK" },
      },
    },
    gd_br_spirit = {
      lines = { { id = "gd_br_spirit_l", text = "Spirit! Every Private who ever fell over a spear thinks the Earth Mother will catch them. She had courage, aye, but courage without drill is only a brave dying bravely. I gave her a way to live through it." } },
      choices = {
        { text = "That's a fair point, Ghede.", next = "BACK", reply = "It's a fair point, all right. I've had thirty years to sharpen it." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Ghede, and I keep the Circle's soil on this rise, because somebody has to, and the druids are too busy thinking. Arch Druid Runetotem wants Un'Goro soil studied in large quantities, and large quantities need someone shouting at them." },
        { id = "h_done", when = { questDone = TODO_QUEST("Un'Goro Soil") },
          text = "Oh, splendid work, Private {name}, dropping the sacks at the bottom and leaving me to haul them up! I suppose the Great Spirits will carry them for me, will they? Go on, the Arch Druid wants a word with you." },
      },
      again = {
        { id = "h_again", text = "Still here, Private? Ask, then, and quickly." },
        { id = "h_again2", text = "Well? The dirt's waiting, and so am I." },
      },
      choices = {
        { text = "Why does the Circle want dirt?", next = "soil" },
        { text = "Who was the best brave you ever trained?", next = "gd_brave" },
        { text = "Private? I never enlisted.", next = "private" },
        { text = "Do you want help with the piles?", next = "piles" },
        { text = "Hamuul's druids sent me to help.", next = "druids", when = { class = "DRUID" } },
        { text = "How long have you been hauling dirt?", next = "howlong" },
        { text = "You seem to enjoy complaining.", next = "complain" },
        { text = "What's the worst thing you've found in the soil, Private?", next = "w5_worst" },
        { text = "I'll get out of your way.", next = "END" },
      },
    },
    w5_worst = {
      lines = { { id = "w5_worst_l", text = "A live centipede the length of my arm, Private, curled up in a sack of Un'Goro dirt that somebody forgot to sift. It came out of the pile at my feet, looked at me, and went straight up my leg. I did not scream. I made a tactical noise." } },
      choices = {
        { text = "What happened to the centipede?", next = "w5_worst2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w5_worst2 = {
      lines = { { id = "w5_worst2_l", text = "Bashana took it to the druids, who studied it for three weeks and pronounced it \"a very large centipede\". Three weeks, Private. I could have told them that in the time it took to climb my leg. That is the Cenarion Circle for you." } },
      choices = {
        { text = "A tactical noise is a perfectly good response.", next = "BACK", reply = "Well said, Private. You may go far, if you keep away from the dirt piles." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    howlong = {
      lines = { { id = "howlong_d", text = "Since the Circle decided that Un'Goro soil was the key to everything, Private, which feels like forever. Every sack comes up the lifts from the crater by caravan, and every sack is heavier than the last, and every one of them is mine to sort." } },
      choices = {
        { text = "Tell me about this Un'Goro soil.", next = "howlong_ungoro" },
        { text = "That's a lot of dirt.", next = "BACK", reply = "Oh, you noticed! I'll have them carve that on my grave." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    howlong_ungoro = {
      lines = { { id = "howlong_ungoro_d", text = "Ever seen a flower bigger than a kodo, Private? Un'Goro grows things that won't grow anywhere else, and the druids want to know why. They've got theories, I've got dirt under my nails, and between us we're almost making progress." } },
      choices = {
        { text = "Almost is something.", next = "BACK", reply = "Almost is all I ever get. I'm used to it." },
        { text = "Let me ask you another question.", next = "BACK" },
      },
    },
    complain = {
      lines = { { id = "complain_d", text = "Enjoy it? Private, it's the only thing that keeps me sane. The day I stop complaining about the dirt, I start thinking about it, and the day after that I go and join the quilboar." } },
      choices = {
        { text = "You like your work, really.", next = "complain_like" },
        { text = "I'd complain too, in your place.", next = "BACK", reply = "Finally, someone with sense! I knew you'd be useful for something." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    complain_like = {
      lines = { { id = "complain_like_d", text = "Don't you dare tell anyone that, Private. If the druids found out I liked it, they'd give me twice as much, and I'd have nothing left to complain about." } },
      choices = {
        { text = "Your secret's safe with me.", next = "BACK" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    soil = {
      lines = { { id = "so_default", text = "The soil of Un'Goro Crater is enriched with magic, they say, and things grow there that grow nowhere else. The Circle thinks it can learn something from it, and I think it's dirt, but I'm not paid to think." } },
      choices = {
        { text = "What do you think they'll learn?", next = "soil2" },
        { text = "I have another question for you.", next = "BACK", fx = { learn = { "cenarion_circle" } } },
      },
    },
    soil2 = {
      lines = { { id = "s2_default", text = "Hamuul talks of the land healing, and of old powers in the crater, and of things buried under Silithus that frighten even the dragons. Mostly I think he wants to grow a better squash, and I'll keep that between us." } },
      choices = { { text = "I had something else on my mind, Ghede.", next = "BACK", fx = { learn = { "cenarion_circle" } } } },
    },
    private = {
      lines = { { id = "pr_default", text = "Old habits, Private. I drilled braves for Cairne's war bands against the centaur, and habits are harder to kill than centaur ever were. Anyone who carries soil for me is a private. The soil is the sergeant." } },
      choices = {
        { text = "And what does that make you?", next = "private2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    private2 = {
      lines = { { id = "p2_default", text = "The only one on this rise who knows how to make a proper pile, Private. Don't let the druids tell you any different." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    piles = {
      big = true,
      lines = { { id = "pi_default", text = "Do I want help? Every Private who's ever dropped soil here has walked off and left me to haul it up alone, so yes, I'd like help, if you're offering, which you aren't." } },
      choices = {
        { text = "I am offering. Hand me a shovel.", next = "BACK", reply = "Well, that's a first, and I'll believe it when the dirt moves. The shovel's by the pile, and mind you don't scatter any, because the Circle counts every handful.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Hauling dirt is your job, not mine.", next = "BACK", reply = "There it is, same as every Private, and I'd have bet my boots on it. Go on, then, walk off, and the dirt and I will keep each other company again.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    druids = {
      lines = { { id = "dr_default", text = "Hamuul's druids sent you to help, did they? Then pick up a sack and stop telling me about the Emerald Dream, because the Emerald Dream doesn't carry dirt." } },
      choices = { { text = "Let me ask you about something else, Ghede.", next = "BACK" } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "Thirty years drilling braves, and now I drill dirt. The dirt listens better." } },
    advice = { { id = "tp_ad", text = "Lift with the legs, Private, not with the back. Nobody ever listens to that one." } },
    _none = { { id = "tp_none", text = "I don't know, Private, and I don't have to, because I have dirt to see to." } },
  },
}
