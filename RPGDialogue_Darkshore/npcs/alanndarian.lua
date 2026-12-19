-- Alanndarian Nightsong of Auberdine: strider stew and the sickly deer (0.72.0). Voice: bibles/alanndarian.md
-- Classic: Easy Strider Living; The Principal Source (turn-in), Gathering the Cure, Curing the Sick (with the Cenarion Circle).
local P = RPGDialogueAPI:Pack("rpgd.darkshore")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "alanndarian", id = TODO_NPC("Alanndarian Nightsong"), name = "Alanndarian Nightsong",
  bible = "bibles/alanndarian.md", role = "questgiver", tier = "quest",
  communities = { "auberdine" }, temper = { "warm", "brisk" }, values = { "healing", "hospitality" },
  notices = { "craft", "hunger" },
  impression = {
    first = "She feeds anyone who sits still long enough.",
    third = "{name} met Alanndarian Nightsong of Auberdine, a cook with a secret strider stew who is working with the Cenarion Circle to cure Darkshore's sickly deer.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ishnu-alah, {name}! Come and sit; the stew is nearly ready, and I always cook a little better with a friend to taste it." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ishnu-alah. The stew's for those who pay, and for those who've brought strider meat, so which are you today?" },
    { id = "g_hello", text = "Ishnu-alah! Do you smell that? Fresh strider stew, my own recipe, and no, you can't have it for free, not even by Elune's grace." },
    { id = "g_strider", when = { questActive = TODO_QUEST("Easy Strider Living") }, text = "The pot is empty and I'm hungry, {name}! Strider meat, five good cuts, if you please." },
    { id = "g_cure", when = { questActive = TODO_QUEST("Gathering the Cure") }, text = "Earthroot and lunar fungus, and mind the moonkin in those caves. They've been short-tempered lately." },
    { id = "g_deer", when = { questActive = TODO_QUEST("Curing the Sick") }, text = "Ten doses, ten deer. Every one you reach is one less I lie awake over." },
    { id = "g_away", when = { away = 14 }, text = "Off for {away}, were you? The stew's been made and eaten three times since. Sit down; there's a fourth." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "Look at you, grown broad as a strider since you first fetched meat for my pot. I'd like to think my stew had something to do with it." },
    { id = "g_word_helped", when = { word = "helped" }, text = "The fishermen on the dock say you've been helping out, and the rest of Auberdine will catch up soon enough. Come and eat; you've earned it." },
  },

  notice = {
    { id = "n_cook", cat = "craft", when = { profession = "Cooking" },
      text = "A cook! Then you'll know to brown the strider before it ever sees the water. Don't tell anyone I told you." },
    { id = "n_herb", cat = "craft", when = { profession = "Herbalism" },
      text = "You're an herbalist, aren't you? Then I'll never have to beg anyone for earthroot again, if you'll be my friend." },
    { id = "n_hungry", cat = "hunger", when = { maxLevel = 20, resting = true },
      text = "You look half starved, sitting there. Strider stew is the answer to most of life's troubles, and most of Darkshore's too." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true,
          text = "I'm Alanndarian Nightsong. I cook, mostly, and lately I've been doctoring the deer of Darkshore too, because something has made them sick and nobody else was doing it, at least until the Cenarion Circle took an interest." },
        { id = "h_before", when = { questBefore = TODO_QUEST("Easy Strider Living") },
          text = "Perhaps you'd like to learn my strider stew? First prove you can handle the beasts: bring me a few cuts of their meat, and I may be persuaded to show you how it's done." },
        { id = "h_strider_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("Easy Strider Living"), days = 3 } },
          text = "Fantastic meat! Now try a bowl and tell me what you think, and spare me nothing, though if you say it needs salt, we will be having words." },
        { id = "h_source", tags = { "news" }, when = { questActive = TODO_QUEST("The Principal Source") },
          text = "You're the one the Cenarion Circle sent from Moonglade? Wonderful! Have you the water sample Dendrite Starblaze promised me?" },
        { id = "h_source_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("The Principal Source"), days = 3 } },
          text = "By Elune, this water is disgusting, and no wonder the deer are sick. Something is fouling the falls, and through them the whole of Darkshore's water." },
        { id = "h_cure_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("Gathering the Cure"), days = 3 } },
          text = "This is enough for ten good doses of salve, at least to start. Imagine a cure that could undo any poison at all without knowing what it was! I can dream, can't I?" },
        { id = "h_sick_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("Curing the Sick"), days = 5 } },
          text = "The deer by the river are standing straight again, and one ate from my hand this morning. Thank you, {name}, and tell Dendrite that Auberdine thanks the Circle too." },
        { id = "dr_h_lessons", tags = { "news" }, when = { class = "DRUID", questActive = TODO_QUEST("Lessons Anew") },
          text = "Dendrite's letter said a druid would come to learn the cure from a cook, and I laughed so hard I burned the stew. Sit down and pay attention, then, because I only explain it twice." },
        { id = "h_tauren", when = { race = "Tauren" },
          text = "A tauren in Auberdine! Are you here for the Circle too? You must be, because nobody comes this far for the weather." },
      },
      again = {
        { id = "h_again", text = "I've a pot to stir, {name}, so talk while I do it." },
        { id = "h_again2", text = "The deer won't cure themselves, but they can wait a moment." },
      },
      choices = {
        { text = "What's wrong with the deer?", next = "deer" },
        { text = "That strider stew smells better than it has any right to.", next = "stew" },
        { text = "I'm surprised the Cenarion Circle took an interest here.", next = "circle" },
        { text = "Something seems to be fouling Cliffspring Falls.", next = "falls", when = { questDone = TODO_QUEST("The Principal Source") } },
        { text = "Could I heal the deer myself?", next = "heal_a", when = { class = { "DRUID", "PRIEST", "SHAMAN", "PALADIN" } } },
        { text = "Dendrite sent me to learn your cure, Alanndarian.", next = "d_cure", when = { class = "DRUID", minLevel = 14 } },
        { text = "Mathrengyl taught me to draw out poison with a word.", next = "d_power", when = { class = "DRUID", questDone = TODO_QUEST("Power over Poison") } },
        { text = "Have you work for me?", next = "BUSINESS" },
        { text = "Goodbye, Alanndarian.", next = "END" },
      },
    },

    d_cure = {
      lines = { { id = "dr_cure", text = "Earthroot from the hills and lunar fungus from the moonkin caves, ground fine and mixed with clean water, and the clean water is the hard part, because the water here isn't. You druids want to draw poison out with a word, and I don't blame you, but a word won't help if you don't know what you're drawing." } },
      choices = {
        { text = "Teach me the salve properly, then.", next = "BACK", reply = "Good! Bring me earthroot and fungus, and we'll make a cook of you yet.", fx = { affinity = 1 } },
        { text = "Lunar fungus? Does the moon really matter?", next = "d_cure2" },
      },
    },
    d_cure2 = {
      lines = { { id = "dr_cure2", text = "The moonkin say it does, and I've stopped arguing with moonkin, because they're bigger than me and short-tempered lately. It grows only in their caves east of the village, near that old stone where Mathrengyl's young druids go to be knocked over by Lunaclaw, and it cools the blood better than anything I know." } },
      choices = { { text = "Let's speak of something else, Alanndarian.", next = "BACK" } },
    },
    d_power = {
      big = true,
      lines = { { id = "dr_power", text = "With a word! I spent a month learning it with a pestle and a great deal of swearing, and you do it with a word. I'm glad for the deer, truly, but you'll forgive a cook for being a little jealous." } },
      choices = {
        { text = "Your salve came first. I'll remember who taught it.", next = "BACK", reply = "Oh, now you'll make me cry into the stew, and it's salty enough already. Thank you, {name}.", fx = { affinity = 2, align = { honor = 1 } } },
        { text = "A word is quicker than a salve. Times change.", next = "BACK", reply = "Perhaps, and the deer don't care how they're cured. I'll keep my pestle all the same, for the days your word runs out.", fx = { align = { honor = -1 } } },
        { text = "I have another question for you, Alanndarian.", next = "BACK" },
      },
    },
    deer = {
      lines = {
        { id = "de_default", text = "They stagger and grow thin, and their eyes go dull, and then they lie down by the water and don't get up. It started by the river north of here, and now they're sick as far south as the Ashenvale border." },
      },
      choices = {
        { text = "Is it the same madness as the bears?", next = "deer_bears" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    deer_bears = {
      lines = {
        { id = "db_default", text = "Tharnariun, who tends the bears, thinks his bears and my deer share a sickness, and I think he's half right. The water's poisoned, but there's something else at work too, something that wants Darkshore sick." },
      },
      choices = {
        { text = "Something that wants it? Who?", next = "deer_who" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    deer_who = {
      big = true,
      lines = {
        { id = "dw_default", text = "I don't know, and I'm a cook, not a Sentinel. But there are those in Darnassus who see the signs and those who look away, and I know which I'd rather be." },
      },
      choices = {
        { text = "Then I won't look away either.", next = "BACK", reply = "Then there are two of us at least, and Elune knows that is more than there were yesterday. Keep your eyes on the deer, friend.", fx = { align = { order = -1 } } },
        { text = "Darnassus will act when it's sure. Trust the elders.", next = "BACK", reply = "They will, I am sure, in a decade or two, and by then I will have nothing left to cook. Forgive a cook her impatience.", fx = { align = { order = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },

    stew = {
      lines = {
        { id = "st_default", text = "Strider, browned first, then the roots I won't name, and a long slow simmer while I insult the pot. The secret's in the insults, I think; the striders certainly respond to them." },
      },
      choices = {
        { text = "You're keeping the roots a secret?", next = "stew_secret" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    stew_secret = {
      lines = {
        { id = "ss_default", text = "Every cook does, because a cook with no secrets is just someone with a pot. Bring me strider meat and I'll teach you the recipe, roots and all, but not the insults; those you'll have to invent yourself." },
      },
      choices = {
        { text = "That's fair.", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } },
        { text = "Goodbye, Alanndarian.", next = "END" },
      },
    },

    circle = {
      lines = {
        { id = "ci_default", text = "I wrote to Moonglade when the first deer died, and I never expected the druids to answer a cook. Dendrite Starblaze sent a reply, and then he sent helpers, and that's how I came to be mixing salves instead of soups." },
      },
      choices = {
        { text = "Do you trust the Circle?", next = "circle_trust" },
        { text = "Let me take this in another direction.", next = "BACK", fx = { learn = { "cenarion_circle" } } },
      },
    },
    circle_trust = {
      lines = {
        { id = "ct_default", text = "I trust anyone who answers a letter about sick deer. That's a short list in this world, so I'm keeping them on it." },
      },
      choices = {
        { text = "That's a fair rule.", next = "BACK" },
        { text = "Goodbye, Alanndarian.", next = "END" },
      },
    },

    falls = {
      big = true,
      lines = {
        { id = "fa_default", text = "Something in the cave behind the falls, where naga have taken up living. Whatever they're doing in there, it runs out with the water and into every stream in Darkshore." },
      },
      choices = {
        { text = "Then the naga must be driven out.", next = "BACK", reply = "Yes, and may Elune guide whoever does it, for I am a cook and not a Sentinel. I'll have a pot on for them when they come back.", fx = { align = { light = -1 } } },
        { text = "The cure comes first. The deer can't wait.", next = "BACK", reply = "Bless you for thinking of the deer first, because most only think of the naga. The cure, then, and the fighting after.", fx = { align = { light = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    heal_a = {
      lines = {
        { id = "ha_default", text = "You could ease one, I expect, but the sickness comes back with the next drink of water. My salve stays in the blood longer, so take that with you and use your gifts on the ones too far gone for it." },
      },
      choices = {
        { text = "I'll do both, then.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "A cook in Auberdine who got into the doctoring business by accident. The deer don't seem to mind that I'm not qualified." } },
    advice = { { id = "tp_ad", text = "Never drink from a stream in Darkshore until you've seen a deer drink from it and walk away. And eat something, would you?" } },
    cenarion_circle = { { id = "tp_circle", text = "They answer letters, and they send help. I can't say that of most people.", next = "circle" } },
    emerald_dream = { { id = "tp_emerald_dream", text = "The druids tell me the Dream is where the land goes to remember itself whole. I'd settle for Darkshore remembering how to keep its deer healthy." } },
    elune = { { id = "tp_elune", text = "I pray to Elune over every sick fawn I treat, because I don't trust my own hands that much. So far she's been more forgiving of my mistakes than the deer have." } },
    blackfathom = { { id = "tp_blackfathom", text = "The Twilight's Hammer have their temple at Blackfathom, down the coast, and the sickness in my deer seems to come from that direction. I'd rather not think about what that means over supper." } },
    highborne = { { id = "tp_highborne", text = "There are Highborne ruins all over Darkshore, and they make the animals nervous. I've learned to cook upwind of them." } },
    _none = { { id = "tp_none", text = "I've no idea, {name}, but I can tell you how to cook it, whatever it is. My grandmother's recipes go back to Zin-Azshari, and they cover nearly everything." } },
  },
}
