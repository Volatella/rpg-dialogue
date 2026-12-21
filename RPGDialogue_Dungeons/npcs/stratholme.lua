-- Stratholme: Aurius, the paladin who waits in the Scarlet Bastion's shadow for the Medallion
-- of Faith; Ysida Harmon, held captive by Baron Rivendare until rescued; and Magistrate
-- Barthilas, the last of the city's living magistrates turned to the Scourge.
-- Voices: bibles/dg_aurius.md, bibles/dg_ysida.md, bibles/dg_barthilas.md
local P = RPGDialogueAPI:Pack("rpgd.dungeons")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Aurius: a paladin of the old Silver Hand, sworn to stand against Baron Rivendare.
---------------------------------------------------------------------------
P:NPC {
  key = "dg_aurius", id = TODO_NPC("Aurius"), name = "Aurius",
  bible = "bibles/dg_aurius.md", role = "questgiver", tier = "quest", gender = "male",
  temper = { "solemn", "earnest" }, values = { "faithful", "dutiful" },
  notices = { "class", "race" },
  impression = {
    first = "A man who has prayed so long in the dark that he has stopped expecting an answer, and prays anyway.",
    third = "{name} met Aurius, a paladin waiting in the ruin of Stratholme for the chance to face Baron Rivendare.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return, friend, and the Light stirs gladly around you. Stratholme will fall to brave hearts like yours." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You return. Keep your voice low and your business brief, for the Scourge are listening." },
    { id = "dp_rep_ad_r", when = { rep = { faction = "Argent Dawn", min = "Revered" } }, text = "You carry the Dawn's favour, I see. Good, for Stratholme needs the brave, and the Light needs them more." },
    { id = "g_default", text = "Speak quietly. The Scourge do not sleep, but they do listen." },
    { id = "g_med", when = { questActive = TODO_QUEST("The Medallion of Faith") }, text = "You have the medallion, or you are close to it. I can feel the Light stir around you." },
  },

  notice = {
    { id = "n_paladin", cat = "class", when = { class = "PALADIN" },
      text = "A {g:brother|sister} of the Light. Then you know why I came here alone, and you will not ask me to leave." },
    { id = "n_undead", cat = "race", when = { race = "Scourge" },
      text = "Forsaken. My hand is on my hammer, but I will hear you out. The Baron is a greater enemy than you are." },
  },

  start = "hello",
  nodes = {
    w8_hand = {
      lines = { { id = "w8_hand_a", text = "Uther's voice in the chapel at Hearthglen, and the oath we took with our hands on the hammer, and the feeling that the Light was very near. It was a brotherhood, before the plague, and I thought nothing in the world could break it." } },
      choices = {
        { text = "The order still stands in Stormwind.", next = "w8_hand2" },
        { text = "Arthas broke more than a city.", next = "w8_hand2" },
        { text = "I'm a paladin. The oath still holds me.", next = "w8_hand2_g", when = { class = "PALADIN" } },
        { text = "I had something else on my mind, Aurius.", next = "BACK" },
      },
    },
    w8_hand2 = {
      lines = {
        { id = "w8_hand2_a", text = "So I am told, and I am glad of it, though I could not go back and stand among them. I have taken a smaller oath since, to see the Baron answer for this city, and I mean to keep it before I keep any other." },
      },
      choices = {
        { text = "The Baron will answer.", next = "BACK" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    w8_hand2_g = {
      lines = {
        { id = "w8_hand2_pal", when = { class = "PALADIN" }, text = "Then you are my {g:brother|sister} in it, and I am not as alone in this city as I believed. Keep the oath, whatever Stratholme shows you, because I have seen what happens to those who let it go." },
      },
      choices = {
        { text = "The Baron will answer.", next = "BACK" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Aurius. I served the Silver Hand before Arthas broke it, and I came back to Stratholme because the man who rules its dead, Baron Rivendare, still sits on the throne of my city." },
        { id = "h_paladin", when = { class = "PALADIN" }, text = "Light be with you. Aurius, once of the Silver Hand. I take it you are here for the same reason I am: this city's dead are owed an answer." },
      },
      again = {
        { id = "h_again", text = "Whatever you must know, I'll tell you. Then go carefully." },
        { id = "h_again2", text = "I am still here, and the dead are still walking. What else would you ask?" },
      },
      choices = {
        { text = "What will you do, once the Baron falls?", next = "au_after" },
        { text = "Who is Baron Rivendare?", next = "rivendare" },
        { text = "What is the Medallion of Faith?", next = "medallion" },
        { text = "What was Stratholme like before?", next = "before" },
        { text = "You came back alone? Where's the Argent Dawn?", next = "alone" },
        { text = "I'm of the Light too. Ride with me against him.", next = "paladin", when = { class = { "PALADIN", "PRIEST" } } },
        { text = "I was one of this city's dead once.", next = "forsaken", when = { race = "Scourge" } },
        { text = "What do you need done?", next = "BUSINESS" },
        { text = "What do you remember of the Silver Hand?", next = "w8_hand" },
        { text = "Stay safe, paladin.", next = "END" },
      },
    },
    au_after = {
      lines = {
        { id = "aua_default", narr = "He looks down at his gauntlets, scarred and dull with ash.", text = "I have not let myself think past him. If the Light grants it, I will find the chapel where I took my vows and see whether anything of it still stands. Then, perhaps, the Argent Dawn. They are the nearest thing left to the order I served." },
      },
      choices = {
        { text = "Would the Dawn take you?", next = "au_af_dawn" },
        { text = "Could you ever go home?", next = "au_af_home" },
        { text = "Vengeance isn't enough. You need something to live for.", next = "au_af_live", fx = { align = { light = 1 } } },
        { text = "Kill the Baron. Let tomorrow worry about itself.", next = "au_af_kill", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    au_af_dawn = {
      lines = {
        { id = "auad_default", text = "They take anyone who will stand against the Scourge, living or not, which is more than the old order could say. I would be one paladin among many there, and after so long alone, that sounds almost like rest." },
      },
      choices = {
        { text = "I hope you find it.", next = "BACK", reply = "So do I. Now, the Baron first.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    au_af_home = {
      lines = {
        { id = "auah_default", text = "Home was a farm near Andorhal. The Scourge have it now, and the people I knew there walk its fields with empty eyes. No, I cannot go home. But I can make sure that no one else's home becomes what mine did." },
      },
      choices = {
        { text = "I'm sorry, Aurius.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    au_af_live = {
      lines = {
        { id = "aual_default", narr = "He is quiet, and then he nods once.", text = "Uther used to say the same thing to the young knights who burned too hot. I had forgotten it. Thank you for reminding me." },
      },
      choices = {
        { text = "He was a wise man.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    au_af_kill = {
      lines = {
        { id = "auak_default", text = "That has been my creed since the city fell. It has kept me alive. I am no longer sure it has kept me well, but that is a question for after." },
      },
      choices = {
        { text = "After, then.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    rivendare = {
      lines = { { id = "r_default", text = "Titus Rivendare was a lord of Lordaeron who sold himself to the Cult of the Damned for a promise of eternal life. Kel'Thuzad kept the promise, after his fashion. Now he is a death knight and he holds this city for the Scourge." } },
      choices = {
        { text = "Then he'll die a second time.", next = "rivendare2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    rivendare2 = {
      lines = { { id = "r2_default", text = "He will, if the Light allows it. But his ziggurats feed him, and he will not face you while the acolytes in them still stand. Break them first." } },
      choices = {
        { text = "Vengeance for the city is reason enough.", next = "BACK", reply = "Be careful with that word. Vengeance is how Arthas began. Let it be justice, or let it be nothing.", fx = { align = { light = -1 } } },
        { text = "This is about mercy for the dead.", next = "BACK", reply = "Yes. The people in these streets deserve to sleep. That is why I am here, and I am glad it is why you are here too.", fx = { align = { light = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    medallion = {
      lines = { { id = "m_default", text = "A holy relic, carried by one of my order who fell in these streets. It holds a blessing strong enough to turn a blade against the Baron. Find it among the dead, and bring it to me." } },
      choices = {
        { text = "And then?", next = "medallion2" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    medallion2 = {
      lines = { { id = "m2_default", text = "Then I will consecrate it, and you will carry the Light into the Baron's hall. If I fall before then, take it anyway. The Light does not care whose hand holds it." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    before = {
      lines = { { id = "b_default", text = "It was bright and crowded and loud, with merchants hawking grain on every corner. I bought my first sword two streets from here, from a smith whose name I cannot bear to remember." } },
      choices = {
        { text = "What happened the day it fell?", next = "culling" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    culling = {
      narr = "His hand tightens on the hilt of his sword until the leather creaks.",
      lines = { { id = "cu_default", text = "The grain was plagued, and Arthas would not wait to learn who had eaten it. He put every soul in the city to the sword, and Uther and Jaina rode away rather than help him. I was not here, and I have never decided whether that was mercy or cowardice." } },
      choices = {
        { text = "Arthas did what had to be done.", next = "culling_side", reply = "Did he? Then look at what came of it, and tell me again.", fx = { align = { light = -1 } } },
        { text = "Nothing justifies murdering a city.", next = "culling_side", reply = "No, and the Light will not let me forget that the man who did it was one of ours.", fx = { align = { light = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    culling_side = {
      lines = { { id = "cs_default", text = "Whatever we believe about that day, the dead still walk these streets, and the Baron keeps them walking. That much we can end." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    paladin = {
      lines = { { id = "pa_default", text = "Gladly, for the Silver Hand was never meant to fight alone. When we reach his hall, stand where I can see you, and if I falter, take the Medallion and press on without me." } },
      choices = {
        { text = "Neither of us will falter.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    forsaken = {
      lines = { { id = "fo_default", text = "You know better than I what this city suffered. I will not pretend to trust your Dark Lady, but tonight we want the same thing, and the Light can sort the rest out later." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    alone = {
      lines = { { id = "a_default", text = "The Argent Dawn sends patrols, and the Scarlets send armies, but neither will set foot in the Baron's hall. I would rather die trying than wait outside another winter." } },
      choices = {
        { text = "Patience would serve you better.", next = "BACK", reply = "Perhaps. Patience is a virtue for those who have time. Look around you; the dead have all the time there is.", fx = { align = { order = 1 } } },
        { text = "Sometimes one sword has to go first.", next = "BACK", reply = "Then let mine be one of two. I am glad you came.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
  },
}

---------------------------------------------------------------------------
-- Ysida Harmon: Anthion Harmon's beloved, held prisoner by Baron Rivendare.
---------------------------------------------------------------------------
P:NPC {
  key = "dg_ysida", id = TODO_NPC("Ysida Harmon"), name = "Ysida Harmon",
  bible = "bibles/dg_ysida.md", role = "questgiver", tier = "quest", gender = "female",
  temper = { "frightened", "brave" }, values = { "loving", "hopeful" },
  notices = { "race" },
  impression = {
    first = "Shaking from cold and fear, but still standing straight.",
    third = "{name} freed Ysida Harmon from Baron Rivendare's cage in Stratholme.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Oh, you came for me! I'll never be able to thank you enough, and I'll never stop trying." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Oh. It's you. I'm sorry, but I've been afraid so long that I hardly know whom to trust any more." },
    { id = "g_default", text = "You're alive. Please tell me you're real, and not another of his tricks." },
    { id = "g_plea", when = { questActive = TODO_QUEST("Dead Man's Plea") }, text = "Anthion sent you? Then some part of him is still out there looking for me. Light bless him, I thought I'd never hear his name again." },
  },

  notice = {
    { id = "n_undead", cat = "race", when = { race = "Scourge" },
      text = "Oh. You're... like them. But you opened the cage, didn't you? I don't understand, but thank you." },
  },

  start = "hello",
  nodes = {
    x6_others = {
      lines = {
        { id = "x6_others_l0", text = "They were taken one at a time, to the slaughterhouse past the square, and they never came back the same way. There was a miller from Hearthglen who sang to us at night until his voice gave out, and a girl younger than I am who told me her name was Lena and never said anything else." },
      },
      choices = {
        { text = "Do you know what was done to them?", next = "x6_others2" },
        { text = "You remembered their names. That matters.", next = "BACK", reply = "It's the one thing I could do for them. I'll tell every name to Anthion, and someone will light a candle for each." },
      },
    },
    x6_others2 = {
      lines = {
        { id = "x6_others2_l0", text = "I heard enough through the walls to know I don't want to know, and I've decided that's allowed. I'll take their names out with me, all of them, and tell them to Anthion, and someone will light a candle for each one in a city that still has candles." },
      },
      choices = {
        { text = "We'll light them together, if you like.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you something else, Ysida.", next = "BACK" },
      },
    },
    x6_baron = {
      narr = "She looks away, toward the deeper streets, before she answers.",
      lines = {
        { id = "x6_baron_l0", text = "Courteous, which is the worst of it. He wore his armour like a nobleman wears a coat and spoke to me as if we were at a garden party, and he'd ask how I'd slept before he chose who would go to the slaughterhouse that day." },
      },
      choices = {
        { text = "He was a noble of Lordaeron once.", next = "x6_baron2" },
        { text = "Courtesy from a monster. That's cruel.", next = "x6_baron2" },
      },
    },
    x6_baron2 = {
      lines = {
        { id = "x6_baron2_l0", text = "He told me so himself, as though I should be honoured. He said he'd made his choice before the plague came, that he gave his house to the Cult willingly, and that the Scourge had made him greater than any king, and he laughed when he said it." },
      },
      choices = {
        { text = "Then he chose this. He'll answer for it.", next = "BACK" },
        { text = "I'll remember that when I face him.", next = "BACK" },
      },
    },
    w8_sane = {
      lines = { { id = "w8_sane_a", text = "I recited the names of every street in Stratholme, from the gate to the cathedral, and then the names of the bakers on each one. When I forgot one, I cried, and when I remembered it, I started over." } },
      choices = {
        { text = "That was clever.", next = "BACK", reply = "Clever, or desperate, and in Stratholme there's not much difference. I only lost three names by the end." },
        { text = "Did you forget many?", next = "w8_sane2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    w8_sane2 = {
      lines = { { id = "w8_sane2_a", text = "Only three, by the end, and I'll find them again somewhere far away from here. Anthion will know the rest, because he knew every baker in the city by name, and every one of them knew him." } },
      choices = {
        { text = "Then let's get you to him.", next = "BACK" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_default", key = true, text = "My name is Ysida Harmon. The Baron kept me alive for his amusement, to watch what he did to the others. I'm not sure how long I was in there." },
      },
      again = {
        { id = "h_again", text = "I'm sorry, I'm still shaking. What did you ask?" },
        { id = "h_again2", text = "Anything you want to know. Just stay close." },
      },
      choices = {
        { text = "Anthion is waiting for you.", next = "anthion" },
        { text = "How were you captured?", next = "captured" },
        { text = "Did you see anything we should know?", next = "saw" },
        { text = "What was Stratholme like, before?", next = "before" },
        { text = "I was of Lordaeron once, like you.", next = "forsaken", when = { race = "Scourge" } },
        { text = "May the Light give you strength, Ysida.", next = "light", when = { class = { "PRIEST", "PALADIN" } } },
        { text = "What will you do, once you're free?", next = "yfree" },
        { text = "How did you stay sane in that cage?", next = "w8_sane" },
        { text = "What happened to the others in the cages?", next = "x6_others" },
        { text = "What is Baron Rivendare like, up close?", next = "x6_baron" },
        { text = "Let's get you out of here.", next = "END" },
      },
    },
    anthion = {
      lines = { { id = "an_default", text = "Anthion was meant to meet me at the city gate the day the plague grain came. I never got there. If he's still out there, he must have searched for me for years." } },
      choices = {
        { text = "He never stopped looking.", next = "anthion2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    anthion2 = {
      lines = { { id = "an2_default", text = "I'll go to him now. Tell him I'm coming home, and that I kept his ring hidden the whole time. They never found it." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    captured = {
      lines = { { id = "c_default", text = "I hid in a cellar with my sister when the dead rose. They found her first. The Baron's men dragged me out and said I'd make an interesting pet." } },
      choices = {
        { text = "Rivendare will pay for that.", next = "BACK", reply = "I hope so. I hope he feels every bit of it, if things like him can still feel.", fx = { align = { light = -1 } } },
        { text = "You're safe now. That's what matters.", next = "BACK", reply = "You're kind. I'm trying to believe it.", fx = { align = { light = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    saw = {
      lines = { { id = "s_default", text = "The acolytes in the ziggurats chant at night, and the Baron grows stronger when they do. And there was a slaughterhouse. I don't want to talk about the slaughterhouse." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    before = {
      lines = { { id = "bf_default", text = "Beautiful, if you can believe it, with bells in the morning and bakers shouting on every street. Anthion and I used to walk by the King's Square on market days, and I'd pretend not to notice him buying flowers." } },
      choices = {
        { text = "What happened to the city?", next = "purge" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    purge = {
      lines = { { id = "pg_default", text = "The grain came first, and the sickness, and then Prince Arthas came with his soldiers and put the whole city to the sword. Some say he did it to spare us from the plague, and some say he only did it sooner." } },
      choices = {
        { text = "He did what had to be done.", next = "BACK", reply = "Maybe so. But it was my street, and my sister, and I can't forgive it.", fx = { align = { order = 1 } } },
        { text = "Nothing excuses a massacre of the living.", next = "BACK", reply = "Thank you. Nobody ever says it plainly, and it needs to be said.", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    forsaken = {
      lines = { { id = "fk_default", text = "You know what this city was, and what it became. I don't understand what you are now, but you opened the cage when the dead I knew only ever locked it, and I'll remember that." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    light = {
      lines = { { id = "lt_default", text = "I stopped praying in the cage, because I didn't think anyone was listening. Maybe someone was, after all, and maybe it was you they sent." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    yfree = {
      narr = "She turns a hidden ring over and over between her fingers.",
      lines = {
        { id = "yfr_default", text = "Find Anthion, and then find somewhere far from here, with no grain fields and no bells. I used to love bells. I don't think I can bear them now. Maybe Stormwind, or somewhere smaller, where nobody knows what Stratholme was." },
        { id = "yfr_human", when = { race = "Human" }, text = "Find Anthion, and go south, maybe to Stormwind where your people are, or somewhere smaller. Do they ring the cathedral bells there? I used to love bells. I don't think I can bear them now." },
      },
      choices = { { text = "You'll find a quiet place. Something else.", next = "BACK" } },
    },
  },
  topics = {
    anthion = { { id = "yt_anthion", text = "Anthion Harmon, my husband. He was going to meet me at the gate the day the grain came." } },
    rivendare = { { id = "yt_riv", text = "Baron Rivendare. He laughs when he hurts people. I hear it when I close my eyes." } },
    stratholme = { { id = "yt_strat", text = "Stratholme had bells in the morning and bakers on every street. Now it has only the dead." } },
    arthas = { { id = "yt_arthas", text = "The prince burned my city to save it. I still don't know whether to hate him or pity him." } },
  },
}

-- Elder Farwhisper — Farwhisper the Elder
P:NPC {
  key = "event_elder_farwhisper", id = TODO_NPC("Elder Farwhisper"), name = "Elder Farwhisper",
  role = "elder", tier = "quest",
  impression = {
    first = "The spirit speaks just above a whisper.",
    third = "{name} paid respects to Elder Farwhisper.",
  },
  greetings = {
    { id = "g_first", text = "Even in Stratholme a quiet word will carry through an open door." },
    { id = "g_back", when = { metBefore = true }, text = "You remembered the way to me. Come and sit awhile." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Even in Stratholme a quiet word will carry through an open door. There were whole streets here where neighbours spoke that way." },
        { id = "h_return", when = { metBefore = true }, text = "You have come back through Stratholme for a quiet word. I will remember that." },
      },
      again = { { id = "h_again", text = "The moon is still high enough for another tale." }, { id = "h_more", text = "What else would you carry with you?" } },
      choices = {
        { text = "What did they say?", next = "detail" },
        { text = "Who keeps the festival in Moonglade?", next = "place" },
        { text = "What can I leave in return?", next = "story" },
        { text = "Who remembers the ones who fell without a banner?", next = "closer", when = { class = "WARRIOR" } },
        { text = "May we meet again next year.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "One called down to ask if the bread was ready. Three houses away another voice asked her to save a loaf." } },
      choices = {
        { text = "What did you hear today?", next = "more" },
        { text = "There was something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "The Cenarion Circle welcomes the pilgrims there. Seek the Starsongs in Nighthaven when you have gathered your coins." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "Keep your hands empty for the climb ahead. When you come to another pilgrim, offer one." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "Your footsteps, and then your voice. I have waited a long time for the second sound." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
        { text = "May we meet again next year.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "You do, warrior. You have brought them here among the honoured dead." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "May we meet again next year.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "That memory belongs to another elder, child." } } },
}
