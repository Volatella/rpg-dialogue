-- Hammerfall (Horde): Gor'mul, Tor'gan, Korin Fel, Urda. Voice: bibles/arathi.md
local P = RPGDialogueAPI:Pack("rpgd.arathi")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "gormul", id = TODO_NPC("Gor'mul"), name = "Gor'mul",
  bible = "bibles/arathi.md", role = "questgiver", tier = "quest",
  communities = { "hammerfall" }, temper = { "bitter" }, values = { "loyal" },
  prejudice = { race = "Scourge", amount = 12, why = "The Forsaken were Lordaeron's humans, and some of them kept the camps." },
  notices = { "race", "lock_taint" },

  impression = {
    first = "For him, the night Doomhammer died was yesterday.",
    third = "{name} met Gor'mul, a despairing orc of Hammerfall who was left behind when the camp was freed and never got over Doomhammer's death.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Sit, {name}, sit; I find I'm glad of the company. You've the look of one who's earned a seat at my fire, so take it." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "What do you want? There is nothing here worth the walk, and I've no patience left for those who waste my day." },
    { id = "g_prej1", when = { prejudiced = true }, text = "A Forsaken. I spent years behind a human fence in this valley, and some of the faces walking around the Undercity now used to stand on the other side of it." },
    { id = "g_prej2", when = { prejudiced = true }, text = "You smell of cellars, dead one. Say what you came to say, and don't come any closer than that post." },
    { id = "g_prej_over", when = { prejudiced = "overcome" }, text = "The dead one returns. I've stopped looking for a guard's face under yours, which is something, and you can thank your own patience for it." },
    { id = "g_default", text = "What do you want? There is nothing here worth the walk, unless you came for the flies." },
    { id = "g_back", when = { ["not"] = { questDone = TODO_QUEST("Guile of the Raptor") }, metBefore = true }, text = "You again. Still hoping to find something in me worth saving?" },
    { id = "g_better", when = { questDone = TODO_QUEST("Guile of the Raptor") }, text = "Ah, you. Sit, if you like. I find I can stand company again, some days." },
  },

  notice = {
    { id = "n_orc", cat = "race", when = { race = "Orc" },
      text = "Another orc, walking free and proud. Were you in the camps, or were you born after? It shows, either way." },
    { id = "n_lock_taint", cat = "lock_taint", when = { class = "WARLOCK", taint = { min = 30 } },
      text = "There's a green in your eyes, and I saw that same green in the eyes of orcs in the camps, the ones still sick for the demon blood. Thrall freed us from it, so be careful how much of it you let back in." },
  },

  start = "hello",
  nodes = {
    prej = {
      lines = { { id = "prej_default", text = "Maybe you did and maybe you didn't, and that's the trouble. The humans who ran the camps died in the plague like everyone else in Lordaeron, and I've never known which of them got up again and joined the Horde." } },
      choices = {
        { text = "The Horde forgave your kind. You can forgive us.", next = "BACK", reply = "The Warchief forgave, and I am not the Warchief. But you speak it plainly, and I will think on it.", fx = { align = { light = 1 } } },
        { text = "I owe you nothing for a dead man's sins.", next = "BACK", reply = "No, you don't, and I owe you nothing either. That is the only honest thing between us.", fx = { align = { light = -1 } } },
        { text = "I understand. Look as long as you need to.", next = "prej_ok", fx = { affinity = 1 } },
        { text = "Tell me about the camp.", next = "prej_why" },
        { text = "Let me ask you about something else, Gor'mul.", next = "BACK" },
      },
    },
    prej_why = {
      lines = { { id = "prejwhy_default", text = "Mud, a fence and a ladle of grey porridge, and the worst of it wasn't the guards' sticks, it was the way they talked over us like cattle. Thrall broke the fences, and I'm free, but I still hear those voices when a Forsaken speaks." } },
      choices = {
        { text = "Then let the fences stay broken, in your head as well.", next = "BACK", reply = "Broken, yes, but a fence lives longer in the head than in the ground. I still wake some nights reaching for the bars.", fx = { align = { light = 1 } } },
        { text = "Hold on to it. That anger kept you alive in there.", next = "BACK", reply = "It did, and it still does on the bad nights. Maybe you understand more than you look.", fx = { align = { light = -1 } } },
        { text = "Let me take this another way, Gor'mul.", next = "BACK" },
      },
    },
    prej_ok = {
      lines = { { id = "prejok_default", text = "Hm. You'd make a poor guard; you don't shout. Sit, then, if you want to sit." } },
      choices = {
        { text = "Let's speak of something else, Gor'mul.", next = "BACK" },
      },
    },
    opn_thrall = {
      lines = {
        { id = "opn_thrall_q", text = "Don't dress it up for an old orc with one bad leg. I've heard enough songs about him at Drum's fire to fill a camp." },
      },
      choices = {
        { text = "Thrall's the best thing that's happened to our people.", next = "opn_thrall_r_trust", fx = { affinity = -1, align = { light = 1 }, opinion = { warchief = "trust" } } },
        { text = "He's a good chieftain, but he's no Doomhammer.", next = "opn_thrall_r_lesser", fx = { affinity = 1, align = { light = -1 }, opinion = { warchief = "lesser" } } },
        { text = "He keeps faith with his people. That's all I ask.", next = "opn_thrall_r_respect", fx = { trait = { practical = 1 }, opinion = { warchief = "respect" } } },
        { text = "He was a slave in a camp too. He knows, Gor'mul.", next = "opn_thrall_r_kin", when = { faction = "Horde" }, fx = { affinity = 1, trait = { kind = 1 }, opinion = { warchief = "kin" } } },
        { text = "On second thought, I'll keep it to myself.", next = "BACK" },
      },
    },
    opn_thrall_r = {
      lines = {
        { id = "opn_thrall_r_default", text = "Wise. Words about a warchief have a way of finding their way back to him." },
      },
      choices = {
        { text = "Let me ask you about something else, Gor'mul.", next = "BACK" },
      },
    },
    opn_thrall_r_trust = {
      lines = {
        { id = "opn_thrall_r_trust", text = "The best thing. Doomhammer was the best thing, too, until a knight came out of the dark behind him. I hope your Warchief watches his back." },
      },
      choices = {
        { text = "I'd like to talk about something else, Gor'mul.", next = "BACK" },
      },
    },
    opn_thrall_r_lesser = {
      lines = {
        { id = "opn_thrall_r_lesser", text = "No, he isn't. Nobody is, and I'd be a liar to say I'd follow anyone the way I followed him. Thank you for not singing at me." },
      },
      choices = {
        { text = "Let me ask you about something else, Gor'mul.", next = "BACK" },
      },
    },
    opn_thrall_r_respect = {
      lines = {
        { id = "opn_thrall_r_respect", text = "That is all anyone should ask, and more than most chieftains give. Perhaps I'll believe in him a little, then, on the days my leg doesn't ache." },
      },
      choices = {
        { text = "Let me ask you about something else, Gor'mul.", next = "BACK" },
      },
    },
    opn_thrall_r_kin = {
      lines = {
        { id = "opn_thrall_r_kin", text = "He was, they say, in Durnholde. Then he knows the smell. That is worth more to me than any song Drum's fire can sing." },
      },
      choices = {
        { text = "Let's speak of something else, Gor'mul.", next = "BACK" },
      },
    },
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "Hate takes strength, and I left mine in these chains. The humans who killed the Warchief prayed to that Light, and now you stand here holding it for the Horde, and I do not know what to feel." } },
      choices = {
        { text = "Then feel hope, Gor'mul. The Light fights for the Horde now.", next = "BACK", reply = "Hope is a heavy thing to lift from a chain. I'll watch your Light, paladin, and we will see.", fx = { align = { light = 1 } } },
        { text = "Feel nothing for it. The Light betrayed you once already.", next = "BACK", reply = "It did, and you say it plainly. Maybe you understand me better than the Warchief does.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Some of them, maybe. I've seen orcs who forgot how to hold an axe, and who sit and wait for a guard to tell them when to eat. The Earth Mother heals, your people say, but I'd like to see her try it on them." } },
      choices = {
        { text = "Bring them home and give them time. They'll heal.", next = "BACK", reply = "Time, yes, and quiet. You sound like Tor'gan, and he is usually right.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Those who forgot how to fight should learn it again, the hard way.", next = "BACK", reply = "Hard, you say, as if the camps were soft. Some of them will never hold an axe again.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Something remembers, for the wolves do not howl near the old camp, and I have listened every night for years. A hunter would know if that is grief or only habit, and I would be grateful to hear which." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Something remembers, for the wolves do not howl near the old camp, and I have listened every night for years. Your {pet} is quiet near me too, so perhaps it smells the camp on me and knows to be gentle." },
      },
      choices = {
        { text = "It's grief, and grief heals. Give it time, Gor'mul.", next = "BACK", reply = "Maybe it can. The wolves would know before I would; they still won't sleep near my tent.", fx = { align = { light = 1 } } },
        { text = "It's only habit. The dead don't trouble the living.", next = "BACK", reply = "Then why do the wolves stay away? I have listened for years, hunter, and I know what I hear.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else, Gor'mul.", next = "BACK" },
      },
    },
    xhcast = {
      big = true,
      lines = {
        { id = "xhcast_default", text = "The ogres on their mound, the Witherbark in the hills and the Syndicate on the roads, and the men of Stromgarde, who would gladly chain us all again. Drum Fel thinks the walls will hold, but walls held this camp too, and they held us in." },
      },
      choices = {
        { text = "Then I'll help hold these walls for the Horde.", next = "BACK", reply = "Good. Hammerfall needs arms, and mine shake now when I hold the axe up too long.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Walls are cages. Better to strike before they come.", next = "BACK", reply = "Doomhammer thought so, and he died for it. Strike, then, but strike well.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Ask, then, but they will find nothing in me worth answering. The Warchief says the spirits forgave our people for the demon blood, but I have not forgiven myself for standing in chains while a hero died, and I doubt the spirits can do what I cannot." } },
      choices = {
        { text = "Honor him by living, Gor'mul. The spirits would tell you the same.", next = "BACK", reply = "The spirits are quiet with me. Maybe one day I will hear them.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Then keep your grief. I won't trouble the spirits over it.", next = "BACK", reply = "Hm. Kinder than I'd expected. The spirits have enough to listen to without an old orc whining at them.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_shamancl", when = { class = "SHAMAN" },
          text = "So the spirits sent me a shaman. Thrall stood in this very camp the night Doomhammer fell, already speaking with the spirits, and I was here to see it, though they have never once answered me." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } },
          text = "Another healer. Tor'gan sends healers and shamans and baubles, and none of them mend what was broken in this camp, so pray if you must, but not for me." },
        { id = "h_hmage", when = { class = "MAGE", race = { "Troll", "Scourge" } },
          text = "You stink of spellwork, mage. Doomhammer had little use for spell-throwers, and neither did the guards who kept us here, so I don't know what to make of you, and I'm too tired to try." },
        { id = "h_default", when = { ["not"] = { questDone = TODO_QUEST("Guile of the Raptor") } }, key = true,
          text = "I am Gor'mul. I was chained in this very camp, and I saw the Warchief come for us in his black armor with his hammer raised, and I saw a coward on a horse put a lance through his back. Tor'gan the shaman keeps telling me to hope, so tell me what use hope is after a thing like that." },
        { id = "h_amulet", when = { questActive = TODO_QUEST("Raising Spirits") },
          text = "Tor'gan sent you with some bauble, didn't he? Polished bone will not mend what was broken here." },
        { id = "h_orb", tags = { "news" }, when = { questActive = TODO_QUEST("Guile of the Raptor") },
          text = "More of Tor'gan's pity, carried in your hands. Very well, show me what it is this time, and then leave me be." },
        { id = "h_after", tags = { "news" }, key = true, when = { questRecent = { TODO_QUEST("Guile of the Raptor"), days = 3 } },
          text = "The raptor's spirit still burns in my blood, and I cannot remember the last time I felt anything burn. Tell Tor'gan I'll listen to him, for now, but only for now." },
        { id = "h_later", when = { questDone = TODO_QUEST("Guile of the Raptor") },
          text = "Tor'gan tells me of Orgrimmar and the shaman, and of a warchief who is Durotan's son. Some of it I even believe, and that is more than I could say before you came." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Horde" },
          text = "I smell the green fire on you, {class}, the same that burned in the old Horde's blood. The Warchief broke us free of that, and you walk back into it." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Horde" },
          text = "You move like the grunt who slipped his chains the night the Warchief came, {class}, and vanished into the dark before the guards ever saw him go." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" }, text = "A hunter. The Doomhammer fell not far from here, and the beasts in the hills watched it, I think, though nobody asks a raptor what it saw." },
        { id = "h_druidcl", when = { race = "Tauren", class = "DRUID", faction = "Horde" }, text = "A tauren druid. Your people were hunted by centaur before Thrall found you, I've heard, so you know what it is to be chained to fear." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A dead thing carrying the Light, like the knights who rode past this camp when I was in chains. I thought I had seen everything there was to see, and I was wrong, which is the first thing to surprise me in years." },
        { id = "h_dd_arms", when = { questDone = TODO_QUEST("Call to Arms") },
          text = "Drum Fel tells everyone you answered his call to arms and came back with Witherbark blood to the elbow. Good; the spirits Tor'gan tends here have less to be angry about." },
      },
      again = {
        { id = "h_again", text = "Something more? Ask, then, for all the good it will do you." },
        { id = "h_again2", text = "Still here? Go on, then." },
      },
      choices = {
        { text = "Hammerfall bears a warrior's name, Gor'mul. I mean to honor it.", next = "xhwar", when = { class = "WARRIOR", race = { "Orc", "Troll", "Tauren", "Scourge" } } },
        { text = "The spirits haven't abandoned you, Gor'mul. Will you let me ask them?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "Who still threatens Hammerfall, Gor'mul?", next = "xhcast", when = { class = { "PRIEST", "MAGE" }, race = { "Orc", "Troll", "Scourge" } } },
        { text = "Were you here the night Doomhammer fell, Gor'mul?", next = "night" },
        { text = "I'm surprised you stayed here.", next = "stayed" },
        { text = "What do you think of Tor'gan?", next = "torgan" },
        { text = "Thrall leads a new Horde now.", next = "thrall" },
        { text = "I was born in the camps too.", next = "camp", when = { origin = "orc_camp_born" } },
        { text = "The dead don't always stay dead, orc.", next = "forsaken", when = { race = "Scourge" } },
        { text = "The Warchief freed you from chains, not from fire.", next = "xlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "Do you wish you had run that night too?", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "The beasts seem to remember that night, Gor'mul.", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde" } },
        { text = "There must be some hope for the orcs still in the camps.", next = "xdruid", when = { class = "DRUID", faction = "Horde" } },
        { text = "Do you hate the Light for what its knights did, Gor'mul?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "You glare at me as if I'd wronged you, Gor'mul.", next = "prej", when = { prejudiced = true } },
        { text = "Leave him be.", next = "END" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Every night, and then I remember the Warchief would have died anyway, and I would only have been somewhere else when it happened. Running saves the one who runs, and I no longer know if that is courage or cowardice." } },
      choices = {
        { text = "Surviving isn't cowardice, Gor'mul. It's how we fight on.", next = "BACK", reply = "Maybe it is. Tor'gan says so, and I am starting to believe him.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "Standing your ground is the only honor left to us.", next = "BACK", reply = "It is true, and that is why I sit here. I did not stand when it mattered.", fx = { align = { honor = 1 } } },
        { text = "Let's speak of something else.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = { { id = "xlock_default", text = "He freed us from both, and you would know it if you had seen orcs in the camps, sick for the demon blood they had lost. Use your shadows on the Witherbark if you must, but do not speak to me of it, for I have nightmares enough." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "He freed us from both, and you would know it if you had seen orcs in the camps, sick for the demon blood they had lost. Now you stand before me with a demon at your heel, and I can smell the old sickness on it, so take it away from me before the nightmares come again tonight." },
      },
      choices = {
        { text = "I'll keep it from you. You've suffered enough.", next = "BACK", reply = "You're kind to spare me. I saw enough of it in the camps, in the guards' eyes and then in my own.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "That fire was strength, and the Horde was a fool to throw it away.", next = "BACK", reply = "Strength, and slavery. You did not see the camps, or you would not say it.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    night = {
      big = true,
      lines = { { id = "n_default", text = "The earth shook and the walls came down, and our people poured out into the night. I was too slow, so they ran and I stayed, and the last thing I saw of my Warchief was the lance and the fall." },
        { id = "n_after", when = { questDone = TODO_QUEST("Guile of the Raptor") }, text = "The earth shook and the walls came down, and I was too slow to follow. I still see the lance when I close my eyes, but now I also see what Doomhammer died to give us." } },
      choices = {
        { text = "Who killed him?", next = "night_lance" },
        { text = "He died freeing his people. That's a good death.", next = "BACK", reply = "It was the best death, and I was not beside him. That is the wound, not the death.", fx = { align = { honor = 1 }, affinity = 1 } },
        { text = "Grief won't avenge him. Get up and fight.", next = "BACK", reply = "Fight whom? He died free, and there is nobody left to kill for it. But I hear you.", fx = { align = { honor = -1 }, trait = { stern = 1 } } },
      },
    },
    night_lance = {
      lines = { { id = "nl_default", text = "A human knight on a horse, from behind, while the Warchief fought another. I never learned his name, and I have spent years being glad of that, because I would only have gone looking." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    stayed = {
      lines = { { id = "s_default", text = "Where would I go? I wandered alone for years with no clan and no purpose, and when the Horde came back to these ruins I came back too, like a dog to the house that beat it." } },
      choices = {
        { text = "This is Hammerfall now, not a prison.", next = "stayed_name" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    stayed_name = {
      lines = { { id = "sn_default", text = "They named it for him, yes, and Drum Fel builds walls on it. Drum says the word future so easily, as if the cages had never stood here." } },
      choices = { { text = "I have another question for you.", next = "BACK", fx = { trait = { kind = 1 } } } },
    },
    torgan = {
      lines = {
        { id = "t_default", text = "A troll who feels mercy for an orc who wanted none. He keeps sending me trinkets as if the spirits could stitch a heart back together." },
        { id = "t_after", when = { questDone = TODO_QUEST("Guile of the Raptor") },
          text = "A patient troll, more patient than I deserved. Whatever he put into that orb, it reached something I thought had died with the Warchief." },
      },
      choices = {
        { text = "Maybe they can.", next = "torgan_spirits" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    torgan_spirits = {
      lines = { { id = "ts_default", text = "Our shaman were warlocks when I was taken, and the old ways were a story the elders told. If the spirits really answer again, then the world changed while I wasn't looking." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    thrall = {
      lines = { { id = "th_default", text = "So they tell me, a young one raised by humans who freed the camps and leads us across the sea. I would like to believe in him, but I believed in Doomhammer, and I saw what believing is worth." } },
      choices = {
        { text = "Let me tell you what I think of Thrall.", next = "opn_thrall" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xhwar = {
      big = true,
      lines = { { id = "xhwar_default", text = "Good. The Doomhammer fell not far from here, freeing our people from the camps. A warrior who honors his name doesn't only fight, but fights for those who can't." } },
      choices = {
        { text = "I'll fight for those who can't, as he did.", next = "BACK", reply = "You honor him with that, and me as well. Go, and come back with your shield still on your arm.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I fight to win. Honor can come second.", next = "BACK", reply = "Win, then, and no one will remember you. Doomhammer was both.", fx = { align = { honor = -1 } } },
      },
    },
    camp = {
      lines = { { id = "c_default", text = "Ah, you know the smell of it, then: the mud and the rusted iron and the slop bucket nobody emptied. Do not let anyone tell you that you should forget it, but do not let it hold you the way it held me." } },
      choices = { { text = "I won't.", next = "BACK", fx = { affinity = 2 } } },
    },
    forsaken = {
      lines = { { id = "f_default", text = "No, I can see that they don't. You came back from death with your purpose intact, and I came back from a prison with nothing, so perhaps you have something to teach me." } },
      choices = { { text = "I have another question for you.", next = "BACK", fx = { affinity = 1 } } },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Every stake and every cell of this camp is known to me. Ask about those, if you must ask." } },
    background = { { id = "tp_bg", text = "A prisoner here, then a wanderer, then a prisoner here again, of a different kind.", next = "night" } },
    advice = { { id = "tp_ad", text = "Never turn your back on a horseman. That is the only lesson the camps taught me worth keeping." } },
    doomhammer = { { id = "tp_doom", text = "He came for us, and he died for it, here.", next = "night" } },
    internment = { { id = "tp_internment", text = "I was in this camp, chained and beaten, the night Thrall and Doomhammer came. Doomhammer died here, and I watched him fall, and I've never stopped seeing it." } },
    thrall = { { id = "tp_thrall", text = "Thrall was a slave like me, and he became the Warchief, and he came back for us. I want to believe in him, and on the good days I nearly do." } },
    second_war = { { id = "tp_second_war", text = "The Second War was glory and then it was chains, and I don't remember which came first anymore. It doesn't matter, I suppose." } },
    _none = { { id = "tp_none", text = "I don't know, and I find I don't care. Ask Tor'gan; he cares about everything enough for both of us." } },
  },
}

P:NPC {
  key = "torgan", id = TODO_NPC("Tor'gan"), name = "Tor'gan",
  bible = "bibles/arathi.md", role = "questgiver", tier = "quest",
  communities = { "hammerfall" }, temper = { "patient" }, values = { "compassionate", "devout" },
  notices = { "class", "race", "lock_shadow" },

  impression = {
    first = "He believes the spirits can heal even an orc who gave up.",
    third = "{name} met Tor'gan, the troll shaman of Hammerfall, who is trying to bring the despairing Gor'mul back to life.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You come back, friend, and the spirits be glad, and so be Tor'gan. Sit, mon, and let them see how strong you grown." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You come back. The spirits be listenin', mon, though they not be sayin' much good about you lately." },
    { id = "g_default", text = "Peace, friend. Even here, in the ruins of our people's prison, the spirits be listenin'." },
    { id = "g_back", when = { metBefore = true }, text = "You come back, good. The spirits said you would, or maybe I just hoped." },
    { id = "g_away", when = { away = 14 }, text = "The spirits say you been gone {away}, friend, and they be glad to see you walk back in. So be Tor'gan." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You carry more strength now than when we last talk, and the spirits see it plain. Walk careful with it, mon." },
    { id = "g_word_angered", when = { word = "angered" }, text = "Somebody in Hammerfall carry anger for you now, and the spirits feel it like a cold wind. Maybe you make peace before it grow." },
  },

  notice = {
    { id = "n_shaman", cat = "class", when = { class = "SHAMAN" },
      text = "Ah, one of the totem, mon! The elements walk with you, I can feel it from here, and they be glad to find another of us in this hard place." },
    { id = "n_troll", cat = "race", when = { race = "Troll" },
      text = "Darkspear blood, like mine. The Witherbark down the hill be no cousins of ours, so don't you go feelin' sorry for them." },
    { id = "n_lock_shadow", cat = "lock_shadow", when = { class = "WARLOCK" },
      text = "The spirits be pullin' back from you, mon, like a cat from a hot stone, and the ground here was quiet before you came. Tor'gan don't judge you for it, but Tor'gan feel it, and the spirits feel it worse." },
  },

  start = "hello",
  nodes = {
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "Both, I think, the same way Gor'mul be both a hero and a broken man. The spirits don't like the dead walkin', but they like a fire kept burnin' in the dark, and you be doin' that, mon, so maybe they forgive you the rest." } },
      choices = {
        { text = "Then I'll keep the fire burning, for Gor'mul too.", next = "BACK", reply = "Ya, you understand, mon. The fire burn for everybody in Hammerfall.", fx = { align = { light = 1 } } },
        { text = "I don't need the spirits' forgiveness, Tor'gan.", next = "BACK", reply = "Maybe not, but they forgive you anyway, mon. That be the spirits for you.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "The spirits care about everything, mon, though they don't always say so. An orc who fight for Hammerfall heal faster than one who fight because he don't know how to stop, and Tor'gan see it in the wounds every week." } },
      choices = {
        { text = "I fight for those behind me. That's reason enough.", next = "BACK", reply = "That be the best reason, mon, and the spirits like it too.", fx = { align = { light = 1 } } },
        { text = "I fight because I'm good at it. The spirits can watch.", next = "BACK", reply = "Ha! Then fight well, mon, and the spirits will cheer for you whether you like it or not.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind, Tor'gan.", next = "BACK" },
      },
    },
    druid_q = {
      lines = { { id = "dq_default", text = "This ground held a prison, and before that a battlefield, and the stones remember every chain. I be coaxing them back slow, but the Witherbark be singing to their own dark loa just over the hills." } },
      choices = {
        { text = "Then we'll heal this ground together, Tor'gan.", next = "BACK", reply = "Ya, together, mon. The stones listen better when two ask.", fx = { align = { light = 1 } } },
        { text = "Let the stones remember. Pain's a good teacher.", next = "BACK", reply = "Pain teach, ya, but it don't let you rest. These stones need rest, mon.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "That you carry a heavy blade and a light step, and that you been in places the living don't usually come back from. The spirits don't judge that, mon, they only ask that the dark places you walk in don't follow you home, because a sneak with a heavy heart be a sad thing to watch." } },
      choices = {
        { text = "My shadows stay where I leave them, Tor'gan.", next = "BACK", reply = "Good, mon. Shadows that stay put be the only kind Tor'gan trust.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "The dark's where I do my work. Let it follow me.", next = "BACK", reply = "Then mind it don't follow you into the fire, mon. Tor'gan don't want to explain it to the spirits.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind, Tor'gan.", next = "BACK" },
      },
    },
    xhpriest = {
      big = true,
      lines = { { id = "xhpriest_default", text = "Maybe they could, if he let you near, but Gor'mul's wound be in the spirit, not the flesh, and he cursed the last healer who touched his shoulder. Sit with him a while if you like, and talk about the Warchief and the new Horde, and don't try to fix nothin', because that be the hardest kind of medicine." } },
      choices = {
        { text = "I'll sit with him and listen. That's healing too.", next = "BACK", reply = "That be the best healing, mon. Gor'mul just need somebody to sit with him.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "If he won't be healed, leave him to his despair.", next = "BACK", reply = "Leave him? No, mon. A warrior lost be still a warrior, and Tor'gan don't give up.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else, Tor'gan.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_druidcl", when = { class = "DRUID" },
          text = "A druid of the Earth Mother come to Hammerfall! The spirits here be thin and tired, friend, but they be glad of anyone who listens to them." },
        { id = "h_default", key = true,
          text = "I be Tor'gan, shaman of Hammerfall. The Warchief gave our people back dem hope, and here in the ruins of the old prison I tend what's left of it like a small fire in the wind, for old Gor'mul most of all, who never left this camp." },
        { id = "h_hammerfall", tags = { "news" }, when = { questRecent = { TODO_QUEST("Hammerfall"), days = 2 } },
          text = "Ah, you speak of Gor'mul, mon. He was a captive here when Thrall and Orgrim broke the camp, and when the earth shook he was left behind, and he never found his way out of dat night." },
        { id = "h_spirits", when = { questActive = TODO_QUEST("Raising Spirits") },
          text = "Take my amulet to Gor'mul and see if the raptor's strength can wake the warrior in him. If it don't, we try somethin' stronger." },
        { id = "h_guile", when = { questActive = TODO_QUEST("Guile of the Raptor") },
          text = "The fleshstalkers to the south be cunning as well as strong, mon, and dey hearts carry both. Bring them, and I make an orb no despair can stand against." },
        { id = "h_magics", when = { questActive = TODO_QUEST("Foul Magics") },
          text = "Somebody summon demons at Northfold Manor; I felt it in my blood before I ever saw the place. Bring me the bloodstone amulets the Syndicate use, so I learn what they be callin'." },
        { id = "h_gormul_done", tags = { "news" }, key = true, when = { questRecent = { TODO_QUEST("Guile of the Raptor"), days = 3 } },
          text = "Gor'mul spoke to me today, and not to curse me, praise de spirits. When the raptor's fire fades I sit with him and tell him what the Horde be now, and I tink this time he hear it." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Horde" },
          text = "You carry somethin' the spirits don't like, {class}, and they be whisperin' about it in my ear like gossips. Sit down, and let them have a good look." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Horde" },
          text = "Mage fire be hot and quick, {class}, and Tor'gan's fire be slow and patient. Both burn, mon, they just burn different things." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" }, text = "Listen, warrior mon. The spirits like a warrior who know why he fight, and they don't much like one who only know how." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Horde" }, text = "You walk so soft the spirits almost miss you, {class}, and that be a rare thing. Come sit, and don't worry, Tor'gan don't tell nobody what the spirits whisper about a quiet one." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "Tor'gan be glad a priest come to Hammerfall! You speak to the Light or the loa or the shadow, and Tor'gan speak to the spirits, but we both be in the business of mendin' what's broken." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A paladin of the Forsaken, mon. The spirits whisper about your kind, and they can't decide whether you be a wonder or a wound, so maybe you tell me which." },
      },
      again = {
        { id = "h_again", text = "Somethin' else on your mind, mon?" },
        { id = "h_again2", text = "The spirits got patience, and so do I." },
      },
      choices = {
        { text = "The spirits here seem tired, Tor'gan?", next = "druid_q", when = { class = "DRUID" } },
        { text = "The Highlands are wide. What should a hunter track first?", next = "xhhunt", when = { class = "HUNTER", race = { "Orc", "Troll", "Tauren", "Scourge" } } },
        { text = "Why help Gor'mul?", next = "gormul" },
        { text = "Have the spirits felt anything foul nearby, Tor'gan?", next = "northfold" },
        { text = "I hear you rebuilt a sigil for Zengu.", next = "sigil", when = { heardLine = "zengu.st_default" } },
        { text = "I'd not expected a troll shaman at an orc fort.", next = "shaman" },
        { text = "Teach me something of the raptor spirits.", next = "xshaman", when = { class = "SHAMAN" } },
        { text = "Can a Forsaken be healed by spirits?", next = "forsaken", when = { race = "Scourge" } },
        { text = "I doubt the spirits forgive what I've done, Tor'gan.", next = "xlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "What does your slow fire burn, Tor'gan?", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "Do the spirits care why a warrior fights, Tor'gan?", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "What do the spirits whisper about me, Tor'gan?", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "My prayers might help Gor'mul, Tor'gan.", next = "xhpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "Do the spirits think I'm a wonder or a wound, Tor'gan?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "Keep sitting with Gor'mul, Tor'gan.", next = "END", when = { questDone = TODO_QUEST("Guile of the Raptor") } },
        { text = "I'll help Gor'mul.", next = "END", fx = { affinity = 2, trait = { kind = 1 } }, when = { ["not"] = { questDone = TODO_QUEST("Guile of the Raptor") } } },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Despair, mostly, mon, and it take a long time, because despair be wet wood. The orcs here carry Doomhammer's death like a stone, and a quick fire would only scorch them, so I sit with them and wait for the spark to catch." } },
      choices = {
        { text = "Patience heals. I'll remember that.", next = "BACK", reply = "Ya, remember it, mon. Wet wood burn slow, but it burn.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Some wounds need a hot iron, not patience.", next = "BACK", reply = "Hot iron leave a scar, mon. Sometimes that be what's needed, but not for Gor'mul.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = { { id = "xlock_default", text = "The spirits forgave the whole Horde for the demon blood, so they can forgive you, but forgivin' don't mean forgettin'. Every time you call on fel they flinch, and one day you might want their help and find them lookin' the other way." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "The spirits forgave the whole Horde for the demon blood, so they can forgive you, but forgivin' don't mean forgettin'. Right now they be pullin' back from that thing at your heel like a hand from a fire, and one day you might want their help and find them lookin' the other way." },
      },
      choices = {
        { text = "Then I'll call on it as little as I can.", next = "BACK", reply = "Ya, as little as you can, mon. The spirits watch, and they remember.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "I've never needed the spirits, and I won't start now.", next = "BACK", reply = "Then the spirits be patient, mon. Tor'gan see plenty of proud ones come crawlin' to the fire after a bad fight, and they never turn one away.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else, Tor'gan.", next = "BACK" },
      },
    },
    gormul = {
      big = true,
      lines = { { id = "gm_default", text = "Thrall's shamans woke our people from de demon's curse, so dey can wake one tired orc. De Horde be more than de strong ones, and a warrior lost in grief be still a warrior." } },
      choices = {
        { text = "What have you tried?", next = "gormul_tried" },
        { text = "Everyone deserves a second chance, even him.", next = "BACK", reply = "Ya, everybody, mon. Gor'mul included.", fx = { align = { light = 1 }, affinity = 1 } },
        { text = "If he won't stand, he's dead weight. Let him go.", next = "BACK", reply = "Dead weight, you say? Tor'gan carry him anyway, mon. That be what the Horde is for.", fx = { align = { light = -1 }, affinity = -2 } },
      },
    },
    gormul_tried = {
      lines = { { id = "gt_default", text = "An amulet of raptor talon first, mon, and he threw it in de mud. Next I put the hearts of the fleshstalkers into an orb, because what he lacks be not strength, it be the cunning to find a reason." } },
      choices = {
        { text = "And if that fails?", next = "gormul_fail" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    gormul_fail = {
      lines = { { id = "gf_default", text = "Then I sit with him anyway, mon. The spirits don't give up on us, so I don't see why I should give up on him." } },
      choices = { { text = "Can we turn to something else?", next = "BACK", fx = { trait = { kind = 1 } } } },
    },
    northfold = {
      lines = { { id = "nf_default", text = "Traces of demon summonin', fresh, and a bloodstone amulet drained dry on de ground. The Syndicate hold dat manor, and their dealings with dark magic trouble me more than their knives do." } },
      choices = {
        { text = "Thieves calling demons makes little sense.", next = "northfold_why" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    northfold_why = {
      lines = { { id = "nw_default", text = "Desperate people reach for desperate power, mon, and the Syndicate be very desperate to get dem old lands back. I learn their purpose in time, and I tell you when I do." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    sigil = {
      lines = { { id = "si_default", text = "The prince of Stromgarde broke de Sigil of Thoradin into eleven pieces and gave them to his defenders. Bring me the pieces and I bind them whole again; Zengu do the rest, and he be laughin' while he do it." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    xhhunt = {
      big = true,
      lines = {
        { id = "xhhunt_default", text = "The Syndicate scouts, mon, before anything with fur. Raptors will bite you, but Syndicate men sell word of where Hammerfall sleeps to whoever pays, and dat be worse for all of us." },
        { id = "xhhunt_pet", when = { pet = { type = "Beast" } }, text = "The Syndicate scouts, before anything with fur, because they sell word of where Hammerfall sleeps to whoever pays. {pet} be a fine tracker, mon, so set it on the Syndicate trails first." },
      },
      choices = {
        { text = "Then I'll track the Syndicate for Hammerfall.", next = "BACK", reply = "Ya, good, mon. The raptor fur can wait a week, but the Syndicate be cuttin' our scouts' throats right now.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I'll track whatever's worth my arrows.", next = "BACK", reply = "Then make it the Syndicate, mon, because they be worth more than any raptor.", fx = { align = { order = -1 } } },
      },
    },
    shaman = {
      lines = { { id = "sh_default", text = "The Darkspear sailed with Thrall from de Echo Isles, and the old ways came back to us the same as to the orcs. When Drum Fel needed a shaman on these walls, I came, because somebody had to tend the spirits where so many of our people suffered." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    xshaman = {
      lines = { { id = "xs_default", text = "The raptor be strong and the raptor be cunning, mon, and you ask for both together. Ask for only strength, and you get a beast dat run straight into the spear." } },
      choices = { { text = "I'll remember.", next = "BACK", fx = { affinity = 2, trait = { curious = 1 } } } },
    },
    forsaken = {
      lines = { { id = "fs_default", text = "Dat be past my knowin', friend, and I'd be a fool to guess. The spirits don't speak of your kind to me, but they don't turn away from you either, and that be somethin'." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK", fx = { affinity = 1 } } },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "I know de spirits, and a little of the people they watch. Ask, mon." } },
    background = { { id = "tp_bg", text = "I be Darkspear, a shaman, and de keeper of Hammerfall's small fire of hope.", next = "shaman" } },
    advice = { { id = "tp_ad", text = "Never call on a spirit you won't thank afterward, mon. Dey remember rudeness a long time." } },
    syndicate = { { id = "tp_syn", text = "Dey be thieves who play with demons. Watch them close, mon.", next = "northfold" } },
    the_elements = { { id = "tp_the_elements", text = "The spirits of Arathi are angry, mon, angry at the ogres and the Syndicate and the bad magic in the ground. I listen to them, and I try to calm them, and sometimes they listen back." } },
    darkspear = { { id = "tp_darkspear", text = "The Darkspear be my people, and Vol'jin be my chief, and I came here to heal the orcs who need it. It be good work, mon, even if they don't always want to be healed." } },
    thrall = { { id = "tp_thrall", text = "The Warchief be a shaman, a true one, and the spirits speak to him like dey speak to me. Dat be why I trust him, mon." } },
    _none = { { id = "tp_none", text = "The spirits say nothin' about that, friend, and I don't make up what they don't say." } },
  },
}

P:NPC {
  key = "korinfel", id = TODO_NPC("Korin Fel"), name = "Korin Fel",
  bible = "bibles/arathi.md", role = "questgiver", tier = "quest",
  communities = { "hammerfall" }, temper = { "watchful" }, values = { "protective", "loyal" },
  prejudice = { class = "WARLOCK", amount = 12, why = "Her mother drank demon blood on Gul'dan's warlocks' word and died a husk in an internment camp." },
  notices = { "class", "lock_soulstone" },

  impression = {
    first = "She keeps one secret from her husband to keep him alive.",
    third = "{name} met Korin Fel, Drum Fel's wife, who reads auguries and hides a threat from her husband to protect him.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return, and I am glad. You have brought no harm to Hammerfall, and my husband speaks well of you, which he rarely does." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Quietly, please. My husband has sharp ears, and I would rather he did not hear me speaking with you." },
    { id = "g_prejlock1", when = { prejudiced = true }, text = "The bones went black the moment you came near, and I know what that means. Keep your demon away from my husband." },
    { id = "g_prejlock2", when = { prejudiced = true }, text = "Gul'dan's warlocks sold my people to the demons once, and we paid for it in chains. I will not welcome their heir." },
    { id = "g_prejlock_over", when = { prejudiced = "overcome" }, text = "The bones still go dark when you come, but you have brought no harm to Hammerfall. I will speak with you, and I will keep watching." },
    { id = "g_default", text = "Quietly, please. My husband has sharp ears for anything that sounds like a battle he isn't in, as every orc of his blood does." },
    { id = "g_back", when = { metBefore = true }, text = "You've returned. Did the bones lie to me, or did you come back safe?" },
  },

  notice = {
    { id = "n_shaman", cat = "class", when = { class = { "SHAMAN", "PRIEST" } },
      text = "You read signs too, I can tell by how you look at the sky. Then you'll understand why I trust what the bones tell me." },
    { id = "n_lock_soulstone", cat = "lock_soulstone", when = { carrying = { 5232, 16892, 16893, 16895, 16896 } },
      text = "You're carrying a soulstone, and an uncast one, which means somebody's soul is waiting to be signed into it. Read that contract carefully before you sign anyone, for I've seen what a careless bargain costs." },
  },

  start = "hello",
  nodes = {
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "Nothing, and that is what frightens me, since the bones speak of every warrior who walks into Hammerfall. Perhaps the dead are outside their sight, or perhaps the Light hides you from them, and I cannot decide which I would rather believe." } },
      choices = {
        { text = "The Light guides my path. I trust where it leads me.", next = "BACK", reply = "Then trust it, and I will hope it does not lead you where the bones are silent.", fx = { align = { order = 1 } } },
        { text = "Then my fate is my own to make, Korin.", next = "BACK", reply = "Then make it well, warrior. I will cast the bones again at the new moon, and I expect your name to come up.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Not a beast's, and not a man's, but something between, moving in the dark around my husband's banner. I would not ask a grunt to look, for he would tell Drum Fel, but a hunter keeps what {g:he|she} finds until {g:he|she} is ready to speak." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Not a beast's, and not a man's, but something between, moving in the dark around my husband's banner. {pet} watches the door the way my stones watch the night, so keep it near you in Stromgarde, and tell only me what you find." },
      },
      choices = {
        { text = "Drum Fel should know. Secrets between mates protect no one.", next = "BACK", reply = "You may be right, but Drum would charge into the dark and die there. I need more before I tell him.", fx = { align = { honor = 1 } } },
        { text = "Keep your secret, Korin. I'll watch, and tell only you.", next = "BACK", reply = "Good. We understand each other. Bring what you see to me, not to Drum, and I will know what to do with it.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind, Korin.", next = "BACK" },
      },
    },
    druid_q = {
      lines = { { id = "dq_default", text = "The bones say the ogres are not the only danger in Stromgarde, and that Drum will not live to see the highlands thrive unless he grows more careful. I have not told him, and I am asking you not to." } },
      choices = {
        { text = "He deserves to hear the truth from you.", next = "BACK", reply = "He does, and he will, when I know what I am telling him.", fx = { align = { honor = 1 } } },
        { text = "Some truths are kinder left unspoken.", next = "BACK", reply = "Kinder, perhaps, but not safer. I will tell him when the bones are clear.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_druidcl", when = { race = "Tauren", class = "DRUID" },
          text = "You come wearing the wild, druid, on the very day the bones turned up a bear's tooth. I do not believe in chance, tauren, and I would not advise you to either." },
        { id = "h_default", when = { ["not"] = { questDone = TODO_QUEST("The Real Threat") } }, key = true,
          text = "I am Korin, wife of Drum Fel. He leads Hammerfall and I read the auguries for it, as the old clan seers did before the demon blood, and lately the auguries say things I cannot tell him, of an ogre called Or'Kalar and a trap laid for my husband." },
        { id = "h_threat", tags = { "news" }, when = { questActive = TODO_QUEST("The Real Threat") },
          text = "Or'Kalar waits in Stromgarde with a trap laid for my husband. Kill him before Drum learns he's there, and bring me his head so I can stop dreaming of it." },
        { id = "h_done", tags = { "news" }, key = true, when = { questRecent = { TODO_QUEST("The Real Threat"), days = 3 } },
          text = "I slept last night, for the first time in weeks. Drum asked why I was smiling at breakfast, and I told him the porridge was good, which it was not." },
        { id = "h_after", when = { questDone = TODO_QUEST("The Real Threat") },
          text = "I am Korin, wife of Drum Fel. Or'Kalar's head is buried where Drum will never find it, and the bones speak of nothing worse than rain." },
        { id = "h_prejlock", when = { class = "WARLOCK", prejudiced = true }, text = "My mother drank the demon's blood because Gul'dan's warlocks told her it would make her strong, and she died in an internment camp a husk. Say what you came to say, then go." },
        { id = "h_prejlock_over", when = { class = "WARLOCK", prejudiced = "overcome" }, text = "The spirits still mutter when you come near, but you have done Hammerfall no wrong. Speak, and I will listen, for now." },
        { id = "h_lockcl", when = { class = "WARLOCK", faction = "Horde" },
          text = "The bones went black when you walked in, {class}, and they only do that for death or demons. I hope for your sake it is demons." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Horde" },
          text = "A mage reads the world in lines and numbers, and I read it in smoke and bone. I wonder sometimes which of us sees further." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Horde" },
          text = "Keep your voice down, {class}. The auguries speak of a knife in the dark, and I would sooner it were yours than the Witherbark's." },
        { id = "h_huntcl", when = { class = "HUNTER", faction = "Horde" }, text = "Listen, hunter. The stones spoke of tracks in the ruins of Stromgarde last night, and I wonder now if they meant yours." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A paladin of the Forsaken. The auguries never spoke of you, which troubles me more than anything they did say, because I thought I had seen every shape the future could take." },
        { id = "h_dd_syndicate", when = { killed = { name = "Syndicate", min = 30 } },
          text = "The bones speak of a great many Syndicate deaths, and they speak your name beside them. Whatever those humans were calling up at Northfold, they have fewer hands to call with now." },
      },
      again = {
        { id = "h_again", text = "Softly, please. Drum has ears like a wolf when his name is spoken." },
        { id = "h_again2", text = "Be quick about it, because the drum's already on the wall." },
      },
      choices = {
        { text = "What else have the bones told you, Korin?", next = "druid_q", when = { class = "DRUID" } },
        { text = "Forsaken and orcs fighting side by side must sit poorly with some.", next = "xhwar", when = { class = "WARRIOR", race = { "Orc", "Troll", "Tauren", "Scourge" } } },
        { text = "Who is Or'Kalar?", next = "orkalar" },
        { text = "You're hiding it from your husband?", next = "secret" },
        { text = "Reading auguries seems an uncertain art.", next = "auguries" },
        { text = "I read the bones as well.", next = "xshaman", when = { class = "SHAMAN" } },
        { text = "What do your bones say about the things I bargain with, Korin?", next = "xlock", when = { class = "WARLOCK", faction = "Horde" } },
        { text = "Your auguries must show you the arcane at times.", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "What do the auguries say about a knife in the dark?", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "What tracks did your stones see in Stromgarde, Korin?", next = "xhuntcl", when = { class = "HUNTER", faction = "Horde" } },
        { text = "What do your auguries say about a paladin's fate, Korin?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "I'll keep your secret.", next = "END", fx = { affinity = 2 } },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "That danger is gathering around my husband, and that he will not see it coming, for Drum Fel looks only at the road ahead. If I tell him, he will ride out to meet it with every grunt he has, so I watch the hills for him, and now perhaps you will too." } },
      choices = {
        { text = "Keeping it from him is right. He'd only charge in.", next = "BACK", reply = "You understand him better than most. He would charge, and die, and call it honor.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "He deserves to know. Secrets like that are wrong.", next = "BACK", reply = "Perhaps they are, but I would rather my husband lived. I will tell him when I must.", fx = { align = { honor = 1 } } },
        { text = "Let's speak of something else.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "They show it as a cold light, like frost on the bones, and it always comes before a change. The frost was thick on my stones the night you arrived, so whatever you do here, I think Hammerfall will feel it." } },
      choices = {
        { text = "Then I'll change things for the better.", next = "BACK", reply = "Then go, and let the frost be a promise and not a warning.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Better or worse, it doesn't concern me.", next = "BACK", reply = "Then the bones will speak of you anyway. They always do.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else, Korin.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = { { id = "xlock_default", text = "Demons keep their bargains to the letter and never to the spirit, and the orcs learned that at a terrible price. Read your own contracts carefully, {class}, for there is always a line written smaller than the rest." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, fx = { learn = { "burning_blade" } }, text = "Remember that demons keep their bargains to the letter and never to the spirit, and yours stands there now with the patience of something waiting for a clause to come due. The orcs learned that at a terrible price, so read your own contracts carefully, {class}, for there is always a line written smaller than the rest." },
      },
      choices = {
        { text = "I read every line. I won't be fooled.", next = "BACK", reply = "Good. Ogres cannot write, so whoever wrote it for them is the one you should be reading.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Bargains are made to be broken, by either side.", next = "BACK", reply = "The orcs learned what that costs, and you will learn it too. It will not be cheap.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    orkalar = {
      lines = { { id = "o_default", text = "A Boulderfist ogre who serves Mug'thol, their chieftain in Stromgarde. Drum beat him years ago, and an ogre's grudge only grows fatter with time." } },
      choices = {
        { text = "What kind of trap?", next = "orkalar_trap" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    orkalar_trap = {
      lines = { { id = "ot_default", text = "The bones only show me Drum walking into Stromgarde alone and not walking out. I don't need to know the shape of the trap to know I want the trapper dead." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    secret = {
      big = true,
      lines = { { id = "s_default", text = "You don't know Drum. He'd rush off the moment he heard the name, and he'd go alone; that's who he is. I hid the signs of the ogre from him, and I'll go on hiding them until someone else has dealt with it." } },
      choices = {
        { text = "He'd want to know, Korin. You should tell him.", next = "secret_tell", fx = { align = { honor = 1 } } },
        { text = "A wise lie keeps him alive. I'll say nothing.", next = "secret_tell", fx = { align = { honor = -1 }, affinity = 2 }, reply = "Then we're two liars together, and I'm glad of the company. Not a word of it at the fire." },
        { text = "He must suspect something.", next = "secret_suspect" },
      },
    },
    secret_tell = {
      lines = { { id = "st_default", text = "Perhaps one day, once Or'Kalar is only a story. Until then I'll carry it, the way he carries Hammerfall." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    secret_suspect = {
      lines = { { id = "ss_default", text = "He knows I worry, and he thinks it's only a wife's worry. He reads the hills and I read the bones, and he's never once asked what the bones say." } },
      choices = { { text = "I had something else on my mind.", next = "BACK", fx = { trait = { kind = 1 } } } },
    },
    xhwar = {
      big = true,
      lines = { { id = "xhwar_default", text = "Better than I expected, frankly. The orcs remember the camps and the Forsaken remember dying, and Stromgarde gave both of them reasons to fight, so they stand together well enough." } },
      choices = {
        { text = "Then I'll stand with them, whatever we once were.", next = "BACK", reply = "They'll welcome you, and me with you. We were all broken once.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Alliances last until they don't. I'll watch my back.", next = "BACK", reply = "Wise thinking in Hammerfall. Half the orcs on this wall once fought the other half's clans, and some of them have not forgotten.", fx = { align = { order = -1 } } },
      },
    },
    auguries = {
      lines = { { id = "a_default", text = "Bones, smoke, the flight of crows over the Highlands. None of it is certain, but it has been right often enough that I've stopped arguing with it." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    xshaman = {
      lines = { { id = "xs_default", text = "Then tell me if you see what I see: a dark shape in the ruins of Stromgarde and my husband's banner falling. If you see it too, I am not imagining it." } },
      choices = {
        { text = "I see it too. Let's stop it.", next = "BACK", fx = { affinity = 2, trait = { brave = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "The bones speak to me, and I know a little of what Drum doesn't. Ask carefully." } },
    background = { { id = "tp_bg", text = "Drum's wife, and Hammerfall's augur. The second job is harder, and the first is louder.", next = "secret" } },
    advice = { { id = "tp_ad", text = "Never tell a proud orc where his old enemy sleeps. Tell me instead." } },
    thrall = { { id = "tp_thrall", text = "The Warchief keeps the Horde together with hope, and some days I think that hope is all we have. Drum believes in it, and I pray he's right." } },
    the_elements = { { id = "tp_the_elements", text = "I read the auguries in the bones and the smoke, and they tell me things I don't want to hear. The spirits are troubled in Arathi, and so am I." } },
    internment = { { id = "tp_internment", text = "I was young in the camps, and I remember the hunger more than the chains. Drum remembers the chains, and that is the difference between us." } },
    _none = { { id = "tp_none", text = "I've cast no augury on that, and I'll not waste good bones finding out." } },
  },
}

P:NPC {
  key = "urda", id = TODO_NPC("Urda"), name = "Urda",
  bible = "bibles/arathi.md", role = "flightmaster", tier = "service",
  communities = { "hammerfall" }, temper = { "brisk" }, values = { "dutiful" },
  notices = { "race", "pet" },

  impression = {
    first = "She talks of the Highlands' winds like an old enemy she respects.",
    third = "{name} met Urda, the wind rider master at Hammerfall.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return to Hammerfall, and my wind riders are glad of it. They have been restless without a rider they trust." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. I will saddle a wind rider for you, but do not expect me to pick the gentle one." },
    { id = "g_default", text = "Need a wind rider, {class}? They're saddled and restless, so don't keep them waiting, or one of them will start chewing your pack." },
    { id = "g_back", when = { metBefore = true }, text = "You return to Hammerfall. My wind riders know your scent now, and they don't snap at it." },
  },

  notice = {
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "A tauren. The wind riders are calmer around your kind, so stand near the young one while I check her harness." },
    { id = "n_pet", cat = "pet", when = { pet = { type = "Beast" } },
      text = "Keep {pet} downwind of the roost, hunter, because my riders have been eyeing it since you walked up." },
  },

  start = "hello",
  nodes = {
    w2_train = {
      lines = {
        { id = "w2_train_l", text = "You don't, not really. You feed it from your own hand until it decides you're worth keeping, and then it carries whoever you put on its back because you asked. They're loyal to the master, not the rider." },
      },
      choices = {
        { text = "So what happens if you're gone?", next = "w2_train2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w2_train2 = {
      lines = {
        { id = "w2_train2_l", text = "Then they mope and bite and refuse to fly, and somebody from Orgrimmar has to come and start over. I've a girl learning the roost with me, and the young ones are beginning to take meat from her. That's how I'll know I can leave." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "They smell the Light on you, the way they smell clean air before a storm, and they like it better than the smell of the grave. The Highlands' winds respect nothing, but my beasts respect you, and that counts for something here." } },
      choices = {
        { text = "Then I'll try to be worthy of their trust, Urda.", next = "BACK", reply = "They'll trust you already, so you'll only need to keep it. That's the easy part.", fx = { align = { honor = 1 } } },
        { text = "Beasts trust anything that feeds them. I won't read into it.", next = "BACK", reply = "Some of them, aye, but they don't trust everyone who feeds them. They trust you.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "They're fierce beasts, and they'd fight if we asked, but they're also the only way word reaches Hammerfall in time. I'd rather they carried messages than died in a Stromgarde volley, and they agree with me." } },
      choices = {
        { text = "Keep them carrying messages. They're worth more alive.", next = "BACK", reply = "Good. A beast lost in battle is a message that never arrives, and then a grunt dies waiting for orders.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "A Horde beast fights for the Horde. Ride them into battle.", next = "BACK", reply = "Ride them in, and you'll lose them. I'll keep mine on messages.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Thrown, no, but I've watched a grunt in full plate try to fight the wind with his shoulders and lose, and the beast had to dive halfway to the Witherbark camps to catch him. He walked back to Hammerfall, and he's flown with his helmet off ever since." } },
      choices = {
        { text = "Then I'll follow your rules in the air, Urda.", next = "BACK", reply = "Good. Up there the wind is the only one giving orders, and it never says them twice.", fx = { align = { order = 1 } } },
        { text = "Wind or no wind, I'll ride as I see fit.", next = "BACK", reply = "Ha! You'll learn the way the grunt did, upside down over the hills.", fx = { align = { order = -1 } } },
        { text = "Let me take this another way, Urda.", next = "BACK" },
      },
    },
    xhcast = {
      big = true,
      lines = { { id = "xhcast_default", text = "They throw spears and curses both, and I'm not sure which I hate more, because a spear only misses but a curse leaves the wind rider sick for days. Their witch doctors work from the hills around their village, if you've a mind to answer them." } },
      choices = {
        { text = "I'll pay those witch doctors a visit, with Drum Fel's leave.", next = "BACK", reply = "Good. Drum Fel will give it, and he'll thank you after.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I'll burn their camp tonight, orders or no orders.", next = "BACK", reply = "Orders or no, Drum Fel will hear about it. Bring me back a witch doctor's head and he might forgive you.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "You can try, and I won't stop you, but I've listened to these winds for years and never once heard them say yes. They come off the Thandol Span and the old Stromgarde walls in gusts that knock a rider sideways, so maybe they'll be kinder to someone who asks politely." } },
      choices = {
        { text = "The winds deserve respect. I'll ask, and heed their answer.", next = "BACK", reply = "Wiser than most who ask, that. The winds may even answer you.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "The winds can grumble all they like. Your riders fly regardless.", next = "BACK", reply = "And they curse me for it every day. But the messages get through.", fx = { align = { honor = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_shamancl", when = { class = "SHAMAN" },
          text = "You talk to the spirits, so you'll know what I mean when I say the Highland winds have opinions, and today they're not in a forgiving mood." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } },
          text = "Here's something for a priest's ears. My riders never used to pray before a flight over the Highlands, but some of them have started, and I've stopped laughing at them." },
        { id = "h_hlock", when = { class = "WARLOCK", race = { "Orc", "Scourge" } },
          text = "Wind riders hate the smell of demons, warlock, so send yours back where it came from before you mount, or you'll be flying sideways the whole way to Tarren Mill." },
        { id = "h_default", key = true,
          text = "I am Urda, wind rider master of Hammerfall. North to Tarren Mill and the Undercity, or over the mountains to Revantusk on the Hinterlands coast; tell me where and I'll tell you if the wind allows it." },
        { id = "h_night", when = { timeOfDay = "night" },
          text = "Night flights over the Highlands are cold but quiet. The Witherbark can't aim what they can't see." },
        { id = "h_magecl", when = { class = "MAGE", faction = "Horde" },
          text = "A mage who flies? Good, for your teleports don't reach the Hinterlands, and my wind riders do." },
        { id = "h_roguecl", when = { class = "ROGUE", faction = "Horde" },
          text = "Sneak up on a wind rider and you'll lose a hand, {class}. They smell fear and mischief equally well, and you've a whiff of both." },
        { id = "h_warcl", when = { class = "WARRIOR", faction = "Horde" }, text = "Climb on, warrior, with your armour if you must, but the winds off Thoradin's Wall don't care how brave you are, and they've tipped heavier riders than you." },
        { id = "h_druidcl", when = { race = "Tauren", class = "DRUID", faction = "Horde" }, text = "A tauren druid. You could fly yourself if you wanted, I've heard, but I'll take your coin all the same." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A paladin of the Forsaken. The wind riders shy away from most of your people, but they let you near, and I've learned to trust their noses more than my own eyes." },
        { id = "h_dd_falling", when = { deathCause = "falling" },
          text = "You fell from somewhere high, {class}, and you've the bruised look of it. The Highland cliffs are cruel to anyone without wings, so next time let my wind riders carry you down." },
      },
      again = {
        { id = "h_again", text = "Quickly, the wind's turning." },
      },
      choices = {
        { text = "Do wind riders mind sharing the sky with my beast?", next = "xhhunt", when = { class = "HUNTER", race = { "Orc", "Troll", "Tauren", "Scourge" } } },
        { text = "Shall I speak to the winds before your riders fly?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "What do the Witherbark do when your riders pass overhead?", next = "xhcast", when = { class = { "PRIEST", "WARLOCK" }, race = { "Orc", "Troll", "Scourge" } } },
        { text = "Show me where I can fly.", next = "BUSINESS" },
        { text = "The winds look rough up here.", next = "winds" },
        { text = "I'd guess the trolls shoot at your riders.", next = "trolls" },
        { text = "Do the Highlands' winds trouble your beasts?", next = "xmage", when = { class = "MAGE", faction = "Horde" } },
        { text = "Could I fly out without the guards knowing?", next = "xrogue", when = { class = "ROGUE", faction = "Horde" } },
        { text = "I'd wager a wind rider has thrown a warrior or two, Urda.", next = "xwarcl", when = { class = "WARRIOR", faction = "Horde" } },
        { text = "Should the wind riders be ridden into battle?", next = "xdruid", when = { class = "DRUID", faction = "Horde" } },
        { text = "Do the wind riders trust a paladin over other Forsaken?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "How do you train a wind rider to carry strangers?", next = "w2_train" },
        { text = "Not today.", next = "END" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "You can fly out with every grunt in Hammerfall waving, or not at all, for my beasts don't leave without me knowing. Ask Gorkas, the wind rider master at Revantusk, if you like, and he'll tell you the same, between fish." } },
      choices = {
        { text = "Then I'll wave on the way out. Your rules keep the beasts safe.", next = "BACK", reply = "Good. The beasts know you, and they'll fly gentler for it.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Rules are for people who get caught.", next = "BACK", reply = "Then don't get caught near my beasts, rogue, because I don't miss much.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind, Urda.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "They come off Thoradin's Wall cold and twisting, and they've thrown more than one rider into the hills. I've learned to read them like an old enemy, and I'd trust a gust over a spell, for the wind at least warns you before it kills you." } },
      choices = {
        { text = "Respect the wind, and it'll respect you.", next = "BACK", reply = "You speak like a rider. Come up to the roost some evening and I'll put you on the old red one; she likes a quiet hand.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "The wind's a nuisance. A good spell beats it.", next = "BACK", reply = "Then try it, and I'll watch from the ground. I've seen spells blown away too.", fx = { align = { honor = -1 } } },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    winds = {
      lines = { { id = "w_default", text = "Rough over the northern hills and rougher over Stromgarde's ruins, where the ogres light their fires. The beasts hate the smoke, so I take them wide." } },
      choices = {
        { text = "Wouldn't it be quicker to fly straight?", next = "winds_straight" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    winds_straight = {
      lines = { { id = "ws_default", text = "Straight is how you lose a rider, and I've lost one already this season. Wide and slow gets everyone home." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    xhhunt = {
      big = true,
      lines = {
        { id = "xhhunt_default", text = "Wind riders mind nothing but their dinner, hunter, and they'll mind your beast if it looks like dinner. Keep it on the ground and away from the roost, and all will go well." },
        { id = "xhhunt_pet", when = { pet = { type = "Beast" } }, text = "So that's {pet}, is it? My wind riders mind nothing but their dinner, and to them your beast looks a lot like dinner, so keep it on the ground and well away from the roost." },
      },
      choices = {
        { text = "I'll keep it well clear. It means no trouble.", next = "BACK", reply = "Thank you. My riders will thank you too, if they ever look up from their saddles long enough to notice.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Your riders can learn to share the sky.", next = "BACK", reply = "They'll share the sky with your beast when it's in their belly. Keep it on the ground.", fx = { align = { honor = -1 } } },
      },
    },
    trolls = {
      lines = { { id = "t_default", text = "When they get the chance, and the Witherbark have good arms. My riders fly high over the south hills and come down hard when they reach the walls." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Winds and routes are what I know, so ask me about those." } },
    background = { { id = "tp_bg", text = "Orgrimmar trained me, and Hammerfall needed someone, and an orc goes where the Horde needs her. Here I am." } },
    advice = { { id = "tp_ad", text = "Hold on tight over the Alterac foothills, because the gusts come without warning there." } },
    thrall = { { id = "tp_thrall", text = "The Warchief rode a wind rider once, they say, and he didn't fall off. I've taught a dozen grunts this season who can't say the same." } },
    the_elements = { { id = "tp_the_elements", text = "The winds of the Highlands are the fiercest I've ever flown, and they respect nothing but courage. I've learned to respect them back." } },
    forsaken = { { id = "tp_forsaken", text = "The Forsaken fly bats from Tarren Mill, and I've raced them once or twice. My wind riders win, always, but the bats are faster on a turn." } },
    _none = { { id = "tp_none", text = "That's not my business, friend, since my business is wings and the Horde's letters." } },
  },
}
