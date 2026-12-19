-- The Orgrimmar succubus errand and the people it passes through: Gan'rul Bloodeye, who trains
-- warlocks in the Cleft; blind Cazul; and Zankaja, waiting on the bluffs for Grunt Dogran.
-- Voices: bibles/warlock_errand.md
local P = RPGDialogueAPI:Pack("rpgd.orgrimmar")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Gan'rul Bloodeye: warlock trainer, proud of his pupils, cold about the price.
---------------------------------------------------------------------------
P:NPC {
  key = "ganrul", id = TODO_NPC("Gan'rul Bloodeye"), name = "Gan'rul Bloodeye", title = "Warlock Trainer",
  bible = "bibles/warlock_errand.md", role = "trainer", tier = "quest",
  communities = { "orgrimmar" }, temper = { "proud", "smooth" }, values = { "ambitious", "practical" },
  notices = { "fel", "class" },
  impression = {
    first = "He calls every promising warlock his star pupil.",
    third = "{name} met Gan'rul Bloodeye, a warlock trainer in Orgrimmar's Cleft of Shadow.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "My star pupil, back in the Cleft! I knew you'd return in one piece, and I have three new things to teach you, so come in." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ah. You. Mind the circle and keep your demon on its leash, because I'm in no mood to clean up after a careless student." },
    { id = "g_hi", text = "Don't step on the circle; it's still warm. Now, what brings you down to the Cleft?" },
    { id = "g_lock", when = { class = "WARLOCK" }, text = "There you are, my star pupil. I was beginning to think the Barrens had eaten another of mine." },
    { id = "g_succ", when = { class = "WARLOCK", pet = { family = "Succubus" } }, text = "And how is your succubus behaving? Firmly, I hope, because they only respect a hand that never loosens." },
    { id = "g_ophek", when = { questActive = TODO_QUEST("Gan'rul's Summons") }, text = "Ophek sent you, and Ophek doesn't send me fools. Stand in the light where I can see you properly, young one." },
  },

  notice = {
    { id = "n_imp", cat = "fel", when = { class = "WARLOCK", pet = { family = "Imp" } },
      text = "Still walking with the imp, I see. It's a fine first servant, but you'll want something with more weight behind it soon." },
    { id = "n_shaman", cat = "class", when = { class = "SHAMAN" },
      text = "A shaman in the Cleft, and you haven't spat on my floor yet. The spirits must be teaching manners these days." },
    { id = "n_steed", cat = "fel", when = { class = "WARLOCK", minLevel = 60 },
      text = "You've the look of someone who has ridden a felsteed for a long while and grown tired of it. Good, because I've been waiting to tell you about something better." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Gan'rul Bloodeye, and I teach the warlocks of Orgrimmar to command what lesser minds only fear. The Warchief tolerates us because we're useful, and I make very sure we stay useful." },
        { id = "h_lock", when = { class = "WARLOCK" },
          text = "Gan'rul Bloodeye, as you know, and I sense the possibility of greatness in you, {name}. See that your gifts don't go to waste, because they have a way of rotting when they're left alone." },
        { id = "h_void", when = { questActive = TODO_QUEST("Creature of the Void") },
          text = "Skull Rock is just outside the gates, and the Burning Blade keep a chest of stolen things at the back of it. What you need to bind a voidwalker is in that chest, so go and take it from them." },
        { id = "h_binding", when = { questActive = TODO_QUEST("The Binding") },
          text = "The summoning circle is ready and so am I. Call the demon, beat it down, and make very sure it learns who won, because it will remember the answer for as long as it serves you." },
        { id = "h_devourer", when = { questActive = TODO_QUEST("Devourer of Souls") },
          text = "A succubus will not answer just any call. She must be baited with something that holds real devotion, a gift of love, and Cazul in the Cleft may know where such a thing can be found." },
        { id = "h_gift", when = { questRecent = { TODO_QUEST("Love's Gift"), days = 1 } },
          text = "This pendant will serve, though I'll clean it first, since a thing that shines entices better. Take it to the circle in Neeru's tent and show the creature who is master." },
      },
      again = {
        { id = "h_again", text = "Yes? I have pupils waiting, but I can spare a moment for one more question." },
        { id = "h_again2", text = "Curiosity is the first sign of a good warlock, and greed is the second. Indulge the first." },
        { id = "h_again3", text = "I've told the others to wait, my star pupil, and they're very bad at it." },
      },
      choices = {
        { text = "After what the fel did to the orcs, why teach it?", next = "gr_fel" },
        { text = "What will you teach me to bind next?", next = "lessons", when = { class = "WARLOCK" } },
        { text = "Tell me about the dreadsteed.", next = "dread", when = { class = "WARLOCK", minLevel = 60 } },
        { text = "The elders call us Gul'dan's heirs.", next = "heirs", when = { race = "Orc", class = "WARLOCK" } },
        { text = "You call every warlock your star pupil.", next = "star" },
        { text = "Who is Cazul?", next = "cazul" },
        { text = "I'd have thought Orgrimmar would want no warlocks at all.", next = "why" },
        { text = "What will you tell Zankaja about Dogran?", next = "zankaja", when = { questDone = TODO_QUEST("Love's Gift") } },
        { text = "Where do I find Strahad Farsan?", next = "strahad", when = { class = "WARLOCK", minLevel = 28 } },
        { text = "I'll leave you to your circle.", next = "END" },
      },
    },
    gr_fel = {
      lines = {
        { id = "grf_default", narr = "He traces a slow circle in the air, and a faint green light follows his finger before fading.", text = "Has it gone away, friend? The Burning Blade still drink it in the canyons, and the Legion still whispers. Better an orc who knows its tricks than an orc who's helpless before it. I teach chains, not worship." },
      },
      choices = {
        { text = "What's the difference?", next = "gr_fe_diff" },
        { text = "Does the Warchief approve?", next = "gr_fe_thrall" },
        { text = "Use every weapon. Even this one.", next = "gr_fe_use", fx = { align = { light = -1 } } },
        { text = "Some power should be left alone, whatever the reason.", next = "gr_fe_alone", fx = { align = { light = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    gr_fe_diff = {
      lines = {
        { id = "grfd_default", text = "A worshipper asks the demon what it wants. A warlock tells the demon what it'll do. The old Horde forgot the difference, and it cost us everything. I never let a student forget it. Not once." },
      },
      choices = {
        { text = "That's an important distinction.", next = "BACK", reply = "It's the only one that matters, down here in the Cleft.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    gr_fe_thrall = {
      lines = {
        { id = "grft_default", text = "He tolerates us, and watches us. That's fair. I'd watch me too. If he ever asks me to burn every grimoire in this Cleft, I'll light the fire myself. Until then, I'll make sure the Horde isn't caught unready." },
      },
      choices = {
        { text = "That's surprisingly loyal.", next = "BACK", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    gr_fe_use = {
      lines = {
        { id = "grfu_default", narr = "His smile is thin and knowing.", text = "Careful, friend. That's exactly how it started last time. Every weapon, they said, and then the weapon started using them. Use it, yes. But never stop asking who is holding whom." },
      },
      choices = {
        { text = "I'll remember that.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    gr_fe_alone = {
      lines = {
        { id = "grfa_default", text = "I'd love to agree with you. But the fel doesn't leave us alone, so we can't leave it alone either. The shamans heal what it breaks. I make sure it breaks less." },
      },
      choices = {
        { text = "That's a fair answer.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    lessons = {
      lines = {
        { id = "le_default", text = "First the voidwalker, which teaches you to stand behind something that takes the blows. Then the succubus, which teaches you that a weak mind can be bent, and later the felhunter, which teaches you to hunt the magic of others." },
        { id = "le_forty", when = { minLevel = 40 }, text = "You've had the voidwalker, the succubus and the felhunter, so now you'll learn to ride. The felsteed is mine to teach, and after it come the infernal and the doomguard, and after those, if you're very good and very lucky, a mount out of the Nether's own stables." },
      },
      choices = {
        { text = "And what teaches me caution?", next = "caution" },
        { text = "Back to the other questions.", next = "BACK" },
      },
    },
    caution = {
      lines = { { id = "ca_default", text = "Every warlock who ever died screaming in a circle learned caution at the end, which is too late to be any use. Pride and overconfidence have eaten more promising students than demons have, so keep a little fear and you'll keep your skin." } },
      choices = { { text = "A little fear. I'll keep it close.", next = "BACK" } },
    },
    star = {
      lines = { { id = "sr_default", text = "All of them, and every one works twice as hard to deserve it, which is the whole trick. A warlock who believes he's special will reach further than one who doesn't, and my work is making sure he reaches for the right things." } },
      choices = {
        { text = "Isn't that how pride begins?", next = "caution" },
        { text = "So I'm not really your star pupil.", next = "star2", when = { class = "WARLOCK" } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    star2 = {
      narr = "He laughs, a big theatrical sound that echoes off the Cleft walls, and then lowers his voice.",
      lines = { { id = "sr2_default", text = "Of course you are, and so is everyone else, and one of you will actually be right. Come back at sixty with your soul still your own and I'll tell you which one it was." } },
      choices = { { text = "I'll hold you to that.", next = "BACK", reply = "Please do. I like a pupil with a long memory." } },
    },
    heirs = {
      lines = { { id = "he_default", text = "Half right, which is what makes it sting. I learned this craft from the Shadow Council's leavings and hid it in the camps, and I won't pretend the knowledge came from anywhere clean." } },
      choices = {
        { text = "So how are we different from them?", next = "heirs2" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    heirs2 = {
      big = true,
      lines = { { id = "he2_default", text = "Gul'dan's warlocks served themselves and called it serving the Horde. We serve the Horde and are paid in suspicion, and that's the bargain I've chosen. How do you answer the elders, when they say it to your face?" } },
      choices = {
        { text = "I'll prove them wrong with every fight.", next = "BACK", reply = "Good. Prove it loudly, too, because they won't notice it otherwise.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Let them talk. Power doesn't need their blessing.", next = "BACK", reply = "It doesn't, and Gul'dan used to say much the same. Be careful whose voice comes out of your mouth.", fx = { align = { honor = -1 } } },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    dread = {
      lines = { { id = "dr_default", text = "Mor'zul Bloodbringer in the Burning Steppes knows a ritual that tears a dreadsteed out of the Nether, and it needs a circle deep in Dire Maul and a band of friends willing to hold the walls while you work. I've never done it, and I'll confess I envy you." } },
      choices = {
        { text = "You've never tried? Why not?", next = "dread2" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    dread2 = {
      lines = { { id = "dr2_default", text = "The ritual wants a hero, and I'm a teacher. Go to Mor'zul, gather the friends, and when you ride that beast into the Valley of Strength, let the grunts see that a warlock of Orgrimmar did it." } },
      choices = { { text = "They'll see it. I promise you that.", next = "BACK", reply = "That's my star pupil. Mind the pride, now." } },
    },
    cazul = {
      lines = { { id = "cz_default", text = "Cazul is blind and older than any orc in the Cleft has a right to be, and he knows more of the summoning arts than I'll ever say aloud. He doesn't speak of how he lost his eyes, and I've learned not to ask him." } },
      choices = { { text = "Back to the other questions.", next = "BACK" } },
    },
    why = {
      big = true,
      lines = { { id = "wh_default", text = "When the Alliance comes over the hills, the Warchief wants every weapon he has, and we're a weapon that never tires. The shaman think we're a stain on the Horde, and perhaps we are. A stain that keeps you alive is easy to forgive." } },
      choices = {
        { text = "Power is power. The Horde should use all of it.", next = "BACK", reply = "You understand the Horde as the Warchief does, whatever the shaman whisper. Every weapon, and we're the sharpest.", fx = { affinity = 1, align = { light = -1 } } },
        { text = "The shaman are right. Fel nearly destroyed us once.", next = "BACK", reply = "They were right about the old Horde, and I won't deny it. But we've learned since, and the Horde needs us anyway.", fx = { align = { light = 1 } } },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    zankaja = {
      big = true,
      lines = { { id = "za_default", text = "I'll tell her that Dogran died bravely fighting the quilboar, which is how he wanted it told, and soon enough it will be true. She's young, and grief will pass faster than a lifetime spent nursing a broken mate." } },
      choices = {
        { text = "That's a kindness. Let her grieve and move on.", next = "BACK", reply = "It is. She'll mourn, and then she'll live, and that's better than sitting by his cot watching the fel eat him.", fx = { align = { honor = -1 } } },
        { text = "She deserves the truth, whatever he asked.", next = "BACK", reply = "The truth would chain her to a dying grunt for years. I'll tell her what she needs to hear, and you'll keep quiet.", fx = { align = { honor = 1 } } },
        { text = "Let's talk about something else.", next = "BACK" },
      },
    },
    strahad = {
      lines = { { id = "st_default", text = "Strahad Farsan keeps a tower in Ratchet and calls his students acolytes, as if he were a temple. He'll teach you the felhunter, though, and he does it well, so go and endure his manner." } },
      choices = { { text = "I'll endure it. Something else, Gan'rul.", next = "BACK" } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I learned the craft from the Shadow Council's leavings, and I learned to hide it in the camps. Now I teach it in the open, more or less." } },
    advice = { { id = "tp_ad", text = "Never summon what you can't send back, and never let a demon see you hesitate." } },
    _none = { { id = "tp_none", text = "That is a question for a scholar, not a warlock. Ask someone with more patience and fewer pupils." } },
  },
}

---------------------------------------------------------------------------
-- Cazul: blind, ancient, and very sure what power costs.
---------------------------------------------------------------------------
P:NPC {
  key = "cazul", id = TODO_NPC("Cazul"), name = "Cazul",
  bible = "bibles/warlock_errand.md", role = "questgiver", tier = "quest",
  communities = { "orgrimmar" }, temper = { "calm", "grim" }, values = { "ambitious", "cunning" },
  notices = { "fel", "class" },
  impression = {
    first = "He calls power a debt, and sounds as if he has paid.",
    third = "{name} met Cazul, an ancient and blind warlock in Orgrimmar's Cleft of Shadow.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You came back, warlock. Few return to old Cazul twice, and fewer still are welcome. Sit, then, and let us speak of the debt." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "That step is familiar. I am blind, not deaf, and I heard you coming. Say what you want, and do not waste an old man's breath." },
    { id = "g_lock", when = { class = "WARLOCK" }, text = "Most who come down here want power, and very few of them are willing to pay for it. Come closer, warlock, so I can hear which kind you are." },
    { id = "g_other", text = "My legs are old and my eyes are gone, and I don't care to say how I lost them. What business could you possibly have with a blind old orc, {class}?" },
  },

  notice = {
    { id = "n_fel", cat = "fel", when = { class = "WARLOCK", pet = { family = "Voidwalker" } },
      text = "Your voidwalker hums like a struck bell. I can't see it, but I've heard that sound for longer than you've been alive." },
  },

  start = "hello",
  nodes = {
    w2bowl = {
      lines = { { id = "w2bw_default", text = "A young rogue of Ormok's, who leaves a bowl by my foot every evening and thinks I don't know which one he is. He walks like a boar with a sore hoof, and he breathes through his mouth, and I have never once told him." } },
      choices = {
        { text = "Why not thank him?", next = "w2bowl2" },
        { text = "Kindness in the Cleft is rare.", next = "BACK", reply = "Rare enough that I would not frighten it off by naming it." },
        { text = "I'd like to talk about something else, Cazul.", next = "BACK" },
      },
    },
    w2bowl2 = {
      lines = {
        { id = "w2bw2_lock", when = { class = "WARLOCK" }, text = "A gift that is noticed becomes a bargain, warlock, and you of all people should understand the difference. I would rather owe him nothing, and let him feel he owes me nothing either." },
        { id = "w2bw2_default", text = "I have made enough bargains for one lifetime, and a gift that is noticed becomes one. Let the boy think he does it unseen. That is a kind of power too, and it costs him nothing." },
      },
      choices = { { text = "A strange sort of kindness.", next = "BACK" }, { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    cz_ganrul = {
      lines = { { id = "cz_ganrul_l", text = "He does, when they need something he can't be bothered to explain. Gan'rul teaches the binding of demons, and I teach the cost of it, and the young ones generally like his lessons better." } },
      choices = {
        { text = "Do you and Gan'rul agree on much?", next = "cz_ganrul2" },
        { text = "His lessons sound more useful.", next = "BACK", reply = "Useful, perhaps. Whether they are wise is another matter." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    cz_ganrul2 = {
      lines = { { id = "cz_ganrul2_l", text = "We agree that the Horde needs warlocks, and that the Warchief would rather it didn't. Beyond that, Gan'rul thinks power is a tool and I think it is a creditor, and one of us will be proven right before we die." } },
      choices = {
        { text = "Power is only a tool. The wielder decides its use.", next = "BACK", reply = "So Gan'rul says, and so every warlock says in his first year. Come back in your tenth and tell me again.", fx = { align = { light = -1 } } },
        { text = "Every debt to the Nether comes due eventually.", next = "BACK", reply = "Ah. You listened, which is rarer than talent. Pay it in small coin while you can, warlock.", fx = { align = { light = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    cz_hear = {
      lines = { { id = "cz_hear_l", text = "Everything, and most of it is boring. The rogues whisper about Theramore, the warlocks whisper about each other, and the cultists at Neeru's fire whisper about Ragefire Chasm when they think no one blind is listening." } },
      choices = {
        { text = "What do they say about Ragefire?", next = "cz_hear2" },
        { text = "You should tell the Warchief's guards.", next = "cz_hear2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    cz_hear2 = {
      lines = { { id = "cz_hear2_l", text = "They say the Searing Blade gather in the depths beneath the city, and that their master Bazzalan grows bolder. The guards know already, {class}, and the Warchief knows too, so I sit here and wait to hear whose footsteps come back up." } },
      choices = {
        { text = "Then I'll go down and see for myself.", next = "BACK", fx = { learn = { "burning_blade" } } },
        { text = "Can we turn to something else, Cazul?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Cazul, and my eyes are useless, so I'll be staring at the wall while we talk. Power belongs to those willing to pay its price, and I paid mine a long time ago." },
        { id = "h_devourer", when = { questActive = TODO_QUEST("Devourer of Souls") },
          text = "If Gan'rul has sent you to me, you are to summon a succubus and need an object to entice her. If you trust a blind man to lead you, then listen, because I know of a young woman who has exactly what you need." },
        { id = "h_after", when = { class = "WARLOCK", pet = { family = "Succubus" } },
          text = "I can hear her heels on the stone behind you, so you've bound her. Was the price heavier than you expected, or have you not noticed it yet?" },
      },
      again = {
        { id = "h_again", text = "Still here? Then ask, and I'll answer if it amuses me." },
        { id = "h_again2", text = "Your breathing tells me you have another question." },
      },
      choices = {
        { text = "What blinded you?", next = "blind" },
        { text = "What is the price of power?", next = "price" },
        { text = "Where do I find Zankaja?", next = "zankaja", when = { class = "WARLOCK" } },
        { text = "What does love have to do with baiting a succubus?", next = "succubus", when = { class = "WARLOCK" } },
        { text = "Doesn't the dark down here weigh on you?", next = "dark" },
        { text = "Gan'rul Bloodeye sends students your way, I gather.", next = "cz_ganrul" },
        { text = "You hear everything that passes in the Cleft, I'd wager.", next = "cz_hear" },
        { text = "Who brings you food, down here in the dark?", next = "w2bowl" },
        { text = "I'll leave you in peace, old one.", next = "END" },
      },
    },
    blind = {
      lines = { { id = "bl_default", text = "I looked at something I was told not to look at, a long time ago in Draenor, and it looked back at me. I'll say no more than that, because some things should die with the one who saw them." } },
      choices = {
        { text = "Was it worth it?", next = "blind2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    blind2 = {
      lines = { { id = "b2_default", text = "I learned in one moment what took my teachers a lifetime, and I have never been sure since what I lost and what I gained. Ask me again when you're old, and I'll ask you the same." } },
      choices = { { text = "Let me take this another way, Cazul.", next = "BACK" } },
    },
    price = {
      big = true,
      lines = { { id = "pr_default", text = "Every spell you take from the Nether is paid for in something, warlock, whether it's your health, your sleep, or someone else's happiness. The fools pretend there is no bill, and the wise decide in advance who will pay it." } },
      choices = {
        { text = "Then I'll pay it myself, and no one else.", next = "BACK", reply = "Wiser than most who come to me, and braver. Pay it yourself, and pay it gladly.", fx = { align = { honor = 1 } } },
        { text = "Let others pay. That's what the wise do.", next = "BACK", reply = "The wise do, and so do the fools. The difference is whether the bill ever comes back to you.", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    zankaja = {
      lines = { { id = "zk_default", text = "In the bluffs of Orgrimmar, west of the wind rider tower, lives Zankaja, and she waits for the return of her mate. He went to the Crossroads and hasn't come home, and her heart is full of exactly the sort of devotion a succubus craves." } },
      choices = {
        { text = "So her grief is the bait.", next = "bait" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    bait = {
      lines = { { id = "ba_default", text = "I'd use whatever works, and so will you, or you'll go back to Gan'rul with empty hands. Go and speak with her, help her if you can, and see how tightly she holds on to him." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    succubus = {
      lines = { { id = "su_default", text = "Think of a moth and a lamp. A succubus feeds on wanting, and nothing in this world is wanted so badly as the beloved who isn't there. Bring her a token of love that's real, and she will come to it." } },
      choices = { { text = "Can we turn to something else, Cazul?", next = "BACK" } },
    },
    dark = {
      lines = { { id = "dk_default", text = "Light and dark are all the same to me now, {class}, and the Cleft is quieter than the Valley of Strength. The young ones come to me for answers, and I'm too old to go looking for them anywhere else." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I studied under the Shadow Council's lesser masters, and I outlived them all. Draw what conclusion you like from that." } },
    advice = { { id = "tp_ad", text = "Never look at anything you can't afford to remember." } },
    _none = { { id = "tp_none", text = "I don't know, and at my age I've stopped pretending to." } },
  },
}

---------------------------------------------------------------------------
-- Zankaja: young, waiting on the bluffs for a mate who won't come back.
---------------------------------------------------------------------------
P:NPC {
  key = "zankaja", id = TODO_NPC("Zankaja"), name = "Zankaja",
  bible = "bibles/warlock_errand.md", role = "questgiver", tier = "quest",
  communities = { "orgrimmar" }, temper = { "anxious", "warm" }, values = { "loyal", "honest" },
  notices = { "class", "weary" },
  impression = {
    first = "She asks every traveller for news of her mate at the Crossroads.",
    third = "{name} met Zankaja, a young orc in Orgrimmar waiting for her mate, Grunt Dogran, to come home from the Crossroads.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Oh, it's you again! Forgive me, I'm glad of any kind face these days, and yours is kinder than most. Is there news from the Crossroads?" },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Is it Dogran? No, only you. If you've no news of him, then I've no time to talk, and I'm sorry, but I don't." },
    { id = "g_hi", text = "Have you come from the Barrens? Forgive me, I ask everyone, but I can't help it." },
    { id = "g_news", when = { class = "WARLOCK", questActive = TODO_QUEST("Blind Cazul") }, text = "Have you come with news of Dogran? He was to have returned days ago, and I've heard nothing at all." },
    { id = "g_back", when = { ["not"] = { questDone = TODO_QUEST("Love's Gift") }, metBefore = true }, text = "You came back. Did you hear anything at the Crossroads?" },
  },

  notice = {
    { id = "n_weary", cat = "weary", when = { minLevel = 15 },
      text = "You've the Barrens' dust on your boots. Did you pass the Crossroads on the way?" },
  },

  start = "hello",
  nodes = {
    w2others = {
      lines = { { id = "w2ot_default", text = "Some evenings a tauren mother comes, whose son rides with the Crossroads patrols, and we stand together without talking. She brought me milk tea once, and I brought her a cushion for the rock, and that's how we say it." } },
      choices = {
        { text = "That sounds like a good friendship.", next = "BACK", reply = "It is, and the waiting would be much harder without it." },
        { text = "Does it help, waiting together?", next = "w2others2" },
        { text = "Can we turn to something else, Zankaja?", next = "BACK" },
      },
    },
    w2others2 = {
      lines = { { id = "w2ot2_default", text = "A little. When a rider comes in, we watch each other's faces as well as the sky, and if the news is bad for one of us, the other is already there. The bluffs are less lonely with two." } },
      choices = { { text = "I'm glad you have her.", next = "BACK" }, { text = "I would rather hear about something else.", next = "BACK" } },
    },
    zk_riders = {
      lines = { { id = "zk_riders_l", text = "Tired or not, I've learned to tell from how they fly whether the news is good. A wind rider that comes in low and slow is carrying the wounded, and one that comes in high and fast is carrying orders." } },
      choices = {
        { text = "Who looks after the wind riders here?", next = "zk_riders2" },
        { text = "That's a sharp eye you've developed.", next = "BACK", reply = "Waiting sharpens it. I know every rider's wings by now." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    zk_riders2 = {
      lines = { { id = "zk_riders2_l", text = "Doras keeps the tower, and he lets me stand nearby so long as I don't get in the way of the landings. He doesn't say much to me, but he always tells me which ones came from the Crossroads." } },
      choices = {
        { text = "That's kind of him.", next = "BACK" },
        { text = "Let's speak of something else, Zankaja.", next = "BACK" },
      },
    },
    zk_work = {
      lines = { { id = "zk_work_l", text = "I mend saddles for the wind rider tower, which keeps my hands busy and keeps me near the landings. Doras pays me fairly, and he lets me take my work up onto the bluffs when the light is good." } },
      choices = {
        { text = "So you watch and work at once.", next = "zk_work2" },
        { text = "Do you like the work?", next = "zk_work2" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    zk_work2 = {
      lines = { { id = "zk_work2_l", text = "I like it well enough, because every saddle I stitch carries someone home. Dogran used to tease me that I'd stitch his name into one of them, and I never told him I already had." } },
      choices = {
        { text = "That's a fine thing to have done.", next = "BACK" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", when = { ["not"] = { questDone = TODO_QUEST("Love's Gift") } }, key = true, text = "I'm Zankaja, and I watch the road from here because it's the only place in the city where I can see the wind riders come in from the Crossroads. My mate, Dogran, was sent there on a promotion, and he should have been home a week ago." },
        { id = "h_active", when = { questActive = TODO_QUEST("News of Dogran") },
          text = "You'll go to the Crossroads for me? Ask Gazrog, he keeps the duty rolls there, and he'll know where Dogran was sent. He'd want me to know, whatever it is." },
        { id = "h_after", when = { questDone = TODO_QUEST("Love's Gift") },
          text = "Gan'rul Bloodeye came to me himself and said that Dogran fell fighting the quilboar, bravely, the way he always said he would. I keep coming up here anyway, because my feet don't believe it yet." },
      },
      again = {
        { id = "h_again", text = "Is there anything else? I don't mind the company, truth be told." },
        { id = "h_again2", text = "It's better than watching the sky alone. Talk with me a while." },
      },
      choices = {
        { text = "Tell me about Dogran.", next = "dogran" },
        { text = "Are you afraid for him?", next = "barrens", when = { ["not"] = { questDone = TODO_QUEST("Love's Gift") } } },
        { text = "You wait up here on the bluffs, and not in the valley?", next = "bluffs" },
        { text = "Did you believe Gan'rul?", next = "truth", when = { class = "WARLOCK", questDone = TODO_QUEST("Love's Gift") } },
        { text = "The wind riders come in tired from the south.", next = "zk_riders" },
        { text = "What do you do when you're not up here?", next = "zk_work" },
        { text = "Does anyone else wait up here with you?", next = "w2others" },
        { text = "I'm sorry about Dogran.", next = "END", when = { questDone = TODO_QUEST("Love's Gift") } },
        { text = "I hope he comes home soon.", next = "END", when = { ["not"] = { questDone = TODO_QUEST("Love's Gift") } } },
      },
    },
    dogran = {
      lines = { { id = "do_default", text = "He's loud and he laughs too much, and he was so proud of that promotion that he wore his new pauldron to supper. I was sad when he left, of course, but I didn't let him see it, because I didn't want to spoil it for him." } },
      choices = {
        { text = "What did he give you before he left?", next = "pendant" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    pendant = {
      lines = { { id = "pe_default", text = "Nothing, he's useless at gifts, but I gave him one, a little pendant I bought in the Drag with a season's savings. He promised he'd wear it under his armour, where nobody could tease him for it." } },
      choices = { { text = "Let's speak of something else, Zankaja.", next = "BACK" } },
    },
    barrens = {
      big = true,
      lines = { { id = "ba_default", text = "The Barrens are more dangerous than the city, and everyone knows it, with the centaur and the quilboar and the Alliance in Northwatch. I keep telling myself he's a grunt and this is what grunts do, but it doesn't help as much as it should." } },
      choices = {
        { text = "Grunts serve where they're sent. He'd want you proud.", next = "BACK", reply = "He would, wouldn't he, and I'm trying to be. Thank you for saying it.", fx = { align = { order = 1 } } },
        { text = "No promotion is worth leaving you alone up here.", next = "BACK", reply = "Some nights I think the same, and I hate myself for it. He'd be ashamed to hear me say so.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    bluffs = {
      lines = { { id = "bl_default", text = "From here I can see every wind rider that comes in from the south, and every runner on the road. The other grunts' mates wait in the Valley of Strength, but they gossip, and the wind tells me more." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    truth = {
      big = true,
      lines = { { id = "tr_default", text = "You were the one who went looking for him, weren't you? Gan'rul said a warlock found him. Please, if there's anything more, I'd rather hear it from you than wonder for the rest of my life." } },
      choices = {
        { text = "He lived, but crippled, and he chose to die fighting.", next = "truth_told", fx = { align = { honor = 1 } } },
        { text = "He died bravely. That's all there is to tell.", next = "truth_kept", fx = { affinity = 1, align = { honor = -1 } } },
        { text = "I can't speak of it. I'm sorry.", next = "BACK" },
      },
    },
    truth_told = {
      lines = { { id = "tt_default", text = "Chose to? Oh, Dogran, you stubborn fool, I'd have carried you up these steps every day if you'd let me. Thank you for telling me, I think, though I don't know yet whether I'll hate you for it." } },
      choices = { { text = "I'm sorry, Zankaja.", next = "END" } },
    },
    truth_kept = {
      lines = { { id = "tk_default", text = "Then he died the way he wanted, and I'll be proud of him, the way I promised. Thank you for coming to tell me, and for looking for him at all." } },
      choices = { { text = "Take care of yourself.", next = "END" } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I was born in a camp, though I barely remember it, so Orgrimmar is the only place that ever felt like home." } },
    advice = { { id = "tp_ad", text = "Tell the people you love that you're sad when they leave. I didn't, and I wish I had." } },
    _none = { { id = "tp_none", text = "That's well outside my roost, I'm afraid. I mostly know which wind rider is which." } },
  },
}
