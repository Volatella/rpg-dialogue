-- Stonetalon folk an earlier pass missed: Darn Talongrip at Malaka'jin and Gatekeeper Kordurus at the Talon Den
-- on Stonetalon Peak. Saern Priderunner (the scan's "Sunwalker Saern") is also here because the scan filed her
-- under this pack, though in Classic she stands on Hunter Rise in Thunder Bluff. Voice: bibles/missed.md
local P = RPGDialogueAPI:Pack("rpgd.stonetalon")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Darn Talongrip: orc at Malaka'jin.
P:NPC {
  key = "darn_talongrip", id = TODO_NPC("Darn Talongrip"), name = "Darn Talongrip", gender = "male",
  bible = "bibles/missed.md", role = "soldier", tier = "service",
  communities = { "malakajin" }, temper = { "grim", "blunt" }, values = { "brave", "loyal" },
  notices = { "class", "race" },
  impression = {
    first = "Darn Talongrip is an orc who stands at the edge of Malaka'jin facing the spider canyon to the north, with an axe he sharpens more than he needs to. The trolls give him room, and he plainly has one thing on his mind.",
    third = "{name} met Darn Talongrip, an orc at Malaka'jin with a grudge against the spiders of Sishir Canyon.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Throm-ka, friend. If you're bound for the canyon, I'll gladly tell you what waits." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Throm-ka, {class}. If you're bound for the canyon, go. I won't hold you back." },
    { id = "g_default", text = "Throm-ka, {class}. If you are bound for the canyon north of here, tell me now, because I would know who else is hunting there." },
    { id = "g_done", when = { questDone = TODO_QUEST("Arachnophobia") }, text = "They say you killed Besseleth. I would have had it be my axe, but she is dead, and I will not be small about how." },
    { id = "g_back", when = { metBefore = true }, text = "You came back, then. Have you been to the canyon, or do you only talk of it as the others do?" },
  },
  notice = {
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "You've a tracker's eyes, so you can read the webs in Sishir Canyon better than I can, and you will know that the big one does not come out for small prey." },
    { id = "n_orc", cat = "race", when = { race = "Orc" },
      text = "It is good to hear an orc's step among all these trolls. They are worthy allies, but they laugh at everything, and I have not felt like laughing for some time." },
  },
  start = "hello",
  nodes = {
    x8_axe = {
      lines = {
        { id = "x8_axe_1", text = "It needs it. Every time I look north toward the webs, the edge feels dull to me, and the stone gives my hands something to do besides shake. Xen'Zilla laughs at me for it and says the axe will be a needle by the time I use it." },
      },
      choices = {
        { text = "Your hands shake?", next = "x8_axe2" },
        { text = "An axe sharpened by grief cuts true.", next = "BACK", reply = "It cuts, and while it moves I am a warrior. When it rests, I am only a man whose mate is in a spider's den." },
        { text = "Keep the edge keen. I'll ask about something else.", next = "BACK" },
      },
    },
    x8_axe2 = {
      lines = {
        { id = "x8_axe2_1", text = "Only when I stop. A warrior should not admit it, but you asked plainly, so I answer plainly. When the axe is moving, I am a warrior, and when it rests, I am only a man whose mate is in a spider's den." },
      },
      choices = {
        { text = "Then keep the axe moving until the day comes.", next = "BACK" },
      },
    },
    x8_speak = {
      lines = {
        { id = "x8_speak_1", text = "Every night, when the trolls are asleep and nobody can hear. I tell her what the scouts saw that day and which spider I will kill first, and sometimes I tell her that I am a fool for waiting, and the canyon never answers." },
        { id = "x8_speak_2", when = { race = "Orc" }, text = "Every night, brother, as our fathers spoke to the dead in the old days before the demon blood. I tell her what the scouts saw and which spider I will kill first, and the canyon never answers." },
      },
      choices = {
        { text = "Does it help you?", next = "x8_speak2" },
        { text = "She hears you, I think.", next = "x8_speak2" },
      },
    },
    x8_speak2 = {
      lines = {
        { id = "x8_speak2_1", text = "I do not know. But when I stop speaking, the silence afterward is easier to sleep in, and that is enough. Kerga always said I never talked enough when she was alive, so perhaps I am making up for it." },
      },
      choices = {
        { text = "She'd laugh at that.", next = "BACK", reply = "She would, loudest of anyone. Thank you for reminding me of it." },
      },
    },

    hello = {
      lines = { { id = "h_default", text = "I am Darn Talongrip. I came to these mountains with my mate to scout for the Warchief, and the spiders of Sishir Canyon took her from me, so now I stand here and wait for the day I am strong enough to go in after them." } },
      again = {
        { id = "h_again", text = "Say it plainly, {class}." },
        { id = "h_again2", text = "I am not going anywhere until the canyon is clean." },
      },
      choices = {
        { text = "Tell me about the spiders.", next = "spiders" },
        { text = "Why wait? Go in and avenge her.", next = "wait" },
        { text = "How do you find life among the Darkspear?", next = "trolls" },
        { text = "What was your mate's name?", next = "yname" },
        { text = "Does anyone help you train?", next = "ytrain" },
        { text = "What will you do after?", next = "yafter" },
        { text = "An orc should not grieve alone. Let me help.", next = "yhelp", when = { race = "Orc" } },
        { text = "What did you and your mate do, before the canyon?", next = "w5_before" },
        { text = "You sharpen that axe more than it needs.", next = "x8_axe" },
        { text = "Do you speak to Kerga, at the canyon's edge?", next = "x8_speak" },
        { text = "Strength and honor, Darn.", next = "END" },
      },
    },
    w5_before = {
      lines = { { id = "w5_before_l", text = "We scouted. Up from the Barrens, along the ridges, mapping every pass for the Warchief. Kerga could find a path where I saw only rock. She laughed at me for it, every day. I would give everything I own to hear her laugh at me again." } },
      choices = {
        { text = "Would she want you waiting here like this?", next = "w5_before2" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    w5_before2 = {
      lines = { { id = "w5_before2_l", text = "No. She would tell me to go home and stop scaring the trolls. But her bones are in that canyon, and I am not leaving it while the spiders keep them. When I am strong enough, I will go in. Then I will go home, and she can laugh at me from the ancestors." } },
      choices = {
        { text = "She'd be proud of your patience, I think.", next = "BACK", reply = "Perhaps. She was never patient herself. One of us had to learn." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    spiders = {
      lines = { { id = "s_default", text = "The Deepmoss, the trolls call them, and there are more of them in that canyon than there are stones. They are led by a great green brood mother named Besseleth, and it was her web my mate was found in." } },
      choices = {
        { text = "Is there a bounty on Besseleth?", next = "bounty" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    bounty = {
      lines = { { id = "b_default", text = "There is a notice posted at Sun Rock Retreat, and Maggran Earthbinder will reward whoever brings her fang. I do not care for the reward, only that the fang is brought." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    wait = {
      lines = { { id = "w_default", text = "I went in once, alone and in a rage, and the trolls carried me out with poison in three wounds. Rage is a fine thing to carry into battle, but I learned that day that it is not a plan." } },
      choices = { { text = "A hard lesson. Something else.", next = "BACK" } },
    },
    trolls = {
      lines = { { id = "t_default", text = "Xen'Zilla hunts the same spiders for the camp's meat, and he does not ask me to talk about it, which I respect. The witch doctor offered me a charm for my grief, and I told him an orc keeps his grief until it has done its work." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    yname = {
      lines = {
        { id = "yyname_d", text = "Kerga. She laughed louder than any orc in Orgrimmar and threw an axe better than me. The Warchief sent us here together. The spiders took her in the night, and I did not wake in time." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    ytrain = {
      lines = {
        { id = "yytrain_d", text = "The Darkspear hunters let me spar with them, and their witch doctor gives me bitter tea for the poison. They say I fight angry. I say anger is all I have left of her." },
      },
      choices = {
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    yafter = {
      lines = {
        { id = "yyafter_d", text = "I do not know. I have thought only of the canyon, and of the great spider Besseleth. Some say vengeance leaves you empty. Some say it is the only way to let the dead rest." },
      },
      choices = {
        { text = "Avenge her. Her spirit demands it.", next = "BACK", reply = "Yes. That is what I tell myself every night.", fx = { align = { honor = -1 } } },
        { text = "Honour her by living, not only by killing.", next = "BACK", reply = "Perhaps. Kerga would say the same, and laugh at me for being slow.", fx = { align = { honor = 1 } } },
      },
    },
    yhelp = {
      lines = {
        { id = "yyhelp_v0", when = { race = "Orc" }, text = "Then come with me, {g:brother|sister}, and we will cut through the webs together. Bring fire, for the spiders hate it, and a strong stomach." },
        { id = "yyhelp_d", text = "Then come with me when I go, and we will cut a path through the webs together. Bring fire, for the spiders hate it. And bring a strong stomach." },
      },
      choices = {
        { text = "I'll be ready.", next = "BACK", reply = "Good. I will wait for you.", fx = { affinity = 1 } },
      },
    },
  },
  topics = {
    kerga = { { id = "ytp_kerga", text = "Kerga was my mate. Her laugh was louder than a war drum." } },
    malaka_jin = { { id = "ytp_malaka_jin", text = "Malaka'jin is a troll camp, but they have made me welcome. I owe them for it." } },
    background = { { id = "tp_bg", text = "A scout of the Horde, sent to Stonetalon. I had a mate, and the canyon has her bones." } },
    _none = { { id = "tp_none", text = "Nothing of that, no. I know one canyon and what lives in it." } },
  },
}

-- Gatekeeper Kordurus: keeper of the grove guarding the entrance to the Talon Den, Stonetalon Peak.
P:NPC {
  key = "gatekeeper_kordurus", id = TODO_NPC("Gatekeeper Kordurus"), name = "Gatekeeper Kordurus", gender = "male",
  bible = "bibles/missed.md", role = "guard", tier = "service",
  communities = { "stonetalon_peak" }, temper = { "stern", "calm" }, values = { "dutiful", "nature" },
  notices = { "class", "craft" },
  impression = {
    first = "Gatekeeper Kordurus is a keeper of the grove who stands before the Talon Den on Stonetalon Peak, antlered and still as the trees around him. He looked me over the way a forest looks over a campfire.",
    third = "{name} met Gatekeeper Kordurus, the keeper of the grove who guards the Talon Den on Stonetalon Peak.",
  },
  greetings = {
    { id = "g_disp_warm", when = { disposition = { min = 60 } }, text = "Ah, friend. The Talon Den's doors open to you, as they should. Pass in peace." },
    { id = "g_disp_cold", when = { disposition = { max = 34 } }, text = "Hold, {class}. The Talon Den does not open freely to you. State your purpose." },
    { id = "g_default", text = "Hold, {class}. You stand at the door of the Talon Den, and none pass it who mean harm to this mountain." },
    { id = "g_back", when = { metBefore = true }, text = "You come again to the Den. Walk in peace, as you did before." },
  },
  notice = {
    { id = "n_druid", cat = "class", when = { class = "DRUID" },
      text = "A child of the Dream stands before me. Enter freely, for the Den was made for those who walk as you walk." },
    { id = "n_engineer", cat = "craft", when = { profession = "Engineering" },
      text = "You smell of oil and blasting powder, as the goblins in the vale below do. I shall let you pass, but leave your machines outside the grove." },
  },
  start = "hello",
  nodes = {
    x8_talon = {
      lines = {
        { id = "x8_talon_1", text = "The Druids of the Talon, who take the shape of the great birds and ride the winds above these peaks. They keep the mountain's high places as other druids keep the groves, and they have watched the felling from above with grief that I cannot share, for I do not leave the ground." },
        { id = "x8_talon_2", when = { class = "DRUID" }, text = "The Druids of the Talon, who take the bird's shape and keep the peaks as you keep the groves. You may one day learn their ways yourself, child of the Dream, for they teach those who come to the Den with patience." },
      },
      choices = {
        { text = "Can't the druids drive the goblins out?", next = "x8_talon2" },
        { text = "Watching from above must be its own kind of torment.", next = "BACK", reply = "A torment, yes, and the druids send what they see to the council, and the council counsels patience while the trees go down." },
      },
    },
    x8_talon2 = {
      lines = {
        { id = "x8_talon2_1", text = "They are scholars of the wind, not soldiers, and a druid who goes to war comes back changed. They send what they see to the council, and the council counsels patience, and the patience goes on while the trees go down." },
      },
      choices = {
        { text = "Patience has a cost too.", next = "BACK", reply = "I count it every day at this gate." },
      },
    },
    x8_look = {
      lines = {
        { id = "x8_look_1", text = "A traveller who carries the scent of somewhere else, and wears it lightly or heavily as their deeds have earned. Tell me, what have you taken from the forests you walked through to come here?" },
        { id = "x8_look_2", when = { profession = { "Herbalism", "Skinning" } }, text = "Someone who takes from the wild for their trade, for the green of herbs or the blood of beasts is on your hands. Tell me honestly, what have you taken from the forests you walked through to come here?" },
      },
      choices = {
        { text = "Only what I needed, and no more.", next = "BACK", reply = "Welcome, for that is the whole of what the forest asks.", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "Whatever I wanted. The wild is vast.", next = "BACK", reply = "It was vast, once. Ask the Charred Vale how vast it remains.", fx = { trait = { skeptical = 1 } } },
        { text = "Why do you ask?", next = "x8_look2" },
      },
    },
    x8_look2 = {
      lines = {
        { id = "x8_look2_1", text = "No one reaches this gate without taking something, even if only a path through the trees. I do not judge the taking, only the thought that comes with it, and you have given me yours." },
      },
      choices = {
        { text = "Then I hope I've answered well.", next = "BACK" },
      },
    },

    hello = {
      lines = { { id = "h_default", text = "I am Kordurus, a son of the forest lord's line, and the keeping of this gate was given to me. Behind me the druids of the peak take their counsel, and before me lies a mountain that is being cut and burned a little more with every moon." } },
      again = {
        { id = "h_again", text = "The gate hears you. What more would you ask of it?" },
        { id = "h_again2", text = "Long have I stood here; patience comes easily now." },
      },
      choices = {
        { text = "What is the Talon Den?", next = "den" },
        { text = "Who is cutting the mountain?", next = "cutting" },
        { text = "You don't seem to trust strangers.", next = "trust" },
        { text = "Do you ever leave the gate?", next = "yleave" },
        { text = "What do you remember of the mountain before?", next = "ybefore" },
        { text = "Should the keepers make war on the goblins?", next = "ywar" },
        { text = "A druid of the Circle greets you, Gatekeeper.", next = "ydruid", when = { class = "DRUID" } },
        { text = "What do the druids say behind your gate?", next = "w5_druids" },
        { text = "Who are the druids who gather in the Talon Den?", next = "x8_talon" },
        { text = "What do you see when you look at me, Gatekeeper?", next = "x8_look" },
        { text = "I come in peace, Gatekeeper.", next = "END" },
      },
    },
    w5_druids = {
      lines = { { id = "w5_druids_l", text = "They say the mountain is dying a tree at a time, and that the Venture Company does not hear the words \"slow down\". Some argue for war. Some argue for patience. Keeper Albagorm listens to all of them and says little, which frustrates the young ones." } },
      choices = {
        { text = "Which do you argue for?", next = "w5_druids2" },
        { text = "I am of the Circle. I'll stand with whatever the Keeper decides.", next = "BACK", when = { class = "DRUID" }, reply = "The Keeper values those who wait for counsel. You are welcome behind the gate, druid." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w5_druids2 = {
      lines = { { id = "w5_druids2_l", text = "I argue for nothing. I keep the gate. But if you asked me in the quiet of the evening, I would tell you that patience is a word for those whose roots are not being cut. The trees on the lower slopes have no time left to wait." } },
      choices = {
        { text = "The Circle must strike before the mountain is lost.", next = "BACK", reply = "Speak softly. Some within would agree with you, and some would not forgive you for it.", fx = { align = { order = -1 } } },
        { text = "The Keeper is wise. Rash war would only burn more.", next = "BACK", reply = "The Keeper says the same. I hope it is the true one.", fx = { align = { order = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    den = {
      lines = { { id = "d_default", text = "A hollow in the living rock where the druids of the Talon have gathered since before your grandsires' grandsires. Keeper Albagorm speaks for us there, and he has more patience with the young races than I have yet learned." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    cutting = {
      lines = { { id = "c_default", text = "The goblins of the Venture Company, who have stripped the Windshear Crag to bare stone and now look hungrily northward. They fell a tree that stood five hundred years to make a plank that will rot in ten." } },
      choices = {
        { text = "What will the keepers do about it?", next = "do_" },
        { text = "May I ask you something else?", next = "BACK" },
      },
    },
    do_ = {
      lines = { { id = "do_default", text = "What we are able, which is less than I would wish. We are few, and so we ask those who climb to this peak to carry our answer down to the Crag, and many have gone willingly." } },
      choices = { { text = "Let me ask you another question.", next = "BACK" } },
    },
    trust = {
      lines = { { id = "t_default", text = "I trust what a traveller does, and I have not yet seen what you will do. Many who came smiling to this mountain went away with its timber, and so I have learned to watch hands and pay little heed to faces." } },
      choices = { { text = "Then watch mine. Another question.", next = "BACK" } },
    },
    yleave = {
      lines = {
        { id = "yyleave_d", text = "Not in a hundred years. My father, Cenarius, gave this gate to my keeping, and I will keep it until the mountain falls or I do. The druids bring me news, and the wind brings me the rest." },
      },
      choices = {
        { text = "Let me ask you another question.", next = "BACK" },
      },
    },
    ybefore = {
      lines = {
        { id = "yybefore_d", text = "Green to the peaks, with waterfalls in every valley and eagles above. The Charred Vale was a forest of red pines. Now it is ash, and the eagles fly higher, and they do not come down." },
      },
      choices = {
        { text = "May I ask you something else?", next = "BACK" },
      },
    },
    ywar = {
      lines = {
        { id = "yywar_d", text = "Some of my kin say so, and they are loud. The druids counsel patience, for war burns forests too. I stand between them, and the mountain bleeds while we argue." },
      },
      choices = {
        { text = "Drive the goblins out by force.", next = "BACK", reply = "There is truth in that. I have felt it in my hooves.", fx = { align = { order = -1 } } },
        { text = "Patience. A war would burn what's left.", next = "BACK", reply = "The druids counsel the same. I hope it is wise.", fx = { align = { order = 1 } } },
      },
    },
    ydruid = {
      lines = {
        { id = "yydruid_v0", when = { class = "DRUID" }, text = "Then you are welcome, druid. Tell the council the Gatekeeper greets them, and that the Venture camps have moved another league north." },
        { id = "yydruid_d", text = "A druid is always welcome at the gate, and you may pass when the council allows. Tell them the Gatekeeper sends his greetings, and that the Venture camps have moved another league north." },
      },
      choices = {
        { text = "May I ask you something else?", next = "BACK" },
      },
    },
  },
  topics = {
    cenarius = { { id = "ytp_cenarius", text = "Cenarius is my father, and the father of all the keepers. His spirit walks in the forests still." } },
    charred_vale = { { id = "ytp_charred_vale", text = "The Charred Vale was a forest. The goblins burned it, and the wind still carries the ash." } },
    background = { { id = "tp_bg", text = "This gate has been my charge since the forest was whole, and I have had no other." } },
    venture_company = { { id = "tp_vc", text = "Goblins who cut and burn for coin. The Windshear Crag is their doing." } },
    _none = { { id = "tp_none", text = "That is not a matter for the gate. Ask Keeper Albagorm within." } },
  },
}

-- Cenarion Druid
P:NPC {
  key = "road_cenarion_druid", id = TODO_NPC("Cenarion Druid"), name = "Cenarion Druid",
  role = "druid", tier = "service",
  impression = {
    first = "A bruised leaf rests in an open palm.",
    third = "{name} spoke with Cenarion Druid.",
  },
  greetings = {
    { id = "g_first", text = "Look at the edge of this leaf." },
    { id = "g_back", when = { metBefore = true }, text = "I know your step now, friend." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Look at the edge of this leaf. The brown has crept halfway to the stem since the smoke came." },
        { id = "h_return", when = { metBefore = true }, narr = "A bruised leaf rests in an open palm.", text = "I know your step now, friend." },
      },
      again = { { id = "h_again", text = "What else brings you here?" }, { id = "h_more", text = "I am listening." } },
      choices = {
        { text = "Can the tree recover?", next = "detail" },
        { text = "What brings the Circle here?", next = "place" },
        { text = "Walk in peace.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "If the roots still draw clean water, yes. I shall know more when the next buds open." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "The sound of axes travels a long way through Stonetalon. Word of a dying grove travels farther." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
        { text = "Walk in peace.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I would sooner keep silent than lead you astray." } } },
}

-- Mirkfallon Keeper
P:NPC {
  key = "road_mirkfallon_keeper", id = TODO_NPC("Mirkfallon Keeper"), name = "Mirkfallon Keeper",
  role = "guard", tier = "service",
  impression = {
    first = "Antlers part the hanging vines.",
    third = "{name} spoke with Mirkfallon Keeper.",
  },
  greetings = {
    { id = "g_first", text = "Tread lightly in the Talon Den." },
    { id = "g_back", when = { metBefore = true }, text = "I remember you. Come a little closer." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Tread lightly in the Talon Den. A sleeper beneath these roots is aware of more than you might think." },
        { id = "h_return", when = { metBefore = true }, narr = "Antlers part the hanging vines.", text = "I remember you. Come a little closer." },
      },
      again = { { id = "h_again", text = "There's time yet." }, { id = "h_more", text = "What would you know?" } },
      choices = {
        { text = "What disturbs the sleepers?", next = "detail" },
        { text = "Is the lake still peaceful?", next = "place" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Axes above, careless feet below and the smell of smoke on a visitor's cloak. I ask you to leave haste outside." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "At dawn the water is quiet enough to hold a reflection. Lately that peace lasts a very short while." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I have no answer to give you." } } },
}

-- Stonetalon Grunt
P:NPC {
  key = "road_stonetalon_grunt", id = TODO_NPC("Stonetalon Grunt"), name = "Stonetalon Grunt",
  role = "guard", tier = "service",
  impression = {
    first = "Pine resin sticks to the axe haft.",
    third = "{name} spoke with Stonetalon Grunt.",
  },
  greetings = {
    { id = "g_first", text = "Take the bend wide on your way out." },
    { id = "g_back", when = { metBefore = true }, text = "You made it back. Speak, then." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Take the bend wide on your way out. A rider hugging the rock won't see who's coming down until their tusks meet." },
        { id = "h_return", when = { metBefore = true }, narr = "Pine resin sticks to the axe haft.", text = "You made it back. Speak, then." },
      },
      again = { { id = "h_again", text = "My ears are open." }, { id = "h_more", text = "Say what you came to say." } },
      choices = {
        { text = "Who comes down that fast?", next = "detail" },
        { text = "How do you fight them here?", next = "place" },
        { text = "Strength and honor.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Peons with news of harpies. I used to laugh till I saw what came after them." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Stand with your back to the cliff. Let them find out how much room a pair of wings needs." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "Strength and honor.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "Take that to someone who knows." } } },
}

-- Rynthariel the Keymaster
P:NPC {
  key = "road_rynthariel_the_keymaster", id = TODO_NPC("Rynthariel the Keymaster"), name = "Rynthariel the Keymaster",
  role = "guard", tier = "service",
  impression = {
    first = "A ring of keys hangs perfectly still.",
    third = "{name} spoke with Rynthariel the Keymaster.",
  },
  greetings = {
    { id = "g_first", text = "You may look about the Talon Den." },
    { id = "g_back", when = { metBefore = true }, text = "I know your step now, friend." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "You may look about the Talon Den. Leave anything you find beneath a seal exactly where it rests." },
        { id = "h_return", when = { metBefore = true }, narr = "A ring of keys hangs perfectly still.", text = "I know your step now, friend." },
      },
      again = { { id = "h_again", text = "What else brings you here?" }, { id = "h_more", text = "I am listening." } },
      choices = {
        { text = "What do your keys open?", next = "detail" },
        { text = "Do you carry every key?", next = "place" },
        { text = "Walk in peace.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "A few things the druids put away because even a well-meaning hand could wake something dangerous." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "No. Some doors open only to a voice that has long since fallen silent, and I am content to leave them so." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
        { text = "Walk in peace.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I would sooner keep silent than lead you astray." } } },
}
