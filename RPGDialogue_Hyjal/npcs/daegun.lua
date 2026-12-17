-- Yashiro, the orc blademaster burning the demons out of Dae'gun. Voice: bibles/hyjal.md
local P = RPGDialogueAPI:Pack("rpgd.hyjal")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "hyj_yashiro", id = TODO_NPC("Yashiro"), name = "Yashiro", title = "Blademaster",
  bible = "bibles/hyjal.md", role = "questgiver", tier = "major",
  communities = { "hyjal" }, temper = { "proud", "steady" }, values = { "brave", "stern", "loyal" },
  race = "Orc",
  notices = { "class", "race", "kit" },

  impression = {
    first = "His patience with the demons looks a great deal like grief.",
    third = "{name} met Yashiro, a solitary orc blademaster waging his own war on the demons who still hide on Mount Hyjal.",
  },

  greetings = {
    { id = "g_default", text = "Stand still a moment and let the wind tell me who you are, as the spirits of my fathers taught." },
    { id = "g_back", when = { metBefore = true }, text = "You came back. The mountain has not finished testing you, then." },
    { id = "g_horde", when = { faction = "Horde" }, text = "Lok'tar. It is good to see the Horde's colours this far from home." },
    { id = "g_after", when = { questDone = TODO_QUEST("Yashiro's Windwalk") }, text = "Blade-friend. Sit by my fire whenever you pass; you have earned the warmth." },
    { id = "g_away", when = { away = 14 }, text = "You have been gone {away}, and the wind still knows you, so sit by the fire a moment before you speak." },
    { id = "g_away_long", when = { away = 60 }, text = "You have been gone {away}, and the demons in Dae'gun did not wait for you, but I am glad you came back, for I have buried enough who did not." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You have grown stronger since we last stood together, and I can hear it in how you move, so perhaps now you are ready to hunt beside me in Dae'gun." },
    { id = "g_word_helped", when = { word = "helped" }, text = "The mountain speaks of what you have done for it, and I have heard it even at my fires in Dae'gun. That is a good name to carry." },
    { id = "g_word_threat", when = { word = "intimidated" }, text = "I hear you made someone on this mountain afraid of you, and a blade that frightens its own allies is held wrong, so save it for the demons." },
  },

  notice = {
    { id = "n_warrior", cat = "class", when = { class = "WARRIOR" },
      text = "You carry your weapon like it is part of your arm. That is the beginning of the path, though only the beginning." },
    { id = "n_rogue", cat = "class", when = { class = "ROGUE" },
      text = "You move without sound. Good; a blademaster learns that the wind is quiet before it cuts." },
    { id = "n_warlock", cat = "class", place = "before", when = { class = "WARLOCK" },
      text = "Fel clings to you like ash to a burned hut. My people drank that poison once, and we are still paying for the cup." },
    { id = "n_orc", cat = "race", when = { race = "Orc" },
      text = "{g:Brother|Sister} of the blood, up here among the trees. Our people fought on these slopes, and the mountain has not forgotten it." },
    { id = "n_nelf", cat = "race", when = { race = "NightElf" },
      text = "A kaldorei, and you have not drawn on me. That is a better start than most of our meetings in Ashenvale." },
    { id = "n_kit", cat = "kit", when = { durability = { max = 0.25 } },
      text = "Your armour is cut to ribbons. A blade is only as good as the warrior it is guarding, so mend it before Dae'gun." },
  },

  react = {
    { id = "r_stealth", on = "stealth", text = "I hear the grass bending under you. Come out, and speak like a warrior." },
  },

  start = "hello",
  nodes = {
    op_ask = {
      big = true,
      lines = {
        { id = "op_ask_default", text = "The songs say the Legion fell at Hyjal, and the songs are wrong, because I have killed three of its servants on this mountain since the last moon. Do you think the Legion is finished?" },
      },
      choices = {
        { text = "Archimonde is dead. What's left is scraps.", next = "op_r1", fx = { align = { order = -1 }, trait = { brave = 1 }, opinion = { burning_legion = "beaten" } } },
        { text = "No. It's waiting, and it will come back.", next = "op_r2", fx = { affinity = 1, align = { order = 1 }, trait = { cautious = 1 }, opinion = { burning_legion = "dangerous" } } },
        { text = "Our people drank its blood once, and never again.", next = "op_r3", fx = { affinity = 1, opinion = { burning_legion = "hate" } }, when = { race = "Orc" } },
        { text = "I couldn't say.", next = "BACK" },
      },
    },
    op_r1 = {
      lines = { { id = "op_r1_default", text = "Scraps that burn villages are still fire. I would not tell a widow her husband was killed by scraps." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    op_r2 = {
      lines = { { id = "op_r2_default", text = "Then we agree, and that is a lonely thing to agree on in a world so busy with its own wars." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    op_r3 = {
      lines = { { id = "op_r3_default", text = "Never again. Grom paid for our freedom when he killed Mannoroth, and I will not let that debt be run up a second time." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_dd_celastrus", when = { questDone = TODO_QUEST("Celastrus the Bitter") },
          text = "The keeper of the slopes says you cut down the great thorn. A blade that can do that without hatred is a blade worth knowing." },
        { id = "o_demon_hunters_distrust", tags = { "news" }, when = { gossip = { topic = "demon_hunters", stance = "distrust" } },
          text = "You told the elf demon hunter you do not trust him. I do not trust him either, though I notice he is always on the ridge when I need someone there." },
        { id = "h_default", key = true,
          text = "I am Yashiro, a blademaster, and I have come to finish a war that ended too soon. The demons who fled when Archimonde fell are still on this mountain, hiding in Dae'gun, and I mean to show them that hiding was a mistake." },
        { id = "h_bonfire", tags = { "news" }, when = { questActive = TODO_QUEST("Blademaster's Bonfires") },
          text = "Light the fires and stand ready. Demons cannot abide a challenge left unanswered, and every flame is a challenge." },
        { id = "h_windwalk", tags = { "news" }, when = { questActive = TODO_QUEST("Yashiro's Windwalk") },
          text = "The fires are lit and the warlord will come looking for whoever dared light them. Stay at my shoulder, and we will meet him together." },
        { id = "h_after", tags = { "news" }, key = true, when = { questRecent = { TODO_QUEST("Yashiro's Windwalk"), days = 3 } },
          text = "Xarkul is dead, and Dae'gun is quieter than it has been since the battle. I have not slept so well in years, and I owe some of that sleep to you." },
        { id = "h_human", when = { race = "Human", faction = "Alliance" },
          text = "A human. Your sorceress and our Warchief stood together on this mountain, and I have not forgotten it, even if Ashenvale has." },
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" },
          text = "A priest of the Light. Good; a blade needs someone at its back who keeps it swinging, and I have never been too proud to be kept alive." },
        { id = "h_tauren", when = { race = "Tauren" },
          text = "Shu'halo, so far from the plains. Your people stood with ours against the Legion too, and the Earth Mother must be glad to see you tending her mountain." },
        { id = "h_troll", when = { race = "Troll" },
          text = "A Darkspear, up here in the cold. I have heard there is a camp of your people on the slopes who cannot get free of the fighting; perhaps you came to help them." },
        { id = "h_druid", when = { class = "DRUID" },
          text = "A druid. Your kind tends the mountain and mine cleans it, and I think we will get along, if you do not lecture me about the fires." },
      },
      again = {
        { id = "h_again", text = "I am listening, and a blademaster's ears are as sharp as his edge." },
        { id = "h_again2", text = "There is more you want to know. Speak plainly; I prefer it." },
      },
      choices = {
        { text = "Do you think the Legion is finished?", next = "op_ask" },
        { text = "Why do you hunt these demons?", next = "why" },
        { text = "Those bonfires are no cooking fires.", next = "bonfires" },
        { text = "Where do the demons on this mountain hide, Yashiro?", next = "daegun" },
        { text = "What does a blademaster do?", next = "path" },
        { text = "Tell me about the spirit bead you offered.", next = "bead", when = { questDone = TODO_QUEST("Yashiro's Windwalk") } },
        { text = "Our peoples fought together here, didn't they?", next = "xally", when = { faction = "Alliance" } },
        { text = "I heal, but I'll stand behind you.", next = "xhealer", when = { class = { "PRIEST", "DRUID", "SHAMAN", "PALADIN" } } },
        { text = "Teach me to walk like the wind.", next = "xblade", when = { class = { "WARRIOR", "ROGUE" } } },
        { text = "Do you hate everyone who still bargains with demons?", next = "xlock", when = { class = "WARLOCK" } },
        { text = "You fight alone, brother? Where is Orgrimmar in this?", next = "xorc", when = { race = "Orc" } },
        { text = "May the wind guide your blade.", next = "END" },
      },
    },

    why = {
      lines = {
        { id = "w_default", text = "A war that leaves its enemy breathing is not over, only resting. On this mountain we finally stood against the Legion that made my people its slaves, and we won, but the ones who ran were never hunted down." },
      },
      choices = {
        { text = "Is this vengeance, or duty?", next = "why_vengeance" },
        { text = "What happened to you here?", tag = "Persuade", next = "why_secret",
          check = { pass = { any = { { disposition = { min = 65 } }, { race = "Orc" }, { questDone = TODO_QUEST("Yashiro's Windwalk") } } } },
          fail = { next = "why_no", fx = { affinity = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    why_vengeance = {
      big = true,
      lines = {
        { id = "wv_default", text = "Vengeance, I think, though I tell myself it is duty on the days I want to sleep. The demons will come seeking dominance when they see my fires, and they will find vengeance waiting instead, and I will not be sorry." },
      },
      choices = {
        { text = "Vengeance keeps the blade sharp. Use it.", next = "BACK", reply = "I will not pretend otherwise, not to you. But there are nights by the fire when I look at my own hands and wonder whose they are.", fx = { align = { light = -1 } } },
        { text = "Fight for the living, not the dead.", next = "BACK", reply = "You speak like Thrall. I will try to remember the living when I light the next fire, though I warn you, the dead are louder.", fx = { align = { light = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    why_secret = {
      lines = {
        { id = "ws_default", text = "I stood in the line below the summit with my brothers of the blade, and when the wisps came, we were told to fall back and let the night elves finish it. Three of my brothers did not hear the order in time, and I have carried their names up this mountain every year since." },
      },
      choices = {
        { text = "They'd be proud of what you're doing.", next = "BACK", fx = { affinity = 2 } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    why_no = {
      lines = {
        { id = "wn_default", text = "That is mine to carry, not yours to ask about. Fight beside me first, and perhaps one night by the fire I will tell you." },
      },
      choices = { { text = "I understand.", next = "BACK" } },
    },

    bonfires = {
      lines = {
        { id = "bf_default", text = "Fire is a challenge the demons understand. A doomguard who sees flames on his ground thinks someone has come to take it, and he comes out of hiding to prove otherwise, and then I am waiting for him. Light enough fires, and sooner or later their warlord comes out too." },
        { id = "bf_done", when = { questDone = TODO_QUEST("Blademaster's Bonfires") }, text = "You lit them well. I watched the smoke from the ridge, and I watched the demons stir under it like ants under a kicked hill." },
      },
      choices = {
        { text = "Those fires will hurt the forest.", next = "bonfires_forest" },
        { text = "And when the warlord comes?", next = "windwalk" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    bonfires_forest = {
      big = true,
      lines = {
        { id = "bff_default", text = "A little, yes, and the druids frown at me for it. But a burned clearing grows back in a season, and a demon left alone poisons the ground for a hundred years, so I will take the frowns." },
      },
      choices = {
        { text = "Burn a little to save the rest. I'd do the same.", next = "BACK", reply = "You see it, then. Good; the druids will not do that sum for me, and the demons will not wait while I argue it with them.", fx = { align = { order = -1 } } },
        { text = "Ask the druids first. It's their mountain.", next = "BACK", reply = "I have asked, and they answered with frowns and long silences. Still, you are right that it is their mountain, so I will go to the Circle again, and this time I will listen longer than I speak.", fx = { align = { order = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    windwalk = {
      lines = {
        { id = "ww_default", text = "Then we walk the wind. A blademaster moves where the eye cannot follow and strikes where the enemy is not looking, and this is the moment when the will of the mountain speaks through us." },
        { id = "ww_done", when = { questDone = TODO_QUEST("Yashiro's Windwalk") }, text = "You walked it with me, and you saw how Xarkul fell. A warlord who has ruled by fear does not know what to do when the wind does not fear him back." },
      },
      choices = {
        { text = "Who is the warlord?", next = "xarkul" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xarkul = {
      lines = {
        { id = "xk_default", text = "A doomguard named Xarkul, who has made Dae'gun his kingdom since the battle. The lesser demons answer to him, and when he falls, they will scatter like crows." },
        { id = "xk_dead", when = { questDone = TODO_QUEST("Yashiro's Windwalk") }, text = "Xarkul was a doomguard who made Dae'gun his kingdom, and now he is a carcass that even Marrosis, the vulture at Mourning's Rest, would refuse to eat. The lesser ones are scattering, and I will hunt them as they go." },
      },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },

    daegun = {
      lines = {
        { id = "dg_default", text = "Dae'gun is the slope to the north and east, where the Horde made its camp when the Legion marched up this mountain. The demons have taken it for their own since then, which is an insult I do not intend to let stand." },
      },
      choices = {
        { text = "The Horde camped there?", next = "daegun_camp" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    daegun_camp = {
      big = true,
      lines = {
        { id = "dc_default", text = "Thrall brought us across the sea and up this mountain to stand with the humans and the night elves, enemies who had every reason to want us dead. We held our ground until the end, and now demons sleep where our warriors slept, and that is why I light the fires there first." },
      },
      choices = {
        { text = "That alliance should have lasted.", next = "BACK", reply = "It should have, and I was there to see it stand, which makes it all the harder to watch it fall apart over trees and old grudges.", fx = { align = { honor = 1 } } },
        { text = "Alliances of need end when the need does.", next = "BACK", reply = "Perhaps, and the Horde has learned that lesson too often, but I would like to believe something on this mountain was more than a bargain.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    path = {
      lines = {
        { id = "pa_default", text = "A blademaster gives his life to the sword the way a shaman gives his to the spirits. We learn to move like wind and to cut like it, and we learn that the blade is only a part of it; the rest is stillness." },
      },
      choices = {
        { text = "Stillness?", next = "path_still" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    path_still = {
      big = true,
      lines = {
        { id = "ps_default", text = "A warrior who rages swings wide and dies tired. A blademaster waits until the enemy has shown him everything, and then he ends it in one stroke, and the stroke is the easy part; the waiting is the discipline." },
      },
      choices = {
        { text = "Patience is the harder strength.", next = "BACK", reply = "It is. Few young warriors believe it until someone calmer than they are opens them up, and I would rather you learned it from me.", fx = { align = { order = 1 } } },
        { text = "I'd rather strike first and keep striking.", next = "BACK", reply = "You will win many fights and lose the last one, young warrior, and I hope you learn otherwise before that one finds you.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    bead = {
      lines = {
        { id = "be_default", text = "That bead was given to me by an old shaman when I first took up the blade, and I have worn it into every fight since. I offered it to you because a warrior who walks the wind beside me deserves to carry some of its luck." },
      },
      choices = { { text = "I'll carry it with honor.", next = "BACK", fx = { affinity = 1 } } },
    },

    xally = {
      big = true,
      lines = {
        { id = "xa_default", text = "We did. Your sorceress brought her people over the sea, and Thrall brought ours, and the night elves held the summit while we held the slopes. Now your people and mine kill each other in Ashenvale over firewood, and I wonder sometimes what the dead would make of it." },
      },
      choices = {
        { text = "I'd fight beside the Horde again, gladly.", next = "BACK", reply = "Rarer than you know, friend, and if we ever stand on the same field again, I will be glad to see you on my side of it.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Hyjal was one battle. Ashenvale is the war.", next = "BACK", reply = "You are probably right, and that is what grieves me, because I bled on this mountain beside your people and now I am told to forget it.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xhealer = {
      big = true,
      lines = {
        { id = "xh_default", text = "Then I will gladly have you there. I used to scorn healers when I was young and stupid, and then a shaman closed a wound in my side that I had decided to die of, and I have not scorned one since." },
        { id = "xh_priest", when = { class = "PRIEST" }, text = "A priest at my back, in Dae'gun. My grandfather would choke on his grog, but my grandfather never fought a doomguard, and I will take any light that keeps me standing." },
      },
      choices = {
        { text = "Mend first. Glory can wait.", next = "BACK", reply = "The shaman who saved me said exactly that, and cursed me in three tongues while he stitched me shut. You only said it once, which I appreciate.", fx = { align = { light = 1 } } },
        { text = "I'll keep you standing, and the demons won't.", next = "BACK", reply = "Then Dae'gun is in for a long night. I have never fought with a priest at my back, and I think I am going to like it.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xblade = {
      big = true,
      lines = {
        { id = "xb_default", text = "I cannot teach you in a day what took me twenty years, but I can tell you where to start. Stop watching the blade in your enemy's hand and watch his feet instead, because the feet always tell you where the blade will be." },
      },
      choices = {
        { text = "I'll learn it the patient way.", next = "BACK", reply = "Good. Come to my fire at dusk, then: I will move, and you will watch my feet and tell me where my blade is going.", fx = { align = { order = 1 } } },
        { text = "I learn faster by fighting. Point me at a demon.", next = "BACK", reply = "Hah, you sound as I did at your age, so go, and come back with your bruises, and then we will talk about watching feet again.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xl_default", text = "I do not hate you, warlock, though I watch you. My people learned what demons give and what they take in return, and I hope you are wiser than we were, because we were not wise at all." },
      },
      choices = {
        { text = "I command them. If one forgets that, I remind it slowly.", next = "BACK", reply = "That is what Gul'dan's warlocks told us, too, every one of them, and I watched what they became, so forgive me if I keep my hand near my blade.", fx = { align = { light = -1 } } },
        { text = "I know the price. I'll pay it carefully.", next = "BACK", reply = "Wiser than my people were, and I will trust you a little, though the demons on this mountain will test that promise.", fx = { align = { light = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xorc = {
      big = true,
      lines = {
        { id = "xo_default", text = "My debts are mine to carry up a mountain, and Orgrimmar has its own wars. Hellscream broke the blood-curse with his own life, and I think every one of us owes the Legion something for that." },
      },
      choices = {
        { text = "Then I'll stand with you. That's the Horde.", next = "BACK", reply = "Lok'tar, then, and I am not too proud to say it warms me, because the fires are lonely up here and the debt is heavier with only one to carry it.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Debts are personal. Pay yours alone.", next = "BACK", reply = "You are right, I suppose, and that is why I came alone, but it is a colder truth than I expected to hear from another orc.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
  },

  persuade = {
    admire = {
      success = {
        { id = "s1", text = "You speak with honour, and I receive it as it was given. My master taught me that praise is a weight to be carried well, and I will try to carry yours." },
        { id = "s2", text = "Those are generous words to bring to a lonely fire. I thank you for them, and the spirits of my fathers have heard you say them." },
        { id = "s3", when = { race = "Orc" }, text = "It is good to hear such words from one of my own blood, this far from Durotar. Sit with me, {g:brother|sister}, for I have not had kin at this fire in a long time." },
      },
      fail = {
        { id = "f1", text = "A blade does not grow sharper because someone admires it. I would rather you watched how I fight in Dae'gun, and judged me afterward." },
        { id = "f2", text = "You praise what you have not yet seen, and the wind carries such words away quickly. Speak to me again when we have stood against the demons together." },
      },
    },
    taunt = {
      success = {
        { id = "s1", text = "You test the edge before you trust the blade, and that is wisely done. I am not offended, because I would have done the same in your place." },
        { id = "s2", text = "There is fire in your tongue, and you do not hide behind it. One who dares to speak so to a blademaster may also dare to stand beside one." },
      },
      fail = {
        { id = "f1", text = "My master would have struck a student for words like those, and then made him sweep the yard. I will only ask you to be silent until you have something worth saying." },
        { id = "f2", text = "I do not draw steel over an insult, because steel is for demons. But I heard you, and I will remember what you chose to say at my fire." },
      },
    },
    intimidate = {
      success = {
        { id = "s1", text = "I see your strength, and I do not mistake it for bluster. There is no shame in giving way to one who has earned the ground, and so I give it." },
        { id = "s2", text = "You stand like one who has already decided how the fight ends. I have stood so myself, and I honour it in you, so say what you would have of me." },
      },
      fail = {
        { id = "f1", text = "I stood on this mountain when Archimonde walked it, and I did not run. You are not so terrible as that, and I think you know it." },
        { id = "f2", text = "Fear is a weapon for those who doubt their own steel, and I have never needed it. Lower your voice, and let us save our anger for Dae'gun." },
      },
    },
  },

  topics = {
    _gated = {
      { id = "gt1", text = "That is a thing I do not speak of with one I have not fought beside. Stand with me in Dae'gun, and then ask." },
      { id = "gt2", text = "I will keep my silence on that. Trust is forged as a blade is forged, slowly, and ours is still in the fire." },
    },
    knows = {
      { id = "tp_knows", text = "I know blades and demons and the slopes between here and Dae'gun. Ask about those, and you will get a straight answer." },
      { id = "tp_knows_cold", when = { disposition = { max = 34 } }, text = "Ask, if you must. I will decide if the question deserves an answer." },
    },
    background = { { id = "tp_bg", text = "I was born in the camps, freed by Thrall, and taught the blade by an old master who never told me his true name. That is all of my story worth telling." } },
    advice = { { id = "tp_ad", text = "In Dae'gun, never fight with your back to the open ground. Doomguard come from the sky." } },
    burning_legion = { { id = "tp_bl", text = "They enslaved my people and broke this mountain. I need no other reason." } },
    malfurion = { { id = "tp_malf", text = "The night elves' shaman, whose horn called the wisps. I never saw him, only the light at the summit, and I have never seen anything like it since." } },
    thrall = {
      { id = "tp_thrall", text = "Thrall freed me from the camps, as he freed many, and he brought us to this mountain to stand against the demons. I owe him my blade, and I have never once regretted the debt." },
      { id = "tp_thrall2", when = { faction = "Alliance" }, text = "You are of the Alliance, and still you ask about the Warchief with respect. He stood here with your people, and he remembers it." },
    },
    nordrassil = { { id = "tp_nordrassil", text = "The great tree stood behind us when the demons came, and the mountain held. I come to look at it sometimes, and I feel smaller, which is good for a warrior." } },
    scourge = { { id = "tp_scourge", text = "The undead marched before the demons on this mountain, and they fell like grass. The ones in the north are the same, and I would cut them the same way." } },
    cairne = { { id = "tp_cairne", text = "Cairne Bloodhoof is a wise chieftain and a great warrior, and the tauren saved many of us at the mountain. I bow to him whenever we meet." } },
    tyrande = { { id = "tp_tyrande", text = "The high priestess and her Sentinels fought beside us on this mountain. In Ashenvale we fight them now, and I find no honour in it." } },
    the_elements = { { id = "tp_the_elements", text = "A shaman saved my life once, when I should have died. I have honoured the spirits since, though I do not hear them as he did." } },
    _none = { { id = "tp_none", text = "I know nothing of that. Ask someone who spends less time with a sword in hand and less blood on the snow." } },
    grievance = {
      { id = "gv_1", text = "You have not stood beside me in Dae'gun, and you speak as though you had. That is my grievance." },
      { id = "gv_wr", when = { grudge = { worst = "wronged" } }, text = "You spoke to me without honour, and I have little else left. I will not overlook it." },
      { id = "gv_enemy", when = { grudge = "enemy" }, text = "Your people and mine bled on this mountain together, and now you look at me like an enemy. I find that harder than the demons." },
    },
    amends = {
      { id = "am_1", text = "Fight beside me in Dae'gun, and do not turn your back. Then we will speak of honour." },
      { id = "am_wr", when = { grudge = "wronged" }, text = "Speak to me as one warrior speaks to another. That is all I ask, and it is not a small thing." },
    },
    spite = {
      { id = "sp_1", text = "A blade without a temper shatters on the first demon that matters, and that is what you are." },
      { id = "sp_val", when = { grudge = { worst = "values" } }, text = "I think you would have stayed in the camps, if someone had fed you well enough. I would not." },
    },
    regard = {
      { id = "rg_1", text = "You move without wasted motion and you speak without wasted words. My master would have called that the beginning of stillness, and I find that I agree with him." },
      { id = "rg_earned", when = { fondness = "earned" }, text = "You lit the fires in Dae'gun and stood with me when the demons came to them. That is how a warrior earns respect on this mountain, and you have mine." },
      { id = "rg_horde", when = { faction = "Horde" }, text = "You have carried the Horde's name up this mountain with honour, {name}, and I am glad to call you blood. Lok'tar." },
      { id = "rg_honor", when = { fondness = "alignment", alignment = { axis = "honor", min = 30 } }, text = "Your honour is not a thing you speak of but a thing you carry, and I have watched you carry it through Dae'gun. It is the will of the mountain that such warriors find each other." },
    },
    confide = {
      { id = "cf_1", text = "My master never told me his true name, and when he died I did not know what to carve over his grave. I carved the name of his blade instead, and I think he would have laughed." },
      { id = "cf_2", text = "Some nights the stillness does not come, and I sit at the edge of Dae'gun with my blade across my knees and want nothing but vengeance. I am not proud of those nights, but I do not lie about them." },
    },
    trust = {
      { id = "tr_1", text = "Trust Thisalee Crow, though she is young and loud and rarely listens. Her heart belongs to the mountain, and she would fly into fire for anyone who stood with her." },
      { id = "tr_2", text = "Trust the demon hunter Maerion against demons and in little else. He does not lie, but he does not say everything, and on this mountain the silences matter." },
    },
    watchout = {
      { id = "wo_1", text = "When you light the bonfires in Dae'gun, do not stand between the fire and the sky. The Doomguard come down on the light, and they do not look where they land." },
      { id = "wo_2", text = "Be careful in the Tainted Foothills when the wind turns warm. The fel that fell there still breathes on such days, and it makes the beasts reckless." },
    },
    worries = {
      { id = "wy_1", text = "My people and the night elves held this mountain together, and now they kill one another in Ashenvale over trees. I fear that what we won here is being spent there, one axe at a time." },
      { id = "wy_2", text = "I grow older, and the demons in Dae'gun do not. I do not fear dying, but I fear dying before the last of them is gone." },
    },
    hopes = {
      { id = "hp_1", text = "I hope to find stillness one day without drawing my blade to reach it. My master found it at the end, and I would like to know what he saw." },
      { id = "hp_2", text = "I hope that one day an orc and a night elf will stand on this mountain and remember only that they were allies here. That would be a greater victory than any of mine." },
    },
    favor = {
      { id = "fv_1", text = "If you go to Demon Fall Canyon, stand a moment at Grom Hellscream's monument and drive off any satyr you find near it. It shames me that they gather there while I keep my watch here." },
      { id = "fv_2", text = "When you heal anyone on this mountain, of any people, do it in my name as well as your own. A shaman once did that for me, and I have never repaid him." },
    },
    friendship = {
      { id = "fr_1", text = "I do. A blademaster has students and enemies and very few friends, and I am glad to count you among the few." },
      { id = "fr_earned", when = { fondness = { best = "earned" } }, text = "You have fought beside me in Dae'gun and shared my fire afterward. Among my people that makes us kin of the blade, whatever blood we were born with." },
    },
    never_told = {
      { id = "nt_1", text = "As a child in the camps I swore I would kill every human I ever saw. Then I stood on this mountain beside Proudmoore's soldiers and watched them die for my people, and I have never told anyone how ashamed I was of that child." },
      { id = "nt_2", text = "I am afraid of the snow, {name}. I lost too many on these slopes in the white, and every winter I remember them and tell my students it is only the cold in my bones." },
    },
  },
  blurts = {
    { id = "bl_1", text = "Grom Hellscream's monument stands in Demon Fall Canyon, where he killed Mannoroth. The satyrs gather there to mock it, and someday I will go and clear them." },
    { id = "bl_2", text = "The Doomguard in Dae'gun come down from above, but they guard something on the ground. Watch where they land, and you will find what they protect." },
  },
  confides = {
    { id = "cnf_1", text = "Dae'gun stands where the Horde camped in the battle, and the old firepits are still there beneath the ash, so it is the best place on the mountain to light a fire the demons cannot ignore." },
    { id = "cnf_2", text = "The furbolgs at Malorne's Retreat sleep through the middle of the day, and that is the only time to pass their cave without a fight." },
    { id = "cnf_3", text = "Zet'gan's camp is short of arrows more often than it admits, so anyone who brings white feathers from the owl nests in the south will be welcome there." },
  },
}
