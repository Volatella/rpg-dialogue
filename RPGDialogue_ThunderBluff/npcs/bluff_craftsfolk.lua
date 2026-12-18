-- Craftsfolk of the Lower and High Rise: Orm Stonehoof, who makes the brutal helm, Karn Stonehoof
-- at the smithing fire, Ahanu the leatherworker at Hewa's Armory, and Bulrug the stable master.
-- Voices: bibles/bluff_craftsfolk.md
local P = RPGDialogueAPI:Pack("rpgd.thunderbluff")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Orm Stonehoof: the helm-maker who asks for a chimaera's horn.
---------------------------------------------------------------------------
P:NPC {
  key = "orm_stonehoof", id = TODO_NPC("Orm Stonehoof"), name = "Orm Stonehoof",
  bible = "bibles/bluff_craftsfolk.md", role = "blacksmith", tier = "quest",
  communities = { "thunder_bluff" }, temper = { "calm", "proud" }, values = { "honest", "loyal" },
  notices = { "craft", "class" },
  impression = {
    first = "He will not make a helm for anyone who hasn't earned it.",
    third = "{name} met Orm Stonehoof, the Thunder Bluff smith who makes the brutal helm.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return, {class}, and you carry yourself like one who has earned a good helm. Come, sit by the forge and let us talk." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You return. Stand by the water if you must, but I'll not make anything for you until I see you've earned it." },
    { id = "g_hi", text = "Greetings, {class}. Stand by the water if the forge is too warm for you." },
    { id = "g_horn", when = { questActive = TODO_QUEST("Chimaeric Horn") }, text = "The Charred Vale is a long walk, and the matriarch is not easy prey. Come back when you carry her horn." },
  },

  notice = {
    { id = "n_smith", cat = "craft", when = { profession = "Blacksmithing" },
      text = "You have a smith's shoulders, and a smith's burn on your wrist. Who taught you to hold the tongs so low?" },
    { id = "n_warrior", cat = "class", when = { class = "WARRIOR" },
      text = "Your helm has been struck hard on the left side, more than once. Do you always lead with that side of your head?" },
  },

  start = "hello",
  nodes = {
    x7_line = {
      lines = { { id = "x7_line_l", text = "Leather, thick and soft both, and that I buy from Una on the middle rise, because she cures it slowly the old way. A helm that turns an axe will still crack the skull beneath it if the lining is poor." } },
      choices = {
        { text = "So Una saves as many lives as you do.", next = "x7_line2" },
        { text = "Let me ask about something else, Orm.", next = "BACK" },
      },
    },
    x7_line2 = {
      lines = { { id = "x7_line2_l", text = "She would say more, and I would not argue with her, for she is older than me and has a sharper tongue. The iron takes the blow, the leather takes the shock, and the brave takes the credit, which is how it should be." } },
      choices = {
        { text = "The brave earns it by standing there.", next = "BACK", reply = "Just so. Neither iron nor leather has ever held a bridge alone." },
        { text = "Let me ask you about something else, smith.", next = "BACK" },
      },
    },
    x7_steel = {
      lines = { { id = "x7_steel_l", text = "We were not, and many of us still are not. The orcs taught us to dig and smelt, and Brek Stonehoof teaches mining now on the High Rise, but most of my iron still comes up the Gold Road from Durotar." } },
      choices = {
        { text = "Then the orcs keep your forge alive.", next = "x7_steel2" },
        { text = "I dig my own ore, as it happens.", next = "x7_steel2_g", when = { profession = "Mining" } },
        { text = "Can we turn to something else, then?", next = "BACK" },
      },
    },
    x7_steel2 = {
      lines = {
        { id = "x7_steel2_l", text = "I do not forget it when I strike. My father carved wood and bone, and I think he would be glad and a little sad to see his son beating out iron that came from the orcs' hills." },
      },
      choices = {
        { text = "He'd be proud of what you make.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let us speak of other things.", next = "BACK" },
      },
    },
    x7_steel2_g = {
      lines = {
        { id = "x7_steel2_m", when = { profession = "Mining" }, text = "Then bring me what you dig, if it is good, and I will tell you honestly whether it is. My father carved wood and bone, and he would laugh to see his son judging ore like an orc." },
      },
      choices = {
        { text = "He'd be proud of what you make.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let us speak of other things.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Orm Stonehoof, and I make helms, the kind that turn an axe and remind the one who wears it what it cost. The Earth Mother gives us iron, and I don't care to waste it on the unworthy." },
        { id = "h_thungrim", when = { questActive = TODO_QUEST("Orm Stonehoof and the Brutal Helm") },
          text = "Greetings, {class}. I am Orm, and Thun'grim tells me you wish a helm made, so let us see whether you are worth the iron." },
        { id = "h_done", when = { questDone = TODO_QUEST("Brutal Helm") },
          text = "You wear the helm well, and you have shown me your worth and your resolve. Keep it oiled, and it will keep your head." },
        { id = "h_dd_shield", tags = { "news" }, when = { questDone = TODO_QUEST("The Black Shield") }, text = "Mosarn tells me you carried one of his own shields back from Dustwallow, and that the black dragonflight's servants had it. He's been grumbling about it at the forge ever since, so if you hear a hammer ringing late, that's him working off his temper." },
      },
      again = {
        { id = "h_again", text = "Questions cost nothing, {class}. A helm costs a great deal more." },
        { id = "h_again2", text = "The forge can wait a moment." },
      },
      choices = {
        { text = "What must I do to earn a helm?", next = "helm" },
        { text = "How do you know Thun'grim?", next = "thungrim" },
        { text = "Are you kin to the other Stonehoofs?", next = "kin" },
        { text = "Why work beside the central totem?", next = "totem" },
        { text = "I work a forge as well, Orm.", next = "smith", when = { profession = "Blacksmithing" } },
        { text = "A warrior's helm should be earned, then.", next = "earn", when = { class = "WARRIOR" } },
        { text = "Who was the last to earn one of your helms?", next = "w5_last" },
        { text = "What lines a helm, besides iron?", next = "x7_line" },
        { text = "Your helms are steel, but tauren were never miners.", next = "x7_steel" },
        { text = "I'll leave you to the forge.", next = "END" },
      },
    },
    w5_last = {
      lines = { { id = "w5_last_l", text = "A young shaman of the Winterhoof, who held a bridge alone against three Grimtotem who came at night with clubs. She did not kill them. She held them until the Bluffwatchers came, and then she sat down, because her leg was broken." } },
      choices = {
        { text = "A helm for holding the bridge, not for killing?", next = "w5_last2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w5_last2 = {
      lines = { { id = "w5_last2_l", text = "She stood on a broken leg. Anyone can kill; holding is harder, and a helm is for someone who stands when swinging would be easier. I crested her helm with eagle feathers, so the wind reminds her every time she wears it." } },
      choices = {
        { text = "Holding the line is greater than any kill.", next = "BACK", reply = "Yes. You might earn a helm one day, if you mean that.", fx = { align = { honor = 1 } } },
        { text = "A warrior's worth is in what they defeat.", next = "BACK", reply = "You will wait a long time for a helm from me, {class}.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    helm = {
      lines = { { id = "he_default", text = "In the southwest of the Stonetalon Mountains lies the Charred Vale, once green, now ashen, and the creatures left there are mad with pain. Find a chimaera matriarch, slay her, free her of her misery, and bring me her horn, galvanized by the magic of that place." } },
      choices = {
        { text = "Must it be the horn of a suffering beast?", next = "horn" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    horn = {
      big = true,
      lines = { { id = "ho_default", text = "Mercy has a sharp end sometimes. The matriarch suffers every day the Vale burns, and killing her is the kindest thing anyone will do for her. Whoever wears the helm should know that strength can end pain as well as cause it." } },
      choices = {
        { text = "Then I'll end it cleanly, as a mercy.", next = "BACK", reply = "A mercy is what the helm is for, and it will sit well on you. Go quickly, and let her rest under the Earth Mother at last.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "A kill is a kill. I'll do it for the helm.", next = "BACK", reply = "A kill is never only a kill, young one, and the helm will remember it even if you don't. Bring me the horn, but think on what I said while you ride.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    thungrim = {
      lines = { { id = "th_default", text = "Thun'grim Firegaze is an orc who keeps a fire in the Barrens and sends me those he thinks worthy of the brutal armour. We disagree about nearly everything except iron, and that is enough to be friends." } },
      choices = {
        { text = "Who makes the rest of the set?", next = "set" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    set = {
      lines = { { id = "se_default", text = "Velora Nitely in the Undercity makes the legguards, and Thun'grim says she tells jokes while she works, though none of them ever land. I have never met her, and I think I am content with that." } },
      choices = { { text = "I had something else on my mind, Orm.", next = "BACK" } },
    },
    kin = {
      lines = { { id = "ki_default", text = "Karn is my brother, and he teaches smithing by the lower fires, and Melor on Hunter Rise is a cousin I see at every gathering. The Stonehoofs are many, and most of us work with our hands." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    totem = {
      lines = { { id = "to_default", text = "My father worked on this very spot, and his mother before him, when the bluffs were only a camp and the lifts were rope and willow. The water cools the iron; the totem reminds me why I shape it." } },
      choices = { { text = "I had something else on my mind, Orm.", next = "BACK" } },
    },
    smith = {
      lines = {
        { id = "smith_d", text = "Shaped, not merely hammered; I see you know the worth of such a helm. Work the edge of the forge with Karn for a season, and when you can raise a bowl from one piece without a seam, come and show me." },
      },
      choices = {
        { text = "One piece, no seam. I'll remember.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    earn = {
      lines = {
        { id = "earn_d", text = "It should, and it will be. I have made helms for braves who went on to do nothing with them, and I resolved long ago that the next ones would go to heads worth protecting." },
      },
      choices = {
        { text = "Then I'll prove mine is worth the iron.", next = "BACK", fx = { trait = { brave = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I was born on the plains before the bluff was ours, and I carried iron up the lifts the first winter we lived here." } },
    advice = { { id = "tp_ad", text = "A helm is only as good as the strap beneath the chin. Look there first." } },
    _none = { { id = "tp_none", text = "I do not know that. Ask an elder, or ask the wind." } },
  },
}

---------------------------------------------------------------------------
-- Karn Stonehoof: blacksmithing trainer, Orm's patient brother.
---------------------------------------------------------------------------
P:NPC {
  key = "karn_stonehoof", id = TODO_NPC("Karn Stonehoof"), name = "Karn Stonehoof", title = "Blacksmithing Trainer",
  bible = "bibles/bluff_craftsfolk.md", role = "trainer", tier = "service",
  communities = { "thunder_bluff" }, temper = { "calm", "warm" }, values = { "practical" },
  notices = { "craft" },
  impression = {
    first = "He likes beginners, because they haven't learned any bad habits yet.",
    third = "{name} met Karn Stonehoof, the blacksmithing trainer of Thunder Bluff.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Come stand by the anvil, friend. You're not afraid of the sparks, and I like that." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Come stand by the anvil, and mind the sparks. They don't much like you." },
    { id = "g_hi", text = "Come and stand by the anvil, and don't be afraid of the sparks, because they're more frightened of you." },
  },
  notice = {
    { id = "n_smith", cat = "craft", when = { profession = "Blacksmithing" },
      text = "Your hammer's head is loose, I can hear it. Fix that before it flies off and finds someone's skull." },
  },
  start = "hello",
  nodes = {
    x7_thrag = {
      lines = { { id = "x7_thrag_l", text = "Better than he thinks and worse than he says, which is right for his age. He talks to the young ones without stopping, and they learn from him what they would be too frightened to ask me." } },
      choices = {
        { text = "Have you told him he's doing well?", next = "x7_thrag2" },
        { text = "Let's speak of something else, Karn.", next = "BACK" },
      },
    },
    x7_thrag2 = {
      lines = { { id = "x7_thrag2_l", text = "Once. He burned his hand the same afternoon because he was too busy grinning. I tell him with my silence now, and he has learned to hear it, mostly." } },
      choices = {
        { text = "He'd still like to hear it in words.", next = "BACK", reply = "Perhaps. When he makes his first proper blade, I will say it, and I will say it once." },
        { text = "Silence is praise enough from you.", next = "BACK" },
      },
    },
    x7_other = {
      lines = { { id = "x7_other_l", text = "Tent stakes, harness rings for the kodo, and hooks for the lifts, which nobody ever thanks a smith for. Kuruk on the High Rise buys my stakes by the dozen, ever since a storm taught him what goblin iron is worth." } },
      choices = {
        { text = "Hooks for the lifts? I'd thank you for those.", next = "x7_other2" },
        { text = "Plain work for a master smith.", next = "x7_other2" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    x7_other2 = {
      lines = { { id = "x7_other2_l", text = "Plain work is most of the work. A sword is drawn a few times in a lifetime, but a lift hook carries every tauren on this bluff every single day, and if I make it badly, no sword will help them." } },
      choices = {
        { text = "Then the plain work matters most.", next = "BACK", fx = { affinity = 1 } },
        { text = "I'll ride the lift with more faith now.", next = "BACK", reply = "Good. Ride it with your eyes open anyway." },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Karn Stonehoof, and I teach the shaping of metal to anyone willing to sweat for it. Our people came late to the forge, but we have taken to it well, I think." },
        { id = "h_smith", when = { profession = "Blacksmithing" },
          text = "Back for another lesson? Good, the iron is warm, and so is my patience today." },
      },
      again = { { id = "h_again", text = "Better to ask before you learn a bad habit than after." } },
      choices = {
        { text = "I'm ready to learn.", next = "BUSINESS", when = { profession = "Blacksmithing" } },
        { text = "How did tauren come to the forge?", next = "forge" },
        { text = "You're Orm's brother?", next = "orm" },
        { text = "Tell me about learning the forge in Durotar.", next = "durotar" },
        { text = "What should a new smith make first?", next = "first" },
        { text = "Should I learn armour or weapons?", next = "special", when = { profession = "Blacksmithing" } },
        { text = "An orc taught you? Then you know the old ways.", next = "orc_forge", when = { race = "Orc" } },
        { text = "What do you say to a beginner who hits his own thumb?", next = "w5_thumb" },
        { text = "How is Thrag coming along as a teacher?", next = "x7_thrag" },
        { text = "Do you make anything besides weapons and armour?", next = "x7_other" },
        { text = "Farewell, Karn.", next = "END" },
      },
    },
    w5_thumb = {
      lines = { { id = "w5_thumb_l", text = "Nothing, for a moment. Then I hand him the hammer back. Every smith on this bluff has hit their own thumb, Orm included, though he will tell you otherwise. The ones who give the hammer back to me are the ones I stop teaching." } },
      choices = {
        { text = "And the ones who keep the hammer?", next = "w5_thumb2" },
        { text = "I've hit my own thumb more times than I can count.", next = "BACK", when = { profession = "Blacksmithing" }, reply = "Ha! You are a smith. The rest is only practice." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    w5_thumb2 = {
      lines = { { id = "w5_thumb2_l", text = "They learn to watch the iron and not the hammer, which is the whole secret. Your eye goes where you want the blow to land, and the hand follows. Beginners look at the hammer, because they are afraid of it. Once they stop being afraid, the thumbs are safe." } },
      choices = {
        { text = "Watch the iron, not the hammer. I'll remember.", next = "BACK", reply = "Good. And if you forget, your thumb will remind you." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    forge = {
      lines = { { id = "fo_default", text = "From the orcs, mostly, when Thrall's people came to Mulgore and traded iron for hides. Before that we worked stone and bone and wood, and some of the elders still think the forge is too loud for the Earth Mother's ears." } },
      choices = {
        { text = "Do you think they're right?", next = "elders" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    elders = {
      big = true,
      lines = { { id = "el_default", text = "To my mind, the Earth Mother gave us the iron, so she must want it used. But I make my apprentices thank the ore before they melt it, all the same, because the old ways cost nothing to keep." } },
      choices = {
        { text = "The old ways matter. Keep them.", next = "BACK", reply = "I will, and my apprentices will grumble about it as they always do. A little grumbling never hurt the old ways, so long as the thanks still get said.", fx = { align = { order = 1 } } },
        { text = "New skills keep the people strong. Let them change.", next = "BACK", reply = "Change, yes, but not forgetting, and those are different beasts. A smith who forgets where the iron came from soon forgets who he makes it for.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    orm = {
      lines = { { id = "or_default", text = "I am, and he makes the finest helms on the bluffs, and he will tell you so if you wait long enough. He only makes them for the worthy, while I teach anyone, and we both think the other is foolish for it." } },
      choices = {
        { text = "Which of you is right?", next = "orm_right" },
        { text = "Let me take this another way, Karn.", next = "BACK" },
      },
    },
    orm_right = {
      lines = { { id = "rr_default", text = "Both of us, which is the trouble with brothers. A helm from Orm will save a great warrior's life and a lesson from me will save a hundred ordinary ones, and neither of us will ever admit the other has a point." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    durotar = {
      lines = { { id = "du_default", text = "I went down to Orgrimmar when the orcs had barely finished building it, and an old orc smith took me on because I could carry twice what his apprentices could. He swore at me in Orcish for a full season, and at first I learned more of the language than the craft." } },
      choices = {
        { text = "What do you make of the orcs?", next = "durotar_orcs" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    durotar_orcs = {
      lines = { { id = "do_default", text = "They're loud and proud and they burn their bread, and they came to us as friends when the centaur were burning our camps. Thrall's people taught us iron, and we taught them to share a meal without fighting over it, mostly." } },
      choices = {
        { text = "I had something else on my mind, Karn.", next = "BACK" },
        { text = "Farewell, Karn.", next = "END" },
      },
    },
    first = {
      lines = { { id = "fi_default", text = "A rough sharpening stone and a copper chain belt, as every smith does, and then a hundred more until your hands know the work better than your head. There's no shortcut through the anvil, and anyone who sells you one is lying." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    special = {
      lines = { { id = "sp_default", text = "Not yet, and not for a long while. Learn everything, the dull parts most of all, and when your hands are ready the choice will make itself, as it did for Orm and his helms." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    orc_forge = {
      lines = { { id = "of_default", text = "I know the loud ways, which I suspect are the same thing. Your people beat iron the way they fight, all heart and no hesitation, and I've tried to keep a little of that and leave the rest by the water trough." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
  },
  topics = {
    thrall = { { id = "tp_th", text = "The Warchief brought iron to Mulgore and asked only friendship for it. I've thought well of him ever since." } },
    earth_mother = { { id = "tp_em", text = "She gave us the ore. My students thank her for it before they melt a single nugget." } },
    background = { { id = "tp_bg", text = "I learned at an orc's anvil in Durotar, and I burned myself every day for a season. It was worth it." } },
    _none = { { id = "tp_none", text = "I only know metal, friend. Ask someone with more patience for talk." } },
  },
}

---------------------------------------------------------------------------
-- Ahanu: leatherworker at Hewa's Armory, always waiting on a bundle of hides.
---------------------------------------------------------------------------
P:NPC {
  key = "ahanu", id = TODO_NPC("Ahanu"), name = "Ahanu", title = "Leather Armor Merchant",
  bible = "bibles/bluff_craftsfolk.md", role = "vendor", tier = "quest",
  communities = { "thunder_bluff" }, temper = { "warm", "anxious" }, values = { "honest", "practical" },
  notices = { "craft", "kit" },
  impression = {
    first = "He fusses over his leather goods like a parent.",
    third = "{name} met Ahanu, a leatherworker at Hewa's Armory in Thunder Bluff.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Welcome back, friend! I've made a few new pieces I think you'll like, and the hides came up softer than ever this season." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, you've returned. The leather's for sale, so look it over and pay, but please, don't handle the hides that are drying." },
    { id = "g_hi", text = "Welcome to Hewa's Armory, friend. Mind the hides, some of them are still drying." },
    { id = "g_bundle", when = { questActive = TODO_QUEST("Ride to Thunder Bluff") }, text = "Is that a bundle of hides off the wind riders? Ah, wonderful, set it down here and let me see." },
  },

  notice = {
    { id = "n_lw", cat = "craft", when = { profession = "Leatherworking" },
      text = "Your stitches are even, I can see it from here. Who taught you, if I may ask?" },
    { id = "n_kit", cat = "kit", when = { durability = { max = 0.3 } },
      text = "Your leathers are torn at the seams, friend. A day in the Barrens will finish them off if you don't let someone mend them." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Ahanu, and I work the hides that come up from the plains, and I sell what I make here and down at the Crossroads. Thank you for stopping, because most travellers walk straight past to the lift." },
        { id = "h_after", when = { questDone = TODO_QUEST("Ride to Thunder Bluff") },
          text = "The hides you brought were good ones, friend, and I've already turned half of them into jerkins. You did me a great service, and I hope the coin was enough for your travels." },
        { id = "h_tal", when = { questActive = TODO_QUEST("Tal the Wind Rider Master") },
          text = "Take the leather goods to Tal at the top of the tower, and he'll arrange a wind rider to the Crossroads. Jahan Hawkwing, who sells my goods there, has been waiting on them all week." },
      },
      again = {
        { id = "h_again", text = "Anything else, friend? I can stitch and talk." },
        { id = "h_again2", text = "Hides are patient, and so am I." },
      },
      choices = {
        { text = "Where do your hides come from?", next = "hides" },
        { text = "How did Jahan come to sell your goods?", next = "jahan" },
        { text = "What is Hewa's Armory?", next = "armory" },
        { text = "Show me what you have.", next = "BUSINESS" },
        { text = "Any advice for curing hides?", next = "curing", when = { profession = "Leatherworking" } },
        { text = "My mother tanned hides too.", next = "tauren_mother", when = { race = "Tauren" } },
        { text = "Does it trouble you, a druid seeing your hides?", next = "druid", when = { class = "DRUID" } },
        { text = "Hewa writes down everything you give away.", next = "w5_hewa" },
        { text = "Farewell, Ahanu.", next = "END" },
      },
    },
    w5_hewa = {
      lines = { { id = "w5_hewa_l", text = "I know. He thinks I do not know, but I have seen the column. It has my name at the top and it is very long. Hewa is a good partner. He counts so that I do not have to, and I give so that he does not have to." } },
      choices = {
        { text = "He says the giving pays for itself.", next = "w5_hewa2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w5_hewa2 = {
      lines = { { id = "w5_hewa2_l", text = "Does he? He has never said that to me. That is very like Hewa, to discover a thing is good and then complain about it anyway. The calf with the drum, the orc with the jerkin, they all came back. Leather has a long memory, and so do people." } },
      choices = {
        { text = "Then he's proving you right, one tally at a time.", next = "BACK", reply = "That is the kindest thing anyone has told me about my partner in years." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hides = {
      lines = { { id = "hi_default", text = "Kodo and plainstrider from Mulgore, mostly, and some from the Barrens that come up on the wind riders from the Crossroads. Every hide comes from a hunt, and I try to waste none of it, because the beast gave all of itself." } },
      choices = {
        { text = "Do you hunt for them yourself?", next = "hunt" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hunt = {
      big = true,
      lines = { { id = "hu_default", text = "Not any longer, my knees won't allow it, so I buy from the hunters and I thank each beast as I cut. Some say a tauren should only wear what he has hunted himself, but I think the hide doesn't care whose hands it passes through." } },
      choices = {
        { text = "The old way is better. Hunt what you wear.", next = "BACK", reply = "Tell the hunters to bring me more, and I'll stitch whatever they carry in. My knees and I will stay here and thank the beasts from a stool.", fx = { align = { order = 1 } } },
        { text = "Trade lets everyone do what they do best.", next = "BACK", reply = "That's how I see it too, and it keeps my old knees off the plains. The hunter hunts, I cut and stitch, and the beast is thanked twice over.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    jahan = {
      lines = { { id = "ja_default", text = "Jahan Hawkwing has a stall at the Crossroads, where every traveller in the Barrens passes sooner or later. I'm a good stitcher and a poor seller, and Jahan is the reverse, so we've worked together for years." } },
      choices = {
        { text = "How did the two of you meet?", next = "jahan_meet" },
        { text = "Let's speak of something else, Ahanu.", next = "BACK" },
      },
    },
    jahan_meet = {
      lines = { { id = "jm_default", text = "He came up the lifts years ago with a cart and a terrible sales pitch, and I bought his whole load of thread out of pity. Then he sold my first jerkins at the Crossroads for twice what I'd have asked, and I stopped pitying him." } },
      choices = {
        { text = "What's the Crossroads like?", next = "jahan_crossroads" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    jahan_crossroads = {
      lines = { { id = "jc_default", text = "Loud and dusty and full of orcs arguing over the price of everything, or so Jahan tells me. I went once, and the Razormane were raiding the road that week, so I came straight home and haven't gone back since." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    curing = {
      lines = { { id = "cu_default", text = "Salt them the same day, stretch them in the shade and never in the sun, and don't be tempted to hurry. A hide cured in a rush cracks the first winter, and then you've wasted the beast and your own work besides." } },
      choices = { { text = "Thank you, Ahanu.", next = "BACK" } },
    },
    tauren_mother = {
      lines = { { id = "tm_default", text = "Then the smell of the tanning pits follows you into your sleep, as it does me. Give her my greetings, and tell her an old leatherworker on the bluff says she raised you well." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    druid = {
      lines = { { id = "dr_default", text = "Sometimes I wonder what a druid thinks, seeing a bear hide on my table. I'd like to believe the bear wouldn't mind, since nothing of it is wasted, though I admit I've never been brave enough to ask one of you." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    armory = {
      lines = { { id = "ar_default", text = "Hewa keeps the cloth and I keep the leather, and between us we dress most of the young hunters who come up from Bloodhoof. We're at the foot of the wind rider tower, so whoever lands here sees us first." } },
      choices = {
        { text = "Tell me about Hewa.", next = "hewa" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hewa = {
      lines = { { id = "hw_default", text = "Hewa runs the cloth side and keeps the coin, because he can count and I can't be trusted to. He tells me I give away too much, and he's right, but he's never turned away a young hunter in torn leathers either." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
  },

  topics = {
    quilboar = { { id = "tp_qb", text = "The Razormane on the Barrens road ruin more good hides in a season than I can mend in a year." } },
    earth_mother = { { id = "tp_em", text = "Every hide is her gift, given through the beast. I thank them both when I cut." } },
    background = { { id = "tp_bg", text = "My mother tanned hides at Bloodhoof, and I learned at her side before I could walk properly." } },
    advice = { { id = "tp_ad", text = "Oil your leather before the rains, not after. Everyone learns that one the wet way." } },
    _none = { { id = "tp_none", text = "I don't know, friend. I mostly know hides, and which hunters lie about them." } },
  },
}

---------------------------------------------------------------------------
-- Bulrug: stable master on the Lower Rise.
---------------------------------------------------------------------------
P:NPC {
  key = "bulrug", id = TODO_NPC("Bulrug"), name = "Bulrug", title = "Stable Master",
  bible = "bibles/bluff_craftsfolk.md", role = "stablemaster", tier = "service",
  communities = { "thunder_bluff" }, temper = { "calm", "cheerful" }, values = { "loyal" },
  notices = { "pet" },
  impression = {
    first = "He talks to the animals more than to their owners.",
    third = "{name} met Bulrug, the stable master of Thunder Bluff.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Ah, friend! Mind the kodo, but she likes you. She won't bite you, I promise." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Mind the kodo on your left. She bites when she's bored, and when she's annoyed." },
    { id = "g_hi", text = "Mind the kodo on your left, she bites when she's bored, and she's always bored." },
    { id = "g_hunter", when = { class = "HUNTER" }, text = "You've a companion with you, hunter. Bring your friend over and let me have a look." },
  },
  notice = {
    { id = "n_pet", cat = "pet", when = { class = "HUNTER" },
      text = "{pet} looks hungry, and a little cross with you about it. When did you last feed your friend?" },
  },
  start = "hello",
  nodes = {
    x7_kodo = {
      lines = { { id = "x7_kodo_l", text = "That's Old Thunder, and she has pulled more wagons down the Gold Road than any kodo alive, and now she's retired and furious about it. She bites because nobody asks her to haul anything any more." } },
      choices = {
        { text = "Couldn't she haul again, just a little?", next = "x7_kodo2" },
        { text = "I know the feeling. Let me ask something else.", next = "BACK" },
      },
    },
    x7_kodo2 = {
      lines = { { id = "x7_kodo2_l", text = "Her knees are gone, friend, and the road to the Crossroads would finish her. So I let her pull the water cart from the lake each morning, slowly, and she's a different beast for the rest of the day." } },
      choices = {
        { text = "Everyone needs work to be proud of.", next = "BACK", reply = "Kodo most of all. They're like old braves that way." },
        { text = "Let me take this another way, Bulrug.", next = "BACK" },
      },
    },
    x7_feed = {
      lines = { { id = "x7_feed_l", text = "Grass and grain for the kodo, fish from the lake for the cats, and whatever the hunters of the Hunter's Hall have left over for the wolves and boars. The bats are the trouble, because they only want fruit, and fruit does not grow on a bluff." } },
      choices = {
        { text = "So where do you find fruit?", next = "x7_feed2" },
        { text = "What does my companion like best?", next = "x7_feed2", when = { pet = true } },
        { text = "Never mind the feeding.", next = "BACK" },
      },
    },
    x7_feed2 = {
      lines = {
        { id = "x7_feed2_l", text = "From the Darkspear traders who come up from the Barrens, at a price I won't say aloud. A troll's bat once ate a whole basket of it and slept for two days, and its hunter blamed me." },
        { id = "x7_feed2_p", when = { pet = true }, text = "{pet} likes whatever you are eating, I would guess, and you give it to them too often. Feed them what they would hunt themselves and they will stay sharp, friend; that's the whole trick of it." },
      },
      choices = {
        { text = "Fair enough. Something else.", next = "BACK" },
        { text = "I'll keep my own supper to myself, then.", next = "BACK", reply = "Ha! You won't, but it's kind of you to try." },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Bulrug, and I keep the stables on the Lower Rise, so if you have a companion who needs rest, I have room. Every beast here is fed before I am, and that has always been my rule." },
      },
      again = { { id = "h_again", text = "Beasts don't mind me talking, friend, so carry on." } },
      choices = {
        { text = "I'd like to stable my companion.", next = "BUSINESS", when = { class = "HUNTER" } },
        { text = "How do you keep the beasts calm up here?", next = "calm" },
        { text = "Which beast here is your favourite?", next = "favourite" },
        { text = "What beasts do the hunters bring you?", next = "beasts" },
        { text = "What songs do you sing to them?", next = "songs" },
        { text = "My companion doesn't like the stables.", next = "pet_stable", when = { class = "HUNTER" } },
        { text = "Would you stable a raptor?", next = "raptor", when = { race = "Troll" } },
        { text = "Which beast was hardest to settle up here?", next = "w5_hardest" },
        { text = "Tell me about the kodo who bites.", next = "x7_kodo" },
        { text = "What do you feed so many beasts?", next = "x7_feed" },
        { text = "Farewell, Bulrug.", next = "END" },
      },
    },
    w5_hardest = {
      lines = { { id = "w5_hardest_l", text = "A Darkspear's raptor, brought up the lift from the Barrens. It had never been higher than a tree, and when it saw the drop it tried to climb the lift chains. It took me three days of sitting with it before it would eat." } },
      choices = {
        { text = "How did you calm it in the end?", next = "w5_hardest2" },
        { text = "My raptor would have done the same.", next = "BACK", when = { race = "Troll" }, reply = "Then bring it to me early, before it learns to fear the drop. I will sing it the low song." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w5_hardest2 = {
      lines = { { id = "w5_hardest2_l", text = "I sang to it. The low song, the one we sing to kodo calves in a storm. It did not understand the words, but it understood the slow breath. On the fourth day it put its head on my knee and slept. Its troll still sends me fish." } },
      choices = {
        { text = "A song for every beast. That's your gift.", next = "BACK", reply = "It is the only gift I have, and the beasts seem to like it." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    calm = {
      lines = { { id = "ca_default", text = "The wind does most of it, because it carries the plains up to the bluff and they smell home. The rest is singing, and I won't sing for you, because the beasts are the only ones who don't laugh." } },
      choices = {
        { text = "Do you ever miss the plains yourself?", next = "plains" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    plains = {
      big = true,
      lines = { { id = "pl_default", text = "Every morning, when I look down at Mulgore and see the herds moving. Some of the elders say the bluff made us forget how to wander, and I think on bad mornings they may be right." } },
      choices = {
        { text = "A home on the bluffs keeps the people safe.", next = "BACK", reply = "Safe, yes, and I'm grateful for it every winter when the wind comes off the plains. Still, safety and freedom don't always graze the same grass.", fx = { align = { order = 1 } } },
        { text = "Then go wander. The beasts can come with you.", next = "BACK", reply = "Ha, the kodo would like that more than you know, and so might I. But somebody has to keep the stables, and the plains will still be there tomorrow.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    favourite = {
      lines = { { id = "fa_default", text = "The old cat in the far stall, whose hunter never came back from the Barrens. Nobody has claimed her in two years, so I feed her and she lets me, which is as close to friendship as a cat allows." } },
      choices = {
        { text = "Does she have a name?", next = "cat_name" },
        { text = "Let's speak of something else, Bulrug.", next = "BACK" },
      },
    },
    cat_name = {
      lines = { { id = "cn_default", text = "Her hunter called her Dusk, and I've kept it, because it would be rude to change it while he might still come back. Kary Thunderhorn says he won't, and I know she's right, but I keep the name all the same." } },
      choices = {
        { text = "What happened to her hunter?", next = "cat_hunter" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    cat_hunter = {
      lines = { { id = "ch_default", text = "He stabled her here, went south past Camp Taurajo after a Kolkar raiding party, and never came home. She still watches the lift every evening, as if he might step off it." } },
      choices = {
        { text = "That's a sad story, Bulrug.", next = "BACK" },
        { text = "Farewell, Bulrug.", next = "END" },
      },
    },
    beasts = {
      lines = { { id = "be_default", text = "Cats and wolves and boars mostly, a bear now and then, and once a troll's bat that hung from my rafters and screamed all night. The bat turned out to be the politest guest I've had, once she'd eaten." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    songs = {
      lines = { { id = "so_default", text = "Old herding songs, the ones my grandfather sang to the kodo on the long walks before we had a home. I won't sing them for you, but they're mostly about rain and grass and how far it is to the next water." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    pet_stable = {
      lines = { { id = "ps_default", text = "Few do, the first time. Leave something of yours in the stall with them, a glove or an old cloak, and they'll settle, because then they'll know you're coming back." } },
      choices = { { text = "I'll try that.", next = "BACK" } },
    },
    raptor = {
      lines = { { id = "ra_default", text = "I would, and I have, and I'll thank you to keep it well away from the kodo. Darkspear raptors are clever beasts, and the last one learned to open the stall latch on her second night." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
  },
  topics = {
    centaur = { { id = "tp_ce", text = "The Kolkar have taken more than one hunter from these stables. The beasts remember, even when we try not to." } },
    earth_mother = { { id = "tp_em", text = "She made the beasts gentle and the wind kind, and between the two of them my work is easy." } },
    background = { { id = "tp_bg", text = "I herded kodo for the Bloodhoof before Cairne brought us up here. The stables are only a smaller herd." } },
    _none = { { id = "tp_none", text = "I don't know, but the kodo might. Ask her, if you're brave." } },
  },
}
