-- Two tauren on the Barrens coast south of Ratchet: Islen Waterseer, who teaches young shaman
-- the purity of water, and Mahren Skyseer, Jorn's sister, who hunts Isha Awak. Voices: bibles/south_coast_seers.md
local P = RPGDialogueAPI:Pack("rpgd.barrens")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Islen Waterseer: shaman of water, alone by her fishing hut.
---------------------------------------------------------------------------
P:NPC {
  key = "islen", id = TODO_NPC("Islen Waterseer"), name = "Islen Waterseer",
  bible = "bibles/south_coast_seers.md", role = "questgiver", tier = "quest",
  temper = { "calm", "warm" }, values = { "honest", "loyal" },
  notices = { "class", "kit" },
  impression = {
    first = "She seems entirely unafraid of the human patrols on her beach.",
    third = "{name} met Islen Waterseer, a tauren shaman of water who lives by the sea on the Barrens coast.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "The tide brought you back to me, {class}, and I'm glad of it. Sit by the water a while; the sea is in a gentle mood tonight." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You've come back along my shore, I see. The water is uneasy around you today, so say what you need and let it settle." },
    { id = "g_hi", text = "Come and sit by the water, {class}. The tide is turning, and it's a good hour for talking." },
    { id = "g_shaman", when = { class = "SHAMAN" }, text = "I felt you coming along the shore, little one. The water always tells me when a shaman is near." },
    { id = "g_felwood", when = { questActive = TODO_QUEST("Seeking Spiritual Aid") }, text = "You carry water from a moonwell, and it is sick. Greta Mosshoof sent you from Felwood, didn't she? Give it to me gently." },
  },

  notice = {
    { id = "n_kit", cat = "kit", when = { durability = { max = 0.3 } },
      text = "You're battered, {class}, and salt water will sting those cuts. Wash them anyway, because it heals as well as it hurts." },
    { id = "n_druid", cat = "class", when = { class = "DRUID" },
      text = "You smell of the moonwells, druid. Greta Mosshoof is an old friend of mine, if you've walked in Felwood." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_dd_drowned", when = { deathCause = "drowning" },
          text = "The sea took your breath not long ago, I think. I can see it in the way you stand, like someone listening for a wave behind them, so be gentle with yourself; water does not hate you, it simply does not know you yet." },
        { id = "h_default", key = true, text = "I am Islen Waterseer, and I listen to the spirits of water, which is a slower conversation than most people have patience for. I live out here because the sea is the oldest voice in Kalimdor, and the Barrens are very dry." },
        { id = "h_call", when = { class = "SHAMAN", questActive = TODO_QUEST("Call of Water") },
          text = "Searn Firewarder sent you, or Xanis Flameweaver, and either way it is time you learned about water. Water means rebirth, little one, but only when it is pure, and polluted water can devastate everything it touches." },
        { id = "h_totem", when = { class = "SHAMAN", questDone = TODO_QUEST("Call of Water") },
          text = "You carry your water totem now, and you've seen what corruption does to a sacred pool. Pure water gives life back to those who are dying, so use it well." },
      },
      again = {
        { id = "h_again", text = "Is there more on your mind? The tide has time, and so do I." },
        { id = "h_again2", text = "Speak freely. The sea is listening, and so am I." },
      },
      choices = {
        { text = "What does water teach a shaman?", next = "water" },
        { text = "Aren't you afraid out here, among the humans?", next = "humans" },
        { text = "Who is Brine?", next = "brine", when = { class = "SHAMAN" } },
        { text = "Can you cleanse Felwood's water?", next = "felwood", when = { questActive = TODO_QUEST("Seeking Spiritual Aid") } },
        { text = "How do you know Xanis Flameweaver of Thunder Bluff?", next = "xanis" },
        { text = "Mahren Skyseer lives along this coast too.", next = "mahren" },
        { text = "What does the sea say, today?", next = "sea" },
        { text = "The Manifestation you call at the Tidus Stair. What is it to you?", next = "w5_manif" },
        { text = "I'll leave you to the tide.", next = "END" },
      },
    },
    w5_manif = {
      lines = { { id = "w5_manif_l", text = "A guest, and a very old one. When I hold up fouled water from the wells and ask, the sea sends something of itself to taste it. It does not serve me. It answers because it is curious about the land, the way the land is curious about the sea." } },
      choices = {
        { text = "Is it dangerous to call it?", next = "w5_manif2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    w5_manif2 = {
      lines = { { id = "w5_manif2_l", text = "Only if you forget that it is the sea. The sea does not hate anyone, and it does not love anyone either. If I asked it for more than a taste of the wells, it might give me more than I could stand on. So I ask small, and I thank it, and I let it go." } },
      choices = {
        { text = "Ask small and give thanks. The spirits deserve respect.", next = "BACK", reply = "Yes. That is the whole of the shaman's road, in one breath.", fx = { align = { order = 1 } } },
        { text = "A shaman's strength is in commanding the elements, not asking.", next = "BACK", reply = "Some believe so. The sea has drowned a few of them, quite politely.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    water = {
      lines = { { id = "wa_default", text = "That it flows, it erodes, and it makes clean all manner of things, and that its power to heal and replenish has no equal. Learn too that poisoned water can ruin a land, and you'll understand why it must be guarded." } },
      choices = {
        { text = "Guarded from whom?", next = "purity" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    purity = {
      big = true,
      lines = { { id = "pu_default", text = "From the plague in the north, from the fel in Felwood, and from those who dump their wastes in rivers because rivers carry them away. Some shaman say we must cleanse what others foul, and others say we must punish those who foul it, and I've never been sure which." } },
      choices = {
        { text = "Cleanse it and teach them. Punishment fixes nothing.", next = "BACK", reply = "The water would agree with you, I think, because it never punishes, it only carries and cleans. Perhaps you've given me the answer I couldn't find alone here by the shore.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Those who poison the water should pay for it.", next = "BACK", reply = "Many would say so, and when I see a poisoned stream I feel the same anger. But the water does not heal faster because someone has suffered for fouling it, and that troubles me.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    humans = {
      lines = { { id = "hu_default", text = "The soldiers from Northwatch walk my beach sometimes, and they look at my hut, and they walk on. I've never given them reason to stop, and the sea would not like it if they did." } },
      choices = { { text = "I had something else on my mind, Islen.", next = "BACK" } },
    },
    brine = {
      lines = { { id = "br_default", text = "Brine lives deep in the southern Barrens, alone, with the quilboar all around her and no protection but what she makes. She'll ask you why you've come, and you'd do well to have an honest answer." } },
      choices = {
        { text = "And after Brine?", next = "silverpine" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    silverpine = {
      lines = { { id = "si_default", text = "There's a shrine on the Silverpine coast, west of the Sepulcher, where the plague has tainted the pool and the spirits there no longer speak to our people. You'll take Brine's water and set it right, and then you'll bring me the proof." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    felwood = {
      lines = { { id = "fe_default", text = "It is not for me to decide if this water will be made pure, only to ask the spirits of water and let them judge whether the cause is just. Stopping the malice in Felwood seems noble enough, so give me a moment, and we'll hear what they say." } },
      choices = { { text = "Let me ask you about something else, Islen.", next = "BACK" } },
    },
    xanis = {
      lines = { { id = "xa_default", text = "Xanis and I sat by the same fire as children, before the tauren had a bluff to call home. He went up to the Spirit Rise to teach, and I came down to the sea to listen, and we both think the other chose wrongly." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    mahren = {
      lines = { { id = "mh_default", text = "She does, further up the shore, and she listens to the wind as I listen to the tide. We share fish and silence, and once a season we share a fire and tell each other what the spirits have said. Hers talk more than mine, and they gossip." } },
      choices = {
        { text = "What do the winds gossip about?", next = "mahren2" },
        { text = "Two seers on one shore. The spirits must be busy.", next = "BACK", reply = "Busy enough, but Mahren and I listen to different voices. She hears the wind, and I hear the sea." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    mahren2 = {
      lines = { { id = "mh2_default", text = "About the island to the south, where the wind smells of blood and goblin coin, and about the soldiers at Northwatch, who curse in their sleep. Mahren hears more of the world than I do, and she chooses to stay out of it, as I do. We are well matched." } },
      choices = { { text = "Well matched. Something else.", next = "BACK" } },
    },
    sea = {
      lines = { { id = "se3_default", text = "That a storm is coming from the south in three days, and that the fish have gone deep. It says what it always says, little one, that it was here before us and will be here after, and that we should listen while we can." } },
      choices = {
        { text = "Does the sea ever speak of anything else?", next = "sea2" },
        { text = "I'll keep off the boats for three days, then.", next = "BACK", reply = "Wisely chosen. The sea does not warn twice, and it does not warn everyone." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    sea2 = {
      lines = { { id = "se4_default", text = "Sometimes it speaks of the drowned, the sailors from the ships Northwatch sank, who lie off this shore. I sing to them on the darkest nights, so they know someone remembers. The humans in the fort hear me and think it is the wind." } },
      choices = {
        { text = "I'm a shaman. Could I sing with you some night?", next = "BACK", reply = "You could, little one, if you come gently. The drowned do not mind new voices.", when = { class = "SHAMAN" } },
        { text = "I had something else on my mind, Islen.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I was born on the plains of Mulgore, and I followed the rivers until they reached the sea, and then I stopped." } },
    advice = { { id = "tp_ad", text = "Drink only from running water in the Barrens, {class}. The oases are sick, and they'll make you sick too." } },
    _none = { { id = "tp_none", text = "The sea hasn't spoken to me of that, and I won't guess." } },
  },
}

---------------------------------------------------------------------------
-- Mahren Skyseer: Jorn's sister, hunter of the great beasts of the sea.
---------------------------------------------------------------------------
P:NPC {
  key = "mahren", id = TODO_NPC("Mahren Skyseer"), name = "Mahren Skyseer",
  bible = "bibles/south_coast_seers.md", role = "questgiver", tier = "quest",
  temper = { "calm", "proud" }, values = { "honest", "brave" },
  notices = { "class", "pet" },
  impression = {
    first = "She speaks of her prey with a reverence that borders on love.",
    third = "{name} met Mahren Skyseer, a tauren hunter of sea beasts and sister of Jorn Skyseer.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Quiet, {class}, and come stand by me. The water is calm today, and I'd sooner share it with you than anyone else on this coast." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You return. Keep still and keep quiet; the beasts in this water can tell a careless hunter from a mile off." },
    { id = "g_hi", text = "Quiet, {class}. Look at the water, there, past the rocks, and tell me what you see." },
    { id = "g_jorn", when = { questActive = TODO_QUEST("Mahren Skyseer") }, text = "My brother sent you, did he? Then you've earned Jorn's respect, and you have mine as well." },
  },

  notice = {
    { id = "n_pet", cat = "pet", when = { class = "HUNTER", pet = { type = "Beast" } },
      text = "{pet} keeps staring at the sea. Clever beast, it knows what's out there better than you do." },
  },

  start = "hello",
  nodes = {
    ms_shore = {
      lines = {
        { id = "mst_default", narr = "She plants the butt of her spear in the wet sand and leans on it.", text = "The first time I saw it, as a calf following my father to the coast, I could not stop looking. The plains are wide, but the sea is deep, and I wanted to know what lived at the bottom of it. Some elders still think a kodo kicked me in the head as a child." },
      },
      choices = {
        { text = "What do the elders say about it?", next = "ms_sh_elders" },
        { text = "What lives at the bottom, then?", next = "ms_sh_deep" },
        { text = "A tauren's place is with her tribe, on the plains.", next = "ms_sh_tribe", fx = { align = { order = 1 } } },
        { text = "Go where your heart leads. The Earth Mother made the sea too.", next = "ms_sh_heart", fx = { align = { order = -1 } } },
        { text = "I'd like to ask about something else.", next = "BACK" },
      },
    },
    ms_sh_elders = {
      lines = { { id = "msshelders_default", text = "That the Earth Mother gave our people the grass and the open sky, and that the sea belongs to other spirits who do not know us. An elder of my clan told my mother I would come home smelling of fish and talking to murlocs, and only half of that has come true." } },
      choices = {
        { text = "Which half came true?", next = "BACK", reply = "The fish, {class}. I have never once spoken to a murloc, though they shriek at me often enough.", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ms_sh_deep = {
      lines = { { id = "msshdeep_default", text = "I have never reached it, and I never will, because a tauren sinks like a stone. But Isha Awak rises from it, and the makrura, and sometimes the nets bring up shells in colours no plainswalker has ever seen. That is enough to keep me wondering." } },
      choices = {
        { text = "Wondering suits a hunter.", next = "BACK", reply = "The hunter who stops wondering stops seeing, and then the prey finds her first.", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    ms_sh_tribe = {
      lines = { { id = "msshtribe_default", text = "Jorn would clap you on the back for saying it. I have not forgotten my tribe, and I send meat and hides to Camp Taurajo every season, but a hunter who stays only where she is told is just a herder with a spear." } },
      choices = {
        { text = "Even so, they must miss you.", next = "BACK", reply = "Every day, and I miss them, and the sea does not care about either. That is the bargain I made." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ms_sh_heart = {
      lines = { { id = "msshheart_default", text = "That is what I tell the elders, though not so gently. I think the Earth Mother's arms reach all the way down into the water, or Isha Awak would not have a heart worth hearing." } },
      choices = {
        { text = "Then the sea is as sacred as the plains.", next = "BACK", reply = "To me it is. Say so at Thunder Bluff, and watch the elders' ears go flat.", fx = { affinity = 1 } },
        { text = "I have another question for you, Mahren.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Mahren Skyseer, and I hunt where the land ends and the deep water begins. My brother Jorn teaches the young hunters at Camp Taurajo, and I teach the few who are willing to get wet." },
        { id = "h_hunter", when = { ["not"] = { questDone = TODO_QUEST("Isha Awak") }, class = "HUNTER", questDone = TODO_QUEST("Mahren Skyseer") },
          text = "A true hunter can stalk prey down any path, over mountains, through swamps and into the sea. Are you ready to tread farther down the hunter's path?" },
        { id = "h_heart", when = { questDone = TODO_QUEST("Isha Awak") },
          text = "Isha Awak's heart beat for you, and now something of him stays with you. I can see him behind your eyes, and one day, if you're patient, your eyes will learn to see as his did." },
      },
      again = {
        { id = "h_again", text = "Keep your voice low, for the sea carries sound." },
        { id = "h_again2", text = "The tide is patient, {class}, and so am I." },
      },
      choices = {
        { text = "A tauren hunting the sea? I'd have thought the plains called you.", next = "ms_shore" },
        { text = "Who is Isha Awak?", next = "isha" },
        { text = "Tell me about your brother.", next = "jorn" },
        { text = "How does anyone hunt in the sea?", next = "sea" },
        { text = "What does it mean, to learn to see?", next = "see", when = { questDone = TODO_QUEST("Isha Awak") } },
        { text = "Islen Waterseer listens to the tide further down the shore.", next = "islen" },
        { text = "What else hunts in these shallows?", next = "shallows" },
        { text = "Do the murlocs along this coast trouble you?", next = "w5_murloc" },
        { text = "I'll leave you to watch the water.", next = "END" },
      },
    },
    w5_murloc = {
      lines = { { id = "w5_murloc_l", text = "They trouble everyone who sets a foot in the surf. They come up in packs, shrieking, and they take nets, fish, and now and then a careless fisher. But they are of the sea, as Isha Awak is. They hunt here because the sea made them hunters." } },
      choices = {
        { text = "Should they be driven off the coast?", next = "w5_murloc2" },
        { text = "I hunt the coast too. Murlocs ruin a good stalk.", next = "BACK", when = { class = "HUNTER" }, reply = "They do. Learn the sound they make before they rise, and you will hear them coming long before your beast does." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w5_murloc2 = {
      lines = { { id = "w5_murloc2_l", text = "My brother Jorn would say they should be culled, as any pest. I see them as part of the tide. When there are too many, the sharks feed well, and when the sharks have fed, there are fewer. The sea keeps its own balance, if we let it." } },
      choices = {
        { text = "Let the sea keep its balance. We take only what we need.", next = "BACK", reply = "The shore teaches that, if you listen. Jorn would argue, but he is far inland.", fx = { align = { light = 1 } } },
        { text = "Cull them. They prey on fishers, and that's enough.", next = "BACK", reply = "My brother says the same. Come back when one has nearly drowned you, and we will speak again.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    isha = {
      lines = { { id = "is_default", text = "Isha Awak, the Deep Doom, is the great beast who rules these waters, strong and solemnly proud. The humans on the coast fear him, because he has eaten many of them, but I'm grateful that he's here." } },
      choices = {
        { text = "Grateful? That beast is a man-eater.", next = "prey" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    prey = {
      big = true,
      lines = { { id = "pr_default", text = "He's a worthy challenge and honourable prey, and a hunter is lucky to live in the same waters as such a creature. His spirit dwells in his heart, and to hear its beat is to know your fate, so whoever hunts him must hunt him with respect." } },
      choices = {
        { text = "I'll hunt him for the honour of it, as you say.", next = "BACK", reply = "You have listened, and the sea will know it. Go with respect in your heart, and if the Earth Mother wills it, you'll hear that great heart beating before you strike.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "A beast is a beast. I'll hunt him for his heart.", next = "BACK", reply = "A beast is never only a beast, hunter, and the ones who think so rarely come back from deep water. Hunt him if you must, but do not be surprised if he hunts you in turn.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    jorn = {
      lines = { { id = "jo_default", text = "Jorn sends me those who've hunted the beasts of the Barrens, because he says a hunter must be prepared for every path. He prefers solid ground under his hooves, and I've never once seen him swim." } },
      choices = { { text = "Let me ask you about something else, Mahren.", next = "BACK" } },
    },
    sea = {
      lines = { { id = "se_default", text = "Patiently, and with a long spear, and with the sea's salt stinging your nose. You learn the tides the way you'd learn a herd's paths, and you wait for the beast to come to the shallows." } },
      choices = {
        { text = "And the humans on this coast?", next = "humans" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    humans = {
      lines = { { id = "hu_default", text = "The coast is held by humans from Northwatch, so be wary when you look for the deep water. They fear Isha Awak more than they fear me, which is wise of them, though not very flattering." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    see = {
      lines = { { id = "sa_default", text = "It means you'll find, one day, that you know where a beast will be before it knows itself. Isha Awak lived his whole life knowing that, and now some of it lives in you." } },
      choices = { { text = "Let me take this another way, Mahren.", next = "BACK" } },
    },
    islen = {
      lines = { { id = "mis_default", text = "She does, and she thinks I spend too much time with a spear in my hand and too little with my ears open. She may be right. Islen hears the water, I hear the wind, and between the two of us very little happens on this coast that we do not know." } },
      choices = {
        { text = "What does the wind tell you lately?", next = "islen2" },
        { text = "A hunter and a seer make good neighbours.", next = "BACK", reply = "We do. Islen listens to the sea and I listen to the wind, and little reaches this shore unheard." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    islen2 = {
      lines = { { id = "mis2_default", text = "That Northwatch has sent more soldiers along the shore, and that the goblins at Ratchet are nervous about it. The wind does not care who wins, {class}, but it carries the smell of powder, and I have learned to hunt further from the fort." } },
      choices = { { text = "Wise of you. Something else.", next = "BACK" } },
    },
    shallows = {
      lines = { { id = "sl_default", text = "Makrura, the clawed ones that walk the bottom, and the murlocs who steal from every nest and net on this shore. Sharks come close on the warm days, and the turtles come up onto the sand to lay their eggs, and those I leave alone." } },
      choices = {
        { text = "Why leave the turtles?", next = "shallows2" },
        { text = "Murlocs are a pest wherever there's water.", next = "BACK", reply = "They are, and I would gladly thin them, if they did not breed faster than I can throw." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    shallows2 = {
      lines = { { id = "sl2_default", text = "Faithful things deserve faith. They come back to the same sand every year, as my people came back to the same plains, and a hunter does not take what returns faithfully. The murlocs I would gladly thin, if they did not breed faster than I can throw." } },
      choices = {
        { text = "I'm a hunter. I'll thin the murlocs for you.", next = "BACK", reply = "Good. Go up the coast, where the nests are thickest, and mind their spears. They are small, but they are many.", when = { class = "HUNTER" } },
        { text = "Can we turn to something else, Mahren?", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "Jorn and I were raised by a hunter who taught us both, and we each went where our prey led us." } },
    advice = { { id = "tp_ad", text = "Never turn your back on the sea, {class}, because it never takes its eyes off you." } },
    _none = { { id = "tp_none", text = "I'm not the one to answer that. Ask Jorn, he likes answering questions more than I do." } },
  },
}
