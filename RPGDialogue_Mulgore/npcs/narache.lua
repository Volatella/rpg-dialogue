-- Camp Narache: the Hawkwind tribe's camp on Red Cloud Mesa. Voice: bibles/mulgore.md
local P = RPGDialogueAPI:Pack("rpgd.mulgore")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "hawkwind", id = TODO_NPC("Chief Hawkwind"), name = "Chief Hawkwind",
  bible = "bibles/mulgore.md", role = "noble", tier = "major",
  communities = { "narache" }, temper = { "resolute" }, values = { "dutiful", "protective" },
  prejudice = { class = "WARLOCK", amount = 10, why = "Guards the young of Narache; a demon-caller near the calves is a danger he won't allow." },
  notices = { "greenness", "race", "origin", "lock_shards", "lock_soulstone" },
  impression = {
    first = "He still straightens up when his mother speaks.",
    third = "{name} met Chief Hawkwind at Camp Narache, who leads the young of his tribe through their first rites.",
  },

  greetings = {
    { id = "g_camp", text = "Welcome to the Hawkwind's fire. Sit if you're tired, or stand if you're ready to work." },
    { id = "g_back", when = { metBefore = true }, text = "You've returned to the fire, and the tribe notices, as the herd notices one of its own coming home." },
    { id = "g_away", when = { away = 14 }, text = "The young ones asked whether you'd return, all the {away} you were away from the fire. I told them you would, and here you stand." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You came to my fire young and untried, and now you stand straighter than many of my own hunters. Go and let the Greatmother see how you've grown." },
    { id = "g_word_helped", when = { word = "helped" }, text = "The camp tells me of the work you've done for us. You honour the Hawkwind's fire, and we will remember it." },
    { id = "g_word_lie", when = { word = "caughtLying" }, text = "I'm told one of your words in this camp was found false. The young learn from what they see, so I'd ask you to show them better." },
    { id = "g_narache", when = { origin = "tauren_narache_hunter" }, text = "Your mother's child, come back to the fire. She brought in more plainstriders off Red Cloud Mesa than any hunter of her season, and she thanked the Earth Mother for every one, loud enough that the whole camp heard." },
    { id = "g_prejlock1", when = { prejudiced = true }, text = "The young ones of this camp are in my care, and I won't have a demon-caller near them. Speak to me here, at the edge of camp." },
    { id = "g_prejlock2", when = { prejudiced = true }, text = "My braves have orders to watch you while you walk Narache. I gave those orders myself, and I will not apologise for them." },
    { id = "g_prejlock_over", when = { prejudiced = "overcome" }, text = "You've come and gone from Narache, and no calf has come to harm for it. I still watch you, but I watch you less." },
  },

  notice = {
    { id = "n_green", cat = "greenness", when = { maxLevel = 3 },
      text = "So young, and already sent to me. Good. The Earth Mother tests early those she means to keep." },
    { id = "n_walk", cat = "origin", when = { origin = "tauren_long_migration" },
      text = "You were a calf on the long walk, weren't you? I can always tell, because those who crossed the Barrens with the centaur behind them still look over their shoulder before they sit down." },
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "My mother would know you for a child of the plains by the way you turn your ear to the wind." },
    { id = "n_lock_shards", cat = "lock_shards", when = { class = "WARLOCK", carrying = { id = 6265, min = 10 } },
      text = "Those stones in your bag hold souls, and I can feel them as cold as the stones beneath a burial platform. Tell me they were Bristleback, warlock, because I'll not have the spirits of Narache kept in a sack." },
    { id = "n_lock_soulstone", cat = "lock_soulstone", when = { class = "WARLOCK", carrying = { 5232, 16892, 16893, 16895, 16896 } },
      text = "You carry an empty stone meant to hold a soul until it's needed, and I find that a cold thing to keep in a pouch. Among my people a spirit goes to the Earth Mother when it's called, and nobody holds it back." },
  },

  start = "hello",
  nodes = {
    op_grimtotem = {
      lines = {
        { id = "opg_q", text = "My braves argue about them at the fire every night now, and I let them, because a chief should know what his young think. What do you think of the Grimtotem, traveller?" },
      },
      choices = {
        { text = "They're traitors to Cairne and to every tauren. They should be broken.", next = "op_grimtotem_r1", fx = { affinity = 1, align = { light = -1 }, trait = { stern = 1 }, opinion = { grimtotem = "lost" } } },
        { text = "Some of them could still come home, if we gave them the chance.", next = "op_grimtotem_r2", fx = { affinity = 1, align = { light = 1 }, trait = { kind = 1 }, opinion = { grimtotem = "redeemable" } } },
        { text = "They want what's ours. That's all I need to know.", next = "op_grimtotem_r3", fx = { trait = { practical = 1 }, opinion = { grimtotem = "distrust" } } },
        { text = "I'm Grimtotem-born, Chief, and I want them changed, not burned.", next = "op_grimtotem_r4", fx = { affinity = 2, opinion = { grimtotem = "redeemable" } }, when = { origin = "tauren_grimtotem_born" } },
        { text = "I don't know enough of them to judge.", next = "BACK" },
      },
    },
    op_grimtotem_r1 = {
      lines = {
        { id = "op_grimtotem_r1", text = "Strong words, and I'll not punish a brave for saying them. But remember they are still tauren, and the Earth Mother counts their dead as she counts ours." },
      },
      choices = {
        { text = "Let me take this another way, Chief.", next = "BACK" },
      },
    },
    op_grimtotem_r2 = {
      lines = {
        { id = "op_grimtotem_r2", text = "My mother says much the same whenever we speak of the Grimtotem. I'm less sure, but I'll keep the fire lit for any who try." },
      },
      choices = {
        { text = "Let me ask you about something else, Chief.", next = "BACK" },
      },
    },
    op_grimtotem_r3 = {
      lines = {
        { id = "op_grimtotem_r3", text = "That's how a hunter thinks, and it'll keep you alive on Red Cloud Mesa. A chief has to think further, but it'll do for now." },
      },
      choices = {
        { text = "I had something else on my mind, Chief.", next = "BACK" },
      },
    },
    op_grimtotem_r4 = {
      lines = {
        { id = "op_grimtotem_r4", text = "Be the proof of it, young one, and my braves will watch you closer than they'd ever admit." },
      },
      choices = {
        { text = "Let's speak of something else, Chief.", next = "BACK" },
      },
    },
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "She'll want to hear how you came to the Light. My mother can draw a tale out of a stranger before the first pitcher is full." } },
      choices = {
        { text = "I'll tell her the whole of it, Chief.", next = "BACK", reply = "Make yourself comfortable by the well. She'll have questions enough to keep you there until dusk.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "How I came to the Light is my own affair.", next = "BACK", reply = "She'll respect your silence. I ask you to show the same courtesy to our ways.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xhpriest = {
      big = true,
      lines = { { id = "xhpriest_default", text = "Ask her yourself by the well. She likes to hear the prayers of our allies, and she'll ask you to stand straight so the wind can carry your words." } },
      choices = {
        { text = "I'll say it gladly, Chief, standing straight.", next = "BACK", reply = "You may find a few of our calves standing beside you. They like to learn new words.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Your rites are enough. She has no need of mine.", next = "BACK", reply = "I'll not press you, then, and she'll not miss it. She has songs enough of her own to carry her through the day.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else, Chief?", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xrogue_default", text = "Then use that gift in Brambleblade Ravine. Find out where their scouts go when they leave the thorns, and come back with your head high." },
      },
      choices = {
        { text = "I'll come back with my head high, Chief.", next = "BACK", reply = "Then the camp will see it, and they'll stand a little taller for it. Go, and come back to us whole.", fx = { align = { honor = 1 } } },
        { text = "Dead scouts tell their chief nothing.", next = "BACK", reply = "They tell us nothing either. I would give a good bow to know which trail they favour.", fx = { align = { honor = -1 } } },
        { text = "What is the Greatmother like?", next = "greatmother" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "Offer to conjure water for my mother and she'll have you drawing it all morning. The arcane is a strange power to my people, and I'll not curse it, but I'll not wish it here either, because Narache is a place for the young to learn the old ways first." },
      },
      choices = {
        { text = "The old ways first. I understand, Chief.", next = "BACK", reply = "That is all I ask. When they're grown, they may learn whatever they like, but they start with the earth beneath them.", fx = { align = { order = 1 } } },
        { text = "Your young would be safer if they learned new ways.", next = "BACK", reply = "Maybe they would, and maybe they'll learn them in time. But Narache is where they find their feet, and I want their feet to know the grass before anything else.", fx = { align = { order = -1 } } },
        { text = "Will you tell me about the Greatmother?", next = "greatmother" },
      },
    },
    xwarlock = {
      big = true,
      lines = {
        { id = "xwarlock_default", text = "I'll trust what you do, not what you carry, because my mother taught me that much when I was young. The orcs say their dark casters once nearly destroyed them, so serve the Horde and I'll remember it, and if you serve something else, I'll remember that too." },
        { id = "xwarlock_demon", when = { pet = { type = "Demon" } }, text = "I'll trust what you do, not what you carry, though I'll admit what you carry is staring at me, and I don't like it. The orcs say their warlocks once nearly destroyed them, so serve the Horde and I'll remember it, and keep that thing from wandering among my people." },
      },
      choices = {
        { text = "I serve the Horde, Chief, and I'll show it.", next = "BACK", reply = "Then show it, and I'll be the first to say so at the fire. The Bristleback camps to the south are a fair place to begin.", fx = { align = { order = 1 } } },
        { text = "I serve my own path. Judge me by my deeds.", next = "BACK", reply = "That is how I will judge you, and the camp will too. Walk carefully, though, because a path of your own is a lonely one out here.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    voice_prints = {
      rotating = true,
      lines = {
        { id = "voice_prints_ask", narr = "Hawkwind holds the edge of his cloak away from the dust.",
          text = "A child of the camp wishes to show me how far she can travel alone. She has crept out behind me to follow in my tracks. Have you seen her?" },
      },
      choices = {
        { text = "I saw a very small kodo with fierce eyes. I kept my distance.", next = "BACK",
          reply = "Then I am fortunate you came this way. Speak up a little when you tell me about the horns.",
          fx = { affinity = 1, trait = { witty = 1 }, npcFlag = { set = { "hawkwind_prints", "hawkwind_prints_play" } } } },
        { text = "She's behind the drying skins. She ought to know I spotted her.", next = "BACK",
          reply = "She will. When we return I shall ask her which way the wind was blowing and what became of her shadow.",
          fx = { trait = { stern = 1 }, npcFlag = { set = { "hawkwind_prints", "hawkwind_prints_tell" } } } },
        { text = "Let her go a little farther. I remember wanting that chance.", next = "BACK",
          reply = "My mother used to walk very slowly on mornings like this. It took me years to understand why.",
          fx = { affinity = 1, trait = { kind = 1 }, npcFlag = { set = { "hawkwind_prints", "hawkwind_prints_alone" } } } },
        { text = "See how the grass is moving against the wind?", next = "BACK", when = { class = "HUNTER" },
          reply = "I see it. You learned to watch the grass early, hunter, and I think she will remember to do the same.",
          fx = { affinity = 1, trait = { curious = 1 }, npcFlag = { set = { "hawkwind_prints", "hawkwind_prints_grass" } } } },
        { text = "[Back]", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "q_hawkwind_ready", priority = 25, when = { questReady = TODO_QUEST("Rite of Strength") },
          text = "You have returned from the ravine. How did you fare against the Bristleback?" },
        { id = "voice_prints_play", once = true, priority = 32, when = { npcFlagBefore = "hawkwind_prints_play" },
          text = "Our small kodo asked me how you knew she was fierce. I told her you could feel the earth tremble." },
        { id = "voice_prints_tell", once = true, priority = 32, when = { npcFlagBefore = "hawkwind_prints_tell" },
          text = "She came to me before sunrise and asked for another chance. This time she took the long way round the rack." },
        { id = "voice_prints_alone", once = true, priority = 32, when = { npcFlagBefore = "hawkwind_prints_alone" },
          text = "She came all the way to the rise and sat down beside me. I let her choose the way home." },
        { id = "voice_prints_grass", once = true, priority = 32, when = { npcFlagBefore = "hawkwind_prints_grass" },
          text = "She spent the morning watching grass bend in the wind. This afternoon she found a hare before I did." },
        { id = "h_alt_kin", tags = { "news" }, when = { alt = { kin = true } },
          text = "Another young one with your face came through Camp Narache, the one called {alt}. Our elders say the spirits send kin along the same trail, and I think they've done it again." },
        { id = "h_alt_higher", tags = { "news" }, when = { alt = { higher = true } },
          text = "I remember {alt} as a youngling chasing plainstriders below the camp, and now I hear that {altclass} spoken of in Thunder Bluff. Walk as far as that one has, and remember the camp that raised you." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "The Light has brought you far from home, paladin. Come and rest by our fire." },
        { id = "h_default", key = true,
          text = "I am Hawkwind, chief of Camp Narache. My son Grull will ask what you can hunt, and my mother will ask what you can carry. You would do well to give both questions some thought." },
        { id = "h_humble", tags = { "news" }, when = { questActive = TODO_QUEST("A Humble Task") },
          text = "My mother draws water at the well southeast of camp. If she has given you a pitcher to carry, let me take it from you." },
        { id = "h_rites", when = { questActive = TODO_QUEST("Rites of the Earthmother") },
          text = "The rites of the Earthmother are older than this camp, older than the bluffs. Walk them with respect." },
        { id = "h_strength", when = { questActive = TODO_QUEST("Rite of Strength"), ["not"] = { questReady = TODO_QUEST("Rite of Strength") } },
          text = "The rite of strength asks what you'll do when it hurts. Answer it well." },
        { id = "h_adventurer", when = { questActive = TODO_QUEST("The Adventurer") },
          text = "Before you leave Mulgore, take this bundle to Kaga Wildhoof, camped outside Bloodhoof. She helped us when we needed it. I'd like to repay her." },
        { id = "h_attack", when = { questActive = TODO_QUEST("Attack on Camp Narache") },
          text = "Let me see those plans. If the Bristleback mean to lay siege to Narache, we must send word to Bloodhoof at once." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "The spirits have touched you, young one, and I can see it in the way you stand. My mother will be glad to have you beside her at the rites." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest of the Horde at Narache. My mother will welcome you, for she believes every healer is a gift from the Earth Mother, whatever name they give it." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Horde" }, text = "My mother welcomes any stranger to Narache, so I will too. But there's a smell of old ash on you, and I will be watching." },
        { id = "h_prejlock", when = { class = "WARLOCK", prejudiced = true }, text = "For all my mother's hospitality, I know what you carry, and the young ones sleep a stone's throw from here. Be brief with me." },
        { id = "h_prejlock_over", when = { class = "WARLOCK", prejudiced = "overcome" }, text = "You have kept your dark craft away from the calves every time, and I'm grateful for it. Speak, then." },
        { id = "h_kills", tags = { "news" }, when = { killed = { name = "Bristleback", min = 30 } }, text = "The braves say the Bristleback have gone quiet in the hills since you went among them. My mother speaks proudly of you, and so do I." },
      },
      choices = {
        { text = "I stood my ground, Chief. I'd do it again.", next = "BACK",
          when = { questReady = TODO_QUEST("Rite of Strength"), ["not"] = { npcFlag = "hawkwind_report" } },
          reply = "I saw you coming back up the trail with your head high. I remember how hard that last climb was after my own rite.",
          fx = { trait = { brave = 1 }, npcFlag = "hawkwind_report" } },
        { text = "I nearly turned back when I saw how many there were.", next = "BACK",
          when = { questReady = TODO_QUEST("Rite of Strength"), ["not"] = { npcFlag = "hawkwind_report" } },
          reply = "So did I on my first hunt. I was glad of the time I spent counting them before I went in.",
          fx = { trait = { cautious = 1 }, npcFlag = "hawkwind_report" } },
        { text = "Why did you walk round those little hoofprints, Chief?", next = "voice_prints",
          when = { ["not"] = { npcFlag = "hawkwind_prints" } } },
        { text = "Do you remember your first day as chief?", next = "hk_age" },
        { text = "What was the Greatmother like when you were young?", next = "greatmother" },
        { text = "I'm ready for the Rite of Strength, Chief.", next = "warrior", when = { class = "WARRIOR" } },
        { text = "Where should a hunter go first, Chief?", next = "hunter", when = { class = "HUNTER" } },
        { text = "The trainer says I'm to be a druid.", next = "druid", when = { race = "Tauren", class = "DRUID" } },
        { text = "I was born Grimtotem, Chief. I chose Bloodhoof.", next = "grimtotem", when = { origin = "tauren_grimtotem_born" } },
        { text = "My mother hunted the mesa for this camp, Chief.", next = "xmother", when = { origin = "tauren_narache_hunter" } },
        { text = "What does the Greatmother teach about the spirits?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "The Bristleback won't see me coming, Chief.", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "I could spare your mother a walk. I can conjure water.", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "Would you want a prayer said for the Greatmother, Chief?", next = "xhpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "Will you trust me in your camp, Chief, knowing what I carry?", next = "xwarlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "What will the Greatmother make of me, Chief?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "I'll remember that, Chief.", next = "END", fx = { affinity = 2, standing = { narache = 1 } } },
      },
      again = {
        { id = "voice_prints_again", text = "Stand beside me. From here we can see the whole camp." },
        { id = "h_again", text = "The fire is warm, and I can spare a little of it." },
        { id = "h_again2", text = "A chief listens before he sends, young one." },
      },
    },
    hk_age = {
      lines = {
        { id = "hka_default", key = true, narr = "He runs a hand down his grey mane and laughs softly.", text = "I remember looking for the man who was to speak first. By the time I realized everyone was waiting for me, the fire was low. There was not a single lodge on Thunder Bluff then." },
        { id = "hka_default_more", once = true, when = { heardLine = "hawkwind.hka_default" },
          text = "I remember how carefully I had chosen my words, and how little anyone heard over the wind. I learned to draw the circle closer after that." },
      },
      choices = {
        { text = "Will you ever step aside?", next = "hk_age_step" },
        { text = "What has changed most, in all that time?", next = "hk_age_change" },
        { text = "A camp needs an old chief's wisdom. Stay.", next = "hk_age_stay", fx = { align = { order = 1 } } },
        { text = "Let the young lead. They have to learn sometime.", next = "hk_age_young", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hk_age_step = {
      lines = {
        { id = "hkas_default", text = "When the Earth Mother tells me to, or when my legs do, whichever speaks first. Grull would make a fine chief, once he learns to let someone else take the lead on a hunt." },
      },
      choices = {
        { text = "Then the camp is lucky to keep you.", next = "BACK", reply = "Lucky, or stuck with me. The calves have not decided which.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hk_age_change = {
      lines = {
        { id = "hkac_default", text = "We stopped running. When I was young, every season meant packing the lodges and fleeing the centaur. Now the calves grow up in one place and think the plains have always been ours. I hope they never learn otherwise." },
      },
      choices = {
        { text = "That's a good thing to have given them.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hk_age_stay = {
      lines = {
        { id = "hkst_default", text = "You are kind to an old bull. Wisdom is mostly remembering the mistakes you made when you were young, and I have plenty of those to remember. Perhaps that is worth something to them." },
      },
      choices = {
        { text = "It's worth a great deal.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hk_age_young = {
      lines = {
        { id = "hkay_default", narr = "He nods slowly, without offense.", text = "True. And they will make mistakes I never would, and find answers I never thought to look for. That is the way of it. I only ask they let me watch a little while longer." },
      },
      choices = {
        { text = "I'm sure they will.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    warrior = {
      big = true,
      lines = { { id = "wa_default", text = "The rite asks whether you'll keep going when the boars hit back. My mother has hauled water up that hill longer than I have carried a spear. Ask her about strength." } },
      choices = {
        { text = "I'll stand my ground, Chief.", next = "BACK", reply = "You'll make us both proud. Go to the ravine, and stand up again each time they knock you down.", fx = { affinity = 2, align = { honor = 1 } } },
        { text = "I'll withdraw if the fighting turns against me.", next = "BACK", reply = "Living to fight again is no shame, and I would not have you die for pride. But the rite will ask you to stand, and it will not ask twice.", fx = { align = { honor = -1 } } },
      },
    },
    hunter = {
      lines = {
        { id = "hu_default", text = "To my son Grull, who leads our hunts, and then out among the plainstriders, because a hunter's first kill should be something that runs. Bring the meat back to the fire, and the tribe will know your name." },
        { id = "hu_pet", when = { pet = { type = "Beast" } },
          text = "To my son Grull, who leads our hunts, and then out among the plainstriders, because a hunter's first kill should be something that runs. And bring {pet} back to the fire too. The braves will want to see a beast that chose to walk beside one of us." },
      },
      choices = { { text = "I'll go to Grull.", next = "BACK", fx = { affinity = 1, standing = { narache = 1 } } } },
    },
    druid = {
      lines = { { id = "dr_default", text = "Then the Earth Mother has plans for you, and I won't stand in their way. Go to your trainer when you're called, and one day go up to Hamuul on the bluffs, who will teach you what no one at this fire can." } },
      choices = { { text = "I'll make the camp proud.", next = "BACK", fx = { affinity = 2, standing = { narache = 1 } } } },
    },
    grimtotem = {
      lines = { { id = "gt_default", text = "No need to say it. The braves told me before you'd reached the fire. Your birth isn't your fault, and your choice is to your credit, but the Grimtotem don't forgive those who leave them, so watch your back on the bluffs." } },
      choices = {
        { text = "My tribe is the Bloodhoof now.", next = "BACK", reply = "You have chosen well, and the Bloodhoof will stand by you. Still, keep watching your back, because the Grimtotem remember.", fx = { affinity = 2, align = { order = 1 } } },
        { text = "The Grimtotem aren't all wrong, Chief.", next = "BACK", reply = "Some of what they say rings true, I'll grant, and that is what makes them dangerous. Listen to their words if you must, but watch their spears more closely.", fx = { affinity = -2, align = { order = -1 } } },
      },
    },
    xmother = {
      big = true,
      lines = {
        { id = "xmo_default", text = "I remember her well. She never once came home without saying the words over what she'd taken, even in the lean years when the braves were too hungry to wait. Some of the young ones skip the thanks now, because the Bristleback keep them in a hurry, so tell me, do you still say them?" },
      },
      choices = {
        { text = "Every time. She'd haunt me if I didn't.", next = "BACK", reply = "Ha, she would, and she'd be right to. Keep saying them, and the young ones will learn by watching you.", fx = { affinity = 3, align = { light = 1 }, trait = { pious = 1 } } },
        { text = "When there's time. A hungry camp can't wait on prayers.", next = "BACK", reply = "I understand it, and I have skipped them myself in hard years. But the hunger passes, and the habit of forgetting stays.", fx = { affinity = -1, align = { light = -1 }, trait = { stern = 1 } } },
        { text = "What would she say about the Bristleback?", next = "xmother_boar" },
      },
    },
    xmother_boar = {
      lines = {
        { id = "xmb_default", text = "That a boar is a boar whether it walks on two legs or four, and that you thank the Earth Mother for neither of those. She was never a gentle woman about the quilboar, and with their scouts so near the well, I find I agree with her more every year." },
      },
      choices = {
        { text = "Then I'll hunt them the way she would.", next = "BACK", fx = { affinity = 1, trait = { brave = 1 } } },
        { text = "I had something else on my mind, Chief.", next = "BACK" },
      },
    },
    greatmother = {
      big = true,
      lines = {
        { id = "gm_default", text = "When the Bristleback first came near the well I sent two braves to bring her home. She handed each of them a pitcher and came up the path behind them carrying a third." },
      },
      choices = {
        { text = "What do your braves say about the Grimtotem?", next = "op_grimtotem" },
        { text = "She sounds brave.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "Those scouts need driving back.", next = "BACK", fx = { affinity = 1, trait = { stern = 1 } } },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "She tells our young shaman to listen to the water as they draw it. In their haste to hear a spirit speak, some have failed to hear the rope fraying. She makes them start again." } },
      choices = {
        { text = "I'll learn the rites properly, step by step, as she did.", next = "BACK", reply = "Good, then you'll make her and the elders proud. Step by step is slower, but it doesn't break when the boars come.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Then I'll find my own way to strength, and quicker.", next = "BACK", reply = "Find your way, then, but remember who must climb down the well if you lose the bucket.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
  },

  persuade = {
    admire = {
      success = {
        { id = "s1", text = "Those are good words, and I thank you for them. A chief at a small fire doesn't hear them often, and they warm him more for it." },
        { id = "s2", text = "You speak with respect, and it does you credit. The braves who learn that early are the ones the Earth Mother favors." },
      },
      fail = {
        { id = "f1", text = "An old chief of a small camp knows what he's worth without being told. Keep your praise for the ancestors, who've earned it." },
        { id = "f2", text = "Soft words don't drive the Bristleback from our lands. Show me your worth with your hands, young one." },
      },
    },
    taunt = {
      success = {
        { id = "s1", text = "Ha, you've some boldness in you, to prod a chief at his own fire. I was the same once, and it served me well against the quilboar." },
        { id = "s2", text = "That's the spirit of a brave who won't be easily turned. I'll not scold you for it, though you'd best not try it on the High Chieftain." },
      },
      fail = {
        { id = "f1", text = "This is the Hawkwind's fire, and those who sit at it speak with respect. I'll ask you once to remember that." },
        { id = "f2", text = "I've buried too many of my own to be amused by a sharp tongue. Go and turn that edge on the Bristleback, where it's needed." },
      },
    },
    intimidate = {
      success = {
        { id = "s1", text = "There's strength in you beyond your seasons, and I'd be a poor chief if I failed to see it. Say what you came to say, and I'll hear it." },
        { id = "s2", text = "I've stood against quilboar war parties, and few of them carried themselves as you do now. Very well, you have my ear." },
      },
      fail = {
        { id = "f1", text = "I've held this camp while the Bristleback raided the plains around it, so hard looks don't move me. Stand easy, young one." },
        { id = "f2", text = "A brave who threatens a chief at his own fire has lost the trail. Go and find it again before you speak to me." },
      },
    },
  },
  confides = {
    { id = "cnf_1", text = "The Bristleback chieftain sleeps in the deepest den of Brambleblade Ravine, and his guards are fewest at the start of the rains." },
    { id = "cnf_2", text = "There is a narrow path along the eastern ridge of the ravine that the braves use to scout the Bristleback without being seen." },
    { id = "cnf_3", text = "My mother's totem still stands on the hill above Narache, and the young come to it when they are afraid, though they think nobody sees them." },
  },
  blurts = {
    { id = "bl1", text = "The Bristleback make their lair at the far end of Brambleblade Ravine, and they keep their chieftain deep inside it where my braves cannot easily reach him." },
    { id = "bl2", text = "Grull is braver than he is wise, and I fear for him every time he leads a hunt past the ravine. I have never said so to his face." },
    { id = "bl3", text = "Since the raids began, some of the elders in Bloodhoof Village think Narache needs a wiser chief than I am. Perhaps they are right, but they will not hear me admit it." },
  },
  topics = {
    regard = {
      { id = "rg_1", text = "There is strength in you that the young ones of Narache should learn from, {name}. You protect what is yours, and you do not boast of it." },
      { id = "rg_2", when = { fondness = "earned" }, text = "The young of Narache had your help when you could have walked on, and that is what my mother would have done. I honor you for it." },
      { id = "rg_3", when = { race = "Tauren" }, text = "You carry yourself like a true child of the plains, and my mother is proud to call you one of hers. I am proud to know you." },
      { id = "rg_al", when = { alignment = { axis = "light", min = 30 } }, text = "There is a light in you that the young ones look to, {name}. Guard it, because Narache needs examples like you." },
    },
    confide = {
      { id = "cf_1", text = "My mother led this camp for more years than I have lived, and I feel her eyes on me every time I give an order. I do not know if I will ever be the leader she was." },
      { id = "cf_2", text = "Grull leads the hunts past Brambleblade Ravine, and I let him because he is brave. I am afraid every time he goes, and I have never told him." },
    },
    trust = {
      { id = "tr_1", text = "Trust Baine in Bloodhoof Village, who listens before he judges. Trust my mother's old friends among the elders too, even the ones who doubt me, because they doubt me honestly." },
      { id = "tr_2", text = "Trust the braves of Narache, every one, for they have stood beside me since the first raids. They are the best of us." },
    },
    watchout = {
      { id = "wo_1", text = "Watch the Bristleback in Brambleblade Ravine, and do not go deep without others beside you. Their chieftain keeps to the far end of the ravine." },
      { id = "wo_2", text = "The plainstriders near Narache are gentle, but the bears in the woods are not. Stay on the open plain when you can." },
    },
    worries = {
      { id = "wy_1", text = "I worry I am not wise enough to lead Narache, and the elders think it too. My mother knows just what to say to them, but I must find the words myself." },
      { id = "wy_2", text = "I worry for Grull, who is braver than he is wise, and for the young who follow him into the ravine. If I lose them, I lose Narache." },
    },
    hopes = {
      { id = "hp_1", text = "Let me see the young of Narache grow strong and wise, and go out into the world to make the tauren proud. That is all my mother ever wanted." },
      { id = "hp_2", text = "I hope to earn the elders' trust before the next season turns, and to lead Narache the way my mother did." },
    },
    favor = {
      { id = "fv_1", text = "Go into Brambleblade Ravine and drive out the Bristleback chieftain, so that our hunters can walk safely. That would ease my heart." },
      { id = "fv_2", text = "Speak to Grull, and tell him to be careful on his hunts. He will not listen to me, but he may listen to you." },
    },
    friendship = {
      { id = "fr_1", text = "I do, {name}. You have helped Narache and its young, and among the tauren that makes you kin to this camp." },
      { id = "fr_2", when = { fondness = { best = "earned" } }, text = "You have stood beside the young when they needed someone, and my mother calls you friend. I call you one too." },
    },
    never_told = {
      { id = "nt_1", text = "Once I let a hunt take me so far from the mesa that my mother had to lead the search for me. I dread the day Grull thinks to ask her why I insist he be home by dusk." },
      { id = "nt_2", text = "I sometimes wish Narache had chosen another chief, someone wiser and older. I took the role because no one else would, and I have doubted it every day since." },
    },
    grievance = {
      { id = "gv1", text = "Narache is a camp for the young, and I watch everyone who walks near them. I have watched you, and I did not like what I saw." },
      { id = "gv_prej", when = { grudge = "prejudice" }, text = "You keep company with demons, and my calves sleep fifty paces from where you stand. That is my problem, and it will stay my problem." },
      { id = "gv_values", when = { grudge = "values" }, text = "The Greatmother taught us that a hunter takes only what the herd can spare. You take whatever you like, and the camp has seen it." },
      { id = "gv_town", when = { grudge = "town" }, text = "The braves of Narache do not speak well of you, and they are not easily turned against anyone. I trust their eyes as I trust my own." },
    },
    amends = {
      { id = "am1", text = "Do honest work for the camp and ask nothing for it. The Earth Mother sees such things, and in time so will I." },
      { id = "am_prej", when = { grudge = "prejudice" }, text = "Keep your demon far from my fire and far from the young ones. Do that long enough, and I may stop counting your steps." },
    },
    spite = {
      { id = "sp1", text = "My mother would have sent you away from this fire, and she would have been right. I am only slower to do it than she is." },
      { id = "sp_prej", when = { grudge = { worst = "prejudice" } }, text = "I think whatever you have bound to you will turn on you one day, and I pray to the Earth Mother that no calf of Narache is near when it does." },
    },
    _gated = {
      { id = "gt1", text = "That's a thing I keep close, and I'll not speak of it to one I've only just met. Prove yourself to this camp first." },
      { id = "gt2", text = "I'll hold my tongue on that for now. When you've done more for Narache, ask me again." },
    },
    knows = {
      { id = "tp_knows", text = "The hunters bring word back to this fire, and some of it is worth hearing. Ask about these, and I'll tell you what the tribe knows." },
    },
    earth_mother = { { id = "tp_earth_mother", text = "My mother taught me to thank the Earth Mother for the water before I drank. When I was small and thirsty she would say the words for me." } },
    quilboar = { { id = "tp_quilboar", text = "The Bristleback think they can drive us from the well and take Narache. They are wrong, and every brave I send out proves it." } },
    cairne = { { id = "tp_cairne", text = "Cairne sent word from the bluff when he heard of my mother's death, and his words carried me through the first nights. I will never forget that, and I will serve him until I die." } },
    centaur = { { id = "tp_centaur", text = "The centaur raided us when we wandered, and they still raid the Barrens to the east. Mulgore is safe from them, and so long as I am chief, it will stay safe." } },
    _none = { { id = "tp_none", text = "Ask in Bloodhoof Village. Baine knows the wider world better than an old chief, and may the Earth Mother walk with you there." } },
  },
}

P:NPC {
  key = "grull", id = TODO_NPC("Grull Hawkwind"), name = "Grull Hawkwind",
  bible = "bibles/mulgore.md", role = "questgiver", tier = "quest",
  communities = { "narache" }, temper = { "fierce" }, values = { "loyal", "brave" },
  notices = { "class", "lock_armor" },
  impression = {
    first = "He is fiercely eager, as though the hunt were waiting on him.",
    third = "{name} met Grull Hawkwind, the Chief's son, who leads the hunts of Camp Narache.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ready to hunt again, I hope! The Earth Mother sends good prey to good hunters, and I'd share mine with you." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back on the hunting grounds? If you've come to hunt, hunt, and if you've come to talk, I've little enough time for it today." },
    { id = "g_hunt", text = "You've come to hunt? Good, because Mulgore is full of things that need hunting, and the Earth Mother feeds those who work for it." },
    { id = "g_back", when = { metBefore = true }, text = "Ready for more? The hunt doesn't rest, and neither should we." },
    { id = "g_away", when = { away = 14 }, text = "The hunt carried on without you these {away}, so you've a lot of catching up to do. Are you ready?" },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You've grown strong since our first hunt together, and I can see it in how you hold yourself. Soon you'll be the one setting the pace." },
    { id = "g_word_intimidated", when = { word = "intimidated" }, text = "The braves say you made someone in camp back down with nothing but a look. That's a hunter's stare, and I'd like to learn it." },
  },

  notice = {
    { id = "n_druid", cat = "class", when = { class = "DRUID" },
      text = "There's a note waiting for you from your trainer, druid. The wild has been asking for you." },
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "A hunter? Then you already know the first lesson: be patient, and then don't be." },
    { id = "n_lock_armor", cat = "lock_armor", when = { class = "WARLOCK", aura = { 687, 696, 706, 1086, 11733, 11734, 11735 } },
      text = "Is that armour made from a demon's hide? It ripples like a lake when a fish turns under it, and my father would cuff me for asking to touch it, so I won't ask." },
  },

  start = "hello",
  nodes = {
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "I would, if you could keep pace. The Bristleback are cunning, and the Light might frighten them out of their dens. My father says I'm too eager, but I'd like to see what you can do against the quilboar." } },
      choices = {
        { text = "Then let's hunt them together, Grull.", next = "BACK", reply = "Ha, now we're talking! Keep up, though, because I don't wait for anyone once the boars break cover.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I'll hunt them myself. You'll slow me down.", next = "BACK", reply = "My father would say the same thing about me, so I'll not take it to heart. Go, then, and tell me how many you get, and I'll try to beat it.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xhpriest = {
      big = true,
      lines = { { id = "xhpriest_default", text = "If you can keep up! The Bristleback lurk in Brambleblade Ravine, and the plainstriders kick like a falling rock, so a healer at my back would let me run straight at them. My father says a leader should know when to call for help, and I'm learning." } },
      choices = {
        { text = "I'll keep you standing, Grull. Run as far as you like.", next = "BACK", reply = "Then I'll run straight at them and trust you to keep up. My father will scold me, but it'll be worth it.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Learn to hunt without a healer, or don't hunt.", next = "BACK", reply = "My father says much the same, and he's usually right. Still, a brave with a healer comes home more often, and I'd like to come home.", fx = { align = { light = -1 } } },
        { text = "Let me take this another way, Grull.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "That you face the quilboar of Brambleblade Ravine and come back with your strength proven. My father led the hunts before me, and one day I'll lead this camp, so I watch every warrior who walks up that ravine to see what kind of brave they'll become." } },
      choices = {
        { text = "I'll face the Rite with honour, Grull.", next = "BACK", reply = "Good, that's what the camp needs, and what my father always hoped for. I'll be watching, and I'll be cheering.", fx = { align = { order = 1 } } },
        { text = "Rites are old customs. Strength speaks for itself.", next = "BACK", reply = "Once you've shown it, and the rite is how we see it. Go up the ravine and let it speak, and we'll listen.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = {
        { id = "xrogue_default", text = "You could, because the plainstriders spook at every tauren hoof and you'd get close enough to count them. Watch the Bristleback camps for me too, because they've been coming close to my grandmother's well, and I want to know where they sleep." },
      },
      choices = {
        { text = "I'll scout, and let your hunters take the kill fairly.", next = "BACK", reply = "Then my hunters will thank you, and so will I. Bring me their numbers and I'll bring the spears.", fx = { align = { honor = 1 } } },
        { text = "Scouting's a waste. I'd rather cut them down asleep.", next = "BACK", reply = "A quilboar's trick, and I'll not have it in my camp. We fight them in the open, so they know who killed them.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = {
        { id = "xmage_default", text = "Welcome, but not with fire, because the grass of Red Cloud Mesa burns and so would all of us. Bring your frost and slow the plainstriders for my braves, and you'll eat first at the feast." },
      },
      choices = {
        { text = "I'll follow your lead on the hunt, Grull.", next = "BACK", reply = "Then stay close, and I'll lead it straight at the plainstriders. Slow them for me, and you'll eat first, I promise.", fx = { align = { order = 1 } } },
        { text = "I'll hunt my own way, frost or fire.", next = "BACK", reply = "Then keep your fire off the mesa, or my father will have both our heads. Frost, please, I'm begging you.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xwarlock = {
      big = true,
      lines = {
        { id = "xwarlock_default", text = "He doesn't trust anything that might bite the hand that feeds it, and the orcs say your sort of servant always does. I'm curious, though, so if you and that thing hunt the Bristleback with my braves, I'll judge you by what you bring home." },
        { id = "xwarlock_demon", when = { pet = { type = "Demon" } }, text = "He doesn't trust anything that might bite the hand that feeds it, and your demon is watching my braves like it wonders how they'd taste. I'm curious, though, so if you and {pet} hunt the Bristleback with us, I'll judge you both by what you bring home." },
      },
      choices = {
        { text = "Then I'll hunt beside your braves and honor your father's camp.", next = "BACK", reply = "My father will like hearing that. Eat with us, and he will see what kind of hunter you are. I'm curious, as I said, and I'm patient.", fx = { align = { order = 1 } } },
        { text = "Your father's trust isn't something I need. Or want.", next = "BACK", reply = "Maybe not, but you'll find it easier to hunt here with it. I'll judge you myself, then, and he'll listen to me eventually.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A dead paladin! I've never hunted beside one of you. Can you even keep up?" },
        { id = "h_default", key = true,
          text = "I'm Grull Hawkwind, the Chief's son. One day I'll lead this camp, and until then, I lead its hunts." },
        { id = "h_hunt", tags = { "news" }, when = { questActive = TODO_QUEST("The Hunt Begins") },
          text = "Plainstriders are fast, stupid, and good eating. Bring me meat and feathers, and we'll call it a start." },
        { id = "h_continues", when = { questActive = TODO_QUEST("The Hunt Continues") },
          text = "The hunt goes on, as it always does. Bring me what the grasslands give you." },
        { id = "h_battleboars", when = { questActive = TODO_QUEST("The Battleboars") },
          text = "The quilboar breed battleboars in a pen to the south. Thin them, and the next raid on this camp comes on foot." },
        { id = "h_note", when = { questActive = TODO_QUEST("Verdant Note") },
          text = "Your trainer wants you, so go; the Hawkwind will still be here." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "Good, a shaman, because the hunt goes better when the wind is on our side, and you can ask it nicely." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" }, text = "A warrior. You'll be facing the Rite of Strength, then, because every brave of Narache must prove themselves before they go down to Bloodhoof." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "Narache's hunts come home with plenty of scratches, priest, so stay close, because I'd rather lead a hunt with a healer than without one." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Horde" }, text = "A rogue! You'd make a fine scout for my hunts, if you can keep up." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Horde" }, text = "Can you light a fire without flint, mage? My hunters would trade a lot for that." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Horde" }, text = "My father would want me to send you away; he's been staring at your shadow since you came in. I'd rather see what you can do." },
        { id = "h_kills", tags = { "news" }, when = { killed = { name = "Battleboar", min = 20 } }, text = "You've been thinning out the battleboars, and the hunters say the plains around the camp are safer for it. I'll make a hunter of you yet, whatever you call yourself." },
        { id = "h_narache", when = { origin = "tauren_narache_hunter" }, text = "Ha, the mesa hunter's calf! Your mother let me carry her spears once when I was small, and I dropped them all in the creek, so I've been trying to outhunt her ever since." },
        { id = "h_dd_sharptusk", tags = { "news" }, when = { questDone = TODO_QUEST("Break Sharptusk!") }, text = "My father told the whole camp you broke Chief Sharptusk and sent the Bristleback running, and he told it twice so the young ones would remember. I'd have liked to be there, but I'm told I'm more use here with the plainstriders." },
      },
      choices = {
        { text = "Leading will be a heavy burden.", next = "lead" },
        { text = "Can my beast hunt beside your braves?", next = "hunter", when = { class = "HUNTER" } },
        { text = "Race you to Red Cloud Mesa, Grull. My mother would want it.", next = "xmesa", when = { origin = "tauren_narache_hunter" } },
        { text = "Should a shaman hunt, Grull, or only bless the hunters?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "What does the Rite of Strength ask of a warrior, Grull?", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "Will you take a priest on your next hunt, Grull?", next = "xhpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "A rogue could scout your hunts, Grull.", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "Would a mage be welcome on your hunts, Grull?", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "Your father doesn't seem to trust my kind, Grull.", next = "xwarlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "Would you hunt beside a Forsaken paladin, Grull?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "Your father talks about Sharptusk a great deal, Grull.", next = "dd_sharptusk", when = { questDone = TODO_QUEST("Break Sharptusk!") } },
        { text = "Tell me how a Narache hunt is run.", next = "hunts" },
        { text = "You've your father's look about you.", next = "look", when = { race = "Tauren" } },
        { text = "Good hunting, Grull.", next = "END" },
      },
      again = {
        { id = "h_again", text = "Quickly, the plainstriders won't stand still for long, and An'she won't either." },
      },
    },
    dd_sharptusk = {
      lines = {
        { id = "dd_sharptusk_1", text = "He does, because Sharptusk burned part of this camp before you ever came, and my father carried the wounded himself. Now he tells the story at every fire, and every time he tells it the chief gets bigger and you get braver." },
      },
      choices = {
        { text = "Let him tell it his way. Stories keep a camp strong.", next = "BACK", reply = "Ha, that's what my mother says too. A camp needs its stories more than its spears, some nights.", fx = { align = { order = 1 } } },
        { text = "Tell him the truth. It was a short, ugly fight.", next = "BACK", reply = "Most fights are, I think, and I'll tell him you said so. He'll laugh and tell it bigger anyway.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else, Grull.", next = "BACK" },
      },
    },
    hunter = {
      lines = {
        { id = "hu_default", text = "Beside them? In front of them, if it's fast! The braves still hunt the old way, on foot with a spear, and I'd like them to see what a hunter and a beast can do together." },
        { id = "hu_pet", when = { pet = { type = "Beast" } },
          text = "Beside them? In front of them, if it's fast, because I'd like the braves to see what a hunter and a beast can do together. Is that {pet}? Bring it to the southern pens with you; the battleboars won't know what to do." },
      },
      choices = {
        { text = "We'll show them.", next = "BACK", fx = { affinity = 2 } },
        { text = "Do the braves look down on hunters with beasts?", next = "hunter_braves" },
      },
    },
    hunter_braves = {
      lines = { { id = "hb_default", text = "Lots of the old ones do, and my father was one of them until Lanka took a prairie wolf down to the battleboar pens and came back with more meat than six braves. Now he says a beast is a brave who never complains, and he says it as if he thought of it himself." } },
      choices = {
        { text = "A beast is a brave who never complains. I like that.", next = "BACK", reply = "So do I, though don't tell my father it was Lanka's idea first. Let him have it.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Braves with spears are the old way, and the old way isn't enough.", next = "BACK", reply = "Careful, he'll hear you, and he still has a strong arm. But I think you're right, a little.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you, Grull.", next = "BACK" },
      },
    },
    lead = {
      lines = { { id = "l_default", text = "I'll lead the way my grandmother did, from the front. If that's wrong, the tribe can tell me so." } },
      choices = {
        { text = "I believe you.", next = "BACK", reply = "I'll try to deserve it. Say that to my grandmother and see if she agrees.", fx = { affinity = 2, align = { honor = 1 } } },
        { text = "A wise chief leads from where the spears can't reach.", next = "BACK", reply = "Then he's no chief of mine, and no Hawkwind either. I'll lead from the front, and if I fall, the next will lead from the front too.", fx = { align = { honor = -1 } } },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Both, if you ask me, and nobody ever does. A shaman who sits by the fire knows less about plainstriders than one who's chased them, and the Bristleback won't wait for a blessing before they raid." } },
      choices = {
        { text = "I'll hunt beside the braves and earn my place there.", next = "BACK", reply = "Good, then come chase plainstriders with me, and you'll learn more than any fire could teach. The braves will be glad of you.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Let the spirits strike from afar. I won't risk my own hide.", next = "BACK", reply = "Strike from afar, then, and keep your hide whole, but don't expect a song about it. The braves sing about the ones who run with them.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xmesa = {
      lines = {
        { id = "xme_default", text = "Ha! She'd bet against me, because she always did. I'll race you gladly once the battleboars are thinned, though, and the loser carries the plainstriders home and thanks the Earth Mother for every one out loud." },
      },
      choices = {
        { text = "Agreed. Start practising your thanks, Grull.", next = "BACK", fx = { affinity = 2, trait = { witty = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hunts = {
      lines = {
        { id = "hunts_d", text = "We go out before An'she is over the rim, with the wind in our faces so the plainstriders cannot smell us. I take the point, Brave Windfeather takes the left, and whoever is newest carries the water and keeps quiet." },
      },
      choices = {
        { text = "And when you find the herd?", next = "hunts_herd" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hunts_herd = {
      lines = {
        { id = "hunts_herd_d", text = "Then we wait, which is the part I am worst at. My father says a hunt is nine parts waiting and one part running, and that I have the proportions backwards." },
      },
      choices = {
        { text = "What happens after the kill?", next = "hunts_feast" },
        { text = "Your father is right about the waiting.", next = "BACK", fx = { trait = { patient = 1 } } },
      },
    },
    hunts_feast = {
      big = true,
      lines = {
        { id = "hunts_feast_d", text = "We thank the beast, and then nothing is wasted. Nawka Wildsong takes the hides, Moodan Sungrain takes the fat for his ovens, and the whole camp eats together, with the one who made the kill eating last." },
      },
      choices = {
        { text = "Last? The hunter earned the first cut.", next = "BACK", reply = "I said so myself when I was a calf, and my grandmother cuffed my ear for it. The hunter eats last so that he remembers who he hunts for.", fx = { align = { honor = -1 } } },
        { text = "That's right. The hunt is for the camp.", next = "BACK", reply = "You understand it better than I did at your age. You will hunt with us whenever you like.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    look = {
      lines = {
        { id = "look_d", text = "So the elders keep telling me, usually just before they tell me I have none of his patience. I would rather have my grandmother's look, if I am honest, because even the Bristleback know to keep clear of her." },
      },
      choices = {
        { text = "Then earn her look on the hunt.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },

  topics = {
    _none = { { id = "tp_none", text = "Ask my father. I'm better at the hunt than at answers, and he's had more seasons to gather them." } },
    quilboar = { { id = "tp_quilboar", text = "The Bristleback are cowards who strike from the brush and run. I hunt them, and I am faster than they are." } },
    cairne = { { id = "tp_cairne", text = "Cairne is the greatest hunter of our people, and I want to be like him. My father says I am too eager, and Cairne says the same, so I suppose they are both right." } },
    earth_mother = { { id = "tp_earth_mother", text = "The Earth Mother gives the hunt its meaning, and I thank her for every kill. My father taught me that, and I have never forgotten it." } },
  },
}

-- Greatmother Hawkwind
P:NPC {
  key = "mul_greatmother", id = TODO_NPC("Greatmother Hawkwind"), name = "Greatmother Hawkwind",
  race = "Tauren", gender = "female", bible = "bibles/mulgore.md", role = "questgiver", tier = "quest",
  communities = { "narache" }, temper = { "patient", "wry" }, values = { "family", "duty" },
  notices = { "class", "greenness" },
  impression = {
    first = "She can hear a hurried step in a water pitcher.",
    third = "{name} carried on a conversation with Greatmother Hawkwind at the well.",
  },
  greetings = {
    { id = "g_default", text = "Come around to this side, child. The wind blows the spray away from us here." },
    { id = "g_back", when = { metBefore = true }, text = "I wondered whose feet I heard coming down the path. How far have they taken you?" },
    { id = "g_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "Sit by me, {name}. The water will be just as cool when we've finished talking." },
  },
  notice = {
    { id = "n_class", cat = "class", when = { class = "SHAMAN" }, text = "When you speak to the water, put in a good word for my old knees." },
    { id = "n_greenness", cat = "greenness", when = { maxLevel = 4 }, text = "You can loosen your grip on that handle. The pitcher has no wish to escape." },
  },
  start = "hello",
  nodes = {
    hello = {
      narr = "She dips a cracked pitcher sideways into the water and watches the bubbles rise.",
      lines = {
        { id = "hello_default", text = "My son sends the swiftest young hunters in Narache to help me here. By the time they reach the camp again, most have learned to walk very slowly." },
        { id = "hello_task", when = { questActive = TODO_QUEST("A Humble Task") }, tags = { "news" }, text = "So the chief has found me another pair of hands. Take a pitcher from the well and carry it northwest to him in Camp Narache. I'll follow at my own pace." },
      },
      again = {
        { id = "h_again1", text = "I can listen while I draw another." },
        { id = "h_again2", text = "Come closer if the wind is swallowing my words." },
      },
      choices = {
        { text = "I could run that far with a pitcher.", next = "pace" },
        { text = "That one has a crack in it.", next = "crack" },
        { text = "Does the chief ever draw water himself?", next = "chief" },
        { text = "Grull sends the newest hunter for water too.", next = "hunt", when = { class = "HUNTER" } },
        { text = "May the Earth Mother ease your walk home.", next = "END" },
      },
    },
    pace = {
      big = true,
      lines = { { id = "pace_default", text = "You could, and every little flower along the trail would thank you. Tell me, if a calf came thirsty to your side on the way up, how much would you give it?" } },
      choices = {
        { text = "The calf drinks first. I can always come back.", next = "BACK", reply = "I was hoping you would say that. Now you know why these old legs are so tired.", fx = { align = { light = 1 } } },
        { text = "The camp needs the water. The calf can follow me here.", next = "BACK", reply = "Walk slowly enough for it to keep up, then. A calf can be a very small thing in this grass.", fx = { align = { light = -1 } } },
        { text = "I should think on that a little.", next = "BACK" },
      },
    },
    crack = {
      lines = { { id = "crack_default", text = "Watch where the bubbles stop. I fill it to there, and the clay above the water stays dry. Grull has offered to break it for me a dozen times." } },
      choices = {
        { text = "Why keep it?", next = "grull" },
        { text = "I see the mark now.", next = "BACK" },
      },
    },
    grull = {
      lines = { { id = "grull_default", text = "It holds just enough for me to carry up the hill without resting. If I let him bring me a fine new one, I shall fill it to the lip out of pride." } },
      choices = {
        { text = "I'll leave that pitcher to you, Greatmother.", next = "BACK" },
      },
    },
    chief = {
      lines = { { id = "chief_default", text = "When he was a calf, he would race down here at dawn to see who had come to drink in the night. He still looks for tracks before he looks at the water." } },
      choices = {
        { text = "Whose tracks does he hope to find?", next = "tracks" },
        { text = "I can picture him doing that.", next = "BACK" },
      },
    },
    tracks = {
      lines = { { id = "tracks_default", text = "Once he hoped for a great cat. Now he looks for the split hoof of a Bristleback, and takes great pleasure in finding nothing at all." } },
      choices = {
        { text = "I'll watch the path on my way up.", next = "BACK" },
      },
    },
    hunt = {
      lines = { { id = "hunt_default", text = "Then my grandson has learned something. You remember every hunter's face once you have gone down the line with a ladle and seen who takes a little less for the next one." } },
      choices = {
        { text = "I'll pay attention on the next hunt.", next = "BACK" },
      },
    },
  },
  topics = {
    grull = { { id = "tp_grull", text = "Grull was all knees when he first came hunting with us. He can still trip over them when he's eager enough." } },
    _none = { { id = "tp__none", text = "That tale hasn't come down to the well yet. Give it a few mornings." } },
  },
}
