-- The War Quarter's trainers and the city's priests: Angela Curthas, Christoph Walker and Baltus Fowler for warriors;
-- Aelthalyste, Father Lazarus and Father Lankester for priests. Voices: bibles/<key>.md
local P = RPGDialogueAPI:Pack("rpgd.undercity")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Aelthalyste: the priestess who teaches the Forsaken that the Light still answers, and what else does.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_aelthalyste", id = TODO_NPC("Aelthalyste"), name = "Aelthalyste", title = "Priest Trainer",
  bible = "bibles/uc_aelthalyste.md", role = "priest", tier = "quest",
  communities = { "undercity" }, temper = { "calm", "grim" }, values = { "pious", "practical" },
  notices = { "class", "light", "origin" },
  impression = {
    first = "She speaks of faith like a husband who wronged her.",
    third = "{name} met Aelthalyste, who trains the Forsaken's priests in both the Light and the shadow.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You've come back to the candles, and I am glad of it. Sit, if you like; I've kept a little peace aside for you." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. I'll hear you, as I hear everyone who comes to the candles, but I'll keep my peace for those who've earned it." },
    { id = "g_default", text = "Be at peace while you're here. It's in short supply in this city, so I keep a little of it by me." },
    { id = "g_back", when = { metBefore = true }, text = "You've come back to the candles. Most people who do have something heavier on them than they let on." },
    { id = "g_sister", when = { class = "PRIEST", gender = "female", race = "Scourge" }, text = "Sister. Come in, and tell me whether the Light still finds you, out there in the dark." },
    { id = "g_brother", when = { class = "PRIEST", gender = "male", race = "Scourge" }, text = "Brother. Come in, and tell me whether the Light still finds you, out there in the dark." },
  },

  notice = {
    { id = "n_living_priest", cat = "class", when = { class = "PRIEST", race = "Troll" },
      text = "A troll who prays. Your loa and my Light make strange neighbours, but you'll find I'm a quiet one." },
    { id = "n_chapel", cat = "origin", when = { origin = "forsaken_chapel_priest" },
      text = "You hold your hands the way they taught us in the chapels. Some habits outlive the heart." },
  },

  start = "hello",
  nodes = {
    w3_visitors = {
      lines = {
        { id = "w3_visitors_1", text = "Deathguard, mostly, back from the Bulwark with something they did and can't put down. They sit at the end of the bench and say nothing for an hour, and then they say it all at once, and I listen, because listening is the oldest work there is." },
      },
      choices = {
        { text = "What do they tell you?", next = "w3_tell" },
        { text = "That must be a heavy thing to carry.", next = "BACK", reply = "It is, and I carry it gladly, since the alternative is that they carry it alone into the next fight." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    w3_tell = {
      lines = {
        { id = "w3_tell_1", text = "That's theirs, not mine to repeat. I'll say only that most of them are troubled not by what they killed, but by what they recognised in it, a farmer's coat, a ring, a way of walking." },
      },
      choices = {
        { text = "I understand that. Something else.", next = "BACK", when = { race = "Scourge" }, reply = "I thought you might. Sit at the end of the bench whenever you need it." },
        { text = "I'm sorry for them. Something else.", next = "BACK" },
      },
    },
    dd_deaths = {
      lines = { { id = "dd_deaths_default", text = "The spirit healers would say it is because your work is unfinished, and the Scarlet priests would say it is a curse. I think the Light is less tidy than either of them, and that it simply does not let go of what it once touched." } },
      choices = {
        { text = "Then I'll use every return to serve it better.", next = "BACK", reply = "Then you'll be a stranger priest than most in this city, and a better one. Go gently.", fx = { align = { light = 1 } } },
        { text = "I come back because I refuse to stay down. That's all.", next = "BACK", reply = "Spite is a power too, and the Forsaken run on it more than they'd admit. Just don't mistake it for grace.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Aelthalyste, and I teach the priests of the Forsaken. The Light abandoned us to the plague, many say, and yet when I call it, it still comes, and I've spent my second life trying to understand why." },
        { id = "h_notpriest", when = { ["not"] = { class = "PRIEST" } }, text = "You're no priest, but you're welcome to sit. The dead come here to remember they were people once, and the living sometimes come to see whether we were." },
        { id = "h_paladin", when = { class = "PALADIN" }, text = "A paladin among the Forsaken. The Light keeps stranger company than the Church ever let it, and you're the proof." },
        { id = "h_dd_deaths", when = { deaths = { min = 10 } },
          text = "You've walked back from the spirit healers more often than most, and each time the Light let you go again. I wonder whether you ever ask it why." },
      },
      again = {
        { id = "h_again", text = "Ask what you came to ask. There's no shame here that hasn't already been confessed by someone worse." },
        { id = "h_again2", text = "Something more? The candles have plenty of wax left." },
        { id = "h_again3", when = { class = "PRIEST" }, text = "Go on, priest. We've time, and little else." },
      },
      choices = {
        { text = "Why would the Light answer the dead?", next = "light" },
        { text = "I'd guess you teach shadow as well.", next = "shadow" },
        { text = "What do you make of the Scarlet Crusade?", next = "scarlets" },
        { text = "I served in a chapel, before.", next = "chapel", when = { origin = "forsaken_chapel_priest" } },
        { text = "Does my faith still matter here?", next = "living", when = { class = "PRIEST", race = "Troll" } },
        { text = "I'm ready to learn.", next = "BUSINESS", when = { class = "PRIEST" } },
        { text = "I stopped waiting for the Light, Aelthalyste. The shadow answered instead.", next = "xorig_shadow", when = { origin = "forsaken_shadow_acolyte" } },
        { text = "Who comes here, if they aren't priests?", next = "w3_visitors" },
        { text = "Peace to you.", next = "END" },
        { text = "Why does the Light keep sending me back, Aelthalyste?", next = "dd_deaths", when = { deaths = { min = 10 } } },
      },
    },
    xorig_shadow = {
      lines = {
        { id = "xsh_default", text = "Many of my students say the same, and they say it as though it were a victory. The shadow answers, yes, and it never asks what you deserve, which is exactly why you must ask yourself. Do you still call on the Light at all?" },
      },
      choices = {
        { text = "No. It left us, and I won't beg it to return.", next = "BACK", reply = "Then you'll make a hard priest, and perhaps a strong one, but anger runs out sooner than you'd think. Come back when it does.", fx = { align = { light = -1 } } },
        { text = "Sometimes, when I'm too tired to be angry with it.", next = "BACK", reply = "That's the most honest answer I've heard this year. Keep calling, tired or not, and see what answers.", fx = { affinity = 2, align = { light = 1 } } },
        { text = "Why do you teach both, Aelthalyste?", next = "shadow" },
      },
    },

    light = {
      lines = { { id = "li_default", text = "Perhaps it answers will, not worth, and we have more will than most, since we've already been through the worst. Or perhaps it never cared who called, and only the Church cared, and the Church is ash now." } },
      choices = {
        { text = "Which do you believe?", next = "light_believe" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    light_believe = {
      lines = { { id = "lb_default", text = "On good nights, I believe it forgives us. On the other nights I believe it's a fire, and fire doesn't forgive, it simply burns for whoever feeds it." } },
      choices = {
        { text = "And which is tonight?", next = "light_tonight" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    light_tonight = {
      big = true,
      lines = {
        { id = "lt_default", text = "Tonight it's a fire, and I'm content with that, because a fire can still keep people warm. I've stopped needing the Light to love me, and I find I pray better for it." },
        { id = "lt_paladin", when = { class = "PALADIN" }, text = "Tonight it's a fire, and you carry it on your shield, so tell me, does it feel like love to you, or only like heat? I've stopped needing it to love me, and I find I pray better for it." },
      },
      choices = {
        { text = "The Light is mercy, whatever the Church made of it.", next = "BACK", reply = "Mercy, yes, and I'm glad someone still believes the Church didn't own it. Keep that belief warm.", fx = { align = { light = 1 } } },
        { text = "It's a tool, and tools don't care who holds them.", next = "BACK", reply = "Tools don't, but the hands do, and I'd rather mine were careful ones. Hold it as you like.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    shadow = {
      lines = { { id = "sh_default", text = "Of course. The shadow is the other side of the same coin, and our priests learn both, because the Scourge doesn't wait for us to settle our theology. The Devouring Plague we teach is the Lich King's own sickness turned back against his servants." } },
      choices = {
        { text = "I'd have thought using the plague would trouble you.", next = "shadow_plague" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    shadow_plague = {
      big = true,
      lines = { { id = "sp_default", text = "It troubles me every time, and I teach it anyway. It was done to us first, and I see a kind of justice in handing it back to the ones who spread it, though I'd rather not look at that justice too closely." } },
      choices = {
        { text = "They earned it. Give it back twice over.", next = "BACK", reply = "They did, and that is why I teach it. Only don't learn to like it, or you'll become what they fear.", fx = { align = { honor = -1 } } },
        { text = "A weapon like that should stay a last resort.", next = "BACK", reply = "It should, and it is, in my teaching at least. Keep it at the bottom of the bag.", fx = { align = { honor = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },

    scarlets = {
      lines = { { id = "sc_default", text = "They are what I would have become, if the plague had passed me by. I see their priests at the Monastery shouting the same prayers I once said, and they'd burn me for saying them now." } },
      choices = {
        { text = "Do you pity them?", next = "scarlets_pity" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    scarlets_pity = {
      lines = { { id = "sp2_default", text = "I pity the frightened ones, the farmers they've armed and told to hate. The ones in red at the top, who know exactly what they're doing, I leave to the Deathstalkers, and I don't pray for them." } },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
        { text = "Peace to you, Aelthalyste.", next = "END" },
      },
    },

    chapel = {
      lines = { { id = "ch_default", text = "Then you remember the bells at evening, and the smell of wax and wet wool. I won't ask which chapel, since some of them are Scarlet now, and some of them are only ash, and neither answer is worth saying aloud." } },
      choices = {
        { text = "I still say the old prayers.", next = "BACK", fx = { affinity = 1, trait = { pious = 1 } } },
        { text = "I've left those prayers behind.", next = "BACK", fx = { trait = { stern = 1 } } },
      },
    },

    living = {
      lines = { { id = "lv_default", text = "Faith matters wherever it's carried, and you carry yours a long way from the jungle to come down here. The Dark Lady's people need healers more than they'll ever admit, and they'll accept one with tusks if it keeps them standing." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I lit candles in a chapel once, and now I light them here. The walls are different and the prayers are harder, but the candles are the same." } },
    advice = { { id = "tp_ad", text = "Pray even when you don't believe. The Light doesn't seem to mind, and neither will you, in time." } },
    _none = { { id = "tp_none", text = "I don't know, child. I only know what comes when I call it." } },
  },
}

---------------------------------------------------------------------------
-- Father Lazarus: priest trainer, wry about his name.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_lazarus", id = TODO_NPC("Father Lazarus"), name = "Father Lazarus", title = "Priest Trainer",
  bible = "bibles/uc_lazarus.md", role = "priest", tier = "service",
  communities = { "undercity" }, temper = { "dry", "warm" }, values = { "pious" },
  notices = { "class", "race" },
  impression = {
    first = "He has heard every joke about his name, mostly from himself.",
    third = "{name} met Father Lazarus, a priest trainer of the Undercity with a dry joke about his name.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, a returning member of the congregation! We're up to three now, counting the rat. Come in." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. I'd tell you the Light forgives all, but I'm still working my way up to forgiving you." },
    { id = "g_default", text = "Come in, come in. I'd offer you a seat, but the last one fell apart, rather like the congregation." },
    { id = "g_back", when = { metBefore = true }, text = "Ah, you're back. Good; I'd hoped I hadn't scared you off, though the dead do that without trying." },
    { id = "g_ghost", when = { resSick = true }, text = "Just back from the spirit healer, are you? Welcome to the club, child; we meet most evenings, and nobody stays dead for long." },
  },

  notice = {
    { id = "n_priest", cat = "class", when = { class = "PRIEST" },
      text = "A fellow priest. Tell me you've found somewhere above ground where people still listen to us." },
    { id = "n_scourge", cat = "race", when = { race = "Scourge" },
      text = "One of the risen, like me. Tell me, did you keep your old name, or did you have the sense to pick a less ironic one?" },
  },

  start = "hello",
  nodes = {
    fz_funeral = {
      lines = {
        { id = "fzf_default", narr = "He folds his hands, and a knuckle clicks loudly.", text = "We do, child, though there's rarely a body left that the Scourge or the apothecaries haven't claimed first. More often than not I say the old words over an empty bier, and I've learned to say them to whoever turns up, which is sometimes only the rat." },
      },
      choices = {
        { text = "What happens to the bodies the apothecaries claim?", next = "fz_fu_apoth" },
        { text = "Which of the old words do you still say?", next = "fz_fu_words" },
        { text = "The Light should still see our dead off properly.", next = "fz_fu_light", fx = { align = { light = 1 } } },
        { text = "Rites are for the living, Father. The dead don't care.", next = "fz_fu_dark", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    fz_fu_apoth = {
      lines = {
        { id = "fzfa_default", text = "I try not to ask, and they try not to tell me, and between us we keep a very civil silence. I bless the cart as it goes past, which annoys them enormously, so I suppose it does some good." },
      },
      choices = {
        { text = "Bless it twice, then.", next = "BACK", reply = "Three times on a holy day, child, if they've been rude to me.", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    fz_fu_words = {
      lines = {
        { id = "fzfw_default", text = "Most of them, though I've changed 'rest' to 'peace', since rest seems a cruel thing to promise anyone down here. And I leave out the line about returning to the earth, because they always laugh at that part." },
      },
      choices = {
        { text = "That's a fair edit, Father.", next = "BACK", reply = "The Light has never complained about my editing. Lankester has, at length." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    fz_fu_light = {
      lines = {
        { id = "fzfl_default", text = "So I tell myself, and so I do it, even when the bier is empty and my voice is the only thing in the chapel. If the Light is listening, it hears the names, and if it isn't, well, I've had worse audiences." },
      },
      choices = {
        { text = "It's listening, Father.", next = "BACK", reply = "Then I hope it's taking notes, because some of those names are hard to spell.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    fz_fu_dark = {
      lines = {
        { id = "fzfd_default", text = "Perhaps they don't, child, but I do, and I'm one of the dead, so you're wrong at least once. Somebody has to say that they were here, and I've a voice that carries." },
      },
      choices = {
        { text = "Fair enough, Father.", next = "BACK", reply = "It usually is, with me. Fairness is my only vice, besides the cursing." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    w3_heal = {
      lines = {
        { id = "w3_heal_1", text = "Carefully, child, and with thread as well as prayer. The Light still answers me, but it stings the dead the way salt stings a cut, so I use a little of it and a great deal of needlework, and I hum hymns so the patient won't hear me cursing." },
      },
      choices = {
        { text = "Does it hurt them, the Light?", next = "w3_hurt" },
        { text = "You hum and curse at once?", next = "BACK", reply = "Only quietly, and only the gentle curses. The Light has heard worse from me, and it still turns up." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    w3_hurt = {
      lines = {
        { id = "w3_hurt_1", text = "It burns, and they bear it, because the other choice is to come apart a little more each day. I've had a Deathguard tell me it's the only warmth he's felt since he woke, and I didn't have the heart to tell him that warmth was the Light trying to throw him out." },
      },
      choices = {
        { text = "Perhaps it wasn't. Something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Father Lazarus, and yes, I know. My mother named me Lazarus long before the plague, and you'd think I'd have taken the hint and stayed buried." },
        { id = "h_living", when = { race = { "Orc", "Tauren", "Troll" } }, text = "One of the Warchief's people, down in our crypts. You're welcome here, though I'm afraid the hymns are rather mournful for living ears." },
      },
      again = {
        { id = "h_again", text = "Another question? Ask, and I'll try to answer before I lose another finger. I've only nine." },
        { id = "h_again2", text = "Go on, child. I've nothing but time, and a little less of me than yesterday." },
      },
      choices = {
        { text = "The Light still answers us, and we ought to keep faith with it.", next = "BACK", reply = "It answers, slowly and with complaint, much like me. I keep the faith.", fx = { align = { light = 1 } } }, -- dp_stance
        { text = "The Light abandoned Lordaeron. Shadow serves the dead far better.", next = "BACK", reply = "Perhaps. But I've had two lives without the shadow, and I'm not starting now.", fx = { align = { light = -1 } } }, -- dp_stance
        { text = "Do the Forsaken still hold funerals, Father?", next = "fz_funeral" },
        { text = "Do you still believe, Father?", next = "believe" },
        { text = "Do you keep anything from your old church, Father?", next = "collar" },
        { text = "What's in that little box by the altar?", next = "box" },
        { text = "How do you get on with Father Lankester?", next = "lankester" },
        { text = "You know what follows me, Father. Am I still welcome?", next = "warlock", when = { class = "WARLOCK" } },
        { text = "Train me, Father.", next = "BUSINESS", when = { class = "PRIEST" } },
        { text = "How do you heal a body that's already dead?", next = "w3_heal" },
        { text = "Goodbye, Father.", next = "END" },
      },
    },
    believe = {
      lines = { { id = "be_default", text = "I believe in what I can still do, which is mend the hurt and see off the Scourge. Whether that's faith or stubbornness, I've stopped trying to tell the two apart." } },
      choices = {
        { text = "Faith is the stubbornness that matters.", next = "BACK", reply = "Then you're a better priest than I am, because I've never managed to tell them apart. Bless you for it.", fx = { align = { light = 1 } } },
        { text = "Stubbornness, Father. Faith had its chance.", next = "BACK", reply = "Stubbornness has kept me standing longer than faith ever did. I'll take your word, and keep laughing.", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    collar = {
      lines = { { id = "co_default", text = "From a parish church in the capital, the one with the green door, though the door's gone now. I wear it under the robe, where the Dark Lady's people won't see it and the Light, perhaps, still can." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },

    box = {
      lines = { { id = "bx_default", text = "The lost and found, child, and I'm afraid I mean that in the plainest sense. Fingers, teeth, the odd ear, and once a whole foot, which its owner was very glad to see again, though I never did learn how he'd walked in without it." } },
      choices = {
        { text = "That's horrible, Father.", next = "box_grim" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    box_grim = {
      lines = { { id = "bg_default", text = "Is it? I think it's rather hopeful, because they come back for the pieces, and you don't do that unless you mean to carry on. Tell me, since we're on it, what do you hold on to when things go badly?" } },
      choices = {
        { text = "My faith. It's never failed me yet.", next = "hold_faith", fx = { trait = { pious = 1 }, affinity = 1 } },
        { text = "The people who travel with me.", next = "hold_friends", fx = { trait = { kind = 1 } } },
        { text = "A good joke, usually at my own expense.", next = "hold_joke", fx = { trait = { witty = 1 }, affinity = 1 } },
        { text = "Nothing. I just keep walking.", next = "hold_nothing", fx = { trait = { stern = 1 } } },
      },
    },
    hold_faith = {
      lines = { { id = "hf_default", text = "Then hold it with both hands, and if it slips, come and find me. I've dropped mine a few times since the plague, and it was always under the nearest pew." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    hold_friends = {
      lines = { { id = "hr_default", text = "That's the best answer anyone's given me this year, and I hear a great many. A friend will pick up your fingers for you, and no prayer I know of has ever done that." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    hold_joke = {
      lines = { { id = "hj_default", text = "Ha! A kindred spirit, and I'd say a lost soul, but that's my line. Lankester would tell us both that every joke is a crack in the wall, and he'd be right, and I'd still do it." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    hold_nothing = {
      lines = { { id = "hn_default", text = "Walking is something, child, and more than many manage. Only promise me you'll stop by here if you ever find you can't." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },

    lankester = {
      lines = { { id = "lk_default", text = "Very well, mostly because he believes enough for the two of us, and I laugh enough for the two of us, so between us we make one tolerable priest. He's been writing the same sermon for years, and I've promised to read it when he's done, which I suspect will be never." } },
      choices = {
        { text = "He's right. Priests should be serious.", next = "BACK", reply = "He'd agree with you, and then he'd write you into his sermon. I'll be serious enough on my deathbed, the second one.", fx = { align = { order = 1 } } },
        { text = "Keep laughing, Father. This city needs it.", next = "BACK", reply = "I shall, and I'll tell Lankester you said so. He'll hate it, which is half the joy.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    warlock = {
      lines = { { id = "wl_default", text = "You're welcome to sit, so long as whatever follows you about waits by the door. I don't approve of your trade, but I'm hardly in a position to lecture anyone about rising from places they shouldn't." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
  },

  topics = {
    _none = { { id = "tp_none", text = "I'm afraid I'd only be guessing, and I gave up guessing about the same time I gave up breathing." } },
  },
}

---------------------------------------------------------------------------
-- Father Lankester: priest trainer, stern and sermonising.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_lankester", id = TODO_NPC("Father Lankester"), name = "Father Lankester", title = "Priest Trainer",
  bible = "bibles/uc_lankester.md", role = "priest", tier = "service",
  communities = { "undercity" }, temper = { "stern", "proud" }, values = { "pious", "loyal" },
  notices = { "class" },
  impression = {
    first = "He corrects your posture before your soul.",
    third = "{name} met Father Lankester, a stern priest trainer of the Undercity.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, you're standing straight today. Good. The Light has noticed, and I have too." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Shoulders back, and keep your distance. The Light forgives slouching sooner than I do." },
    { id = "g_default", text = "Stand straight. The Light is watching, and it is not impressed by slouching." },
    { id = "g_back", when = { metBefore = true }, text = "You return, good. Constancy is the beginning of virtue." },
    { id = "g_night", when = { timeOfDay = "night" }, text = "You come at the hour of evening prayer. Consider that no accident, and lower your voice accordingly." },
  },

  notice = {
    { id = "n_rogue", cat = "class", when = { class = "ROGUE" },
      text = "Keep your hands where I can see them, rogue. This is a place of prayer, not a pocket to be picked." },
    { id = "n_warlock", cat = "class", when = { class = "WARLOCK" },
      text = "I can smell the brimstone on you, warlock, and so, I promise you, can the Light. Keep your little familiar outside my chapel." },
  },

  start = "hello",
  nodes = {
    lk_scarlet = {
      lines = {
        { id = "lks_default", narr = "His jaw tightens.", text = "They are what I would have become, had the plague not found me first, and that is the hardest thing I know. They kneel at the altars I knelt at and speak the prayers I spoke, and they burn my parishioners in the name of the Light I still serve." },
      },
      choices = {
        { text = "Does the Light still answer them?", next = "lk_sc_answer" },
        { text = "Did you know any of them in life?", next = "lk_sc_knew" },
        { text = "Some of them might still be reached, Father.", next = "lk_sc_reach", fx = { align = { light = 1 } } },
        { text = "Burn them as they burn us. They chose their side.", next = "lk_sc_burn", fx = { align = { light = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    lk_sc_answer = {
      lines = {
        { id = "lksa_default", text = "It does, and that troubled me for a long time, until I understood that the Light was never a prize for the righteous. It answers those who ask, and it leaves the judging to us, which is the cruellest gift it gives." },
      },
      choices = {
        { text = "That's a hard faith, Father.", next = "BACK", reply = "There is no other kind worth keeping.", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    lk_sc_knew = {
      lines = {
        { id = "lksk_default", text = "One of them. We were novices together in the capital, and he sang the evening office better than any of us. I'm told he serves at the monastery now, and I pray each night that we never meet across a doorway." },
      },
      choices = {
        { text = "I hope you never do.", next = "BACK", reply = "As do I, though I suspect the Light is fond of a hard lesson." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    lk_sc_reach = {
      lines = {
        { id = "lksr_default", text = "I believed that once, and I sent a letter to the monastery to say so, with my name and my seal. They returned the seal and nothing else, but I still believe a few of them lie awake wondering." },
      },
      choices = {
        { text = "Keep believing, Father.", next = "BACK", reply = "I intend to. It is a discipline like any other.", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    lk_sc_burn = {
      lines = {
        { id = "lksb_default", text = "You speak as a soldier, and the Dark Lady has need of soldiers. But a priest who learns to answer fire with fire soon forgets which side lit the first one, and I will not forget." },
      },
      choices = {
        { text = "As you say, Father.", next = "BACK", reply = "Not as I say, child. As the Light asks." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    w3_abernathy = {
      lines = {
        { id = "w3_abernathy_1", text = "He sends them by that poor enslaved woman, which is the whole of the insult, and I return each one unopened with a blessing pinned to it. He laughs, and I've no doubt he means me to see him laughing, but the blessing is not for him." },
      },
      choices = {
        { text = "Who is the blessing for, then?", next = "w3_theresa" },
        { text = "Why not refuse to receive her at all?", next = "BACK", reply = "Because then she would walk back to him having heard no kind word in this city, and I will not allow that. Not while I have breath to give one, which I do not." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    w3_theresa = {
      lines = {
        { id = "w3_theresa_1", text = "For Theresa, who stands at my door each time and looks at the altar as if she remembers something about it. I pray for her every evening, by name, and I do not know if any of it reaches her, but the Light has heard stranger petitions from this quarter." },
      },
      choices = {
        { text = "Then keep praying, Father.", next = "BACK", reply = "I shall, without your leave or anyone's.", fx = { align = { light = 1 } } },
        { text = "Prayer won't break Abernathy's hold. Steel might.", next = "BACK", reply = "Perhaps, and the Dark Lady would not thank either of us for it. Prayer first, child. Steel can wait.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Father Lankester. I teach the Light to the Forsaken who are worthy of it, and I say to anyone who'll listen that we were not cast out of it, but tested." },
        { id = "h_scourge", when = { race = "Scourge", class = "PRIEST" }, text = "A priest of our people. Hold your head up; the Scarlets call us abominations, but the Light still answers us, and it does not answer them any louder." },
      },
      again = {
        { id = "h_again", text = "Speak. I have a sermon to finish, but it will keep, as it has for some years." },
        { id = "h_again2", text = "Consider your next question carefully, child. Idle words are a small sin, but they add up." },
      },
      choices = {
        { text = "The Light asks for discipline, and I'll give it gladly.", next = "BACK", reply = "Good. Kneel straighter tomorrow and I'll believe you a little more.", fx = { align = { light = 1 } } }, -- dp_stance
        { text = "The Light's discipline is for the living. Shadow asks nothing.", next = "BACK", reply = "Shadow asks everything, eventually. It simply doesn't tell you first.", fx = { align = { light = -1 } } }, -- dp_stance
        { text = "What do you make of the Scarlet Crusade's priests?", next = "lk_scarlet" },
        { text = "The plague must have been a hard test.", next = "tested" },
        { text = "What do you think of the Dark Lady?", next = "lady" },
        { text = "Is there a sermon you've never finished, Father Lankester?", next = "sermon" },
        { text = "Father Lazarus seems to find it all funnier than you.", next = "lazarus" },
        { text = "My spirits answer me as surely as your Light, Father.", next = "loa", when = { race = "Troll" } },
        { text = "Train me, Father.", next = "BUSINESS", when = { class = "PRIEST" } },
        { text = "I was a squire, Father. I died before I took my oath.", next = "xorig_squire", when = { origin = "forsaken_unsworn_squire" } },
        { text = "Gerard Abernathy sends you gifts, I hear.", next = "w3_abernathy" },
        { text = "Good day, Father.", next = "END" },
      },
    },
    xorig_squire = {
      lines = {
        { id = "xsq_default", text = "And you've sworn it since, I suppose, and the Light burns you every time. Good. A test that doesn't hurt teaches nothing, and the Light is testing you harder than it ever tested the knights who swore in comfort. Will you keep swearing?" },
      },
      choices = {
        { text = "Every morning, Father, for as long as I last.", next = "BACK", reply = "Good. A vow kept in pain is worth ten kept in comfort, and the Light knows the difference.", fx = { affinity = 2, align = { light = 1 } } },
        { text = "Some mornings I wonder why I bother.", next = "BACK", reply = "So do we all, and the bothering is the whole of the test. Keep bothering.", fx = { affinity = -1, align = { light = -1 } } },
        { text = "Tested by the plague, you mean?", next = "tested" },
      },
    },
    tested = {
      lines = { { id = "te_default", text = "By the plague, by the Lich King's chains, and now by the hatred of the living. Every trial strips away something we didn't need, and what remains is purer for it." } },
      choices = {
        { text = "Suffering has a purpose. I believe that.", next = "BACK", reply = "Then you've already passed the hardest trial, which is believing it. Hold on to that.", fx = { align = { light = 1 } } },
        { text = "Suffering is just suffering, Father.", next = "BACK", reply = "Then it will strip you bare and leave nothing behind. I pray you find the purpose in it before then.", fx = { align = { light = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    lady = {
      lines = { { id = "la_default", text = "She broke the chains on our minds when no priest and no king could, and that is a kind of miracle whether she calls it one or not. I pray for her every evening, though I suspect she would find that amusing." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },

    sermon = {
      lines = { { id = "se_default", text = "There is. I was writing it the week the grain came to the capital, on the subject of patience under trial, and I was halfway through the third part when the plague interrupted me. I woke years later with the pages still in my coat, and I have been finishing it ever since." } },
      choices = {
        { text = "How long is it now?", next = "sermon_long" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    sermon_long = {
      lines = { { id = "sl_default", text = "Some four hundred pages, and the subject has not changed, only the examples, which have become far more vivid. Before I go on, tell me something, and answer truthfully: do you pray?" } },
      choices = {
        { text = "Every day, Father, without fail.", next = "pray_yes", fx = { trait = { pious = 1 }, affinity = 1, align = { light = 1 } } },
        { text = "No. I trust my own hands, not the Light.", next = "pray_no", fx = { trait = { stern = 1 }, align = { light = -1 } } },
        { text = "Only when I'm frightened, if I'm honest.", next = "pray_afraid", fx = { trait = { honest = 1 } } },
      },
    },
    pray_yes = {
      lines = { { id = "py_default", text = "Then you have a place in my third part, as an example of constancy, and you will not be told which page. Keep at it, child, especially on the days it feels like talking to a wall." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    pray_no = {
      lines = { { id = "pn_default", text = "Your own hands were made by something, child, and will be unmade by something else, as all of ours were. You have a place in my sermon too, I'm afraid, and it is in the part about pride." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    pray_afraid = {
      lines = { { id = "pa_default", text = "That is where most prayer begins, and there is no shame in it, whatever the Scarlets would tell you. Fear is only faith that hasn't found its feet yet." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },

    lazarus = {
      lines = { { id = "lz_default", text = "Father Lazarus is a good priest who mistakes levity for humility, and I have told him so, and he laughed, which rather proved my point. Every joke is a little crack in the wall, and this city has cracks enough." } },
      choices = {
        { text = "Laughter keeps people going, Father. Let him be.", next = "BACK", reply = "He keeps them laughing, yes, and I keep them standing. Between us, the city muddles through.", fx = { align = { order = -1 } } },
        { text = "A priest should hold to dignity. You're right.", next = "BACK", reply = "Good. Then perhaps you'll explain it to Lazarus, because he certainly won't hear it from me.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    loa = {
      lines = { { id = "lo_default", text = "Perhaps they do, and I will not pretend to know what answers a troll in the jungle. But I will say this much: whatever answers you, stand straight before it, because I doubt your spirits care for slouching any more than mine does." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
  },

  topics = {
    _none = { { id = "tp_none", text = "That is not a matter of faith, and so not a matter for me. Bring me a question about the soul, and you'll have my full attention." } },
  },
}

---------------------------------------------------------------------------
-- Angela Curthas: warrior trainer, a former shieldmaiden of the city watch.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_curthas", id = TODO_NPC("Angela Curthas"), name = "Angela Curthas", title = "Warrior Trainer",
  bible = "bibles/uc_curthas.md", role = "trainer", tier = "service",
  communities = { "undercity" }, temper = { "blunt", "warm" }, values = { "brave", "dutiful" },
  notices = { "class", "gear", "origin" },
  impression = {
    first = "She inspects your shield before your face.",
    third = "{name} met Angela Curthas, a warrior trainer in the Undercity who once stood watch in the capital.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Shield up, chin down. Good, you've remembered. Come in, I've a new drill I want to try on someone who learns." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Your shield's still too low, and I've no patience for it today." },
    { id = "g_default", text = "Shield up, chin down. Now, what do you want?" },
    { id = "g_back", when = { metBefore = true }, text = "Still alive, I see, or still something, at any rate. Good." },
    { id = "g_woman", when = { gender = "female", class = "WARRIOR" }, text = "Another woman with a sword. Good; the watch never had enough of us, and the Scourge never once asked to see my papers." },
    { id = "g_night", when = { timeOfDay = "night" }, text = "Night shift, is it? Same as me, then. Report, and keep it short." },
  },

  notice = {
    { id = "n_war", cat = "gear", when = { class = "WARRIOR", durability = { max = 0.3 } },
      text = "Your armour's hanging off you in strips. Get it mended before you come to me, or you'll learn my lessons the hard way." },
    { id = "n_soldier", cat = "origin", when = { origin = "forsaken_lordaeron_soldier" },
      text = "Army, were you? I can tell by the boots. We in the watch used to say the army marched in and the watch cleaned up after, but I'll not hold it against you now." },
  },

  start = "hello",
  nodes = {
    ac_guard = {
      lines = {
        { id = "acd_default", text = "Half of them were watchmen with me once, and the other half are farm lads from Tirisfal who'd never held a halberd before they died. They hold Brill and the Sepulcher with whatever they've got, and what they've got is mostly stubbornness and old boots." },
      },
      choices = {
        { text = "Do any of your old watchmates still serve?", next = "ac_gu_mates" },
        { text = "Are farm lads really fit for it?", next = "ac_gu_farm" },
        { text = "The Deathguard hold the line. Every recruit should serve a season.", next = "ac_gu_serve", fx = { align = { order = 1 } } },
        { text = "Standing guard in Brill is a waste of a good fighter.", next = "ac_gu_waste", fx = { align = { order = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    ac_gu_mates = {
      lines = {
        { id = "acdm_default", text = "Three that I know of. Holt's a sergeant in Brill now and still salutes me, which I've told him to stop, and Edda guards the road to the Sepulcher and writes me a letter every month to say that nothing has happened." },
      },
      choices = {
        { text = "Nothing happening sounds like good news.", next = "BACK", reply = "It's the best news a gatekeeper ever gets.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    ac_gu_farm = {
      lines = {
        { id = "acdf_default", text = "Fitter than you'd think. A man who's spent his life walking behind a plough knows how to keep his feet when the ground is bad, and that's half of standing in a line. I'd take ten of them over one knight who's never been hungry." },
      },
      choices = {
        { text = "I'll remember that.", next = "BACK", reply = "Do, and mind your feet while you're at it." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ac_gu_serve = {
      lines = {
        { id = "acds_default", text = "That's the watch talking, and I like to hear it. A season on the walls at Brill teaches you more about holding than a year in this hall, and you'll learn what the dark sounds like when something's in it." },
      },
      choices = {
        { text = "Then I'll stand a watch.", next = "BACK", reply = "Good. Tell Holt I sent you, and ignore the saluting.", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ac_gu_waste = {
      lines = {
        { id = "acdw_default", text = "A waste? Somebody stands on that wall every night so the rest of you can rest easy. Go and do your glorious fighting, then, but don't you sneer at the ones who keep the gate shut behind you." },
      },
      choices = {
        { text = "Fair enough, Angela.", next = "BACK", reply = "It's fair, and it's true, and those don't always come together." },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I'm Angela Curthas. I teach warriors in the War Quarter, and before that I held the palace gate for the city watch, which is to say I've been fighting in this same city for longer than most of you have been dead." },
        { id = "h_orc", when = { race = "Orc", class = "WARRIOR" }, text = "An orc warrior, come for lessons from a dead woman. I'll teach you what I know, and you can teach me how you lot hit so hard." },
        { id = "h_deadwar", when = { race = "Scourge", class = "WARRIOR" }, text = "One of ours, with a sword and a shield and, I hope, the sense to use the second one. The Dark Lady needs soldiers who hold, so let's see whether you do." },
        { id = "h_taurwar", when = { race = "Tauren", class = "WARRIOR" }, text = "A tauren warrior under the city! You'd fill the palace gate on your own, which is a thing I'd have given my right arm for, once." },
        { id = "h_trollwar", when = { race = "Troll", class = "WARRIOR" }, text = "A troll with an axe, in the War Quarter. The Amani gave the watch some bad nights, but your lot aren't the Amani, so come in and show me your guard." },
        { id = "h_w10", tags = { "news" }, when = { class = "WARRIOR", minLevel = 10, questBefore = TODO_QUEST("Path of Defense") }, text = "You're ready for the defensive stance, and it's taught in the Barrens, by an orc named Uzzek near Far Watch. Take the zeppelin from Tirisfal, and come back with a shield arm worth writing on my roster." },
        { id = "h_def", when = { class = "WARRIOR", questDone = TODO_QUEST("Path of Defense") }, text = "Uzzek's had you, I see; you set your feet like a gatekeeper now. Come and learn to taunt and sunder, because a shield nobody's attacking is only a heavy plate." },
      },
      again = {
        { id = "h_again", text = "Something else? Quick, I've a recruit out there holding his shield upside down." },
        { id = "h_again2", text = "Go on, I'm still on shift. I'm always on shift." },
      },
      choices = {
        { text = "A warrior keeps the shield up for the one beside them.", next = "BACK", reply = "Exactly. The shield isn't for you. It's for whoever stands next to you.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Look after your own hide first. The line can manage.", next = "BACK", reply = "Then you'll be standing alone in the line, and not for long.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "What do you think of the Deathguard, Angela?", next = "ac_guard" },
        { text = "So you held a gate here, in life.", next = "gate" },
        { text = "What makes a good warrior?", next = "good" },
        { text = "Why do you look at shields before faces?", next = "shield" },
        { text = "What do you make of Baltus Fowler?", next = "fowler" },
        { text = "I don't carry a shield, Angela.", next = "noshield", when = { class = { "ROGUE", "HUNTER", "MAGE", "WARLOCK", "PRIEST", "DRUID" } } },
        { text = "Train me, Angela.", next = "BUSINESS", when = { class = "WARRIOR" } },
        { text = "Teach me to hold a gate the way you did.", next = "w_hold", when = { class = "WARRIOR", minLevel = 10 } },
        { text = "Women of the watch, fighting the Scourge. Tell me about them.", next = "w_women", when = { class = "WARRIOR", gender = "female" } },
        { text = "I'll go.", next = "END" },
      },
    },
    gate = {
      lines = { { id = "ga_default", text = "When the plague reached the capital, we held the gate for two days against our own neighbours, who'd come back wrong. On the third day the gate held, and I didn't, and I woke up years later on the other side of it." } },
      choices = {
        { text = "That's a hard way to lose a post.", next = "gate_lose" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    gate_lose = {
      lines = { { id = "gl_default", text = "I don't count it lost, because I'm back at it, in a manner of speaking, and the same enemy's on the other side. Few watchmen ever get a second shift." } },
      choices = {
        { text = "Then hold the line this time.", next = "BACK", reply = "This time and every time, as long as I've got the legs for it. Come and stand with me.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Forget the line. Take the fight to them.", next = "BACK", reply = "Then you'll leave the gate open behind you. Fight where you like, but someone has to hold.", fx = { align = { order = -1 } } },
      },
    },
    good = {
      lines = { { id = "go_default", text = "Knowing when to stand and when to step aside, and never confusing the two. Any fool can swing a sword, but it takes a warrior to know which fight is hers." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },

    shield = {
      lines = { { id = "sh_default", text = "Because a shield's a door you carry about with you, and I was a gatekeeper for twelve years. Your face tells me who you are, but your shield tells me whether you'll still be here tomorrow, and that's the bit I need for the roster." } },
      choices = {
        { text = "The roster?", next = "roster" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    roster = {
      lines = { { id = "ro_default", text = "Every recruit I've trained, on the board by the door, with a note beside each name: steady, careless, drops left, that sort of thing. Before I add you, tell me straight, what's your post? What is it you stand in front of?" } },
      choices = {
        { text = "The Horde. Whoever stands beside me.", next = "post_horde", fx = { trait = { brave = 1 }, affinity = 1 } },
        { text = "My own skin, first and last.", next = "post_self", fx = { trait = { stern = 1 } } },
        { text = "I haven't found my post yet.", next = "post_none", fx = { trait = { honest = 1 } } },
      },
    },
    post_horde = {
      lines = { { id = "ph_default", text = "Good answer, and I'll write it down as steady. Mind you keep that shield up on the left, though; everyone drops left when they're tired." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    post_self = {
      lines = { { id = "ps_default", text = "Honest, at least, and you'd be surprised how many on my board started there. A post has a way of finding you once you've stood still long enough." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    post_none = {
      lines = { { id = "pn_default", text = "Then you're unassigned, and I'll leave the space beside your name blank for now. Come back and tell me when you've found something worth standing in front of." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },

    fowler = {
      lines = { { id = "fo_default", text = "Baltus takes blows on his face that belong on his shield, and then he laughs about it, and the recruits think that's the lesson. I like him well enough, but I'd not put him on a gate." } },
      choices = {
        { text = "A good soldier blocks the blow. You're right.", next = "BACK", reply = "Exactly, and you'll live longer than Baltus for knowing it. Keep your shield up.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Fighting's not a drill, Angela. Let him brawl.", next = "BACK", reply = "It isn't, but it's how you survive the fight, and Baltus only laughs because he hasn't lost one yet. He will.", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    w_hold = {
      lines = {
        { id = "wh_default", text = "Defensive stance first, so every blow lands softer, then a taunt to drag whatever's coming toward you, and a sunder to crack its armour while it's busy. After that it's patience, and keeping your eye on the second one, because there's always a second one." },
        { id = "wh_shieldwall", when = { minLevel = 28 }, text = "You've the shield wall by now, or you will soon, and that's your last door when the gate's about to go. Save it for when you'd otherwise drop, and don't waste it on a fight you're winning." },
      },
      choices = {
        { text = "And if the healer behind me is a fool?", next = "w_hold2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w_hold2 = {
      big = true,
      lines = { { id = "wh2_default", text = "Then you hold anyway, because that's the post, and you shout at them afterwards, which is my favourite part. The watch never got to pick who we guarded, and neither will you." } },
      choices = {
        { text = "The post comes first. Always.", next = "BACK", reply = "That's what I'll write next to your name, then: holds.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "If they're careless, they can fend for themselves.", next = "BACK", reply = "Fine, until you're the careless one. I'll write down 'learning'.", fx = { align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w_women = {
      lines = { { id = "ww_default", text = "There were eleven of us on the palace watch when the plague came, and three of us got up again afterwards. One serves the Dark Lady's guard, one went to the Sepulcher, and the third is me, still telling girls like you to keep your left side up." } },
      choices = { { text = "I'll keep it up. Something else.", next = "BACK" } },
    },
    noshield = {
      lines = { { id = "ns_default", text = "Then you're your own door, and a thin one, so you'd better be quick on your feet. Stand behind someone who does carry one, and buy them a drink afterwards; that's how the watch did it." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
  },

  topics = {
    _none = { { id = "tp_none", text = "Never heard of it. Ask someone who reads, and tell them the watch sent you." } },
  },
}

---------------------------------------------------------------------------
-- Christoph Walker: warrior trainer, a quiet veteran of the Second War.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_cwalker", id = TODO_NPC("Christoph Walker"), name = "Christoph Walker", title = "Warrior Trainer",
  bible = "bibles/uc_cwalker.md", role = "trainer", tier = "service",
  communities = { "undercity" }, temper = { "calm", "grim" }, values = { "honest" },
  notices = { "race", "origin" },
  impression = {
    first = "He fought orcs in the Second War and now teaches them swordplay.",
    third = "{name} met Christoph Walker, a warrior trainer in the Undercity who fought the Horde in the Second War.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You again. Good. Ask your question, and I'll give you the long answer this time." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. Ask your question quickly; I've orcs waiting to be taught, and they're better company." },
    { id = "g_default", text = "You've a question, or you'd not be standing there. Ask it." },
    { id = "g_back", when = { metBefore = true }, text = "You again. Sit down; my legs aren't what they were, and they were never much." },
    { id = "g_fowler", when = { timeOfDay = { "dusk", "night" } }, text = "Keep your voice down, if you would. Baltus Fowler's been bellowing since dusk, and I'd like one quiet corner in this quarter." },
  },

  notice = {
    { id = "n_orc", cat = "race", when = { race = "Orc" },
      text = "I fought your people at Hillsbrad, in the Second War. If my shoulder twitches, that's the reason." },
    { id = "n_soldier", cat = "origin", when = { origin = "forsaken_lordaeron_soldier" },
      text = "You stand like one of ours, from the old army. Feet apart, weight back, and waiting for an order that won't come." },
  },

  start = "hello",
  nodes = {
    cw_camps = {
      lines = {
        { id = "cwc_default", narr = "He is quiet for a long moment.", text = "For two years after the war, at a camp in the hills below Durnholde. We were told they were beasts, and for a while they fought like beasts, and then the fight went out of them and they sat in the mud and stared. That was worse." },
      },
      choices = {
        { text = "What was it like, guarding them?", next = "cw_ca_duty" },
        { text = "Did you hear of the orc who escaped Durnholde?", next = "cw_ca_thrall" },
        { text = "The camps kept the peace. Someone had to hold them.", next = "cw_ca_order", fx = { align = { order = 1 } } },
        { text = "Penning a whole people in the mud was never going to last.", next = "cw_ca_chaos", fx = { align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    cw_ca_duty = {
      lines = {
        { id = "cwcd_default", text = "Cold, and dull, and quiet in a way that got into your bones. I learned a few words of their tongue from an old one who carved little wooden wolves, and I've one of them still, on the shelf behind me." },
      },
      choices = {
        { text = "You kept it, through everything?", next = "BACK", reply = "Through the plague and the grave. Wood lasts better than men do.", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    cw_ca_thrall = {
      lines = {
        { id = "cwct_default", text = "The whole of Lordaeron heard of him, the one Blackmoore kept as a pet and lost. He came back for the rest of them, camp by camp, and I was glad I'd been sent home the spring before. Now he's the Warchief, and I'm told he never forgets a face." },
      },
      choices = {
        { text = "Let's hope he's forgotten yours.", next = "BACK", reply = "I was one of hundreds in a grey helm. I'm counting on it." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    cw_ca_order = {
      lines = {
        { id = "cwco_default", text = "They did, for a while, and I won't pretend we had a better answer in those years. But a wall around a people is only a wall until the people decide otherwise, and they decided." },
      },
      choices = {
        { text = "Walls don't hold forever.", next = "BACK", reply = "Nothing does. That's why you keep training." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    cw_ca_chaos = {
      lines = {
        { id = "cwcc_default", text = "No, it wasn't, and a few of us knew it even then, though we said it quietly. The orcs I stand beside now are the sons and daughters of the ones I kept in the mud, and I try to earn the shoulder they give me." },
      },
      choices = {
        { text = "That's an honest thing to say.", next = "BACK", reply = "Honest is all I've got left that's worth giving.", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I'm Christoph Walker. I teach the blade in the War Quarter, and I learned it in Lordaeron's army back when the orcs were the enemy, which is a thing I try not to mention in front of the orcs." },
        { id = "h_flourish", when = { class = "WARRIOR", minLevel = 20 }, text = "You've learned a few tricks since you started, I can see it in how you hold that grip. Unlearn the pretty ones, and keep the rest." },
        { id = "h_deadwar", when = { race = "Scourge", class = "WARRIOR", maxLevel = 19 }, text = "Another of the risen with a blade in hand. Whatever you held in life, a pike or a plough, we'll make a soldier of you, because that's all a soldier ever was." },
        { id = "h_orcwar", when = { race = "Orc", class = "WARRIOR" }, text = "An orc warrior, asking a pikeman of Lordaeron for lessons. Twenty years ago I'd have shown you the point of my pike, and now I'll show you how to hold one, which I suppose is progress." },
        { id = "h_w40", when = { class = "WARRIOR", minLevel = 40 }, text = "Plate, I see, and you've stopped walking like a man carrying a stove. Good, because the knights of my day never learned that, and the wolf riders loved them for it." },
      },
      again = {
        { id = "h_again", text = "Something more? I've time, if not much patience." },
        { id = "h_again2", text = "Go on. Short questions get short answers, and long ones get the same." },
      },
      choices = {
        { text = "An enemy who keeps his word deserves your respect, even an orc.", next = "BACK", reply = "Thrall's orcs kept theirs with us. I didn't expect that, and I respect it.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Trust no orc's oath. Old enemies only wait for their chance.", next = "BACK", reply = "I fought them for years. They've earned more trust than you've given them.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Did you ever guard the orc internment camps?", next = "cw_camps" },
        { text = "So you fought the orcs.", next = "orcs" },
        { text = "What's the first thing you teach?", next = "first" },
        { text = "Why keep a pike on the wall, if you teach the sword?", next = "pike" },
        { text = "What do you make of Baltus Fowler?", next = "fowler" },
        { text = "I marched in Lordaeron's army too.", next = "soldier", when = { origin = "forsaken_lordaeron_soldier" } },
        { text = "Your old enemies were trolls too, weren't they?", next = "troll", when = { race = "Troll" } },
        { text = "Train me, Christoph.", next = "BUSINESS", when = { class = "WARRIOR" } },
        { text = "Should I fight with a great weapon, like your pike?", next = "w_arms", when = { class = "WARRIOR", minLevel = 10 } },
        { text = "A human on Fray Island tests warriors. Do you know him?", next = "w_klannoc", when = { class = "WARRIOR", minLevel = 28 } },
        { text = "Goodbye.", next = "END" },
      },
    },
    orcs = {
      lines = {
        { id = "or_default", text = "At Hillsbrad and at Thoradin's Wall, as a pikeman, and I hated them with my whole heart. Now they're the only people above ground who'll trade with us, and I've learned that hatred keeps less well than salt pork." },
        { id = "or_orc", when = { race = "Orc" }, text = "Your people, yes, at Hillsbrad and at Thoradin's Wall, and I hated them with my whole heart. Now you're the only living folk who'll trade with us, and I've learned that hatred keeps less well than salt pork." },
      },
      choices = {
        { text = "Old enemies can learn to stand together.", next = "BACK", reply = "Learn, aye, slowly and with a great deal of grumbling. I'm still learning myself.", fx = { align = { honor = 1 } } },
        { text = "Alliances of need last only as long as the need.", next = "BACK", reply = "That's what I tell myself when I see an orc in the Trade Quarter. Keep your pike close anyway.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    first = {
      lines = { { id = "fi_default", text = "How to fall, and how to get up again. The dead get up more easily than the living, but they fall just the same, and they may as well learn to do it on purpose." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },

    pike = {
      lines = { { id = "pi_default", text = "Because a pike won the Second War, whatever the knights tell you. Twenty of us in a line with ten feet of ash apiece, and the wolf riders broke on us like water, and not one of us ever spun his weapon round his head to impress a girl." } },
      choices = {
        { text = "You don't think much of flourishes.", next = "pike_flourish" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    pike_flourish = {
      lines = { { id = "pf_default", text = "A flourish is a man telling his enemy where he's about to be, slowly, with his arms. I'll ask you plainly, since I ask all my students: who taught you to fight, and did they teach you to show off?" } },
      choices = {
        { text = "A sergeant who hit me until I stopped showing off.", next = "pike_sergeant", fx = { trait = { stern = 1 }, affinity = 1 } },
        { text = "Nobody. I taught myself, the hard way.", next = "pike_self", fx = { trait = { brave = 1 } } },
        { text = "I like to show off a little, I admit.", next = "pike_show", fx = { trait = { honest = 1 } } },
      },
    },
    pike_sergeant = {
      lines = { { id = "ps_default", text = "Then he did you a kindness, and you'd do well to thank him if he's still above ground. Most of mine aren't, above or below." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    pike_self = {
      lines = { { id = "pk_default", text = "That shows, both the good and the bad of it. You'll have habits I'll need to beat out of you, but you'll also have learned that the ground hurts, and that's a fair start on the lesson." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    pike_show = {
      lines = { { id = "pw_default", text = "At least you're honest about it, which is more than Fowler manages. Show off after the fight, if you must, when there's nobody left to take advantage." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },

    fowler = {
      lines = { { id = "fo_default", text = "Baltus is a good fighter and a terrible soldier, and he laughs at both. He takes hits he ought to step out of, and one day he'll take one he can't laugh off, and I'll be the one who has to say I told him so." } },
      choices = {
        { text = "Let him laugh. The dead need some joy.", next = "BACK", reply = "Joy, is it? He'll find it in a ditch one day. Still, I'll admit he cheers the recruits.", fx = { align = { order = -1 } } },
        { text = "You're right. Discipline keeps soldiers standing.", next = "BACK", reply = "It does, and I'll keep telling him so until one of us drops. Probably him, the fool.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    w_arms = {
      lines = {
        { id = "wa_default", text = "If you've the patience for it, yes. A great weapon hits once where a sword hits twice, so you learn to wait for the opening, overpower the fool who dodged, and finish him with a mortal blow he won't stand up from." },
        { id = "wa_low", when = { maxLevel = 19 }, text = "Later, perhaps. For now learn the sword and shield, because a great weapon in green hands is a long way to swing and a long time to recover, and the Scarlets know it." },
      },
      choices = {
        { text = "One clean blow beats a dozen pretty ones.", next = "BACK", reply = "That's the whole of it, and you said it shorter than I would have.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I'd rather two blades and a storm of blows.", next = "BACK", reply = "Then go and talk to Fowler, and may the Dark Lady help you both.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    w_klannoc = {
      lines = {
        { id = "wk_default", text = "By name only: Klannoc Macleod, a sellsword who keeps a fighting grate off the Barrens coast and tests warriors from both sides of the war. He's living, and human, and he'll look at you the way living men look at us, so beat his challengers anyway." },
        { id = "wk_done", when = { questDone = TODO_QUEST("The Affray") }, text = "You've stood on his grate and walked off it, so you know him better than I do. Did he flinch when you took your helm off? They usually do, the first time." },
      },
      choices = {
        { text = "Let him flinch. I'll win anyway.", next = "BACK", reply = "Good. That's the only answer a dead soldier needs.", fx = { align = { honor = -1 } } },
        { text = "I'll win, and I'll win cleanly, so he remembers it.", next = "BACK", reply = "That's more charitable than I'd be, but it'll do us more good.", fx = { align = { honor = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    soldier = {
      lines = { { id = "so_default", text = "Then you'll remember the drill-yards outside the capital, and the sergeants, and the porridge, which was worse than anything the plague did. Whatever regiment you were, you're in mine now, and I'll expect you to stand like it." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    troll = {
      lines = { { id = "tr_default", text = "The Amani, yes, out of the forests in the north, with axes they could throw farther than I could see. I know your tribe's not theirs, so I'll keep my shoulder still, mostly." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
  },

  topics = {
    _none = { { id = "tp_none", text = "Couldn't tell you. I was a pikeman, not a scholar, and we weren't paid to wonder." } },
  },
}

---------------------------------------------------------------------------
-- Baltus Fowler: warrior trainer, loud and cheerful.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_fowler", id = TODO_NPC("Baltus Fowler"), name = "Baltus Fowler", title = "Warrior Trainer",
  bible = "bibles/uc_fowler.md", role = "trainer", tier = "service",
  communities = { "undercity" }, temper = { "loud", "cheerful" }, values = { "brave" },
  notices = { "class", "gear" },
  impression = {
    first = "Every dent in his shield has a name and a story.",
    third = "{name} met Baltus Fowler, a boisterous warrior trainer in the Undercity.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ha! You came back! Come here, my friend, and let's see if you've learned to duck yet." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. I'll not punch you today, since I'm not sure I could stop at one." },
    { id = "g_default", text = "Ha! Another one! Come here and let's see if you can take a punch, since I stopped feeling mine the day I died." },
    { id = "g_back", when = { metBefore = true }, text = "There you are! I was telling the lads about you just yesterday, though I may have exaggerated." },
    { id = "g_battered", when = { durability = { max = 0.3 } }, text = "Ha! Look at the state of you, mate! Somebody hit you properly, and I want to hear every word of it." },
  },

  notice = {
    { id = "n_tauren", cat = "class", when = { race = "Tauren", class = "WARRIOR" },
      text = "Light's mercy, look at the size of you! You could carry me home under one arm, and some nights I'd let you." },
    { id = "n_dents", cat = "gear", when = { class = "WARRIOR", durability = { max = 0.5 } },
      text = "Now that's a shield that's seen some love! Every one of those dents ought to have a name, mate, and I'd be glad to help you pick them." },
  },

  start = "hello",
  nodes = {
    bf_fairs = {
      lines = {
        { id = "bff_default", narr = "He throws his head back and laughs.", text = "I fought at fairs, mate! Every harvest fair from Brill to Stratholme, a copper a go and a silver if you put me down, and I never paid out more than twice a season. I've the cauliflower ears to prove it, though they've gone a bit greener since." },
      },
      choices = {
        { text = "Who were the two who put you down?", next = "bf_fa_two" },
        { text = "Did the fairs pay well?", next = "bf_fa_pay" },
        { text = "Prize fighting is honest work. You earned every coin.", next = "bf_fa_honest", fx = { align = { honor = 1 } } },
        { text = "A clever fighter takes a dive when the odds pay better.", next = "bf_fa_dive", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    bf_fa_two = {
      lines = {
        { id = "bfft_default", text = "A blacksmith's wife from Stratholme with arms like hams, and a quiet monk from Tyr's Hand who kept apologising the whole time he was flattening me. I paid them both gladly, mate, because they'd earned it." },
      },
      choices = {
        { text = "I'd have paid to see that.", next = "BACK", reply = "Everyone did! That was the trouble.", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    bf_fa_pay = {
      lines = {
        { id = "bffp_default", text = "Not a bit, but there was ale and pies and a whole village shouting my name, and what more does a man need? I can't eat the pies now, mind, which is the one real tragedy of being dead." },
      },
      choices = {
        { text = "It sounds like a good life.", next = "BACK", reply = "It was, mate, and so's this one, mostly." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    bf_fa_honest = {
      lines = {
        { id = "bffh_default", text = "Every coin and every bruise! You stood in the ring and they hit you, and you hit them back, and nobody lied about any of it. That's why I like warriors, mate; it's the most honest trade there is." },
      },
      choices = {
        { text = "To honest bruises, then.", next = "BACK", reply = "Ha! To honest bruises, and plenty of them!", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    bf_fa_dive = {
      lines = {
        { id = "bffd_default", text = "A fellow offered me five silver to go down at Andorhal once, and I knocked him into the pie stall instead. I'm not saying you're wrong, mate, I'm saying I'd never have looked myself in the eye again." },
      },
      choices = {
        { text = "That was five silver lost, Baltus.", next = "BACK", reply = "Five silver for a clear conscience? I'd make the same trade twice!" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Baltus Fowler! I teach warriors to hit things, and I'm very good at it, because I've been hit by everything in Lordaeron and some of it twice." },
        { id = "h_caster", when = { class = { "MAGE", "PRIEST", "WARLOCK" } }, text = "A spellcaster, in the War Quarter? You're braver than you look, or lost, and either way, welcome!" },
        { id = "h_deadwar", when = { race = "Scourge", class = "WARRIOR" }, text = "One of us, with a sword! Come here, mate, and let's find out what you can take, because the best thing about being dead is that a bruise is just a colour now." },
        { id = "h_orcwar", when = { race = "Orc", class = "WARRIOR" }, text = "An orc! I've wanted to trade blows with one of you since the day I woke up, mate, and I'm told you lot laugh when you fight too." },
        { id = "h_trollwar", when = { race = "Troll", class = "WARRIOR" }, text = "A troll warrior, grinning at me! At last, somebody in this quarter who knows a fight's supposed to be fun." },
        { id = "h_w30", when = { class = "WARRIOR", minLevel = 30 }, text = "Thirty, mate, and that's berserker age! If you haven't been out to Fray Island to make Klannoc's lads cry, what are you waiting for?" },
        { id = "h_whirl", when = { class = "WARRIOR", questDone = TODO_QUEST("Whirlwind Weapon") }, text = "Is that a whirlwind weapon on your back? Let me hold it, mate, just for a moment, I promise I won't run off with it." },
      },
      again = {
        { id = "h_again", text = "More questions? Ask away; I love a chat between bruises, even if mine don't fade any more." },
        { id = "h_again2", text = "Ha! Still here? Good, you're tougher than the last one, mate, and he only lasted a minute." },
      },
      choices = {
        { text = "A fair fight is the only kind worth winning.", next = "BACK", reply = "Ha! Aye, and every dent in this shield was earned fairly.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Kick a man when he's down. That's how you stay standing.", next = "BACK", reply = "You'll stand, I'm sure, but nobody will stand beside you.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "What did you do before the plague, Baltus?", next = "bf_fairs" },
        { text = "You look like you've taken some hard hits.", next = "worst" },
        { text = "Why are you so cheerful?", next = "cheer" },
        { text = "Why does every dent in your shield have a name?", next = "dents" },
        { text = "What does Christoph Walker think of you?", next = "walker" },
        { text = "I'd rather not get hit at all, Baltus.", next = "dodge", when = { class = { "ROGUE", "HUNTER" } } },
        { text = "Train me, Baltus.", next = "BUSINESS", when = { class = "WARRIOR" } },
        { text = "How do I get angrier in a fight?", next = "w_rage", when = { class = "WARRIOR" } },
        { text = "Where does a warrior find a whirlwind weapon, Baltus?", next = "w_storm", when = { class = "WARRIOR", minLevel = 28 } },
        { text = "I'm at the top of my craft. Where's a real fight?", next = "w_sixty", when = { class = "WARRIOR", minLevel = 58 } },
        { text = "Farewell, Baltus.", next = "END" },
      },
    },
    worst = {
      lines = { { id = "wo_default", text = "An abomination outside Brill, the first winter after we woke up, swinging a meat hook the size of a door. I took it on the shield and flew twenty feet into a pumpkin patch, and I laughed so hard I couldn't get up." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    cheer = {
      lines = { { id = "ch_default", text = "Because I was dead, mate, properly dead, and now I'm not, and I can still swing a sword! Everybody down here's so gloomy about it, and I can't see why." } },
      choices = {
        { text = "You're right. Every day is a gift.", next = "BACK", reply = "It is, mate, and nobody down here sees it! Come and swing a sword with me, and you'll see what I mean.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Some of us remember what we lost, Baltus.", next = "BACK", reply = "I do too, mate, I just remember it differently. Grief can sit in the corner while I train.", fx = { align = { light = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },

    dents = {
      lines = { { id = "dn_default", text = "Because they earned it, mate! That big one's Old Pumpkin, from the abomination, that little one's Gerald, from a Scarlet with a hammer, and the one on the rim is Walker, because he hit me in practice and I've never let him forget it." } },
      choices = {
        { text = "Does yours have a name for me yet?", next = "dents_you" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    dents_you = {
      lines = { { id = "dy_default", text = "Not yet, but it could, if you hit hard enough! Here, I ask everyone this, so don't be shy: what's the hardest you've ever been hit?" } },
      choices = {
        { text = "An ogre once threw me across a river.", next = "dents_brag", fx = { trait = { brave = 1 }, affinity = 1 } },
        { text = "Truthfully? I try very hard not to get hit.", next = "dents_honest", fx = { trait = { cautious = 1 } } },
        { text = "Nothing's hit me hard enough yet.", next = "dents_proud", fx = { trait = { proud = 1 } } },
      },
    },
    dents_brag = {
      lines = { { id = "db_default", text = "Across a river! Ha! Did you land in the water or on the far bank? No, don't tell me, I'll decide for myself, and the lads will hear the better version tonight." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    dents_honest = {
      lines = { { id = "dh_default", text = "Ha! You'd get on with Walker, then, he's been telling me the same for years. It's sound advice, mate, and I'll never take it." } },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    dents_proud = {
      lines = { { id = "dp_default", text = "Oh, I like you! That's the sort of thing a person says just before something very large proves them wrong, and I'd pay good silver to be there when it does." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },

    walker = {
      lines = { { id = "wa_default", text = "That I'm a terrible soldier, and he's right, and I love the miserable old pikeman for saying it! He hasn't smiled since the Second War, but I'm working on him, and I reckon I'll crack him by midsummer." } },
      choices = {
        { text = "Leave him be. Some men have earned their silence.", next = "BACK", reply = "He's earned it, aye, but he's got plenty to spare. I'll leave him a little and take the rest.", fx = { align = { order = 1 } } },
        { text = "Keep at him. Everyone needs a laugh.", next = "BACK", reply = "That's the spirit! Come and help me crack him; two of us might do it by spring.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w_rage = {
      lines = {
        { id = "wr_default", text = "You get hit, mate! Rage comes from hitting and being hit, so a warrior who stays out of the fight is a warrior with nothing in the tank. Then you spend it, on a heroic strike or a cleave or whatever's handy, and get hit again." },
        { id = "wr_dead", when = { race = "Scourge" }, text = "That's the trouble with us dead lot: we don't feel the hits, so we forget to get angry about them. Shout at them, mate, curse their mothers, and the rage comes anyway, I promise you." },
      },
      choices = {
        { text = "So the more I'm hit, the stronger I get?", next = "w_rage2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    w_rage2 = {
      big = true,
      lines = { { id = "wr2_default", text = "Up to a point, and then you fall over, which Walker would tell you is the point, ha! Bloodrage when you're short, berserker rage when you're scared, and a fury that eats its own tail, and that's the whole secret of me." } },
      choices = {
        { text = "Then let the rage carry me.", next = "BACK", reply = "Ha! That's the spirit! Walker will hate you, and I love you for it.", fx = { align = { order = -1 } } },
        { text = "Rage is fine, but I'll keep my head.", next = "BACK", reply = "Fine, fine, you sound like Angela. Keep your head, then, but lose it now and then for me.", fx = { align = { order = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    w_storm = {
      lines = {
        { id = "ws_default", text = "There's a troll up in the Alterac hills, mate, at Chillwind Point, who makes weapons out of a wind lord's heart if you're daft enough to fight the wind lord! Win Klannoc's affray on Fray Island first, and he'll send you up there." },
      },
      choices = {
        { text = "Fighting a wind lord for an axe sounds mad.", next = "BACK", reply = "Mad, aye, and wonderful! I'd go myself if Walker didn't hide my boots.", fx = { align = { light = 1 } } },
        { text = "If it makes a better axe, I'll fight anything.", next = "BACK", reply = "That's my kind of answer! Bring it back and let me hold it.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w_sixty = {
      lines = { { id = "w60_default", text = "Stratholme, mate, where the Scourge sits in the old city and the Scarlets hold the other half, so you get both kinds of bastard in one day! Or Scholomance, if you fancy necromancers, but I like a place where I can get thrown into things." } },
      choices = { { text = "I'll go and get thrown into things. Something else.", next = "BACK" } },
    },
    dodge = {
      lines = { { id = "do_default", text = "Not get hit? Where's the fun in that, mate? All right, all right, you lot dance about at the back and let the rest of us do the bleeding, and I suppose somebody has to." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
  },

  topics = {
    _none = { { id = "tp_none", text = "No idea! But if you find out, come and tell me, and we'll drink to it, or I'll drink and you can watch it run out of me." } },
  },
}
