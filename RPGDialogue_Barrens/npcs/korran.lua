-- Korran, Belgrom Rockmaul's watcher at the Crossroads, studying the insects of the Field of Giants. Voice: bibles/korran.md
-- A careful, curious troll who started out collecting eggs and is now quietly frightened of what he found.
local P = RPGDialogueAPI:Pack("rpgd.barrens")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "korran", id = TODO_NPC("Korran"), name = "Korran",
  bible = "bibles/korran.md", role = "scholar", tier = "quest",
  communities = { "crossroads" }, temper = { "calm" }, values = { "curious", "loyal" },
  notices = { "class", "trophy" },
  impression = {
    first = "He has stopped calling the insects beetles.",
    third = "{name} met Korran at the Crossroads, a Darkspear watcher who studies the silithid of the Field of Giants for Belgrom Rockmaul.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Hey, mon! You come back to old Korran, and I be glad of it. Come, I got new things to tell you about dem bugs." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Hey, mon, step over here. Stand out of de south road and say what you want, because I be busy watching for de swarm." },
    { id = "g_watch", text = "Easy, mon. I be watching the south road, and you be standing in the way of it." },
    { id = "g_eggs", when = { questActive = TODO_QUEST("Egg Hunt"), ["not"] = { questReady = TODO_QUEST("Egg Hunt") } }, text = "The eggs be in the mounds in the Field of Giants, mon. Dig with the claw I gave you, and don't stay long by any one mound." },
    { id = "g_note", when = { questActive = TODO_QUEST("The Swarm Grows") }, text = "Belgrom be outside de warriors' hall in Orgrimmar, mon. Put the note in his hand, not his guard's." },
    { id = "g_parts", when = { questActive = TODO_QUEST("Parts of the Swarm") }, text = "Bring me carapace, talon and heart from those bugs, mon. Every piece teach me a little more, and I don't like most of it." },
    { id = "g_away", when = { away = 14 }, text = "You been gone {away}, mon, and the mounds in the south grew while you were away. I know, because I measure them." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You got stronger since you carried my eggs, mon. Good, because the bugs got stronger too." },
  },

  notice = {
    { id = "n_druid", cat = "class", when = { class = { "DRUID", "HUNTER" } },
      text = "You know beasts, mon. Tell me, then, have you ever seen a beast that thinks like a hive?" },
    { id = "n_trophy", cat = "trophy", when = { questDone = TODO_QUEST("Parts of the Swarm") },
      text = "You still smell like silithid, mon. I'd know that smell in my sleep now, and some nights I do." },
  },

  start = "hello",
  nodes = {
    x4_tauren = {
      lines = {
        { id = "x4_tauren_1", text = "Ruga Ragetotem at Camp Taurajo says his grandmothers told of a desert far to the south, mon, where such things swarm under the sand like ants. He don't like talkin' about it, an' he looks south when he does." },
      },
      choices = {
        { text = "What else did Ruga say?", next = "x4_tauren2" },
        { text = "A desert full of these things. That's grim.", next = "BACK", reply = "Grim enough, mon. Even de old tauren never went dere, an' dey went everywhere." },
        { text = "I'll ask Ruga myself. Something else.", next = "BACK" },
      },
    },
    x4_tauren2 = {
      lines = {
        { id = "x4_tauren2_1", text = "Only dat the old tauren never went dere, an' they had a word for it dat means the place where the ground eats. I wrote it down, mon, but I don't know how to say it right, an' Ruga won't say it twice." },
      },
      choices = {
        { text = "Then the word itself is a warning.", next = "BACK", reply = "Dat be what I thought too, mon. I keep it on de first page." },
        { text = "Old tales grow in the telling.", next = "BACK", reply = "Maybe so, mon, but dis one be growin' in the ground too." },
      },
    },
    x4_attack = {
      lines = {
        { id = "x4_attack_1", text = "A kodo herd, mon, on de edge of de Field of Giants, an' de herders still don't talk about it. The bugs came up from de mounds all at once an' took the young ones, an' then they went back down an' the ground closed over." },
      },
      choices = {
        { text = "Did anyone fight them off?", next = "x4_attack2" },
        { text = "Like the ground swallowed the herd.", next = "BACK", reply = "Dat be just what de herders said, mon. One moment dere be kodo, de next only dust." },
        { text = "That's enough, Korran. Something else.", next = "BACK" },
      },
    },
    x4_attack2 = {
      lines = {
        { id = "x4_attack2_1", text = "The herders tried, wit' spears, an' the spears broke on de shells. Dat be why I study 'em, mon, so somebody know where de shells be soft before de next herd. You fought one yet, {class}?" },
      },
      choices = {
        { text = "I have. The joints at the legs are weak.", next = "BACK", reply = "De legs! I write dat down, mon. You be more useful dan Belgrom already.", fx = { trait = { brave = 1 } } },
        { text = "Not yet, and I don't want to.", next = "BACK", reply = "Good sense, mon. Dey be no beast you want to meet on purpose.", fx = { trait = { cautious = 1 } } },
      },
    },
    hello = {
      lines = {
        { id = "visit_first", key = true, priority = 34, when = { metBefore = false,
          ["not"] = { any = { { questActive = TODO_QUEST("Egg Hunt") }, { questDone = TODO_QUEST("Egg Hunt") } } } },
          text = "Put your ear to the ground in the Field of Giants and you'll hear it, mon. Something be scratching beneath those mounds." },
        { id = "visit_curious", tags = { "news" }, once = true, priority = 35,
          when = { questReady = TODO_QUEST("Egg Hunt"), npcFlagBefore = "korran_intro_curious", ["not"] = { npcFlag = "korran_report" } },
          text = "I want to listen for that scratching again. How many eggs did you find, mon?" },
        { id = "visit_cautious", tags = { "news" }, once = true, priority = 35,
          when = { questReady = TODO_QUEST("Egg Hunt"), npcFlagBefore = "korran_intro_cautious", ["not"] = { npcFlag = "korran_report" } },
          text = "Two ears still on your head! Good, mon. Did you bring back the claw as well as the eggs?" },
        { id = "visit_ready", priority = 25, when = { questReady = TODO_QUEST("Egg Hunt"), ["not"] = { npcFlag = "korran_report" } },
          text = "Do you have the silithid eggs? Let me get a little sand to rest them in." },
        { id = "h_default", key = true, text = "Korran, of the Darkspear. Belgrom Rockmaul send me to the Crossroads to watch the land and write down what happen, and what be happening, mon, be insects." },
        { id = "h_before", when = { questBefore = TODO_QUEST("Egg Hunt") },
          text = "There be creatures in the Field of Giants to the south, mon, insects big as raptors, coming up out of mounds in the earth. Take this digging claw and bring me some of their eggs, because I want to know what hatch from them before they hatch here." },
        { id = "h_eggs_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("Egg Hunt"), days = 3 } },
          text = "Good eggs, mon, and heavy. I been opening them carefully, and what be inside look like it know I be watching it." },
        { id = "h_swarm_before", when = { questBefore = TODO_QUEST("The Swarm Grows") },
          text = "Many travelers help me gather eggs, mon, and they all tell the same stories of how deadly these creatures be. I heard enough to think they a much larger threat than my masters believe, and Belgrom needs to hear it." },
        { id = "h_parts_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("Parts of the Swarm"), days = 3 } },
          text = "The parts you brought from Thousand Needles match the ones from the Field of Giants, mon. Same creatures, two places, far apart, and that mean they be spreading, or they be everywhere already." },
      },
      again = {
        { id = "h_again", text = "De bugs don't mind waitin', mon, so neither do I." },
        { id = "h_again2", text = "I talk better than I sleep dese days, wit' de beetles crawlin' in my hammock." },
      },
      choices = {
        { text = "What's making that sound?", next = "BACK", paged = true,
          when = { metBefore = false, heardLine = "korran.visit_first", ["not"] = { npcFlag = "korran_intro" } },
          reply = "Silithid dig whole tunnels down there. I want a look at their eggs before we find out how many more be coming.",
          fx = { trait = { curious = 1 }, npcFlag = { set = { "korran_intro", "korran_intro_curious" } } } },
        { text = "I'd rather keep my ears. Is there another way to look?", next = "BACK", paged = true,
          when = { metBefore = false, heardLine = "korran.visit_first", ["not"] = { npcFlag = "korran_intro" } },
          reply = "Use a digging claw to open the mounds. Keep your head up while you dig, mon, and bring the claw back with the eggs.",
          fx = { trait = { cautious = 1 }, npcFlag = { set = { "korran_intro", "korran_intro_cautious" } } } },
        { text = "Here's the claw and a dozen eggs.", next = "BACK", paged = true,
          when = { questReady = TODO_QUEST("Egg Hunt"), ["not"] = { npcFlag = "korran_report" } },
          reply = "I'll put the claw aside. I want to see how these eggs fit together the way they did in the mound.",
          fx = { trait = { reserved = 1 }, npcFlag = "korran_report" } },
        { text = "I brought the claw and all twelve eggs. Where will you keep them?", next = "BACK", paged = true,
          when = { questReady = TODO_QUEST("Egg Hunt"), ["not"] = { npcFlag = "korran_report" } },
          reply = "Well away from the bunks, mon. I've seen what crawls out of a hole that size.",
          fx = { trait = { cautious = 1 }, npcFlag = "korran_report" } },
        { text = "These insects look like nothing else in the Barrens.", next = "insects" },
        { text = "Since when does Belgrom care about bugs?", next = "belgrom" },
        { text = "Who else is helping you?", next = "moktar" },
        { text = "I've studied beasts. Let me look at the eggs.", next = "study", when = { class = { "DRUID", "HUNTER" } } },
        { text = "I brought the eggs. What did you find?", next = "findings", when = { questDone = TODO_QUEST("Egg Hunt") } },
        { text = "I'll help you.", next = "BUSINESS" },
        { text = "What do the orcs at the Crossroads make of your notes?", next = "w5_notes" },
        { text = "Do the tauren know more of these insects?", next = "x4_tauren" },
        { text = "Have the silithid ever attacked anyone?", next = "x4_attack" },
        { text = "Watch the road, Korran.", next = "END" },
      },
    },
    w5_notes = {
      lines = { { id = "w5_notes_l", text = "Dey laugh, mon. A troll writin' about bugs, dey say, an' dey slap me on de back. But Thork, he reads every page. He don't laugh. He just ask me how many, an' how fast, an' write it down himself." } },
      choices = {
        { text = "Should Orgrimmar hear of this now?", next = "w5_notes2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w5_notes2 = {
      lines = { { id = "w5_notes2_l", text = "Dat be de question I chew on. Belgrom want proof, real proof, before he carry it to de Warchief. But de bugs, dey don't wait for proof. Every week dere be more holes in de ground out past Taurajo." } },
      choices = {
        { text = "Wait for proof. A false alarm costs Belgrom his voice.", next = "BACK", reply = "Ya, I know it. Dat be what Belgrom say too. I just don't like waitin' wit' bugs.", fx = { align = { order = 1 } } },
        { text = "Send word now. Proof comes too late with things like these.", next = "BACK", reply = "You talk like me at night, mon, when I can't sleep. Maybe I send a letter anyway.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    insects = {
      lines = { { id = "i_default", text = "The tauren call them silithid, mon, and they come up out of mounds in the Field of Giants. Big, hard-shelled, many legs, and they never seem to fight alone." } },
      choices = {
        { text = "Where do they come from?", next = "origin", fx = { learn = { "silithid" } } },
        { text = "Can we turn to something else, Korran?", next = "BACK", fx = { learn = { "silithid" } } },
      },
    },
    origin = {
      lines = { { id = "o_default", text = "From under the earth, mon, that much be plain. But how deep under, and from where, I don't know, and the mounds keep getting bigger every week I measure them." } },
      choices = {
        { text = "What happens if they keep growing?", next = "origin_end" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    origin_end = {
      big = true,
      lines = { { id = "oe_default", text = "Then one day they come up somewhere that ain't empty, mon, and the Crossroads be the closest thing that ain't empty. I would rather we burn the mounds now and look foolish than wait and be right." } },
      choices = {
        { text = "Then burn the mounds before they spread.", next = "BACK", reply = "Dat's de kind of talk Korran likes to hear, mon. Fire be the only thing dem bugs understand, and the spirits won't mind a little smoke.", fx = { align = { order = 1 } } },
        { text = "Study them first. Burning teaches us nothing.", next = "BACK", reply = "You be braver than me, then, to go poking at dem mounds with a stick and a notebook. Study all you like, but keep a torch close, ya?", fx = { affinity = 1, align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    belgrom = {
      lines = { { id = "b_default", text = "Belgrom care about anything that might make him look wise to the Warchief, mon, and bugs be no different. He thought I was chasing beetles at first, but I been his loyal servant a long time, and now he read every letter, even the long ones about dung beetles." } },
      choices = {
        { text = "Belgrom doesn't seem to deserve your loyalty.", next = "loyal" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    loyal = {
      lines = { { id = "lo_default", text = "He be loud, mon, and proud, and he make his mistakes. But he listen when it count, and he never left one of his own out in the cold, so yes, he get my loyalty." } },
      choices = { { text = "So he earned it, then. Something else.", next = "BACK" } },
    },
    moktar = {
      lines = { { id = "m_default", text = "Moktar Krin always look out for me, mon. He be in Thousand Needles now, at the Rustmaul Dig Site, fighting the dwarves for Belgrom, and he say the same bugs crawl up out of the ground there too." } },
      choices = {
        { text = "Then they're spreading farther than anyone thinks.", next = "BACK", fx = { learn = { "silithid" } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    study = {
      lines = { { id = "s_default", text = "Look close, mon, but don't touch the shell, because it be warm even when it should be cold. Tell me what your eyes see, because mine be tired of seeing it alone." } },
      choices = {
        { text = "They move like one creature with many bodies.", next = "BACK", fx = { affinity = 2, trait = { curious = 1 } } },
        { text = "It's just a bug, Korran, only a very big one.", next = "BACK" },
      },
    },
    findings = {
      lines = { { id = "f_default", text = "Every egg be the same size, mon, the same shape, the same weight, like they been made and not laid. Beasts don't do that. Something with a plan do that." } },
      choices = { { text = "That's not a comforting thought.", next = "BACK", fx = { affinity = 1 } } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "A Darkspear, a watcher, and Belgrom's eyes in the Barrens. I write down what I see, mon, and lately I see bugs." } },
    advice = { { id = "tp_ad", text = "If a thing never fights alone, mon, don't you fight it alone either." } },
    silithid = { { id = "tp_sil", text = "The silithid, mon. I know more about them than any troll should, and still not enough.", next = "insects" },
      { id = "tp_sil2", text = "Every mound I measure be bigger than the last. Write that down somewhere, mon, in case I ain't here to say it." } },
    centaur = { { id = "tp_centaur", text = "De Kolkar be an annoyance, mon, but they children next to what lives in the Field of Giants. I take ten centaur over one of dem hives wakin' up." } },
    quilboar = { { id = "tp_quilboar", fx = { learn = { "razorfen" } }, text = "Razormane all through the south, mon, and dey warrens at Razorfen grow bigger every year. Belgrom wants them watched, and I watch them, but I keep comin' back to the insects." } },
    ahn_qiraj = { { id = "tp_ahn_qiraj", text = "There be talk among de goblins of a walled city in Silithus, somewhere under the sands, where dese insects come from. I don't know if it be true, but I'd rather not find out the hard way." } },
    thrall = { { id = "tp_thrall", text = "De Warchief wants to know what be comin' before it comes, and dat's what Belgrom and I be for. I'd like to tell him somethin' good for once." } },
    _none = { { id = "tp_none", text = "I only watch one thing these days, mon, and that ain't it." } },
  },
}
