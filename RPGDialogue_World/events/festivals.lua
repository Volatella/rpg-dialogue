-- Festival visitors who travel between cities, follow the player or gather in Moonglade.
local P = RPGDialogueAPI:Pack("rpgd.world")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Lunar Festival Herald: a tauren herald who directs Horde visitors to the festival lanterns.
P:NPC {
  key = "og_lunar_herald", id = 15891, name = "Lunar Festival Herald", gender = "male",
  role = "herald", tier = "quest",
  temper = { "cheerful", "earnest" }, values = { "tradition", "community" },
  notices = { "race" },
  impression = {
    first = "A tauren in festival colours calls out to anyone passing by.",
    third = "{name} heard the Lunar Festival Herald's call to honour the elders.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Welcome back, friend! The elders have spoken well of you, and I am glad to see you walking toward the festival lanterns again." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "So you have returned. The Lunar Festival welcomes all, so go to the festival lanterns, though I would not expect a warm welcome there." },
    { id = "g_default", text = "Hail, friend! The Lunar Festival has come, and all are welcome to celebrate it." },
    { id = "g_festival", when = { holiday = "lunar" }, text = "The Lunar Festival is here at last! The elders have returned, and the festival lanterns are alight." },
    { id = "g_back", when = { metBefore = true }, text = "Welcome back! Have you visited the festival lanterns yet?" },
    { id = "g_quest", when = { questActive = TODO_QUEST("The Lunar Festival") }, text = "Off to the festival lanterns with you! The festival harbinger waits there." },
  },
  notice = {
    { id = "n_tauren", cat = "race", when = { race = "Tauren" }, text = "A child of Mulgore! You know the elders' ways already; go and honour them." },
  },
  start = "hello",
  nodes = {
    x4_omen = {
      lines = {
        { id = "x4_omen_1", text = "The tale is true, friend, though I wish you had not heard it from a grunt in a tavern. They call it Omen, an ancient beast that sleeps beneath the lake in Moonglade, and it rises when too many fireworks are set off above the water." },
      },
      choices = {
        { text = "Someone wakes it on purpose? Who would do that?", next = "x4_omen2" },
        { text = "So the festival has teeth.", next = "BACK", reply = "Teeth, yes, friend, though only for those who go looking for them." },
        { text = "I'll keep my fireworks dry. Something else.", next = "BACK" },
      },
    },
    x4_omen2 = {
      lines = {
        { id = "x4_omen2_1", text = "The young ones would rather fight a legend than honour an elder, and the druids say it must be put back to sleep each year in any case. I think the Earth Mother allows it so that even the reckless have a place at the festival." },
      },
      choices = {
        { text = "I'll gather friends and go face it.", next = "BACK", reply = "Go with a full moon and a full band, and come back to tell me of it.", fx = { trait = { brave = 1 } } },
        { text = "Some legends should be left asleep.", next = "BACK", reply = "The elders would agree with you. They have seen enough of legends.", fx = { trait = { cautious = 1 } } },
      },
    },
    x4_bank = {
      lines = {
        { id = "x4_bank_1", text = "Look at them hurrying past, friend, each with somewhere to be, thinking about coins and not about their ancestors. I think the elders would like to be remembered at least as often as gold." },
      },
      choices = {
        { text = "Do the merchants mind your shouting?", next = "x4_bank2" },
        { text = "People do forget the dead easily.", next = "BACK", reply = "They do, and so I shout. The elders deserve to be remembered loudly." },
        { text = "I'm thinking about gold, I admit. Something else.", next = "BACK" },
      },
    },
    x4_bank2 = {
      lines = {
        { id = "x4_bank2_1", text = "The traders grumble that I frighten their customers, and then they come out at night to watch the lanterns overhead. Even a goblin has a grandmother, though they may not admit to it. Have you an ancestor you would greet, if one came?" },
      },
      choices = {
        { text = "I do. I'd tell them I've kept their name.", next = "BACK", reply = "Then say it aloud at the festival, and the elders will carry it home.", fx = { affinity = 1 } },
        { text = "My ancestors would not be proud of me.", next = "BACK", reply = "Then the festival is a good time to begin changing that. The dead are patient.", fx = { trait = { reserved = 1 } } },
        { text = "I have no ancestors left to greet.", when = { race = "Undead" }, next = "BACK", reply = "Then perhaps you are an elder yourself, in a way. I will remember you, even so." },
      },
    },
    w2dress = {
      lines = { { id = "w2dr_default", text = "In your brightest colours, friend, and something that catches the moonlight! The elders say they see us better when we shine, and I have stitched little silver beads into my own mane for the purpose." } },
      choices = {
        { text = "Where would I find something festive?", next = "w2dress2" },
        { text = "I'd rather go as I am.", next = "w2dress2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w2dress2 = {
      lines = { { id = "w2dr2_default", text = "The festival vendors in Moonglade sell fine robes for the purpose, and lanterns too. But truly, friend, the elders care that you came and not what you wore, so come as you are if you must." } },
      choices = { { text = "I'll come either way.", next = "BACK" }, { text = "Can we turn to something else?", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Each year at the new moon, the spirits of our elders return, and the druids of Moonglade open their glade to all. Go to the festival lanterns and speak with the festival's harbinger there." },
        { id = "h_bluff", when = { zone = "Thunder Bluff" }, text = "Walk out to the Elder Rise this Lunar Festival. Elder Proudhorn is waiting there, and from the edge you can watch the rockets flower over the plains." },
        { id = "h_ruins", when = { zone = "Undercity" }, text = "The light of the Lunar Festival reaches even below the streets of Lordaeron. Seek Elder Darkcore while the old ones walk among us." },
        { id = "h_hold", when = { zone = "Orgrimmar" }, text = "The Lunar Festival has come to the Valley of Wisdom. Follow the lanterns towards Grommash Hold and give Elder Darkhorn my respects." },
      },
      again = { { id = "h_again", text = "Anything else, friend? There are more to greet today." } },
      choices = {
        { text = "Who are these elders?", next = "elders" },
        { text = "Moonglade is a night elf place, isn't it?", next = "moonglade" },
        { text = "Do the orcs keep this festival too?", next = "orcs" },
        { text = "My people have always honoured the ancestors.", next = "tauren", when = { race = "Tauren" } },
        { text = "Who is the elder you remember most?", next = "y_elder" },
        { text = "Do you ever wish the elders would stay?", next = "y_stay" },
        { text = "Do the orcs honour the elders?", next = "y_orcs2" },
        { text = "How should I dress for the festival?", next = "w2dress" },
        { text = "I've heard a great beast rises in Moonglade during the festival.", next = "x4_omen" },
        { text = "Of all places, you call out here in the street?", next = "x4_bank" },
        { text = "I'll look for the lanterns.", next = "END" },
      },
    },
    elders = {
      lines = { { id = "e_default", text = "The honoured dead of every people, who walk among us while the festival lasts. They wait in cities, ruins and lonely hills, and each will give a coin of blessing to one who seeks them." } },
      choices = {
        { text = "Where can I find them?", next = "where" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    where = {
      lines = { { id = "w_default", text = "Look for Elder Darkhorn in Orgrimmar, Elder Proudhorn in Thunder Bluff and Elder Darkcore in the Undercity. There are more in the wilds beyond our walls." } },
      choices = {
        { text = "I'll find every one of them.", next = "BACK", reply = "Wonderful! The ancestors will smile on you.", fx = { align = { order = 1 } } },
        { text = "Chasing ghosts for coins seems pointless.", next = "BACK", reply = "Go for the feasting, friend. The elders will forgive you.", fx = { align = { order = -1 } } },
      },
    },
    moonglade = {
      lines = { { id = "m_default", text = "It is a druid's place, and druids of every people share it, tauren and kaldorei alike. During the festival, the Cenarion Circle keeps the peace there for all." } },
      choices = { { text = "Then I'll go in peace. Something else.", next = "BACK" } },
    },
    orcs = {
      lines = { { id = "o_default", text = "Many do now, the ones who follow the shamans' path and honour their own ancestors. The orcs know better than most what it is to lose their elders." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    tauren = {
      lines = { { id = "t_default", text = "So we have, and so this festival is ours as much as anyone's. Wear your best and greet the elders proudly." } },
      choices = { { text = "I will. Something else.", next = "BACK" } },
    },
    y_elder = {
      lines = {
        { id = "y_elder_d", text = "My own grandfather, who rode with Cairne on the long walk to Mulgore and died before he saw Thunder Bluff finished. I do not know whether he is among the elders, but I look for him every year." },
        { id = "y_elder_ta", when = { race = "Tauren" }, text = "My grandfather, who walked with Cairne to Mulgore as your own kin surely did. I look for him among the elders every year, friend, and every year I do not find him." },
      },
      choices = {
        { text = "Maybe this year you will.", next = "y_hope" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    y_hope = {
      lines = { { id = "y_hope_d", text = "Perhaps. The druids say the elders come to those who honour them, not those who search. I keep searching all the same, which is very tauren of me." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    y_stay = {
      lines = { { id = "y_stay_d", text = "Every year, friend, when the moon grows full and they fade. Some of the young ones say we should find a way to keep them, through magic or shamanism. What do you think?" } },
      choices = {
        { text = "Let them go. That is the natural way.", next = "BACK", reply = "Yes. The Earth Mother would agree with you.", fx = { align = { order = 1 } } },
        { text = "If there's a way, it's worth trying.", next = "BACK", reply = "A bold thought. Be careful the Forsaken do not hear it.", fx = { align = { order = -1 } } },
      },
    },
    y_orcs2 = {
      lines = { { id = "y_orcs2_d", text = "Elder Darkhorn waits near Grommash Hold. The orcs pass her with their heads lowered, and some of them weep. I have never seen an orc weep anywhere else." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
  },
  topics = {
    moonglade = { { id = "y_tp_mg", text = "Moonglade is a place of peace. Even the Horde and the kaldorei keep their weapons sheathed there." } },
    lunar_festival = { { id = "y_tp_lf", text = "The festival honours the elders and the turning of the year. Wear red and bring coins for the elders." } },
    _none = { { id = "tp_none", text = "I only know the festival, friend. Ask at the festival lanterns." } },
  },
}

---------------------------------------------------------------------------
-- Lunar Festival Emissary: sends folk to Moonglade during the Lunar Festival.
---------------------------------------------------------------------------
P:NPC {
  key = "dar_lunar_emissary", id = 15892, name = "Lunar Festival Emissary",
  role = "questgiver", tier = "service",
  temper = { "warm", "festive" }, values = { "tradition", "the ancestors" },
  impression = {
    first = "A cheerful druid in festival red and gold, a lantern of moonlight hanging from her staff.",
    third = "{name} met a Lunar Festival Emissary inviting travellers to Moonglade.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Greetings, friend! Moonglade is waiting, and so am I." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Greetings. Moonglade waits. Go, if you like." },
    { id = "g_default", text = "Greetings, friend. The moon is turning, and Moonglade is waiting for you." },
    { id = "g_festival", when = { holiday = "lunar" }, text = "The Lunar Festival is upon us! Have you been to Moonglade yet? You must, you simply must." },
  },
  start = "hello",
  nodes = {
    x5_omen = {
      lines = {
        { id = "x5_omen_default", text = "He rises every year at the festival's height, and the druids and their friends beat him back down into Lake Elune'ara. The fireworks are partly to call him, so that he rises when we are ready for him and not some winter night when we are not." },
      },
      choices = {
        { text = "Can't he be destroyed for good?", next = "x5_omen2" },
      },
    },
    x5_omen2 = {
      lines = {
        { id = "x5_omen2_default", text = "Nobody pretends it is a perfect answer. He cannot be destroyed while the moon's light holds him, and the light holds him only while he is in the lake. So each year we beat him, and each year he sleeps again." },
      },
      choices = {
        { text = "Some battles must be fought every year.", next = "BACK", reply = "So Remulos says, and he has fought this one longer than any of us." },
        { text = "Long fight. Tell me more about the festival.", next = "BACK" },
      },
    },
    x5_ask = {
      lines = {
        { id = "x5_ask_default", text = "Every year since I was a girl, and every year I cry at the lighting of the elders' fires, which my teachers find very funny. Have you any elders of your own you would honour, if you went?" },
      },
      choices = {
        { text = "My grandmother. She raised me.", next = "x5_ask2" },
        { text = "None worth remembering, honestly.", next = "x5_ask2" },
      },
    },
    x5_ask2 = {
      lines = {
        { id = "x5_ask2_default", text = "Then go and honour the ones the festival keeps, and think of yours while you do, whatever kind they were. The festival is not only for the good ones; it is for remembering that we come from somewhere." },
      },
      choices = {
        { text = "I'll think on that. Something else?", next = "BACK" },
        { text = "You make it sound almost worth the trip.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am an emissary of the Cenarion Circle. Each year, at the Lunar Festival, we call all peoples to Moonglade to honour their elders and remember the defeat of Omen." },
        { id = "h_at_ironforge", when = { zone = "Ironforge" }, text = "Even here beneath the mountain the elders can find their way home. Seek Elder Bronzebeard before you leave for Moonglade." },
        { id = "h_at_stormwind", when = { zone = "Stormwind City" }, text = "Follow the sound of rockets through Stormwind. The Cenarion Circle has come to invite you to Moonglade for the Lunar Festival." },
        { id = "h_at_darnassus", when = { zone = "Darnassus" }, text = "The road from Darnassus to Moonglade is shorter tonight. Bring your invitation into the greater moonlight and join us for the Lunar Festival." },
        { id = "h_q", when = { questActive = TODO_QUEST("The Lunar Festival") }, text = "Go to the moonlight with your invitation and it will carry you to Moonglade. Find Valadar Starsong there; he'll tell you the rest." },
      },
      again = { { id = "h_again_x", text = "More questions? Good. The festival loves the curious." }, { id = "h_again", text = "Anything else about the festival? I could talk about it all night." } },
      choices = {
        { text = "The Lunar Festival honors our ancestors.", next = "BACK", reply = "It does! Join us!", fx = { align = { light = 1 } } },
        { text = "Festivals are a waste of time.", next = "BACK", reply = "Then miss it.", fx = { align = { light = -1 } } },
        { text = "Who was Omen?", next = "omen" },
        { text = "Where are these elders I should honour?", next = "elders" },
        { text = "How do I reach Moonglade?", next = "x_how" },
        { text = "What happens at the festival?", next = "x_fest" },
        { text = "I'm a druid. Should I go?", next = "x_dr", when = { class = "DRUID" } },
        { text = "Do tauren come to the festival?", next = "x_ta", when = { faction = "Alliance" } },
        { text = "Who gave you that moonlight lantern?", next = "w_lantern" },
        { text = "Has Omen ever stirred again?", next = "x5_omen" },
        { text = "Have you ever been to the festival yourself?", next = "x5_ask" },
        { text = "I'll go to Moonglade.", next = "END" },
      },
    },
    omen = {
      lines = { { id = "om_default", text = "A great demon beast who served the Legion in the War of the Ancients. He came to Moonglade, years later, and was driven into Elune's lake, where he sleeps still. Each year we light the sky so he does not wake." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    elders = {
      lines = { { id = "el_default", text = "Everywhere, friend: in cities and wild places across Azeroth, where their spirits wait. Their wisdom kept our peoples alive, and those who seek them out are given coins of ancestry." } },
      choices = {
        { text = "The old ways deserve honour.", next = "BACK", reply = "The elders will thank you for saying so.", fx = { align = { order = 1 } } },
        { text = "The young should make their own way.", next = "BACK", reply = "They will. But no tree grows without roots.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    x_how = {
      lines = {
        { id = "xh1", text = "Through the Timbermaw tunnels from Felwood, or by the druid's road if you are one of us. Some travellers simply follow the lights in the sky, which is less advisable but very pretty." },
      },
      choices = {
        { text = "Are the Timbermaw friendly?", next = "x_how2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    x_how2 = {
      lines = {
        { id = "xh2", text = "To those who earn it, and they do not ask much, only that you stop killing their cousins. The festival brings many through their tunnels, and they grumble, but they let us pass." },
      },
      choices = {
        { text = "And if they don't trust me?", next = "x_how3" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    x_how3 = {
      lines = {
        { id = "xh3", text = "Then go carefully, and say Elune's name and Cenarius's if they stop you. The Timbermaw remember both, and they are kinder to the old names than to new faces." },
      },
      choices = {
        { text = "I'll remember that. Something else.", next = "BACK" },
      },
    },
    x_fest = {
      lines = {
        { id = "xf1", text = "Feasts, fireworks, gifts, and the honouring of elders. Everyone gathers at Nighthaven, Alliance and Horde both, and for those days we remember we were all children of the same world once." },
      },
      choices = {
        { text = "A fine thought. Something else.", next = "BACK" },
      },
    },
    x_dr = {
      lines = {
        { id = "xd1", text = "You must! Keeper Remulos will be there, and the druids of the Circle open their homes. Your spell will save you the long walk through Felwood." },
      },
      choices = {
        { text = "I'll go. Something else.", next = "BACK" },
      },
    },
    x_ta = {
      lines = {
        { id = "xt1", text = "Many! The Runetotem have been friends of the Cenarion Circle for years. At the festival, we put down our swords and eat together, whatever the generals say." },
      },
      choices = {
        { text = "I'm glad. Something else.", next = "BACK" },
      },
    },
    w_lantern = {
      lines = {
        { id = "w_lantern_default", text = "Keeper Remulos himself, my first year as an emissary, and he lit it with a word I could not hear. It has not gone out once since, not in rain, not in wind, not even when I dropped it in the lake at Nighthaven." },
      },
      choices = {
        { text = "You dropped it in the lake?", next = "w_lantern2" },
        { text = "Remulos must trust you.", next = "BACK", reply = "He trusts the lantern more than me, I think. It has never once failed, which is more than I can say for my hands." },
      },
    },
    w_lantern2 = {
      lines = {
        { id = "w_lantern2_default", text = "Straight in. It lay on the bottom glowing like a fallen star until a tauren druid swam down for it. He laughed so hard he nearly drowned, and now every year at the festival he asks if I have brought my lake lantern, and I always have." },
        { id = "w_lantern2_w1", when = { class = "DRUID" }, text = "You are of the Circle, so you may meet him in Nighthaven, a big Runetotem with braids. Tell him the lantern says hello." },
      },
      choices = {
        { text = "I'll pass that on.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "Let me take this another way, emissary.", next = "BACK" },
      },
    },
  },
  topics = {
    cenarion_circle = { { id = "tp_cc", text = "The Circle keeps the festival, and the festival keeps us all a little kinder." } },
    _none = { { id = "tp_none", text = "Oh, that's not one I know, I'm afraid. Ask me about the festival, though, and I'll talk all night." } },
  },
}

-- Lunar Festival Harbinger: a tauren herald who sends travellers to Moonglade for the Lunar Festival.
P:NPC {
  key = "darn_lunar_festival_harbinger", id = 15895, name = "Lunar Festival Harbinger", gender = "male",
  role = "questgiver", tier = "quest",
  temper = { "serene", "welcoming" }, values = { "ancestors", "tradition" },
  notices = { "race", "class" },
  impression = {
    first = "A tauren in festival colours holds a sheaf of invitations.",
    third = "{name} met a Lunar Festival Harbinger who called the faithful to Moonglade.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You've come back, friend! The festival lanterns are brighter for every face that returns, and yours is one I hoped to see." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You've come again. The festival welcomes everyone, and so must I, but I'd ask you to honor the elders properly this time." },
    { id = "g_default", text = "The year turns, friend, and the lanterns are lit. Have you heard the call of the Lunar Festival?" },
    { id = "g_festival", when = { holiday = "lunar" }, text = "The Lunar Festival has begun! The lanterns are lit in Moonglade, and the elders are waiting to be honoured." },
    { id = "g_quest", when = { questActive = TODO_QUEST("The Lunar Festival") }, text = "Valadar Starsong waits for you in Moonglade. Go when you are ready, and go with a light heart." },
  },
  notice = {
    { id = "n_druid", cat = "class", when = { class = "DRUID" }, text = "You know the way to Moonglade already, druid." },
  },
  start = "hello",
  nodes = {
    hello = {
      narr = "The harbinger bows, horns low, and the lantern at his belt sways.",
      lines = {
        { id = "h_default", text = "Each year the Lunar Festival sends me to the great cities to remind their people that the elders are waiting. The druids of the Cenarion Circle keep the festival in Moonglade, and all who come in peace are welcome there." },
        { id = "h_at_ironforge", when = { zone = "Ironforge" }, text = "Listen as the festival rockets burst outside Ironforge. Even the hammers seem to pause for the echo." },
        { id = "h_at_stormwind", when = { zone = "Stormwind City" }, text = "I saw a little boat stop under a bridge to watch the festival lights on the canals. Have you come to light a few rockets yourself?" },
        { id = "h_at_darnassus", when = { zone = "Darnassus" }, text = "A child offered me a lantern to hang from each horn. It seems Darnassus means to make a proper festival herald of me." },
        { id = "h_at_undercity", when = { zone = "Undercity" }, text = "Let the lanterns guide you out from under the stone, friend. The Lunar Festival is a fine reason to see the sky again." },
        { id = "h_at_thunder", when = { zone = "Thunder Bluff" }, text = "From these bluffs you can watch the fireworks long after the last spark would have vanished behind the grass. Welcome to the festival." },
        { id = "h_at_orgrimmar", when = { zone = "Orgrimmar" }, text = "Even the guards in the valley have put on their best colours for the Lunar Festival. Have you come for an invitation to Moonglade?" },
      },
      again = { { id = "h_again_x", text = "The moon is patient, and so am I. Ask, friend." }, { id = "h_again", text = "The moon will not set while we talk, friend." } },
      choices = {
        { text = "What is the Lunar Festival?", next = "festival" },
        { text = "Do tauren heralds visit Darnassus too?", next = "tauren" },
        { text = "How do I reach Moonglade?", next = "travel" },
        { text = "What tribe are you from?", next = "x_tribe" },
        { text = "Tell me about Omen.", next = "x_omen" },
        { text = "I'm tauren too, and I know those hills.", next = "x_ta", when = { race = "Tauren" } },
        { text = "Which elders should a kaldorei seek?", next = "x_ne", when = { race = "NightElf" } },
        { text = "What will you do when the festival ends?", next = "w_after" },
        { text = "Moonlight on your path, harbinger.", next = "END" },
      },
    },
    festival = {
      lines = { { id = "f_default", text = "The festival marks the turning of the year beneath the full moon, when every people honours its ancestors. The spirits of the elders return to the places they loved, and those who seek them out receive the blessing of their line." } },
      choices = {
        { text = "Where can the elders be found?", next = "elders" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    elders = {
      lines = { { id = "e_default", text = "Everywhere, friend: in the cities, on the plains, in the deep places under the mountains and even in the burnt lands. Elder Bladeswift stands in Darnassus, and many more wait for those willing to walk far." } },
      choices = {
        { text = "Honouring the dead is a sacred duty.", next = "BACK", reply = "The elders feel it when it is done with a true heart.", fx = { align = { light = 1 } } },
        { text = "I'll go for the coins and the fireworks.", next = "BACK", reply = "Ha! Then you will still go, and the elders are not proud. Perhaps you will find more than coins.", fx = { align = { light = -1 } } },
      },
    },
    tauren = {
      lines = { { id = "t_default", text = "The Cenarion Circle has tauren druids as well as Kaldorei, and in Moonglade we keep the peace together. The festival belongs to no single people, so its heralds come from many." } },
      choices = {
        { text = "Do the night elves mind when you go there?", next = "mind" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    mind = {
      lines = { { id = "m_default", text = "A few mind. They watch my horns as if I might trample their gardens. But the Priestess allows the festival heralds in the city, and the moon shines on everyone alike, so I bear the looks gladly." } },
      choices = { { text = "That's generous of you. Something else.", next = "BACK" } },
    },
    travel = {
      lines = { { id = "tr_default", text = "Moonglade lies in the mountains between Felwood and Winterspring, and the road there is long and dangerous. During the festival you can use your invitation in the greater moonlight to reach the glade." } },
      choices = {
        { text = "I'll go to Moonglade, then.", next = "END", reply = "Then seek out Valadar Starsong when you arrive. He will show you the way of the festival." },
        { text = "I will take the druid's road myself.", next = "BACK", when = { class = "DRUID" }, reply = "Of course you will. Fly or teleport as you like; the festival waits." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    x_tribe = {
      lines = {
        { id = "xt1", text = "The Runetotem, the druids' tribe, who have studied with the kaldorei in Moonglade for longer than most of my people remember. Hamuul Runetotem is my teacher's teacher." },
      },
      choices = {
        { text = "What did the kaldorei teach you?", next = "x_tribe2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    x_tribe2 = {
      lines = {
        { id = "xt2", text = "The tauren believe the Earth Mother and the moon goddess are not so different, and that a green field and a great tree are tended in the same way. They taught us patience, and we taught them to laugh a little." },
      },
      choices = {
        { text = "Did the elves need teaching?", next = "x_tribe3" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    x_tribe3 = {
      lines = {
        { id = "xt3", text = "Ha! A little, my friend, only a little. They have lived so long that they forget how short a joke is, but Moonglade has softened even the sternest druid during the festival." },
      },
      choices = {
        { text = "It sounds wonderful. Something else.", next = "BACK" },
      },
    },
    x_omen = {
      lines = {
        { id = "xo1", text = "An ancient of war, driven mad by the demons long ago, who sleeps in Lake Elune'ara. Once a year he wakes, and the druids light the sky with fireworks to drive him back to sleep." },
      },
      choices = {
        { text = "A strange custom. Something else.", next = "BACK" },
      },
    },
    x_ta = {
      lines = {
        { id = "xa1", text = "Ah, a child of the plains. You know the Earth Mother is wherever the grass grows. Go to the elders of Mulgore and Thunder Bluff as well, and they will be glad to see you honour them." },
      },
      choices = {
        { text = "I will. Something else.", next = "BACK" },
      },
    },
    x_ne = {
      lines = {
        { id = "xn1", text = "Your own, in Ashenvale and Teldrassil, and the old ones in Feralas and Winterspring. They wait under stones and among trees, and each has a blessing and a little coin for those who remember." },
      },
      choices = {
        { text = "I'll find them. Something else.", next = "BACK" },
      },
    },
    w_after = {
      lines = {
        { id = "w_after_default", text = "Walk home to Thunder Bluff the long way, through the Stonetalon Mountains, and listen to the wind for a few weeks before anyone asks me to speak again. A harbinger uses up a great many words in a season." },
      },
      choices = {
        { text = "Is the walk safe, alone?", next = "w_after2" },
        { text = "That sounds like a peaceful road.", next = "BACK", reply = "Peaceful, if you walk as slowly as I do. The wind has never once asked me to speak." },
      },
    },
    w_after2 = {
      lines = {
        { id = "w_after2_default", text = "Safe enough for a tauren who walks slowly and carries a staff. The Venture Company are loud in Stonetalon these days, and their machines frighten the deer, but they do not trouble an old herald. I think they are afraid I might try to convert them." },
        { id = "w_after2_w1", when = { race = "Tauren" }, text = "You know that road, then, and the smell of the high passes after rain. May the Earth Mother keep you on it as she keeps me." },
      },
      choices = {
        { text = "Walk with the Earth Mother.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "Can we turn to something else, harbinger?", next = "BACK" },
      },
    },
  },
  topics = {
    cenarion_circle = { { id = "tp_cc", text = "The Cenarion Circle keeps Moonglade, and they open its gates for the festival. Tauren and kaldorei sit there together, as they should." } },
    _none = { { id = "tp_none", text = "I carry no message about that, friend. Mine is only the moon and the festival." } },
  },
}

---------------------------------------------------------------------------
-- Lunar Festival Vendor: sells fireworks, lanterns and festive goods.
---------------------------------------------------------------------------
P:NPC {
  key = "dar_lunar_vendor", id = 15898, name = "Lunar Festival Vendor",
  role = "vendor", tier = "service",
  temper = { "bright", "chatty" }, values = { "celebration", "trade" },
  impression = {
    first = "A vendor surrounded by paper lanterns, firework rockets and little red envelopes, all smelling faintly of gunpowder.",
    third = "{name} browsed the wares of a Lunar Festival Vendor.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 65 } }, text = "Fireworks, friend! The best ones are for you!" },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Fireworks, lanterns. Buy, please." },
    { id = "g_default", text = "Fireworks, lanterns and festive dress! Everything a soul needs to light the sky." },
    { id = "g_festival", when = { holiday = "lunar" }, text = "It's the Lunar Festival! Buy a rocket, buy a lantern, and send the old year off with a bang." },
  },
  start = "hello",
  nodes = {
    x5_where = {
      lines = {
        { id = "x5_where_default", text = "Back to Moonglade, mostly, to pack up, and then I winter in Auberdine where the rents are kind. I spend most of the year mending lanterns and arguing with the dwarf about his prices." },
      },
      choices = {
        { text = "What keeps you selling lanterns each year?", next = "x5_where2" },
      },
    },
    x5_where2 = {
      lines = {
        { id = "x5_where2_default", text = "Many a pilgrim begins the festival at my lanterns. A pilgrim who has bought one is a pilgrim who will make the journey, and I like to think I send a few people to Moonglade who would never have gone." },
      },
      choices = {
        { text = "That's a good reason to sell anything.", next = "BACK" },
        { text = "Smart selling. What else have you got?", next = "BACK" },
      },
    },
    x5_coin = {
      lines = {
        { id = "x5_coin_default", text = "The elders give them, one to each honoured visitor, and the elders get them from the moon, if you ask a druid, or from a very old purse, if you ask me. I've never seen an elder run short, so I don't ask." },
      },
      choices = {
        { text = "Do you ever get offered coins you can't take?", next = "x5_coin2" },
      },
    },
    x5_coin2 = {
      lines = {
        { id = "x5_coin2_default", text = "Once, a child tried to pay me with a copper painted silver, and I took it and gave her a lantern anyway. The festival is about generosity, and I'm told it's about ancestors too, but mostly I just like the children." },
      },
      choices = {
        { text = "That was kind of you.", next = "BACK", reply = "Don't tell the dwarf. He'd charge me for it.", fx = { align = { light = 1 } } },
        { text = "You'll go broke that way.", next = "BACK", reply = "Probably, friend, but not this year.", fx = { align = { light = -1 } } },
        { text = "Let me see what else there is.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I sell for the festival: rockets, clusters of fireworks, lanterns and festive clothing. You pay in coins of ancestry for the good things, and coin of the realm for the rest." },
        { id = "h_at_ironforge", when = { zone = "Ironforge" }, text = "The smiths of Ironforge keep asking how much powder goes into a festival rocket. I'd be happier if they'd ask how far back to stand." },
        { id = "h_at_stormwind", when = { zone = "Stormwind City" }, text = "Take a lantern for the walk along the canals. A single light makes two in the water tonight." },
        { id = "h_at_darnassus", when = { zone = "Darnassus" }, text = "Our festival lanterns look lovely among the branches of Darnassus. Please keep the fireworks out in the open." },
        { id = "h_at_undercity", when = { zone = "Undercity" }, text = "I've lanterns fit for the darkest passage in the Undercity. Save the rockets till you have open sky above you." },
        { id = "h_at_thunder", when = { zone = "Thunder Bluff" }, text = "Watch the wind up here on the bluffs. I spent half the morning chasing my own lanterns across the bridge." },
        { id = "h_at_orgrimmar", when = { zone = "Orgrimmar" }, text = "A little red paper looks fine against the stone of Orgrimmar. I've a few festival lanterns left if you'd like one." },
        { id = "h_at_moonglade", when = { zone = "Moonglade" }, text = "You've come all the way to Moonglade! Shall we find you a lantern for the walk by the lake?" },
      },
      again = { { id = "h_again_x", text = "Back for more? I've plenty of rockets left." }, { id = "h_again", text = "See anything you like? The rockets are very popular this year." } },
      choices = {
        { text = "Fireworks light the sky for everyone.", next = "BACK", reply = "They do! Elder or child, everyone looks up when the rockets go.", fx = { align = { light = 1 } } },
        { text = "Fireworks are dangerous.", next = "BACK", reply = "Only if you light them facing the wrong way. Point them at the moon, please, not at the moonwell.", fx = { align = { light = -1 } } },
        { text = "Let me see your wares.", next = "BUSINESS" },
        { text = "Why fireworks, of all things?", next = "why" },
        { text = "What are the little red envelopes for?", next = "envelopes" },
        { text = "What's your best firework?", next = "x_best" },
        { text = "Isn't fire forbidden in Darnassus?", next = "x_fire" },
        { text = "Got anything a gnome would love?", next = "x_gn", when = { race = "Gnome" } },
        { text = "Fireworks? I'm an engineer.", next = "x_en", when = { profession = "Engineering" } },
        { text = "What do the Darnassians buy from you?", next = "w_buy" },
        { text = "Where do you go when the festival ends?", next = "x5_where" },
        { text = "Coins of ancestry. Where do they actually come from?", next = "x5_coin" },
        { text = "Goodbye.", next = "END" },
      },
    },
    envelopes = {
      lines = { { id = "en_default", text = "Those are for giving, friend, not keeping. You tuck a gift inside and hand it to someone you're glad of, and the luck of the new year goes with it. I sell a great many to Sentinels, oddly enough." } },
      choices = {
        { text = "Where do the coins of ancestry come from?", next = "coins" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    coins = {
      lines = { { id = "co_default", text = "From the elders, of course! Find their spirits across the world, honour them, and each one gives you a coin. Bring those to me and you'll find I have very fine things indeed." } },
      choices = { { text = "Then I'd better start looking.", next = "BACK" } },
    },
    why = {
      lines = { { id = "wh_default", text = "The druids say the lights keep Omen asleep under the lake. Personally, I think people simply like explosions." } },
      choices = {
        { text = "It's a sacred tradition. Respect it.", next = "BACK", reply = "Of course, of course. Sacred explosions, then.", fx = { align = { order = 1 } } },
        { text = "You're right. Explosions are the best part.", next = "BACK", reply = "Finally, someone who understands! Here, look at this one.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    x_best = {
      lines = {
        { id = "xb1", text = "The cluster rocket, without a doubt. It goes up, it splits, it bursts in colours, and then everyone below says ooh, and I sell three more. It's the best kind of business." },
      },
      choices = {
        { text = "Where do you get them?", next = "x_best2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    x_best2 = {
      lines = {
        { id = "xb2", text = "From a dwarf in Ironforge who makes them in the winter, and he gets the powder from a goblin, and the goblin gets it from somewhere I'd rather not ask about. It all works out." },
      },
      choices = {
        { text = "Sounds a little dangerous.", next = "x_best3" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    x_best3 = {
      lines = {
        { id = "xb3", text = "Only a little! I've lost an eyebrow, a hat, and a very good scarf, but never a customer. That's my rule, and I keep it." },
      },
      choices = {
        { text = "A good rule. Something else.", next = "BACK" },
      },
    },
    x_fire = {
      lines = {
        { id = "xf1", text = "It's frowned on, so I sell them only in Moonglade and only to light the sky. The Sentinels watch me closely, and I watch my rockets even more closely." },
      },
      choices = {
        { text = "Wise of you. Something else.", next = "BACK" },
      },
    },
    x_gn = {
      lines = {
        { id = "xg1", text = "The festive rocket pack, which I'm told your people take apart to see how it works. Please don't do that in the shop. The last gnome who tried did set off half my stock." },
      },
      choices = {
        { text = "I'll be careful. Something else.", next = "BACK" },
      },
    },
    x_en = {
      lines = {
        { id = "xe1", text = "An engineer! Then you'll appreciate the craftsmanship, and maybe you'll stop pointing out the flaws. Everyone with a wrench tells me what's wrong with my rockets." },
      },
      choices = {
        { text = "No promises. Something else.", next = "BACK" },
      },
    },
    w_buy = {
      lines = {
        { id = "w_buy_default", text = "Lanterns, mostly, and they look at the rockets the way a cat looks at a bath. A priestess bought one cluster rocket last year, very solemnly, and told me it was for a lesson on humility, and she would not tell me who was going to be humbled." },
      },
      choices = {
        { text = "Did you ever find out?", next = "w_buy2" },
        { text = "Lanterns are a safer choice.", next = "BACK", reply = "Safer, and duller. The kaldorei buy lanterns by the dozen and rockets one at a time." },
      },
    },
    w_buy2 = {
      lines = {
        { id = "w_buy2_default", text = "A novice told me later that she set it off over the lake for her students, and when they had finished gasping she said that was how small they were next to the stars. It's the best use anyone's ever found for my stock, if you ask me." },
        { id = "w_buy2_w1", when = { race = "Gnome" }, text = "Your folk would have taken it apart first, I know. I sold one to a gnome in Moonglade, and he came back with three rockets made out of it." },
      },
      choices = {
        { text = "A lesson with a bang.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    darkmoon_faire = { { id = "tp_dmf", text = "The Darkmoon Faire's got better fireworks than me, I'll admit, but they don't do the Lunar Festival, do they?" } },
    _none = { { id = "tp_none", text = "No idea, friend. Ask me about rockets." } },
  },
}

-- Festival Loremaster: the Ironforge keeper of Midsummer lore, who sends the bold to steal the Horde capitals' flames.
P:NPC {
  key = "if_festival_loremaster", id = 16817, name = "Festival Loremaster", gender = "male",
  role = "questgiver", tier = "quest",
  temper = { "jovial", "learned" }, values = { "tradition", "story" },
  notices = { "race", "class" },
  impression = {
    first = "A white-bearded dwarf with a book under one arm and a torch in the other hand.",
    third = "{name} met the Festival Loremaster, who keeps the old stories of the Midsummer Fire Festival.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, there's a face I'd hoped tae see by the fire! Sit down, {g:lad|lass}, for I've saved ye the best tale I know." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Hmph, another listener. I'll tell ye a tale if ye've the patience for one, but I'll no' waste my good ones on folk who dinnae listen." },
    { id = "g_default", text = "Welcome, welcome, {g:lad|lass}! The bonfires are lit and the summer's at its height, so pull up a stone and hear some old lore." },
    { id = "g_festival", when = { holiday = "midsummer" }, text = "Midsummer's here, {g:lad|lass}, and the fires burn in every city! There's nae a better night for a good tale." },
    { id = "g_back", when = { metBefore = true }, text = "Back for more tales, are ye? Good, I've a cartload of them and nae enough ears." },
    { id = "g_quest", when = { questActive = TODO_QUEST("Stealing Orgrimmar's Flame") }, text = "Orgrimmar's flame, {g:lad|lass}! Have ye touched it yet, or are the grunts still glaring at ye?" },
  },
  notice = {
    { id = "n_rogue", cat = "class", when = { class = "ROGUE" }, text = "Light fingers and soft boots, I'd wager. I may have a job that suits ye, all in the spirit of the festival." },
  },
  start = "hello",
  nodes = {
    q4_book = {
      lines = {
        { id = "q4_book_l", text = "Every fire tale I've ever been told, written down before the teller forgot it. There's a night elf one about the moon an' the flame bein' sisters, an' a human one about a farmer who kept his hearth lit through a whole winter for a son at war, an' a good many dwarven ones about beards catchin' alight." },
      },
      choices = {
        { text = "Which tale is your favourite?", next = "q4_book2" },
        { text = "That's a lot of singed beards.", next = "BACK", reply = "A good many, an' every one worth it. My favourite's the farmer's tale, for it ends wi' the son walkin' home toward the light in the window." },
      },
    },
    q4_book2 = {
      lines = {
        { id = "q4_book2_l", text = "The farmer's, if I'm honest, for it's the one that ends with the son walkin' home toward the light in the window. Every people's fire tales come round tae the same thing in the end, {g:lad|lass}: a flame lit so somebody can find their way back." },
      },
      choices = {
        { text = "That's a fine thing to keep in a book.", next = "BACK", reply = "Aye, it is. Bring me one o' yours sometime, an' I'll write it in.", fx = { affinity = 1 } },
        { text = "I'd have guessed a beard story.", next = "BACK", reply = "Ha! Those are a close second, I'll admit." },
      },
    },
    q4_grudge = {
      lines = {
        { id = "q4_grudge_l", text = "Ye could, an' ye should, for that's what the fire's for. Write it small, fold it twice, an' throw it in without lookin' back, for a grudge ye watch burn has a way o' crawlin' out again. So, is there someone ye'd be rid o' holdin' a grudge against?" },
      },
      choices = {
        { text = "Aye. An old friend I wronged, or who wronged me.", next = "q4_grudge2", fx = { affinity = 1 } },
        { text = "Plenty, but I'll keep them, thanks.", next = "q4_grudge2" },
        { text = "A Dark Iron or two, but those stay with me.", next = "q4_grudge2", when = { race = "Dwarf" } },
      },
    },
    q4_grudge2 = {
      lines = {
        { id = "q4_grudge2_l", text = "Then do as yer heart tells ye, for the fire doesnae force anybody. I'll only say that every Midsummer I burn one of my own, an' every year I walk home a wee bit lighter, an' there's still plenty left for next year." },
      },
      choices = {
        { text = "Maybe I'll burn one next year.", next = "BACK", reply = "The fire will wait for ye. It always comes back round." },
        { text = "A lighter walk home sounds good.", next = "BACK", reply = "Better than good, {g:lad|lass}. Try it an' see." },
      },
    },
    w2_oldest = {
      lines = {
        { id = "w2_oldest_l0", text = "The oldest says the first flame was a gift tae the world from somethin' greater, before dwarves or elves or men, an' that every fire since is a wee piece o' that first one. Midsummer's when we remember it, an' feed it, so it doesnae forget us." },
      },
      choices = {
        { text = "Do you believe it?", next = "w2_oldest_believe" },
        { text = "Only a tale for children.", next = "BACK" },
      },
    },
    w2_oldest_believe = {
      lines = {
        { id = "w2_oldest_believe_l0", text = "I believe that a good tale's worth keepin' whether it's true or no'. An' I'll say this: on Midsummer night, standin' by the bonfire, it's hard tae believe anythin' else." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Keeping the old tales of the flame from being forgotten is my duty as a loremaster of the Midsummer Fire Festival. Every people in this world lights fires on the longest day, ye know, even the Horde in their dusty cities." },
        { id = "h_at_ironforge", when = { zone = "Ironforge" }, text = "Ye might wonder why a city with a forge this size needs a Midsummer bonfire. Come warm yer hands and I'll tell ye." },
        { id = "h_at_stormwind", when = { zone = "Stormwind City" }, text = "I promised the children of Stormwind a story for every spark in the Midsummer fire. Have ye any tales to spare?" },
        { id = "h_at_teldrassil", when = { zone = "Teldrassil" }, text = "The trees of Teldrassil stand a good deal taller than our bonfire. Mind ye, there's a tale or two that could make it grow." },
      },
      again = { { id = "h_again", text = "The fire's hot, an' I've tales enough for the whole night. What would ye know?" } },
      choices = {
        { text = "What are the midsummer fires for?", next = "why" },
        { text = "You mentioned the Horde cities?", next = "horde" },
        { text = "Tell me a festival tale.", next = "tale" },
        { text = "Do dwarves have their own fire tales?", next = "xf_dwarf" },
        { text = "I'm a shaman. The flame speaks to me too.", next = "xf_shaman", when = { class = "SHAMAN" } },
        { text = "What's the oldest fire tale you know?", next = "w2_oldest" },
        { text = "What's in the book under your arm?", next = "q4_book" },
        { text = "Could I burn a grudge in the fire tonight?", next = "q4_grudge" },
        { text = "A good festival to you.", next = "END" },
      },
    },
    why = {
      lines = { { id = "w_default", text = "To honour the sun at its strongest, and to burn away the old troubles before the year turns cold. Dwarves light theirs to thank the forge-fire that warms the mountain, and the humans to keep the dark at bay a while longer." } },
      choices = {
        { text = "And what do the dwarves burn?", next = "burn" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    burn = {
      lines = { { id = "b_default", text = "Old grudges, if we're honest, written on scraps and tossed in the blaze. Mind, a dwarf has a great many grudges, so the bonfires at Ironforge burn longer than most." } },
      choices = { { text = "That sounds healthy. Something else.", next = "BACK" } },
    },
    horde = {
      lines = { { id = "ho_default", text = "Aye, Orgrimmar, Thunder Bluff and the Undercity all keep their own festival flames, guarded day and night. It's an old game for a brave soul to slip in and carry a piece of their fire home, and I'll reward anyone daft enough to manage it." } },
      choices = {
        { text = "I'll steal their flames. What do I do?", next = "steal" },
        { text = "Isn't that just provoking a war?", next = "war" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    steal = {
      lines = { { id = "s_default", text = "Find the bonfire in the heart of their city, touch it, and come back with yer hands still on yer arms. Bring me proof of each, and the Alliance will drink to yer name till next summer." } },
      choices = {
        { text = "Showing up the Horde suits me fine.", next = "BACK", reply = "Ha! That's the spirit, {g:lad|lass}, though mind ye don't start a real war over a wee flame.", fx = { align = { honor = -1 } } },
        { text = "I'll do it fairly. No needless blood.", next = "BACK", reply = "Good. It's a prank, not a raid, and the best thieves leave everyone alive to grumble about it.", fx = { align = { honor = 1 } } },
      },
    },
    war = {
      lines = { { id = "wa_default", text = "Nae more than a snowball provokes a blizzard, {g:lad|lass}. Their folk come sneaking for our flames just the same, and both sides laugh about it over a mug, or most of them do." } },
      choices = { { text = "If you say so. Something else.", next = "BACK" } },
    },
    tale = {
      lines = { { id = "t_default", text = "Here's one for ye: an old Bronzebeard smith once fell asleep beside the Midsummer bonfire, and woke with his beard singed clean off. He swore the fire was jealous of it, and he never lit another without a bucket of water beside him." } },
      choices = {
        { text = "A dwarf's beard is worth guarding.", next = "BACK", when = { race = "Dwarf" }, reply = "Guard it well, then, {g:son|daughter} of Khaz Modan. Keep it away from the sparks tonight." },
        { text = "Ha! Now, something else I wanted to ask.", next = "BACK" },
      },
    },
    xf_dwarf = {
      lines = {
        { id = "xfd_default", text = "Aye, the oldest of all! Our grandfathers say the first fire in Khaz Modan was lit by the titans themselves, deep in the mountain, and the Great Forge is its last ember. I cannae prove it, but I'll nae let anyone say otherwise on Midsummer." },
      },
      choices = {
        { text = "And the Dark Irons' fire?", next = "xf_dark" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xf_dark = {
      lines = {
        { id = "xfdk_default", text = "That's a sorrier tale. Thaurissan called up a fire he couldnae command, and it swallowed his city and scorched the whole south. Every Midsummer I remind folk that a flame is a gift, nae a servant." },
      },
      choices = {
        { text = "Fire must be respected. Never bound.", next = "BACK", reply = "Aye, well said. Ye'd make a fine loremaster.", fx = { align = { order = -1 } } },
        { text = "Fire is a tool. Mastered, it serves us.", next = "BACK", reply = "Mastered by the Great Forge's keepers, aye. Mastered by a Thaurissan, never.", fx = { align = { order = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xf_shaman = {
      lines = {
        { id = "xfs_default", text = "Then ye'll know better than I that the flame has a temper. Honour it tonight, and it'll honour ye, or so the old tales say. I only write them down." },
      },
      choices = {
        { text = "I'll honour it. Something else.", next = "BACK" },
      },
    },
  },
  topics = {
    great_forge = { { id = "tp_forge", text = "The Forge burns every night of the year, but on Midsummer it feels like it's burnin' for all of us." } },
    dark_iron = { { id = "tp_darkiron", text = "They lit a fire that swallowed them whole. Midsummer is partly for rememberin' that." } },
    _none = { { id = "tp_none", text = "That's nae part of the festival lore, {g:lad|lass}. Try the Hall of Explorers; they've a book on everything." } },
  },
}

-- Festival Talespinner: a Forsaken storyteller in Orgrimmar during the Midsummer Fire Festival.
P:NPC {
  key = "og_festival_talespinner", id = 16818, name = "Festival Talespinner", gender = "male",
  role = "storyteller", tier = "quest",
  temper = { "theatrical", "sly" }, values = { "stories", "the Horde" },
  notices = { "race" },
  impression = {
    first = "A Forsaken storyteller in festival finery gestures grandly beside the bonfire.",
    third = "{name} listened to the Festival Talespinner at the Midsummer fires.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "My most faithful audience returns! Sit close to the fire, friend; I saved the best tale for you, and a dead man rarely saves anything." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ah, you again. I shall tell you a tale if I must, though I cannot promise to put my heart in it, having lost it some years ago." },
    { id = "g_default", text = "Ah, an audience! Gather close, friend, the fire is warm and my tales are warmer." },
    { id = "g_festival", when = { holiday = "midsummer" }, text = "The Midsummer fires burn high tonight, friend. Even a dead man feels their warmth, and that is a tale in itself." },
    { id = "g_back", when = { metBefore = true }, text = "You return for another tale? You flatter a dead man's vanity." },
    { id = "g_quest", when = { questActive = TODO_QUEST("Stealing Stormwind's Flame") }, text = "Have you the Alliance's flame yet? Oh, the tale we will tell when you bring it home." },
  },
  notice = {
    { id = "n_undead", cat = "race", when = { race = "Scourge" }, text = "One of the Dark Lady's children, warm by an orc's fire. Isn't it strange how we still enjoy the heat?" },
  },
  start = "hello",
  nodes = {
    x4_sen = {
      lines = {
        { id = "x4_sen_1", text = "Ah, a grim one, but the trolls in the crowd always ask for it. When the sea witch's storm cast the Horde onto the Darkspear's island, the murlocs and the humans came for them both, and old Sen'jin died in a cage so that his tribe would follow the young Warchief to freedom." },
      },
      choices = {
        { text = "Did Sen'jin know he would die?", next = "x4_sen2" },
        { text = "A fine death, for a tale.", next = "x4_sen2" },
        { text = "I'll hear a happier one another time.", next = "BACK" },
      },
    },
    x4_sen2 = {
      lines = {
        { id = "x4_sen2_1", text = "The trolls say he saw it in a vision, and that he told Thrall to lead his people to a land of their own even as the knives came. I tell it that way because it is better, and because no one living was in that cage to correct me." },
      },
      choices = {
        { text = "Then it's half invention.", next = "BACK", reply = "Half, perhaps. The other half is why the Darkspear followed a stranger across the sea." },
        { text = "The trolls deserve that tale told well.", next = "BACK", reply = "I try. Vol'jin heard it once and did not object, which I count as a review.", fx = { affinity = 1 } },
      },
    },
    x4_me = {
      lines = {
        { id = "x4_me_1", text = "Ah, a daring request, friend! I should need to know you better first, but every tale begins somewhere. Tell me, what would you want the crowd to remember about you when you are gone?" },
      },
      choices = {
        { text = "That I never ran from a fight.", next = "x4_me2", fx = { trait = { brave = 1 } } },
        { text = "That I made them laugh.", next = "x4_me2", fx = { trait = { witty = 1 } } },
        { text = "Nothing. I'd rather be forgotten.", next = "x4_me2", fx = { trait = { reserved = 1 } } },
      },
    },
    x4_me2 = {
      lines = {
        { id = "x4_me2_1", text = "Noted, and committed to memory, which in my case is a sturdier vault than flesh. The best tales are not about the hero's wishes, of course, but about the moment those wishes failed, so do try to fail somewhere interesting." },
      },
      choices = {
        { text = "I'll do my best to fail grandly.", next = "BACK", reply = "That is all an audience asks. Well, that and a little blood." },
        { text = "You're a strange sort of friend.", next = "BACK", reply = "I am dead and a performer, friend. Strange is the least of it." },
      },
    },
    w2city = {
      lines = { { id = "w2ct_default", text = "Gladly. When the young Warchief first stood in that canyon, he did not name the city for himself, as a human king would. He named it for his old master, Orgrim Doomhammer, who died freeing him, so that every orc who says the city's name says a dead friend's name too." } },
      choices = {
        { text = "Is that tale true?", next = "w2city2" },
        { text = "A grim thing, naming a city for the dead.", next = "BACK", reply = "Grim, perhaps, but I am dead myself, and I find it a comfort." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w2city2 = {
      lines = { { id = "w2ct2_default", text = "True enough that the orcs never correct me, friend. And grim, perhaps, but I am dead myself, and I find it a comfort: a city that speaks a dead man's name every day has not forgotten that the dead were once loved." } },
      choices = { { text = "A good tale, well told.", next = "BACK" }, { text = "I had something else on my mind.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", text = "The Midsummer Fire Festival, friend, when every city lights its great flame against the dark. And I am here to tell the tales that go with it, the bolder the better." },
        { id = "h_at_orgrimmar", when = { zone = "Orgrimmar" }, text = "The fire throws shadows on these canyon walls big enough to do an orcish hero justice. Shall we have a tale?" },
        { id = "h_at_undercity", when = { zone = "Undercity" }, text = "Where better for an old ghost story than the ruins above the Undercity? Come close to the Midsummer fire and I'll begin." },
        { id = "h_at_thunder", when = { zone = "Thunder Bluff" }, text = "A voice carries wonderfully from one rise to the next. I must find a Midsummer tale fit for the ears of every calf in Thunder Bluff." },
      },
      again = {
        { id = "h_again", text = "Another question? I live for them. Well, in a manner of speaking." },
        { id = "h_again2", text = "Lean in close. The fire crackles loud tonight." },
      },
      choices = {
        { text = "What does a fire festival mean to the Forsaken?", next = "forsaken" },
        { text = "Tell me a tale, then.", next = "tale" },
        { text = "I hear the Alliance cities have flames too.", next = "flames" },
        { text = "I'm Forsaken too. The fire troubles me.", next = "fear", when = { race = "Scourge" } },
        { text = "Who were you, before you died?", next = "y_life" },
        { text = "Do the orcs like your tales?", next = "y_orcs" },
        { text = "Tell me how Orgrimmar got its name.", next = "w2city" },
        { text = "Tell me a tale of the Darkspear.", next = "x4_sen" },
        { text = "What tale would you tell of me?", next = "x4_me" },
        { text = "Some other time.", next = "END" },
      },
    },
    forsaken = {
      lines = { { id = "fs_default", text = "Death took a great deal from me, friend, but I see no reason it should take summers too. I remember them. The Horde lights its fires, and the Forsaken stand among them as allies." } },
      choices = { { text = "A fair answer. Something else.", next = "BACK" } },
    },
    tale = {
      lines = { { id = "t_default", text = "Here is a short one. Once a frost lord came down from the north to snuff the summer fires, and the people beat him back with nothing but torches and stubbornness. Every year since, they light the fires to remind him." } },
      choices = {
        { text = "Is any of that true?", next = "truth" },
        { text = "A fine tale. Something else.", next = "BACK" },
      },
    },
    truth = {
      lines = { { id = "tr_default", text = "Every good tale is true somewhere, and this one is truer than most. Ask the shamans about the lords of fire and frost, and see how quickly they stop smiling." } },
      choices = { { text = "Then I'll keep my torch lit.", next = "BACK" } },
    },
    flames = {
      lines = { { id = "fl_default", text = "Burning proudly in Stormwind, Ironforge and Darnassus. A daring Horde hero might slip in and bring a little of that flame home." } },
      choices = {
        { text = "Stealing their flame would shame them. I'll do it.", next = "BACK", reply = "Bravo! Come back with fire in your hands.", fx = { align = { honor = 1 } } },
        { text = "Let them keep their fire. It's a holiday.", next = "BACK", reply = "How generous of you. The Alliance would never return the favour.", fx = { align = { honor = -1 } } },
      },
    },
    fear = {
      lines = { { id = "fe_default", text = "It troubles us all, friend; fire was made to burn dead things. That is why I stand close to it. A tale is no good if the teller is afraid of it." } },
      choices = { { text = "I'll try to stand a little closer.", next = "BACK" } },
    },
    y_life = {
      lines = {
        { id = "y_life_d", text = "A player in a travelling troupe out of Lordaeron, friend, and not a very good one. I played the third soldier in every war play, and I died on stage a hundred times before I did it for real." },
        { id = "y_life_sc", when = { race = "Scourge" }, text = "A player in a Lordaeron troupe, as you might have been a baker or a guard. I died on stage a hundred times before the plague taught me how it is really done. You understand." },
      },
      choices = {
        { text = "What happened to the troupe?", next = "y_troupe" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    y_troupe = {
      lines = { { id = "y_troupe_d", text = "We were playing in Andorhal when the grain came in. Some of them rose with me, and some rose for the Scourge, and I have not looked for the rest. A storyteller learns which endings he can bear to know." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    y_orcs = {
      lines = { { id = "y_orcs_d", text = "They love a battle and a good death, and they hate a tale where the hero runs. I have learned to end every story with an axe, whatever it was about when it began." } },
      choices = {
        { text = "Shouldn't a tale tell the truth?", next = "y_truth2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    y_truth2 = {
      lines = { { id = "y_truth2_d", text = "A tale should be heard, friend, or it is only a dead man muttering by a fire. Still, I wonder sometimes whether I flatter them too much. What do you think a storyteller owes his audience?" } },
      choices = {
        { text = "The truth, even when it stings.", next = "BACK", reply = "By midnight my audience would be gone. But you may be right.", fx = { align = { light = 1 } } },
        { text = "Whatever keeps them by the fire.", next = "BACK", reply = "A practical soul. We'll get along famously.", fx = { align = { light = -1 } } },
      },
    },
  },
  topics = {
    midsummer = { { id = "y_tp_mid", text = "Midsummer is when the world remembers it is warm. Even the dead deserve one night of that." } },
    lordaeron = { { id = "y_tp_lord", text = "Lordaeron was a kingdom of stages and bonfires once. Now it is a stage with only one play left." } },
    _none = { { id = "tp_none", text = "I know no tale of that, friend, but give me an hour and I will make one up." } },
  },
}

-- Wonderform Operator: a Smokywood Pastures goblin running a Winter Wondervolt machine during the Feast of Winter Veil.
P:NPC {
  key = "dal_wonderform_operator", id = 15732, name = "Wonderform Operator", gender = "male",
  role = "operator", tier = "quest",
  temper = { "brisk", "salesy" }, values = { "coin", "machinery" },
  notices = { "race", "class" },
  impression = {
    first = "A goblin in a Smokywood apron tends a humming, crackling machine strung with lights.",
    third = "{name} met a Wonderform Operator and his Winter Wondervolt during the Feast of Winter Veil.",
  },
  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Hey, my favourite customer! Step right up, pal, your hair's still standing up from the last one, and it looks great, it really does." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Heh. Step right up for a zap, I guess, but don't go blaming Smokywood if your eyebrows end up somewhere else this time." },
    { id = "g_default", text = "Step right up to the Winter Wondervolt! One zap and you're a Little Helper, courtesy of Smokywood Pastures." },
    { id = "g_back", when = { metBefore = true }, text = "Back for another zap? Your hair's still standing up from the last one, pal." },
  },
  notice = {
    { id = "n_gnome", cat = "race", when = { race = "Gnome" }, text = "A gnome! Don't touch the coils, all right? Last gnome I let near it tried to improve it." },
    { id = "n_mage", cat = "class", when = { class = "MAGE" }, text = "Don't go telling the Kirin Tor about this thing, mage. It's perfectly safe, and fully licensed." },
  },
  start = "hello",
  nodes = {
    w8_worst = {
      lines = { { id = "w8_worst_a", text = "A dwarf stepped on the pad holdin' a mug of ale, pal, and the machine turned the mug into a Little Helper too, and it ran off. We found it two streets away, singin', and nobody's been able to explain the singin'." } },
      choices = {
        { text = "Did the dwarf get his ale back?", next = "w8_worst2" },
        { text = "That's not 'perfectly safe'.", next = "BACK", reply = "Perfectly safe for people, pal. Nobody said nothin' about mugs." },
        { text = "I'm an engineer. That's a field-boundary fault.", next = "w8_worst2_g", when = { profession = "Engineering" } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w8_worst2 = {
      lines = {
        { id = "w8_worst2_a", text = "Eventually, pal, and it was still full, which he said was the real miracle of the season. Smokywood had me put up a sign, No Drinks On The Pad, which nobody reads, so mostly I just shout it." },
      },
      choices = {
        { text = "No drinks on the pad. Got it.", next = "BACK" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    w8_worst2_g = {
      lines = {
        { id = "w8_worst2_eng", when = { profession = "Engineering" }, text = "Field boundary, sure, sure, that's what I wrote in the report too, pal, word for word. Don't go tellin' Smokywood you fixed it, though, 'cause then they'll want to know why I didn't." },
      },
      choices = {
        { text = "No drinks on the pad. Got it.", next = "BACK" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_default", text = "This beauty is the PX-238 Winter Wondervolt, finest holiday machine Smokywood money can buy. Step on the pad, and you'll be dressed for the season in a flash." },
        { id = "h_at_stormwind", when = { zone = "Stormwind City" }, text = "A Little Helper can slip through the Trade District crowds in half the time. Try the Wondervolt, friend!" },
        { id = "h_at_dun", when = { zone = "Dun Morogh" }, text = "Knock the snow off your boots before you step on the pad. The last spark lit up half of Dun Morogh." },
        { id = "h_at_stranglethorn", when = { zone = "Stranglethorn Vale" }, text = "If you're here for the Wondervolt, step up before the tide turns. Salt water does terrible things to the guarantee." },
        { id = "h_at_durotar", when = { zone = "Durotar" }, text = "Step up for a Winter Veil transformation, pal. Hold on to your hat when the zeppelin comes over." },
        { id = "h_at_tirisfal", when = { zone = "Tirisfal Glades" }, text = "You can see the Wondervolt flashing all the way from Brill! That's what I call advertising." },
        { id = "h_at_wetlands", when = { zone = "Wetlands" }, text = "Mind the gap between the dock and the pad. Little Helpers have shorter legs than most sailors expect." },
        { id = "h_at_tanaris", when = { zone = "Tanaris" }, text = "Only Smokywood Pastures can bring the wonders of Winter Veil to Gadgetzan. Give the sand a good shake out before you step aboard." },
      },
      again = {
        { id = "h_again", text = "The line's getting long behind you." },
        { id = "h_again2", text = "Make it quick, pal. The coils need to cool." },
      },
      choices = {
        { text = "How did you get this job?", next = "ywon_job" },
        { text = "You're a goblin too, pal? Which cartel?", next = "ywon_goblin", when = { race = "Goblin" } },
        { text = "What does the machine actually do?", next = "machine" },
        { text = "Who runs Smokywood Pastures?", next = "smokywood" },
        { text = "That thing looks dangerous.", next = "danger" },
        { text = "I'm an engineer. How is it powered?", next = "power", when = { profession = "Engineering" } },
        { text = "What's the worst thing that's happened at this machine?", next = "w8_worst" },
        { text = "Maybe later.", next = "END" },
      },
    },
    machine = {
      lines = { { id = "m_default", text = "It turns you into a Little Helper for a while, red or green, our choice not yours. Then you wear off and go back to being whatever you were." } },
      choices = {
        { text = "Who would want that?", next = "why" },
        { text = "Sounds fun. Something else.", next = "BACK" },
      },
    },
    why = {
      lines = { { id = "w_default", text = "Holiday cheer, pal! Folk like to look festive, and Smokywood likes folk walking about in our colours. Everybody wins." } },
      choices = {
        { text = "That's just walking advertising.", next = "BACK", reply = "Shh! Don't say it so loud.", fx = { align = { order = 1 } } },
        { text = "Clever marketing. I'll take a zap.", next = "BACK", reply = "Great choice! Hold still.", fx = { align = { order = -1 } } },
      },
    },
    smokywood = {
      lines = { { id = "s_default", text = "A goblin outfit that sells treats, trees and trimmings for the Winter Veil. They hire folks like me to keep the cheer flowing and the coin with it." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    danger = {
      lines = { { id = "d_default", text = "Dangerous? Nah. Hardly anybody's been turned into a sheep, and that was only the one time." } },
      choices = {
        { text = "That's not reassuring.", next = "sheep" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    sheep = {
      lines = { { id = "sh_default", text = "Fine, fine. It was a mage nearby practising polymorph, not the machine. The machine's perfectly safe, mostly." } },
      choices = { { text = "Mostly safe. Got it. Something else.", next = "BACK" } },
    },
    power = {
      lines = { { id = "p_default", text = "Trade secret, pal, but I'll say this much: it's a lot of copper coil and a little bit of something sparkly. Don't open the panel." } },
      choices = { { text = "Your secret's safe. Something else.", next = "BACK" } },
    },
    ywon_job = {
      lines = {
        { id = "yywon_job_d", text = "Answered a notice in Booty Bay, pal, Seasonal Help Wanted, No Experience Necessary, Eyebrows Optional. I figured the eyebrows bit was a joke, and I'm still waitin' for the left one to grow back, but the pay's good and the hot cider's free." },
      },
      choices = {
        { text = "Dalaran, of all places?", next = "ywon_dalaran" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    ywon_dalaran = {
      narr = "The goblin glances up at the violet towers and lowers his voice.",
      lines = {
        { id = "yywon_dalaran_d", text = "Smokywood figured a city full of mages would love a machine full of sparks, and they figured right, mostly. But the Kirin Tor keep sendin' fellas in purple robes to inspect the coils, and every time one of 'em leans in close, I get real sweaty." },
      },
      choices = {
        { text = "What are you hiding in there?", next = "ywon_hiding" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ywon_hiding = {
      lines = {
        { id = "yywon_hiding_d", text = "Hidin'? Me? Okay, okay, listen, there's a little crystal in the core that my supervisor picked up cheap from a fella in Stranglethorn. He swore it's perfectly safe, but it hums at night, and I'm startin' to think the Kirin Tor would want to know about it." },
      },
      choices = {
        { text = "Tell the Kirin Tor. Better safe than sheep.", next = "BACK", reply = "Yeah, yeah, you're right. I'll tell 'em, and Smokywood can sue me.", fx = { align = { order = 1 } } },
        { text = "Keep quiet. It's not your problem.", next = "BACK", reply = "Smart, pal! What they don't know won't polymorph 'em.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ywon_goblin = {
      lines = {
        { id = "yywon_goblin_d", text = "Smokywood Pastures, friend, which is neither Steamwheedle nor Venture, and that's the beauty of it. Seasonal work, seasonal profits, and no trade prince breathin' down my neck. Just my supervisor, who breathes louder." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },
  topics = {
    booty_bay = { { id = "tp_ybooty_bay", text = "Where I got hired, pal. Lost an eyebrow the same week." } },
    kirin_tor = { { id = "tp_ykirin_tor", text = "Fellas in purple who keep inspectin' my coils. I sweat a lot around 'em." } },
    _none = { { id = "tp_none", text = "Couldn't tell you, pal. I just work the machine." } },
  },
}

-- Human Orphan — A Warden of the Alliance
P:NPC {
  key = "event_human_orphan", id = TODO_NPC("Human Orphan"), name = "Human Orphan",
  role = "child", tier = "quest",
  impression = {
    first = "He measures the world in things worth drawing.",
    third = "{name} spoke with Human Orphan.",
  },
  greetings = {
    { id = "g_first", text = "Is it true there's a whole bank inside a tree?" },
    { id = "g_back", when = { metBefore = true }, text = "You came back! Did you see anything good on the way?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Is it true there's a whole bank inside a tree? I've saved a page just for Darnassus." },
        { id = "h_return", when = { metBefore = true }, text = "I saved you a place beside me so you can see the drawings." },
      },
      again = { { id = "h_again", text = "I can keep talking if you can." }, { id = "h_more", text = "What else do you want to know?" } },
      choices = {
        { text = "What's on the other pages?", next = "detail" },
        { text = "How about the lighthouse in Westfall?", next = "place" },
        { text = "What would you like to eat?", next = "story" },
        { text = "Where should Lady Jaina sign?", next = "closer", when = { questActive = TODO_QUEST("Jaina's Autograph") } },
        { text = "I'll see you later.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "I need a big one for the Stonewrought Dam. If I turn the book sideways, do you think it'll all fit?" } },
      choices = {
        { text = "What if it doesn't fit?", next = "more" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "They say a ghost keeps the light burning. I'd like to wave from the shore and see if he waves back." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "Strawberry ice cream, please. I'll eat it before it gets anywhere near the drawings." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "You can draw the bit with the water on your map and I'll hold it next to mine." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
        { text = "I'll see you later.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "Right at the front! If she signs underneath my name it'll look as if we wrote the book together." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
        { text = "I'll see you later.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I've never heard of that. Is it far from here?" } } },
}

-- Orcish Orphan — Down at the Docks
P:NPC {
  key = "event_orcish_orphan", id = TODO_NPC("Orcish Orphan"), name = "Orcish Orphan",
  role = "child", tier = "quest",
  impression = {
    first = "He has brought a very large sheet of paper.",
    third = "{name} spoke with Orcish Orphan.",
  },
  greetings = {
    { id = "g_first", text = "Are we going to Ratchet?" },
    { id = "g_back", when = { metBefore = true }, text = "You came back! Did you see anything good on the way?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Are we going to Ratchet? I want to stand right on the end of the dock where the ships look biggest." },
        { id = "h_return", when = { metBefore = true }, text = "I kept the paper safe while you were gone. It only got a little bent." },
      },
      again = { { id = "h_again", text = "I can keep talking if you can." }, { id = "h_more", text = "What else do you want to know?" } },
      choices = {
        { text = "Which ship would you take?", next = "detail" },
        { text = "What do you want to see at Mor'shan?", next = "place" },
        { text = "Are you afraid of the old throne room?", next = "story" },
        { text = "Is that paper for Cairne?", next = "closer", when = { questActive = TODO_QUEST("Cairne's Hoofprint") } },
        { text = "I'll see you later.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "The one with the most sails. We could put the whole orphanage aboard and come back before the matron missed us." } },
      choices = {
        { text = "Who'd be captain?", next = "more" },
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "I want to look out past the rampart into Ashenvale. The scouts say the trees grow so close the sun can't get in." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "A little. Will you walk beside me in Lordaeron, even if I say you don't have to?" } },
      choices = {
        { text = "I had another question.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "The matron, of course. She's the only one who can get everybody to bed." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
        { text = "I'll see you later.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "It's for his hoofprint. If he's as big as they say, I might have to ask him to stand on it sideways." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
        { text = "I'll see you later.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I've never heard of that. Is it far from here?" } } },
}

-- Metzen the Reindeer
P:NPC {
  key = "event_metzen_the_reindeer", id = TODO_NPC("Metzen the Reindeer"), name = "Metzen the Reindeer",
  role = "beast", tier = "service",
  nonverbal = true,
  impression = {
    first = "One sleigh bell is wrapped in straw.",
    third = "{name} paused beside Metzen the Reindeer.",
  },
  greetings = {
    { id = "g_first", text = "*Metzen raises his head at the rustle of your pack.*" },
    { id = "g_back", when = { metBefore = true }, text = "*A familiar scent draws a second look.*" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "*Metzen raises his head at the rustle of your pack. A muffled chime comes from the harness.*" },
        { id = "h_return", when = { metBefore = true }, text = "*Metzen pricks up his ears again. A small brass bell comes loose from the straw.*" },
      },
      again = { { id = "h_again", text = "*An ear twitches.*" }, { id = "h_more", text = "*The animal waits.*" } },
      choices = {
        { text = "I hold out an empty palm.", next = "detail" },
        { text = "I examine the harness.", next = "place" },
        { text = "I look up at the sky.", next = "story" },
        { text = "I give the animal some room.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "*A soft nose searches each finger. The reindeer stamps when he finds no trace of the fragrant pouch.*" } },
      choices = {
        { text = "I look again.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "*Beneath the dirt, the brass bears the mark of Smokywood Pastures. A few bright grains of reindeer dust glint in the stitching.*" } },
      choices = {
        { text = "I step back a little.", next = "BACK" },
        { text = "I give the animal some room.", next = "END" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "*Metzen follows your gaze and spreads his forelegs as though bracing to leap.*" } },
      choices = {
        { text = "I take a closer look.", next = "BACK" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "*Only the steady sound of breathing answers you.*" } } },
}

-- Winter Reveler
P:NPC {
  key = "event_winter_reveler", id = TODO_NPC("Winter Reveler"), name = "Winter Reveler",
  role = "holiday", tier = "service",
  impression = {
    first = "A sprig of mistletoe dangles from one raised hand.",
    third = "{name} spoke with Winter Reveler.",
  },
  greetings = {
    { id = "g_first", text = "Merry Winter Veil!" },
    { id = "g_back", when = { metBefore = true }, text = "Merry Winter Veil again, friend!" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Merry Winter Veil! Will you take a turn under the mistletoe or help me find a taller doorway?" },
        { id = "h_return", when = { metBefore = true }, text = "There's still a little mistletoe left. Mind your head underneath it!" },
      },
      again = { { id = "h_again", text = "Come warm your hands." }, { id = "h_more", text = "Can I tempt you to a song?" } },
      choices = {
        { text = "Why a taller doorway?", next = "detail" },
        { text = "Who brought all this holly?", next = "place" },
        { text = "Enjoy the festival!", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "The last tauren to join us carried off half the greenery on one horn. I had to run to catch up." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "We each brought a little. A room looks less bare in winter if there's something green where you hang your cloak." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "Enjoy the festival!", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "All I know is that the holly is up and the ale is good." } } },
}

-- Midsummer Celebrant
P:NPC {
  key = "event_midsummer_celebrant", id = TODO_NPC("Midsummer Celebrant"), name = "Midsummer Celebrant",
  role = "holiday", tier = "service",
  impression = {
    first = "A singed ribbon trails from a dancing wrist.",
    third = "{name} spoke with Midsummer Celebrant.",
  },
  greetings = {
    { id = "g_first", text = "Come dance while the fire's high." },
    { id = "g_back", when = { metBefore = true }, text = "It's good to see a familiar face." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Come dance while the fire's high. If you don't know the steps, keep beside me and we'll learn together." },
        { id = "h_return", when = { metBefore = true }, text = "You've come back just in time for the turn. Which way was it again?" },
      },
      again = { { id = "h_again", text = "What else did you want to ask?" }, { id = "h_more", text = "Go on, I'm listening." } },
      choices = {
        { text = "I thought you knew the steps.", next = "detail" },
        { text = "Does the fire burn all night?", next = "place" },
        { text = "I'll be going now.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "I know the bit where everybody turns. It's which way we're meant to turn that keeps escaping me." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "We take it in turns to tend it. I like the last watch when you can hear the birds over the singing." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
        { text = "I'll be going now.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I couldn't tell you, I'm afraid." } } },
}

-- Festival Flamekeeper — A Light in Dark Places
P:NPC {
  key = "event_festival_flamekeeper", id = TODO_NPC("Festival Flamekeeper"), name = "Festival Flamekeeper",
  role = "questgiver", tier = "quest",
  impression = {
    first = "Ash whitens the palms beneath the bright sleeves.",
    third = "{name} spoke with Festival Flamekeeper.",
  },
  greetings = {
    { id = "g_first", text = "Warm your hands before you go." },
    { id = "g_back", when = { metBefore = true }, text = "I remember you. Come a little closer." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Warm your hands before you go. Some of our Midsummer fires are a long way from the nearest friendly hearth." },
        { id = "h_return", when = { metBefore = true }, text = "Come warm yourself again. The roads between our fires can be very lonely." },
      },
      again = { { id = "h_again", text = "There's time yet." }, { id = "h_more", text = "What would you know?" } },
      choices = {
        { text = "How far into Kalimdor?", next = "detail" },
        { text = "What of the Eastern Kingdoms?", next = "place" },
        { text = "What keeps a flamekeeper awake?", next = "story" },
        { text = "Which fires lie in the dark?", next = "closer", when = { questActive = TODO_QUEST("A Light in Dark Places") } },
        { text = "I'll take my leave.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "From the snows of Winterspring to the floor of Un'Goro Crater. Look for our camps in Azshara and Silithus too." } },
      choices = {
        { text = "How do you carry the flame so far?", next = "more" },
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Our fires burn in the Hinterlands, the Eastern Plaguelands, the Blasted Lands and the Searing Gorge. Take water for that last road." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "The sound of a child drawing breath to blow out the fire. Every year at least one tries." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "A covered pot of embers will see you over a mountain pass. Keep a little dry kindling inside your cloak." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "Take companions to Blackrock Spire, Dire Maul, Scholomance and Stratholme. No flame there is worth a friend's life." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I have no answer to give you." } } },
}

-- Stormwind Reveler
P:NPC {
  key = "event_stormwind_reveler", id = TODO_NPC("Stormwind Reveler"), name = "Stormwind Reveler",
  role = "holiday", tier = "service",
  impression = {
    first = "A blue cloak bulges with paper rockets.",
    third = "{name} spoke with Stormwind Reveler.",
  },
  greetings = {
    { id = "g_first", text = "My brother says a rocket can climb higher than the towers of Stormwind." },
    { id = "g_back", when = { metBefore = true }, text = "Come join us again before the last rocket goes up!" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "My brother says a rocket can climb higher than the towers of Stormwind. I've brought enough to settle the matter." },
        { id = "h_return", when = { metBefore = true }, text = "You didn't happen to see how high that last one went, did you?" },
      },
      again = { { id = "h_again", text = "I can hear you between the fireworks." }, { id = "h_more", text = "There's time before the next one." } },
      choices = {
        { text = "How will you measure that?", next = "detail" },
        { text = "Which elder do you visit?", next = "place" },
        { text = "Enjoy the festival!", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "He stands on the wall and I stand below. Trouble is, he ducks at the first spark." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Hammershout, every year. I like to think the old stone fellow can hear us cheering all the way down the street." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
        { text = "Enjoy the festival!", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "You'd have better luck asking a festival herald." } } },
}

-- Thunder Bluff Reveler
P:NPC {
  key = "event_thunder_bluff_reveler", id = TODO_NPC("Thunder Bluff Reveler"), name = "Thunder Bluff Reveler",
  role = "holiday", tier = "service",
  impression = {
    first = "A painted drum rests against one knee.",
    third = "{name} spoke with Thunder Bluff Reveler.",
  },
  greetings = {
    { id = "g_first", text = "Come sit beside my drum." },
    { id = "g_back", when = { metBefore = true }, text = "Come join us again before the last rocket goes up!" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Come sit beside my drum. The old ones should hear a song from the bluffs tonight." },
        { id = "h_return", when = { metBefore = true }, text = "Come back to the drum, friend. The dancers missed a step without you." },
      },
      again = { { id = "h_again", text = "I can hear you between the fireworks." }, { id = "h_more", text = "There's time before the next one." } },
      choices = {
        { text = "Can I keep time for you?", next = "detail" },
        { text = "Whose song is it?", next = "place" },
        { text = "Enjoy the festival!", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Tap your heel twice, then let the next beat pass. That space is where the dancers lift their feet." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "My mother's mother sang it on the plains. She had a voice that could call a wandering calf home in a storm." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
        { text = "Enjoy the festival!", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "You'd have better luck asking a festival herald." } } },
}

-- Darnassus Reveler
P:NPC {
  key = "event_darnassus_reveler", id = TODO_NPC("Darnassus Reveler"), name = "Darnassus Reveler",
  role = "holiday", tier = "service",
  impression = {
    first = "Tiny silver leaves are stitched into a festival sash.",
    third = "{name} spoke with Darnassus Reveler.",
  },
  greetings = {
    { id = "g_first", text = "I have been trying to catch the reflection of a firework in this bowl." },
    { id = "g_back", when = { metBefore = true }, text = "Come join us again before the last rocket goes up!" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "I have been trying to catch the reflection of a firework in this bowl. Look closely when the next one bursts." },
        { id = "h_return", when = { metBefore = true }, text = "The water has settled. Come and watch the sky in it again." },
      },
      again = { { id = "h_again", text = "I can hear you between the fireworks." }, { id = "h_more", text = "There's time before the next one." } },
      choices = {
        { text = "What do you see?", next = "detail" },
        { text = "Is that a prayer to Elune?", next = "place" },
        { text = "Enjoy the festival!", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "For a moment each spark becomes a star and the bowl holds a whole night sky. Then someone laughs and the water shakes." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "It began as a game in the gardens of Darnassus. I think the Mother Moon welcomes laughter too." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "Enjoy the festival!", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "You'd have better luck asking a festival herald." } } },
}

-- Ironforge Reveler
P:NPC {
  key = "event_ironforge_reveler", id = TODO_NPC("Ironforge Reveler"), name = "Ironforge Reveler",
  role = "holiday", tier = "service",
  impression = {
    first = "Soot has blackened a pair of fine brass goggles.",
    third = "{name} spoke with Ironforge Reveler.",
  },
  greetings = {
    { id = "g_first", text = "A rocket ought to whistle on the way up." },
    { id = "g_back", when = { metBefore = true }, text = "Come join us again before the last rocket goes up!" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "A rocket ought to whistle on the way up. Otherwise how's a dwarf supposed to know when to look away from the ale?" },
        { id = "h_return", when = { metBefore = true }, text = "I've cleaned my goggles since ye were here last. I can almost see the moon." },
      },
      again = { { id = "h_again", text = "I can hear you between the fireworks." }, { id = "h_more", text = "There's time before the next one." } },
      choices = {
        { text = "Did you make that one?", next = "detail" },
        { text = "Have you paid your respects yet?", next = "place" },
        { text = "Enjoy the festival!", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "A gnome in Tinker Town fitted the whistle. I promised to tell her if it carried over the sound of the Great Forge." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Aye, to Elder Bronzebeard. I put the goggles in my pocket first, out of respect." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
        { text = "Enjoy the festival!", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "You'd have better luck asking a festival herald." } } },
}

-- Undercity Reveler
P:NPC {
  key = "event_undercity_reveler", id = TODO_NPC("Undercity Reveler"), name = "Undercity Reveler",
  role = "holiday", tier = "service",
  impression = {
    first = "The lantern shows through gaps between the fingers.",
    third = "{name} spoke with Undercity Reveler.",
  },
  greetings = {
    { id = "g_first", text = "I used to sit in the courtyard of Lordaeron and name the colours as they fell." },
    { id = "g_back", when = { metBefore = true }, text = "Come join us again before the last rocket goes up!" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "I used to sit in the courtyard of Lordaeron and name the colours as they fell. Would you mind telling me when the green ones come?" },
        { id = "h_return", when = { metBefore = true }, text = "Was that last flash green? I was hoping you'd come back to tell me." },
      },
      again = { { id = "h_again", text = "I can hear you between the fireworks." }, { id = "h_more", text = "There's time before the next one." } },
      choices = {
        { text = "Can you still see them?", next = "detail" },
        { text = "What did it remind you of?", next = "place" },
        { text = "Enjoy the festival!", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "I see the light well enough. The colours went with the fever, though I can still remember a very particular green." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "The first leaves on the trees outside Brill. Every spring I used to swear they'd never been so bright before." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
        { text = "Enjoy the festival!", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "You'd have better luck asking a festival herald." } } },
}

-- Orgrimmar Reveler
P:NPC {
  key = "event_orgrimmar_reveler", id = TODO_NPC("Orgrimmar Reveler"), name = "Orgrimmar Reveler",
  role = "holiday", tier = "service",
  impression = {
    first = "A little carved wolf hangs from a rocket stick.",
    third = "{name} spoke with Orgrimmar Reveler.",
  },
  greetings = {
    { id = "g_first", text = "My youngest wants the ancestors to see the wolf he carved." },
    { id = "g_back", when = { metBefore = true }, text = "Come join us again before the last rocket goes up!" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "My youngest wants the ancestors to see the wolf he carved. I told him I'd find a way to send it up." },
        { id = "h_return", when = { metBefore = true }, text = "I'm still finding shavings from that little wolf in my pockets." },
      },
      again = { { id = "h_again", text = "I can hear you between the fireworks." }, { id = "h_more", text = "There's time before the next one." } },
      choices = {
        { text = "Will it fly with that weight?", next = "detail" },
        { text = "What does the wolf mean?", next = "place" },
        { text = "Enjoy the festival!", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "I've shaved the stick down till the two ends balance. If it flies sideways, you'll know I shaved too much." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "His grandfather rode one into battle. The boy wanted him to have a mount on the long road home." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
        { text = "Enjoy the festival!", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "You'd have better luck asking a festival herald." } } },
}

-- Halloween Male Ghost
P:NPC {
  key = "event_halloween_male_ghost", id = TODO_NPC("Halloween Male Ghost"), name = "Halloween Male Ghost",
  role = "holiday", tier = "service",
  impression = {
    first = "His feet stop a handspan short of the ground.",
    third = "{name} spoke with Halloween Male Ghost.",
  },
  greetings = {
    { id = "g_first", text = "You're the third person tonight to ask how I made this costume." },
    { id = "g_back", when = { metBefore = true }, text = "Back so soon? I lose track of the hours." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "You're the third person tonight to ask how I made this costume. I rather wish I could take it off." },
        { id = "h_return", when = { metBefore = true }, text = "You came looking for me twice. At this rate I shall have to learn to haunt properly." },
      },
      again = { { id = "h_again", text = "I've time enough." }, { id = "h_more", text = "What else troubles the living?" } },
      choices = {
        { text = "Have you tried pulling at the hem?", next = "detail" },
        { text = "Do you like Hallow's End?", next = "place" },
        { text = "Farewell for now.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "It goes straight through my fingers, which ought to tell you how much luck I've had." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "It's the one night a year people come looking for me. I like to let them find me." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
        { text = "Farewell for now.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I seem to have forgotten. I do hope it stays forgotten." } } },
}

-- Halloween Female Ghost
P:NPC {
  key = "event_halloween_female_ghost", id = TODO_NPC("Halloween Female Ghost"), name = "Halloween Female Ghost",
  role = "holiday", tier = "service",
  impression = {
    first = "A pale figure casts no shadow in the candlelight.",
    third = "{name} spoke with Halloween Female Ghost.",
  },
  greetings = {
    { id = "g_first", text = "Hold your lantern a bit higher." },
    { id = "g_back", when = { metBefore = true }, text = "I remember you. Come a little closer." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Hold your lantern a bit higher. There's a face carved in that pumpkin I haven't seen in years." },
        { id = "h_return", when = { metBefore = true }, text = "There you are again. Keep your lantern out of the wind." },
      },
      again = { { id = "h_again", text = "There's time yet." }, { id = "h_more", text = "What would you know?" } },
      choices = {
        { text = "Do you recognise someone?", next = "detail" },
        { text = "Who put it there?", next = "place" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "The mouth turns up at one corner just like my sister's did when she knew a secret." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "A child with a spoon, by the look of it. I wish I could tell her how well she did." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I have no answer to give you." } } },
}

-- Kwee Q. Peddlefeet — Gift Giving
P:NPC {
  key = "event_kwee_q_peddlefeet", id = TODO_NPC("Kwee Q. Peddlefeet"), name = "Kwee Q. Peddlefeet",
  role = "questgiver", tier = "quest",
  impression = {
    first = "His wings beat faster at the sight of a parcel.",
    third = "{name} spoke with Kwee Q. Peddlefeet.",
  },
  greetings = {
    { id = "g_first", text = "Got a gift collection for your favourite leader, pal?" },
    { id = "g_back", when = { metBefore = true }, text = "Back for a better price, friend?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Got a gift collection for your favourite leader, pal? Keep it tied up till I get the tally straight." },
        { id = "h_return", when = { metBefore = true }, text = "If you're here to check my figures, pal, you're welcome to start on this pile." },
      },
      again = { { id = "h_again", text = "Go ahead, the first question's free." }, { id = "h_more", text = "I'm listening, pal." } },
      choices = {
        { text = "What are you counting?", next = "detail" },
        { text = "How do you get around so quickly?", next = "place" },
        { text = "Does a bigger parcel help?", next = "story" },
        { text = "Can you tell me who's ahead?", next = "closer", when = { questActive = TODO_QUEST("Gift Giving") } },
        { text = "Good luck with business.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Gifts by the bundle, one leader at a time. Loose ribbons don't count, no matter how pretty you tie 'em." } },
      choices = {
        { text = "Who gets the credit?", next = "more" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Wings are a fine investment when half your customers live up stairs and the other half live under 'em." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "Only if it's full. Somebody tried to give me a box of air and charge me for the box." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "The leader you brought it for. I get the pleasure of explaining the figures to everybody else." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
        { text = "Good luck with business.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "Ask me again when I've got both feet on the ground and a finger on the right column." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
        { text = "Good luck with business.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "That information would cost me more than I could charge you." } } },
}

-- Mounted Reindeer
P:NPC {
  key = "event_mounted_reindeer", id = TODO_NPC("Mounted Reindeer"), name = "Mounted Reindeer",
  role = "beast", tier = "service",
  nonverbal = true,
  impression = {
    first = "The harness jingles at every breath.",
    third = "{name} paused beside Mounted Reindeer.",
  },
  greetings = {
    { id = "g_first", text = "*The reindeer shifts under the saddle and stamps once.*" },
    { id = "g_back", when = { metBefore = true }, text = "*A familiar scent draws a second look.*" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "*The reindeer shifts under the saddle and stamps once. A curl of frosty breath hangs in the air.*" },
        { id = "h_return", when = { metBefore = true }, text = "*The little bells sound again as the reindeer lifts its head.*" },
      },
      again = { { id = "h_again", text = "*An ear twitches.*" }, { id = "h_more", text = "*The animal waits.*" } },
      choices = {
        { text = "I look at the reins.", next = "detail" },
        { text = "I touch the saddle blanket.", next = "place" },
        { text = "I give the animal some room.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "*A line of little brass bells runs all the way to the bit. The smallest one has a bright red bow.*" } },
      choices = {
        { text = "I step back a little.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "*Warmth comes through the thick winter wool. A few glittering grains cling to your fingertips.*" } },
      choices = {
        { text = "I take a closer look.", next = "BACK" },
        { text = "I give the animal some room.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "*Only the steady sound of breathing answers you.*" } } },
}

-- Father Winter's Helper
P:NPC {
  key = "event_father_winters_helper", id = TODO_NPC("Father Winter's Helper"), name = "Father Winter's Helper",
  role = "helper", tier = "service",
  impression = {
    first = "A green cap droops over one bright eye.",
    third = "{name} spoke with Father Winter's Helper.",
  },
  greetings = {
    { id = "g_first", text = "If you're opening presents, let me have the ribbons." },
    { id = "g_back", when = { metBefore = true }, text = "You came back! Did you see anything good on the way?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "If you're opening presents, let me have the ribbons. We're always short of the long ones by the end of Winter Veil." },
        { id = "h_return", when = { metBefore = true }, narr = "A green cap droops over one bright eye.", text = "You came back! Did you see anything good on the way?" },
      },
      again = { { id = "h_again", text = "I can keep talking if you can." }, { id = "h_more", text = "What else do you want to know?" } },
      choices = {
        { text = "What do you make with them?", next = "detail" },
        { text = "Who made your green suit?", next = "place" },
        { text = "I'll see you later.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "I tie one round each stack of boxes so the sleigh can take a corner without losing a single doll." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "A tailor with very good eyes. Look at the pockets, even the little one has a button." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
        { text = "I'll see you later.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I've never heard of that. Is it far from here?" } } },
}

-- Winter's Little Helper
P:NPC {
  key = "event_winters_little_helper", id = TODO_NPC("Winter's Little Helper"), name = "Winter's Little Helper",
  role = "helper", tier = "service",
  impression = {
    first = "A red sleeve conceals a coil of string.",
    third = "{name} spoke with Winter's Little Helper.",
  },
  greetings = {
    { id = "g_first", text = "Hold one end for me, will you?" },
    { id = "g_back", when = { metBefore = true }, text = "You came back! Did you see anything good on the way?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Hold one end for me, will you? I can wrap a parcel twice my height with a little help." },
        { id = "h_return", when = { metBefore = true }, narr = "A red sleeve conceals a coil of string.", text = "You came back! Did you see anything good on the way?" },
      },
      again = { { id = "h_again", text = "I can keep talking if you can." }, { id = "h_more", text = "What else do you want to know?" } },
      choices = {
        { text = "What takes the longest to wrap?", next = "detail" },
        { text = "How do you tell the parcels apart?", next = "place" },
        { text = "I'll see you later.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "A rocking horse. Every time you get the paper folded the silly creature rolls the other way." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "I put an extra curl in the ribbon on anything that rattles. Those go on top." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "I'll see you later.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I've never heard of that. Is it far from here?" } } },
}

-- Winter Reindeer
P:NPC {
  key = "event_winter_reindeer", id = TODO_NPC("Winter Reindeer"), name = "Winter Reindeer",
  role = "beast", tier = "service",
  nonverbal = true,
  impression = {
    first = "A bell hangs almost low enough to graze the snow.",
    third = "{name} paused beside Winter Reindeer.",
  },
  greetings = {
    { id = "g_first", text = "*The little reindeer trots in a tight circle, stopping each time the bell goes quiet.*" },
    { id = "g_back", when = { metBefore = true }, text = "*A familiar scent draws a second look.*" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "*The little reindeer trots in a tight circle, stopping each time the bell goes quiet.*" },
        { id = "h_return", when = { metBefore = true }, text = "*The little bell jingles faster as the reindeer comes to meet you.*" },
      },
      again = { { id = "h_again", text = "*An ear twitches.*" }, { id = "h_more", text = "*The animal waits.*" } },
      choices = {
        { text = "I give the bell a gentle tap.", next = "detail" },
        { text = "I look at the hoofprints.", next = "place" },
        { text = "I give the animal some room.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "*Both ears rise together. The animal tries a delighted little leap and sets the bell ringing again.*" } },
      choices = {
        { text = "I take a closer look.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "*Two neat rows of pointed tracks double back and cross in a pattern like the lacing of a winter boot.*" } },
      choices = {
        { text = "I turn my attention elsewhere.", next = "BACK" },
        { text = "I give the animal some room.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "*Only the steady sound of breathing answers you.*" } } },
}

-- Tiny Snowman
P:NPC {
  key = "event_tiny_snowman", id = TODO_NPC("Tiny Snowman"), name = "Tiny Snowman",
  role = "quiet", tier = "service",
  nonverbal = true,
  impression = {
    first = "A crooked smile of coal shines in the cold.",
    third = "{name} paused beside Tiny Snowman.",
  },
  greetings = {
    { id = "g_first", text = "*The tiny snowman stands exactly where it was built.*" },
    { id = "g_back", when = { metBefore = true }, text = "*You recognise the markings.*" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "*The tiny snowman stands exactly where it was built. A flurry settles on the brim of its hat.*" },
        { id = "h_return", when = { metBefore = true }, text = "*A fresh dusting of snow has given the little fellow a pair of eyebrows.*" },
      },
      again = { { id = "h_again", text = "*You draw back for a better view.*" }, { id = "h_more", text = "*There is more to see.*" } },
      choices = {
        { text = "I straighten the hat.", next = "detail" },
        { text = "I step back and admire my work.", next = "place" },
        { text = "I step away.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "*Snow trickles down the round face and comes to rest on the tip of the carrot nose.*" } },
      choices = {
        { text = "I take a closer look.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "*A twig arm sticks up at just the right angle to wave goodbye. It stays there as you move away.*" } },
      choices = {
        { text = "I turn my attention elsewhere.", next = "BACK" },
        { text = "I step away.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "*Nothing here sheds light on that.*" } } },
}
