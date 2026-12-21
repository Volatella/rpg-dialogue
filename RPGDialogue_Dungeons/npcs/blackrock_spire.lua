-- Blackrock Spire: the orc and dragon fortress above the Depths. Vaelan, a bronze-touched spirit
-- in Lower Blackrock Spire, guides the hunt for the Seal of Ascension, and Finkle Einhorn crawls
-- out of the Beast he was swallowed by.
-- Voices: bibles/dg_vaelan.md, bibles/dg_finkle.md
local P = RPGDialogueAPI:Pack("rpgd.dungeons")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Vaelan: the mysterious figure who sets heroes on the Seal of Ascension.
---------------------------------------------------------------------------
P:NPC {
  key = "dg_vaelan", id = TODO_NPC("Vaelan"), name = "Vaelan",
  bible = "bibles/dg_vaelan.md", role = "questgiver", tier = "quest",
  temper = { "cryptic", "urgent" }, values = { "wise", "vengeful" },
  notices = { "class", "level" },
  impression = {
    first = "A stranger in the Spire who knows far more about its masters than he says.",
    third = "{name} met Vaelan in the halls of Lower Blackrock Spire.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return, and you have proven yourself useful, mortal. That is more than I can say for most who come here." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You return. Do not waste my time, mortal, for the Spire's lords will not wait for either of us." },
    { id = "g_default", text = "You walk these halls as if you belong here, mortal. You do not, and neither do I, so let us be useful to each other." },
    { id = "g_seal", when = { questActive = TODO_QUEST("Seal of Ascension") }, text = "Have you the gemstones of the Spire's lords? Each one brings the seal closer, and the seal brings you to the throne of a dragon." },
  },

  notice = {
    { id = "n_mage", cat = "class", when = { class = "MAGE" },
      text = "You carry arcane on you like a cloak. Good, because what waits above is older magic than any your tutors taught." },
  },

  start = "hello",
  nodes = {
    x6_trust = {
      lines = {
        { id = "x6_trust_l0", text = "Trust is too generous a word, mortal. I have watched you cut your way through halls that would have stopped a hundred others, and I need hands that can do what mine, at present, cannot." },
      },
      choices = {
        { text = "And what if I fail you?", next = "x6_trust2" },
        { text = "Hands for hire. I've been called worse.", next = "BACK", reply = "Worse, and truer, I expect. Fail me, and you will die here, and I will wait for the next pair of hands." },
      },
    },
    x6_trust2 = {
      lines = {
        { id = "x6_trust2_l0", text = "You will die here, as many have, and I will wait for the next pair of hands, as I have waited before. I do not say it to be cruel. I have learned patience in a way you would not wish to learn it." },
      },
      choices = {
        { text = "Then I'll try not to fail.", next = "BACK" },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    x6_halls = {
      lines = {
        { id = "x6_halls_l0", text = "The Dark Iron dwarves, long ago, before their sorcerer-king's folly brought fire down on this mountain. Then the orcs of the Blackrock clan came out of the Dark Portal's wars and made it their fortress under Blackhand, and now his son keeps the lower halls for Nefarian." },
      },
      choices = {
        { text = "So the orcs serve where they once ruled.", next = "x6_halls2" },
        { text = "Three masters for one mountain.", next = "x6_halls2" },
      },
    },
    x6_halls2 = {
      lines = {
        { id = "x6_halls2_l0", text = "And each believed it would be the last. The dwarves are below, in their burning city; the orcs are here, wearing the dragon's leash and calling it a crown. Remember that, when you think yourself the mountain's master after you have cleared a hall." },
      },
      choices = {
        { text = "I'll not mistake a cleared hall for victory.", next = "BACK" },
        { text = "Can we turn to something else, Vaelan?", next = "BACK" },
      },
    },
    w8_move = {
      lines = { { id = "w8_move_a", text = "Carefully, mortal, and as something smaller than I am, and never in the same hall twice in a day. The orcs see only another stranger, and the dragonspawn do not look at strangers at all." } },
      choices = {
        { text = "Something smaller than you are?", next = "w8_move2" },
        { text = "You could teach me that trick.", next = "BACK", reply = "No, mortal, and do not ask what I am beneath it. Be useful to me, and in time you may learn more of who I am." },
        { text = "Let's speak of something else, Vaelan.", next = "BACK" },
      },
    },
    w8_move2 = {
      lines = { { id = "w8_move2_a", text = "You ask the question I told you not to ask, and I will give you the same answer. Be useful to me, and in time you may learn more of who I am, though I hope for both our sakes that you never need to." } },
      choices = {
        { text = "Then I'll be useful.", next = "BACK" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am called Vaelan, and that is all my name will tell you. The black dragonflight rules this mountain through orcs and trolls and ogres, and I would see its hold broken." },
      },
      again = {
        { id = "h_again", text = "The Spire does not sleep, mortal, so be swift." },
        { id = "h_again2", text = "Do not ask who I am, and I will answer the rest." },
      },
      choices = {
        { text = "Who rules the upper Spire?", next = "drakkisath" },
        { text = "What is the Seal of Ascension?", next = "seal" },
        { text = "You're no ordinary traveller.", next = "who" },
        { text = "The orcs here once followed Blackhand. Now they serve dragons.", next = "orcs", when = { race = "Orc" } },
        { text = "I sense old magic about you, Vaelan.", next = "sense", when = { class = { "MAGE", "PRIEST", "DRUID" } } },
        { text = "What do you need from me?", next = "BUSINESS" },
        { text = "What did the black flight do to yours?", next = "ywrong" },
        { text = "How do you move through the Spire unseen?", next = "w8_move" },
        { text = "What makes you trust a mortal like me?", next = "x6_trust" },
        { text = "Who carved these halls, before the dragons came?", next = "x6_halls" },
        { text = "I'll be on my way.", next = "END" },
      },
    },
    drakkisath = {
      lines = { { id = "d_default", text = "General Drakkisath, a black dragonspawn who commands Nefarian's legions in the Spire. Below him sits Rend Blackhand, who calls himself warchief, and below Rend a whole Horde that has forgotten its name." } },
      choices = {
        { text = "Who is Nefarian?", next = "nefarian" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    nefarian = {
      lines = { { id = "n_default", text = "The son of Deathwing, master of the black flight, who wears a mortal face and calls himself Lord Victor Nefarius. His lair lies at the very top of the mountain, and his sister keeps a lair of her own in the marshes of Dustwallow." } },
      choices = {
        { text = "Then the whole flight must be destroyed.", next = "BACK", reply = "Destroyed, aye, though dragons are harder to end than orcs. Start with the general and climb.", fx = { align = { order = 1 }, learn = { "nefarian" } } },
        { text = "I care about the gold, not the dragons.", next = "BACK", reply = "Gold will carry you up the stairs as well as any oath. The Spire is generous to those who survive it.", fx = { align = { order = -1 }, learn = { "nefarian" } } },
        { text = "Let me ask you about something else.", next = "BACK", fx = { learn = { "nefarian" } } },
      },
    },
    seal = {
      lines = { { id = "s_default", text = "A key forged from the gemstones of the Spire's lords and tempered in the blood of a black dragon. With it, the gates of Drakkisath's hall will open to you, and nothing else will open them." } },
      choices = {
        { text = "Which lords carry the gemstones?", next = "gems" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    gems = {
      lines = { { id = "gm_default", text = "The generals of the lower halls, Highlord Omokk, War Master Voone and Overlord Wyrmthalak among them, each keeping one as a mark of rank. They do not know what they carry, which is the only mercy in this business." } },
      choices = {
        { text = "And the dragon's blood?", next = "blood" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    blood = {
      lines = { { id = "bl_default", text = "When you hold the unforged seal, take it to the ledge above the Spire where a black drake roosts, and let its blood do the rest. It will not give it willingly, and you should not ask it to." } },
      choices = {
        { text = "Then the drake dies. It has earned it.", next = "BACK", reply = "Many times over. Do not hesitate when the moment comes.", fx = { align = { light = -1 } } },
        { text = "I take no joy in killing even a dragon.", next = "BACK", reply = "Good. Keep that, mortal. It is rarer up here than gold.", fx = { align = { light = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    orcs = {
      lines = { { id = "or_default", text = "So they do, and it should shame you more than it angers you. Rend calls himself warchief, but every order he gives comes down from Nefarian's table, and his warriors die guarding a dragon's hoard." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    sense = {
      lines = { { id = "se_default", text = "Then sense it quietly, and say nothing of it in these halls. The black flight has ears in every stone of this mountain, and I am not ready to be found." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    who = {
      lines = { { id = "w_default", text = "No, I am not, and it is better for both of us that you do not learn more today. Let it be enough that the black flight has wronged mine, and I have a long memory." } },
      choices = {
        { text = "I'll trust you, for now.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ywrong = {
      narr = "Something old and hot moves behind his mortal eyes, then is gone.",
      lines = {
        { id = "ywr_default", text = "They took what was not theirs, mortal, eggs and lives both, and used them in a forge of flesh beneath this mountain. I will not say more, for the stones listen. I will say only that I have waited a long time for mortals strong enough to climb." },
        { id = "ywr_priest", when = { class = "PRIEST" }, text = "They took eggs and lives, priest, and used them in a forge of flesh. You feel the grief on me, I think. Do not name what you sense. I have waited a long time for mortals strong enough to climb." },
      },
      choices = {
        { text = "Then I'll climb for you.", next = "BACK", reply = "Not for me. For yourselves, and for all who live beneath this sky.", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },

  topics = {
    rend = { { id = "yt_rend", text = "Rend Blackhand calls himself warchief, and wears his father's name like a borrowed cloak." } },
    drakkisath = { { id = "yt_drakk", text = "General Drakkisath holds the upper Spire for his master. He is strong, but he is not the strongest thing up there." } },
    blackrock = { { id = "yt_br", text = "This mountain has more masters than it has floors, and every one of them answers to fire or to a dragon." } },
    seal = { { id = "yt_seal", text = "The Seal of Ascension opens Drakkisath's hall. Gather the lords' gemstones, and do not lose them." } },
    nefarian = { { id = "yt_nef", text = "Lord Victor Nefarius, they call him at his table. Do not be fooled by the mortal face." } },
    _none = { { id = "tp_none", text = "That is no concern of the Spire, and so no concern of mine." } },
  },
}

---------------------------------------------------------------------------
-- Finkle Einhorn: a skinner swallowed by the Beast, freed when it is skinned.
---------------------------------------------------------------------------
P:NPC {
  key = "dg_finkle", id = TODO_NPC("Finkle Einhorn"), name = "Finkle Einhorn",
  bible = "bibles/dg_finkle.md", role = "trainer", tier = "quest",
  temper = { "giddy", "rattled" }, values = { "grateful", "practical" },
  notices = { "craft", "class" },
  impression = {
    first = "A man who has just crawled out of a monster's belly and is delighted about it.",
    third = "{name} freed Finkle Einhorn from the belly of the Beast in Upper Blackrock Spire.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "My rescuer, back again! I've washed my hair six times since, and I'm still finding Beast in it, but I'm ever so glad to see you." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ah, my rescuer. I'm grateful, truly, but I've had a very trying time and I'd rather not be crowded." },
    { id = "g_default", text = "Air! Glorious, smoky, dragon-tainted air! You've no idea how good this mountain smells after the inside of that thing." },
    { id = "g_back", when = { metBefore = true }, text = "My rescuer again! I'm still picking bits of Beast out of my hair, but I'm ever so grateful." },
  },

  notice = {
    { id = "n_skin", cat = "craft", when = { profession = { "Skinning", "Leatherworking" } },
      text = "You skinned it! A fellow professional, and a fine clean cut too, which is the only reason I'm still in one piece." },
    { id = "n_hunter", cat = "class", when = { class = "HUNTER" },
      text = "A hunter, and with a beast at heel, I see. Keep your pet well clear of that carcass, because it hasn't stopped twitching." },
  },

  start = "hello",
  nodes = {
    x6_stomach = {
      lines = {
        { id = "x6_stomach_l0", text = "Oh, a treasure trove, my friend! Three orc helmets, a ring I suspect belonged to an ogre's finger, the better part of a saddle, and a boot with a foot still in it that I very politely didn't introduce myself to." },
      },
      choices = {
        { text = "Did you keep the ring?", next = "x6_stomach2" },
        { text = "What became of the saddle?", next = "x6_stomach2" },
      },
    },
    x6_stomach2 = {
      lines = {
        { id = "x6_stomach2_l0", text = "I did, because a man who's been swallowed is owed a souvenir, and the saddle I used as a pillow for the better part of a week. You'd be amazed what you can get used to when the alternative is being dissolved." },
      },
      choices = {
        { text = "I'd rather not find out.", next = "BACK" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    x6_tale = {
      lines = {
        { id = "x6_tale_l0", text = "The truth, of course, with improvements. The Beast will be twice the size, the orcs it ate will be three times as many, and I'll have fought my way out with a skinning knife instead of waiting politely for you to cut me free." },
      },
      choices = {
        { text = "That's not quite how it went.", next = "x6_tale2", fx = { trait = { honest = 1 } } },
        { text = "Make me twice as heroic, then.", next = "x6_tale2", fx = { trait = { witty = 1 } } },
      },
    },
    x6_tale2 = {
      lines = {
        { id = "x6_tale2_l0", text = "Fair, fair, you'll be in it too, and I'll make you very tall. Every skinner in the Eastern Kingdoms will hear how Finkle Einhorn went into the Beast and came out again, and if a few details drift in the telling, well, that's what taverns are for." },
      },
      choices = {
        { text = "Tell it well, Finkle.", next = "BACK" },
      },
    },
    w8_hide = {
      lines = { { id = "w8_hide_a", text = "None, my friend, none for at least a month, because the very smell of leather now makes me think of being digested. I'll sit by a window and look at the sky and eat something that hasn't been inside a Beast." } },
      choices = {
        { text = "And after the month?", next = "w8_hide2" },
        { text = "You'll be back at it in a week.", next = "w8_hide2" },
        { text = "I skin too. Any advice for big game?", next = "w8_hide2_g", when = { profession = "Skinning" } },
        { text = "I had something else on my mind, Finkle.", next = "BACK" },
      },
    },
    w8_hide2 = {
      lines = {
        { id = "w8_hide2_a", text = "After the month, I'll be back in the mountains looking for something even bigger, because I'm a fool and I know it. A skinner who's been swallowed once has very little left to fear, which is either wisdom or madness." },
      },
      choices = {
        { text = "Wisdom or madness. I'll call it both.", next = "BACK" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w8_hide2_g = {
      lines = {
        { id = "w8_hide2_sk", when = { profession = "Skinning" }, text = "Make sure it's dead, my friend, properly dead, not mostly dead and sleeping off its supper. Cut from the belly up, never the back down, and if it hiccups, run." },
      },
      choices = {
        { text = "Wisdom or madness. I'll call it both.", next = "BACK" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_default", key = true, text = "Finkle Einhorn, at your service, and I do mean at your service after what you've done for me. I came up here to skin the Beast and the Beast swallowed me whole instead, which is a hazard of the trade nobody warns you about." },
      },
      again = {
        { id = "h_again", text = "Now, how can I help my hero?" },
        { id = "h_again2", text = "I'm in a generous mood today, so try me." },
      },
      choices = {
        { text = "What were you doing in Blackrock Spire, anyway?", next = "fk_why" },
        { text = "How long were you in there?", next = "inside" },
        { text = "Is the Beast worth the danger of hunting it?", next = "why" },
        { text = "You smell absolutely dreadful.", next = "smell" },
        { text = "What exactly is the Beast, anyway?", next = "beast" },
        { text = "A hunter knows when prey's too big to take.", next = "hunter", when = { class = "HUNTER" } },
        { text = "Can you teach me something?", next = "BUSINESS", when = { profession = { "Skinning", "Leatherworking" } } },
        { text = "What's the first hide you'll work when you get home?", next = "w8_hide" },
        { text = "What else did you find in the Beast's stomach?", next = "x6_stomach" },
        { text = "What will you tell people back home?", next = "x6_tale" },
        { text = "Glad you're alive. Farewell.", next = "END" },
      },
    },
    fk_why = {
      lines = {
        { id = "fkw_default", narr = "He brushes something unpleasant off his sleeve and sighs dramatically.", text = "Research! Rumour said the Beast had the toughest hide in all of Azeroth. A skinner hears that and simply has to see for himself. I saw. Very closely. From the inside. I'd like it noted that the rumour was entirely correct." },
      },
      choices = {
        { text = "Was it worth it?", next = "fk_wh_worth" },
        { text = "How long were you in there?", next = "fk_wh_long" },
        { text = "Some things are better studied from a distance.", next = "fk_wh_distance", fx = { align = { order = 1 } } },
        { text = "Ha! Curiosity is worth a little danger.", next = "fk_wh_curious", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    fk_wh_worth = {
      lines = {
        { id = "fkww_default", text = "Ask me after I've had a bath. A real one, with soap. But yes, probably. I've learned more about that hide from the inside than any skinner ever will from the outside. I'll teach you, if you've the stomach for it. Pun very much intended." },
      },
      choices = {
        { text = "I'll take that lesson.", next = "BACK", reply = "Splendid! Bring a strong knife and a weaker sense of smell.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    fk_wh_long = {
      lines = {
        { id = "fkwl_default", text = "I counted by meals. The Beast had eleven while I was in there, and I was very nearly the twelfth. I kept myself sane by cataloguing everything I found. Three helmets, a saddle, and one very surprised dwarf, who sadly did not last." },
      },
      choices = {
        { text = "That's grim, Finkle.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    fk_wh_distance = {
      lines = {
        { id = "fkwd_default", narr = "He nods emphatically.", text = "Words of wisdom! I shall have them carved above my workbench. Possibly on a plaque made from the Beast's own hide. Too soon? Too soon." },
      },
      choices = {
        { text = "Maybe a little.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    fk_wh_curious = {
      lines = {
        { id = "fkwc_default", text = "I always say that! Well, said. Before. I'm reconsidering a few of my sayings. But not that one, not really. A gnome who stops being curious is just a short person." },
      },
      choices = {
        { text = "Wise words.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    inside = {
      lines = { { id = "i_default", text = "Days, I think, though it's hard to keep count in a stomach. I lived on what it ate, which was mostly orcs, and I'll never look at a stew the same way again." } },
      choices = {
        { text = "How did you not get digested?", next = "inside_how" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    inside_how = {
      lines = { { id = "ih_default", text = "Good leathers, my friend, and a lifetime of working with hides told me just how to wrap myself in them. The acid ate my boots and half my pack, but the jerkin held, and I'll swear by that tanner till my dying day." } },
      choices = {
        { text = "That's a fine advertisement for your craft.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    beast = {
      lines = { { id = "be_default", text = "Some great core hound or worse that the dragons dragged up and bred with fire and spite. It hasn't got a proper name, so the orcs just call it the Beast, and frankly that suits it." } },
      choices = {
        { text = "And you still want its hide?", next = "beast_hide" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    beast_hide = {
      lines = { { id = "bh_default", text = "Every skinner alive would want it, and now that you've brought it down, I can teach you to work hides like it. Call it payment for the rescue, and a professional courtesy." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    hunter = {
      lines = { { id = "hu_default", text = "Ha! Spoken like someone who's never been swallowed. You're right, of course, and I'll admit I'd have been wiser bringing a hunter and a pet along instead of just my knives." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    why = {
      lines = { { id = "w_default", text = "Have you seen what the dragons breed up here? Things no skinner has ever touched. A hide like that comes along once in a lifetime, and I meant to be the one who took it." } },
      choices = {
        { text = "Greed nearly got you killed.", next = "greed" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    greed = {
      lines = { { id = "greed_default", text = "Greed, ambition, call it what you like. Nearly being digested does give a man time to reconsider his career, though I suspect I'll be back at it within the week." } },
      choices = {
        { text = "A craftsman should chase the impossible.", next = "BACK", reply = "Exactly what I told myself on the way in! Then again, I'd thank you not to say it too loudly near any more beasts.", fx = { align = { order = -1 } } },
        { text = "Know your limits and you'll live longer.", next = "BACK", reply = "Sensible, and probably right. I'll go for smaller game for a while, maybe something that doesn't eat skinners.", fx = { align = { order = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    smell = {
      lines = { { id = "s_default", text = "I imagine I do, and I'd blush if there were any colour left in me. Give me a hot bath in a proper inn and I'll be good as new, more or less." } },
      choices = {
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    _none = { { id = "tp_none", text = "Honestly, I've been inside a monster. Ask me about hides or stomachs, not that." } },
  },
}

-- Bijou
P:NPC {
  key = "dg_bijou", id = TODO_NPC("Bijou"), name = "Bijou",
  race = "Goblin", gender = "female", bible = "bibles/blackrock_spire.md", role = "questgiver", tier = "quest",
  communities = {}, temper = { "quick", "wary" }, values = { "profit", "survival" },
  notices = { "class", "craft" },
  impression = {
    first = "She can make two sales from one set of notes.",
    third = "{name} met Bijou, a goblin selling information deep inside Blackrock Spire.",
  },
  greetings = {
    { id = "g_default", text = "Down here, pal! Keep your head low and your purse handy." },
    { id = "g_back", when = { metBefore = true }, text = "You made it back in one piece. I'm gonna have to revise my estimate of the odds." },
    { id = "g_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "There's my favourite business partner. I was just figuring your share of the expenses." },
  },
  notice = {
    { id = "n_class", cat = "class", when = { class = "ROGUE" }, text = "A rogue! If you spot any wire across the floor, do me a favour and point it out before we get to it." },
    { id = "n_craft", cat = "craft", when = { profession = "Engineering" }, text = "You know tripwires, right? Remind me to describe one to you when my hands stop shaking." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "hello_default", text = "I spent all night counting Blackrock troops, and now the figures are sitting in a pack on the wrong side of a whole lot of angry orcs. How much of a hurry are you in?" },
        { id = "hello_find", when = { questActive = TODO_QUEST("Operative Bijou") }, tags = { "news" }, text = "Lexlort sent you? Good, then we can put this whole conversation down as time spent on official business." },
        { id = "hello_gear", when = { questActive = TODO_QUEST("Bijou's Belongings") }, tags = { "news" }, text = "Keep an eye out for my recon gear. If the notes are still in there I can get a report out of this mountain and maybe even get paid." },
        { id = "hello_report", when = { questActive = TODO_QUEST("Bijou's Reconnaissance Report") }, tags = { "news" }, text = "Get that report back to Lexlort in Kargath. If he asks about the spider eggs, you never met a goblin named Kibler." },
        { id = "hello_maxwell", when = { questActive = TODO_QUEST("Message to Maxwell") }, tags = { "news" }, text = "Maxwell's at Morgan's Vigil in the Burning Steppes. Tell him I put the dangerous bits up front in case he's a busy man." },
      },
      again = {
        { id = "h_again1", text = "Keep talking while I total this column." },
        { id = "h_again2", text = "I'm listening, pal. The scratching is just my pencil." },
      },
      choices = {
        { text = "How did you lose the pack?", next = "wire" },
        { text = "Who pays for a head count down here?", next = "price" },
        { text = "Are those spider eggs part of the job?", next = "eggs" },
        { text = "Lexlort won't like a second buyer.", next = "lex", when = { faction = "Horde" } },
        { text = "What makes you think the Alliance would buy it?", next = "maxwell", when = { faction = "Alliance" } },
        { text = "I'll keep my head down.", next = "END" },
      },
    },
    wire = {
      lines = { { id = "wire_default", text = "I stepped over one tripwire in Firebrand territory and caught the next one with my pack. By the time I got the straps off, everybody in the place was awake." } },
      choices = {
        { text = "You left the notes to save your skin.", next = "straps" },
        { text = "I'll watch for the second wire.", next = "BACK" },
      },
    },
    straps = {
      lines = { { id = "straps_default", text = "Sure did. You ever try collecting on a contract when you're dead? The fine print gets real unfriendly." } },
      choices = {
        { text = "I'll take your word for it.", next = "BACK" },
      },
    },
    price = {
      big = true,
      lines = { { id = "price_default", text = "Kargath paid for the first copy. The Blackrocks are a problem on both sides of the mountain, so there's a market for a second. You think that's dishonest?" } },
      choices = {
        { text = "They paid for your work. Give them the only copy.", next = "BACK", reply = "That's a mighty expensive conscience you've got there. Does it cover ink?", fx = { align = { honor = 1 } } },
        { text = "Sell the copy. Both armies need to know.", next = "BACK", reply = "Now you're talking, pal. Two customers and twice the trouble for the Blackrocks.", fx = { align = { honor = -1 } } },
        { text = "I'd have to read the contract.", next = "BACK" },
      },
    },
    eggs = {
      lines = { { id = "eggs_default", text = "Kibler at Flame Crest has a buyer's interest in spiders. My interest ends at the shell, preferably before anything with legs comes out." } },
      choices = {
        { text = "I won't put that on the report.", next = "BACK" },
      },
    },
    lex = {
      lines = { { id = "lex_default", text = "Lexlort doesn't like the price of parchment either. He'll like the part where somebody else's troops take a few swings at the Blackrocks for free." } },
      choices = {
        { text = "I'll leave the accounting to you.", next = "BACK" },
      },
    },
    maxwell = {
      lines = { { id = "maxwell_default", text = "Maxwell has men at Morgan's Vigil who'd like to know what's waiting for them up here. The map alone ought to be worth the trip." } },
      choices = {
        { text = "I can see the value of that.", next = "BACK" },
      },
    },
  },
  topics = {
    blackrock = { { id = "tp_blackrock", text = "You can count a patrol two ways. Count the boots and divide by two, or count the shouts when you trip the wire. I prefer the boots." } },
    _none = { { id = "tp__none", text = "That wasn't in the brief, and I'm already over budget." } },
  },
}

-- Warosh
P:NPC {
  key = "dg_warosh", id = TODO_NPC("Warosh"), name = "Warosh", title = "The Cursed",
  gender = "male", bible = "bibles/blackrock_spire.md", role = "questgiver", tier = "quest",
  communities = {}, temper = { "proud", "angry" }, values = { "honor", "strength" },
  notices = { "class", "soldier" },
  impression = {
    first = "He practises the reach of hands he once had.",
    third = "{name} met Warosh, an ogre mage under Urok Doomhowl's curse.",
  },
  greetings = {
    { id = "g_default", text = "Look at Warosh when he speaks. It costs him much to say a word." },
    { id = "g_back", when = { metBefore = true }, text = "You remembered the name. Warosh thanks you." },
  },
  notice = {
    { id = "n_class", cat = "class", when = { class = "MAGE" }, text = "You have a mage's fingers. Warosh had fingers that knew a hundred shapes." },
    { id = "n_soldier", cat = "soldier", when = { class = "WARRIOR" }, text = "A warrior knows when a weapon sits wrong in the hand. All of Warosh feels wrong." },
  },
  start = "hello",
  nodes = {
    hello = {
      narr = "He presses one finger against the edge of the scroll to keep it from curling.",
      lines = {
        { id = "hello_default", text = "Warosh was a mage of the Spirestone. Urok took his mojo and left him this shape. You can read the rest more swiftly than Warosh can speak it." },
        { id = "hello_mojo", when = { questActive = TODO_QUEST("Urok Doomhowl") }, tags = { "news" }, text = "Read the scroll before you seek Urok. Bring back the mojo he stole from Warosh, and take care that he steals nothing of yours." },
        { id = "hello_done", when = { questDone = TODO_QUEST("Urok Doomhowl") }, tags = { "news" }, text = "You have done what Warosh asked. When they tell of Urok in the Spire, let them say who stood against him." },
      },
      again = {
        { id = "h_again1", text = "Warosh has breath for another answer." },
        { id = "h_again2", text = "Wait a moment while Warosh finds the words." },
      },
      choices = {
        { text = "Why keep saying your own name?", next = "name" },
        { text = "What did you challenge Urok for?", next = "urok" },
        { text = "You trust a stranger with that scroll?", next = "scroll" },
        { text = "I saw you tracing a spell.", next = "hands", when = { class = "MAGE" } },
        { text = "I won't forget your name.", next = "END" },
      },
    },
    name = {
      lines = { { id = "name_default", text = "The troggs hear one of their own when Warosh calls out. The ogres hear a beast. So Warosh says his name until someone hears a mage." } },
      choices = {
        { text = "I hear a mage.", next = "mage" },
        { text = "I'll use your name when I speak of you.", next = "BACK" },
      },
    },
    mage = {
      lines = { { id = "mage_default", text = "Then Urok has lost a little of what he stole, even before you reach him." } },
      choices = {
        { text = "I'm glad I stopped to listen.", next = "BACK" },
      },
    },
    urok = {
      lines = { { id = "urok_default", text = "Warosh thought himself stronger. Urok wanted all the Spirestone to see how wrong he was. A dead rival makes a poor show after the first day." } },
      choices = {
        { text = "He meant you to live with it.", next = "BACK" },
      },
    },
    scroll = {
      lines = { { id = "scroll_default", text = "A stranger stopped to read. Warosh's own clan laughed and went on walking. Which would you trust?" } },
      choices = {
        { text = "I'd trust the one who stopped.", next = "BACK" },
      },
    },
    hands = {
      big = true,
      lines = { { id = "hands_default", text = "The hand remembers how far to reach. The fingers end too soon. Would you still practise a spell that failed every morning?" } },
      choices = {
        { text = "I'd begin again each morning.", next = "BACK", reply = "Then you know why Warosh is still a mage.", fx = { align = { order = 1 } } },
        { text = "I'd make a new spell for these hands.", next = "BACK", reply = "A new spell takes time. Warosh has had plenty of that.", fx = { align = { order = -1 } } },
        { text = "I need to think about that.", next = "BACK" },
      },
    },
  },
  topics = {
    _none = { { id = "tp__none", text = "There are too many hard words in that answer. Let Warosh rest." } },
  },
}

-- Awbee
P:NPC {
  key = "dg_awbee", id = TODO_NPC("Awbee"), name = "Awbee",
  bible = "bibles/blackrock_spire.md", role = "questgiver", tier = "quest",
  communities = {}, temper = { "frightened", "brave" }, values = { "family", "duty" },
  notices = { "class", "magic" },
  impression = {
    first = "Awbee keeps count of the other little voices.",
    third = "{name} listened to Awbee, a blue whelp stolen from Winterspring.",
  },
  greetings = {
    { id = "g_default", text = "Please don't stand in the doorway. I want to see if they come back." },
    { id = "g_back", when = { metBefore = true }, text = "I knew your step before I saw you. Will you stay a little?" },
  },
  notice = {
    { id = "n_class", cat = "class", when = { class = "PRIEST" }, text = "Your light is warm, priest. I had almost forgotten there was a kind of warmth that didn't hurt." },
    { id = "n_magic", cat = "magic", when = { class = "MAGE" }, text = "I can feel the magic around your hands. It reminds me of the air in Mazthoril." },
  },
  start = "hello",
  nodes = {
    hello = {
      narr = "A small blue wing folds tight against the whelp's side.",
      lines = {
        { id = "hello_default", text = "My name is Awbee. There were more of us when they brought us here. If you put your ear near the stone you can sometimes hear the others calling." },
        { id = "hello_scale", when = { questActive = TODO_QUEST("The Matron Protectorate") }, tags = { "news" }, text = "Keep my scale close until you reach Mazthoril in Winterspring. Stand on a blue rune in the ice with it, and you can reach Haleh." },
        { id = "hello_after", when = { questDone = TODO_QUEST("The Matron Protectorate") }, tags = { "news" }, text = "Haleh has seen what happened here, then. I'm glad I don't have to remember it all by myself anymore." },
      },
      again = {
        { id = "h_again1", text = "I can still hear you from there." },
        { id = "h_again2", text = "Please keep talking for a little while." },
      },
      choices = {
        { text = "Are the other whelps blue too?", next = "kin" },
        { text = "Tell me about Winterspring.", next = "home" },
        { text = "How will Haleh know what happened?", next = "haleh" },
        { text = "I can feel magic in the stone here.", next = "magic", when = { class = "MAGE" } },
        { text = "Rest now, Awbee.", next = "END" },
      },
    },
    kin = {
      lines = { { id = "kin_default", text = "Some are red, and some are green. At first we called out our colours so we could find each other. Now we call out our names." } },
      choices = {
        { text = "Do they answer?", next = "calls" },
        { text = "I'll listen for their names.", next = "BACK" },
      },
    },
    calls = {
      lines = { { id = "calls_default", key = true, text = "Sometimes. I always wait a little longer after the last one. There's a very small voice that takes a long time to get through the stone." } },
      choices = {
        { text = "I'll wait here and listen with you.", next = "BACK", reply = "There it is. Did you hear how high that one was?" },
      },
    },
    home = {
      lines = { { id = "home_default", text = "Snow falls so quietly you have to look outside to know it's coming. When I shut my eyes here I try to make the ash fall that quietly too." } },
      choices = {
        { text = "I'd like to see the snow over Mazthoril.", next = "BACK" },
      },
    },
    haleh = {
      lines = { { id = "haleh_default", text = "She can look into a scale and see what its owner saw. Do you think she'll be angry when she knows how frightened I was?" } },
      choices = {
        { text = "She'll see how hard you tried to help the others.", next = "BACK", reply = "I did try. I called back even when the orcs were listening." },
        { text = "I was frightened coming in here too.", next = "BACK", reply = "You were? I couldn't tell at all." },
      },
    },
    magic = {
      lines = { { id = "magic_default", text = "They want to put the gifts of all the flights into one brood for Nefarian. Can you feel how the spells pull against each other? It makes my teeth ache." } },
      choices = {
        { text = "I can feel it now.", next = "BACK" },
      },
    },
  },
  topics = {
    nefarian = { { id = "tp_nefarian", text = "The orcs use his name when they want the others to work faster. Even the big ones hurry when they hear it." } },
    _none = { { id = "tp__none", text = "I wish I knew. Most of what I know is about home." } },
  },
}

-- Elder Stonefort — Stonefort the Elder
P:NPC {
  key = "road_elder_stonefort", id = TODO_NPC("Elder Stonefort"), name = "Elder Stonefort",
  role = "elder", tier = "quest",
  impression = {
    first = "The spirit keeps a hand against the wall.",
    third = "{name} paid respects to Elder Stonefort.",
  },
  greetings = {
    { id = "g_first", text = "People come through the Spire looking up for enemies." },
    { id = "g_back", when = { metBefore = true }, text = "Aye, I know that step. Come closer to the light." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "People come through the Spire looking up for enemies. Spare a glance for the stones under your feet." },
        { id = "h_return", when = { metBefore = true }, text = "Walk softly on the steps and you can hear the echoes of those who went before." },
      },
      again = { { id = "h_again", text = "An old stone has a tale or two left in it." }, { id = "h_more", text = "Ask away while the lanterns burn." } },
      choices = {
        { text = "What's special about the floor?", next = "detail" },
        { text = "Who keeps the festival in Moonglade?", next = "place" },
        { text = "What if I knew none of my ancestors?", next = "story" },
        { text = "Do the old paths through the wilds still lead home?", next = "closer", when = { class = "DRUID" } },
        { text = "I'll remember you, Elder.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "The steps are worn deeper on the left. Men climbed with their shields there and kept close to the wall." } },
      choices = {
        { text = "Which way did they come down?", next = "more" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "The Cenarion Circle welcomes the pilgrims there. Seek the Starsongs in Nighthaven when you have gathered your coins." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "Someone carried you when you were small. Start there, and leave a little room beside the fire for the names you never learned." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "Two abreast and carrying their friends, if the wear at the edges tells me true." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
        { text = "I'll remember you, Elder.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "Follow the living roots, druid. Even when the road is lost they remember where the water runs." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
        { text = "I'll remember you, Elder.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "Even a long life leaves a few mysteries." } } },
}

-- Spirit of Lord Valthalak — Return to Bodley
P:NPC {
  key = "road_spirit_of_lord_valthalak", id = TODO_NPC("Spirit of Lord Valthalak"), name = "Spirit of Lord Valthalak",
  role = "questgiver", tier = "quest",
  impression = {
    first = "The spirit studies the links of a familiar chain.",
    third = "{name} spoke with Spirit of Lord Valthalak.",
  },
  greetings = {
    { id = "g_first", text = "You have called Lord Valthalak and lived to stand before his spirit." },
    { id = "g_back", when = { metBefore = true }, text = "You venture here again, mortal?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "You have called Lord Valthalak and lived to stand before his spirit. Speak while I still care to hear you." },
        { id = "h_return", when = { metBefore = true }, text = "Again the air smells of that brazier. Has Bodley found another excuse?" },
      },
      again = { { id = "h_again", text = "Speak while you may." }, { id = "h_more", text = "I await your question." } },
      choices = {
        { text = "Does the amulet satisfy you?", next = "detail" },
        { text = "What do I tell Bodley?", next = "place" },
        { text = "Will your anger pass?", next = "story" },
        { text = "I have come to make amends.", next = "closer", when = { questActive = TODO_QUEST("Mea Culpa, Lord Valthalak") } },
        { text = "I've heard enough.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "The pieces are together again. I have spent long years feeling the absence of each one." } },
      choices = {
        { text = "Can a theft follow a man beyond death?", next = "more" },
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Return his Brazier of Beckoning. Let the sight of it in your hands tell him how close he came to answering for himself." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "Stone wears away under running water. I have had little of either patience or peace in this mountain." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "Ask the spirit who sent you. He has more experience of the matter than most." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "I've heard enough.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "Then understand what was taken before you speak of forgiveness. The weight of the amulet is the least of it." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
        { text = "I've heard enough.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "That knowledge is denied you." } } },
}
