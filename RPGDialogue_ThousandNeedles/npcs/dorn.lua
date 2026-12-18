-- Dorn Plainstalker, waiting in a small cave in the Weathered Nook above the Needles. Voice: bibles/dorn.md
-- A cryptic tauren who tests spirit, body and mind, beginning with a leap nobody wants to take.
local P = RPGDialogueAPI:Pack("rpgd.thousandneedles")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "dorn", id = TODO_NPC("Dorn Plainstalker"), name = "Dorn Plainstalker",
  bible = "bibles/dorn.md", role = "questgiver", tier = "quest",
  temper = { "calm" }, values = { "wise", "patient" },
  notices = { "class", "level" },
  impression = {
    first = "He speaks as if he already knows how each test will end.",
    third = "{name} met Dorn Plainstalker in the Weathered Nook, the cryptic tauren who sets tests of faith, endurance, strength and lore.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Welcome back to the Nook, friend. Few return, and fewer return with the patience to listen, as you do." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You have returned. The Earth Mother's quieter gifts are for those who listen, and I am not sure you do." },
    { id = "g_nook", text = "You've found the Nook. Most walk right past it, as most walk past the Earth Mother's quieter gifts, which tells me something about you already." },
    { id = "g_faith", when = { questActive = TODO_QUEST("Test of Faith") }, text = "The planks overlook the Needles. Step off them, if you have faith." },
    { id = "g_endurance", when = { questActive = TODO_QUEST("Test of Endurance") }, text = "The Roguefeather Den, west of Freewind. Take friends, and bring me Grenka's claw." },
    { id = "g_strength", when = { questActive = TODO_QUEST("Test of Strength") }, text = "Your body has endured. Now show me it can overcome." },
    { id = "g_lore", when = { questActive = TODO_QUEST("Test of Lore") }, text = "The mind is the last of the facets, and the longest road. Follow it where it leads you." },
    { id = "g_away", when = { away = 14 }, text = "{away} away, and you return. That was not certain, and I'm glad of it." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 6 }, text = "You've changed since you stood on my planks. The body shows it, and I suspect the spirit does too." },
  },

  notice = {
    { id = "n_shaman", cat = "class", when = { class = { "SHAMAN", "DRUID", "PRIEST" } },
      text = "You already listen to things others can't hear. The test of faith may be easier for you, or it may be much harder." },
    { id = "n_young", cat = "level", when = { maxLevel = 24 },
      text = "You're young to have found me. The tests will wait for you, {class}; they're patient, and so am I." },
  },

  start = "hello",
  nodes = {
    x8_pass = {
      lines = {
        { id = "x8_pass_1", text = "Fewer than have tried, and more than you might think. Some came back years later to tell me what they had become, and some I never saw again, and I have learned not to decide which of those was the better ending." },
        { id = "x8_pass_2", when = { minLevel = 30 }, text = "Fewer than have tried, and you are further along the road than most who come here, {class}. Some came back years later to tell me what they had become, and some I never saw again, and I do not decide which was the better ending." },
      },
      choices = {
        { text = "What did they become?", next = "x8_pass2" },
        { text = "Not knowing must be hard.", next = "BACK", reply = "It was, once. Now I let the Earth Mother keep the ones I lost track of; she is better at counting than I am." },
        { text = "The tests can speak for themselves. Something else.", next = "BACK" },
      },
    },
    x8_pass2 = {
      lines = {
        { id = "x8_pass2_1", text = "Healers, some of them, and chieftains, and one a wanderer who walked so far that the Earth Mother's name meant nothing where she went. Each of them carried the same three answers in a different shape, which is what the tests are for." },
      },
      choices = {
        { text = "Then I'll find my own shape.", next = "BACK" },
      },
    },
    x8_facet = {
      lines = {
        { id = "x8_facet_1", text = "Worry is too strong a word, but I will answer the question you meant to ask. Every traveller trusts one part of themselves more than the others, so tell me: which do you trust least, your spirit, your body or your mind?" },
      },
      choices = {
        { text = "My spirit. I'm never sure what I believe.", next = "BACK", reply = "Then the leap will teach you more than the other tests. Step lightly.", fx = { trait = { skeptical = 1 } } },
        { text = "My mind. I act before I think.", next = "BACK", reply = "Then lore will be your hardest trial, and your most useful.", fx = { trait = { brave = 1 } } },
        { text = "I trust all three equally.", next = "x8_facet2" },
      },
    },
    x8_facet2 = {
      lines = {
        { id = "x8_facet2_1", text = "Very wise or very young, and the Needles will tell us which. Come back when one of them has failed you, {class}, and we will talk again, more honestly." },
      },
      choices = {
        { text = "I'll come back when I'm humbler.", next = "BACK" },
      },
    },

    dd_falling = {
      lines = {
        { id = "dd_fa_default", text = "It means you found the edge of the world and stepped over it, as we all must sometime. Some fall because they trusted too little, and some because they trusted too much, and the Nether waits patiently for both. Which were you?" },
      },
      choices = {
        { text = "I trusted too much. I'll be more careful.", next = "BACK", reply = "Careful is good, but don't let it become fear. Faith without caution is foolish, and caution without faith is a cage.", fx = { align = { order = 1 } } },
        { text = "Too little. I'll leap with more faith next time.", next = "BACK", reply = "Bold, and perhaps wise, though only the Nether knows. Come back to me when you're ready to test that faith again.", fx = { align = { order = -1 } } },
        { text = "Let's speak of something else, Dorn.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_falling", when = { deathCause = "falling" },
          text = "You fell, and not in my test, I think. The body falls when the spirit hesitates, so tell me: did you hesitate, or did the ground simply rise to meet you?" },
        { id = "h_default", key = true, text = "So you've sought me out, or perhaps something brought you to me. Many facets make up a being: the spirit, the body and the mind. I test them, if you'll let me, and those who fail learn how vast the Nether is." },
        { id = "h_before", when = { questBefore = TODO_QUEST("Test of Faith") },
          text = "If you agree, I'll test some of the facets within you. Pass, and you'll grow stronger, and fail, and you'll learn how vast the Nether is. The first test is of faith, and it begins at the edge of those planks." },
        { id = "h_faith_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("Test of Faith"), days = 3 } },
          text = "You took the leap with no promise that you would live. We only see how strong our spirits are when we face something we can't foresee, and yours held." },
        { id = "h_endurance_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("Test of Endurance"), days = 3 } },
          text = "Grenka was powerful, and you outlasted her. You've shown strength of spirit and endurance of body, and the next test is waiting for you." },
        { id = "h_final", when = { questDone = TODO_QUEST("Final Passage") },
          text = "Spirit, body and mind, all tested and all found sound. You don't need me anymore, though I'll still be here, watching the Needles." },
      },
      again = {
        { id = "h_again", text = "Be careful, young one, for the questions you pick are a test too." },
        { id = "h_again2", text = "The Nook is quiet, and so am I, and the wind in the Needles is in no hurry either." },
      },
      choices = {
        { text = "I fell and died, Dorn. What does that mean?", next = "dd_falling", when = { deathCause = "falling" } },
        { text = "What do your tests show that the elders can't?", next = "why" },
        { text = "Tell me about the leap.", next = "leap" },
        { text = "Something must come after the tests.", next = "after" },
        { text = "What happens to those who fail your tests, Dorn?", next = "nether" },
        { text = "I took the leap. Why did I live?", next = "lived", when = { questDone = TODO_QUEST("Test of Faith") } },
        { text = "I'm ready to be tested.", next = "BUSINESS", when = { ["not"] = { questDone = TODO_QUEST("Final Passage") } } },
        { text = "Why do you live out here in the Nook, alone?", next = "w7_nook" },
        { text = "Have many passed all your tests?", next = "x8_pass" },
        { text = "Which facet of me worries you most?", next = "x8_facet" },
        { text = "Farewell, Dorn.", next = "END" },
      },
    },
    w7_nook = {
      lines = {
        { id = "w7_nook_l1", text = "At Freewind they ask me questions all day. Here only the wind asks, and the wind is happy to wait for the answer; the Needles speak more clearly when no one else is talking." },
      },
      choices = {
        { text = "What do the Needles say to you?", next = "w7_nook2" },
        { text = "You hide from people.", next = "w7_nook3" },
        { text = "I have another question for you, Dorn.", next = "BACK" },
      },
    },
    w7_nook2 = {
      lines = {
        { id = "w7_nook2_l1", text = "That everything falls eventually, the spires as well as the climbers, and that the falling is not the end of anything. That is why I ask people to leap; the Needles have been teaching me the same lesson for years, and I am only passing it on." },
        { id = "w7_nook2_l2", when = { class = { "SHAMAN", "DRUID" } }, text = "You hear them too, or you will. They say the earth was once a seabed, that the spires are its bones, and that bones can stand a long time after the flesh is gone. I pass the lesson on through the leap." },
      },
      choices = {
        { text = "A strange lesson.", next = "BACK", reply = "The best ones are. The plain ones you forget by evening." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    w7_nook3 = {
      lines = {
        { id = "w7_nook3_l1", text = "Perhaps I do, and perhaps you came looking for someone who hides. Either way, you are here, and I am here, and that is enough of a meeting." },
      },
      choices = {
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    why = {
      lines = { { id = "w_default", text = "Some facets a people's traditions can measure, and some we can only hope are there. My tests are for the second kind, the things the elders can't see in you and you might not see in yourself, as the Earth Mother sees the seed before the grass." } },
      choices = {
        { text = "And what if I don't believe in any of it?", next = "believe" },
        { text = "I'd like to talk about something else, Dorn.", next = "BACK" },
      },
    },
    believe = {
      lines = { { id = "b_default", text = "It doesn't always matter what you believe. It matters that you believe in something, because a spirit with nothing to stand on falls whether there are planks under it or not." } },
      choices = {
        { text = "Then what should I believe in?", next = "believe_end" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    believe_end = {
      big = true,
      lines = { { id = "be_default", text = "That's not mine to give you. The Earth Mother, the Light, your own two hands, or the friend beside you; I've seen all of them hold, and I've seen all of them fail the ones who held them loosely." } },
      choices = {
        { text = "Then I'll hold my faith tightly.", next = "BACK", reply = "Then hold it, and it will hold you, and the next test will show us both whether your grip is as strong as your words.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "Faith that has to be gripped isn't worth much.", next = "BACK", reply = "You may be right, young one, but I have seen loose faith slip away in the first hard wind, so I will wait and see.", fx = { align = { order = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    leap = {
      lines = { { id = "l_default", text = "There are planks at the cliff's edge, and below them the Needles and a long fall. Step off, and you'll find out what your faith is made of before you reach the bottom." } },
      choices = {
        { text = "That sounds like a good way to die.", next = "BACK", fx = { trait = { cautious = 1 } } },
        { text = "I'll take the leap.", next = "BACK", fx = { trait = { brave = 1 } } },
      },
    },
    after = {
      lines = { { id = "a_default", text = "Endurance against the Roguefeather harpies, then strength, then lore, which will take you to Braug Dimspirit in Stonetalon and further than that. Each test asks something different, and none of them ask what you expect." } },
      choices = { { text = "That's a long road. Something else.", next = "BACK" } },
    },
    nether = {
      lines = { { id = "n_default", text = "They learn how vast the Nether is. Some who come here go on to see places no tauren has a name for, and some only learn how small they are, and both are lessons." } },
      choices = {
        { text = "That's not much of an answer.", next = "BACK", fx = { trait = { witty = 1 } } },
        { text = "I'd rather be the first kind.", next = "BACK", fx = { trait = { brave = 1 } } },
      },
    },
    lived = {
      lines = { { id = "li_default", text = "Did you think the test was the landing? You leapt, and that was the whole of it. Your mind is open, and your spirit is ready for what is to come, and that's all I'll tell you about it." } },
      choices = { { text = "Then test me further.", next = "BACK", fx = { affinity = 2 } } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I'm a tauren who sits in a cave and tests travelers. Where I came from matters less than where you're going." } },
    advice = { { id = "tp_ad", text = "When you don't know what's below you, step anyway, but step on purpose." } },
    earth_mother = { { id = "tp_earth_mother", text = "The Earth Mother tests every one of her children, and I only pass her tests along. Spirit, body and mind, and she watches how you take each one." } },
    cairne = { { id = "tp_cairne", text = "Cairne passed every test the Earth Mother set him, and he still says he is learning. Remember that when you reach the test of lore." } },
    centaur = { { id = "tp_centaur", text = "The Galak believe the canyons belong to them, and they test anyone who walks here with a spear. Their tests are simpler than mine, and much less kind." } },
    razorfen = { { id = "tp_razorfen", text = "The quilboar warrens at the canyon's northern edge have grown cold, and the dead walk among the thorns now. Whoever passes my tests may find a harder one waiting there." } },
    _none = { { id = "tp_none", text = "That's not one of the facets I test. Ask at Freewind Post, and walk with the Earth Mother on the way." } },
  },
}
