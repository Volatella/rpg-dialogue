-- Arei, the spirit of an Ancient of War, called up by the purified flute in Irontree Woods.
-- Voice: bibles/arei.md
local P = RPGDialogueAPI:Pack("rpgd.felwood")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "arei", id = TODO_NPC("Arei"), name = "Arei",
  bible = "bibles/arei.md", role = "questgiver", tier = "quest",
  communities = { "felwood_wilds" }, temper = { "calm", "patient" }, values = { "wise", "nature" },
  notices = { "class", "fel" },

  impression = {
    first = "He asked to be led home with a patience that shamed me.",
    third = "{name} met the spirit of Arei, an ancient of Felwood who asked to be led away to rest.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "You return, little one, and my roots are glad of you. Walk with me again, and I will follow wherever you lead." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You return, little one. I am slow to speak and slower to trust, so say what you need, and do not hurry me." },
    { id = "g_default", text = "You called with the flute, little one, and I have come. Speak, and do not be afraid of me." },
    { id = "g_active", when = { questActive = TODO_QUEST("Ancient Spirit") }, text = "Walk on, and I will follow. My roots are not as quick as they were." },
    { id = "g_away", when = { away = 14 }, text = "Seasons pass quickly for me, and you have been away only {away}. Still, I noticed." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You have grown, the way a sapling does when no one is watching. I am glad to see it." },
  },

  notice = {
    { id = "n_druid", cat = "class", when = { class = "DRUID" },
      text = "One of Cenarius's children, still walking the old paths. The forest knows your step, druid, even sick as it is." },
    { id = "n_lock", cat = "fel", when = { class = "WARLOCK" },
      text = "You carry a little of what burned this place. I can feel it from here, the way a tree feels smoke before it sees flame." },
  },

  start = "hello",
  nodes = {
    x8_fel = {
      lines = {
        { id = "x8_fel_1", text = "Every time, little one, the way a living tree feels a beetle boring into its heartwood. The fel has a sound to it, a thin hum like an insect in the ear, and when the corrupted beasts come near, it grows loud enough that I can barely hear the wind." },
        { id = "x8_fel_2", when = { class = "WARLOCK" }, text = "I do, little one, and I feel it on you as well, a thin hum like an insect in the ear. I will not hold it against you, for you are leading me home, but I would be lying if I said it did not ache." },
      },
      choices = {
        { text = "Does it hurt you?", next = "x8_fel2" },
        { text = "So you can warn us before they strike.", next = "BACK", reply = "I can, little one, and I will, if you are patient with an old tree when the humming grows loud." },
        { text = "I'll keep the fel away from you. Something else.", next = "BACK" },
      },
    },
    x8_fel2 = {
      lines = {
        { id = "x8_fel2_1", text = "It aches, as an old wound aches before rain. When we walk past the worst of the rot, I will slow, and I ask you not to hurry me then, for I am only listening for the clean places between the humming, and they are very small now." },
      },
      choices = {
        { text = "I won't hurry you, Arei.", next = "BACK", reply = "You are gentle, little one. Patience is a kind of healing.", fx = { affinity = 1 } },
      },
    },
    x8_look = {
      lines = {
        { id = "x8_look_1", text = "For what kind of home you came from, little one, for you walk through this ruin like someone who knows what it ought to look like. Tell me, is there green where you were born?" },
        { id = "x8_look_2", when = { race = "Tauren" }, text = "For what kind of home you came from, though I think I can guess: you walk as the plains people do, as if the ground might bruise. Tell me, is there green where you were born?" },
      },
      choices = {
        { text = "Yes, endless green. I'd like to see it again.", next = "BACK", reply = "Then hold on to it, and let it teach your hands what Felwood has forgotten.", fx = { trait = { kind = 1 } } },
        { text = "Stone and smoke, mostly. Green is something I've learned since.", next = "x8_look2" },
      },
    },
    x8_look2 = {
      lines = {
        { id = "x8_look2_1", text = "You are like the saplings that sprout from a burnt stump, and they are the strongest of all, little one. Remember that when we reach the clean places, for they need people who know how to grow from ash." },
      },
      choices = {
        { text = "I'll remember, Arei.", next = "BACK" },
      },
    },

    hello = {
      lines = {
        { id = "h_default", key = true, text = "I am Arei, and I stood in this forest when it was green and peaceful, before the Legion came. The infernals and the skull of Gul'dan spared nothing here, and even as a spirit I am bound to bear what this land suffers." },
        { id = "h_free", tags = { "news" }, when = { questActive = TODO_QUEST("Ancient Spirit") },
          text = "Lead me out of this place, little one, toward the east, where the trees are still whole. Once I am free, find the druid Kayneth Stillwind at Forest Song, and tell him what you have done." },
        { id = "h_druid", when = { class = "DRUID" },
          text = "So one of Cenarius's own comes to listen to an old tree. Few of your kind walk Irontree now, and those who do weep, which is right, but it does not heal anything." },
        { id = "h_nelf", when = { race = "NightElf" },
          text = "A child of the kaldorei. Your people planted the seeds my kin grew from, long ago, and now the seeds are poisoned, and I do not blame you for it." },
      },
      again = {
        { id = "h_again", text = "I am patient, little one, though this place is not." },
        { id = "h_again2", text = "A spirit has more time than it wants." },
      },
      choices = {
        { text = "What was Felwood like before?", next = "before" },
        { text = "Something terrible happened to you here.", next = "fall" },
        { text = "Where do you want to go?", next = "home" },
        { text = "What did the flute do to you?", next = "flute" },
        { text = "Can Felwood be healed?", next = "xdruid", when = { class = "DRUID" } },
        { text = "I carry what burned this place, and I'll still lead you home.", next = "xlock", when = { class = "WARLOCK" } },
        { text = "What do you remember of your own fall?", next = "w_fall" },
        { text = "Do you feel it when fel creatures come near?", next = "x8_fel" },
        { text = "You keep watching me, Arei. What are you looking for?", next = "x8_look" },
        { text = "Rest a while, Arei.", next = "END" },
      },
    },
    before = {
      lines = {
        { id = "b_default", text = "Streams ran clear through meadows of tall grass, and the summer sun was gentle because the wind always tempered it. The songbirds were so loud in the mornings that the young treants complained of it." },
      },
      choices = {
        { text = "It sounds beautiful.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    fall = {
      lines = {
        { id = "f_default", text = "The demons came through these woods on their way to the mountain, and the skull of Gul'dan poisoned everything it touched. My kin and I fought, and we fell, and the sickness took our bodies and twisted them into the things you see walking Irontree now." },
      },
      choices = {
        { text = "So the corrupted ancients are your kin.", next = "fall_kin" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    fall_kin = {
      lines = {
        { id = "fk_default", text = "They were, and some still are, in whatever remains of them beneath the bark. The druids at the Emerald Sanctuary have been putting them to rest, one by one, which is a kindness, though it is a hard one to watch." },
      },
      choices = {
        { text = "Is it really a kindness?", next = "fall_mercy" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    fall_mercy = {
      big = true,
      lines = {
        { id = "fm_default", text = "A tree that cannot be healed should be cut, so that the rest of the forest can grow. I would rather my kin be ended cleanly than walk on in pain, but I do not ask you to agree with an old tree." },
      },
      choices = {
        { text = "Ending suffering is mercy. I agree.", next = "BACK", reply = "You understand, then, and I am grateful. I would want the same, if the poison ever reached my heart.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Some might still be saved. Cutting is too easy.", next = "BACK", reply = "Perhaps some might, and I hope you find them. But do not mistake hope for healing, little one.", fx = { align = { light = -1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    home = {
      lines = {
        { id = "ho_default", text = "Away from here, to the east and south, where Ashenvale's trees still remember what it is to be whole. Once I am free of this place, I can finally rest." },
      },
      choices = {
        { text = "Who will I find there?", next = "kayneth" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    kayneth = {
      lines = {
        { id = "k_default", text = "A druid named Kayneth Stillwind, at Forest Song. He will understand what you have done, and he will see that it is remembered." },
      },
      choices = {
        { text = "I'll find him.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    flute = {
      lines = {
        { id = "fl_default", text = "The satyrs used that flute to bind my kin, and the druid Eridan Bluewind broke the binding with the water of Elune. Now it only calls and does not bind, which is why I could come to you as myself." },
      },
      choices = {
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    xdruid = {
      big = true,
      lines = {
        { id = "xd_default", text = "One day, perhaps, if enough of you keep trying, and every kind deed here is a seed. But I have watched druids weep over this forest for years, and weeping is not the same as tending." },
      },
      choices = {
        { text = "Then I'll tend it patiently, root by root.", next = "BACK", reply = "Patience makes a seed of you, little one, and the forest will remember you. I will show you where the first roots should go.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Then burn the worst of it and let it regrow.", next = "BACK", reply = "Fire has been tried before, and Felwood remembers it as a wound. I would not see it burned again.", fx = { align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    xlock = {
      lines = {
        { id = "xl_default", text = "Lead me, and I will follow, and neither of us will speak of it. The forest has been harmed by worse than you, and helped by fewer." },
      },
      choices = {
        { text = "Thank you, Arei.", next = "BACK", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w_fall = {
      lines = {
        { id = "w_fall_default", text = "The heat first, and then the green fire running along my roots like water. I tried to hold my branches up so that the birds could leave, and most of them did. When the fire reached my heart, I stopped feeling the birds at all." },
      },
      choices = {
        { text = "The birds got away?", next = "w_fall2" },
        { text = "That must have been terrible.", next = "BACK", reply = "It was, little one, and it still is. But most of the birds flew, and I hold on to that." },
      },
    },
    w_fall2 = {
      lines = {
        { id = "w_fall2_default", text = "Most of them. Some come back, even now, and sit on what is left of me, and I cannot feel them, but I can see them. They are the only things in this forest that look at me without fear. I would like them to have somewhere better to sit." },
        { id = "w_fall2_w1", when = { class = "DRUID" }, text = "You have worn a bird's shape, perhaps. Then you will understand why I held my branches up. A tree is only a perch, in the end, and a perch should not burn." },
      },
      choices = {
        { text = "Then let's find them a better place.", next = "BACK", fx = { trait = { kind = 1 } } },
        { text = "Rest a while, Arei.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I was an ancient of this forest, a guardian among many. Now I am a memory with roots." } },
    advice = { { id = "tp_ad", text = "Every kind deed here is a seed, little one. Plant as many as you can before you leave." } },
    burning_legion = { { id = "tp_bl", text = "The Legion passed through here once, and the forest will remember it longer than any of you will live." } },
    cenarion_circle = { { id = "tp_cc", text = "The druids try, and I love them for it. They are young, even the old ones." } },
    nordrassil = { { id = "tp_nordrassil", text = "Nordrassil is the mother of every tree that stood in this forest, and I felt it groan when the demons came. I would give my last root to feel it whole again." } },
    emerald_dream = { { id = "tp_emerald_dream", text = "I dreamed green once, as all the ancients do, before the fel came into my roots. Now I dream of fire, and I do not sleep if I can help it." } },
    timbermaw = { { id = "tp_timbermaw", text = "The Timbermaw are the last of this forest's children with clear eyes. I watched their cousins go mad, and I could do nothing, and I remember every one of them." } },
    scourge = { { id = "tp_scourge", text = "The Legion's dead marched through this forest on their way to Hyjal, and the ground still carries their rot. I can feel it, deep, where the roots go." } },
    _none = { { id = "tp_none", text = "That is not a thing a tree would know, little one." } },
  },
}
