-- Temple of Ahn'Qiraj: the qiraji temple-city above C'Thun's prison. Friendly here are the
-- blue, green and red dragonkin serving the Brood of Nozdormu, who appear after the gates open (Andorgos,
-- Vethsera and Kandrostrasz), and Prophet Skeram, who speaks before the first fight.
-- Voices: bibles/dg_andorgos.md, bibles/dg_vethsera.md, bibles/dg_kandrostrasz.md, bibles/dg_skeram.md
local P = RPGDialogueAPI:Pack("rpgd.dungeons")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Andorgos: Brood of Malygos, the blue dragon among the three companions who serve the bronze in the Temple.
---------------------------------------------------------------------------
P:NPC {
  key = "dg_andorgos", id = TODO_NPC("Andorgos"), name = "Andorgos", title = "Brood of Malygos",
  bible = "bibles/dg_andorgos.md", role = "questgiver", tier = "major",
  temper = { "solemn", "patient" }, values = { "wise", "dutiful" },
  notices = { "race", "class" },
  impression = {
    first = "He speaks as though each word has been weighed against centuries.",
    third = "{name} spoke with Andorgos of the Brood of Malygos in the Temple of Ahn'Qiraj.",
  },

  greetings = {
    { id = "g_default", text = "Mortal. You stand where few of the young races have stood and lived. Time has bent strangely to bring you here." },
    { id = "g_cthun", when = { killed = { name = "C'Thun", min = 1 } }, text = "The Old God's eye is closed. I felt the tremor in the timeways when it happened, and I confess I did not think I would live to feel it." },
    { id = "g_back", when = { metBefore = true }, text = "You return. The sands have not yet claimed you, and I count that a good omen." },
  },

  notice = {
    { id = "n_ne", cat = "race", when = { race = "NightElf" },
      text = "A child of Elune. Your people bled here alongside the dragonflights a thousand years ago. Anachronos remembers them, and so do I." },
    { id = "n_mage", cat = "class", when = { class = "MAGE" },
      text = "Do not tamper with the flow of time near me, mage, even in jest. My flight guards magic jealously, and the bronze guard time more jealously still." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Andorgos, of the Brood of Malygos. My companions and I came at the bronze flight's asking, to watch this prison and to aid any who come to finish what the War of the Shifting Sands began. I have waited a long while for you." },
      },
      again = {
        { id = "h_again", text = "What more would you ask of me?" },
        { id = "h_again2", text = "We have time, and in here that is a rare thing to say." },
      },
      choices = {
        { text = "What will you do when this war is over?", next = "ag_after" },
        { text = "What is imprisoned beneath this temple?", next = "cthun" },
        { text = "What stake do the bronze dragons have in this?", next = "nozdormu" },
        { text = "What happened in the War of the Shifting Sands?", next = "war" },
        { text = "Who rules the qiraji here?", next = "emperors" },
        { text = "Why would a blue dragon serve the bronze flight?", next = "siblings" },
        { text = "My people still remember Staghelm's son, lost in that war.", next = "valstann", when = { race = "NightElf" } },
        { text = "What would happen if I tried to bend time here?", next = "mage_time", when = { class = "MAGE" } },
        { text = "Do you have work for me?", next = "BUSINESS" },
        { text = "Farewell, Andorgos.", next = "END" },
      },
    },
    ag_after = {
      lines = {
        { id = "aga_default", narr = "The blue dragon's gaze drifts to the great carved walls, where the old god's servants are etched in their thousands.", text = "Return north, and tell my father's brood what we found beneath these sands. Then, I think, watch. A thing as old as C'Thun does not die quietly, and I mean to be certain these sands stay silent." },
      },
      choices = {
        { text = "You think it could rise again?", next = "ag_af_where" },
        { text = "Will your flight help mortals again?", next = "ag_af_help" },
        { text = "The dragonflights should guard the world together, always.", next = "ag_af_together", fx = { align = { order = 1 } } },
        { text = "Mortals should fight their own wars, without dragons.", next = "ag_af_alone", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ag_af_where = {
      lines = {
        { id = "agaw_default", text = "It slept for ages before, and no one believed it was there. I would rather keep a long watch over an empty tomb than be wrong a second time." },
      },
      choices = {
        { text = "That's not comforting.", next = "BACK", reply = "It was not meant to be. Comfort is for those who do not have to keep watch.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ag_af_help = {
      lines = {
        { id = "agah_default", text = "When the need is great enough, and the Aspects agree. That is rarely, and it is slow. You saw how long it took to forge the Scepter and open these gates. Do not wait for us. We are always late." },
      },
      choices = {
        { text = "Late is better than never.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ag_af_together = {
      lines = {
        { id = "agat_default", text = "So Nozdormu's children say, and my own father once agreed. But the flights have not stood together in ten thousand years, not truly. This war was a beginning. I would like to believe it will not be the end." },
      },
      choices = {
        { text = "Then hold on to it.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    ag_af_alone = {
      lines = {
        { id = "agal_default", narr = "He makes a low sound that might be a laugh.", text = "Bold, for someone standing in a temple dragons helped open. But perhaps you are right. Your kind fought here as fiercely as any of us. Perhaps one day you will not need us at all." },
      },
      choices = {
        { text = "Perhaps.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    cthun = {
      lines = { { id = "c_default", text = "C'Thun, one of the Old Gods who ruled this world before the Titans came. They could not destroy him, so they chained him in the deep places, and the qiraji grew in his shadow like mold beneath a stone. His whispers turn minds, mortal. Guard yours." } },
      choices = {
        { text = "Can a god truly be killed?", next = "killed" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    killed = {
      lines = { { id = "k_default", text = "The Titans thought not, or thought it unwise. The bronze Aspect has seen many possible threads, and in some of them the young races manage what the Titans would not. In others, they do not." } },
      choices = {
        { text = "Then we choose the thread where we win.", next = "BACK", reply = "Bold, and Nozdormu would say that is precisely how the young races surprise him.", fx = { align = { order = -1 } } },
        { text = "Perhaps the Titans knew better than to try.", next = "BACK", reply = "Perhaps. Caution has preserved this world more often than courage, though rarely as gloriously.", fx = { align = { order = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    nozdormu = {
      lines = { { id = "n_default", text = "The timeways would unravel if the Old God woke fully, and Nozdormu is sworn to guard them. Nozdormu also gave something of his own to this prison, and Anachronos has kept that debt for him through all the long years." } },
      choices = {
        { text = "Anachronos waits outside, at the Caverns of Time.", next = "anachronos" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    anachronos = {
      lines = { { id = "a_default", text = "Outside the gates, I mean, though the Caverns are his true home. He held the Scepter of the Shifting Sands until the young races were ready to bear it. That you stand here means someone among you proved worthy." } },
      choices = {
        { text = "Someone rang the gong. I'm here because of them.", next = "BACK", fx = { learn = { "scepter" } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    war = {
      lines = { { id = "w_default", text = "A thousand years ago the qiraji poured out of these walls and nearly overran Kalimdor. The kaldorei fought them with Staghelm leading, and we dragons came to their aid. Anachronos of the bronze and the children of Alexstrasza and Ysera stood with them. In the end we could only seal them in." } },
      choices = {
        { text = "Only? That sounds like victory to me.", next = "victory" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    victory = {
      lines = { { id = "v_default", text = "A wall is not a victory. A wall is a promise that someone else will have to finish the fight. You are that someone." } },
      choices = {
        { text = "Then I'll keep that promise.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    emperors = {
      lines = { { id = "e_default", text = "Vek'lor and Vek'nilash, the Twin Emperors, who share one mind and two bodies. Below them the prophet Skeram, the Bug Trio, Sartura, Fankriss, Viscidus, Huhuran and Ouro. Each is formidable, and each serves the Old God whether they know it or not." } },
      choices = {
        { text = "How do you fight two bodies with one mind?", next = "twins" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    twins = {
      lines = { { id = "tw_default", text = "You keep them apart, for they draw strength from one another's nearness. One shrugs off steel and the other shrugs off spells, and they will trade places when it suits them. Plan for that, or the second will finish what the first began." } },
      choices = {
        { text = "And the Old God himself, when we reach him?", next = "twins_cthun" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    twins_cthun = {
      lines = { { id = "tc_default", text = "You will fight an eye that sees through stone, and a stomach that swallows heroes whole. I can tell you what the flights remember, but no one has faced C'Thun awake and returned to describe it." } },
      choices = {
        { text = "Then we'll be the first.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    siblings = {
      lines = { { id = "si_default", text = "Whose world would the Old God devour? Every flight's, not the bronze alone. Nozdormu asked, and Vethsera of the green, Kandrostrasz of the red and I of the blue answer to his brood while this prison stands." } },
      choices = {
        { text = "Did you ever doubt anyone would come?", next = "siblings_doubt" },
        { text = "Vethsera seems far less patient than you.", next = "siblings_vethsera" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    siblings_doubt = {
      lines = { { id = "sd_default", text = "Doubt is a mortal habit, and I have caught it from your kind as one catches a cold. Yes, I doubted, but Nozdormu had seen this day among the threads, and so I waited on his word rather than my own." } },
      choices = {
        { text = "Faith in the bronze kept you here.", next = "BACK", reply = "Faith, and duty, which for a dragon are nearly the same thing.", fx = { align = { order = 1 } } },
        { text = "I'd have left long ago.", next = "BACK", reply = "It is fortunate, then, that you are not a dragon. Though perhaps the young races are right to be restless.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    siblings_vethsera = {
      lines = { { id = "sv_default", text = "She is young, as we reckon it, and she counts the dead of the last war more often than I do. Do not take her sharpness for contempt, for she simply has no patience left to spend on courtesy." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    valstann = {
      lines = { { id = "va_default", text = "Valstann Staghelm fell before the gates of Ahn'Qiraj, and his father's grief shaped everything that followed. I watched Fandral hold the line for months with a broken heart, and he has never forgiven this place." } },
      choices = {
        { text = "Then I fight for Valstann too.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    mage_time = {
      lines = { { id = "mt_default", text = "In most places, very little, for your spells only ripple the surface. Here the Old God's presence has worn the timeways thin, and a careless ripple could carry you somewhere you do not wish to be. I would rather not hunt for you in yesterday." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
  },

  blurts = {
    { id = "bl1", text = "The Twin Emperors guard the way to C'Thun, and they mend each other's wounds when they stand together. Keep them apart, or you will never finish either." },
    { id = "bl2", text = "The Prophet Skeram splits into images of himself when he is pressed, and only one of them is real. Strike the false ones and you waste your strength." },
  },
  confides = {
    { id = "cnf_1", text = "The three royal bugs in the outer halls take strength from each other's deaths. Bring them down as near together as you can manage." },
    { id = "cnf_2", text = "Ouro the sandworm burrows when he is pressed and rises beneath whoever stands nearest the place he vanished. Spread out, and let him choose wrongly." },
    { id = "cnf_3", text = "The Old God's eye sweeps the whole of his chamber, and its gaze leaps from one mortal to the next. Keep apart from your companions, or it will take you all together." },
  },
  topics = {
    grievance = {
      { id = "gv1", text = "You have been careless with my patience, and a dragon's patience is not as endless as mortals like to assume." },
      { id = "gv_tone", when = { grudge = "tone" }, text = "You speak to one of Malygos' brood as one speaks to a beast of burden. I have outlived kingdoms that spoke to me so." },
      { id = "gv_values", when = { grudge = "values" }, text = "You think only of the next blade and the next gem. The Old God below thinks in ages, and he will devour you for it." },
    },
    amends = {
      { id = "am1", text = "Serve the bronze flight's purpose here, and do it with care. Time will soften my opinion if you give it reason." },
      { id = "am_tone", when = { grudge = "tone" }, text = "Speak with the courtesy due to an elder of my flight. Time will do the rest." },
    },
    spite = {
      { id = "sp1", text = "A candle in a very large dark, mortal, and you have not noticed how near the wind is." },
      { id = "sp_values", when = { grudge = "values" }, text = "I think C'Thun would find you a simple thing to whisper into. Do not prove me right." },
    },
    cthun = { { id = "tp_cthun", text = "The Old God below. Do not linger on his name.", next = "cthun" } },
    nozdormu = { { id = "tp_noz", text = "The Timeless One, Aspect of the bronze flight, whom we serve here.", next = "nozdormu" } },
    _none = { { id = "tp_none", text = "That thread of time is not one I have followed." } },
    regard = {
      { id = "rg_1", text = "I think you are more than the young races usually manage to be, mortal. You have stood where few have stood, and you did not come here for gold alone." },
      { id = "rg_2", text = "You listen before you strike, and in this temple that is the difference between the living and the dead. I have watched you, and I approve." },
      { id = "rg_mage", when = { class = "MAGE" }, text = "A mage who treats magic with respect rather than hunger. My flight would have made use of you, in an age less troubled than this one." },
      { id = "rg_order", when = { alignment = { axis = "order", min = 30 } }, text = "You keep to your purpose and to your word. The bronze value that above most things, and so, in my own fashion, do I." },
    },
    confide = {
      { id = "cf_1", text = "My father Malygos has not been himself for a very long time. I serve the bronze here partly because there is no one left in my own flight to serve." },
      { id = "cf_2", text = "Kandrostrasz, Vethsera and I do not always agree about the young races. I have been outvoted more than once in your favour, and once against it." },
    },
    trust = {
      { id = "tr_1", text = "Trust Kandrostrasz of the red and Vethsera of the green, who keep this vigil with me. We have quarrelled for a thousand years, but we have never lied to one another." },
      { id = "tr_2", text = "Trust nothing in these halls that speaks with a voice you know. The Old God below wears faces the way you wear cloaks." },
    },
    watchout = {
      { id = "wo_1", text = "Guard your thoughts in the deeper chambers, for something listens to them there, and it answers in your own voice." },
      { id = "wo_2", text = "The qiraji are disciplined in a way the silithid of the desert are not. Do not mistake the swarm above for the army below." },
    },
    worries = {
      { id = "wy_1", text = "That my father will never come back to himself, and that the blue flight will drift without him until there is nothing left to drift." },
      { id = "wy_2", text = "My worry is that the young races will forget this place once its doors are closed again. Memory is short among you, and the things that sleep here are patient." },
    },
    hopes = {
      { id = "hp_1", text = "I pray the Old God below never stirs again, and that no mortal after you ever has to see the inside of these chambers." },
      { id = "hp_2", text = "I would see the blue flight whole again over the northern seas, as it was before Deathwing's betrayal. It is a small hope, as dragons count them, but it is mine." },
    },
    favor = {
      { id = "fv_1", text = "Carry what you learn here to the Cenarion Circle, so that the young races remember. Memory is the one thing the bronze cannot keep for you." },
      { id = "fv_2", text = "Do not boast of what you see in this temple, mortal. Some threads of time are best left unpulled, and boasting pulls them." },
    },
    friendship = {
      { id = "fr_1", text = "A dragon's friendship is a long thing, mortal, longer than your life. You have mine, and it will outlast you, which is the saddest and finest thing I can offer." },
      { id = "fr_2", text = "Yes, I count you a friend, and I have said those words only a handful of times in all my long years." },
      { id = "fr_al", when = { fondness = "alignment" }, text = "We hold to the same purpose, you and I, though we see it from very different heights. That is a sound footing for a friendship, even between a dragon and a mortal." },
    },
    never_told = {
      { id = "nt_1", text = "When Deathwing turned on the Aspects, I was young, and I fled rather than stand with my father. I have served the bronze ever since to answer for that flight." },
      { id = "nt_2", text = "Some nights the Old God whispers to me in my father's voice, and I must remind myself that my father has never spoken so kindly." },
    },
  },
}

---------------------------------------------------------------------------
-- Vethsera: Brood of Ysera, the green dragon sent to the Temple; the sharpest and least patient of the three.
---------------------------------------------------------------------------
P:NPC {
  key = "dg_vethsera", id = TODO_NPC("Vethsera"), name = "Vethsera", title = "Brood of Ysera",
  bible = "bibles/dg_vethsera.md", role = "questgiver", tier = "quest",
  temper = { "sharp", "proud" }, values = { "dutiful" },
  notices = { "race" },
  impression = {
    first = "Her eyes keep flicking toward the dark passages, as if counting enemies.",
    third = "{name} met Vethsera of the Brood of Ysera in the Temple of Ahn'Qiraj.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return, and I find I am glad of it. You waste less of my time than most, mortal." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. Do not stand gawking, mortal, for the qiraji do not wait for idle talk." },
    { id = "g_default", text = "Do not stand gawking, mortal. Every moment you waste is one the qiraji use." },
    { id = "g_back", when = { metBefore = true }, text = "Still alive, I see. Good. I prefer allies who keep returning to ones who must be mourned." },
  },

  notice = {
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "A tauren. Your people kept the old ways while the world forgot them. That will serve you better here than you know." },
  },

  start = "hello",
  nodes = {
    x6_qiraji = {
      lines = {
        { id = "x6_qiraji_l0", text = "Insects, shaped and sharpened by the Old God beneath this temple, ruled by twin emperors who think themselves gods because they serve one. A thousand years ago they nearly swept Kalimdor clean, and they have been breeding ever since, waiting for the wall to fall." },
      },
      choices = {
        { text = "Can they be beaten for good?", next = "x6_qiraji2" },
        { text = "Twin emperors. That sounds like a quarrel waiting to happen.", next = "BACK", reply = "You would think so, mortal, but the thing beneath them keeps their quarrels small. They squabble, and still they move as one when it counts." },
      },
    },
    x6_qiraji2 = {
      lines = {
        { id = "x6_qiraji2_l0", text = "Beaten, yes, as they were before. Ended, I do not know, for the thing beneath them keeps whispering new shapes into the swarm. That is why I tell you what kills, mortal, and not what wins, because I have seen winning and it is only killing that lasts longer." },
      },
      choices = {
        { text = "A grim view, but an honest one.", next = "BACK" },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    x6_kin = {
      lines = {
        { id = "x6_kin_l0", text = "Andorgos is patient and talks too much about history, and he is usually right. Kandrostrasz is red, and kind, and will die defending you if you let him, which I wish you would not. They are better company than I am, and I am glad of them." },
      },
      choices = {
        { text = "You care for them more than you show.", next = "x6_kin2" },
        { text = "And what do they think of you?", next = "x6_kin2" },
      },
    },
    x6_kin2 = {
      lines = {
        { id = "x6_kin2_l0", text = "They think I am sharp and tired, which is true, and they forgive me for it, which is more than I would do. When this is over, I will tell them so, in the Dream, where things like that are easier to say." },
      },
      choices = {
        { text = "Tell them sooner.", next = "BACK", reply = "Perhaps. You mortals always say that, as if time were short. For you, it is." },
        { text = "Let's speak of something else, Vethsera.", next = "BACK" },
      },
    },
    w8_rest = {
      lines = { { id = "w8_rest_a", text = "I do not, mortal, not truly, because to dream here is to invite the Old God to share the dream. I close my eyes for a moment between your expeditions and open them before anything can find its way in." } },
      choices = {
        { text = "That sounds exhausting.", next = "w8_rest2" },
        { text = "Can the Old God really reach into dreams?", next = "w8_rest2" },
        { text = "A druid guards their dreams too.", next = "w8_rest2_g", when = { class = "DRUID" } },
        { text = "I had something else on my mind, Vethsera.", next = "BACK" },
      },
    },
    w8_rest2 = {
      lines = {
        { id = "w8_rest2_a", text = "Wearying, yes, and it is also the reason I am sharp with you, so you may forgive me for it or not as you choose. What sleeps beneath this temple dreams loudly, and some of my kin have heard it, and I will not be one of them." },
      },
      choices = {
        { text = "I'll keep my dreams to myself.", next = "BACK" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w8_rest2_g = {
      lines = {
        { id = "w8_rest2_dr", when = { class = "DRUID" }, text = "Then guard yours fiercely while you are here, druid, and do not walk the Dream within these walls. What sleeps below dreams loudly, and it is hungry for a mind that wanders." },
      },
      choices = {
        { text = "I'll keep my dreams to myself.", next = "BACK" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Vethsera. Andorgos will tell you of histories and threads, and he is right to. I will tell you what kills people in this temple, because that is what you actually need." },
      },
      again = { { id = "h_again", text = "Well? Out with it." } },
      choices = {
        { text = "Then tell me what kills people here.", next = "kills" },
        { text = "You sound like you've lost friends here.", next = "friends" },
        { text = "What do you think of the young races?", next = "young" },
        { text = "A green dragon, out here in the desert?", next = "green" },
        { text = "The druids say Ysera watches over the Dream.", next = "dream", when = { class = "DRUID" } },
        { text = "My people were raised with tales of your kind.", next = "dream", when = { race = "NightElf" } },
        { text = "Do you have work for me?", next = "BUSINESS" },
        { text = "What will you do when this war ends?", next = "yafter" },
        { text = "How do you rest in a place like this?", next = "w8_rest" },
        { text = "What are the qiraji, truly?", next = "x6_qiraji" },
        { text = "What do you think of Andorgos and Kandrostrasz?", next = "x6_kin" },
        { text = "I'll be going.", next = "END" },
      },
    },
    kills = {
      lines = { { id = "k_default", text = "Arrogance, mostly. Skeram splits himself and twists your companions' minds against you. Huhuran grows frenzied as she weakens, and her poison will wither a whole camp. And the Old God's eye sees everything in his chamber. Spread out, or die together." } },
      choices = {
        { text = "And Ouro? I've heard of a great worm.", next = "ouro" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    ouro = {
      lines = { { id = "o_default", text = "Ouro burrows through the sand like it was water. When he submerges, scatter. When he surfaces, pray you weren't standing where he chose." } },
      choices = {
        { text = "And what waits at the very bottom?", next = "cthun" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    cthun = {
      lines = { { id = "ct_default", text = "C'Thun, and I will not say more of him than I must, because even his name has weight in this place. If you reach his chamber, keep your mind your own, and do not listen when the walls begin to speak." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    green = {
      lines = { { id = "gr_default", text = "A thousand years ago all the flights sent their children to hold the qiraji back, and the green bled in this sand as freely as the rest. Now the bronze flight asks again, and my Aspect does not refuse Nozdormu lightly." } },
      choices = {
        { text = "So the flights still work together?", next = "flights" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    flights = {
      lines = { { id = "fl_default", text = "When the danger is great enough, yes, and not a moment sooner. Andorgos speaks for the blue, Kandrostrasz for the red, and I for the green, and together we answer to the bronze while this prison stands." } },
      choices = {
        { text = "The flights should stand together always.", next = "BACK", reply = "A pretty thought, and a mortal one. Dragons have long memories and longer grudges.", fx = { align = { order = 1 } } },
        { text = "Better that each flight keeps its own counsel.", next = "BACK", reply = "You have met dragons, then. You may be wiser than you look.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    dream = {
      lines = { { id = "dr_default", text = "The Green Dragon watches still, and she would be glad to know the dreamers have not forgotten her. Keep your own dreams clean while you walk these halls, because the thing below whispers into sleep as easily as into waking." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    friends = {
      lines = { { id = "f_default", text = "In the war, yes. Bronze, red and green alike. Some of them fell to the qiraji, and some to the whispers of the Old God, which is worse. I have not forgiven this place." } },
      choices = {
        { text = "Vengeance is a fair reason to fight.", next = "BACK", reply = "Fair or not, it is mine. I will not pretend otherwise.", fx = { align = { light = -1 } } },
        { text = "Fight to protect the living, not avenge the dead.", next = "BACK", reply = "Andorgos has told me as much. Perhaps you are both right, and I am only tired.", fx = { align = { light = 1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    young = {
      lines = { { id = "y_default", text = "Short-lived and reckless, and somehow you keep winning wars that older races lose. My Aspect finds it fascinating. I find it exhausting, and a little hopeful." } },
      choices = {
        { text = "I'll take hopeful.", next = "BACK", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    yafter = {
      narr = "She looks away, toward the sand-choked doorway, for longer than she means to.",
      lines = {
        { id = "yaf_default", text = "Sleep, mortal, in the Dream where my kin wait, and try not to dream of this place. Some of us have begun to have bad dreams, and that has never happened before. I do not know what it means, and I would rather not learn it here." },
        { id = "yaf_druid", when = { class = "DRUID" }, text = "Sleep in the Dream, druid, where my kin wait. You walk there too, at the edges. Have you felt it lately, a darkness in the corners? Some of us have. I do not know what it means." },
      },
      choices = { { text = "May your dreams be kind. Something else.", next = "BACK" } },
    },
  },

  topics = {
    ysera = { { id = "yt_ysera", text = "Ysera the Dreamer, my Aspect. She watches the Emerald Dream, and she trusts very few to wake." } },
    andorgos = { { id = "yt_andor", text = "Andorgos speaks in centuries. Listen to him when you have time, and to me when you don't." } },
    qiraji = { { id = "yt_qiraji", text = "The qiraji are C'Thun's children, and they breed faster than we kill them. Do not hesitate." } },
    skeram = { { id = "yt_skeram", text = "The Prophet Skeram splits himself in three. Find the real one, and kill it first." } },
    _none = { { id = "tp_none", text = "Ask Andorgos about that. He likes long answers." } },
  },
}

---------------------------------------------------------------------------
-- Kandrostrasz: Brood of Alexstrasza, the red dragon who keeps the Brood of Nozdormu's dealings with mortal allies.
---------------------------------------------------------------------------
P:NPC {
  key = "dg_kandrostrasz", id = TODO_NPC("Kandrostrasz"), name = "Kandrostrasz", title = "Brood of Alexstrasza",
  bible = "bibles/dg_kandrostrasz.md", role = "vendor", tier = "quest",
  temper = { "warm", "measured" }, values = { "fair", "loyal" },
  notices = { "class" },
  impression = {
    first = "He is the only one of the three who smiles, and even then only a little.",
    third = "{name} traded with Kandrostrasz of the Brood of Alexstrasza in the Temple of Ahn'Qiraj.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Welcome back, friend of the Brood. You are always welcome here, and I am glad to see you safe." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You return. The Brood keeps its word to all its allies, but I confess my warmth is reserved for the steadier ones." },
    { id = "g_default", text = "Welcome, friend of the Brood. Rest a moment. The temple will still be here, I promise you that." },
    { id = "g_back", when = { metBefore = true }, text = "Ah, you again. The Brood remembers its friends, and you are becoming one." },
  },

  notice = {
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "Keep your companion close, hunter; the qiraji think any beast is food." },
  },

  start = "hello",
  nodes = {
    w8_sky = {
      lines = { { id = "w8_sky_a", text = "Not Grim Batol, little one, for that place is a cage to my flight. I miss the open sky over the Wetlands' lakes before the orcs came, and the smell of rain, which never falls in this place." } },
      choices = {
        { text = "Will the red flight ever be free of the orcs?", next = "w8_sky2" },
        { text = "This dry place must weigh on you.", next = "BACK", reply = "Every day, for a red dragon was made for rain and open sky. When the temple's darkness is broken, I will fly north and feel rain on my wings again." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    w8_sky2 = {
      lines = { { id = "w8_sky2_a", text = "I hope so, and hope is a thing the red flight keeps even in chains. For now my task is here, and when the temple's darkness is broken, I will fly north and feel rain on my wings again, and that will be enough." } },
      choices = {
        { text = "May you feel the rain soon.", next = "BACK" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Kandrostrasz. My task is a simple one beside my companions': to see that those who fight for the Brood of Nozdormu do not go unrewarded. Bring me the relics the qiraji guard, and the Brood will remember." },
      },
      again = { { id = "h_again", text = "The Brood's patience is long, little one, but this hive's is not." } },
      choices = {
        { text = "What does the Brood want from the qiraji?", next = "relics" },
        { text = "How do you three get along?", next = "siblings" },
        { text = "Is the Brood's favor worth the risk?", next = "favor" },
        { text = "You're a long way from the red flight.", next = "red" },
        { text = "Keep the qiraji off my pet and we'll get along.", next = "pet", when = { class = "HUNTER" } },
        { text = "Show me what you have.", next = "BUSINESS" },
        { text = "What do you fear most in this temple?", next = "yfear" },
        { text = "How long have you stood guard here?", next = "ylong" },
        { text = "What do you miss most about Grim Batol's skies?", next = "w8_sky" },
        { text = "Goodbye.", next = "END" },
      },
    },
    relics = {
      lines = { { id = "r_default", text = "The qiraji carry idols and scarabs carved with old power, and the Brood would see them out of qiraji hands. In return we craft gifts from them, armor and trinkets shaped with a little of time's own patience." } },
      choices = {
        { text = "What power is carved into them?", next = "carvings" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    carvings = {
      lines = { { id = "cv_default", text = "Their makers' faith, mostly, and a little of the Old God's will poured into the stone. In qiraji hands it feeds the swarm, and in ours it can be turned to armor, so every idol you bring me is one less prayer for C'Thun." } },
      choices = {
        { text = "Then I'll strip every idol from this temple.", next = "BACK", reply = "Do, and I will see that each one is put to good use.", fx = { align = { order = 1 } } },
        { text = "I'd sooner keep that power for myself.", next = "BACK", reply = "Many have thought so. The stone remembers who carved it, friend, and it is not patient with thieves.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    red = {
      lines = { { id = "rd_default", text = "I am, and I feel it every day in this dry dark. Alexstrasza gives life, and this place is the opposite of everything she loves, which is exactly why she sent one of her own to stand against it." } },
      choices = {
        { text = "Is it true the orcs once held her at Grim Batol?", next = "grimbatol" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    grimbatol = {
      lines = { { id = "gb_default", text = "That is not a question I will answer lightly, and not here. The orcs held her a long time, and the red flight does not speak of those years to strangers, however kindly they ask." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    pet = {
      lines = { { id = "pt_default", text = "A fair bargain, and one I'll gladly keep where I can. The red flight has always had a soft place for those who keep faith with a beast, because loyalty like that is a kind of life too." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    siblings = {
      lines = { { id = "s_default", text = "Andorgos thinks in centuries, Vethsera in heartbeats, and I try to stand somewhere in between. Blue, green and red, we have argued since the War of the Shifting Sands, and we will argue for a thousand years more if the Old God leaves us any." } },
      choices = {
        { text = "That sounds like family.", next = "BACK", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    favor = {
      lines = { { id = "f_default", text = "That is for you to judge. Some fight here for the reward, some for the world. The Brood does not much care which, so long as the fighting is done." } },
      choices = {
        { text = "I fight for the world. The reward is incidental.", next = "BACK", reply = "Then the Brood is fortunate. Take the reward anyway; you will need it.", fx = { align = { light = 1 } } },
        { text = "I fight for what I can carry out of here.", next = "BACK", reply = "Honest, at least. Honesty is rarer in here than gold.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    yfear = {
      narr = "His eyes, gold as a forge-coal, drift toward the deeper halls.",
      lines = {
        { id = "yf_default", text = "Not the qiraji, nor even C'Thun's whispers. I fear that we will win, and the world above will forget why this door had to be held. Mortals forget so quickly, and the next swarm will find them unready." },
        { id = "yf_nelf", when = { race = "NightElf" }, text = "Not the qiraji, nor C'Thun. I fear the world will forget again. Your people fought the War of the Shifting Sands beside us, and how many of them remember it now, outside the Sentinels' oldest songs?" },
      },
      choices = {
        { text = "Then the tale must be told.", next = "ytell" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    ytell = {
      lines = { { id = "ytl_default", text = "Some in the Brood would rather it be sealed in silence, so no fool ever comes looking for the Old God's power. Others say only memory keeps the world ready. Which is wiser, do you think, to tell or to hide?" } },
      choices = {
        { text = "Tell it. Ignorance invites the next swarm.", next = "BACK", reply = "Then tell it well, and tell it often.", fx = { align = { order = -1 } } },
        { text = "Hide it. Some power must stay buried.", next = "BACK", reply = "Andorgos would agree with you. I am less certain.", fx = { align = { order = 1 } } },
      },
    },
    ylong = {
      lines = { { id = "yl_default", text = "Since Anachronos called for aid and the Scepter of the Shifting Sands was made whole again. To a dragon it has been a short watch, but this place makes every hour feel like a century, and the sand gets into my scales." } },
      choices = { { text = "Hold fast, Kandrostrasz. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
  },

  topics = {
    alexstrasza = { { id = "yt_alex", text = "The Life-Binder is my queen. Her warmth reaches even here, if I close my eyes and remember." } },
    cthun = { { id = "yt_cthun", text = "C'Thun stirs beneath us. Do not listen if it whispers to you, and it will whisper." } },
    andorgos = { { id = "yt_andor", text = "Andorgos of the blue flight thinks this temple should be sealed forever. Some days I agree." } },
    vethsera = { { id = "yt_veth", text = "Vethsera of the green flight is the gentlest of us, and the most afraid. She hides it well." } },
    _none = { { id = "tp_none", text = "Of that I know little. My thoughts stay with the Temple." } },
  },
}

-- Merithra of the Dream — Imperial Qiraji Regalia
P:NPC {
  key = "road_merithra_of_the_dream", id = TODO_NPC("Merithra of the Dream"), name = "Merithra of the Dream",
  role = "questgiver", tier = "quest",
  impression = {
    first = "Her eyes close against the light of the chamber.",
    third = "{name} spoke with Merithra of the Dream.",
  },
  greetings = {
    { id = "g_first", text = "For a thousand years I have tried to remember the green beyond these walls." },
    { id = "g_back", when = { metBefore = true }, text = "I remember you. Come a little closer." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "For a thousand years I have tried to remember the green beyond these walls. Tell me the forests still dream." },
        { id = "h_return", when = { metBefore = true }, text = "Come close again. You bring a little of the waking world with you." },
      },
      again = { { id = "h_again", text = "There's time yet." }, { id = "h_more", text = "What would you know?" } },
      choices = {
        { text = "What holds you in Ahn'Qiraj?", next = "detail" },
        { text = "What can be done with Imperial Qiraji Regalia?", next = "place" },
        { text = "Whom do you remember best?", next = "story" },
        { text = "Can you still touch the Dream?", next = "closer", when = { class = "DRUID" } },
        { text = "I'll take my leave.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "We remained behind so the gate could close. I knew the price when I turned back towards the swarm." } },
      choices = {
        { text = "Were you afraid?", next = "more" },
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Bring the regalia and three pieces of elementium ore. I can draw something from them worthy of the hands that carried them here." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "My companions. It is a great comfort in the dark to hear a voice that remembers the same sky." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "I remember wanting one more breath of the air outside. Then there was work to do." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "Sometimes a leaf turns in my sleep and I know the season has changed." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I have no answer to give you." } } },
}

-- Caelestrasz — The Savior of Kalimdor
P:NPC {
  key = "road_caelestrasz", id = TODO_NPC("Caelestrasz"), name = "Caelestrasz",
  role = "questgiver", tier = "quest",
  impression = {
    first = "A warm breath stirs the dust.",
    third = "{name} spoke with Caelestrasz.",
  },
  greetings = {
    { id = "g_first", text = "Keep the Eye of C'Thun covered." },
    { id = "g_back", when = { metBefore = true }, text = "I remember you. Come a little closer." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Keep the Eye of C'Thun covered. I would spare you even a moment of looking into it." },
        { id = "h_return", when = { metBefore = true }, text = "I have felt the stone move again. Do you have news from the others?" },
      },
      again = { { id = "h_again", text = "There's time yet." }, { id = "h_more", text = "What would you know?" } },
      choices = {
        { text = "Who can judge what remains of C'Thun?", next = "detail" },
        { text = "What did you see when the gate closed?", next = "place" },
        { text = "How did you bear the captivity?", next = "story" },
        { text = "Can the Eye still do harm?", next = "closer", when = { questActive = TODO_QUEST("C'Thun's Legacy") } },
        { text = "I'll take my leave.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Anachronos waits by the Caverns of Time in Tanaris. Take the Eye to him when you leave this place." } },
      choices = {
        { text = "Why Anachronos?", next = "more" },
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "A last line of sun across the sand. I watched it narrow until I could fit it beneath one claw." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "I counted the lives that might go on beyond the wall. There were always more than I could count." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "He knows what we gave to seal this place. He should see with his own eyes what that sacrifice bought." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "We have learned what comes of trusting silence here. Keep it wrapped and let Anachronos examine it." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I have no answer to give you." } } },
}

-- Arygos — Imperial Qiraji Armaments
P:NPC {
  key = "road_arygos", id = TODO_NPC("Arygos"), name = "Arygos",
  role = "questgiver", tier = "quest",
  impression = {
    first = "A blue gleam follows the edges of the metal.",
    third = "{name} spoke with Arygos.",
  },
  greetings = {
    { id = "g_first", text = "You carry the scent of the outer air." },
    { id = "g_back", when = { metBefore = true }, text = "I remember you. Come a little closer." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "You carry the scent of the outer air. For a moment I thought it was another trick of this place." },
        { id = "h_return", when = { metBefore = true }, text = "I wondered whether the passages would turn you back to me." },
      },
      again = { { id = "h_again", text = "There's time yet." }, { id = "h_more", text = "What would you know?" } },
      choices = {
        { text = "What can you tell me about Imperial Qiraji Armaments?", next = "detail" },
        { text = "How do you mark time here?", next = "place" },
        { text = "Do you remember the other dragons?", next = "story" },
        { text = "Can a mage help with the weaving?", next = "closer", when = { class = "MAGE" } },
        { text = "I'll take my leave.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "With three pieces of elementium ore and the armaments themselves I can reshape their power for a different master." } },
      choices = {
        { text = "Why use elementium?", next = "more" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "By the intervals between tremors in the stone. Once I could have told you the hour from the length of a shadow." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "Merithra and Caelestrasz chose to remain with me. Few ever have cause to learn so much of their friends." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "It will bear enchantments that leave lesser metals running like wax. I have little wish to waste your prize." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "Watch where the lines of power cross. If they bend towards you, step back and leave the rest to me." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
        { text = "I'll take my leave.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "I have no answer to give you." } } },
}
