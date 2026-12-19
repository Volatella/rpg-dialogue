-- Arathi, the folk a roster scan found missing: Refuge Pointe's leather supplier, the apothecary at Go'Shek
-- Farm, the three caretakers of Trollbane's tomb, two more Blackwater hands at Faldir's Cove, Stromgarde's
-- reagent seller and cavalry lieutenant, and Genavie Callow (Undercity), whose grudge lies in Arathi.
-- Voice: bibles/missed.md
local P = RPGDialogueAPI:Pack("rpgd.arathi")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Apothecary Jorell: Royal Apothecary Society, working at Go'Shek Farm.
P:NPC {
  key = "ar_apothecary_jorell", id = TODO_NPC("Apothecary Jorell"), name = "Apothecary Jorell", gender = "male",
  bible = "bibles/missed.md", role = "scholar", tier = "service",
  communities = { "goshek_watch" }, temper = { "cold", "absorbed" }, values = { "knowledge", "loyal" },
  notices = { "race", "craft" },
  impression = {
    first = "Apothecary Jorell has turned a farmhouse at Go'Shek Farm into a workroom, and he hardly looked up from his notes. He sends a courier to Tarren Mill at intervals, and he would not say what the courier carries.",
    third = "{name} met Apothecary Jorell of the Royal Apothecary Society, at work on something at Go'Shek Farm.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, you. You have proven yourself useful, which is more than I can say for the livestock. Come, but touch nothing." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Stand by the door, and do not breathe near the samples." },
    { id = "g_default", text = "Do not touch the table, and do not breathe on the flasks. Now, what is it that could not wait?" },
    { id = "g_back", when = { metBefore = true }, text = "Your boots smell of the road. I trust you have washed since you were last near my samples." },
  },
  notice = {
    { id = "n_forsaken", cat = "race", when = { race = "Scourge" },
      text = "One of the Dark Lady's own, at least. You may stand closer than the others, since you have less to lose by it." },
    { id = "n_living", cat = "race", when = { race = { "Orc", "Troll", "Tauren" } },
      text = "You are warm, and you perspire, and both are contaminants. Kindly stay by the door." },
    { id = "n_alch", cat = "craft", when = { profession = "Alchemy" },
      text = "An alchemist, are you? Then you will understand why I do not explain my work to passers-by." },
  },
  start = "hello",
  nodes = {
    w2_stock = {
      lines = {
        { id = "w2_stock_l", text = "The humans left pigs, a few goats and a great many rats, and each serves the work in its way. The pigs are closest to the living in their organs. The rats are closest to the living in their opinions." },
      },
      choices = {
        { text = "You test your solutions on the pigs?", next = "w2_stock2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    w2_stock2 = {
      lines = {
        { id = "w2_stock2_l", text = "On the pigs, and the results go to Tarren Mill in a sealed case. I will not say more, for Apothecary Lydon has asked me to be discreet, and discretion is the only virtue the Society still pays for." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    w2_help = {
      lines = {
        { id = "w2_help_l", text = "Two deathguards who stand at the gate and do not speak, and a courier who speaks too much. I asked for an assistant with steady hands, and they sent me a ghoul. It eats the samples." },
      },
      choices = {
        { text = "You won't ask again?", next = "w2_help2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w2_help2 = {
      lines = {
        { id = "w2_help2_l", text = "Draw your own conclusions; I will only lay out the facts. The Society reads every request, and those who ask for too much are remembered. I would rather work alone on a quiet farm than be remembered in the Undercity." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ybefore = {
      lines = {
        { id = "yarapothecaryjorell1", text = "A physician in Stratholme, with a practice on the market square and a wife who disliked the smell of my hands. I treated fevers, broken bones and the vanity of lords. The grain killed my patients first, and then me." },
      },
      choices = {
        { text = "Do you remember your wife?", next = "ywife" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    ywife = {
      lines = {
        { id = "yarapothecaryjorell2", text = "Her face, no. Her voice, yes, telling me to wash before supper. I find I wash my hands far more often now, and there is no supper. Make of that what you will." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    yrefuge = {
      lines = {
        { id = "yarapothecaryjorell3", text = "Commander Amaren sends scouts to watch this farm. One of them, a woman, sat in the grass for two days counting my couriers. I could have had her killed. I let her count. A dead scout only brings a living army." },
      },
      choices = {
        { text = "Should you have killed her?", next = "ykill" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    ykill = {
      lines = {
        { id = "yarapothecaryjorell4", text = "The Society would say yes. Varimathras would say yes, and enjoy saying it. I find I have no taste for it, which is a weakness the Society does not tolerate. What would you have done?" },
      },
      choices = {
        { text = "Kill her. The work must stay secret.", next = "BACK", reply = "That is the Society's answer, and probably the correct one. I will consider it.", fx = { align = { light = -1 } } },
        { text = "Spare her. Not every life is an obstacle.", next = "BACK", reply = "A sentimental view. Perhaps the only one I have left.", fx = { align = { light = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "I am Apothecary Jorell, of the Royal Apothecary Society. The farm supplies what my work requires, which is quiet, livestock, and a great distance from anyone who would ask questions." } },
      again = {
        { id = "h_again", text = "Yes? My solutions are cooling while you think." },
        { id = "h_again2", text = "Keep it short. The vials are cooling, and so, I am told, is my temper." },
      },
      choices = {
        { text = "What are you working on?", next = "work" },
        { text = "What brought you to a farm in Arathi?", next = "farm" },
        { text = "Your courier rides to Tarren Mill.", next = "courier" },
        { text = "What were you, before the plague?", next = "ybefore" },
        { text = "Do you trust the humans at Refuge Pointe to stay away?", next = "yrefuge" },
        { text = "Will the plague truly spare us?", next = "BACK", when = { race = "Scourge" }, reply = "Such is the intent, and the Dark Lady's command. Intent and outcome are not always on speaking terms, so I test, and test again." },
        { text = "What do you make of the livestock here?", next = "w2_stock" },
        { text = "Does the Society send you help?", next = "w2_help" },
        { text = "I'll leave you to it.", next = "END" },
      },
    },
    work = {
      lines = { { id = "w_default", text = "A refinement, let us say, of the Society's great undertaking. The Dark Lady has asked for a plague of our own making, and each of us contributes what he can.", fx = { learn = { "new_plague" } } } },
      choices = {
        { text = "A plague meant for whom?", next = "whom" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    whom = {
      lines = { { id = "wh_default", text = "For the Scourge that made us, and for anyone else who would see the Forsaken put back in the ground. I find the list grows longer the more I consider it, and that does not trouble me." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    farm = {
      lines = { { id = "f_default", text = "The humans who worked this land left their animals behind, and animals are honest subjects, for they do not pretend to feel better than they do. Hammerfall's orcs keep the Alliance looking the other way." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    courier = {
      lines = { { id = "c_default", text = "You are observant, which is not always healthy. My notes and samples go to Apothecary Lydon in Tarren Mill, who is competent, and I use that word of very few." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
  },
  topics = {
    stratholme = { { id = "yarapothecaryjorell5", text = "I practised medicine there. The grain killed my patients first." } },
    lydon = { { id = "yarapothecaryjorell6", text = "Apothecary Lydon, in Tarren Mill. He receives my notes and thinks himself my superior." } },
    background = { { id = "tp_bg", text = "In Lordaeron, I practised as a physician. The work is much the same, with the purpose reversed." } },
    new_plague = { { id = "tp_np", text = "The Society's work, and not a subject for idle talk. You will know it when it is ready." } },
    _none = { { id = "tp_none", text = "That is outside my field, and so it is of no interest to me. Good day." } },
  },
}

-- Caretaker Alaric: one of three who keep Trollbane's tomb in the crypt of Stromgarde.
P:NPC {
  key = "ar_caretaker_alaric", id = TODO_NPC("Caretaker Alaric"), name = "Caretaker Alaric", gender = "male",
  bible = "bibles/missed.md", role = "guard", tier = "service",
  communities = { "stromgarde" }, temper = { "grave", "stern" }, values = { "dutiful", "loyal" },
  notices = { "class", "race" },
  impression = {
    first = "Caretaker Alaric stands watch in the crypt of Stromgarde, before the tomb of Thoras Trollbane and the sword laid with him. He is the eldest of three caretakers, and he speaks as though the dead king could hear.",
    third = "{name} met Caretaker Alaric, the senior keeper of Trollbane's tomb in Stromgarde.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return to the crypt, and with proper respect. Lord Trollbane is honoured by such visitors." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Pay your respects quickly, and then leave this hallowed place." },
    { id = "g_default", text = "Lower your voice, {class}. You stand in the resting place of a king of Stromgarde, and we keep silence here." },
    { id = "g_back", when = { metBefore = true }, text = "You return to the crypt. Pay your respects if you will, and touch nothing." },
  },
  notice = {
    { id = "n_paladin", cat = "class", when = { class = "PALADIN" },
      text = "A knight of the Light is welcome here. Lord Trollbane stood with Lothar and Uther in the war, and he would have been glad of you." },
    { id = "n_human", cat = "race", when = { race = "Human" },
      text = "You have the blood of Arathor in you, as all our people do. This is where it began, and you should see it once." },
  },
  start = "hello",
  nodes = {
    w2_prayer = {
      lines = {
        { id = "w2_prayer_l", text = "The old prayers of Arathor, the ones the priests said over Thoradin himself. They ask the Light to keep the dead and the land both, for the men of Stromgarde never thought of one without the other." },
      },
      choices = {
        { text = "Does the Light answer down here?", next = "w2_prayer2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w2_prayer2 = {
      lines = {
        { id = "w2_prayer2_l", text = "The candles have never gone out while I watched, though the wind finds its way through every crack in this city. I do not call that proof. I call it company, and I am grateful for it." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    w2_blade = {
      lines = {
        { id = "w2_blade_l", text = "Thoras carried it in every war of his life, and he asked to be buried with it. His son Galen thought the city needed it more than the dead did, and they quarrelled over the grave." },
      },
      choices = {
        { text = "Who won the quarrel?", next = "w2_blade2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    w2_blade2 = {
      lines = {
        { id = "w2_blade2_l", text = "The dead, for once. The priests sealed it in with him, and Galen left for Refuge Pointe without it. I think he regrets it on the bad nights, and I think his father would have told him he was right to leave it." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ykeep = {
      lines = {
        { id = "yarcaretakeralaric1", text = "My father kept it before me, and his father before him. Our family has tended the dead of House Trollbane for six generations. I was meant to be a scribe, but the Second War took my brothers, and so the keys came to me." },
      },
      choices = {
        { text = "The old laws of Stromgarde must be kept, even in ruin.", next = "BACK", reply = "Well said. A kingdom lives in its laws, long after its walls have fallen.", fx = { align = { order = 1 } } }, -- dp_stance
        { text = "Stromgarde has fallen. Its old laws mean nothing now.", next = "BACK", reply = "You understand nothing of loyalty, and I will thank you to leave this tomb.", fx = { align = { order = -1 } } }, -- dp_stance
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ygalen = {
      lines = {
        { id = "yarcaretakeralaric2", text = "That he would come down here, once, and kneel before his father. He has not, not since the burial. Some say he fears the ghost, and some say he fears his own failure. I do not know which." },
      },
      choices = {
        { text = "Should he come?", next = "ycome" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    ycome = {
      lines = {
        { id = "yarcaretakeralaric3", text = "I have thought of writing to him, but Nevlin says a caretaker has no place lecturing a prince. Weston says the dead deserve their sons. I am caught between them." },
      },
      choices = {
        { text = "Nevlin is right. It's not your place to lecture.", next = "BACK", reply = "Aye. I will keep my silence, and keep the candles lit for him.", fx = { align = { order = 1 } } },
        { text = "Write to him. The king deserves his son.", next = "BACK", reply = "I will. If he is angry, I will bear it.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    yhistory = {
      lines = {
        { id = "yarcaretakeralaric4", text = "Thoradin united the tribes of men against the Amani nearly three thousand years ago, and built Strom where these ruins stand. Every king since has drawn his blood from that line. Lord Thoras was the last to rule from here." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "I am Alaric, caretaker of this crypt. Nevlin, Weston and I keep the tomb of Thoras Trollbane, and the blade Trol'kalar that lies with him, and we shall keep them while one of us draws breath." } },
      again = {
        { id = "h_again", text = "What more would you know? Speak softly; the stone carries every word to him." },
        { id = "h_again2", text = "One more question, {class}, and then leave him his peace." },
      },
      choices = {
        { text = "Who was Thoras Trollbane?", next = "thoras" },
        { text = "Tell me of the sword.", next = "sword" },
        { text = "Three men seems a thin guard for a king.", next = "guard" },
        { text = "How did you come to keep the crypt?", next = "ykeep" },
        { text = "What would you have of Prince Galen?", next = "ygalen" },
        { text = "I'll pay my respects to the king.", next = "BACK", when = { race = "Human" }, reply = "Kneel there, by the steps, and say his name. Thoras Trollbane. He would have been glad to hear it from one of his own people." },
        { text = "Tell me of Stromgarde's history.", next = "yhistory" },
        { text = "What prayers do you say over the king?", next = "w2_prayer" },
        { text = "How did Trol'kalar come to lie here?", next = "w2_blade" },
        { text = "I'll leave him his peace.", next = "END" },
      },
    },
    thoras = {
      lines = { { id = "t_default", text = "The lord of Stromgarde, and the staunchest ally the old Alliance ever had. He held these highlands against the Horde in the Second War, and he lived to see his city fall to thieves and ogres afterward, which was the crueller wound." } },
      choices = {
        { text = "How did he die?", next = "death" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    death = {
      lines = { { id = "d_default", text = "By an assassin's hand, and the whole truth of it is not known to me. Prince Galen leads what remains of us now, and it is not a caretaker's place to say more than that." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    sword = {
      lines = { { id = "s_default", text = "Trol'kalar, which in the old tongue means the slayer of trolls. The house of Trollbane carried it against the Amani in the first days of Arathor, and the tomb is sealed so that no hand takes it up unworthily." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    guard = {
      lines = { { id = "g_default2", text = "It is what Stromgarde can spare, with the Syndicate in the streets above and the Boulderfist at the walls. We are few, but none has passed us yet, and I do not intend that you shall see the day one does." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
  },
  topics = {
    galen = { { id = "yarcaretakeralaric5", text = "The prince. He leads from Refuge Pointe, and he does not come here." } },
    thoradin = { { id = "yarcaretakeralaric6", text = "The first king of Arathor. All of us descend from him, one way or another." } },
    background = { { id = "tp_bg", text = "I have kept this crypt since before the city fell, and I shall keep it after." } },
    syndicate = { { id = "tp_sy", text = "Thieves with noble names, squatting in a king's city. They have not dared the crypt." } },
    _none = { { id = "tp_none", text = "That is a matter for the living, and I tend the dead. Ask above." } },
  },
}

-- Caretaker Nevlin: the second keeper of Trollbane's tomb.
P:NPC {
  key = "ar_caretaker_nevlin", id = TODO_NPC("Caretaker Nevlin"), name = "Caretaker Nevlin", gender = "male",
  bible = "bibles/missed.md", role = "guard", tier = "service",
  communities = { "stromgarde" }, temper = { "wary", "blunt" }, values = { "dutiful" },
  notices = { "class" },
  impression = {
    first = "Caretaker Nevlin keeps the tomb of Thoras Trollbane with two others, and he watched my hands the whole time I was in the crypt. He seems to expect thieves, and to be a little disappointed each time a visitor is honest.",
    third = "{name} met Caretaker Nevlin, the wariest of the keepers of Trollbane's tomb.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, the visitor with honest hands; the candlesticks were all there after your last visit. I'll grant you that much trust." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Hands where I can see them, and I'll be counting the candlesticks again." },
    { id = "g_default", text = "That's far enough. Keep your hands where I can see them, and tell me what brings you down here." },
    { id = "g_back", when = { metBefore = true }, text = "You again. I counted the candlesticks after you left, and you may thank your luck they were all there." },
  },
  notice = {
    { id = "n_rogue", cat = "class", when = { class = "ROGUE" },
      text = "I know your trade by the way you walk. The Syndicate has sent better thieves than you down these stairs, and they are buried cheaper than the king." },
    { id = "n_warrior", cat = "class", when = { class = { "WARRIOR", "PALADIN" } },
      text = "A fighter, at least, and not a skulker. There's honest work killing Syndicate in the streets above, if you want it." },
  },
  start = "hello",
  nodes = {
    w2_nights = {
      lines = {
        { id = "w2_nights_l", text = "Count the steps. There are forty-one from the crypt door to the street, and I know every one in the dark. If a stranger's on the stair, I'll hear him put his foot on the wrong stone." },
      },
      choices = {
        { text = "The wrong stone?", next = "w2_nights2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    w2_nights2 = {
      lines = {
        { id = "w2_nights2_l", text = "The twelfth one rocks, and it's been rocking since I was a pikeman. Alaric wants it mended and I won't let him. It's the best guard in this crypt, and it doesn't need to sleep." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w2_missing = {
      lines = {
        { id = "w2_missing_l", text = "Go after it. I'd not stop to tell Alaric, and I'd not stop at the city walls, either. A blade like that only goes one of three places: the Syndicate, the trolls or a fence in Booty Bay." },
      },
      choices = {
        { text = "And if it went to the trolls?", next = "w2_missing2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    w2_missing2 = {
      lines = {
        { id = "w2_missing2_l", text = "Then I'd die in the hills, and gladly, and Weston would have to do the watching. That's the only thing that frightens me about it, if I'm honest, because the boy trusts everyone." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    ywatch = {
      lines = {
        { id = "ybarcaretakernevlin1", text = "The night the keep fell. We heard the screaming through the stone, and Alaric wanted to go up and help. I held the door shut against him, because the king's tomb was our charge. I still hear it some nights." },
        { id = "ybarcaretakernevlin2", when = { class = { "WARRIOR", "PALADIN" } }, text = "You'll know that kind of watch, I'd guess. The kind where your duty and your heart pull opposite ways." },
      },
      choices = {
        { text = "A tomb guard should never let his watch waver, not for a moment.", next = "BACK", reply = "Aye. I sleep with one eye open these days, and the sword never far.", fx = { align = { order = 1 } } }, -- dp_stance
        { text = "Sell the sword before the thieves take it anyway.", next = "BACK", reply = "Say that again, and you'll leave this crypt with fewer teeth than you came with.", fx = { align = { order = -1 } } }, -- dp_stance
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ysoldier = {
      lines = {
        { id = "yarcaretakernevlin1", text = "Pikeman in the Stromic line, at the walls when the Horde came in the Second War. We held, and the king rode out at the head of the cavalry and broke them in the valley. Best day of my life, and I lost two friends in it." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ytried = {
      lines = {
        { id = "yarcaretakernevlin2", text = "Twice. The first time, a lad with a crowbar who ran when I lit the lamp. The second time, three men with masks and good boots. Only one went back up the stairs, and he didn't go back up whole." },
      },
      choices = {
        { text = "You killed them?", next = "ykilled" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    ykilled = {
      lines = {
        { id = "yarcaretakernevlin3", text = "Every one, and I'd do it again. Alaric says I should have let them surrender and handed them to Refuge Pointe. Maybe so. What would you have done?" },
      },
      choices = {
        { text = "Handed them over. Let the law judge them.", next = "BACK", reply = "Law. Aye, that's what Alaric said. I'll try it next time, if there is one.", fx = { align = { order = 1 } } },
        { text = "Done the same. Thieves in a king's tomb get no mercy.", next = "BACK", reply = "I told Alaric the same. He prayed for them anyway, the soft old fool.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "Nevlin, caretaker. Alaric does the reverence and Weston does the sweeping, and I do the watching, because there's a sword in that tomb that every thief in Arathi would like to sell." } },
      again = {
        { id = "h_again", text = "Well? What else? Out with it, and keep your hands where I can see them." },
        { id = "h_again2", text = "Hold your hands still while we talk." },
      },
      choices = {
        { text = "Who would steal from a king's tomb?", next = "thieves" },
        { text = "How is the tomb protected?", next = "sealed" },
        { text = "You don't trust anyone, do you?", next = "trust" },
        { text = "What did you do as a soldier?", next = "ysoldier" },
        { text = "Have the Syndicate ever tried the crypt?", next = "ytried" },
        { text = "I'm no thief. Not here.", next = "BACK", when = { class = "ROGUE" }, reply = "Not here, you say. That's the most honest thing a rogue's ever said to me. Stay honest, and stay out." },
        { text = "What's the worst watch you've stood?", next = "ywatch" },
        { text = "What do you do on the long nights?", next = "w2_nights" },
        { text = "What would you do if Trol'kalar went missing?", next = "w2_missing" },
        { text = "I'll go, and take nothing.", next = "END" },
      },
    },
    thieves = {
      lines = { { id = "t_default", text = "The Syndicate, for a start, since they hold half the city over our heads and would love a relic to bargain with. And the trolls of the highlands have hated that blade for longer than there has been a Stromgarde.", fx = { learn = { "syndicate" } } } },
      choices = {
        { text = "The trolls remember it that well?", next = "trolls" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    trolls = {
      lines = { { id = "tr_default", text = "It was forged to kill them, and it did so for generations. The Witherbark would give a great deal to see it broken, and I've heard the Horde's trolls feel no differently." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    sealed = {
      lines = { { id = "s_default", text = "The tomb is sealed, and the seal wants more than a crowbar to open it, which is all I'll say on the matter. Beyond that there are the three of us, and we don't sleep at the same time." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    trust = {
      lines = { { id = "tu_default", text = "I trust Alaric and Weston, and I trusted the old king. Stromgarde trusted its neighbours once, and you can see above us what that bought." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
  },
  topics = {
    alaric = { { id = "yarcaretakernevlin4", text = "He prays, I watch. We get along." } },
    weston = { { id = "yarcaretakernevlin5", text = "The boy. He sweeps, and he's kinder than either of us." } },
    background = { { id = "tp_bg", text = "Before I was a caretaker, I served Stromgarde as a soldier. It's the same duty in a quieter room." } },
    syndicate = { { id = "tp_sy", text = "Alterac's leavings, robbing a city they couldn't have taken in a fair fight." } },
    _none = { { id = "tp_none", text = "Couldn't say, and I'd not tell a stranger if I could." } },
  },
}

-- Caretaker Weston: the youngest keeper of Trollbane's tomb.
P:NPC {
  key = "ar_caretaker_weston", id = TODO_NPC("Caretaker Weston"), name = "Caretaker Weston", gender = "male",
  bible = "bibles/missed.md", role = "guard", tier = "service",
  communities = { "stromgarde" }, temper = { "gentle", "wistful" }, values = { "dutiful", "kind" },
  notices = { "class", "race" },
  impression = {
    first = "Caretaker Weston is the youngest of the three who keep Trollbane's tomb, and he trims the candles and sweeps the stone with real tenderness. He was glad of a living voice in the crypt, though he tried not to show it in front of the others.",
    third = "{name} met Caretaker Weston, the youngest keeper of Trollbane's tomb in Stromgarde.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You came back! I'm so glad, and I've swept the steps so you won't trip on the way down." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh. You're here again. I'll fetch Alaric, I suppose, since I'd rather not deal with you myself." },
    { id = "g_default", text = "Oh, a visitor! Forgive me, we see so few down here that I forget how to greet one properly." },
    { id = "g_back", when = { metBefore = true }, text = "There you are. I'm glad, though Nevlin will pretend he isn't." },
  },
  notice = {
    { id = "n_priest", cat = "class", when = { class = "PRIEST" },
      text = "Oh, you're a priest! Would you say a word over him before you go? We keep the rites as best we can, but none of us is ordained." },
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "A dwarf, in our crypt! Your masons would have something to say about our stonework, I expect, and none of it kind." },
  },
  start = "hello",
  nodes = {
    q7_pray = {
      lines = { { id = "q7_pray_l", text = "For Lord Thoras's rest, every morning, and for Prince Galen's strength every night. He prays in the old Stromic way, standing, with his hand on the stone, because he says kneeling is for kings and the kings are all asleep." } },
      choices = {
        { text = "Does he pray for anyone else?", next = "q7_pray2" },
        { text = "A faithful man. Something else.", next = "BACK" },
      },
    },
    q7_pray2 = {
      lines = { { id = "q7_pray2_l", text = "I once heard him pray for the Syndicate, for their souls, I mean, not their success. Nevlin was furious when I told him, but Alaric only said that the Light doesn't ask whose banner a man was born under before it judges him." } },
      choices = {
        { text = "Alaric sounds wiser than his years.", next = "BACK", reply = "He's very old, so that's saying a great deal. Don't tell him I said very old." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_food = {
      lines = { { id = "q7_food_l", text = "The soldiers bring bread and soup down the stairs when they change the watch, and sometimes a bit of cheese if the runner got through. Mister Walker sends a tin of ointment for our chests, too, because the damp gets into everyone's lungs down here." } },
      choices = {
        { text = "Deneb Walker, the apothecary?", next = "q7_food2" },
        { text = "Kind of them. Something else.", next = "BACK" },
      },
    },
    q7_food2 = {
      lines = { { id = "q7_food2_l", text = "Yes, him. He's never charged us a copper, and when I tried to pay him once he told me to light a candle for his runners instead. So I do, every evening, two little candles by the door, and I've never told anyone why until now." } },
      choices = {
        { text = "That's a fine way to repay him.", next = "BACK", reply = "I hope so. It's the only coin I have that he'd take." },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    w2_carve = {
      lines = {
        { id = "w2_carve_l", text = "Lord Thoras at the Battle of Grim Batol, on the left, and with King Terenas at the founding of the Alliance on the right. Alaric says the masons worked a full year, and you can see it in the beards." },
      },
      choices = {
        { text = "Who carved the small figure at the bottom?", next = "w2_carve2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w2_carve2 = {
      lines = {
        { id = "w2_carve2_l", text = "Oh, you noticed it! That's the king's hound, Gryff. Alaric says the masons put him in as a joke, and Nevlin says it's disrespectful, but I think Lord Thoras would have wanted his dog beside him." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    yfav = {
      lines = {
        { id = "ybarcaretakerweston1", text = "Lighting the lamps at dusk. The whole crypt goes gold, and the carvings on the walls seem to move. Alaric says the old kings are watching. I like to think they're pleased." },
        { id = "ybarcaretakerweston2", when = { race = "Dwarf" }, text = "Your masons would admire the carvings, I think, even if they'd grumble about the joins." },
      },
      choices = {
        { text = "Tending a king's tomb is the highest duty a man can have.", next = "BACK", reply = "Aye, I believe it, even on the long days with the wicks. Alaric would be glad to hear you say it.", fx = { align = { order = 1 } } }, -- dp_stance
        { text = "Leave the tomb to the dust. Living folk need you more.", next = "BACK", reply = "Sometimes I think so too, but Lord Trollbane deserves his rest, and I gave Alaric my word I'd keep it.", fx = { align = { order = -1 } } }, -- dp_stance
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    yleave = {
      lines = {
        { id = "yarcaretakerweston1", text = "Sometimes, when I hear the soldiers marching above us. I'd like to see Stormwind, or Ironforge, or the sea. But Alaric's old, and Nevlin's tired, and the lamps don't care how I feel about the sea. They go out all the same if I'm not there." },
      },
      choices = {
        { text = "Would they let you go?", next = "ylet" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    ylet = {
      lines = {
        { id = "yarcaretakerweston2", text = "Alaric would, I think. Nevlin says I'd be a fool to leave, and a worse fool to stay. Should I go, do you think, while I'm still young?" },
      },
      choices = {
        { text = "Stay. Your duty is here, with them.", next = "BACK", reply = "You're right. Alaric taught me every lamp in this place, and he won't last forever.", fx = { align = { honor = 1 } } },
        { text = "Go. See the world before it's too late.", next = "BACK", reply = "I might. Next spring, maybe. Don't tell Nevlin, he'll only scoff.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    ysword = {
      lines = {
        { id = "yarcaretakerweston3", text = "Only what Alaric tells me, and what I see when I dust the case. It's old and plain, not grand like the stories. But sometimes when I pass it, it feels warm, like a fire someone just left." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    yghosts = {
      lines = {
        { id = "yarcaretakerweston4", text = "Nevlin says I imagine it. But some nights I hear footsteps by the king's tomb, slow, like an old man walking. I've never seen anything. I leave a candle there now, just in case." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "I'm Weston, the junior caretaker, which means I trim the wicks and sweep the dust while Alaric prays and Nevlin glowers. It's an honour to tend Lord Trollbane, and I mean that, though the days are long." } },
      again = {
        { id = "h_again", text = "Is there anything else? I don't mind talking, truly. The candles don't say much back." },
        { id = "h_again2", text = "Please, go on." },
      },
      choices = {
        { text = "What does a caretaker do all day?", next = "day" },
        { text = "Do you ever go up into the city?", next = "city" },
        { text = "Nevlin seems a hard man to work beside.", next = "nevlin" },
        { text = "Do you ever want to leave the crypt?", next = "yleave" },
        { text = "What do you know of Trol'kalar?", next = "ysword" },
        { text = "I'll say a word over him.", next = "BACK", when = { class = "PRIEST" }, reply = "Bless you, bless you. I'll light the big candle, the one we save for feast days. He deserves it." },
        { text = "Is the crypt haunted?", next = "yghosts" },
        { text = "What's your favourite part of the job?", next = "yfav" },
        { text = "What are the carvings on the tomb?", next = "w2_carve" },
        { text = "What does Alaric pray for, down here?", next = "q7_pray" },
        { text = "Who brings you food, this far below the city?", next = "q7_food" },
        { text = "Keep the candles lit, Weston.", next = "END" },
      },
    },
    day = {
      lines = { { id = "d_default", text = "We keep the lamps burning, the stone clean and the damp out, and we stand our watches in turn. It sounds like little, I know, but a tomb that isn't tended is only a hole with a name over it." } },
      choices = {
        { text = "Did you know the king in life?", next = "king" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    king = {
      lines = { { id = "k_default", text = "I saw him ride out once, when I was a boy, with the red banners behind him. I thought then that nothing could ever happen to Stromgarde while he was in it." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    city = {
      lines = { { id = "c_default", text = "Seldom, and never far. Our soldiers hold only a corner of it now, and the rest belongs to Syndicate cut-throats and ogres, so the crypt is honestly the safest room in Stromgarde." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    nevlin = {
      lines = { { id = "n_default", text = "He's better than he sounds. He stood a double watch for me when I had a fever, and never mentioned it after, except to complain about my sweeping." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
  },
  topics = {
    sword = { { id = "yarcaretakerweston5", text = "Trol'kalar. It feels warm sometimes, like a fire someone just left." } },
    alaric = { { id = "yarcaretakerweston6", text = "He knows all the old histories. He'll tell you, if you've an hour." } },
    background = { { id = "tp_bg", text = "I grew up in Stromgarde, and I've tended the crypt since I was old enough to be trusted with it." } },
    _none = { { id = "tp_none", text = "That's beyond me. Alaric might, for he knows all the old histories." } },
  },
}

-- Deckhand Moishe: Blackwater Raider at Faldir's Cove.
P:NPC {
  key = "ar_deckhand_moishe", id = TODO_NPC("Deckhand Moishe"), name = "Deckhand Moishe", title = "Blackwater Raiders", gender = "male",
  bible = "bibles/missed.md", role = "worker", tier = "service",
  communities = { "faldirs_cove", "blackwater" }, temper = { "grumbling", "sharp" }, values = { "profit", "self" },
  notices = { "class", "race" },
  impression = {
    first = "Deckhand Moishe is a goblin of the Blackwater Raiders, stuck at Faldir's Cove with the rest of the salvage crew, and he has a running tally of what the delay is costing him. He does the work nobody else wants and bills for it in his head.",
    third = "{name} met Deckhand Moishe, a goblin of the Blackwater Raiders stranded at Faldir's Cove.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Hey, pal, back already? Good, finally somebody who don't want me to work. Sit down a minute." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Whaddaya want? Make it quick, I got a whole lotta nothin' to do." },
    { id = "g_default", text = "Yeah, yeah, whaddaya want? If it's a job, I'm busy, and if it's a payin' job, I just got free." },
    { id = "g_back", when = { metBefore = true }, text = "Oh, it's you, pal. Still no tide, still no wages, so nothin's changed but my mood, and that got worse." },
  },
  notice = {
    { id = "n_swim", cat = "class", when = { class = { "DRUID", "SHAMAN" } },
      text = "Hey, you're one of them types that can breathe water or turn into a fish or somethin', right? Then you're worth more to this crew than I am, and I hate that." },
    { id = "n_goblin_friend", cat = "race", when = { race = "Gnome" },
      text = "A gnome, huh? Stay off the cannon, shorty, 'cause I only just got it pointin' the right way." },
  },
  start = "hello",
  nodes = {
    w2_haul = {
      lines = {
        { id = "w2_haul_l", text = "A barrel of wet flour, a cannonball, and a lady's shoe. The first mate says the shoe could be worth somethin' to the right collector, and I say the right collector's got one foot and terrible taste." },
      },
      choices = {
        { text = "Nothing valuable at all?", next = "w2_haul2" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w2_haul2 = {
      lines = {
        { id = "w2_haul2_l", text = "Oh, it's down there, pal. Chests on the Pirate's Pride, cannon on the old Lady Sinker. Trouble is the naga sleep on the good stuff, and I ain't wakin' 'em for a deckhand's cut." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    w2_naga = {
      lines = {
        { id = "w2_naga_l", text = "Scales, teeth and attitude. They come up the beach at dusk, take a look at us, and slide back into the water like they're decidin' who to eat first. I sleep in the boat now." },
      },
      choices = {
        { text = "Have they attacked the camp?", next = "w2_naga2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w2_naga2 = {
      lines = {
        { id = "w2_naga2_l", text = "Twice, and they took a deckhand both times. Nobody I liked much, but still. The captain says the naga are guardin' somethin' down there, and for once I think O'Breen ain't makin' it up." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    yreef = {
      lines = {
        { id = "ybardeckhandmoishe1", text = "Pretty, from the shore. Blue water, coral, wrecks everywhere. Then the naga come up out of it, and the pretty stops real quick. I seen a deckhand dragged under by his ankle. Never came up." },
        { id = "ybardeckhandmoishe2", when = { class = { "SHAMAN", "DRUID" } }, text = "You'd breathe down there, maybe. If you bring up a chest, I'll split it with you fifty-fifty." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    yraider = {
      lines = {
        { id = "yardeckhandmoishe1", text = "Grew up on the docks in Booty Bay, sellin' fish heads to the sharks. Signed on with Revilgaz's fleet when I was twelve 'cause the pay was steady and the food was better. Then they sent me here." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    ydo = {
      lines = {
        { id = "yardeckhandmoishe2", text = "Buy a little stall on the Bay docks and sell grog to sailors, an' never set foot on a deck again. That's the dream, pal. Instead I'm scrubbin' a cannon on a beach full of murlocs and snake-women." },
      },
      choices = {
        { text = "Have you thought about quitting?", next = "yquit" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    yquit = {
      lines = {
        { id = "yardeckhandmoishe3", text = "Desert, you mean? O'Breen would hang me from the mast. Nilzlix says I should stick it out and get paid eventually. My gut says grab a boat an' row for it. What'd you do?" },
      },
      choices = {
        { text = "Stick it out. A contract's a contract.", next = "BACK", reply = "Yeah, yeah, that's what Nilzlix says. Fine. Another week.", fx = { align = { order = 1 } } },
        { text = "Row for it. They broke the deal first.", next = "BACK", reply = "Ha! Now you're talkin'! You'd make a great pirate, pal.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "Deckhand Moishe, Blackwater Raiders. I signed on for a quick salvage run and a share of the take, and what I got was a reef, two sunk ships and a beach fulla naga, so you could say the contract ain't workin' out." } },
      again = {
        { id = "h_again", text = "Clock's runnin', friend, and the delay's costin' me a silver a day I ain't got." },
        { id = "h_again2", text = "I'm scrubbin' and listenin', so ask away." },
      },
      choices = {
        { text = "What were you sent to salvage?", next = "salvage" },
        { text = "What's a deckhand's share of nothing?", next = "share" },
        { text = "What do you think of your captain?", next = "captain" },
        { text = "How'd you end up a Blackwater Raider?", next = "yraider" },
        { text = "What would you do with your share?", next = "ydo" },
        { text = "Fellow goblin. Need a better contract?", next = "BACK", when = { race = "Goblin" }, reply = "Contract? Pal, I'd sign anything that pays in coin and not promises. Write it up and I'll look it over." },
        { text = "What's the Drowned Reef like?", next = "yreef" },
        { text = "What've you salvaged so far?", next = "w2_haul" },
        { text = "What are the naga like up close?", next = "w2_naga" },
        { text = "Back to work, Moishe.", next = "END" },
      },
    },
    salvage = {
      lines = { { id = "s_default", text = "There's wrecks all over the Drowned Reef, pal, and wrecks mean cargo nobody's got a receipt for. Trouble is the naga figure it's theirs, and they got more arms than we got crew." } },
      choices = {
        { text = "So the treasure's still down there.", next = "down" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    down = {
      lines = { { id = "d_default", text = "Every last copper of it, sittin' under forty feet of water and a pile of snake-women. If you're the swimmin' kind, the captain's hirin', and I get a finder's fee for sayin' so, so mention my name." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    share = {
      lines = { { id = "sh_default", text = "Nothin', and I checked the sums twice hopin' they'd come out different. First Mate Nilzlix keeps tellin' me the tide's gonna turn, but he's been sayin' that for weeks and the only thing that's turned is the biscuit." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    captain = {
      lines = { { id = "c_default", text = "O'Breen? He's all swagger till somebody mentions Fleet Master Seahorn, and then he goes the colour of bilge water. He ain't the worst I sailed under, though, on account of the worst is at the bottom of the reef." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
  },
  topics = {
    booty_bay = { { id = "yardeckhandmoishe4", text = "Home. The finest den o' thieves an' merchants in the world." } },
    nilzlix = { { id = "yardeckhandmoishe5", text = "First mate. Says the pay's comin'. It ain't." } },
    background = { { id = "tp_bg", text = "I swab decks for Blackwater outta Booty Bay, an' I'm owed back pay. That's my whole life story, pal." } },
    bloodsail = { { id = "tp_bs", text = "Red-sashed scum. We sink 'em on sight, and that part of the job I'd do for free." } },
    _none = { { id = "tp_none", text = "Don't know, don't care, ain't paid to. Ask the first mate." } },
  },
}

-- Deneb Walker: sells scrolls, potions and field-surgery manuals in the defended corner of Stromgarde.
P:NPC {
  key = "ar_deneb_walker", id = TODO_NPC("Deneb Walker"), name = "Deneb Walker", title = "Reagents", gender = "male",
  bible = "bibles/missed.md", role = "vendor", tier = "service",
  communities = { "stromgarde" }, temper = { "dry", "tired" }, values = { "practical", "loyal" },
  notices = { "craft", "class" },
  impression = {
    first = "Deneb Walker sells scrolls, potions and manuals of field surgery in the corner of Stromgarde that its soldiers still hold. He is the only shop left in the city, and he said so without any pride.",
    third = "{name} met Deneb Walker, the last shopkeeper in Stromgarde Keep.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back in one piece, and still buying. That makes you my favourite customer in all Stromgarde." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Buy your potions, and spare me the conversation." },
    { id = "g_default", text = "You got in alive, which already makes you a better customer than most. What do you need?" },
    { id = "g_back", when = { metBefore = true }, text = "Still in one piece, I see. I'd wondered, after you walked back out through that gate." },
  },
  notice = {
    { id = "n_aid", cat = "craft", when = { profession = "First Aid" },
      text = "You've bandaged a few wounds, by the look of your kit. I carry the manual for the next step, the same one the surgeons in Ironforge send people here for." },
    { id = "n_mage", cat = "class", when = { class = { "MAGE", "PRIEST" } },
      text = "A caster. Good, because I've scrolls gathering dust, and the soldiers here would sooner trust a shield." },
  },
  start = "hello",
  nodes = {
    q7_chapel = {
      lines = { { id = "q7_chapel_l", text = "It's the infirmary now, since it has the thickest walls and the fewest windows for a crossbow. The wounded lie on the pews, and there's no priest, so I do what the manuals tell me and pray where they leave off." } },
      choices = {
        { text = "Who keeps it in candles?", next = "q7_chapel2" },
        { text = "Grim work. Something else.", next = "BACK" },
      },
    },
    q7_chapel2 = {
      lines = { { id = "q7_chapel2_l", text = "Young Weston comes up from the crypt and lights them, though nobody asked him to. He's a strange boy, kind in a way the city forgot how to be, and I've noticed he always lights two more by the door than anyone needs." } },
      choices = {
        { text = "Maybe they're for someone in particular.", next = "BACK", reply = "Maybe. I haven't asked. Some kindnesses wilt if you look straight at them." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_scroll = {
      lines = { { id = "q7_scroll_l", text = "They are. Scrolls of Intellect, mostly, which the soldiers here regard with deep suspicion, as though thinking harder might be catching. A shield they understand; a scroll they look at as if it might ask them a question." } },
      choices = {
        { text = "Has anyone ever bought one?", next = "q7_scroll2" },
        { text = "Soldiers. Something else.", next = "BACK" },
      },
    },
    q7_scroll2 = {
      lines = { { id = "q7_scroll2_l", text = "One sergeant, on a dare, and he read it on the wall and spent the whole watch asking why the Syndicate always attacked from the same street. Next day we put a barricade there, and the attacks stopped, and he's never bought another." } },
      choices = {
        { text = "A scroll well spent, I'd say.", next = "BACK", reply = "I told him so. He said once was enough to learn his lesson." },
        { text = "I'll take a few off your hands.", next = "BACK", when = { class = { "MAGE", "PRIEST", "WARLOCK" } }, reply = "A customer who reads! Take your pick, and mind the dust." },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    w2_price = {
      lines = {
        { id = "w2_price_l", text = "For the soldiers, at cost, and sometimes less. For anyone passing through with good boots and a full purse, at what the road cost my runner to bring it. I don't think that's unfair." },
      },
      choices = {
        { text = "Has anyone argued?", next = "w2_price2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w2_price2 = {
      lines = {
        { id = "w2_price2_l", text = "A Syndicate spy dressed as a pilgrim, once. He argued so hard about the cost of a bandage that I knew no pilgrim had ever paid for one. The guards took him away, and I gave them the bandage for free." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ybuy = {
      lines = {
        { id = "ybardenebwalker1", text = "Bandages, then healing potions, then anything that'll get them drunk. I don't sell the last, but I know who does, and I send them there. A soldier on the wall needs something to look forward to." },
        { id = "ybardenebwalker2", when = { profession = "First Aid" }, text = "You'll know the bandages, then. The heavy ones sell out first, every time." },
      },
      choices = {
        { text = "A healer's potions should go first to whoever needs them most.", next = "BACK", reply = "Aye, and I do try, though there are more wounded than potions in this city.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Sell to the highest bidder. Soldiers can buy their own salves.", next = "BACK", reply = "And let good men bleed out at the gate while the rich ones drink? Not from my table, I won't.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    yrunners = {
      lines = {
        { id = "yardenebwalker1", text = "A girl named Lisbet, and a boy named Corwin. Both from the farms, both quick on their feet. The ogres caught Lisbet, and I don't know what happened to Corwin. I still keep their wages in a box under the counter." },
      },
      choices = {
        { text = "Will you keep sending runners?", next = "ykeep" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    ykeep = {
      lines = {
        { id = "yardenebwalker2", text = "I have to, or the men on the wall go without bandages. But every time I send one, I wonder if I'm buying a soldier's life with a child's. Should I stop?" },
      },
      choices = {
        { text = "Stop. No child should die for a bandage.", next = "BACK", reply = "I'll carry it myself at night, if I must.", fx = { align = { light = 1 } } },
        { text = "Keep sending them. The soldiers need it.", next = "BACK", reply = "I know. I know. It doesn't make it easier to watch them go.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ybefore = {
      lines = {
        { id = "yardenebwalker3", text = "I kept a small shop by the market, selling herbs and ointments to the noble houses. They're all gone now, the houses, and I sell to soldiers instead. They pay less, but they thank me more." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "Deneb Walker. I sell what keeps a soldier on his feet, which is to say potions, scrolls and books on how to sew a man shut. In a city under siege from the inside, those are the only trades left worth following." } },
      again = {
        { id = "h_again", text = "Anything else, while you're here? Mind the shelves, they're held up with a broken pike." },
        { id = "h_again2", text = "I've no queue, as you can see." },
      },
      choices = {
        { text = "Why keep a shop in a ruined city?", next = "why" },
        { text = "Tell me about the surgery manuals.", next = "manual" },
        { text = "How does stock reach you through all this?", next = "stock" },
        { text = "Who were the runners you lost?", next = "yrunners" },
        { text = "What did you do before the war?", next = "ybefore" },
        { text = "I could help heal your soldiers.", next = "BACK", when = { class = { "PRIEST", "PALADIN" } }, reply = "Then go up to the wall and ask for the sergeant. He'll put you to work before you've put your bag down." },
        { text = "What do the soldiers buy most?", next = "ybuy" },
        { text = "How do you price things in a siege?", next = "w2_price" },
        { text = "What's become of the chapel in your quarter?", next = "q7_chapel" },
        { text = "Those scrolls on your shelf look untouched.", next = "q7_scroll" },
        { text = "Show me what you have.", next = "END" },
      },
    },
    why = {
      lines = { { id = "w_default", text = "It was my city before it was a ruin, and the men on that wall need bandages more than Stormwind needs another shopkeeper. Leave, and it's one more door the Syndicate gets to kick in." } },
      choices = {
        { text = "How much of Stromgarde is still yours?", next = "yours" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    yours = {
      lines = { { id = "y_default", text = "This quarter, the chapel and the crypt. The Syndicate has the western streets, the Boulderfist ogres have the south, and Prince Galen has us, which on some days seems the worst bargain of the three.", fx = { learn = { "syndicate" } } } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    manual = {
      lines = { { id = "m_default", text = "They teach the heavier bandages and the craft beyond what a town healer can show you. I started stocking them when our own surgeon died, so that somebody on the wall would know how to do his work." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    stock = {
      lines = { { id = "s_default", text = "A runner brings it from Refuge Pointe by night, when the ogres are sleeping off their supper. I've lost two runners this year, and I knew both their mothers." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
  },
  topics = {
    lisbet = { { id = "yardenebwalker4", text = "A runner. The ogres caught her. I keep her wages under the counter." } },
    market = { { id = "yardenebwalker5", text = "I kept a shop there, before. It's Syndicate ground now." } },
    background = { { id = "tp_bg", text = "Born in Stromgarde, and still trading in it. There aren't many who can say either." } },
    syndicate = { { id = "tp_sy", text = "They hold the western streets. Masked thieves playing at being lords of Alterac." } },
    _none = { { id = "tp_none", text = "Couldn't tell you. News doesn't reach us here unless it climbs the wall." } },
  },
}

-- Lieutenant Valorcall: Stromgarde's cavalry leader, riding the road between Stromgarde and Dabyrie's Farmstead.
P:NPC {
  key = "ar_lieutenant_valorcall", id = TODO_NPC("Lieutenant Valorcall"), name = "Lieutenant Valorcall", gender = "male",
  bible = "bibles/missed.md", role = "soldier", tier = "service",
  communities = { "stromgarde" }, temper = { "brisk", "proud" }, values = { "dutiful", "honor" },
  notices = { "class", "mount" },
  impression = {
    first = "Lieutenant Valorcall leads what is left of Stromgarde's cavalry, and he rides the road between the keep and Dabyrie's Farmstead with a paladin's straight back. He spoke to me from the saddle and did not slow his horse much to do it.",
    third = "{name} met Lieutenant Valorcall, the paladin who leads Stromgarde's cavalry patrol.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "We meet again on the road, {class}, and I am glad of it. Ride beside me a while, if you have the time." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Keep pace if you must, but do not expect conversation." },
    { id = "g_default", text = "Well met, {class}. Walk with my horse if you would speak, for the patrol does not halt." },
    { id = "g_back", when = { metBefore = true }, text = "We meet again on the road. It is still Stromgarde's road, and I mean to keep it so." },
  },
  notice = {
    { id = "n_paladin", cat = "class", when = { class = "PALADIN" },
      text = "A {g:brother|sister} of the Silver Hand! The Light has not forgotten Arathi after all. Ride with us a while, if your duty allows." },
    { id = "n_warrior", cat = "class", when = { class = "WARRIOR" },
      text = "You have a soldier's bearing. Stromgarde has more horses than riders these days, and that is a hard thing for a cavalryman to say." },
  },
  start = "hello",
  nodes = {
    w2_horses = {
      lines = {
        { id = "w2_horses_l", text = "Short rides, often, and grain from the Dabyrie barn when Kenata will sell it. A destrier that stands in a stable goes soft, and a destrier that rides the Highlands every day goes lame. We try for the middle." },
      },
      choices = {
        { text = "How many horses have you lost?", next = "w2_horses2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w2_horses2 = {
      lines = {
        { id = "w2_horses2_l", text = "Seven this year, to arrows, to the road and to the cold. I said a prayer over each, as Uther taught us, and I am not ashamed of it. They served Stromgarde as well as any man in my company." },
        { id = "w2_horses2_l1", when = { class = "PALADIN" }, text = "Seven this year. I said a prayer over each, as Uther taught us, and I expect you'd have done the same, {class}. They served Stromgarde as faithfully as any knight in my company." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    yhand = {
      lines = {
        { id = "yarlieutenantvalorcall1", text = "I was squire to Lord Trollbane's champion, and when Uther came to Stromgarde to seek knights for his new Order, I was chosen. I trained in Lordaeron's capital, and came home a paladin. That was a long time ago." },
        { id = "yarlieutenantvalorcall2", when = { race = "Human" }, text = "You'll know the stories of Uther, I expect. I met him once. He was kinder than the stories say." },
      },
      choices = {
        { text = "The cavalry should ride openly, so the Syndicate sees our banner.", next = "BACK", reply = "Exactly. The Syndicate skulk in the hills, but we ride in the light, as Stromgarde always has.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Ambush the Syndicate in the dark, as they do to us.", next = "BACK", reply = "Skulking in the dark is how the Syndicate fight, and I'll not have Stromgarde's lances stoop so low.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Is the Order still alive?", next = "yorder" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    yorder = {
      lines = {
        { id = "yarlieutenantvalorcall3", text = "In spirit, yes. Uther is dead, and the capital is fallen, and the Order has no grand master. Some knights say we should rebuild it as it was, and some say the Light needs no order at all, only knights who keep their vows." },
      },
      choices = {
        { text = "Rebuild it. The Light needs a strong order.", next = "BACK", reply = "I would like to see it, before I am too old to ride.", fx = { align = { order = 1 } } },
        { text = "The Light needs no order, only true knights.", next = "BACK", reply = "Perhaps. Many of us live that way already.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    yhammerfall = {
      lines = {
        { id = "yarlieutenantvalorcall4", text = "We built it after the Second War, to hold the orcs we'd captured. I stood guard there as a young knight. I did not think it wrong then. I wonder now. Those orcs were prisoners, not soldiers." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = { { id = "h_default", text = "Lieutenant Valorcall, of the cavalry of Stromgarde. We ride from the keep to the Dabyrie farm and back, so that the farmers may see our banner and the Syndicate may see our lances." } },
      again = {
        { id = "h_again", text = "Be quick, {class}, for the road is long." },
        { id = "h_again2", text = "Walk and talk, {class}, and keep pace." },
      },
      choices = {
        { text = "What threatens the road?", next = "threat" },
        { text = "How many riders does Stromgarde have left?", next = "riders" },
        { text = "You wear the Silver Hand's colours.", next = "light" },
        { text = "How did you come to the Silver Hand?", next = "yhand" },
        { text = "What do you think of Hammerfall?", next = "yhammerfall" },
        { text = "Ride with me, then, a little way.", next = "BACK", when = { class = "PALADIN" }, reply = "Gladly. It's been long since I rode beside a {g:brother|sister} of the Order. The Light shines a little brighter on the road today." },
        { text = "What do the Dabyrie farmers make of your patrol?", next = "lv_farm" },
        { text = "Does Stromgarde still have a king?", next = "lv_king" },
        { text = "How do you keep the horses fit on this road?", next = "w2_horses" },
        { text = "Ride safely, Lieutenant.", next = "END" },
      },
    },
    lv_farm = {
      lines = {
        { id = "lv_farm_1", text = "They wave, and they bring water for the horses, and some of them weep when we pass, which I find harder than any battle. The Dabyries have held their farm through two wars and the Syndicate, and they will not leave it for a third." },
      },
      choices = {
        { text = "Then your patrol is what keeps them there.", next = "lv_keep" },
        { text = "Weeping farmers are a sign of hard times.", next = "BACK" },
      },
    },
    lv_keep = {
      lines = {
        { id = "lv_keep_1", text = "I hope so, for there is little else I can offer them. Each time we ride out I count the fences still standing, and each time there are fewer, but the Dabyries rebuild them, and so I keep riding." },
      },
      choices = {
        { text = "That's the Light at work, I think.", next = "BACK", fx = { affinity = 1 } },
        { text = "Fences and lances. Something else.", next = "BACK" },
      },
    },
    lv_king = {
      lines = {
        { id = "lv_king_1", text = "Lord Trollbane is gone, and Prince Galen holds what he can of the keep against the Syndicate and the ogres. I serve Stromgarde, and I serve the Light, and I will leave the question of crowns to those with time for it." },
      },
      choices = {
        { text = "You don't sound fond of Galen.", next = "lv_galen" },
        { text = "I'm a paladin. The Light needs no crown.", next = "lv_galen", when = { class = "PALADIN" } },
      },
    },
    lv_galen = {
      lines = {
        { id = "lv_galen_1", text = "I am fond of Stromgarde, and Galen is its prince, and that will have to be enough. The keep is half in ruins and half in Syndicate hands, so whoever holds it holds a great deal of trouble." },
      },
      choices = {
        { text = "A prince of ruins. That's a heavy crown.", next = "BACK" },
        { text = "I have another question for you, Lieutenant.", next = "BACK" },
      },
    },
    threat = {
      lines = { { id = "t_default", text = "Syndicate highwaymen from Northfold, ogres out of the southern hills, and of late Horde riders from Hammerfall who grow bolder each month. Any one of them would cut the farms off from the keep if we let a day pass unridden.", fx = { learn = { "syndicate" } } } },
      choices = {
        { text = "Which of them worries you most?", next = "worst" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    worst = {
      lines = { { id = "w_default", text = "The Horde, for the others want plunder and the Horde wants the land. Hammerfall was a camp where we once held their kind prisoner, and now they hold it as a fortress, which they did not do by accident." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    riders = {
      lines = { { id = "r_default", text = "Fewer than I would tell an enemy, and fewer than I like to tell a friend. Once the cavalry of Stromgarde could fill this plain from wall to wall, and now I know every horse by name." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    light = {
      lines = { { id = "l_default", text = "Proudly, and I hold to its vows though the Order itself is scattered. A knight needs no grand master to tell him that the weak must be shielded, and there are weak enough along this road.", fx = { learn = { "silver_hand" } } } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
  },
  topics = {
    uther = { { id = "yarlieutenantvalorcall5", text = "Uther the Lightbringer. I met him once. He was kinder than the stories say." } },
    trollbane = { { id = "yarlieutenantvalorcall6", text = "My lord, and my king. I rode in his guard." } },
    background = { { id = "tp_bg", text = "Stromgarde knighted me and the Light answers me, and I lead the kingdom's cavalry, such as remains." } },
    syndicate = { { id = "tp_sy", text = "Brigands who hold Northfold Manor and half our city. They flee from a charge, and I oblige them often." } },
    silver_hand = { { id = "tp_sh", text = "The Order that trained me. It is broken now, though its knights are not." } },
    _none = { { id = "tp_none", text = "I cannot say, {class}. My knowledge ends where this road does." } },
  },
}

