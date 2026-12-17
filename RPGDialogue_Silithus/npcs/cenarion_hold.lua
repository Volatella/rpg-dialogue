-- Cenarion Hold: the Circle's fort in the middle of the Silithus desert, neutral ground for Alliance and Horde. Voice: bibles/silithus.md
local P = RPGDialogueAPI:Pack("rpgd.silithus")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "maralith", id = TODO_NPC("Commander Mar'alith"), name = "Commander Mar'alith",
  bible = "bibles/silithus.md", role = "soldier", tier = "major",
  communities = { "cenarion_hold" }, temper = { "steady", "proud" }, values = { "dutiful", "loyal", "kind" },
  likesTone = "polite",
  prejudice = { class = "WARLOCK", amount = 12, why = "Night-elf commander raised on the memory of Hyjal; sees demon-binding where the Twilight's Hammer began." },
  notices = { "class", "race", "form", "lock_shadow", "lock_steed" },

  impression = {
    first = "His wife is missing, and he keeps stopping mid-sentence to listen.",
    third = "{name} met Commander Mar'alith, who holds Cenarion Hold for the Circle while his wife is lost somewhere in the hives.",
  },

  greetings = {


    { id = "g_rep2", when = { rep = { faction = "Cenarion Circle", min = "Exalted" } }, text = "If every sword at the Hold were half as steady as yours, I would sleep through the night. Welcome back." },
    { id = "g_rep1", when = { rep = { faction = "Cenarion Circle", min = "Honored" } }, text = "The Hold owes you, and I keep a careful count of what the Hold owes. Report, friend." },
    { id = "g_prejlock1", when = { prejudiced = true }, text = "My forebears died at Hyjal to drive the Legion from this world, and you call its servants to your side. You will have the Circle's courtesy from me, and nothing warmer." },
    { id = "g_prejlock2", when = { prejudiced = true }, text = "Keep the demon at your heel outside my hall. The Hold has enough darkness pressing at its walls without you carrying more in." },
    { id = "g_prejlock_over", when = { prejudiced = "overcome" }, text = "You have bled for the Hold, and the Circle speaks well of you. I still do not trust what walks in your shadow, but I have begun to trust you." },
    { id = "g_default", text = "Ishnu-alah, and welcome to Cenarion Hold. Keep your blade for the silithid, and you'll find no quarrel here." },
    { id = "g_back", when = { metBefore = true }, text = "You've come back from the desert, and too many I sent out there did not. Sit, if you have a moment, and let Elune's light rest on you a while." },
    { id = "g_night", when = { timeOfDay = "night" }, text = "The hives are loudest at night, when the moon is high. I find I listen for them now, whether I want to or not, as my people once listened for the Legion." },
    { id = "g_after", when = { questDone = TODO_QUEST("Into The Maw of Madness") }, text = "Ah, it's you. I have little left to smile with, but I am glad to see you, all the same." },
    { id = "g_away", when = { away = 14 }, text = "You've been away from the Hold {away}, and the hives have not been idle in that time. Sit, if you have a moment, and tell me what you've seen beyond the desert." },
    { id = "g_away_long", when = { away = 60 }, text = "It's been {away}, and you walk back into the Hold as though the desert simply let you go. It rarely lets anyone go, and I find I'm more glad of it than I can easily say." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You've grown much stronger since we first spoke, and the Hold has need of that strength, closer to the hives than I once dared to send you." },
    { id = "g_word_angered", when = { word = "angered" }, text = "I'm told you parted from one of the Hold's people on bitter terms, and the Hold is too small and too beset for quarrels. I would ask you to make it right." },
    { id = "g_word_helped", when = { word = "helped" }, text = "The Hold speaks well of you, and I've heard your name at the fires more than once this week, which matters in a place where so few come back to be thanked." },
  },

  notice = {
    { id = "n_priest", cat = "class", when = { class = "PRIEST" },
      text = "A priest. My wife wore robes not unlike yours, and for a moment, with the sun behind you, I thought you were someone else. You're welcome here, all the same." },
    { id = "n_shadow", cat = "form", place = "before", when = { form = "shadow" },
      text = "Put that shadow away while you stand in my hall, if you would. I have seen what it does to the faithful, and I don't care to see it again." },
    { id = "n_druid", cat = "class", when = { class = "DRUID" },
      text = "One of the Circle's own, and come all this way. Good; we need every druid who can stand the heat and the hum." },
    { id = "n_kaldorei", cat = "race", when = { race = "NightElf" },
      text = "A child of Elune in Silithus again, after a thousand years of leaving it to the sand. Our ancestors bled for this desert; I'd like us to finish what they started." },
    { id = "n_lock_shadow", cat = "lock_shadow", when = { class = "WARLOCK" },
      text = "The torch by my door leaned away from you as you came in, and in this desert even the fire knows what it fears. I will hear you out, but I will hear you out with my hand on my sword." },
    { id = "n_lock_steed", cat = "lock_steed", when = { class = "WARLOCK", aura = { 5784, 23161 } },
      text = "Your horse scorched the sand from the gate to my hall, and every sentry on the wall saw the hoofprints burn. The Twilight's Hammer rides things like that, so tether it outside the Hold before someone mistakes you for one of them." },
  },

  start = "hello",
  nodes = {
    d_old = {
      big = true,
      lines = { { id = "dr_ma_default", text = "Every night, around the fires, because the old war is the reason we are here at all. A thousand years ago our people held this desert's edge against the qiraji until the dragons sealed them behind the Scarab Wall, and the Arch Druid's own son died before that wall, which is partly why Darnassus sends us so little." } },
      choices = {
        { text = "Darnassus should send more, whatever the Arch Druid's grief.", next = "BACK", reply = "I have written as much, more politely, three times this year. The answers come back courteous and empty, and I go on asking.", fx = { align = { order = -1 } } },
        { text = "The Arch Druid has earned his distance from this place.", next = "BACK", reply = "Perhaps he has, and I would not wish his memories on anyone. But the silithid do not care what any of us have earned.", fx = { align = { order = 1 } } },
        { text = "What do the old druids say of his son?", next = "d_old2" },
        { text = "I had something else on my mind, Commander.", next = "BACK" },
      },
    },
    d_old2 = {
      lines = { { id = "dr_ma2_default", text = "That Valstann was young and eager, and begged his father to let him hold Southwind, and that the qiraji took him there. The oldest of the Hold's druids were at the Wall that day, and they speak of it the way one touches an old scar, briefly and then not again." } },
      choices = { { text = "I'd like to talk about something else, Commander.", next = "BACK", fx = { trait = { kind = 1 } } } },
    },
    op_fandral = {
      lines = {
        { id = "opf_q", text = "I don't ask, but travellers tell me anyway, and it helps me know which way the wind blows at home. You've likely heard Fandral Staghelm speak, so what do you make of the Arch Druid?" },
      },
      choices = {
        { text = "A strong leader. Darnassus needs his certainty while Malfurion sleeps.", next = "op_fandral_r1", fx = { affinity = 1, align = { order = 1 }, opinion = { fandral = "admire" } } },
        { text = "Proud and cold. He shut the tauren out of the Circle.", next = "op_fandral_r2", fx = { align = { order = -1 }, trait = { skeptical = 1 }, opinion = { fandral = "distrust" } } },
        { text = "Teldrassil was his idea. I'm not sure it was a good one.", next = "op_fandral_r3", fx = { trait = { curious = 1 }, opinion = { fandral = "mixed" } } },
        { text = "He's my Arch Druid, Commander, and I'll not speak against him.", next = "op_fandral_r4", fx = { opinion = { fandral = "loyal" } }, when = { race = "NightElf" } },
        { text = "I'd rather not speak of him, Commander.", next = "BACK" },
      },
    },
    op_fandral_r1 = {
      lines = {
        { id = "op_fandral_r1", text = "Certainty, yes, he has that in abundance. It's a useful thing in a war, and a heavy thing to argue with." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    op_fandral_r2 = {
      lines = {
        { id = "op_fandral_r2", text = "He opposed teaching them, and he lost that argument, which he has not forgotten. I'd keep that observation out of Darnassus if I were you." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    op_fandral_r3 = {
      lines = {
        { id = "op_fandral_r3", text = "Many of us wonder about the tree, quietly, though few would say so aloud in Darnassus. You'll find I'm one of the quiet ones." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    op_fandral_r4 = {
      lines = {
        { id = "op_fandral_r4", text = "Loyal, and careful about it. That's a good habit in Darnassus, and a better one in a war camp." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xpt_maralith = {
      big = true,
      lines = { { id = "xpt_maralith_default", text = "I'll gladly put you to work, but understand that the Hold is a druids' camp first and a fortress second, and my soldiers don't take orders from adventurers. Fight with us, follow the signals, and don't go chasing a hive on your own because you've counted five swords and think it enough." } },
      choices = {
        { text = "We'll follow your signals, Commander. The Hold's order comes first.", next = "BACK", reply = "You will be welcome on every wall and in every tent, and my captains will be glad to have allies who listen.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "We fight our own way. Just point us at the hives.", next = "BACK", reply = "The hives are south, and they will be glad to see you, but if you break my lines doing it, I will not be the one who rescues you.", fx = { align = { order = -1 } } },
        { text = "I'll ask about something else.", next = "BACK" },
      },
    },
    xcl_aq20 = {
      big = true,
      lines = { { id = "xcl_aq20_default", text = "Quiet is not empty, and the Circle has learned that lesson in blood. Natalia went out toward those hives to understand them, and I have spent every day since wondering whether the thing you killed ever knew her name." } },
      choices = {
        { text = "Grieve later, Commander. The hives must be burned while they're weak.", next = "BACK", reply = "You are right, and I know it, and still I find myself looking south every evening as if she might walk back over the dunes.", fx = { align = { order = 1 } } },
        { text = "Go and look for her. The Hold can spare you a day.", next = "BACK", reply = "The Hold can spare me, perhaps, but I am not sure I could bear what I might find, and so I stay and give orders instead.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "What drew your wife to the hives?", next = "xcl_aq202" },
      },
    },
    xcl_aq202 = {
      lines = { { id = "xcl_aq202_default", text = "Curiosity, at first, because she was the finest scholar in the Hold and the silithid were a puzzle she could not leave alone. Toward the end she spoke of voices under the sand, and I told myself it was only the heat." } },
      choices = {
        { text = "Voices under that sand mean nothing good. Be careful, Commander.", next = "BACK" },
      },
    },
    xfpala = {
      big = true,
      lines = { { id = "xfpala_default", text = "Where my wife has gone, and whether she lives. You have walked back from death with the Light in your hands, so perhaps you understand what it is to be lost and found, and perhaps you can tell me whether the Light finds everyone." } },
      choices = {
        { text = "The Light finds those who are sought, Commander. Keep hope.", next = "BACK", reply = "Elune grant that you are right, and that I will be there to see it when she is found.", fx = { align = { light = 1 } } },
        { text = "The Light didn't find me. I found it. Seek her yourself.", next = "BACK", reply = "Perhaps that is the lesson I needed, and perhaps one day I will have the courage to learn it the way you did.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Whether a mind that has been touched by something old and hungry can ever be called back, paladin. I ask for a friend, or so I tell myself, and the druids have no remedy, and the silithid do not wait while I search for one." } },
      choices = {
        { text = "The Light can mend what seems lost. Don't give up hope.", next = "BACK", reply = "I will try not to, for her sake, though every week the hope grows a little thinner and harder to hold.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Some things can't be called back. Duty must come first.", next = "BACK", reply = "I know, and that is the answer I give myself each morning, but it is a cold one to hear from someone else's mouth.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "By reading the sand as you would read a forest floor, for the hives send their scouts along the dunes before every swarm. Natalia could tell a silithid's track from a scorpid's at a glance, and forgive me, I did not mean to speak of my wife; watch the dunes for us, and tell my captain what you find." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Read the sand as you would a forest floor, for the hives send scouts along the dunes before every swarm, and tell my captain what you find. Your {pet} would serve the Hold well on the perimeter, for a beast's senses reach where a sentry's cannot." },
      },
      choices = {
        { text = "I'll report to your captain. The Hold needs order, not heroics.", next = "BACK", reply = "Then report to Vish Kozus, and he will be rude to you, which is how you will know he approves.", fx = { align = { order = 1 } } },
        { text = "I hunt alone and strike wherever I see fit.", next = "BACK", reply = "Then strike well, hunter, but remember that Vish Kozus cannot plan around numbers you never bring back.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xhcast = {
      big = true,
      lines = { { id = "xhcast_default", text = "Healers for the riders who come back from the hives, and steady hands that do not tremble at what they find in the sand. The silithid wound the body and the Twilight's Hammer wound the mind, and the Hold has too few who can mend either." } },
      choices = {
        { text = "Then put me where the wounded come in, Commander.", next = "BACK", reply = "They will come soon enough, and I am grateful, because the wounds from the hives turn bad faster than any I have known.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Let others nurse the broken. I'd rather see the cult suffer.", next = "BACK", reply = "The cult will suffer soon enough, but the riders who bleed in my tents need you more than the cult needs your anger.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Perhaps, if a rogue went where my scouts cannot, into the Twilight camps and the empty places in the south. I will not order anyone to look for my wife, {class}; the Hold comes first, and I must keep reminding myself of that." } },
      choices = {
        { text = "Duty first, Commander. The Hold needs you whole.", next = "BACK", reply = "You are right, and I am grateful to hear it, though it costs me more than you know to keep saying it myself.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Forget orders. I'll look for her myself.", next = "BACK", reply = "I cannot order you, and I cannot stop you, so I will only say that if you find her, I will owe you more than I can repay.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "I'll keep my eyes open.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Geologist Larksbane believes they stir the hives, and I have learned to trust her ear for stone. Something beneath the Scarab Wall is awake and listening, and I would rather a mage studied that than any of us fed it." } },
      choices = {
        { text = "Then let it be studied carefully, under the Circle's watch.", next = "BACK", reply = "That is my wish as well, and Larksbane will be glad of a careful mind beside her own.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Smash the crystals. Study is a luxury here.", next = "BACK", reply = "Perhaps you are right, but I have seen what breaks when the wrong thing is struck, and I would rather know first.", fx = { align = { order = -1 } } },
        { text = "I'll speak with Larksbane.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "I fear anyone who mistakes power for wisdom, and the cult is full of them. Fight beside us and you will be treated as any ally, but if I hear of something loose among the tents that should not be in this world, I will not ask whose it was." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "I fear anyone who mistakes power for wisdom, and the cult is full of them. You will be treated as any ally while you fight beside us, but I see your demon is loose among the tents this very moment, so keep it at your side, because I have not changed my mind about the rest." },
      },
      choices = {
        { text = "That's fair. What I keep answers to me, and to the Hold's peace.", next = "BACK", reply = "Fair is all I ask. You will be treated as any other at the Hold, and I hope the day never comes when I must remind you of it.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "The cult were weak. I am not.", next = "BACK", reply = "Many said the same before they knelt to the Hammer, so forgive me if I watch you a little more closely than the others.", fx = { align = { light = -1 } } },
        { text = "I understand, Commander.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_pt_maralith", tags = { "news" }, when = { party = { size = 4 } },
          text = "A full company at Cenarion Hold. Good, because the silithid don't come at us one at a time, and neither should anyone who goes out to meet them." },
        { id = "h_cl_aq20", tags = { "news" }, when = { cleared = "Ruins of Ahn'Qiraj" }, text = "They say you went into the Ruins of Ahn'Qiraj and that Ossirian the Unscarred lies broken in the sand. The Hold will sleep easier tonight, and perhaps, for once, so will I." },
        { id = "h_apaladin", when = { class = "PALADIN", faction = "Alliance" },
          text = "A paladin of the Alliance, at Cenarion Hold. You are welcome, as is anyone who will stand against the swarm, though I confess I hoped the Light might have answers I have not found." },
        { id = "h_roguecl", when = { class = "ROGUE" },
          text = "A rogue. Vish Kozus will have marked you before you reached the gate, so do not take it amiss if he watches you; he watches everyone twice since... since the dig went wrong." },
        { id = "h_magecl", when = { class = "MAGE" },
          text = "A mage. The arcane lies thick and strange in this desert, and the crystals out in the sand sing with it; Larksbane will tell you more than I can, if you have the patience for a dwarf." },
        { id = "h_prejlock", when = { class = "WARLOCK", prejudiced = true }, text = "I know the scent of the Legion, warlock; my people have remembered it for ten thousand years. Say what you have come to say, and then take that thing out of the Hold." },
        { id = "h_prejlock_over", when = { class = "WARLOCK", prejudiced = "overcome" }, text = "Ishnu-alah, and I find I mean it, which surprises me. Keep your shadow quiet, and we will speak as we have before." },
        { id = "h_lockcl", when = { class = "WARLOCK" },
          text = "You stand on the Circle's ground with something cold in your shadow. You are welcome so long as you fight what threatens the Hold, but the Twilight's Hammer began, I think, with people who were sure they could master what they summoned." },
        { id = "h_default", key = true,
          text = "I am Commander Mar'alith, and I hold this fort for the Cenarion Circle. From here we watch the hives, and the cult, and the wall our ancestors raised against something far worse than either, in a war my people still remember as if it were yesterday." },
        { id = "h_dearest", tags = { "news" }, when = { questActive = TODO_QUEST("Dearest Natalia") },
          text = "Have you been to the dwarves' camp yet? I keep thinking I should ride there myself, and then a report arrives, and another, and the day is gone." },
        { id = "h_maw", tags = { "news" }, when = { questActive = TODO_QUEST("Into The Maw of Madness") },
          text = "Hive'Regal lies to the south. I gave you an order I cannot carry out myself, {name}, and I'll not pretend it sits easily with me." },
        { id = "h_maw_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("Into The Maw of Madness"), days = 7 } },
          text = "I have read your report a dozen times, and I still can't make the words mean anything but what they say. She called on that name as she fought you, didn't she?" },
        { id = "h_purpose", tags = { "news" }, when = { questRecent = { TODO_QUEST("A Terrible Purpose"), days = 7 } },
          text = "The deserter's parchment has changed our battle plans more than any scout's report this season. We had thought the cult a nuisance at our flank, and it is nothing of the kind." },
        { id = "h_warm", when = { disposition = { min = 70 } },
          text = "There you are. I find the Hold steadier when you're in it, which is a strange thing to say of someone who's rarely here." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest of the Horde at Cenarion Hold. You are welcome here, as are all who stand against the swarm, though my thoughts wander to Natalia whenever I see a priest." },
        { id = "h_huntcl", when = { class = "HUNTER" },
          text = "A hunter. The Circle has need of keen eyes in this desert, for the silithid move beneath the sand where no sentry can follow them." },
        { id = "h_fpaladin", when = { class = "PALADIN", faction = "Horde" }, text = "A paladin of the Horde, and one of the Forsaken, at Cenarion Hold. You are welcome, as anyone is who stands against the swarm, though I confess I hoped the Light might have answers I have not found." },
        { id = "h_dd_vyral", tags = { "news" }, when = { questDone = TODO_QUEST("Vyral the Vile") }, text = "Huum Wildmane tells me Vyral the Vile is dead in his cave at Twilight's Run, and that you were the one who went in after him. The Twilight's Hammer will be slower to gather now, and that buys the Hold something I can never get enough of, which is time." },
      },
      again = {
        { id = "h_again", text = "Quickly, before the next runner finds me; even a kaldorei's patience has limits tonight." },
        { id = "h_again2", text = "I've a hundred things to see to, and all of them can wait a while." },
        { id = "h_again3", when = { timeOfDay = "night" }, text = "Ask what you like. I won't be sleeping for a while yet." },
      },
      choices = {
        { text = "What brings the Circle to this desert?", next = "circle" },
        { text = "You seem troubled, Commander.", next = "natalia" },
        { text = "What do you know of the Twilight's Hammer here?", next = "cult" },
        { text = "You must have good officers serving under you here.", next = "hold" },
        { text = "Natalia was a priestess. I'd like to understand her.", next = "priest", when = { class = "PRIEST" } },
        { text = "The Circle's druids stand with you, Commander.", next = "druid", when = { class = "DRUID" } },
        { text = "Our people sealed this place once, didn't they?", next = "kaldorei", when = { race = "NightElf" } },
        { text = "What will you do now, Commander?", next = "after", when = { questDone = TODO_QUEST("Into The Maw of Madness") } },
        { text = "My blade is yours, Commander.", next = "x_warrior", when = { class = "WARRIOR" } },
        { text = "The elements here are in torment, Commander.", next = "x_shaman", when = { class = "SHAMAN" } },
        { text = "A rogue might find out what happened on that dig.", next = "xrogue", when = { class = "ROGUE" } },
        { text = "What do the crystals have to do with the silithid?", next = "xmage", when = { class = "MAGE" } },
        { text = "You seem to fear people like me will join the Twilight's Hammer.", next = "xlock", when = { class = "WARLOCK" } },
        { text = "What does the Hold need from a priest, Commander?", next = "xhcast", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "How can a hunter best serve the Hold, Commander?", next = "xhuntcl", when = { class = "HUNTER" } },
        { text = "What answers are you looking for, Commander?", next = "xapala", when = { class = "PALADIN", faction = "Alliance" } },
        { text = "What answers do you seek from the Light, Commander?", next = "xfpala", when = { class = "PALADIN", faction = "Horde" } },
        { text = "Ossirian is dead, Commander. The Ruins are quiet for now.", next = "xcl_aq20", when = { cleared = "Ruins of Ahn'Qiraj" } },
        { text = "Put us to work, Commander. We'll hold the line.", next = "xpt_maralith", when = { party = { size = 4 } } },
        { text = "Do the Hold's druids still speak of the old war here?", next = "d_old", when = { class = "DRUID" } },
        { text = "I'll leave you to your work, Commander.", next = "END", fx = { affinity = 1, standing = { cenarion_hold = 1 } } },
      },
    },

    circle = {
      big = true,
      lines = {
        { id = "c_default", key = true, fx = { learn = { "cenarion_circle", "silithid", "ahn_qiraj" } },
          text = "The silithid. Their hives have swollen past anything the Circle has seen, and they spread further every season, south and east toward Tanaris and Un'Goro. Beyond them, behind the Scarab Wall, lies Ahn'Qiraj, which our ancestors sealed and which we have sworn will stay sealed." },
        { id = "c_purpose", when = { questDone = TODO_QUEST("A Terrible Purpose") },
          text = "The silithid first, but I've learned not to say 'only'. Thanks to you, we know the cult in the west is no sideshow, and I've had to move soldiers I could barely spare to watch them." },
      },
      choices = {
        { text = "Alliance and Horde, under one roof?", next = "circle_peace" },
        { text = "What lies behind the Scarab Wall?", next = "circle_wall" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    circle_peace = {
      lines = { { id = "cp_default", text = "The Circle serves the land, not a banner, as Malfurion taught us, and the bugs have never asked anyone's allegiance before they bite. The infantry keep the peace inside these walls, and they've had to remind a few hotheads of it rather firmly." } },
      choices = {
        { text = "Then I'll keep the peace here, whatever banner they fly.", next = "BACK", reply = "Welcome, then, and you will find the Hold a quieter place than most in this desert because of it.", fx = { affinity = 1, align = { order = 1 }, standing = { cenarion_hold = 1 } } },
        { text = "I'll keep it as long as they do, and not a moment longer.", next = "BACK", reply = "That is honest, at least, and I will take honesty over pretty promises, though I hope you never test the limit.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    circle_wall = {
      lines = { { id = "cw_default", text = "A city older than ours, and the things that built it. I wasn't on this sand when our people fought here, and those who were don't speak of it lightly; I've heard enough to want the wall to hold until the sand buries it." } },
      choices = {
        { text = "I doubt the whole Circle agrees on that.", next = "circle_fandral" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    circle_fandral = {
      lines = { { id = "cf_default", text = "The Circle agrees on very little these days, between Darnassus and Moonglade. But on Silithus, at least, the Arch Druid and the Keeper both send me soldiers, and I don't ask either of them what they say about the other." } },
      choices = {
        { text = "What do you think of Staghelm yourself?", next = "op_fandral" },
        { text = "That's diplomatic of you.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },

    natalia = {
      big = true,
      lines = {
        { id = "n_default", key = true, fx = { learn = { "natalia" } },
          text = "Forgive me. My wife, Natalia, is missing. She came here with the Circle's expedition, a priestess who loved old ruins more than was good for her, and she was last seen walking south toward Bronzebeard's camp under a waning moon." },
        { id = "n_dearest_done", when = { questDone = TODO_QUEST("Dearest Natalia") },
          text = "You've heard the dwarves' tale, so you know as much as I do now. She went into Hive'Regal, and the bugs let her pass, and I can't make myself understand either half of that." },
        { id = "n_maw_done", when = { questDone = TODO_QUEST("Into The Maw of Madness") },
          text = "You found her, and you did what I asked of you. I don't regret the order, {name}, but I'll grieve it for the rest of my days." },
      },
      choices = {
        { text = "Tell me about her.", next = "nat_who" },
        { text = "She must have been acting strangely before she left.", next = "nat_before" },
        { text = "I'll find her, Commander.", next = "BACK", fx = { affinity = 2, trait = { brave = 1 } }, when = { questBefore = TODO_QUEST("Into The Maw of Madness") } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    nat_who = {
      lines = { { id = "nw_default", text = "Quick, curious, impossible to keep in a tent. She was the first of us to join the dwarves when they went digging in the hives, and she came back from every trip with sand in her hair and some new carving she wanted to show me." } },
      choices = {
        { text = "You must miss her terribly.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    nat_before = {
      lines = { { id = "nb_default", text = "For weeks she spoke to herself when she thought no one was near, and when I asked, she told me she was perfectly well and must be allowed to go on with her work. She was so certain that I let it be." } },
      choices = {
        { text = "Did you actually believe her, Commander?", tag = "Persuade", next = "nat_doubt",
          check = { pass = { any = { { disposition = { min = 65 } }, { class = "PRIEST" }, { trait = "kind" } } } },
          fail = { next = "nat_duty", fx = { affinity = -1 } } },
        { text = "Madness can hide very well behind calm.", next = "BACK", fx = { trait = { skeptical = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    nat_doubt = {
      big = true,
      lines = { { id = "nd_default", text = "No. I saw her three times, talking to the empty air as if someone answered, and each time I told myself it was prayer, because I wanted it to be. I've commanded soldiers for centuries, and I looked away from the one thing in front of me." } },
      choices = {
        { text = "You loved her. That isn't a failing.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "Then don't look away again, Commander.", next = "BACK", fx = { affinity = 1, trait = { stern = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    nat_duty = {
      lines = { { id = "nu_default", text = "What I believed is my own affair. I'm bound to this post whatever I believe, and the Hold doesn't stop needing me while I grieve." } },
      choices = { { text = "Of course, Commander.", next = "BACK" } },
    },

    cult = {
      big = true,
      lines = {
        { id = "cu_default", key = true, fx = { learn = { "twilights_hammer" } },
          text = "They've raised camps across the west of the desert and they chant at their stones day and night. Larksbane is reading their tablets, and the Wildmane brothers watch them for me, but I confess I had thought them a nuisance at our flank and no more." },
        { id = "cu_purpose", when = { questDone = TODO_QUEST("A Terrible Purpose") },
          text = "Your deserter's parchment cured me of thinking them a nuisance. They have a purpose here, and orders from something above them, and I've changed our plans to meet it." },
      },
      choices = {
        { text = "They must want something here in Silithus.", next = "cult_want" },
        { text = "Strike now, Commander, before they're ready.", next = "BACK", reply = "You may be right, and my captains say the same, but every time we strike, the cult moves its stones and laughs.", fx = { align = { order = -1 }, opinion = { twilights_hammer = "strike" } } },
        { text = "Learn their plans first. Then strike where it hurts.", next = "BACK", reply = "That is Larksbane's counsel too, and I am inclined to follow it, because a blow struck blind is a blow wasted.", fx = { align = { order = 1 }, opinion = { twilights_hammer = "patience" } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    cult_want = {
      lines = { { id = "cw2_default", text = "Huum Wildmane thinks their rituals and the crystals in the sand are tied together somehow. What I know is that they welcome every calamity as if it were good news, and a desert full of hives is the best news they've had in years." } },
      choices = {
        { text = "Then the bugs and the cult may be allies.", next = "BACK", fx = { trait = { curious = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    hold = {
      lines = {
        { id = "ho_default", text = "Captain Kozus commands the guard from the watchtower. Windcaller Proudhorn keeps us fed and supplied, Geologist Larksbane listens to the stones, the Wildmane brothers watch the cult, and Aurel Goldleaf makes whatever we ask of her. Layo Starstrike keeps Valor's Rest for us at the top of the Un'Goro road." },
      },
      choices = {
        { text = "Tell me about Captain Kozus.", next = "hold_vish" },
        { text = "Is anyone else working out in this desert?", next = "hold_dwarves" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hold_vish = {
      lines = { { id = "hv_default", text = "He's the finest blade in the Hold and the worst at pretending he isn't worried about me. If he's rude to you, he likes you; if he's polite, keep your hand near your sword." } },
      choices = { { text = "I'll remember that.", next = "BACK", fx = { trait = { witty = 1 } } }, { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    hold_dwarves = {
      lines = { { id = "hd_default", fx = { learn = { "explorers_league" } },
        text = "Brann Bronzebeard's people, digging in the ruins for Ironforge's explorers, though Brann himself has wandered off again, I'm told. Natalia spent more time at their camp than at ours, toward the end." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },

    priest = {
      big = true,
      lines = {
        { id = "pr_default", text = "She served Elune as a priestess, and she healed half this fort at one time or another. I've no head for prayers, so I can't tell you what she studied, only that she read by lamplight long after I'd given up and slept." },
        { id = "pr_spells", when = { questDone = TODO_QUEST("Dearest Natalia") },
          text = "The dwarves say she screamed them into flight and then tore at their minds with words they could hear inside their skulls. You know those prayers better than I do, priest: are they a priestess's prayers?" },
      },
      choices = {
        { text = "They're shadow, Commander, and shadow is only a tool.", next = "BACK", reply = "Perhaps they are only a tool, but I watched them change her, and I cannot think of them as only that.", fx = { affinity = 1, align = { light = -1 } } },
        { text = "Those are shadow's prayers. No servant of Elune should know them.", next = "BACK", reply = "That is what I fear most, and what I cannot bring myself to say aloud when I sit by her empty desk.", fx = { align = { light = 1 } } },
        { text = "Can someone come back from that?", next = "priest_back" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    priest_back = {
      lines = {
        { id = "pb_default", text = "I was going to ask you that. Tell me the truth when you know it, and not before; I would sooner wait for it than live on a kind word." },
        { id = "pb_after", when = { questDone = TODO_QUEST("Into The Maw of Madness") },
          text = "You've answered that already, in the only way it could be answered. I don't blame you for it, and I'd thank you not to blame yourself." },
      },
      choices = { { text = "I understand, Commander.", next = "BACK", fx = { affinity = 1 } } },
    },

    druid = {
      lines = { { id = "dr_default", text = "Then the Circle sent me the right sort. This land has been sick for a thousand years, and the hives are the fever; I don't expect to cure it in one lifetime, even a kaldorei's, but I mean to stop it spreading." } },
      choices = {
        { text = "Burn the hives, and the wild will heal itself.", next = "BACK", reply = "You may be right, and it would be a mercy to see it, though the land has been sick so long I am not sure it remembers health.", fx = { align = { order = -1 } } },
        { text = "The land needs keepers, Commander, and soldiers too.", next = "BACK", reply = "It does, and it needs both, which is why I wear a commander's armour and sleep under a druid's roof.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    kaldorei = {
      lines = { { id = "ka_default", fx = { learn = { "ahn_qiraj" } },
        text = "We did, a thousand years ago, at a cost the old ones still won't count aloud. The wall at Ahn'Qiraj is our people's work, and every day it holds is a day their sacrifice still means something." } },
      choices = {
        { text = "Tell me about that war.", next = "kaldorei_war" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    kaldorei_war = {
      lines = { { id = "kw_default", text = "The War of the Shifting Sands, they call it, though I've never heard anyone who fought in it call it anything at all. The insects came out of the south like a tide, and we drove them back behind the wall and sealed it, and then we went home and tried very hard to forget." } },
      choices = { { text = "Then we'll remember it for them.", next = "BACK", fx = { affinity = 1 } }, { text = "Let me take this in another direction.", next = "BACK" } },
    },

    after = {
      big = true,
      lines = {
        { id = "af_default", key = true, fx = { learn = { "cthun" } },
          text = "Hold this fort, as I always have, and learn what C'Thun is before it learns any more about us. Larksbane and the dwarves are working on those crystals, and I mean to give them every soldier they ask for." },
      },
      choices = {
        { text = "She wasn't herself at the end, Commander.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "What is C'Thun?", next = "after_name" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    after_name = {
      lines = { { id = "an_default", text = "I don't know, and that frightens me more than anything you could have said. Whatever it is, it sits somewhere behind that wall, and it can reach through stone to whisper to a priestess who only wanted to read old carvings." } },
      choices = { { text = "Then we'll find out together.", next = "BACK", fx = { affinity = 1, trait = { brave = 1 } } }, { text = "I would rather hear about something else.", next = "BACK" } },
    },
    x_warrior = {
      lines = {
        { id = "xw_default", text = "My soldiers are spread thinner than I would wish, and each of them stands between this Hold and the hives, as the Sentinels once stood between Ashenvale and the Legion. A warrior who keeps the peace in my courtyard and fights where I send them serves me better than any number of promises." },
        { id = "xw_watch", when = { origin = "nightelf_auberdine_watch" }, text = "You carry yourself like one of the Auberdine watch. Then you already know how long a night can be when you are counting soldiers who have not returned." },
      },
      choices = {
        { text = "I'll go where you send me, Commander.", next = "BACK", reply = "Then go to Vish Kozus, and he will send you where the line is thinnest, which is everywhere tonight.", fx = { affinity = 2, align = { order = 1 }, standing = { cenarion_hold = 1 } } },
        { text = "I'll fight where I judge best, Commander.", next = "BACK", reply = "Then judge well, warrior. I have lost three captains this season who judged badly, and the hives did not give any of them a second chance.", fx = { affinity = -1, align = { order = -1 } } },
        { text = "I had something else on my mind, Commander.", next = "BACK" },
      },
    },
    x_shaman = {
      lines = {
        { id = "xsh_default", text = "The Circle's druids say the same of the land, and now the Horde's shamans say it of the stones and the wind; I have stopped believing it a coincidence. Tell Windcaller Proudhorn or the Wildmanes what you hear, for I confess I no longer have the patience to listen well." },
      },
      choices = {
        { text = "What is the cult doing out there?", next = "cult" },
        { text = "I'll tell them what the spirits say.", next = "BACK", fx = { affinity = 1, standing = { cenarion_hold = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
  },

  persuade = {
    admire = {
      success = {
        { id = "s1", text = "You are generous, and I thank you, though the praise belongs to the Sentinels and druids who hold these walls with me. I will see that it reaches them, for they hear little enough of it." },
        { id = "s2", text = "It has been some time since anyone spoke to me of anything but casualties and supply. Your words are kindly meant, and I find I am glad of them." },
      },
      fail = {
        { id = "f1", text = "I have commanded soldiers for a very long time, and I know the sound of a compliment that has an errand behind it. Speak to me plainly, for the Hold has no hours to spare." },
        { id = "f2", text = "Forgive me, but fine words fall strangely on my ears of late, and I cannot find it in me to answer them. If you have need of something, ask it." },
      },
    },
    taunt = {
      success = {
        { id = "s1", text = "Hah. It has been long since anyone dared speak to me so, and I had grown too grave for my own good without it. You have spirit, and this Hold has need of spirit." },
        { id = "s2", text = "You are bold, to prod at a commander in his own hall, and yet I would sooner have boldness than the frightened silence most bring back from the hives. Very well, you have my ear." },
      },
      fail = {
        { id = "f1", text = "I have borne a great deal these past weeks, and I will not add mockery to it. Remember that you stand in Cenarion Hold as a guest, and conduct yourself as one." },
        { id = "f2", text = "There are soldiers dying in the sand a short ride from this hall, and you would spend your wit on me. I think less of you for it, {class}." },
      },
    },
    intimidate = {
      success = {
        { id = "s1", text = "Stay your hand. I see that you would carry this through, and I will not have blood spilled inside these walls while the swarm waits outside them. Tell me what it is you want of me." },
        { id = "s2", text = "You have the bearing of one who has done terrible things and would do them again, and I have learned not to dismiss that. Let us speak as allies, then, since the Hold can afford no other kind." },
      },
      fail = {
        { id = "f1", text = "I listen every night to the hives humming beneath the moon, and I have not left my post. You will find there is very little left in me to frighten." },
        { id = "f2", text = "My people stood against the Legion when the world was young, and I stand now within sight of the Scarab Wall. Put away your threats, for they are small beside what I already fear." },
      },
    },
  },
  blurts = {
    { id = "bl1", text = "The Twilight's Hammer hold three camps across this desert, and the officers keep the wind stones close. Every stone is a door for something worse." },
    { id = "bl2", text = "The hives all tunnel toward the city behind the Scarab Wall, and I believe something inside is calling them. I have written to Fandral, and he has not answered." },
    { id = "bl3", text = "I still send a scout each month to the hive where Natalia was taken, though I have told the Circle I stopped. I cannot bring myself to stop looking for whatever took her mind." },
  },
  confides = {
    { id = "cnf_1", text = "Hive'Regal lies in the south, nearest the Scarab Wall, and it was the last place anyone saw Natalia. If you go there, go with friends and go by daylight." },
    { id = "cnf_2", text = "The Sentinels on the southern road report less than they see, because they know what it does to me. Ask Vish Kozus for the true count, and he will give it to you." },
    { id = "cnf_3", text = "Rutgar and Frankal at Bronzebeard's Encampment saw her last. They tell it as a comic tale, but listen past the jokes, for it is the truest account I have." },
  },
  topics = {
    grievance = {
      { id = "gv1", text = "The Hold needs those it can rely on, and I have learned I cannot rely on you. I do not have time to pretend otherwise." },
      { id = "gv_prej", when = { grudge = "prejudice" }, text = "My forebears died at Hyjal to drive the Legion from this world, and you call its servants to your side. I will not forgive that for the Circle's sake." },
      { id = "gv_wronged", when = { grudge = "wronged" }, text = "You spoke of my wife as if she were a soldier's tale, something to shrug at over a fire. She was my wife, and I will not hear her spoken of so." },
      { id = "gv_values", when = { grudge = "values" }, text = "The Circle holds this desert for the sake of balance, and you treat it as a hunting ground for your own glory. I see it, and Elune sees it." },
    },
    amends = {
      { id = "am1", text = "Burn the Twilight's camps, and let the Hold's sentries speak for you. I will listen to them sooner than to you." },
      { id = "am_wronged", when = { grudge = "wronged" }, text = "Speak her name with respect, once, and mean it. That is all I have left to ask of anyone." },
    },
    spite = {
      { id = "sp1", text = "I think you came to Silithus for glory, and the desert will give you a grave instead. I will not send my Sentinels to dig it." },
      { id = "sp_prej", when = { grudge = { worst = "prejudice" } }, text = "I think the Twilight's Hammer began with people very like you, who thought they could bind darkness and walk away. None of them walked away." },
    },
    knows = {
      { id = "tp_knows", text = "Every scout's report crosses my table before it goes to Moonglade. I'll tell you what I can of any of these." },
      { id = "tp_knows_warm", when = { disposition = { min = 70 } }, text = "You've earned straight answers in this Hold. Ask about any of these, and I'll hold nothing back that I'm free to give." },
    },
    background = {
      { id = "tp_bg", text = "I've fought more wars than I care to name, and I came to the Circle late, when I'd learned that soldiers alone don't save anything. Now I command the Circle's soldiers, which I suppose is a joke at my own expense." },
      { id = "tp_bg2", text = "A commander of the Circle, and a husband, for as long as I'm allowed to be both.", next = "natalia" },
    },
    advice = { { id = "tp_ad", text = "Never sleep near a hive's mouth, however tired you are; the ground itself carries their footsteps. And whatever you hear out there under the moon, don't answer it." } },
    natalia = {
      { id = "tp_natalia", text = "My wife. You've heard, then; the whole Hold has, I suppose.", next = "natalia" },
      { id = "tp_natalia2", text = "She'd have liked you. She liked anyone who asked questions." },
    },
    twilights_hammer = { { id = "tp_hammer", text = "A cult that prays for the end of the world, camped in the one desert where the world might oblige them.", next = "cult" } },
    silithid = { { id = "tp_silithid", text = "There are three great hives, Hive'Ashi, Hive'Zora and Hive'Regal, and a thousand small ones, and all of them louder than last month.", fx = { learn = { "silithid_hives" } } } },
    ahn_qiraj = { { id = "tp_aq", text = "The city behind the wall, and the reason this fort exists at all. Pray you never see the inside of it." } },
    cenarion_circle = { { id = "tp_circle", text = "We serve the land and keep its balance, as Malfurion taught, and the land is in danger here. That's all the politics I have time for." } },
    cthun = { { id = "tp_cthun", text = "A name my wife shouted at you as she died. I'll learn what it means if it's the last thing this Hold does." } },
    silithid_hives = { { id = "tp_silithid_hives", text = "The hives are spreading, slowly, and they all tunnel toward the old city in the south. We burn them back, and next season they're there again." } },
    bronze_dragonflight = { { id = "tp_bronze_dragonflight", text = "The old songs say a bronze dragon helped seal the city a thousand years ago, and then left, and nobody has seen it since. I'd like very much to ask it why it left." } },
    malfurion = { { id = "tp_malfurion", text = "Malfurion sleeps, and Fandral leads the Circle in his stead, and I serve where Fandral sends me. I do not think the Arch Druid knows how bad it is out here." } },
    tyrande = { { id = "tp_tyrande", text = "High Priestess Tyrande keeps Darnassus, and she has sent Sentinels south to hold this desert with us. I pray to Elune for my wife every night." } },
    elune = { { id = "tp_elune", text = "Natalia used to say Elune hears everything, even in the desert. I hope she is right, because I have been saying a great deal." } },
    emerald_dream = { { id = "tp_emerald_dream", text = "The druids of the Circle walk in the Dream, and some of them say the Dream is uneasy. I have no time for dreams, not while my wife is missing." } },
    thrall = { { id = "tp_thrall", text = "The Horde sends its warriors here as the Alliance does, and they fight beside us against the swarm. I am grateful, and I keep them on opposite sides of the Hold." } },
    _gated = {
      { id = "gt1", text = "That is not a matter I will speak of with one I scarcely know, and I ask that you not press me. Perhaps in time." },
      { id = "gt2", text = "Forgive me, but I keep that to myself, and to those who have earned this Hold's trust. You have not yet had the chance." },
    },
    _none = { { id = "tp_none", text = "I'm afraid that's outside my reports. Larksbane or the Wildmanes might know, Elune willing." } },
    regard = {
      { id = "rg_1", text = "I think you are one of the few who come back from the desert still themselves, {name}, and I have learned to value that above any sword." },
      { id = "rg_2", text = "You listen when I speak of the hives, and you do not look away when I speak of my wife. Few in the Hold can manage both, and I am grateful for it." },
      { id = "rg_earned", when = { fondness = "earned" }, text = "You have gone where I could not send my own Sentinels and come back with the truth, however hard it was. I do not forget a debt like that, and I do not intend to." },
      { id = "rg_light", when = { alignment = { axis = "light", min = 30 } }, text = "There is something of Elune's light about you, and in this desert I notice it the way a thirsty man notices water. Natalia would have seen it in you at once." },
      { id = "rg_priest", when = { class = "PRIEST" }, text = "You remind me of her a little, and I find I do not mind it as much as I thought I would. That may be the kindest thing I can say to anyone just now." },
    },
    confide = {
      { id = "cf_1", text = "I keep Natalia's field notes in a chest beneath my cot, and I have not been able to read past her first weeks here. Her hand changes after that, and I am afraid of what I will find." },
      { id = "cf_2", text = "I am no longer certain I am the right one to command this Hold, but there is no one in Moonglade I would trust to take it from me." },
    },
    trust = {
      { id = "tr_1", text = "Vish Kozus, before anyone, for he has never once told me a comfortable lie. The Wildmane brothers next, because they watch the cult while the rest of us watch the hives." },
      { id = "tr_2", text = "Trust Larksbane's ears and Layo Starstrike's heart, and trust the Sentinels on the walls to do their duty. Beyond the gate, trust no one in a twilight robe, however lost they seem." },
    },
    watchout = {
      { id = "wo_1", text = "Watch for anyone who wanders the sand alone and talks to the air. I have seen that once already, and I told myself it was prayer." },
      { id = "wo_2", text = "Beware the crystals near the hives, for the silithid gather thickest wherever they hum. And never camp downwind of a Twilight fire, because they post their watchers where the smoke hides them." },
    },
    worries = {
      { id = "wy_1", text = "That Natalia is alive, and that she is not, and I cannot tell you which frightens me more. I lie awake weighing one against the other until the moon sets." },
      { id = "wy_2", text = "That Darnassus will not see what is gathering here until it is too late. I have written to the Arch Druid until my ink ran dry, and the answers grow shorter each time." },
    },
    hopes = {
      { id = "hp_1", text = "I hope to bring her home, whatever is left of her, and lay her somewhere green beneath the moon. After that I would be content to hold this wall until I fall." },
      { id = "hp_2", text = "That the Scarab Wall holds for another thousand years, and that no one in this Hold ever has to learn what lies behind it." },
    },
    favor = {
      { id = "fv_1", text = "If you go near Hive'Regal, look for any sign of her, a scrap of robe or a word scratched in the stone. Bring it to me and to no one else." },
      { id = "fv_2", text = "Sit with Vish Kozus a while, when he comes down from the tower. He carries more of this Hold than he admits, and he will not hear it from me." },
    },
    friendship = {
      { id = "fr_1", text = "I do, {name}, and I had thought this desert had taken the last of my friendships with it. Elune is kinder than I gave her credit for." },
      { id = "fr_2", text = "You are a friend to me and to this Hold, and to Natalia too, though she never had the chance to meet you." },
      { id = "fr_al", when = { fondness = "alignment", alignment = { axis = "order", min = 30 } }, text = "We are alike, you and I, keeping to our duty when it would be easier to break. That is a firmer bond than most, and I am glad of it." },
    },
    never_told = {
      { id = "nt_1", text = "Some nights I walk to the edge of the Hold and listen to the hives for her voice. I have never heard it, and I do not know whether to be grateful." },
      { id = "nt_2", text = "When the agent brought word of her, my first thought was not of Natalia but of the Hold, and who would hold it if I went after her. I have never forgiven myself that thought." },
    },
  },
}

P:NPC {
  key = "larksbane", id = TODO_NPC("Geologist Larksbane"), name = "Geologist Larksbane",
  bible = "bibles/silithus.md", role = "scholar", tier = "major",
  communities = { "cenarion_hold" }, temper = { "steady", "gentle" }, values = { "curious", "patient", "honest" },
  race = "Dwarf", likesTone = "polite",
  notices = { "race", "class", "craft", "lock_soulstone", "lock_stones" },

  impression = {
    first = "She says the rocks of Silithus are humming.",
    third = "{name} met Geologist Larksbane, who studies the humming crystals of Silithus for the Cenarion Circle.",
  },

  greetings = {

    { id = "g_rep1", when = { rep = { faction = "Cenarion Circle", min = "Honored" } }, text = "You again, and with the Circle's good word behind you. That makes you the only reliable thing in this desert." },
    { id = "g_default", text = "Mind the crates, friend; half of them are full of rocks, and the other half are full of more interesting rocks." },
    { id = "g_back", when = { metBefore = true }, text = "Back again? Come and listen to this sample and tell me I'm imagining things." },
    { id = "g_night", when = { timeOfDay = "night" }, text = "It's quieter at night, so ye can hear it properly. Shh, now." },
    { id = "g_away", when = { away = 14 }, text = "Ye've been gone {away}, an' the hum's grown louder in that time, I'd swear it on my hammer an' my good name both. Come an' listen, an' tell me I'm wrong." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "Ye've grown a fair bit since ye last came by my crates, an' I can feel it the way I feel a seam o' good ore. The crystals might take notice o' ye now, so mind yerself near them." },
    { id = "g_word_persuaded", when = { word = "persuaded" }, text = "I hear ye talked someone at the Hold round tae yer view, which is more than I've managed wi' the Circle about my crystals. Mebbe ye could put in a word for a dwarf wi' a feelin'." },
  },

  notice = {
    { id = "n_mage", cat = "class", when = { class = "MAGE" },
      text = "A mage! Come and stand by the samples a moment and tell me if your fingers tingle, because mine have been tingling all week." },
    { id = "n_dwarf", cat = "race", when = { race = "Dwarf" },
      text = "A face from home! I'm about tae talk yer ear off, so brace yerself; the elves are lovely, but none of them knows a geode from a gallstone." },
    { id = "n_miner", cat = "craft", when = { profession = { "Mining" } },
      text = "Ye've got thorium dust on your boots and slime on your gloves, so you've been in the tunnels. Did ye hear anything strange down there, besides the bugs?" },
    { id = "n_priest", cat = "class", when = { class = "PRIEST" },
      text = "A priest, eh? Natalia used to sit where you're standing. She said the crystals sounded like a choir a long way off, and I didn't like the way she smiled when she said it." },
    { id = "n_lock_soulstone", cat = "lock_soulstone", when = { class = "WARLOCK", carrying = { 5232, 16892, 16893, 16895, 16896 } },
      text = "Is that a soulstone ye're carryin'? Bless me, the facets on it are near perfect, though I'd rather not think on what's sittin' inside waitin' for its owner tae die." },
    { id = "n_lock_stones", cat = "lock_stones", when = { class = "WARLOCK", carrying = { 5522, 13602, 13603, 1254, 13699, 13700, 13701 } },
      text = "A spellstone, unless I'm mistaken, an' my crystals started hummin' a half-note sharper when ye walked in. Keep it in yer pack, if ye don't mind, because I've no idea what they'd make of each other." },
  },

  start = "hello",
  nodes = {
    op_magni = {
      lines = {
        { id = "opm_q", text = "Ironforge sends me letters and no help, and every letter has the king's seal on it. You've been through the mountain, so I'll ask ye straight: what do ye make of King Magni?" },
      },
      choices = {
        { text = "A good king. He holds the Alliance together as much as anyone.", next = "op_magni_r1", fx = { affinity = 1, align = { order = 1 }, opinion = { magni = "admire" } } },
        { text = "He forgets the dwarves who work far from the throne.", next = "op_magni_r2", fx = { affinity = 1, align = { order = -1 }, opinion = { magni = "distant" } } },
        { text = "Kings are kings. I'd rather trust the stone.", next = "op_magni_r3", fx = { trait = { witty = 1 }, opinion = { magni = "mixed" } } },
        { text = "He's my king, and there's none better under the mountain.", next = "op_magni_r4", fx = { affinity = 2, opinion = { magni = "loyal" } }, when = { race = "Dwarf" } },
        { text = "I've never met the man, Larksbane.", next = "BACK" },
      },
    },
    op_magni_r1 = {
      lines = {
        { id = "op_magni_r1", text = "Aye, he does, and he's a fine dwarf to share a drink with, they say. I only wish he'd spare a few for Silithus." },
      },
      choices = {
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    op_magni_r2 = {
      lines = {
        { id = "op_magni_r2", text = "Ye've been reading my letters, I think! Still, he's got a whole kingdom to look after, and I've only got a desert full of humming rocks." },
      },
      choices = {
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    op_magni_r3 = {
      lines = {
        { id = "op_magni_r3", text = "Now that's a geologist's answer! The stone never lies, though it does mumble an awful lot down here." },
      },
      choices = {
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    op_magni_r4 = {
      lines = {
        { id = "op_magni_r4", text = "Spoken like a true Bronzebeard! I'll raise my next mug to him, and to ye." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "They hum near anythin' with a bit o' power in it, which worries me more than it pleases me. Down in the hives the bugs guard them like treasure, an' I've a nasty feelin' the crystals are listenin' tae somethin' much older than the Light or any o' us." } },
      choices = {
        { text = "Then the crystals should be destroyed before they spread.", next = "BACK", reply = "Aye, maybe, but if ye smash one an' it screams, I'll want tae know about it before ye smash another.", fx = { align = { order = -1 } } },
        { text = "Study them carefully first. Rash work gets diggers killed.", next = "BACK", reply = "That's a dwarf's answer, an' it's mine too, because I've seen what rushing does tae a mine an' a mind alike.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Not to yer arm, but maybe to yer head, because I've watched silithid fight like they'd gone mad around them, and I'd not like to learn what that hum does to a body standing too close. If ye're holding a line near the crystals, keep yer wits about ye and yer shield up." } },
      choices = {
        { text = "A clear head holds the line. I'll keep my discipline.", next = "BACK", reply = "Aye, that's the way, an' if ye feel the hum in your teeth, step back, because that's when the madness starts.", fx = { align = { order = 1 } } },
        { text = "Let the madness come. Fury's served me well enough.", next = "BACK", reply = "It might serve ye well against an orc, but against the crystals it'll serve ye up tae the bugs on a plate.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Aye, I'd stake my hammer on it, though the Circle wants proof before it'll believe a dwarf with a feeling. Their tracks circle the crystals like moths round a lamp, and a good tracker could map the whole pull of them, if they were brave enough to follow." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Aye, their tracks circle the crystals like moths round a lamp, and a good tracker could map the whole pull of them. Watch how {pet} acts near the crystals, too, because a beast hears what I can only feel through my boots." },
      },
      choices = {
        { text = "Study the crystals carefully before anyone acts on them.", next = "BACK", reply = "Aye, that's my thinking, an' I'll be glad tae have ye mapping their tracks while I take the readings.", fx = { align = { order = 1 } } },
        { text = "Smash the crystals and be done with the mystery.", next = "BACK", reply = "Ye can smash one if ye like, but I'll be standin' well back, because I've no idea what they'll do when they break.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xhcast = {
      big = true,
      lines = { { id = "xhcast_default", text = "I'd like tae know that masel', because they hum for the Twilight's Hammer too, an' I'd hate tae think ye had anythin' in common wi' them. It's somethin' in yer power, Light or shadow, an' the rocks o' Silithus are listenin' for it." } },
      choices = {
        { text = "Then let them hear the Light, and nothing the cult brings.", next = "BACK", reply = "Aye, an' I'll pray ye're right, because I'd hate tae think the stones have already made their choice.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Shadow speaks louder here. Perhaps the stones prefer it.", next = "BACK", reply = "That's exactly what worries me, an' I'll thank ye not tae test it anywhere near my samples.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Aye, they can, through the sand, an' they swarm a heavy walker faster than ye'd believe. A light step gets ye closer tae the crystals, an' that's where I need samples taken, before the hum gets any louder." } },
      choices = {
        { text = "I'll get your samples, quick and quiet.", next = "BACK", reply = "Bless ye, an' tread light, because the bugs can feel a heavy step through half a league o' sand.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I'd rather burn the hives and be done with it.", next = "BACK", reply = "Burn them if ye can, but the crystals will still be there when the smoke clears, an' I'd like tae know why.", fx = { align = { order = -1 } } },
        { text = "I'll mind my feet.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "I think they're connected tae somethin' big an' old an' angry, an' I'd sooner not find out what. Whatever it is, it's no' from the same place as whatever follows ye, mind, but it's no' friendly either, so keep that thing well away from it." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "I think they're connected tae somethin' big an' old an' angry, an' I'd sooner not find out what, though yer demon's starin' at that cluster like it does know. Whatever's in them is no' demonic, mind, but it's no' friendly either, so call it off before it gets curious." },
      },
      choices = {
        { text = "I'll keep it away. Caution is wise.", next = "BACK", reply = "Good, an' I'll sleep easier for it, because I've a feeling that wee beast o' yours would only make it angrier.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "I'd like to see what my companion makes of it.", next = "BACK", reply = "Then ye'll do it far from my camp, an' if the creature comes back with its eyes glowin', don't bring it near me.", fx = { align = { light = -1 } } },
        { text = "That's unsettling.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Both, I fear, though the land's slower to complain. The ground round the big clusters has gone dead as slag, not a root nor a beetle in it, and I can't say whether the stones did that or only moved in after something else did." } },
      choices = {
        { text = "Study them first. Breaking what we don't understand is how deserts start.", next = "BACK", reply = "Aye, that's a wise head on ye, because I've seen deserts made that way, an' Silithus is proof enough.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Smash the lot. Some things aren't worth understanding.", next = "BACK", reply = "Ye might be right, an' I'll not stop ye, but I'll be the one taking notes while ye swing the hammer.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_apaladin", when = { class = "PALADIN" },
          text = "A paladin, aye! Stand still a moment, would ye, for I've a mind tae see whether the crystals hum louder near the Light or quieter, an' ye're the first holy sort tae walk in." },
        { id = "h_roguecl", when = { class = "ROGUE" },
          text = "A rogue, aye? Then ye'll have quiet feet, an' I'll need 'em, because the bugs out by the crystals feel every footstep in the sand." },
        { id = "h_lockcl", when = { class = "WARLOCK" },
          text = "When ye listen tae those crystals, does the hum sound like anythin' ye've heard before? Ye've the look o' someone who listens tae strange things, an' it's no natural sound tae me." },
        { id = "h_ss_resolved", tags = { "news" }, when = { thread = { id = "silithus_stirring", state = "resolved" } },
          text = "Ye've been talkin' tae the bronze fellow, I hear. He told me once that the hum's older than my whole clan, an' I've counted it a bit more respectfully since." },
        { id = "h_default", key = true,
          text = "Can ye hear that? It's the crystals out in the sand, and the hum gets louder every day I'm here. I'm the Circle's geologist, for my sins, and I'm fair sure those stones are what's driving the bugs out of their heads." },
        { id = "h_mystery", tags = { "news" }, when = { questActive = TODO_QUEST("The Twilight Mystery") },
          text = "The fragments are scattered around that ruined camp in the northwest, and the elementals there won't make it easy. Bring me every bit ye can find, and we'll see what the cult was so keen to write down." },
        { id = "h_deserter", tags = { "news" }, when = { questActive = TODO_QUEST("The Deserter") },
          text = "Have ye found the hermit yet? He's jumpy, I'm told, so don't go stomping up to his door like a dwarf on market day." },
        { id = "h_purpose", when = { questDone = TODO_QUEST("A Terrible Purpose") },
          text = "The Commander's moved most of the patrols west on the strength of that parchment, and I can't say I blame him. I just wish the cult's terrible purpose had been a bit less terrible." },
        { id = "h_prism", tags = { "news" }, when = { questRecent = { TODO_QUEST("Unraveling the Mystery"), days = 7 } },
          text = "I've barely put that prism down since ye brought it. The outer layer turns, ye see, and only when it lines up with the marks inside does the message come through, which is clever, and I hate it." },
        { id = "h_warm", when = { disposition = { min = 70 } },
          text = "There's my favourite pair of ears! Pull up a crate, the comfortable one with the agate in it." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest o' the Horde! Ye'll not mind if I ask ye tae hold still a moment, because the stones in my satchel have started hummin' since ye walked in." },
        { id = "h_warcl", when = { class = "WARRIOR" },
          text = "A warrior, aye, and ye've the look of someone who'd swing at a crystal if it hummed at ye wrong. Please don't, because I need them in one piece." },
        { id = "h_huntcl", when = { class = "HUNTER" },
          text = "A hunter! Ye'll have noticed the silithid don't walk straight out there, then, all twitchy and turned about, like something's pulling at them." },
        { id = "h_druidcl", when = { class = "DRUID" }, text = "A druid of the Circle, and about time too. Ye'll feel the crystals better than my instruments do, I'd wager, so tell me if they make yer teeth ache as well." },
      },
      again = {
        { id = "h_again", text = "There's rocks to sort, {g:lad|lass}, but they're nae going anywhere; they've waited since the titans set them down." },
        { id = "h_again2", text = "It's nice to talk to something that answers back." },
      },
      choices = {
        { text = "Do the crystals harm the land, or only the bugs?", next = "xdruid", when = { class = "DRUID" } },
        { text = "What is that humming?", next = "crystals" },
        { text = "A geologist seems an odd fit for the Circle.", next = "work" },
        { text = "What do the cult's tablets say?", next = "tablets", when = { questDone = TODO_QUEST("The Twilight Mystery") } },
        { text = "What's the Twilight's Hammer doing with stones?", next = "tablets", when = { questBefore = TODO_QUEST("The Twilight Mystery") } },
        { text = "A dwarf, this far from the mountains?", next = "dwarf", when = { race = "Dwarf" } },
        { text = "I hear something in the crystals too.", next = "priest_hum", when = { class = "PRIEST" } },
        { text = "This ore's coated in some kind of slime.", next = "mining", when = { profession = { "Mining" } } },
        { text = "What did the prism tell you?", next = "prism", when = { questDone = TODO_QUEST("Unraveling the Mystery") } },
        { text = "Those crystals hum with arcane power, don't they?", next = "x_mage", when = { class = "MAGE" } },
        { text = "The earth spirits are speaking here. Can't you hear them?", next = "x_shaman", when = { class = "SHAMAN" } },
        { text = "I'd guess the silithid can feel footsteps through the sand.", next = "xrogue", when = { class = "ROGUE" } },
        { text = "You think the crystals hold a dark power? I might know it.", next = "xlock", when = { class = "WARLOCK" } },
        { text = "The stones seem to hum when a priest comes near.", next = "xhcast", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "Those crystals look like a danger to fighters, Larksbane.", next = "xwarcl", when = { class = "WARRIOR" } },
        { text = "Have the crystals changed how the silithid move, Larksbane?", next = "xhuntcl", when = { class = "HUNTER" } },
        { text = "The crystals seem to answer the Light, Geologist.", next = "xapala", when = { class = "PALADIN" } },
        { text = "I'll let you get back to your rocks.", next = "END" },
      },
    },

    crystals = {
      big = true,
      lines = {
        { id = "c_default", key = true, fx = { learn = { "silithid", "silithid_hives" } },
          text = "Great glyphed things, standing in the sand and down in the hives, and they all hum like a forge bellows. The closer ye get, the angrier the silithid are, so either the bugs are guarding them or the crystals are telling the bugs what to do." },
      },
      choices = {
        { text = "Those crystals ought to be destroyed.", next = "crystals_break" },
        { text = "Is the hum getting faster, too?", tag = "Persuade", next = "hum_count",
          check = { pass = { any = { { disposition = { min = 65 } }, { race = "Dwarf" }, { class = "PRIEST" } } } },
          fail = { next = "hum_shrug", fx = { affinity = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    crystals_break = {
      lines = { { id = "cb_default", text = "Maybe, with enough powder and a fool to light it, but I'd sooner know what they are first. Breaking a thing ye don't understand is how the Dark Irons got a fire lord in their basement." } },
      choices = { { text = "Fair point.", next = "BACK", fx = { trait = { cautious = 1 } } }, { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    hum_count = {
      big = true,
      lines = { { id = "hc_default", text = "Aye, it is, and I've told no one but you. There's a beat under the hum, slow at first, and I've counted it every night for a month; it's quicker now, like something counting down, and I can't prove a word of it to the Commander." } },
      choices = {
        { text = "Then keep counting. I believe you.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "The Commander should hear this anyway.", next = "BACK", fx = { affinity = 1, trait = { stern = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hum_shrug = {
      lines = { { id = "hs_default", text = "A hum's a hum, friend. I'll tell ye when I've got numbers, and not a moment before; geologists don't trade in hunches." } },
      choices = { { text = "Right, then.", next = "BACK" } },
    },

    work = {
      lines = { { id = "w_default", text = "The druids know trees and beasts better than anyone living, but this trouble's in the stone, and they had the sense to ask someone who knows stone. Between the crystals, the red ones out by the cult's camps and the ore down in the tunnels, I've never been so busy or so worried." } },
      choices = {
        { text = "Why would druids trust a dwarf with this?", next = "work_why" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    work_why = {
      lines = { { id = "ww_default", text = "One question, that's all the Commander asked me when I arrived: would I tell him bad news straight. I said aye, an' here I am. I dinnae pretend to know more than I do, which is rarer than ye'd think among scholars." } },
      choices = { { text = "That's a good answer.", next = "BACK", fx = { affinity = 1 } }, { text = "Can we turn to something else?", next = "BACK" } },
    },

    tablets = {
      lines = {
        { id = "t_default", fx = { learn = { "twilights_hammer" } },
          text = "There was a camp of Twilight's Hammer cultists northwest of here, until something blew it to kindling and left elementals walking where the tents stood. They wrote everything on clay tablets, and I'd give a lot to know what was worth writing down out there." },
        { id = "t_done", when = { questDone = TODO_QUEST("The Twilight Mystery") },
          text = "I can read every word on those fragments, and not one sentence makes sense, which means it's a code. The cult does that; whoever knows the key is the only one who can tell us what they're up to." },
      },
      choices = {
        { text = "Someone must be able to break their code.", next = "deserter" },
        { text = "Burn the tablets. The cult's words poison whoever reads them.", next = "BACK", reply = "Aye, I've thought about it, but they're the only clue we've got, so I'll read them in small doses with a strong ale beside me.", fx = { align = { light = 1 } } },
        { text = "Read every word. Knowledge is a weapon, whatever its source.", next = "BACK", reply = "That's the scholar's way, an' I'll do it, but I'll be readin' wi' one eye shut, just in case.", fx = { affinity = 1, align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    deserter = {
      lines = { { id = "d_default", fx = { learn = { "ortell" } },
        text = "A man who used to wear their robes and ran off, called Ortell, hiding out in the hills east of the hives. The cult wants him dead, which makes him the best friend we're likely to get." } },
      choices = {
        { text = "A deserter is hard to trust.", next = "deserter_trust" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    deserter_trust = {
      lines = { { id = "dt_default", text = "Trusted to hate the people hunting him, aye, and out here that passes for a code. Whether ye'd leave your purse with him is another matter." } },
      choices = {
        { text = "If he's turned his back on them, I'll take his word.", next = "BACK", reply = "That's generous, an' maybe ye're right, but I'd still count my tools after he's been near them.", fx = { align = { honor = 1 } } },
        { text = "Use him, then watch him closely.", next = "BACK", reply = "Aye, that's the dwarf's way, an' I'd add a lock on your pack while ye're at it.", fx = { align = { honor = -1 }, trait = { cautious = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    dwarf = {
      lines = { { id = "dw_default", text = "Ironforge has never minded its miners wandering, so long as they send home samples. I came for a season to look at the thorium seams and stayed when the crystals started singing, and now I'd not leave if the King himself wrote to me." } },
      choices = {
        { text = "You must miss the mountain in this heat.", next = "dwarf_home" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    dwarf_home = {
      lines = { { id = "dh_default", text = "Every day it's this hot, which is every day. But stone's stone wherever ye find it, and this stone's got more to say than any I've met." } },
      choices = {
        { text = "What do you think of King Magni?", next = "op_magni" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    priest_hum = {
      lines = {
        { id = "ph_default", text = "Ye do? Then I'll ask ye what I asked Natalia: does it sound like words to you, or only like a hum? She said words, and I wish she'd said a hum." },
      },
      choices = {
        { text = "Only a hum. I'm sure of it.", next = "BACK", fx = { affinity = 1, trait = { cautious = 1 } } },
        { text = "Words, I think, though I can't make them out.", next = "BACK", fx = { trait = { curious = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    mining = {
      lines = { { id = "mi_default", text = "Silithid leavings, mostly, and something in it I can't name. The thorium underneath is the best I've seen, which is the desert's idea of a joke: the richest seams sit right where the bugs nest." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    prism = {
      lines = { { id = "pz_default", text = "That the crystals are how something talks to the silithid, from a very long way off, and that the key to listening in isn't anything we can lay hands on yet. The one clue on the surface looks grim, and I'll say no more until I'm sure." } },
      choices = { { text = "I'll be ready when you are.", next = "BACK", fx = { affinity = 1, trait = { brave = 1 } } }, { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    x_mage = {
      lines = {
        { id = "xm_default", text = "Arcane, ye say? I'd taken it for the stone itself, but ye mages hear things in a rock that a geologist only feels in her back teeth. Put your hand on one, then, and tell me whether it's louder for ye than it was last week." },
      },
      choices = {
        { text = "It's louder. And it doesn't feel like anything of ours.", next = "x_mage_louder" },
        { text = "I hear nothing but stone.", next = "BACK", fx = { trait = { skeptical = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    x_mage_louder = {
      lines = { { id = "xml_default", text = "Aye, that's what I was afraid of, and I'll thank ye not to say it so loud near the commander's tent. Write down what ye felt, every word, and leave it on my table, because two of us noticing is the start of proof." } },
      choices = {
        { text = "I'll write it all down.", next = "BACK", fx = { affinity = 2, trait = { curious = 1 } } },
        { text = "I had something else on my mind, Larksbane.", next = "BACK" },
      },
    },
    x_shaman = {
      lines = {
        { id = "xs_default", text = "I hear the stone, which isn't quite the same as hearing spirits, though I'll grant ye they might be one thing with two names. Whatever's in those crystals is making the ground restless, and if your spirits have an opinion on the humming, I'd dearly like to hear it." },
        { id = "xs_dwarf", when = { race = "Dwarf", class = "SHAMAN" }, text = "A dwarf who talks to the stone and hears it talk back! My granddad would've called that a tall tale told over ale, but here ye stand, so I'm not too proud to ask what it says." },
      },
      choices = {
        { text = "The stone is afraid. It doesn't like what the crystals carry.", next = "BACK", fx = { affinity = 2, trait = { curious = 1 } } },
        { text = "The spirits keep their counsel from outsiders.", next = "BACK", fx = { affinity = -1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
  },

  persuade = {
    admire = {
      success = {
        { id = "s1", text = "Oh, go on with ye! The elves are very polite, but not a one of them has ever said a kind word about my rocks, so I'll treasure that." },
        { id = "s2", text = "That's good of ye tae say, an' I'll admit a dwarf likes tae hear her work's been noticed. Come an' look at this sample, since ye clearly have an eye." },
        { id = "s3", when = { race = "Dwarf" }, text = "Now that's praise from someone who knows granite from gravel, so I'll take it at full weight. It's a rare treat tae hear it in a proper accent, too." },
      },
      fail = {
        { id = "f1", text = "Ye needn't polish me like a gemstone, friend, for I've sorted true ore from fool's gold all my life an' I can tell which one that was. Just ask me straight." },
        { id = "f2", text = "That's kindly put, but I'm a geologist, an' I only trust what rings true when I tap it. That one rang a wee bit hollow." },
      },
    },
    taunt = {
      success = {
        { id = "s1", text = "Ha! Aye, I'm a daft dwarf who talks tae rocks, an' I've heard it from half the Hold, though none said it wi' yer nerve. Ye'd do well in an Ironforge tavern." },
        { id = "s2", text = "Cheeky, aren't ye? Good, because I've been starved for a proper argument since I left the mountain, an' the druids only ever sigh at me." },
      },
      fail = {
        { id = "f1", text = "Laugh if ye like, but the stones under yer boots are hummin' louder every day, an' I'm the only one here countin'. I've no patience for folk who mock what they haven't bothered tae listen to." },
        { id = "f2", text = "I've a rock hammer in my hand an' a long day behind me, so that was poorly timed. Mind yer tongue around my samples." },
      },
    },
    intimidate = {
      success = {
        { id = "s1", text = "Easy, now, there's no call for that. I'm a geologist an' not a soldier, an' I've enough keepin' me awake at night without ye addin' tae it, so tell me what ye're after." },
        { id = "s2", text = "All right, ye've made my hands shake, an' they're the steadiest hands in the Hold. I'll not argue wi' ye, so ask yer question an' let me get back tae my crates." },
      },
      fail = {
        { id = "f1", text = "I sat a week beside Hive'Ashi wi' naught but a listenin' rod for company, so ye'll understand that a scowl doesnae rattle me. Away wi' ye until ye can be civil." },
        { id = "f2", text = "Dwarves are made o' the same stuff as the mountain, friend, an' ye can lean on a mountain all day long. Ye'll only tire yerself out." },
      },
    },
  },
  blurts = {
    { id = "bl1", text = "The crystals nearest Hive'Ashi hum lowest, an' the silithid gather thickest around them. Whatever drives the bugs, it's in the stone." },
    { id = "bl2", text = "Hermit Ortell in the eastern hills can read the cult's writing, an' he'll do it for anyone who brings him their scraps. The Hammer'd pay well to know where he hides." },
    { id = "bl3", text = "I've written to Ironforge three times about what I'm hearin' here, an' nobody's answered. I'm beginnin' to think the Explorers' League doesn't want to know." },
  },
  confides = {
    { id = "cnf_1", text = "The silithid follow the crystals' note more than any scent, so if ye need to slip past a hive, keep to the side farthest from the hummin' stones." },
    { id = "cnf_2", text = "The Twilight's Hammer pry crystals loose by the cartload an' haul them west to their camps. Follow the drag marks in the sand an' ye'll find their stores." },
    { id = "cnf_3", text = "The stone in the eastern hills round Ortell's cave is dead quiet, no hum at all. If yer head's ringin' from the hives, rest up there an hour an' it'll clear." },
  },
  topics = {
    grievance = {
      { id = "gv1", text = "I'm a patient dwarf, friend, and ye've worn that patience down to the bedrock. I'll say no more than that." },
      { id = "gv_wronged", when = { grudge = "wronged" }, text = "Ye laughed at the hum like I was a daft old woman talkin' to rocks. I am talkin' to rocks, but I'm not daft, an' ye might have listened." },
      { id = "gv_values", when = { grudge = "values" }, text = "Ye smash things to see what's inside them, an' then ye leave the pieces lying. That's no way to treat a desert, nor a dig site." },
      { id = "gv_tone", when = { grudge = "tone" }, text = "Ye talk to me like I'm a hired digger with a pick. I've a doctorate from the Hall of Explorers, if it matters to ye, an' it should." },
    },
    amends = {
      { id = "am1", text = "Bring me crystal samples from near the hives, whole an' unchipped. That would mend more than ye'd think." },
      { id = "am_wronged", when = { grudge = "wronged" }, text = "Sit with me at night an' listen to the stones, properly, for an hour. Then tell me I'm imaginin' it." },
    },
    spite = {
      { id = "sp1", text = "I think ye've a head harder than any rock in this desert, an' far less interesting. There, I've said it, an' I'll not take it back." },
      { id = "sp_values", when = { grudge = { worst = "values" } }, text = "I think ye'd crack open the Scarab Wall itself just to see what fell out. Somebody like ye is how the world ends, friend." },
    },
    knows = {
      { id = "tp_knows", text = "Rocks, bugs and cultists, in about that order of how much I like them. Ask away." },
      { id = "tp_knows_warm", when = { disposition = { min = 70 } }, text = "For you, I'll even put down the hammer. What would ye know?" },
    },
    background = { { id = "tp_bg", text = "A geologist from Ironforge who goes wherever the rocks are strangest. The Circle needed someone to tell them what this desert's made of, and nobody else wanted the job." } },
    advice = { { id = "tp_ad", text = "Never sleep with your ear to the ground out here. Ye'll dream things ye don't want to have dreamed." } },
    silithid = { { id = "tp_silithid", text = "Clever, for bugs, and cleverer near the crystals. That's the part that keeps me up at night.", next = "crystals" } },
    twilights_hammer = { { id = "tp_hammer", text = "They write a lot down for people who claim to want the world to end. I'd like to read it all." } },
    ortell = { { id = "tp_ortell", text = "The deserter in the eastern hills. Bring him something to decode and he'll be your friend for life, or at least until the cult finds him." } },
    natalia = { { id = "tp_natalia", text = "She sat with me and listened to the stones, and she heard more than I did. I've wondered since whether that's what started it." } },
    silithid_hives = { { id = "tp_silithid_hives", text = "The hives aren't built, they're grown, and the rocks around them hum like a struck bell. I've sat beside Hive'Ashi with a listening rod for a week, and the note keeps getting lower." } },
    cthun = { { id = "tp_cthun", text = "Natalia shouted it, they tell me, a name I'd never heard and don't much like the shape of. The rocks don't say names, but they've been saying something for a long time." } },
    bronze_dragonflight = { { id = "tp_bronze_dragonflight", text = "The old stories say the bronze dragons sealed the city in the south with a scepter. I'm a geologist, so I don't believe stories, but I'd like to see the scepter." } },
    magni = { { id = "tp_magni", text = "Magni would want to know what I'm finding here, and I'd tell him if I could get a letter out of this desert. The post comes once a fortnight, if the wind riders aren't eaten." } },
    uldaman = { { id = "tp_uldaman", text = "Uldaman's stones hum too, in a different key, older and calmer. I spent a season there, and I'd give anything to have it back instead of this." } },
    _gated = {
      { id = "gt1", text = "I'll keep that tae myself for now, if it's all the same tae ye. I don't share such things wi' folk I've only just met." },
      { id = "gt2", text = "That's not somethin' I talk about wi' strangers, friend. Come back when we know each other better, an' I might." },
    },
    _none = { { id = "tp_none", text = "If it isn't a rock, I'm the wrong dwarf to ask, and that's the long and short of it." } },
    regard = {
      { id = "rg_1", text = "I think ye're a rare one, friend, for ye ask about the stones an' then actually wait for the answer. Most folk are already lookin' at the door." },
      { id = "rg_2", text = "Ye've a steady head on ye, an' out here that's worth more than a fine axe. I'd put my name to ye in front of the whole Hold." },
      { id = "rg_dwarf", when = { race = "Dwarf" }, text = "Ye're a proper child o' the mountain, an' it does me good to hear a dwarven voice that isnae my own. This desert's no' kind to our kind, so we'd best stick together." },
      { id = "rg_honor", when = { alignment = { axis = "honor", min = 30 } }, text = "Ye tell the truth even when it costs ye, an' I've seen it cost ye. A geologist values that above gold, because the rock never lies an' neither should we." },
    },
    confide = {
      { id = "cf_1", text = "I press my ear to the samples at night an' count the hum, like a midwife countin' a heartbeat. I write the numbers in a wee book that nobody else has seen." },
      { id = "cf_2", text = "I'm no' half so sure of myself as I sound at the commander's table. Half my findings are guesses wearin' a good coat, an' I'm hopin' the other half'll catch up." },
    },
    trust = {
      { id = "tr_1", text = "The commander, always, for he's an honest elf even in his grief. An' the Wildmane lads, though they'll argue the hind legs off a kodo about whether the land or the bugs matter more." },
      { id = "tr_2", text = "Trust Ortell wi' the cult's writing an' nothin' else, mind. He means well, but he couldnae keep his own instructions straight if ye tied them to his beard." },
    },
    watchout = {
      { id = "wo_1", text = "Watch the ground near the big crystals, for it's thinner than it looks, wi' hollows beneath where the bugs have been diggin'. I've lost a good pick that way, an' nearly a leg." },
      { id = "wo_2", text = "Dinnae sleep wi' yer head on the sand near a hive. I mean that, friend, for the dreams ye get there are no' yer own." },
    },
    worries = {
      { id = "wy_1", text = "That the hum is countin' down to somethin', an' that I'll work out what it is about a day too late. That's the whole of it, an' it's plenty." },
      { id = "wy_2", text = "That Natalia heard somethin' in the stones I taught her to listen to. If I started her down that road, I'll carry it to my grave." },
    },
    hopes = {
      { id = "hp_1", text = "I hope to go home to Ironforge wi' a book under my arm the Explorers' League cannae ignore. An' then I hope to sleep for a month somewhere wi' proper stone overhead." },
      { id = "hp_2", text = "That one day the hum stops, an' I can say I was wrong about all of it. I'd be glad to be wrong, an' that's no' a thing a scholar says lightly." },
    },
    favor = {
      { id = "fv_1", text = "Bring me a crystal shard from near Hive'Zora, whole an' unchipped, if ye pass that way. I'd like to hear whether its note matches the others." },
      { id = "fv_2", text = "If ye're ever in Ironforge, knock at the Hall of Explorers an' ask whether they've read my letters. Dinnae let them fob ye off, mind." },
    },
    friendship = {
      { id = "fr_1", text = "Aye, an' a good one, {name}. I've few enough friends who'll sit wi' me an' listen to a rock, so ye're precious to me whether ye like it or no'." },
      { id = "fr_2", text = "Ye're as near kin as I've got south o' the mountains. That's the truth, an' I'll stand by it at any table ye like." },
      { id = "fr_earned", when = { fondness = { best = "earned" } }, text = "After all the samples ye've hauled back for me, an' the fights it took to get them? Ye're a friend for life, an' I'll hear no argument." },
    },
    never_told = {
      { id = "nt_1", text = "I never finished my doctorate, whatever I've told folk. The Hall gave me the title to get me out o' their archives, an' I was too proud to turn it down." },
      { id = "nt_2", text = "Some nights I hear a voice under the hum, no' words exactly, but somethin' patient. I've never said so aloud, for fear o' endin' up like Natalia." },
    },
  },
}

P:NPC {
  key = "proudhorn", id = TODO_NPC("Windcaller Proudhorn"), name = "Windcaller Proudhorn",
  bible = "bibles/silithus.md", role = "questgiver", tier = "quest",
  communities = { "cenarion_hold" }, temper = { "steady", "proud" }, values = { "dutiful", "practical" },
  notices = { "race", "class", "kit", "lock_armor" },

  impression = {
    first = "She is certain of victory, provided the supplies hold.",
    third = "{name} met Windcaller Proudhorn, the tauren druid who keeps Cenarion Hold supplied.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "The winds carry your name kindly around the Hold, {class}, and I am glad to hear it. Come, sit with me a while." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You return. The winds have told me of you, and I am not sure I like what they say, so speak plainly." },

    { id = "g_rep1", when = { rep = { faction = "Cenarion Circle", min = "Honored" } }, text = "The winds carry your name around the Hold now, and they carry it kindly. Come and sit by me." },
    { id = "g_default", text = "Welcome to Cenarion Hold, {class}. If you've come to lend a hand, I have several needing lent, and the Earth Mother knows I can't spare a single one." },
    { id = "g_back", when = { metBefore = true }, text = "Good to see you again. The caravans have been safer since your last visit, and I keep a tally, as carefully as my grandmother counted the herd." },
    { id = "g_done", when = { questDone = TODO_QUEST("Stepping Up Security") }, text = "The worms have learned to keep their distance from the road, {name}, and I know whom to thank." },
  },

  notice = {
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "Earth Mother keep you, child of the plains. This sand is hard on hooves, but it remembers being grassland, if you listen closely." },
    { id = "n_druid", cat = "class", when = { class = "DRUID" },
      text = "A druid of the Circle. You'll want to report to the Commander, but you'll want to eat first, and that, I can arrange." },
    { id = "n_kit", cat = "kit", when = { durability = { max = 0.3 } },
      text = "Your armour's half in pieces. Vargus at the forge can see to that, and you'll see to it before you go back out." },
    { id = "n_lock_armor", cat = "lock_armor", when = { class = "WARLOCK", aura = { 687, 696, 706, 1086, 11733, 11734, 11735 } },
      text = "My kodo will not stand still while you wear that dark hide, and she has carried grain past scorpids without blinking. Stand by the wagons where she cannot see you, and we will get along well enough." },
  },

  start = "hello",
  nodes = {
    d_together = {
      big = true,
      lines = { { id = "dr_pht_default", text = "Better than in Moonglade, if you'll believe it, because the silithid don't care whose druid they're biting. We eat from the same pot and stand the same watches, and I have seen a kaldorei elder carry a wounded young tauren druid back through the gate on her own back, which does more for the Circle than any council has." } },
      choices = {
        { text = "Then the Hold is what the whole Circle ought to be.", next = "BACK", reply = "Provided we live long enough to teach it to the others, yes. I'd like Darnassus and the Bluff to see that gate one day.", fx = { affinity = 1, align = { order = -1 }, opinion = { druids = "balance" } } },
        { text = "War makes allies. Peace will see them apart again.", next = "BACK", reply = "Perhaps, and I won't pretend I haven't wondered it myself. But the ones who were at that gate won't forget it, assuming they live to be old.", fx = { align = { order = 1 }, opinion = { druids = "wary" } } },
        { text = "Let me take this another way, Windcaller.", next = "BACK" },
      },
    },
    op_circle = {
      lines = {
        { id = "opc_q", text = "Alliance and Horde both supply this fort, and both grumble that the Circle asks too much of them. You've carried our crates, so tell me: what do you think of the Cenarion Circle?" },
      },
      choices = {
        { text = "The Circle stands above the war. That makes it worth supporting.", next = "op_circle_r1", fx = { affinity = 2, align = { honor = 1 }, opinion = { cenarion_circle = "admire" } } },
        { text = "It talks about balance and asks everyone else to bleed for it.", next = "op_circle_r2", fx = { affinity = -1, align = { honor = -1 }, opinion = { cenarion_circle = "distrust" } } },
        { text = "It's useful, as long as both sides keep showing up.", next = "op_circle_r3", fx = { trait = { practical = 1 }, opinion = { cenarion_circle = "useful" } } },
        { text = "I'm a druid, Windcaller. The Circle is my home.", next = "op_circle_r4", fx = { affinity = 2, opinion = { cenarion_circle = "loyal" } }, when = { class = "DRUID" } },
        { text = "I'll carry crates and leave the opinions to you.", next = "BACK" },
      },
    },
    op_circle_r1 = {
      lines = {
        { id = "op_circle_r1", text = "That's the spirit the supply lines run on. I'll note you down as a reliable carter, which from me is high praise." },
      },
      choices = {
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    op_circle_r2 = {
      lines = {
        { id = "op_circle_r2", text = "Everyone bleeds out here, druid and soldier alike, and the silithid don't keep a ledger of whose blood it was. I'll still take your crates." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    op_circle_r3 = {
      lines = {
        { id = "op_circle_r3", text = "Useful is exactly the word I'd use in my reports, and the only one the Commander reads closely." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    op_circle_r4 = {
      lines = {
        { id = "op_circle_r4", text = "You'll understand why I count grain carts as carefully as any worm. The Circle is only as strong as its supply." },
      },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xdsham = {
      big = true,
      lines = { { id = "xdsham_default", text = "They tear at the air like a beast at a snare, and my caravans suffer for it. Horde or Alliance, a shaman who can calm the winds is worth more to me than a dozen guards." } },
      choices = {
        { text = "I'll calm what I can, Windcaller.", next = "BACK", reply = "Then the winds will thank you, and my caravans will thank you more, because they have been walking blind for weeks.", fx = { align = { light = 1 } } },
        { text = "Calming is too slow. Strike at the cult that stirs them.", next = "BACK", reply = "The cult is the root, yes, but calming the winds keeps my carts on the road while you go and cut the root.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "Supply, mostly, which is where wars are won. The cult raids our carts on the road from Un'Goro, and I would like to know which of their camps has been sending the raiders, before I lose another load of grain to people who want the world to end." } },
      choices = {
        { text = "I'll find their camp and report it to the Hold.", next = "BACK", reply = "Good, and I will see the Hold acts on it, provided the report comes back in your own words.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Leave it to me. They won't raid anything again.", next = "BACK", reply = "Then I will not ask how, provided the carts arrive, and I will count it a victory either way.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Patience, chiefly, assuming you can stand in the heat and watch an empty road for hours without wandering off after a scorpid. The worms take a cart from beneath, so a guard who keeps his eyes on the sand is worth ten who charge the dunes." } },
      choices = {
        { text = "Holding the road matters more than chasing glory.", next = "BACK", reply = "Spoken like one who understands supply, and I would rather have a single patient guard than ten glorious ones.", fx = { align = { order = 1 } } },
        { text = "Better to kill the worms in their nests than wait.", next = "BACK", reply = "You may be right, provided you can find the nests, which no one has yet, so I will wait for your report.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xhcast = {
      big = true,
      lines = { { id = "xhcast_default", text = "Grain comes in by caravan, and every wagon must be guarded across the open sand, where the silithid like to rise up beneath the wheels. A healer on the supply road is worth a dozen carts, because a driver who lives keeps driving." } },
      choices = {
        { text = "I'll ride with the next caravan, Windcaller.", next = "BACK", reply = "Then the drivers will be glad, and so will I, because a healer on the road saves more than any guard.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Caravans make easy targets. Let soldiers forage for themselves.", next = "BACK", reply = "Provided they could, they would, but this land gives nothing, and every soldier foraging is a soldier not fighting.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "They've soured them; there's no better word. Storms rise out of nowhere near the Twilight camps and scatter my supply carts across the dunes, and a windcaller who can't call the wind is, I'm sorry to say, a quartermaster." } },
      choices = {
        { text = "Then the summoners must be stopped before the next cart.", next = "BACK", reply = "Agreed, and provided you can find the summoners, I will see to it that the carts roll in your wake.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "The winds will settle on their own. Send more carts.", next = "BACK", reply = "More carts, provided I had them, but every one I send is one less to replace, so I would rather the winds were stilled.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "They come up beneath the carts, assuming the sand is soft enough, and take wagon and driver both. A mage who can strike them from a distance keeps the carts rolling, and while the carts roll, the Hold stands." } },
      choices = {
        { text = "I'll protect your carts. Supplies win wars.", next = "BACK", reply = "Then the Hold will be grateful, and so will I, provided you bring the drivers back too.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Let the drivers fend for themselves.", next = "BACK", reply = "They cannot fend, friend, they can only drive, and a cart with no driver is a cart that never arrives.", fx = { affinity = -1, align = { order = -1 } } },
        { text = "I'll keep an eye on the worms.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "I would trust anyone who has proven reliable, assuming the proof is in the counting. Every crate that reaches the Hold is a victory, and I do not much care what defended it, provided it doesn't eat the grain." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "I would trust a warlock who has proven reliable, assuming the proof is in the counting, and I see you have brought your guard along. Every crate that reaches the Hold is a victory, so let {pet} defend the wagons, if it must, but keep it out of the grain sacks, because I count those too." },
      },
      choices = {
        { text = "I'll prove myself reliable, crate by crate.", next = "BACK", reply = "Then I will count your crates as carefully as any, and I suspect they will add up well in your favour.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I'll guard what I like, when I like.", next = "BACK", reply = "Then I will count you out of my plans, provided you do not mind, because I cannot plan around a guard who comes and goes.", fx = { affinity = -1, align = { order = -1 } } },
        { text = "I'll keep my companion out of the grain.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Provided the supply carts keep reaching us, the healers keep the wounded on their feet and the hives don't learn to dig faster than we do, then yes, I'm quite certain of it. It is a great many provisos, I'll admit, but a war is mostly provisos." } },
      choices = {
        { text = "Careful planning wins wars. Your provisos are the right ones.", next = "BACK", reply = "I am glad to hear it, because most soldiers think my provisos are only fretting, and they are not.", fx = { align = { order = 1 } } },
        { text = "Wars are won by nerve, Windcaller, not by ledgers.", next = "BACK", reply = "Nerve wins battles, perhaps, but ledgers win wars, and I have watched many brave armies starve in the field.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Often enough that I count the drivers as carefully as the sacks, because the silithid hear the wheels through the sand and come up beneath them. A paladin riding beside the carts would steady the drivers, provided the paladin doesn't mind the dust." } },
      choices = {
        { text = "Guarding the carts is honest work, and I'd be glad of it.", next = "BACK", reply = "Then the drivers will be very glad of you, provided you can keep up, because the carts move faster than they look.", fx = { align = { order = 1 } } },
        { text = "I'd rather take the fight to the hives than guard grain.", next = "BACK", reply = "Then go, and I will send the grain without you, provided the hives leave any carts for me to send.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "dr_ph_seasoned", when = { class = "DRUID", minLevel = 55 },
          text = "Another druid for the Hold, and a seasoned one, Earth Mother be thanked. The Circle sends its young to Moonglade and its strong to me, and I can always use the strong, provided they eat what the carts bring and don't complain about the sand in it." },
        { id = "h_kills", tags = { "news" }, when = { killed = { name = { "Hive'Ashi", "Hive'Zora", "Hive'Regal" }, min = 50 } },
          text = "My scouts report the hives are quieter on the near side, and the worm counts have dropped for the first time this season. That is your doing, I think, and it means the grain carts get through." },
        { id = "h_roguecl", when = { class = "ROGUE" },
          text = "A rogue at Cenarion Hold. The swarm cannot be outwitted the way men can, but the Twilight's Hammer can, and the Hold has use for anyone who keeps their footsteps light." },
        { id = "h_shamancl", when = { class = "SHAMAN", faction = "Horde" }, text = "A shaman of the Horde! The Hold is glad of you, and so am I, because the winds have been foul since the cult began its summonings, and every caravan I send needs fair weather." },
        { id = "h_magecl", when = { class = "MAGE" },
          text = "A mage, provided you can keep the sand out of your robes, will be a great help to the supply lines. Fire is very effective against the larger worms." },
        { id = "h_lockcl", when = { class = "WARLOCK" },
          text = "You have a shadow that does not move quite like the rest of you. Provided it fights the silithid and not the supply carts, I see no reason we cannot work together." },
        { id = "h_default", key = true,
          text = "From this fort we strike at the silithid where they're strongest, and while we hold it, I'm convinced we cannot lose. Provided, of course, the supplies keep coming, which is where I come in; a herd that eats well walks far." },
        { id = "h_lines", tags = { "news" }, when = { questActive = TODO_QUEST("Securing the Supply Lines") },
          text = "The dredge strikers lie under the sand along the northern road and burst out under the carts. Thin them out, {name}, before I lose another wagon of grain." },
        { id = "h_security", tags = { "news" }, when = { questActive = TODO_QUEST("Stepping Up Security") },
          text = "With the strikers gone, the crushers from the south are moving into their old hunting grounds. Bigger worms, same road, and the same carts I can't spare." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest of the Horde! The Hold needs every healer it can get, and I would rather spend my grain carts feeding soldiers than burying them." },
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" },
          text = "A priest of the Alliance, and very welcome, because the Hold goes through bandages faster than grain, and nobody has yet found a way to grow linen in sand." },
        { id = "h_apaladin", when = { class = "PALADIN" },
          text = "A paladin! I should like to put you down as a guard for the supply carts, provided you'll forgive me for writing your name in the same column as the grain." },
        { id = "h_warcl", when = { class = "WARRIOR" },
          text = "A warrior. Good; provided you can hold a cart road as well as you hold that blade, I have more work than I have soldiers." },
        { id = "h_dshaman", when = { class = "SHAMAN", faction = "Alliance" }, text = "A shaman of the Alliance! The Hold is glad of you, and so am I, because the winds have been foul since the cult began its summonings." },
      },
      again = {
        { id = "h_again", text = "I have ledgers, but I have ears too, and tauren ears are larger than most." },
        { id = "h_again2", text = "A well-informed soldier eats less of my bread worrying." },
      },
      choices = {
        { text = "What have the cult's summonings done to the winds?", next = "xhsham", when = { class = "SHAMAN", faction = "Horde" } },
        { text = "Why are supplies so important here?", next = "supply" },
        { text = "You're certain we'll win?", next = "victory" },
        { text = "The Circle's emissary sent me to you.", next = "emissary", when = { questDone = TODO_QUEST("Taking Back Silithus") } },
        { text = "This desert must be hard on a child of the plains.", next = "tauren", when = { race = "Tauren" } },
        { text = "I've never quite known what a windcaller does.", next = "druid", when = { class = "DRUID" } },
        { text = "I could scout the supply roads for you.", next = "x_hunter", when = { class = "HUNTER" } },
        { text = "Why are the worms such a threat to the supplies?", next = "xmage", when = { class = "MAGE" } },
        { text = "Few would trust someone like me to guard their supplies.", next = "xlock", when = { class = "WARLOCK" } },
        { text = "Can the Hold really win against the silithid, Windcaller?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "How do you keep the soldiers fed and whole, Windcaller?", next = "xhcast", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "Your supply carts must come under attack often.", next = "xapala", when = { class = "PALADIN" } },
        { text = "What does holding the supply roads actually require, Windcaller?", next = "xwarcl", when = { class = "WARRIOR" } },
        { text = "What use does the Hold have for a quiet one, Windcaller?", next = "xrogue", when = { class = "ROGUE" } },
        { text = "What have the cult's summonings done to the winds?", next = "xdsham", when = { class = "SHAMAN", faction = "Alliance" } },
        { text = "Tauren and kaldorei druids share these walls. How does that go?", next = "d_together", when = { class = "DRUID" } },
        { text = "I'll keep an eye on the roads.", next = "END", fx = { standing = { cenarion_hold = 1 } } },
      },
    },

    supply = {
      lines = { { id = "s_default", text = "The desert wants all of it: every arrow, every bandage and every sack of morrowgrain that comes up the road from Un'Goro. Nothing grows here that we can eat, and nothing flows here that we can drink but the oasis." } },
      choices = {
        { text = "I'd guess the silithid threaten the caravans most.", next = "supply_worms" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    supply_worms = {
      lines = { { id = "sw_default", text = "Not the silithid, if you can believe it, but the worms. They hear the wheels through the sand and come up underneath, and a whole shipment of morrowgrain went down one morning before the drivers could shout." } },
      choices = {
        { text = "Morrowgrain?", next = "supply_grain" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    supply_grain = {
      lines = { { id = "sg_default", text = "Grain the Circle coaxes up in a single night with a little magic and a lot of patience. It's not the tastiest thing you'll eat, but a soldier can march all day on it, and it doesn't go green in the packs, while the bread from the coast turns green in a week." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    victory = {
      lines = { { id = "v_default", text = "Certain, provided we hold this fort, provided the supplies keep coming, and provided Alliance and Horde remember who the enemy is. That is a great many provideds, but I've seen worse odds turn." } },
      choices = {
        { text = "What do the factions think of the Circle?", next = "op_circle" },
        { text = "Then I'll keep the road open for you.", next = "BACK", reply = "Then I will count on you, and that is no small thing, provided you know how rarely I say it.", fx = { affinity = 1, align = { order = 1 }, standing = { cenarion_hold = 1 } } },
        { text = "Wars aren't won from ledgers, Windcaller.", next = "BACK", reply = "Not from ledgers alone, no, but I have never seen one won without them, and I have seen a great many wars.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    emissary = {
      lines = {
        { id = "em_default", text = "Good. The Circle sent emissaries to Ironforge and Orgrimmar both, asking for anyone who could stand the heat, and you're what the asking brought me." },
        { id = "em_alliance", when = { faction = "Alliance" },
          text = "Jademoon found you in Ironforge, then. I'm glad the dwarves let her speak; Ironforge is a busy place, and Silithus is a long way from its forges." },
        { id = "em_horde", when = { faction = "Horde" },
          text = "Blackhoof found you in Orgrimmar, then. The Warchief's city has never lacked for fighters, and I'm glad he spared us a few." },
      },
      choices = { { text = "I'm glad to be here.", next = "BACK", fx = { affinity = 1 } }, { text = "Let me ask you about something else.", next = "BACK" } },
    },
    tauren = {
      lines = { { id = "ta_default", text = "It is, and it isn't. The Earth Mother is here too, under all this sand, though she's hurt and she's tired, and I think she's glad of us." } },
      choices = { { text = "Then we'll help her heal.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } }, { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    druid = {
      lines = { { id = "dr_default", text = "We call the winds, mostly, and read what they carry: rain coming, sand rising, bugs moving where they shouldn't. Out here it's half druidry and half keeping the weather off the grain." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    x_hunter = {
      lines = {
        { id = "xh_default", text = "Provided you watch the ground as closely as the horizon, I accept gladly. The dredge strikers come up beneath a caravan rather than at it, and a hunter's eyes are little use if the attack arrives from below." },
      },
      choices = {
        { text = "Then I'll track them back to their burrows.", next = "BACK", fx = { affinity = 1, trait = { brave = 1 }, standing = { cenarion_hold = 1 } } },
        { text = "Your caravans need guards, not scouts.", next = "BACK", fx = { trait = { skeptical = 1 } } },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "I know what comes up the road and what doesn't make it. Pick something." } },
    background = { { id = "tp_bg", text = "A windcaller of the Circle, sent here because someone has to count the grain, and I count better than most. My mother said the winds taught me patience and the Earth Mother taught me arithmetic." } },
    advice = { { id = "tp_ad", text = "Carry twice the water you think you'll need, then carry a little more. The sand is no gentle plain, and the Earth Mother's rain rarely finds it." } },
    cenarion_circle = { { id = "tp_circle", text = "Tauren and night elves, druids all, and more of us in this fort than anywhere outside Moonglade. We argue about everything but the bugs." } },
    silithid = { { id = "tp_silithid", text = "Dangerous, but at least they're predictable, unlike the worms, which come up wherever the sand is softest." } },
    silithid_hives = { { id = "tp_silithid_hives", text = "Every hive costs us a cart of oil, a dozen torches and two healers for a week. I keep the numbers, and the numbers say we can keep it up, as long as the supplies hold." } },
    cairne = { { id = "tp_cairne", text = "Cairne sent tauren to Silithus because the Circle asked, and because he knows that a swarm doesn't stop at a border. He is wiser than most kings." } },
    earth_mother = { { id = "tp_earth_mother", text = "The Earth Mother is sick here, I think, poisoned by something deep under the sand. We'll heal her one dune at a time." } },
    emerald_dream = { { id = "tp_emerald_dream", text = "The Dream is the world as it should be, and Silithus looks nothing like it. That's why we're here." } },
    _none = { { id = "tp_none", text = "That's not on any manifest of mine. Ask the Commander, and walk with the Earth Mother while you do." } },
  },
}

P:NPC {
  key = "vish_kozus", id = TODO_NPC("Vish Kozus"), name = "Vish Kozus", title = "Captain of the Guard",
  bible = "bibles/silithus.md", role = "soldier", tier = "quest",
  communities = { "cenarion_hold" }, temper = { "sharp", "gruff" }, values = { "loyal", "stern" },
  notices = { "class", "status", "lock_eyes" },

  impression = {
    first = "His rudeness, I am told, means he likes me.",
    third = "{name} met Vish Kozus, the blindfolded Captain of the Guard at Cenarion Hold.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You climbed all these stairs again, and I'm glad of it. The guard salutes you, and so do I." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. I've a watch to keep and stairs that tire my knees, so say what you need." },

    { id = "g_rep1", when = { rep = { faction = "Cenarion Circle", min = "Revered" } }, text = "The guard salutes you when you pass, have you noticed? The Hold does not forget who has bled for it." },
    { id = "g_default", text = "You climbed all these stairs to talk to me? Then talk, and I'll listen, as my people have listened through ten thousand years of night." },
    { id = "g_back", when = { metBefore = true }, text = "You again. Good; the last one who climbed up here wanted directions to the privy." },
    { id = "g_deathclasp", when = { questDone = TODO_QUEST("Wanted - Deathclasp, Terror of the Sands") }, text = "The southern patrols came back whole this week. I counted twice." },
    { id = "g_away", when = { away = 14 }, text = "You've been gone {away}, and your footsteps on these stairs haven't changed a bit. Come up and talk, then." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You climb those stairs heavier than you used to, and I don't mean you've been eating Calandrath's cakes, because you've grown stronger and I can hear it in every step." },
    { id = "g_word_lie", when = { word = "caughtLying" }, text = "I hear somebody down in the Hold caught you lying, and I hear everything from up here sooner or later. Don't try it on a blind man, because we listen too closely." },
    { id = "g_word_threat", when = { word = "intimidated" }, text = "Word climbed the tower that you frightened one of the Hold's people, and fear has a sound I know well, so save yours for the bugs." },
  },

  notice = {
    { id = "n_rogue", cat = "class", when = { class = "ROGUE" },
      text = "You walk like someone who's used to not being heard. Up here, everyone is heard; remember that." },
    { id = "n_horde", cat = "status", when = { faction = "Horde" },
      text = "Horde. Fine, so long as you leave your quarrels with the Alliance at the gate. My infantry aren't fond of paperwork." },
    { id = "n_alliance", cat = "status", when = { faction = "Alliance" },
      text = "Alliance. Fine, so long as you leave your quarrels with the Horde at the gate. My infantry aren't fond of paperwork." },
    { id = "n_lock_eyes", cat = "lock_eyes", when = { class = "WARLOCK", aura = { 132, 2970, 11743 } },
      text = "You see what hides, warlock, I can feel your eyes sweeping the shadows. So do I, without any spell, so don't think you see anything in this Hold that I haven't already found." },
  },

  start = "hello",
  nodes = {
    xpt_vish_kozus = {
      big = true,
      lines = { { id = "xpt_vish_kozus_default", text = "I don't see, I listen, and listening has kept me alive longer than my eyes ever did. The silithid tunnel under the sand before they strike, and a healer who stands too near the edge of a fight hears them a moment too late." } },
      choices = {
        { text = "We guard our healer first, Captain. That's only sense.", next = "BACK", reply = "That's the first sensible thing I've heard today, and I'll make sure my sentries know who they're guarding.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Our healer can look after themself. We all carry our weight.", next = "BACK", reply = "Everyone carries their weight until the floor opens up, and then the healer's the only one who can carry anyone.", fx = { align = { order = -1 } } },
        { text = "I'll ask about something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "It's big, it's old, and it's killed every fool who went after it thinking a scorpid is just a scorpid. Bring me a pincer and I'll believe you killed it, and bring me a story and I'll believe you ran." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "She's big, she's old, and she's killed every fool who thought a scorpid is just a scorpid, so bring me a pincer as proof. And don't send {pet} in first, unless you want it back in two pieces." },
      },
      choices = {
        { text = "I'll face it myself. That's the only honest kill.", next = "BACK", reply = "Honest, maybe, and probably dead, but if you bring me that pincer, I'll admit I was wrong about you.", fx = { align = { honor = 1 } } },
        { text = "Traps and poison work. I'll take it any way I can.", next = "BACK", reply = "Any way you can, then, and I won't ask how, as long as the pincer comes back attached to the scorpid.", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xhcast = {
      big = true,
      lines = { { id = "xhcast_default", text = "Fewer prayers and more bandaging, mostly, because my guards come back from Hive'Ashi with holes in places nobody should have holes. If you can keep a sentry on his feet through the night, you'll have earned your place on the wall." } },
      choices = {
        { text = "Then I'll stand the night watch with your sentries, Captain.", next = "BACK", reply = "Good, and if you hear the ground shift, wake me, because I'll hear it first but I like to be told anyway.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I'm nobody's bandage, Captain. I'll fight as I see fit.", next = "BACK", reply = "Then fight, but don't come crying to my tower when you're bleeding, because I've no bandages to spare.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Every night, up through the floor of this tower and into my teeth. The bugs dig deeper every season, and I don't need eyes to know the ground under the Hold isn't as solid as the Commander likes to think." } },
      choices = {
        { text = "Then the Hold must be ready to fight from below.", next = "BACK", reply = "We are ready, as ready as stone and sentries can be, though I'd like to see the Commander say so with his feet on the floor.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Ground that hollow can't be held. Be ready to leave it.", next = "BACK", reply = "That's the truest thing anyone's said in this tower, and I'll thank you not to say it near the Commander.", fx = { align = { order = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "I don't need to tell you, and I won't. What I will tell you is that I saw you coming from the road, and I can see the scorch marks on your sleeve, so don't waste your time wondering." } },
      choices = {
        { text = "Your secret's yours. I respect that.", next = "BACK", reply = "Good, then we understand each other, and I'll keep listening to your footsteps instead of your secrets.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I'll figure it out sooner or later.", next = "BACK", reply = "You might, and I'll be listening when you do, so don't think I won't know the moment you've worked it out.", fx = { align = { order = -1 } } },
        { text = "Understood, Captain.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "I trust the Commander, and I trust my guards to follow orders, and that is the list. Everyone else, including you, I watch, because the Twilight's Hammer has eyes in places you wouldn't think." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "I trust the Commander, and I trust my guards, and that is the list. Everyone else I watch, and now I have two of you to watch, because the Twilight's Hammer has eyes in places you wouldn't think, and I don't know whose eyes that creature of yours is using." },
      },
      choices = {
        { text = "Good. Watching everyone keeps the Hold safe.", next = "BACK", reply = "It does, and it keeps me alive, which is the second most important thing on my list.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Your suspicion will drive away allies.", next = "BACK", reply = "Suspicion drives away cultists too, and I'd rather lose a few allies than lose the Hold to one of them.", fx = { align = { order = -1 } } },
        { text = "Watch all you like.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "They hold, because I make them, but the hives breed faster than we can burn their dead, and a guard who's been stung three times starts seeing bugs in every shadow. A word from a priest wouldn't hurt, though don't tell them I sent you." } },
      choices = {
        { text = "I'll speak with them. Fear eases when it's shared.", next = "BACK", reply = "Do that, and don't be gentle about it, because a guard who's coddled starts to think he's allowed to break.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Pride keeps them standing. I'd leave them their pride.", next = "BACK", reply = "Pride holds them for a while, but pride bleeds out like everything else, so I'd take your word over nothing.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Badly, though he'd have my rank for saying so, because Mar'alith was never a man to sit still, and now he sits and stares south. His wife Natalia went out on a dig in the southern desert and never came back, and I've watched the horizon for her every day since." } },
      choices = {
        { text = "Then tell him plainly. A captain owes his commander the truth.", next = "BACK", reply = "I have, and he thanked me, and then he went back to staring south, so you'll forgive me if I've stopped.", fx = { align = { honor = 1 } } },
        { text = "Then keep quiet. A grieving man needs his hope more than truth.", next = "BACK", reply = "I've been doing it, and it's harder than any watch I've ever stood, but I'll keep at it.", fx = { align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "The Circle's druids would tell you the land guards itself, and I'd tell them the land didn't stop the bugs from taking Southwind Village. I keep soldiers on the walls and druids in the tents, and between the two we've lost nobody this month." } },
      choices = {
        { text = "Swords keep people alive. Trust your guards first.", next = "BACK", reply = "Swords and sentries, then, and I'll keep the druids in their tents where they can do the singing.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Trust the land. Walls only slow the swarm down.", next = "BACK", reply = "The land didn't stop the bugs from taking Southwind, and walls are all I've got, so forgive me if I trust them more.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_pt_vish_kozus", tags = { "news" }, when = { party = { class = { "PRIEST", "DRUID", "SHAMAN", "PALADIN" } } },
          text = "You've brought a healer. I can hear it in how the rest of you walk, like people who expect to be patched up, so keep {companion} in the middle where the bugs can't reach." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "A shaman, is it? I can hear your totems knocking together from up here, so don't bother sneaking. If the elements have anything useful to say about the hives, I'm listening; if not, the poster's by the door." },
        { id = "h_magecl", when = { class = "MAGE" },
          text = "A mage. Don't bother casting anything to see behind the blindfold; better minds than yours have tried, and none of them got an answer." },
        { id = "h_lockcl", when = { class = "WARLOCK" },
          text = "Warlock. I can feel that thing at your heel from up here, so keep it close and keep it quiet, or my guards will put it down." },
        { id = "h_default", key = true,
          text = "Vish Kozus, Captain of the Guard. The Commander hasn't been himself since his wife vanished on a dig in the southern desert, without a trace, so I watch twice as hard. If you're looking for work, there's a poster by the door for a scorpid called Deathclasp; do I need to draw you a picture?" },
        { id = "h_deathclasp", tags = { "news" }, when = { questActive = TODO_QUEST("Wanted - Deathclasp, Terror of the Sands") },
          text = "Deathclasp's gone to ground in the southern mountains, behind the dwarves' camp. Bring me her pincer, and only her pincer; I've been offered a lot of stories in my time, and not one of them had claws." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest. I heard your robes before I heard your feet, and I'd guess Forsaken or troll from the way you walk, though I'm far too polite to say which." },
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" },
          text = "A priest. The barracks could use you more than the inn could, because half my guards come off the walls with stings they're too proud to mention." },
        { id = "h_apaladin", when = { class = "PALADIN" },
          text = "A paladin. I can hear the plate from here, so don't bother creeping, and don't bother telling me how bright your Light is either, because I wouldn't see it." },
        { id = "h_huntcl", when = { class = "HUNTER" },
          text = "A hunter. Fine, you can make yourself useful, because Deathclasp is still out there and nobody's brought me a pincer yet." },
        { id = "h_druidcl", when = { class = "DRUID" }, text = "A druid. Good; the Commander trusts your kind more than he trusts swords, and lately he trusts very little at all." },
        { id = "h_dd_supply", tags = { "news" }, when = { questDone = TODO_QUEST("Securing the Supply Lines") }, text = "Windcaller Proudhorn says you cleared the dredge strikers off the northern road, and my guards have stopped flinching every time the sand moves. A road you can trust is worth a dozen spears on the wall." },
      },
      again = {
        { id = "h_again", text = "Anything else? The view won't watch itself, and I've been watching it longer than your grandfather's grandfather lived." },
        { id = "h_again2", text = "Speak, and be quick about it." },
      },
      choices = {
        { text = "Should druids guard this hold instead of soldiers?", next = "xdruid", when = { class = "DRUID" } },
        { text = "The hives make the earth itself tremble. Have you felt it?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "Something seems wrong with the Commander.", next = "cmd" },
        { text = "Who is this Deathclasp on your wanted poster, Captain?", next = "deathclasp" },
        { text = "Keeping the peace here can't be easy.", next = "guard" },
        { text = "You can't see much through that blindfold.", next = "blindfold" },
        { text = "I move quietly. Does that worry you?", next = "rogue", when = { class = "ROGUE" } },
        { text = "You could use another blade on the walls, Captain.", next = "x_warrior", when = { class = "WARRIOR" } },
        { text = "How do you see with that blindfold on?", next = "xmage", when = { class = "MAGE" } },
        { text = "You don't seem to trust anyone at the Hold, Captain.", next = "xlock", when = { class = "WARLOCK" } },
        { text = "Are your guards holding up against the silithid?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "What does the Hold's guard need from a priest, Captain?", next = "xhcast", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "How does the Commander fare since his wife vanished?", next = "xapala", when = { class = "PALADIN" } },
        { text = "What makes Deathclasp so hard to bring down, Captain?", next = "xhuntcl", when = { class = "HUNTER" } },
        { text = "How can you see anything with that blindfold, Captain?", next = "xpt_vish_kozus", when = { party = { class = { "PRIEST", "DRUID", "SHAMAN", "PALADIN" } } } },
        { text = "The northern road is safer now, Captain.", next = "dd_supply", when = { questDone = TODO_QUEST("Securing the Supply Lines") } },
        { text = "I'll leave you to your watch.", next = "END" },
      },
    },
    dd_supply = {
      lines = {
        { id = "dd_supply_1", text = "Safer, yes, but not safe, because the silithid breed faster than we can kill them. Every wagon that reaches the Hold is food and arrows and bandages, though, and every wagon that doesn't is a guard I have to bury, so I'll take safer gladly." },
      },
      choices = {
        { text = "Then we strike the hives until there's nothing left.", next = "BACK", reply = "That's the Commander's plan too, more or less. I just hope there are enough of us left to see the end of it.", fx = { align = { order = -1 } } },
        { text = "Guard the roads first. The hives will keep.", next = "BACK", reply = "Spoken like a quartermaster, and I mean that as praise. An army that can't eat can't fight, whatever the generals say.", fx = { align = { order = 1 } } },
        { text = "I'd like to talk about something else, Captain.", next = "BACK" },
      },
    },

    cmd = {
      lines = { { id = "c_default", fx = { learn = { "natalia" } }, text = "His wife, Natalia, went south with the dwarves and didn't come back the same, and then didn't come back at all. He still gives good orders, but he forgets to eat, and a commander who forgets to eat forgets other things." } },
      choices = {
        { text = "You're worried for him.", next = "cmd_worry" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    cmd_worry = {
      lines = { { id = "cw_default", text = "I'm the Captain of his guard; worry is the job. The rest is none of your business, and mostly none of mine." } },
      choices = {
        { text = "What are you really guarding him from, Captain?", tag = "Persuade", next = "vish_cmd",
          check = { pass = { any = { { disposition = { min = 65 } }, { questDone = TODO_QUEST("Into The Maw of Madness") }, { class = "ROGUE" } } } },
          fail = { next = "vish_curt", fx = { affinity = -1 } } },
        { text = "Aye, Captain. I'll mind it.", next = "BACK" },
      },
    },
    vish_cmd = {
      big = true,
      lines = { { id = "vc_default", text = "From her, if you must know, or from whatever has her now. A man who's lost his wife to madness can be reached through her, so I've doubled his guard without telling him, and if anything with her face comes to the gate, my people know what to do." } },
      choices = {
        { text = "That's a hard thing to have planned.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "Good. Someone has to think of it.", next = "BACK", fx = { affinity = 1, trait = { stern = 1 } } },
      },
    },
    vish_curt = {
      lines = { { id = "vu_default", text = "From questions, mostly, so off you go." } },
      choices = { { text = "As you say.", next = "BACK" } },
    },

    deathclasp = {
      lines = { { id = "d_default", text = "A scorpid the size of a house who used to hunt the open sand. The hives pushed her back into the southern mountains, and now she sits across the one path that would let our patrols go round the hives instead of through them." } },
      choices = {
        { text = "And if she's gone?", next = "deathclasp_route" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    deathclasp_route = {
      lines = {
        { id = "dr_default", text = "Then the southern range is ours, and my outriders can reach the dwarves' camp without riding past Hive'Regal's front door. I'd like that very much." },
        { id = "dr_done", when = { questDone = TODO_QUEST("Wanted - Deathclasp, Terror of the Sands") },
          text = "And she is gone, so the outriders take the mountain path now. It's slower, and nobody's been eaten, which I'll take every time." },
      },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    guard = {
      lines = { { id = "g_default2", text = "With the infantry, and with a short temper. Anyone who spills blood inside these walls finds out what a night elf sentinel can do with a blade when she's been told to stop a fight quickly." } },
      choices = {
        { text = "Neutral ground should stay neutral.", next = "BACK", reply = "It should, and it will, as long as I'm in this tower and the sentinel's got her blade.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Some fights are worth starting anywhere.", next = "BACK", reply = "Not here, they aren't, so if you've a grudge, take it out past the gate and leave my courtyard clean.", fx = { affinity = -1, align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    blindfold = {
      lines = { { id = "b_default", text = "Well enough to see you coming up the stairs, and well enough to see you staring now. Ask me about something else." } },
      choices = { { text = "Let's speak of something else, then.", next = "BACK", fx = { trait = { witty = 1 } } } },
    },
    rogue = {
      lines = { { id = "r_default", text = "Not in the least. The quiet ones I can hear perfectly well; it's the loud ones who hide things, because nobody listens to them closely." } },
      choices = { { text = "I'll remember that.", next = "BACK", fx = { affinity = 1 } } },
    },
    x_warrior = {
      lines = {
        { id = "xw_default", text = "Need? I count the patrols that come back, not the ones that go out, so yes, I need. Stand a night on the tower if you like, and keep your sword sheathed in my courtyard, whatever colors walk past you." },
      },
      choices = {
        { text = "Horde or Alliance, I'll keep the peace here.", next = "BACK", reply = "Good, and if you do, you'll find me less rude than usual, which is still rude, but it's the best I've got.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "If someone draws on me, I won't wait for your leave.", next = "BACK", reply = "My sentinel's blade will come quicker than my leave, and a lot less forgiving.", fx = { affinity = -1, align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "I know who comes and goes, and what they say when they think the tower's empty. Ask." } },
    background = { { id = "tp_bg", text = "I'm the Captain of the Guard, and I've served the kaldorei long enough to lose my eyes to it. That's all the story you need." } },
    advice = { { id = "tp_ad", text = "Bring proof. Everyone at this fort has heard enough stories to last a thousand years." } },
    natalia = { { id = "tp_natalia", text = "The Commander's wife. Don't bring her up with him unless you've news.", next = "cmd" } },
    silithid = { { id = "tp_silithid", text = "They don't sleep, they don't retreat, and they don't stop. Neither do we." } },
    silithid_hives = { { id = "tp_silithid_hives", text = "The hives grow while you sleep, and I don't sleep much, so I've watched them grow. Hive'Regal's taller this month than last, and nobody wants to hear it." } },
    ortell = { { id = "tp_ortell", text = "There's a deserter hiding in the hills to the east, a cultist who got cold feet. He thinks nobody knows where he is, and everybody knows where he is." } },
    thrall = { { id = "tp_thrall", text = "The orc chief's warriors are good fighters and bad at keeping quiet on watch. I can hear them from up here, and so can the bugs." } },
    ahn_qiraj = { { id = "tp_ahn_qiraj", text = "The old city in the south is behind a wall nobody can cross, and something behind it wants out. I don't need eyes to know that." } },
    _none = { { id = "tp_none", text = "Not my business. Find someone whose business it is, and Elune guide your feet on the stairs." } },
  },
}

P:NPC {
  key = "calandrath", id = TODO_NPC("Calandrath"), name = "Calandrath", title = "Innkeeper",
  bible = "bibles/silithus.md", role = "innkeeper", tier = "quest",
  communities = { "cenarion_hold" }, temper = { "warm", "gentle" }, values = { "kind", "generous" },
  notices = { "kit", "craft", "race", "lock_pact" },

  impression = {
    first = "She misses the birds of Auberdine and is learning to cook worms.",
    third = "{name} rested at the Oasis Inn, where Calandrath of Auberdine keeps the only soft beds in Silithus.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Welcome back, dear! Your usual corner's free, and I've kept the bed away from the wind aired just for you." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You're back. There's a bed if you need one, though I'm afraid it's not the one away from the wind." },

    { id = "g_rep1", when = { rep = { faction = "Cenarion Circle", min = "Honored" } }, text = "A friend of the Hold always gets the bed away from the wind. I have kept it aired for you." },
    { id = "o_fan_distrust", when = { gossip = { topic = "fandral", stance = "distrust" } }, text = "The Commander mentioned you've no great love for the Arch Druid. Hush now, the sand has ears in a place like this, and some of them are Darnassian." },
    { id = "g_default", text = "Oh, look at you, sand from head to foot! Ishnu-alah, dear, and come in out of the sun." },
    { id = "g_back", when = { metBefore = true }, text = "Welcome back to the oasis, dear. Your usual corner's free." },
    { id = "g_dumplings", when = { questDone = TODO_QUEST("Kitchen Assistance") }, text = "The dumplings are a hit, you know. I haven't told anyone where the recipe came from." },
    { id = "g_away", when = { away = 14 }, text = "Oh, you've been gone {away}, dear, and you've brought half the desert back in your hair again! Come in out of the sun, and I'll find you a bowl of something." },
    { id = "g_word_pleased", when = { word = "pleased" }, text = "Someone came in today all smiles and said it was something you'd told them, and smiles are rarer than shade in Silithus. Thank you, dear." },
    { id = "g_word_helped", when = { word = "helped" }, text = "The whole Hold's been talking about how you helped, and I've heard it over every bowl of worm stew I served today. Sit down and have a bowl yourself, dear." },
  },

  notice = {
    { id = "n_sand", cat = "kit", when = { durability = { max = 0.3 } },
      text = "You poor thing, your gear's been chewed half to pieces. Sit down; you'll mend better on a full stomach." },
    { id = "n_leather", cat = "craft", when = { profession = { "Leatherworking" } },
      text = "You're a leatherworker, aren't you? I'd know that smell of cured hide anywhere; my father's workshop smelled of nothing else." },
    { id = "n_kaldorei", cat = "race", when = { race = "NightElf" },
      text = "Another of our people! Tell me you've come from Darkshore, and tell me the birds are still singing over Auberdine." },
    { id = "n_lock_pact", cat = "lock_pact", when = { aura = { 6307, 7804, 7805, 11766, 11767 } },
      text = "You're flushed like someone who's sat too close to the oven, and there's no oven here hot enough for that. If it's the imp's bargain warming your blood, have some water, because Silithus will boil you otherwise." },
  },

  start = "hello",
  nodes = {
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "The last little horned thing that came through ate a whole tray of honey cakes and then set fire to the tray. I don't hold it against its master, not too much, but the birds of Auberdine never did that to me, and I miss them dreadfully." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "The last demon through here ate a whole tray of honey cakes and set fire to the tray, and yours is looking at the counter with the very same expression. I don't hold it against its master, not too much, but please keep it out of my kitchen, because the birds of Auberdine never did any of this." },
      },
      choices = {
        { text = "I'll keep it outside. Your kitchen deserves some peace.", next = "BACK", reply = "Bless you, dear, and I'll save you a honey cake, which you can eat outside with your little friend if you like.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "It has a mind of its own. I can't promise anything.", next = "BACK", reply = "Then I'll keep a bucket of water by the stove, dear, and a very close eye on the honey cakes.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "A few, on their way to fight the bugs, and they all sit very straight and say their prayers over my worm stew, which I suppose is fair. I'm still learning to cook with what Silithus gives us, and a blessing can't hurt, though I'd rather you just told me it tasted good." } },
      choices = {
        { text = "It tastes good, Calandrath, and I mean that kindly.", next = "BACK", reply = "Thank you, dear, that means a great deal, and I'll try not to tell the cult's cooks you said so.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "I'd sooner pray over it, myself.", next = "BACK", reply = "Pray over it, then, dear, and if the Light improves the flavour, I'll have you bless every pot.", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Every day, and the warriors are the worst, because they'll fight a silithid all afternoon and then walk in without a word about the stinger still in their leg. I've learned to feed them first and ask questions after, the way we did for the sailors back in Auberdine." } },
      choices = {
        { text = "Rest and care keep a soldier alive. You do good work.", next = "BACK", reply = "Thank you, dear, it's only what my mother did in Auberdine, and she never once lost a sailor to a stubborn wound.", fx = { align = { light = 1 } } },
        { text = "A real warrior doesn't need fussing over.", next = "BACK", reply = "Every real warrior I've known has bled on my floor, dear, so I'll keep fussing, and you can keep complaining.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Sandworm, mostly, which is bitter however long I stew it, though I'm told the cult cooks it well enough, which I find very irritating. A hunter brought me a scorpid tail once, and I'm still not sure whether he meant it as a gift or a dare." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Sandworm, mostly, which is bitter however long I stew it, and once a scorpid tail I still don't know what to do with. {pet} looks thirsty, the poor thing, so let it rest in the shade by the door, away from the worm stew." },
      },
      choices = {
        { text = "A hunter should feed the Hold before feeding themselves.", next = "BACK", reply = "That's a kind heart, dear, and I'll gladly cook whatever you bring, even if it's another scorpid tail.", fx = { align = { light = 1 } } },
        { text = "I hunt for my own pot first. Others can manage.", next = "BACK", reply = "Then do, dear, but if you've any left over, my pot is always hungry, and so are the riders.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xhcast = {
      big = true,
      lines = { { id = "xhcast_default", text = "Some of them do, dear, because they come back from the Twilight camps with nightmares that a bowl of worm stew won't touch. I'm only an innkeeper, so I give them a blanket and a lamp, but a priest might give them something more." } },
      choices = {
        { text = "I'll sit with them tonight, and keep the lamp lit.", next = "BACK", reply = "Bless you, dear, and I'll bring you tea, because those nights are long and the lamp needs someone beside it.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Nightmares harden a soldier. Let them face their own.", next = "BACK", reply = "Perhaps they do, dear, but I've seen what nightmares do to a soldier, and I'd rather they didn't face them alone.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "Barely, and only because the druids tend it. The sand creeps in a little every week and the silithid dig underneath, so there are mornings the water tastes of the hive, and I boil it twice before I let anyone drink." } },
      choices = {
        { text = "Water like this is precious. Guard it closely.", next = "BACK", reply = "I do, dear, every night, and the druids help, but the sand is patient and I'm only an innkeeper.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "If the desert wants the oasis, it'll take it. Water moves on.", next = "BACK", reply = "You may be right, dear, but I'll keep boiling it twice and praying it stays, because there's nowhere else to go.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xrogue = {
      big = true,
      lines = { { id = "xrogue_default", text = "A few, and they always pick the bed nearest the window and leave before dawn. I don't ask what they're doing, but I leave a little bread by the door, because nobody should go into that desert hungry." } },
      choices = {
        { text = "That's kind of you. Everyone needs a little care.", next = "BACK", reply = "Thank you, dear, I've always thought so, and it costs me only a little bread and a little sleep.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Kindness is wasted on rogues.", next = "BACK", reply = "Perhaps, dear, but a hungry rogue is a desperate one, and I'd rather they left my inn full than angry.", fx = { affinity = -1, align = { light = -1 } } },
        { text = "I'll take the window bed.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Worm stew, if you can believe it, because the cult's cooks seem to manage it and I'm too proud to be outdone. It's nothing like Auberdine's fish, but a cook works with what the desert gives." } },
      choices = {
        { text = "Making do is a virtue. I admire that.", next = "BACK", reply = "Thank you, dear, and I'll take the compliment gladly, though I'd still trade it all for a fresh Auberdine fish.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I'd rather go hungry than eat worm.", next = "BACK", reply = "You might, dear, and you'd be hungrier than most, because out here it's worm or nothing.", fx = { align = { order = -1 } } },
        { text = "I'll try a bowl.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Every day, and the gulls most of all, which nobody believes when I tell them. Here there's only the wind and the hives, and I pray each night that the Circle wins this war quickly, so I can go home before I forget what the sea sounds like." } },
      choices = {
        { text = "Then I'll pray with you. Home is worth waiting for.", next = "BACK", reply = "Thank you, dear, and I'll set a place for you at the window, where the moon comes in best.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Prayers won't end this war, Calandrath. Swords will.", next = "BACK", reply = "Swords, then, dear, and prayers for the ones who carry them, because I'll not give up either.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "The oasis gives it, and I take only what the guests drink, which is a habit I learned in Ashenvale long before I ever saw sand. The druids say this spring once fed a great forest, and some nights I almost believe I can smell it." } },
      choices = {
        { text = "Take only what you need. The oasis will repay you.", next = "BACK", reply = "It already has, dear, and I think the old forest would be glad to know someone still listens.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "The Hold needs water more than the oasis does. Take it.", next = "BACK", reply = "It does, dear, and I'll give the Hold all it needs, but I'll not drain the spring dry to do it.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_alt_other", when = { alt = { faction = "other" }, metBefore = false },
          text = "Oh, you look just like a {altrace} who stayed here not long ago, dear, {alt}, from the other side of all this fighting. I gave {alt} the bed by the window and a bowl of soup, and I'd like to see you rest just as well, whatever banner you carry." },
        { id = "h_alt_kin", when = { alt = { kin = true } },
          text = "One of your people stayed with me a little while ago, dear, a {altclass} named {alt}, who ate everything I put out and still asked for more. If that's the family appetite, I'd better put another pot on." },
        { id = "h_lockcl", when = { class = "WARLOCK" },
          text = "Sit wherever you like, dear, only keep that little friend in your shadow away from the kitchen. I've only just got the worms to stay in the pot, and it smells of scorching already." },
        { id = "h_apaladin", when = { class = "PALADIN" },
          text = "A paladin, at the Oasis Inn! Take off that plate a while, dear, because the sand gets underneath it, and I've seen grown knights cry over what it does to their knees." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "A shaman at the Oasis Inn? You're welcome, of course, and if you can ask the water here to stay sweet a while longer, I'll be grateful to you and to it." },
        { id = "h_roguecl", when = { class = "ROGUE" },
          text = "Oh, you poor thing, you've been crouching in the sand all day, haven't you? Sit down, sit, and let me shake some of that grit out of your cloak." },
        { id = "h_magecl", when = { class = "MAGE" },
          text = "A mage! Can you conjure water? I've got the oasis, of course, but it's warm and brackish, and I'd love a bucket of something cold for my soup." },
        { id = "h_default", key = true,
          text = "Welcome to the Oasis Inn, the only place in Silithus with soft beds and clean water, and the nearest thing to a moonwell this side of Feralas. Rest here as long as you like; the desert will still be there when you're ready, more's the pity." },
        { id = "h_recipe", tags = { "news" }, when = { questActive = TODO_QUEST("Desert Recipe") },
          text = "If you go by the cult's camp to the west, keep an eye out for anything they cook from. Sandworm's so bitter I can't get it past my own lips, and they eat it every day." },
        { id = "h_kitchen", tags = { "news" }, when = { questActive = TODO_QUEST("Kitchen Assistance") },
          text = "Smoked desert dumplings, from a cultist's cookbook! I'll never live it down if anyone finds out, so help me make a batch quickly, before I lose my nerve." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest, at the Oasis Inn! Sit, dear, and rest your feet, whether you pray to the Light or the loa or something I'd rather not ask about." },
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" },
          text = "A priest! Sit down and let me shake the sand from your robes, because I've seen Elune's priestesses come in tidier after a sandstorm, and you've clearly been through two." },
        { id = "h_warcl", when = { class = "WARRIOR" },
          text = "Oh, you poor thing, look at your armor, there's more sand in those joints than in the whole of Tanaris. Sit down before you creak yourself to pieces." },
        { id = "h_huntcl", when = { class = "HUNTER" },
          text = "A hunter, oh, and your poor beast is covered in sand too! In Auberdine the worst it would have brought home was a little sea salt." },
        { id = "h_druidcl", when = { class = "DRUID" }, text = "A druid at my hearth! The Circle keeps its own tents out by the Hold, but your kind always seem to end up here when the sand gets into their fur." },
        { id = "h_dd_deathclasp", tags = { "news" }, when = { questDone = TODO_QUEST("Wanted - Deathclasp, Terror of the Sands") }, text = "Captain Kozus took down the Deathclasp poster this morning and pinned your name in its place, or near enough, and half my guests have been toasting you since. I didn't know the captain could smile until today." },
        { id = "h_dd_noggle", when = { questDone = TODO_QUEST("Noggle's Last Hope") }, text = "Beetix tells me Noggle is sitting up and complaining again, which is the surest sign a goblin will live. He says you fetched the cure, so thank you; I was tired of carrying broth to a cot that never answered." },
      },
      again = {
        { id = "h_again", text = "Anything else, dear? I've a pot on, but it'll keep, and so will I; my people are good at waiting." },
        { id = "h_again2", text = "How nice to talk to someone who isn't counting arrows." },
      },
      choices = {
        { text = "How do you keep the water clean in Silithus?", next = "xdruid", when = { class = "DRUID" } },
        { text = "Does the oasis water hold out against all this sand?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "You're a long way from home.", next = "auberdine" },
        { text = "There can't be much to eat out here.", next = "food" },
        { text = "Your father was a leatherworker?", next = "southwind", when = { profession = { "Leatherworking" } } },
        { text = "I've come from Darkshore, as it happens.", next = "darkshore", when = { race = "NightElf" } },
        { text = "Keeping everyone fed out here must be hard work.", next = "inn" },
        { text = "I'd like a room.", next = "BUSINESS" },
        { text = "Have you heard of my people, the shen'dorei?", next = "x_skyborne", when = { race = "Skyborne" } },
        { text = "Do many rogues stay at the Oasis Inn?", next = "xrogue", when = { class = "ROGUE" } },
        { text = "Whatever you're cooking smells strange.", next = "xmage", when = { class = "MAGE" } },
        { text = "You must miss Auberdine, Calandrath.", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "Do the guests at the Oasis need more than a bed, Calandrath?", next = "xhcast", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "Do many soldiers come back from the hives in a bad way?", next = "xwarcl", when = { class = "WARRIOR" } },
        { text = "What have hunters brought you to cook out here, Calandrath?", next = "xhuntcl", when = { class = "HUNTER" } },
        { text = "Do many paladins come through the Oasis Inn, Calandrath?", next = "xapala", when = { class = "PALADIN" } },
        { text = "Would my little friend really cause trouble in your kitchen?", next = "xlock", when = { class = "WARLOCK" } },
        { text = "Was Deathclasp really such a terror, Calandrath?", next = "dd_deathclasp", when = { questDone = TODO_QUEST("Wanted - Deathclasp, Terror of the Sands") } },
        { text = "Thank you, Calandrath.", next = "END", fx = { affinity = 1 } },
      },
    },
    dd_deathclasp = {
      lines = {
        { id = "dd_deathclasp_1", text = "Worse than the stories, if you ask the caravan drivers. That scorpid took two wagons and a whole team of kodo on the southern road last season, and after that nobody would carry supplies past the mountains without a full escort. I had to cook with whatever the Hold's hunters dragged in, and none of it was pleasant." },
      },
      choices = {
        { text = "A beast like that had to be put down.", next = "BACK", reply = "It did, and the drivers are already talking about the southern road again. Silithus has plenty of other monsters, but one fewer is something.", fx = { align = { light = -1 } } },
        { text = "It was only hunting. I'm sorry it came to that.", next = "BACK", reply = "That's a gentle way to see it, and the druids here would agree with you. Still, I'll admit I sleep easier knowing it won't be hunting my supply wagons.", fx = { align = { light = 1 } } },
        { text = "I had something else on my mind, Calandrath.", next = "BACK" },
      },
    },

    auberdine = {
      lines = { { id = "a_default", text = "Auberdine, on the Darkshore coast, where the trees come down to the water and the birds wake you every morning. Here the only things that wake you are the bugs, and they don't sing." } },
      choices = {
        { text = "Why did you come here?", next = "auberdine_why" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    auberdine_why = {
      lines = { { id = "aw_default", text = "I can't hold a bow to save my life, so when the Circle asked who'd keep an inn in a desert, mine was the only hand that went up. Soldiers fight better with a bed and a meal behind them." } },
      choices = { { text = "Takes nerve to admit that.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } }, { text = "Let me ask you about something else.", next = "BACK" } },
    },
    food = {
      lines = { { id = "f_default", text = "Precious little that grows, so it all comes up the road from Un'Goro, and what doesn't come up the road I've been trying to learn. There aren't many desert herbs, and the sandworms taste the way old boots smell, though the cult out west seem to thrive on them." } },
      choices = {
        { text = "The cult seems to manage.", next = "food_cult" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    food_cult = {
      lines = {
        { id = "fc_default", text = "It puzzles me too! I've seen them hunting worms from the camp out west, and they don't look like they're starving. There must be a trick to it." },
        { id = "fc_done", when = { questDone = TODO_QUEST("Kitchen Assistance") },
          text = "And there was a trick to it, and it's delicious, and I'm not sure how I feel about that. Whatever else they are, someone in that cult knows his way around a smokehouse." },
      },
      choices = {
        { text = "A good recipe is a good recipe.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "I'd not eat anything those people made.", next = "BACK", fx = { trait = { cautious = 1 } } },
      },
    },
    southwind = {
      lines = { { id = "s_default", fx = { learn = { "southwind" } },
        text = "He was, and he used to tell stories about a famous artisan who lived in Southwind Village, centuries ago. It's in ruins now, out past Valor's Rest, and nobody goes there but the bugs and, they say, the dead." } },
      choices = {
        { text = "The dead?", next = "southwind_dead" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    southwind_dead = {
      lines = { { id = "sd_default", text = "So the scouts say. One of them swears there's a lady upstairs in the old houses who'll teach a leatherworker her craft if she likes the look of them. I'd go and see, if I didn't have a kitchen to run, and if I weren't a coward." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    darkshore = {
      lines = { { id = "dk_default", text = "Oh, tell me everything! No, don't; I'll only cry into the soup. Just tell me the moonwells still shine, and I'll be happy for a week." } },
      choices = {
        { text = "They still shine, Calandrath.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "Darkshore has its own troubles now.", next = "BACK", fx = { trait = { skeptical = 1 } } },
      },
    },
    inn = {
      lines = { { id = "i_default", text = "With a ledger, a good memory and Windcaller Proudhorn's grain carts. When a caravan's late, I water the soup and say nothing, and when it's very late, I say a prayer to Elune and water it some more." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    x_skyborne = {
      lines = {
        { id = "xs_default", text = "I've heard the name on travellers' lips, and now here you sit in my inn, looking like a cousin I never knew I had. You poor thing, this desert must feel terribly low to the ground after wherever you've been." },
      },
      choices = {
        { text = "It does. The air here is heavy.", next = "BACK", fx = { affinity = 1 } },
        { text = "Our peoples were one, once, long ago.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Everyone eats here sooner or later, and everyone talks while they eat. Ask me something." } },
    background = { { id = "tp_bg", text = "A girl from Auberdine who grew up in a leatherworker's shop and now runs an inn in a desert, a long way from the moonlit shore. Life's strange, even when you've lived a few centuries of it." } },
    advice = { { id = "tp_ad", text = "Shake your boots out every morning, dear. Every single morning." } },
    southwind = { { id = "tp_southwind", text = "An old village of ours, out past Valor's Rest. Ruins now, and sad ones.", next = "southwind" } },
    twilights_hammer = { { id = "tp_hammer", text = "Dreadful people, by all accounts. Good cooks, though; don't tell anyone I said so." } },
    silithid_hives = { { id = "tp_silithid_hives", text = "The hunters bring silithid meat back from the hives, and I'm trying to learn to cook it, and it's going very poorly. It tastes like a boot that's been in a pond." } },
    teldrassil = { { id = "tp_teldrassil", text = "I miss Darkshore and the birds in the high branches, and the sound of rain on leaves. Here it's all sand and clicking." } },
    darkmoon_faire = { { id = "tp_darkmoon_faire", text = "I hear there's a faire that travels about with fortune-tellers and strange foods. If it ever comes to Silithus, I'll be the first in line, just to eat something that isn't a worm." } },
    gadgetzan = { { id = "tp_gadgetzan", text = "The goblins from Gadgetzan come through with spices and charge me for the sand in the jar. I pay it, because the spices hide the taste of everything else." } },
    _none = { { id = "tp_none", text = "I wouldn't know, dear. Ask the Commander, or ask the guards; they hear more than I do, Elune bless them." } },
  },
}

P:NPC {
  key = "beetix", id = TODO_NPC("Beetix Ficklespragg"), name = "Beetix Ficklespragg",
  bible = "bibles/silithus.md", role = "questgiver", tier = "quest",
  communities = { "cenarion_hold" }, temper = { "sharp", "warm" }, values = { "loyal", "practical" },
  notices = { "craft", "status", "lock_shards" },

  impression = {
    first = "She fusses over her poisoned cousin like a mother hen.",
    third = "{name} met Beetix Ficklespragg, a goblin alchemist at Cenarion Hold whose cousin Noggle came back poisoned from the desert.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Hey, it's you, pal! Noggle's sleepin' like a baby, so you're still my favourite customer by a mile." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh, it's you. Noggle's still breathin', no thanks to you, pal, so what are ya after this time?" },
    { id = "g_default", text = "Beetix Ficklespragg, at your service, pal, and if you've got a strong stomach, I've got work that pays. It's mostly venom sacs, so don't wear your good gloves, because I don't cover laundry." },
    { id = "g_back", when = { metBefore = true }, text = "Hey, it's you, pal! Noggle's still breathing, so you're still my favourite customer." },
    { id = "g_saved", when = { questDone = TODO_QUEST("Noggle's Last Hope") }, text = "Look at him, sleeping like a baby, pal. A baby who owes me a fortune in antidotes, but still." },
    { id = "g_away", when = { away = 14 }, text = "Hey, you're back after {away}! Noggle's still breathing, I'm still brewing, and my prices have only gone up a little, pal, so welcome home." },
    { id = "g_word_deceived", when = { word = "deceived" }, text = "Word around the Hold is you spun somebody a story they bought whole, and as a goblin, pal, I've got to say I'm proud. Just don't try it on me, because I wrote the book and I sell copies." },
    { id = "g_word_persuaded", when = { word = "persuaded" }, text = "Word is you talked somebody round today, pal, and that's a skill worth good money, so try it on Noggle and his antidote sometime and I'll call you a genius." },
  },

  notice = {
    { id = "n_alch", cat = "craft", when = { profession = { "Alchemy" } },
      text = "Ooh, an alchemist! You can tell by the singed eyebrows, pal. Don't touch anything on the left side of the bench, because the left side is where things go boom." },
    { id = "n_poison", cat = "status", when = { debuffType = "Poison" },
      text = "You're a funny colour, pal, and I've seen that colour on Noggle. Sit down before you fall down, and don't lick anything, because I charge for antidotes." },
    { id = "n_lock_shards", cat = "lock_shards", when = { class = "WARLOCK", carrying = { id = 6265, min = 5 } },
      text = "You've got souls rattling in that bag, pal, I can hear 'em, and I'm telling you now that my cousin's isn't going in one. Noggle's still using it, poisoned or not, so keep your shards pointed somewhere else." },
  },

  start = "hello",
  nodes = {
    xapala = {
      big = true,
      lines = { { id = "xapala_default", text = "Maybe, pal, though I've a suspicion that what he really needs is for somebody to fetch the venom samples so I can finish the cure. He's not as sick as he says, but he's not as well as he thinks, either, and the scorpids out there aren't getting any friendlier." } },
      choices = {
        { text = "I'll lay hands on him and see what the Light can do.", next = "BACK", reply = "Go on, then, pal, and if it works, you'll have to tell me how, because I'd like to bottle it.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "I'll fetch the samples. Prayer won't mix your potion.", next = "BACK", reply = "That's the spirit, pal, and you can call it a partnership, though you'll be doing all the fetching.", fx = { align = { light = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xwarcl = {
      big = true,
      lines = { { id = "xwarcl_default", text = "Somethin' with a stinger and a bad attitude, out north where he had no business picking herbs, and now I'm brewing antidotes at cost, which hurts me nearly as much as the venom hurts him. If you're fighting out there, pal, buy your own antidotes before you go, because I'm not nursing two of you for free." } },
      choices = {
        { text = "Look after your own first. That's what family is for.", next = "BACK", reply = "Ma always said so, pal, and I'll keep at it, even if Noggle's the most expensive cousin in Kalimdor.", fx = { align = { honor = 1 } } },
        { text = "He knew the risks. Let him pay the price.", next = "BACK", reply = "He's paying it, pal, believe me, with every groan, and I'm the one who has to listen to him.", fx = { align = { honor = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xhuntcl = {
      big = true,
      lines = {
        { id = "xhuntcl_default", text = "Every one, pal, because you can't brew an antidote without the poison, and the poison doesn't come in a jar. A hunter who knows where to cut gets me a clean sac, and a warrior who doesn't gets me a splattered mess I can't use or sell." },
        { id = "xhuntcl_pet", when = { pet = { type = "Beast" } }, text = "Every one, pal, because you can't brew an antidote without the poison, and a hunter who knows where to cut brings me a clean sac. Keep {pet} back from the stingers while you work, though, because I'm already nursing one patient." },
      },
      choices = {
        { text = "I'll bring you what heals people. That's worth the hunt.", next = "BACK", reply = "Now that's a worthy hunter, pal, and I'll pay you for the sacs and thank you for the rest.", fx = { align = { light = 1 } } },
        { text = "I hunt for the coin. What you brew is your business.", next = "BACK", reply = "Fair enough, pal, and as long as the sacs are clean, I'll never ask why you're hunting.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xhcast = {
      big = true,
      lines = { { id = "xhcast_default", text = "Only if you start charging, pal, and then we'd have to talk about splitting the market. Between you and me, the venom out of those stingers is nasty stuff, and if your Light or your loa can ease Noggle where my potions can't, I'll call it a fair trade and a cheap one." } },
      choices = {
        { text = "I'll tend Noggle for nothing. Keep your potions for others.", next = "BACK", reply = "You're a better person than I am, pal, and I'll tell Noggle that, though he'll probably try to bill you.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "My healing has a price too, Beetix. Name your cut.", next = "BACK", reply = "Ha, a fellow professional, and I respect that, pal, so let's call it ten percent and a free bandage.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    xhsham = {
      big = true,
      lines = { { id = "xhsham_default", text = "The stingers out here feed on things that oughtn't be eaten, pal, and the silithid poison whatever they don't eat. I've tested samples from the edge of Hive'Ashi that would fell a thunder lizard, and the closer to the hives they come from, the worse it gets and the more it's worth." } },
      choices = {
        { text = "Antidotes won't fix this land. It needs healing.", next = "BACK", reply = "Maybe not, pal, but they'll fix Noggle, and right now that's the only patient I care about.", fx = { align = { honor = 1 } } },
        { text = "Venom that strong must be worth something. Sell it.", next = "BACK", reply = "I've thought about it, pal, believe me, but the Circle would have my licence, and I'd have to start over in Gadgetzan.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xmage = {
      big = true,
      lines = { { id = "xmage_default", text = "Bad enough that I'm spendin' every copper on antidotes, and every hour watching him sleep, which is time I could be billing. If a mage could slow the venom with a frost spell, pal, I'd pay good coin for the experiment, but nobody seems keen." } },
      choices = {
        { text = "I'll help Noggle however I can.", next = "BACK", reply = "You're a pal, pal, and I'll put your name on the bottle when it's finished, which is the highest honour I can offer.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "That's your problem, not mine.", next = "BACK", reply = "Fair enough, pal, but if you ever get stung, don't come knocking on my door, because the price just went up.", fx = { affinity = -1, align = { light = -1 } } },
        { text = "I'll look for samples.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xlock_default", text = "I don't know, pal, so I'm askin', and I'm desperate enough to try anything that won't kill him faster. And if your trick costs extra, it's going on Noggle's tab." },
        { id = "xlock_demon", when = { pet = { type = "Demon" } }, text = "I don't know, pal, so I'm askin', and I'm desperate enough to try anything that won't kill him faster, even with your demon breathin' on the back of my neck. And if your trick costs extra, it's going on Noggle's tab, and so does anything that thing knocks over." },
      },
      choices = {
        { text = "I won't experiment on your cousin. It's too risky.", next = "BACK", reply = "That's sensible, pal, and probably right, though I was hoping someone would say yes so I didn't have to.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "I'll try a curse, if you're paying. He may scream.", next = "BACK", reply = "I'm paying, pal, sort of, through Noggle's tab, so go ahead and try, but stand back from the cot.", fx = { align = { light = -1 } } },
        { text = "I don't know any such trick.", next = "BACK" },
      },
    },
    xapriest = {
      big = true,
      lines = { { id = "xapriest_default", text = "Bad enough that he's started calling me by his mother's name, pal, and Noggle's mother was a terrifying woman who audited her own children, so that's no compliment. I've slowed the venom with every tonic I know, but slowing isn't curing, and I'll take a prayer, a potion or a miracle, whichever turns up first and cheapest." } },
      choices = {
        { text = "Prayer and potions together. Neither should have to work alone.", next = "BACK", reply = "I've been sayin' it all along, pal, and if you can bring the prayer, I'll bring the potion, and we'll see who wins.", fx = { align = { light = 1 } } },
        { text = "Trust your tonics. A prayer won't draw venom out.", next = "BACK", reply = "I'm trusting them, pal, but I'd trust them a lot more if I had better venom to work with.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = { { id = "xdruid_default", text = "Maybe, pal, if your healing's as good as everybody says. The druids here sang over him for an hour and he stopped twitching, but the venom's still in him, so I figure magic slows it and chemistry finishes it, and I'm the chemistry, at very reasonable rates." } },
      choices = {
        { text = "Work with the druids. Noggle's life matters more than credit.", next = "BACK", reply = "You're right, pal, and I'll let them have the credit, as long as Noggle gets his leg back.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Keep your own cure. The druids would only take the credit.", next = "BACK", reply = "They'd take the credit and charge me for it, pal, so I'll finish the cure myself and send them a thank-you card.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_alt_other", when = { alt = { faction = "other" }, metBefore = false },
          text = "Huh, you've got the same face as a {altrace} named {alt}, pal, from the other side, who brought me a sack of stingers and didn't haggle, which I'm still suspicious of. Related? Doesn't matter, as long as you've got the same habit of bringing me venom." },
        { id = "h_alt_higher", when = { alt = { higher = true } },
          text = "{alt} was in here last week, all scars and stingers, and Noggle hasn't stopped talking about it, which is a mercy, because it beats his moaning. You've got the look of someone headed the same way, pal, and I'll have the jars ready." },
        { id = "h_kills", tags = { "news" }, when = { killed = { name = "Stonelash", min = 20 } },
          text = "You've been squashing scorpids by the dozen, I hear, pal, which is lovely, because every one you kill is one less that can sting Noggle again. Not that it'll stop him; he always finds a way." },
        { id = "h_apaladin", when = { class = "PALADIN" },
          text = "A paladin! Oh, you're just what I need, pal, because Noggle's been moaning for a miracle all week, and I'd much rather you supplied one than I paid for another potion." },
        { id = "h_shamancl", when = { class = "SHAMAN" }, text = "A shaman! Can you heal venom with a totem, or a chant, or anything else that doesn't cost me reagents, pal? Noggle's eating my profits faster than the venom's eating him." },
        { id = "h_magecl", when = { class = "MAGE" },
          text = "A mage! You don't happen to have a spell for curing scorpid venom, do you, pal? No? Then you're about as useful as a priest who's run dry, and I'll need samples instead." },
        { id = "h_lockcl", when = { class = "WARLOCK" },
          text = "You've got that look, pal, the one the curse-throwers get. You know poison, don't you? Maybe you'll know a trick I don't for drawing venom out of a goblin, and I'd pay to learn it." },
        { id = "h_default", key = true,
          text = "My cousin Noggle gathers rare herbs for the alchemists here, pal, or he did until he came back with enough venom in him to drop a kodo. I've slowed it down, but slowing isn't stopping, and I need samples of whatever bit him." },
        { id = "h_venom", tags = { "news" }, when = { questActive = TODO_QUEST("Deadly Desert Venom") },
          text = "He came in from the north, so it's stonelash scorpids or sand skitterers, pal, and I'd bet my shirt and my shop on it. Stingers and fangs, as many as you can carry." },
        { id = "h_hope", tags = { "news" }, when = { questActive = TODO_QUEST("Noggle's Last Hope") },
          text = "The first antidote didn't take, pal, which means somethin' nastier got him down south, and that's a whole batch of reagents down the drain. I need fewer samples this time, but from more kinds of nasty, so this is our last shot." },
        { id = "h_satchel", when = { questActive = TODO_QUEST("Noggle's Lost Satchel") },
          text = "He's awake and already moaning about his bag, pal. If you find it, check the reagents are all there before he does, or I'll never hear the end of it, and he'll bill me for the missing ones." },
        { id = "h_hpriest", when = { class = "PRIEST", race = { "Troll", "Scourge" } }, text = "A priest, and just in time, pal, because Noggle's been moaning about dying all morning, and I'd love a second opinion that doesn't cost me reagents." },
        { id = "h_apriest", when = { class = "PRIEST", faction = "Alliance" },
          text = "A priest! Oh, thank the Cartel, could you look at Noggle, pal? I'll still need the samples, mind, because whatever's in him is too stubborn for one prayer." },
        { id = "h_warcl", when = { class = "WARRIOR" },
          text = "A warrior! You look tough enough to take a scorpid's sting and walk it off, pal, which is more than my idiot cousin managed." },
        { id = "h_huntcl", when = { class = "HUNTER" },
          text = "A hunter! Bring me venom sacs and stingers, pal, because every bug and scorpid in this desert is a cure for somethin', eventually, and a cure's worth money." },
        { id = "h_druidcl", when = { class = "DRUID" }, text = "A druid! Perfect, you know poisons from the leaves out, pal, and my cousin Noggle could use whatever trick you've got for silithid venom." },
        { id = "h_dd_poison", when = { questDone = TODO_QUEST("The Perfect Poison") }, text = "I hear you've been fetching venom sacs for that Ravenholdt fellow down the street, pal, and I won't pretend that doesn't sting a little, professionally speaking. Next time, bring me first refusal and I'll beat his price, probably." },
      },
      again = {
        { id = "h_again", text = "Make it snappy, pal; I've got a pot about to boil over, and the last one that boiled over took the tent flap with it." },
        { id = "h_again2", text = "Go ahead, pal, ask. Noggle's not going anywhere, and neither is his bill." },
      },
      choices = {
        { text = "Can druid craft cure Noggle where alchemy can't?", next = "xdruid", when = { class = "DRUID" } },
        { text = "Why is the venom in Silithus so much worse than elsewhere?", next = "xhsham", when = { class = "SHAMAN" } },
        { text = "How is Noggle doing?", next = "noggle" },
        { text = "You must brew by the barrel for the Hold.", next = "work" },
        { text = "I know a little alchemy myself.", next = "alchemist", when = { profession = { "Alchemy" } } },
        { text = "A goblin working for druids is a strange sight.", next = "goblin" },
        { text = "Venom like that would coat a blade nicely.", next = "x_rogue", when = { class = "ROGUE" } },
        { text = "Noggle's poisoning looks bad.", next = "xmage", when = { class = "MAGE" } },
        { text = "Could a curse really help draw out venom?", next = "xlock", when = { class = "WARLOCK" } },
        { text = "How bad is Noggle's poisoning, really?", next = "xapriest", when = { class = "PRIEST", faction = "Alliance" } },
        { text = "A priest's healing could put you out of business, Beetix.", next = "xhcast", when = { class = "PRIEST", race = { "Troll", "Scourge" } } },
        { text = "What stung Noggle so badly, Beetix?", next = "xwarcl", when = { class = "WARRIOR" } },
        { text = "Do hunters' kills really help you make cures, Beetix?", next = "xhuntcl", when = { class = "HUNTER" } },
        { text = "Can a paladin really help Noggle, Beetix?", next = "xapala", when = { class = "PALADIN" } },
        { text = "I'll keep an eye out for nasty things with stingers.", next = "END" },
      },
    },

    noggle = {
      lines = {
        { id = "n_default", text = "He's lying on that bench asking who he is and where he is, pal, which is an improvement on yesterday, when he was asking who I was. The poison's in his blood and I can keep it from his heart, but not forever." },
        { id = "n_saved", when = { questDone = TODO_QUEST("Noggle's Last Hope") },
          text = "He jumped up off the bench yelling that he was cured, and then fell straight back down again, which I'm calling a success, pal. He'll be weak for a while, but he'll live to annoy me and pay me back." },
      },
      choices = {
        { text = "What stung him?", next = "noggle_sting" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    noggle_sting = {
      lines = {
        { id = "ns_default", text = "Somethin' big, he says, when he's making sense, pal. The rest is mumbling about a scorpid and a nest and his satchel, mostly the satchel." },
        { id = "ns_known", when = { questDone = TODO_QUEST("Noggle's Last Hope") },
          text = "Deathclasp, the big scorpid in the southern mountains, chased him into a whole nest of stonelash flayers, pal. The idiot ran straight from one into the other, and lost his bag doing it, with a week's herbs inside." },
      },
      choices = {
        { text = "Someone should deal with that scorpid.", next = "noggle_deathclasp" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    noggle_deathclasp = {
      lines = { { id = "nd_default", text = "Captain Kozus has a poster up about her, and a reward, which is nice, pal. I'd add to it myself if I didn't need every coin for antidotes." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    work = {
      lines = { { id = "w_default", text = "Potions for the soldiers, mostly, pal: healing, antivenom, something for the heat. Noggle brings in the herbs from the wild, I turn them into something worth drinkin', and the Circle pays on time, which in my experience makes 'em a rare customer." } },
      choices = {
        { text = "So it's a family business.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    alchemist = {
      lines = { { id = "al_default", text = "You know venom's tricky, pal: every critter brews its own, and the cure has to match. If you've got samples you don't need, I'm buying, and if you've got advice, I'm listening, for once, and for free." } },
      choices = {
        { text = "I'd share what I know for nothing.", next = "BACK", fx = { affinity = 2, trait = { kind = 1 } } },
        { text = "Advice costs extra, Beetix.", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } },
      },
    },
    goblin = {
      lines = { { id = "g_default3", text = "Making money, pal, same as anywhere. The druids need potions, the potions need herbs, and nobody else wanted to come to a desert full of bugs, so the prices are excellent and the competition's dead, or stung." } },
      choices = {
        { text = "Profit before people, then?", next = "goblin_family" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    goblin_family = {
      lines = { { id = "gf_default", text = "Profit before people, sure, but family before profit, pal, and don't you tell anybody in Gadgetzan I said so. Noggle's an idiot, but he's my idiot." } },
      choices = { { text = "Your secret's safe.", next = "BACK", fx = { affinity = 1 } }, { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    x_rogue = {
      lines = {
        { id = "xr_default", text = "It would, pal, and it'd coat your fingers just as nicely if you hold the vial like that, because Noggle's still half green from one sting. I'll sell what I can spare at the going rate, but anything off those southern stingers goes into his antidote first, family before business." },
      },
      choices = {
        { text = "Family first. I'd do the same.", next = "BACK", reply = "I knew you'd understand, pal, and if you ever need something for your own family, I'll sell it at the cousin rate.", fx = { affinity = 2, align = { honor = 1 } } },
        { text = "Everything has a price, Beetix. Name yours.", next = "BACK", reply = "My price, pal, is a venom sac the size of your fist, and if you bring two, we'll talk about the good stuff.", fx = { affinity = -1, align = { honor = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    knows = { { id = "tp_knows", text = "Herbs, poisons, or who owes who, pal, and that last one's a long list. Pick one." } },
    background = { { id = "tp_bg", text = "Steamwheedle born, Steamwheedle trained, and stuck in a desert because the money's good, pal. What else is there?" } },
    advice = { { id = "tp_ad", text = "If somethin' in this desert has a tail, pal, assume the tail's poisoned, and you'll be right nine times in ten." } },
    steamwheedle = { { id = "tp_cartel", text = "The Cartel doesn't run this fort, pal, but it sells to it, which is better: all the profit, none of the bugs." } },
    gadgetzan = { { id = "tp_gadgetzan", text = "Gadgetzan's got the best alchemy suppliers in Kalimdor, and I'd be there right now if Noggle hadn't gone and got himself stung. He's an investment, you see, and I protect my investments." } },
    silithid_hives = { { id = "tp_silithid_hives", text = "The hives are full of venoms and ichors that'd make an alchemist rich, pal, if she lived long enough to sell them. I've got the bottles, I just need someone else's arm." } },
    booty_bay = { { id = "tp_booty_bay", text = "Booty Bay's a fine market, but you can't sell scorpid venom to sailors, not twice anyway. I'm sticking to the desert, where the customers are desperate." } },
    _none = { { id = "tp_none", text = "Never heard of it, pal, and unless it's poisonous or pays well, I don't much care." } },
  },
}
