-- Ruins of Ahn'Qiraj: the outer city beyond the Scarab Wall, where the Cenarion Circle's
-- Lieutenant General Andorov leads his Kaldorei Elite against General Rajaxx, and Ossirian
-- the Unscarred waits among the crystals.
-- Voices: bibles/dg_andorov.md, bibles/dg_ossirian.md
local P = RPGDialogueAPI:Pack("rpgd.dungeons")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Lieutenant General Andorov: night elf commander of the Kaldorei Elite inside the Ruins.
---------------------------------------------------------------------------
P:NPC {
  key = "dg_andorov", id = TODO_NPC("Lieutenant General Andorov"), name = "Lieutenant General Andorov",
  title = "Cenarion Circle",
  bible = "bibles/dg_andorov.md", role = "vendor", tier = "quest",
  temper = { "stern", "weary" }, values = { "dutiful", "loyal" },
  notices = { "race", "class" },
  impression = {
    first = "A veteran of the war who expected to die here, and still might.",
    third = "{name} fought beside Lieutenant General Andorov in the Ruins of Ahn'Qiraj.",
  },

  greetings = {
    { id = "dp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "Good to see you still standing. Out here, that's the best greeting anyone gets, and you've earned it." },
    { id = "dp_cold", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Keep your distance and keep your blade up, and we'll get along well enough." },
    { id = "g_default", text = "Keep your blade up and your eyes on the sand. The qiraji don't announce themselves." },
    { id = "g_rajaxx", when = { killed = { name = "General Rajaxx", min = 1 } }, text = "Rajaxx is dead. I've waited a thousand years to say that, and it sounds no less sweet than I hoped." },
    { id = "g_back", when = { metBefore = true }, text = "So you return to this pit. Good. My elite and I could use soldiers who don't flinch." },
  },

  notice = {
    { id = "n_ne", cat = "race", when = { race = "NightElf" },
      text = "One of our own. Ishnu-alah, {g:brother|sister}. Your grandmothers' grandmothers fought on this very sand." },
    { id = "n_horde", cat = "race", when = { race = { "Orc", "Troll", "Tauren", "Scourge" } },
      text = "The Circle says Horde and Alliance stand together here, and I will honor that. The qiraji do not care which banner you fly." },
    { id = "n_druid", cat = "class", when = { class = "DRUID" },
      text = "Fandral's people or Cenarius's, druid, it hardly matters in here. We need every claw." },
  },

  start = "hello",
  nodes = {
    x6_food = {
      lines = {
        { id = "x6_food_l0", text = "Whatever the ruins give us, which is little. There is a spring beneath the eastern court that the qiraji do not know of, and we have eaten scarab and silithid more often than I will tell you, roasted on fires of their own broken shells." },
      },
      choices = {
        { text = "Scarab. That's grim fare.", next = "x6_food2" },
        { text = "A hidden spring kept you all alive.", next = "x6_food2" },
      },
    },
    x6_food2 = {
      lines = {
        { id = "x6_food2_l0", text = "Grim, and you learn to stop tasting it. The first thing I will do outside this wall is eat a moonberry and weep, I think, and my soldiers have promised not to tell the Sentinels that their general wept over fruit." },
      },
      choices = {
        { text = "I'll not tell them either.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    x6_finest = {
      lines = {
        { id = "x6_finest_l0", text = "Captain Ithrel, who carries the banner, and who has not missed a dawn watch in all our years here. She lost her sister at the Scarab Wall and has never once spoken of it, and she fights as though the sister were still at her shoulder." },
      },
      choices = {
        { text = "Is there anyone you can send home first?", next = "x6_finest2" },
        { text = "She sounds like a soldier worth following.", next = "BACK", reply = "The best I have. She would follow me into the sand again tomorrow. When this is finished, I will order her home first." },
      },
    },
    x6_finest2 = {
      lines = {
        { id = "x6_finest2_l0", text = "When this is finished, I will send her first, and she will refuse, and I will order her, and she will obey. That is the one order I have been saving all these years, and I mean to give it." },
      },
      choices = {
        { text = "Then let's finish it.", next = "BACK" },
        { text = "I'd like to talk about something else, General.", next = "BACK" },
      },
    },
    w8_keep = {
      lines = { { id = "w8_keep_a", text = "By giving them a reason each morning, and the reason is always the same: the qiraji are still here, and so are we. Kaldorei have long lives and longer memories, and I remind them of every friend we lost at the Scarab Wall." } },
      choices = {
        { text = "That's a heavy reason to carry.", next = "BACK", reply = "Heavy, yes, and my soldiers carry it with me. On the hard days I take the watch myself and let them sleep." },
        { text = "Do they ever want to give up?", next = "w8_keep2" },
        { text = "I'm a Sentinel's kin. We'll fight beside you.", next = "w8_keep2_g", when = { race = "NightElf" } },
        { text = "I have another question for you, General.", next = "BACK" },
      },
    },
    w8_keep2 = {
      lines = {
        { id = "w8_keep2_a", text = "Some days, and on those days I take the watch myself and let them sleep. A general who asks more of his soldiers than he gives is no general, and I have had a thousand years to learn that." },
      },
      choices = {
        { text = "We'll finish this, General.", next = "BACK" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w8_keep2_g = {
      lines = {
        { id = "w8_keep2_ne", when = { race = "NightElf" }, text = "Then you honour the dead of the Wall, {g:brother|sister}, and my soldiers will see it. Stand with my elite on the next push, and let them see that the world above has not forgotten them." },
      },
      choices = {
        { text = "We'll finish this, General.", next = "BACK" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Andorov, Lieutenant General, and these are the last of the Kaldorei Elite who held the line at the Scarab Wall. We were sealed in with the enemy for longer than you can imagine. Now the gong has rung, and we fight again." },
      },
      again = {
        { id = "h_again", text = "Be quick about it, because the Qiraji do not wait for us to finish talking." },
        { id = "h_again2", text = "Keep watch while we talk." },
      },
      choices = {
        { text = "How did you survive in here?", next = "survive" },
        { text = "Tell me about General Rajaxx.", next = "rajaxx" },
        { text = "What lies deeper in the Ruins?", next = "ossirian" },
        { text = "What did the War of the Shifting Sands cost you?", next = "war" },
        { text = "The Sentinels still tell of the Scarab Wall in Darnassus.", next = "sentinels", when = { race = "NightElf" } },
        { text = "Cenarion Hold watches Silithus now. Did you know?", next = "hold", when = { class = "DRUID" } },
        { text = "I'd like to see what you have to trade.", next = "BUSINESS" },
        { text = "How do you keep your soldiers fighting after so long?", next = "w8_keep" },
        { text = "What do your soldiers eat and drink in here?", next = "x6_food" },
        { text = "Who's the finest soldier left among the Elite?", next = "x6_finest" },
        { text = "I'll keep moving.", next = "END" },
      },
    },
    survive = {
      lines = { { id = "s_default", text = "Not all of us did. When Fandral raised the wall, those of us trapped on the wrong side retreated into the ruins and fought for every hand of ground. The bronze dragons kept time strangely here, and I still cannot say whether it has been years or centuries." } },
      choices = {
        { text = "Fandral sealed you in to die?", next = "fandral" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    fandral = {
      lines = { { id = "f_default", text = "He sealed the qiraji in, and we were on the wrong side of the stone when it rose. I have had a long time to decide whether to hate him for it, and I find I am too tired to." } },
      choices = {
        { text = "He made the right choice. The wall saved Kalimdor.", next = "BACK", reply = "Perhaps you're right, soldier. I only wish someone had asked the ones left behind.", fx = { align = { order = 1 } } },
        { text = "He abandoned his own people. That's unforgivable.", next = "BACK", reply = "Careful. Those are dangerous words in Darnassus, though I'll not pretend I haven't thought them.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    rajaxx = {
      lines = { { id = "r_default", text = "Rajaxx commands the qiraji army in the outer city, wave upon wave of them. He killed more of my soldiers in the old war than any other, and he has been waiting here as long as we have. When you face him, my elite and I will be at your side." } },
      choices = {
        { text = "Then we'll end him together.", next = "BACK", fx = { affinity = 1 } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    ossirian = {
      lines = { { id = "o_default", text = "Ossirian the Unscarred, whom no blade has ever marked. The scholars say the crystals scattered through his chamber weaken him to one element or another. Drag him past them, or you'll die bouncing steel off his hide." } },
      choices = {
        { text = "And beyond him, the Temple.", next = "temple" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    temple = {
      lines = { { id = "t_default", text = "Where the Old God sleeps beneath the qiraji emperors. I don't pretend to know what waits there. I only know we bled a thousand years ago to keep it buried, and I'll not see that undone." } },
      choices = {
        { text = "Some things are better destroyed than buried.", next = "BACK", fx = { learn = { "cthun" } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    sentinels = {
      lines = { { id = "se_default", text = "Do they? Then some of us are remembered, at least. Tell me, {g:brother|sister}, does Tyrande still lead them, or has a thousand years carried her off too?" } },
      choices = {
        { text = "Tyrande still leads, from Darnassus atop Teldrassil.", next = "sentinels_teld" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    sentinels_teld = {
      lines = { { id = "st_default", text = "A city in a tree, across the sea? Fandral's doing, I'd wager, for he always wanted a world-tree of his own. I'll see it when this war is over, if the sands let me go." } },
      choices = {
        { text = "You'll see it. I'll make sure of that.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hold = {
      lines = { { id = "ho_default", text = "Arch Druid Staghelm's Circle, keeping a camp at the edge of the desert? Good, for someone ought to have been watching the wall all this time. I only hope they watched it closer than they watched us." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    war = {
      lines = { { id = "w_default", text = "It cost me everything, my friends and my name in the histories and whatever youth I had left. We fought beside the bronze, red and green dragons and still could not win, only hold. You are fighting the war we could not finish." } },
      choices = {
        { text = "I'll finish it for them.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    regard = {
      { id = "dp_rg", text = "You fight like someone who means to come home, and that's the kind I want beside me on the sand." },
    },
    grievance = {
      { id = "dp_gv", text = "You've been reckless, and recklessness gets people killed out here. Mine, if I let it." },
    },
    rajaxx = { { id = "tp_rajaxx", text = "General Rajaxx, the qiraji warlord of the outer city.", next = "rajaxx" } },
    cenarion_circle = { { id = "tp_cc", text = "The Circle has always guarded this border. It is why we were here when the wall rose." } },
    _none = { { id = "tp_none", text = "I've been sealed in a ruin for a very long time. I know nothing of that." } },
  },
}
