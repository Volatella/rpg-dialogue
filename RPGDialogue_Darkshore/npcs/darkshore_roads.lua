-- Darkshore off the road: Balthule Shadowstrike watching the Tower of Althalaxx for Delgren the Purifier,
-- and Sentinel Tysha Moonblade on the road west of Ameth'Aran. Classic only.
-- Voice: bibles/darkshore_roads.md
local P = RPGDialogueAPI:Pack("rpgd.darkshore")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Balthule Shadowstrike
---------------------------------------------------------------------------
P:NPC {
  key = "balthule", id = TODO_NPC("Balthule Shadowstrike"), name = "Balthule Shadowstrike",
  bible = "bibles/darkshore_roads.md", role = "questgiver", tier = "quest",
  communities = { "darkshore_wilds" }, temper = { "watchful", "earnest" }, values = { "dutiful", "devout" },
  notices = { "class", "stealth" },

  impression = {
    first = "He speaks of the Light with a new convert's shy pride.",
    third = "{name} met Balthule Shadowstrike, a night elf scout watching the Dark Strand cult at the Tower of Althalaxx for Delgren the Purifier.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Down, friend, quickly! Good; I'm glad it's you, and I'll tell you what I've seen since you were last here." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Keep low. You've come back, and you're making a great deal of noise about it, so say what you need quickly." },
    { id = "g_hello", text = "Down, quickly, before they see you from the tower! Good. Now, who sent you?" },
    { id = "g_back", when = { metBefore = true }, text = "Keep your head low, friend. They've doubled the watch on the tower since you were last here." },
    { id = "g_done", when = { questDone = TODO_QUEST("The Tower of Althalaxx") },
      text = "Elissa sent you after me, didn't she? I owe her an apology for my silence, and you a thank-you for the walk." },
  },

  notice = {
    { id = "n_pala", cat = "class", when = { class = "PALADIN" },
      text = "Light be praised, you're one of Delgren's sort, and I could weep for the help. Light be with you, as he taught me to say." },
    { id = "n_stealth", cat = "stealth", when = { stealthed = true },
      text = "I didn't hear you come, and I've been listening for days. The cultists won't hear you either, which is the best news I've had all week." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I'm Balthule Shadowstrike, and I'm watching the Tower of Althalaxx for my master, Delgren the Purifier. A company of warlocks has taken the tower and the ground around it, and I don't yet know what they want." },
        { id = "h_parch", tags = { "news" }, when = { questActive = TODO_QUEST("The Tower of Althalaxx") },
          text = "The warlocks carry scraps of parchment, orders or notes, I can't tell, and I've collected a few already. Bring me more, but don't go into the tower itself, because what's inside is beyond the two of us." },
        { id = "h_pala", when = { class = "PALADIN" },
          text = "A paladin of the Light, here at the tower! Delgren told me his order would send more of you one day, and I confess I didn't believe him." },
        { id = "h_nelf_pri", when = { race = "NightElf", class = "PRIEST" },
          text = "A {g:priest|priestess} of Elune, I think, though the light's poor here. You may think me strange, a kaldorei learning a human faith, but I've found the two don't argue as much as you'd expect." },
      },
      again = {
        { id = "h_again", text = "Keep your voice down when you ask it." },
        { id = "h_again2", text = "The tower isn't going anywhere, more's the pity." },
      },
      choices = {
        { text = "What was the Tower of Althalaxx, before the warlocks came?", next = "ba_tower" },
        { text = "Who are these warlocks?", next = "cult" },
        { text = "A night elf serving a human paladin?", next = "delgren" },
        { text = "Shouldn't you head back to Auberdine and report?", next = "stay" },
        { text = "What does the Light mean to you?", next = "light" },
        { text = "What did the parchments say?", next = "parchment", when = { questDone = TODO_QUEST("The Tower of Althalaxx") } },
        { text = "What do you do on the long nights of watching?", next = "w_nights" },
        { text = "I'll keep my head down.", next = "END" },
      },
    },

    ba_tower = {
      lines = {
        { id = "bat_default", narr = "He peers through the ferns at the dark spire, keeping his voice to a breath.", text = "An old Highborne tower, from before the Sundering. The druids say a sorcerer named Althalaxx studied things there that should never have been studied. It stood empty for ten thousand years. Then these warlocks found it, and the old stones remembered what they were for." },
      },
      choices = {
        { text = "What did Althalaxx study?", next = "ba_to_study" },
        { text = "Nobody ever thought to tear it down?", next = "ba_to_down" },
        { text = "Pull it down, stone by stone, once the cult is gone.", next = "ba_to_raze", fx = { align = { order = 1 } } },
        { text = "Cleanse it and keep it. Old places can be redeemed.", next = "ba_to_keep", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ba_to_study = {
      lines = {
        { id = "bats_default", text = "Demons, I think, and the ways of calling them. Delgren says the stones themselves are steeped in it, like wine in a cask. A warlock standing inside that tower is twice as strong as one standing outside." },
      },
      choices = {
        { text = "Then they must be stopped quickly.", next = "BACK", reply = "Yes. And quietly, if we can manage it. Keep your voice down.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ba_to_down = {
      lines = {
        { id = "batd_default", text = "My people prefer to forget the Highborne ever existed. A tower nobody speaks of is a tower nobody visits, or so they thought. It seems the warlocks read older histories than we do." },
      },
      choices = {
        { text = "Forgetting isn't the same as forgiving.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ba_to_raze = {
      lines = {
        { id = "batr_default", text = "Delgren wants the same, and I agree with him. Some places are too poisoned to save. Better a pile of rubble than a door the next cult can open." },
      },
      choices = {
        { text = "Then let's make rubble.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    ba_to_keep = {
      lines = {
        { id = "batk_default", narr = "He looks at you in surprise, then thoughtfully back at the tower.", text = "Delgren would say the Light can cleanse anything, given time. I've seen him do stranger things. But I'd want a great many priests standing in that tower before I'd sleep there." },
      },
      choices = {
        { text = "Fair enough.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    cult = {
      lines = { { id = "cu_default", text = "They call themselves the Dark Strand, and most of them are humans, come across the sea with the boats and robed like scholars, far too fond of fel fire. But the one they answer to keeps to the top of the tower, and the one time I glimpsed him, he was kaldorei, robed like the Highborne of old." } },
      choices = {
        { text = "A night elf leads them?", next = "cult_kal" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    cult_kal = {
      lines = { { id = "ck_default", text = "So it seems, and that's what frightens me most. We swore off that magic ten thousand years ago because of what it did to us, and one of our own has gathered strangers a day from Auberdine to light the old fires again." } },
      choices = {
        { text = "Then they must be stopped, whatever it costs.", next = "BACK", reply = "It may cost a great deal, {class}, and I would rather it cost them than us. Still, I hope it does not come to blades.", fx = { align = { order = 1 }, learn = { "dark_strand" } } },
        { text = "They chose their path. Watch them, but don't start a war.", next = "BACK", reply = "Wise, and probably what Delgren would say too. I will keep watching, and you keep listening.", fx = { align = { order = -1 }, learn = { "dark_strand" } } },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },

    delgren = {
      lines = { { id = "de_default", text = "He came to Ashenvale with a company of paladins to fight demons and undead, and he asked the Sentinels for a scout who knew the northern woods. They sent me, mostly to be rid of me, I think, and I've learned more from him in a season than in a century of patrols." } },
      choices = {
        { text = "What has he taught you?", next = "light" },
        { text = "Do the Sentinels mind?", next = "delgren_mind" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    delgren_mind = {
      lines = { { id = "dm_default", text = "Some of the elder ones think I've forgotten Elune, and they say so, usually when I'm in earshot. I haven't forgotten her at all, but Delgren speaks to me as an equal, and the elders never once have." } },
      choices = {
        { text = "Good teachers earn loyalty. You chose well.", next = "BACK", reply = "I would choose him again a hundred times. He taught me more in one season than my elders did in a century.", fx = { align = { honor = 1 } } },
        { text = "Your elders have a point. Remember who you are.", next = "BACK", reply = "I suppose, and I have never truly forgotten. But my elders never sat up with me through a fever, and he did.", fx = { align = { honor = -1 } } },
      },
    },

    stay = {
      lines = { { id = "st_default", text = "Elissa will be cross, I know, and she'll be right to be. But the day I leave will be the day they do something worth seeing, and I'll have missed it." } },
      choices = {
        { text = "Duty first. A report late is a report wasted.", next = "BACK", reply = "You are probably right, and Elissa would agree with you. I will send the report, and stay a little longer anyway.", fx = { align = { order = 1 } } },
        { text = "You're right to stay. Trust your instincts.", next = "BACK", reply = "I hoped you would say so, though Elissa will be cross with both of us. I want to see what they do when they think no one is watching.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    light = {
      big = true,
      lines = {
        { id = "li_default", text = "That there's something in us that can stand against the dark without needing the moon to be up. Delgren says the Light and Elune may be two faces of the same thing, and I've no idea if that's true, but I like that he wonders about it." },
        { id = "li_pala", when = { class = "PALADIN" }, text = "You'd know better than I would, {class}. To me it's still new, like a road I've only walked by night. But it's there when the moon isn't, and every night I'm surer of that." },
        { id = "li_nelf", when = { race = "NightElf" }, text = "You'll think it strange, coming from one of our own. But it's something in us that stands against the dark without waiting for the moon, and I can't stop listening for it now that Delgren's shown me where to listen." },
      },
      choices = {
        { text = "What has Delgren taught you of it?", next = "light_learn" },
        { text = "Have you ever called on it yourself?", next = "light_try" },
        { text = "Are you giving up Elune for it?", next = "light_elune" },
        { text = "Faith is faith. The name matters less.", next = "BACK", reply = "That's very nearly what Delgren says, and I'm glad to hear it from someone else. It makes me feel less like a traitor.", fx = { align = { light = 1 }, trait = { pious = 1 } } },
        { text = "A kaldorei should keep to Elune. That's where you belong.", next = "BACK", reply = "Perhaps I should, and my elders would thank you for saying it. But I can't unlearn what I've seen him do, and I won't pretend I didn't see it.", fx = { align = { order = 1 } } },
        { text = "Faith in anything is a crutch. Trust your bow.", next = "BACK", reply = "I trust my bow every day, {class}. It's the nights my bow can't help with that I've been praying through.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    light_learn = {
      lines = { { id = "ll_default", text = "Not spells, because he says the Light isn't a trick you learn. He taught me to pray as his order does, for strength and not for victory, and to face what I fear because the Light walks there too. Now I say his words on the tower at night, and the dark doesn't press as close." } },
      choices = {
        { text = "Strength, not victory. That's a soldier's prayer.", next = "BACK", reply = "I've been a soldier long enough to know how rare that prayer is. Most of us pray to win, and then blame the goddess when we don't.", fx = { align = { light = 1, honor = 1 } } },
        { text = "Victory is the only prayer worth answering.", next = "BACK", reply = "Then we'd be praying to different things, {class}, and I suspect yours answers less often. Delgren says the Light never promised anyone a win.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    light_try = {
      lines = { { id = "lt_default", text = "Once, and I've told no one but Delgren. A Sentinel took a fel bolt in the shoulder near the tower, and with nothing else to give her, I said his prayer with my hands on the wound. There was warmth and the bleeding slowed, whether from the Light or from Elune, and I haven't stopped thinking about it." } },
      choices = {
        { text = "Then it answered you. Don't doubt it.", next = "BACK", reply = "Delgren said the same, and then he made me eat something, because I'd gone white as a moonstone. I'm trying not to doubt it, {class}.", fx = { align = { light = 1 } } },
        { text = "Wounds close on their own. Don't read too much into it.", next = "BACK", reply = "Maybe you're right, and I'm a lonely scout seeing signs in the dark. But they don't close that fast, and I was there.", fx = { align = { light = -1 } } },
        { text = "Did Delgren say what it meant?", next = "light_delgren" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    light_delgren = {
      lines = { { id = "ld_default", text = "He said the Light doesn't ask what race you are, only what you're willing to stand for. Then he laughed and said his order would have to write a new rule, because no night elf had ever asked before. I think he was only half joking, and I was already wondering if I'd ask." } },
      choices = {
        { text = "Then ask him. You've earned the right.", next = "BACK", reply = "Perhaps I will, once the tower is quiet. I'd want to be worth his trouble before I put it to him.", fx = { align = { light = 1, order = -1 } } },
        { text = "Take it slowly. A vow like that is forever.", next = "BACK", reply = "And our forever is longer than his. That's the part that keeps me awake, more than the warlocks do.", fx = { align = { order = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    light_elune = {
      lines = { { id = "le_default", text = "No, and I won't. Elune watched over me long before Delgren came, and I still say her prayers when the moon rises. But I've started saying his when it sets, and some nights I can't tell where one prayer ends and the other begins. If that makes me half a convert, I'm not ashamed of it." } },
      choices = {
        { text = "Two lights are better than one in the dark.", next = "BACK", reply = "Most nights it feels exactly so. When the tower's fires burn, I'll take every light I can find.", fx = { align = { light = 1 } } },
        { text = "A divided heart serves neither well.", next = "BACK", reply = "My elders say exactly that, and perhaps they're right. But my heart was never so whole that the Light had to break it open.", fx = { align = { order = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    parchment = {
      lines = { { id = "pa_default", text = "Pieces of a ritual, and names, and a place far to the south where they meant to gather. Delgren will make more sense of it than I can, so my letter goes to him at Maestra's Post, far south in Ashenvale, and the sooner the better." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    w_nights = {
      lines = {
        { id = "w_nights_default", text = "Pray, mostly, in the way Delgren taught me, which is less like asking and more like standing very still and remembering why I am here. Then I count the lights in the tower windows, and I write the number down." },
      },
      choices = {
        { text = "What do the numbers tell you?", next = "w_nights2" },
        { text = "That sounds lonely.", next = "BACK", reply = "Lonely, but not idle. A watcher who stops counting is only someone standing in the dark." },
      },
    },
    w_nights2 = {
      lines = {
        { id = "w_nights2_default", text = "That there are more of them each week, and that they never sleep at the same hours twice, as if someone is teaching them to be careful. Whoever leads the Dark Strand has done this before. That frightens me more than the fel fire." },
        { id = "w_nights2_w1", when = { class = "PALADIN" }, text = "You walk the Light's road as Delgren does. When you see him, tell him I am still watching, and that I have not stopped praying in his way, or in Elune's." },
      },
      choices = {
        { text = "The Light keeps those who keep watch.", next = "BACK", fx = { align = { light = 1 } }, reply = "I hope so. On the worst nights, I am certain it does." },
        { text = "Prayer won't stop warlocks.", next = "BACK", fx = { align = { light = -1 } }, reply = "No, but it keeps me from running. Someone else can bring the swords." },
        { text = "Can we turn to something else, Balthule?", next = "BACK" },
      },
    },
  },
}

---------------------------------------------------------------------------
-- Sentinel Tysha Moonblade
---------------------------------------------------------------------------
P:NPC {
  key = "tysha", id = TODO_NPC("Sentinel Tysha Moonblade"), name = "Sentinel Tysha Moonblade",
  bible = "bibles/darkshore_roads.md", role = "soldier", tier = "quest",
  communities = { "darkshore_wilds" }, temper = { "steady", "dry" }, values = { "dutiful", "curious" },
  notices = { "class", "race" },

  impression = {
    first = "The ghosts of Ameth'Aran drove her off, and she admits it.",
    third = "{name} met Sentinel Tysha Moonblade by the road near Ameth'Aran, who sent them to read the tablets of the haunted ruin.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back from the ruins, and still in one piece! I'm glad, {class}; you've more nerve than I had, and I'll admit it freely." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back on my stretch of road. If you're headed for the ruins, go, and if not, keep to the road; I've a watch to keep." },
    { id = "g_hello", when = { ["not"] = { questDone = TODO_QUEST("The Fall of Ameth'Aran") } }, text = "Hold a moment on the road, {class}. You're headed toward Ameth'Aran, and I'd like a word before you go." },
    { id = "g_back", when = { ["not"] = { questDone = TODO_QUEST("The Fall of Ameth'Aran") }, metBefore = true }, text = "Back from the ruins, or still working up the nerve? I'll not judge either way." },
    { id = "g_done", when = { questDone = TODO_QUEST("The Fall of Ameth'Aran") },
      text = "You read both tablets and came back with your wits. That's more than I managed." },
    { id = "g_outsider", when = { race = { "Human", "Dwarf", "Gnome" } }, priority = 5,
      text = "Mind the road, outlander, and mind the ruins more. The dead in Ameth'Aran were old before your people learned to write." },
    { id = "g_soft", when = { npcFlagBefore = "tysha_soft" }, priority = 10,
      text = "Ah, the outlander who reads before touching. Come and stand on my road a while; you've earned the shade of it." },
  },

  notice = {
    { id = "n_pri", cat = "class", when = { class = { "PRIEST", "PALADIN" } },
      text = "You've a blessed look about you. The spirits in Ameth'Aran may not care for it, though, so don't count on it to keep them off." },
    { id = "n_nelf", cat = "race", when = { race = "NightElf" },
      text = "The ruins are our people's, {g:brother|sister}, and the dead in them were kaldorei once. Remember that, even when they're trying to kill you." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I am Sentinel Tysha Moonblade. To the east lie the ruins of Ameth'Aran, where Azshara's servants once worked their magic freely, and where their restless spirits still walk." },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("The Fall of Ameth'Aran") },
          text = "There are two great tablets in the ruins, one telling the Lay of Ameth'Aran and one telling of its fall. Read them both and tell me what they say, because the spirits came for me before I'd finished either." },
        { id = "h_done", when = { questDone = TODO_QUEST("The Fall of Ameth'Aran") },
          text = "A city that wanted more magic than the world could give it, and was given more than it could hold. I'll be thinking on that through a long watch, I suspect." },
        { id = "h_mage", when = { class = "MAGE" },
          text = "So a mage walks toward Ameth'Aran. I hope you're going there to learn what not to do, because the ruins teach that lesson very well." },
        { id = "h_human", when = { race = "Human" },
          text = "A human on the Ameth'Aran road. Your people have lost two kingdoms to fire in the last thirty years, so forgive me if I walk beside you to the ruins and not behind." },
        { id = "h_dwarf", when = { race = "Dwarf" },
          text = "A dwarf, and no pick on your shoulder, which I notice. The last of your kind on this road asked whether the carvings at Ameth'Aran would travel, and I told him the dead would sooner he did." },
        { id = "h_gnome", when = { race = "Gnome" },
          text = "A gnome. The last one through here carried a ticking box to measure the magic left in our tablets, so I'll ask you plainly whether you've brought one too." },
        { id = "h_nelf", when = { race = "NightElf" },
          text = "Ishnu-alah, {g:brother|sister}. It's a relief to see a face on this road that won't be dust in a century, and I mean no cruelty to anyone by saying so." },
        { id = "h_soft", when = { npcFlagBefore = "tysha_soft" },
          text = "I told Glynda about you, the outlander who read the tablets through while the dead screamed. She didn't believe me, which is fair, because a season ago I wouldn't have believed me either." },
      },
      again = {
        { id = "h_again", text = "Anything else before you go east?" },
        { id = "h_again2", text = "For once the road is quiet today." },
      },
      choices = {
        { text = "What happened at Ameth'Aran?", next = "ruin" },
        { text = "The spirits drove you off?", next = "spirits" },
        { text = "Why does it matter what the tablets say?", next = "why" },
        { text = "What did the tablets tell you, in the end?", next = "after", when = { questDone = TODO_QUEST("The Fall of Ameth'Aran") } },
        { text = "You don't seem fond of outsiders, Sentinel.", next = "young" },
        { text = "You look at me like a child loose in a temple.", next = "xyoung", when = { race = { "Human", "Dwarf", "Gnome" } } },
        { text = "Between kaldorei, Tysha: do you truly despise them?", next = "xnelf", when = { race = "NightElf" } },
        { text = "Still think we outlanders are children, Tysha?", next = "xsoft", when = { npcFlagBefore = "tysha_soft" } },
        { text = "I'll be on my way.", next = "END" },
      },
    },

    ruin = {
      lines = { { id = "ru_default", text = "It was a Highborne town, before the Sundering, full of Azshara's favourites and their arts. When the Well was destroyed, the magic they'd built their lives on tore loose, and the ones who died there never found their way to rest." } },
      choices = {
        { text = "Do you pity them?", next = "pity" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    pity = {
      lines = { { id = "pi_default", text = "Some days I do, because plenty of them were only servants and scribes who never chose anything. Other days I remember what Azshara's court did to the rest of us and I can't find much pity at all." } },
      choices = {
        { text = "Servants or not, they shared the blame.", next = "BACK", reply = "Perhaps they did, and the Sentinels would agree with you. Still, I cannot help pitying the scribes.", fx = { align = { light = -1 }, learn = { "highborne" } } },
        { text = "The dead deserve rest, whatever they did.", next = "BACK", reply = "I suppose, though the ruins will not let them have it. Some nights I hear them weeping from the road.", fx = { align = { light = 1 }, learn = { "highborne" } } },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },

    spirits = {
      lines = { { id = "sp_default", text = "They came up out of the stones while I was reading, cold and angry, and I ran. I'm a Sentinel, not a priestess, and I'd sooner face a dozen furbolgs than one thing my arrows go straight through." } },
      choices = {
        { text = "No shame in running from that.", next = "BACK", fx = { affinity = 1 } },
        { text = "A Sentinel shouldn't run from anything.", next = "spirits_run" },
      },
    },
    spirits_run = {
      lines = { { id = "sr_default", text = "A dead Sentinel guards nothing, {class}, and I've a road to watch. If you think yourself braver, the ruins are just east of here and they'll be glad of the company." } },
      choices = {
        { text = "Courage means standing your ground.", next = "BACK", reply = "I will stand mine, but on this road and not in those ruins. The travellers need warning, and I mean to give it.", fx = { align = { honor = 1 } } },
        { text = "You're right. Living to fight again is smarter.", next = "BACK", reply = "My sisters already have too many names to sing at the shrine. I am glad you understand.", fx = { align = { honor = -1 } } },
      },
    },

    why = {
      lines = { { id = "wh_default", text = "Bruises heal, but moss eats words for good. A tablet that says why a city fell is worth a few bruises to have read in time. The Sentinels keep the memory of these ruins for Darnassus, and we've lost so much of it already." } },
      choices = {
        { text = "I'll read them carefully, then.", next = "BACK", fx = { trait = { curious = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    after = {
      lines = { { id = "af_default", text = "That they sang of their city's beauty right up until the day it drowned in its own power, and that the singing didn't stop when the walls did. I think that's why the spirits are angry, because nobody ever told them the song was over." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },

    -- Kaldorei factions: Tysha holds the younger races in quiet contempt, as children who break things.
    young = {
      lines = {
        { id = "yo_default", key = true,
          text = "They are children, {class}, and I don't say it to wound anyone. Humans burn their own kingdoms down every few generations, dwarves dig until the mountain falls on them, and gnomes poisoned their own city, and now all three have come to play in the ruins of mine." },
      },
      choices = {
        { text = "Who taught you to think so little of them?", next = "young_why" },
        { text = "Children grow up. Give them a few centuries.", next = "BACK", reply = "They don't have a few centuries, which is rather my point. Each generation starts again from nothing and makes the same mistakes a little louder.", fx = { align = { order = 1 } } },
        { text = "You're right. They break whatever they touch.", next = "BACK", reply = "Then they write a ballad about how sorry they are. Remember that when one of them offers to carry something precious for you.", fx = { align = { order = -1 } } },
      },
    },
    young_why = {
      lines = {
        { id = "yw_default", text = "Ameth'Aran taught me. Last spring a gnome came down this road with a brass box that ticked, wanting to measure the magic still in our tablets, and a dwarf beside him asked whether the lintels would survive the trip to Ironforge, and they were both as cheerful about it as children in a temple." },
      },
      choices = {
        { text = "Did they take anything?", next = "young_took" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    young_took = {
      lines = {
        { id = "yt_default", text = "The ghosts saw to that, which is the only kindness those ghosts have ever done anyone. The gnome dropped his box and ran, and I keep it in my pack to remind me what the Alliance thinks our dead are for." },
      },
      choices = {
        { text = "Curiosity isn't contempt. They meant no harm.", next = "BACK", reply = "Children never mean harm, and the vase is broken all the same. Meaning well is a poor sort of glue.", fx = { align = { light = 1 } } },
        { text = "Keep the box. Some lessons deserve a keepsake.", next = "BACK", reply = "I intend to. The next time a human tells me the Alliance honours our ways, I'll take it out and wind it for him.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    xyoung = {
      lines = {
        { id = "xy_default", text = "I'll not pretend otherwise; to me you look like a child who has wandered into a shrine with mud on its boots. You may be a perfectly good child, but you'll be dead before the moss grows back over your footprints." },
      },
      choices = {
        { text = "Short lives still count. Judge me by what I do.", next = "xyoung_deeds", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Then I'll stop pretending to admire your ruins.", next = "BACK", reply = "Good, that's honest at least. Admire them from the road, then, where your boots can't reach them.", fx = { affinity = -1, align = { honor = -1 } } },
        { text = "I read the tablets while the dead screamed. Did a child do that?", tag = "Persuade", next = "xyoung_soft",
          check = { pass = { any = { { questDone = TODO_QUEST("The Fall of Ameth'Aran") }, { disposition = { min = 65 } } } } },
          fail = { next = "xyoung_fail", fx = { affinity = -1 } } },
      },
    },
    xyoung_deeds = {
      lines = {
        { id = "xyd_default", text = "Deeds, then. The kaldorei keep long tallies, and yours has very few lines in it yet, so fill them with care." },
      },
      choices = {
        { text = "I'll give you a long tally to read.", next = "BACK" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xyoung_soft = {
      lines = {
        { id = "xys_default", key = true, fx = { npcFlag = { set = { "tysha_soft" } } },
          text = "No, a child would have run, as I did. You went into Ameth'Aran and read the Lay through to its end with the dead howling at you, so perhaps I have been calling the wrong people children." },
      },
      choices = {
        { text = "That's all I wanted to hear.", next = "BACK", fx = { affinity = 2 } },
        { text = "Why did you think so little of outsiders before?", next = "young_why" },
      },
    },
    xyoung_fail = {
      lines = {
        { id = "xyf_default", text = "Words come quickly to your people, and so do the ballads afterward. Go out among the stones and show me with your hands, and then we'll talk." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
        { text = "Then I'll go and show you.", next = "END" },
      },
    },

    xnelf = {
      lines = {
        { id = "xn_default", text = "Despise is too warm a word, {g:brother|sister}; I simply see them clearly. Thundris lets them sleep in our inn and Elissa counts their crates as if they were gifts, but we're the ones who'll still be here when their grandchildren have forgotten why they came." },
      },
      choices = {
        { text = "We needed them at Hyjal, and we'll need them again.", next = "BACK", reply = "Perhaps we will, and I'll fight beside them when we do. Needing a thing and admiring it are not the same, though.", fx = { align = { honor = 1 } } },
        { text = "Let them come and go. Our memory outlasts their mistakes.", next = "BACK", reply = "Both our strength and our burden. I will not let what they broke be forgotten while I live.", fx = { align = { honor = -1 } } },
        { text = "And the Highborne, Tysha? Were they children too?", next = "xnelf_high" },
      },
    },
    xnelf_high = {
      lines = {
        { id = "xnh_default", text = "No, they were the eldest and wisest of us, and they drowned a continent. I know what you're doing, and it's a fair blow, though I'd still rather the dead of Ameth'Aran were left to us than shipped to Ironforge in straw.",
          fx = { learn = { "highborne" } } },
      },
      choices = {
        { text = "Then perhaps age isn't the same as wisdom.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },

    xsoft = {
      lines = {
        { id = "xso_default", text = "Not you, at least. I still carry the gnome's box, but I've stopped winding it, and I've told Glynda that one outlander reads the stones before touching them." },
      },
      choices = {
        { text = "Wind it for the next gnome, then.", next = "BACK", fx = { affinity = 1 } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "A Sentinel of Darnassus, set to watch this road and remember what lies at the end of it. The remembering is the harder half." } },
    explorers_league = { { id = "tp_league", text = "Dwarves who believe a ruin is a question to be dug up. Our ruins are answers, and they answered long ago." } },
    highborne = { { id = "tp_highborne", text = "Our eldest and our worst, and the reason I keep this road. Ameth'Aran is what their wisdom built." } },
    _none = { { id = "tp_none", text = "I watch one road and one ruin, {class}. Ask in Auberdine for the rest of the world." } },
  },
}
