-- The Argent Dawn and the Scourge invasion in the capitals and at the shards.
local P = RPGDialogueAPI:Pack("rpgd.world")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Argent Recruiter — Light's Hope Chapel
P:NPC {
  key = "event_argent_recruiter", id = TODO_NPC("Argent Recruiter"), name = "Argent Recruiter",
  title = "The Argent Dawn", role = "questgiver", tier = "quest",
  impression = {
    first = "A call to arms snaps in the wind.",
    third = "{name} spoke with Argent Recruiter.",
  },
  greetings = {
    { id = "g_first", text = "The Argent Dawn needs hands at Light's Hope Chapel." },
    { id = "g_back", when = { metBefore = true }, text = "Good to see you made it back in one piece." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "The Argent Dawn needs hands at Light's Hope Chapel. Can you take an announcement east?" },
        { id = "h_return", when = { metBefore = true }, text = "Come and see me before you set off again. We've had word from the chapel." },
      },
      again = { { id = "h_again", text = "What else do you need to know?" }, { id = "h_more", text = "Speak up while I have a moment." } },
      choices = {
        { text = "Who should receive it?", next = "detail" },
        { text = "How far east?", next = "place" },
        { text = "Will the Alliance be there?", next = "story" },
        { text = "What if the seal gets wet?", next = "closer", when = { questActive = TODO_QUEST("Light's Hope Chapel") } },
        { text = "Light keep you.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "The Keeper of the Rolls at the chapel. He keeps the names of those who answer the call." } },
      choices = {
        { text = "Why send paper with a volunteer?", next = "more" },
        { text = "I had another question.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Far across the Eastern Plaguelands, past more ruined farms than I care to count. Take friends." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "You'll see our people under the Argent Dawn's banner beside folk you'd ordinarily meet across a battlefield." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "It's a long journey. Even an honest messenger can forget a name after a bad night on the road." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
        { text = "Light keep you.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "Keep the writing dry if you can. The Keeper can read through most stains." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
        { text = "Light keep you.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "The Dawn has no report on that." } } },
}

-- Argent Scout — Light's Hope Chapel
P:NPC {
  key = "event_argent_scout", id = TODO_NPC("Argent Scout"), name = "Argent Scout",
  title = "The Argent Dawn", role = "questgiver", tier = "quest",
  impression = {
    first = "A map is pinned beneath an orcish dagger.",
    third = "{name} spoke with Argent Scout.",
  },
  greetings = {
    { id = "g_first", text = "The Dawn calls for volunteers in the Eastern Plaguelands." },
    { id = "g_back", when = { metBefore = true }, text = "You made it back. Speak, then." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "The Dawn calls for volunteers in the Eastern Plaguelands. Our scouts can show you the way on this map." },
        { id = "h_return", when = { metBefore = true }, text = "The map is still here if you need another look at the eastern road." },
      },
      again = { { id = "h_again", text = "My ears are open." }, { id = "h_more", text = "Say what you came to say." } },
      choices = {
        { text = "Where do I report?", next = "detail" },
        { text = "What lies on the road?", next = "place" },
        { text = "Will I be fighting beside humans?", next = "story" },
        { text = "What's the safest way to carry this?", next = "closer", when = { questActive = TODO_QUEST("Light's Hope Chapel") } },
        { text = "Strength and honor.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Find the Keeper of the Rolls at Light's Hope Chapel. Put the announcement in his hands." } },
      choices = {
        { text = "Does the Keeper command the scouts?", next = "more" },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "The dead walk openly there. Keep a blade close when you stop to drink." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "If a ghoul has its teeth in your arm, you'll welcome anyone who takes its head off." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "He counts us out and he counts us home. Some days his is the harder duty." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
        { text = "Strength and honor.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "Inside your tunic. If the Scourge wants it, let them come through you first." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
        { text = "Strength and honor.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "Take that to someone who knows." } } },
}

-- Argent Emissary
P:NPC {
  key = "event_argent_emissary", id = TODO_NPC("Argent Emissary"), name = "Argent Emissary",
  title = "The Argent Dawn", role = "soldier", tier = "service",
  impression = {
    first = "A small banner bears the silver sun.",
    third = "{name} spoke with Argent Emissary.",
  },
  greetings = {
    { id = "g_first", text = "Look for our banner when the shadow falls." },
    { id = "g_back", when = { metBefore = true }, text = "Good to see you made it back in one piece." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Look for our banner when the shadow falls. We gather word of the attacks here and send it on to Light's Hope." },
        { id = "h_return", when = { metBefore = true }, text = "Stay by the banner a moment. There may be news from the front." },
      },
      again = { { id = "h_again", text = "What else do you need to know?" }, { id = "h_more", text = "Speak up while I have a moment." } },
      choices = {
        { text = "What shadow do you mean?", next = "detail" },
        { text = "Where can I help?", next = "place" },
        { text = "Light keep you.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "A Scourge necropolis hangs above the land and the dead gather beneath it. Look for the runes on the ground." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Ask the Dawn's officers which roads are under attack. The map changes faster than a rider can carry it." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "Light keep you.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "The Dawn has no report on that." } } },
}

-- Argent Quartermaster — Argent Dawn Gloves
P:NPC {
  key = "event_argent_quartermaster", id = TODO_NPC("Argent Quartermaster"), name = "Argent Quartermaster",
  title = "The Argent Dawn", role = "questgiver", tier = "quest",
  impression = {
    first = "A clean pair of gloves rests atop a locked chest.",
    third = "{name} spoke with Argent Quartermaster.",
  },
  greetings = {
    { id = "g_first", text = "The Dawn issues supplies to those who've stood beneath the necropolis." },
    { id = "g_back", when = { metBefore = true }, text = "Good to see you made it back in one piece." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "The Dawn issues supplies to those who've stood beneath the necropolis. Keep your Necrotic Runes apart from your coin." },
        { id = "h_return", when = { metBefore = true }, text = "Mind that chest again. I'm keeping the runes under lock now." },
      },
      again = { { id = "h_again", text = "What else do you need to know?" }, { id = "h_more", text = "Speak up while I have a moment." } },
      choices = {
        { text = "What can I get for the runes?", next = "detail" },
        { text = "Who authorises the exchange?", next = "place" },
        { text = "What about that tabard?", next = "story" },
        { text = "What do you recommend for a blade?", next = "closer", when = { class = "WARRIOR" } },
        { text = "Light keep you.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "We have gloves, potions, consecrated stones and blessed oil. Ask for what you need against the dead." } },
      choices = {
        { text = "Why keep runes away from the coins?", next = "more" },
        { text = "I had another question.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Report to Commander Helleran at Light's Hope Chapel about the fighting under the necropolis first." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "It bears the sun of the Argent Dawn. Wear it where a frightened traveller can see help coming." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "I counted one into a soldier's pay once. He came back pale as a sheet with the whole purse on the end of a stick." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
        { text = "Light keep you.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "A consecrated sharpening stone. Put a good edge on it before the alarm sounds." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
        { text = "Light keep you.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "The Dawn has no report on that." } } },
}

-- Argent Outfitter — Major Mana Potion
P:NPC {
  key = "event_argent_outfitter", id = TODO_NPC("Argent Outfitter"), name = "Argent Outfitter",
  title = "The Argent Dawn", role = "questgiver", tier = "quest",
  impression = {
    first = "Two potion bottles hang in a sling of their own.",
    third = "{name} spoke with Argent Outfitter.",
  },
  greetings = {
    { id = "g_first", text = "Bring your Necrotic Runes over here." },
    { id = "g_back", when = { metBefore = true }, text = "You made it back. Speak, then." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Bring your Necrotic Runes over here. I have supplies for those who fight under the shadow of the Scourge." },
        { id = "h_return", when = { metBefore = true }, text = "I saved a place at the front of the table for the next lot of runes." },
      },
      again = { { id = "h_again", text = "My ears are open." }, { id = "h_more", text = "Say what you came to say." } },
      choices = {
        { text = "Do you have anything for wounds?", next = "detail" },
        { text = "Where do I report first?", next = "place" },
        { text = "What else do you carry?", next = "story" },
        { text = "What have you got for a mage?", next = "closer", when = { class = "MAGE" } },
        { text = "Strength and honor.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "A major healing potion is a good friend when the priest has both hands full. Keep it where you can reach it." } },
      choices = {
        { text = "How do you keep the bottles whole?", next = "more" },
        { text = "There was something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Speak to Commander Helleran at Light's Hope. He needs word of your fight beneath the necropolis." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "Gloves, sharpening stones and wizard oil, among other things. A sharp blade and a clear head will take you far." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "Each rides in its own loop of hide. Most of the ones I've lost were broken by other bottles." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
        { text = "Strength and honor.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "Blessed wizard oil and a good strong mana potion. Take care which one you put to your lips." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "Strength and honor.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "Take that to someone who knows." } } },
}

-- Cultist Engineer
P:NPC {
  key = "event_cultist_engineer", id = TODO_NPC("Cultist Engineer"), name = "Cultist Engineer",
  role = "worker", tier = "service",
  impression = {
    first = "A cultist traces the fracture with both hands.",
    third = "{name} spoke with Cultist Engineer.",
  },
  greetings = {
    { id = "g_first", text = "Back away from the shard." },
    { id = "g_back", when = { metBefore = true }, text = "You venture here again, mortal?" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Back away from the shard. Each moment you keep me from my work weakens the master's hold." },
        { id = "h_return", when = { metBefore = true }, text = "The fissure has widened while we spoke. Let me work." },
      },
      again = { { id = "h_again", text = "Speak while you may." }, { id = "h_more", text = "I await your question." } },
      choices = {
        { text = "Can you mend it?", next = "detail" },
        { text = "What master do you serve?", next = "place" },
        { text = "I've heard enough.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "The crystal will drink what we give it. Even now you stand within reach of the circle." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Look up, fool. His citadel has blotted out your sun." } },
      choices = {
        { text = "I had another question.", next = "BACK" },
        { text = "I've heard enough.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "That knowledge is denied you." } } },
}

-- Guard Didier — Writ of Safe Passage
P:NPC {
  key = "event_guard_didier", id = TODO_NPC("Guard Didier"), name = "Guard Didier",
  title = "Brotherhood of the Light", role = "soldier", tier = "quest",
  impression = {
    first = "A folded writ bears a fresh signature.",
    third = "{name} spoke with Guard Didier.",
  },
  greetings = {
    { id = "g_first", text = "Keep the writing on this writ dry." },
    { id = "g_back", when = { metBefore = true }, text = "Good to see you made it back in one piece." },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "Keep the writing on this writ dry. The last messenger arrived at the chapel with a perfectly legible seal and a blank page." },
        { id = "h_return", when = { metBefore = true }, text = "The next dispatch is nearly ready. Have you seen the commander?" },
      },
      again = { { id = "h_again", text = "What else do you need to know?" }, { id = "h_more", text = "Speak up while I have a moment." } },
      choices = {
        { text = "Who needs to see the writ?", next = "detail" },
        { text = "Will it get me through the lines?", next = "place" },
        { text = "Where do you keep your copy?", next = "story" },
        { text = "Any word for the commander?", next = "closer", when = { questActive = TODO_QUEST("Writ of Safe Passage") } },
        { text = "Light keep you.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "Dispatch Commander Metz at Light's Hope Chapel. Put it in his hands if you can." } },
      choices = {
        { text = "Does Metz know you?", next = "more" },
        { text = "I had another question.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "Our people will recognise the seal. The Scourge pays rather less attention to paperwork." } },
      choices = {
        { text = "There was something else.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "Under my armour, in a flap of oiled leather. A guard soon learns what rain can do to orders." } },
      choices = {
        { text = "May I ask something else?", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "He knows my signature, which is what counts when a stranger arrives with a writ." } },
      choices = {
        { text = "One more thing, if I may.", next = "BACK" },
        { text = "Light keep you.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "Tell him Didier still has a pen and would appreciate a little more ink." } },
      choices = {
        { text = "Let me ask about something else.", next = "BACK" },
        { text = "Light keep you.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "The Dawn has no report on that." } } },
}

-- Cracked Necrotic Crystal — Cracked Necrotic Crystal
P:NPC {
  key = "event_cracked_necrotic_crystal", id = TODO_NPC("Cracked Necrotic Crystal"), name = "Cracked Necrotic Crystal",
  role = "quiet", tier = "quest",
  nonverbal = true,
  impression = {
    first = "A hairline fracture divides the runes.",
    third = "{name} paused beside Cracked Necrotic Crystal.",
  },
  greetings = {
    { id = "g_first", text = "*A cracked crystal gives off a sickly light.*" },
    { id = "g_back", when = { metBefore = true }, text = "*You recognise the markings.*" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "*A cracked crystal gives off a sickly light. Each pulse catches on the broken edge before fading.*" },
        { id = "h_return", when = { metBefore = true }, text = "*Light seeps through another hairline crack in the crystal.*" },
      },
      again = { { id = "h_again", text = "*You draw back for a better view.*" }, { id = "h_more", text = "*There is more to see.*" } },
      choices = {
        { text = "I trace the crack with my eyes.", next = "detail" },
        { text = "I compare it with the circle.", next = "place" },
        { text = "I listen closely.", next = "story" },
        { text = "I consider who needs to see this.", next = "closer", when = { questActive = TODO_QUEST("Cracked Necrotic Crystal") } },
        { text = "I step away.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "*The fracture runs all the way through the central rune. A fine powder clings to the opening.*" } },
      choices = {
        { text = "I watch the next pulse.", next = "more" },
        { text = "I turn my attention elsewhere.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "*The same angular strokes appear on the ground around the encampment. One is reversed on the stone.*" } },
      choices = {
        { text = "I look again.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "*There is a thin whine under the noise of the fighting, as if a bowstring were being drawn too tight.*" } },
      choices = {
        { text = "I step back a little.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "*Light escapes along the fault and leaves a bright afterimage in the shape of the rune.*" } },
      choices = {
        { text = "I take a closer look.", next = "BACK" },
        { text = "I step away.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "*Lieutenant Orrin outside Stormwind's gates is collecting evidence of the Scourge incursion.*" } },
      choices = {
        { text = "I turn my attention elsewhere.", next = "BACK" },
        { text = "I step away.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "*Nothing here sheds light on that.*" } } },
}

-- Faint Necrotic Crystal — Faint Necrotic Crystal
P:NPC {
  key = "event_faint_necrotic_crystal", id = TODO_NPC("Faint Necrotic Crystal"), name = "Faint Necrotic Crystal",
  role = "quiet", tier = "quest",
  nonverbal = true,
  impression = {
    first = "Faint green light struggles through a cloudy surface.",
    third = "{name} paused beside Faint Necrotic Crystal.",
  },
  greetings = {
    { id = "g_first", text = "*The crystal is almost dark.*" },
    { id = "g_back", when = { metBefore = true }, text = "*You recognise the markings.*" },
  },
  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", text = "*The crystal is almost dark. A dim point near the centre brightens and fades in an uneven rhythm.*" },
        { id = "h_return", when = { metBefore = true }, text = "*A last green pulse glimmers deep within the stone.*" },
      },
      again = { { id = "h_again", text = "*You draw back for a better view.*" }, { id = "h_more", text = "*There is more to see.*" } },
      choices = {
        { text = "I shade it from the light.", next = "detail" },
        { text = "I study the lines.", next = "place" },
        { text = "I hold still and listen.", next = "story" },
        { text = "I recall the officer in the courtyard.", next = "closer", when = { questActive = TODO_QUEST("Faint Necrotic Crystal") } },
        { text = "I step away.", next = "END" },
      },
    },
    detail = {
      lines = { { id = "detail_answer", text = "*A second point appears beside the first. Thin lines spread from both towards the edge.*" } },
      choices = {
        { text = "I count the pulses.", next = "more" },
        { text = "I turn my attention elsewhere.", next = "BACK" },
      },
    },
    place = {
      lines = { { id = "place_answer", text = "*They bend at the same angles as the marks in the Scourge summoning circles.*" } },
      choices = {
        { text = "I look again.", next = "BACK" },
      },
    },
    story = {
      lines = { { id = "story_answer", text = "*The hum is barely audible except in the moment before the light returns.*" } },
      choices = {
        { text = "I step back a little.", next = "BACK" },
      },
    },
    more = {
      lines = { { id = "more_answer", text = "*The second point flashes later each time. Whatever draws on this stone is losing its hold.*" } },
      choices = {
        { text = "I take a closer look.", next = "BACK" },
        { text = "I step away.", next = "END" },
      },
    },
    closer = {
      lines = { { id = "closer_answer", text = "*Lieutenant Rukag in the courtyard of the Undercity would want to examine this stone before the light fails.*" } },
      choices = {
        { text = "I turn my attention elsewhere.", next = "BACK" },
        { text = "I step away.", next = "END" },
      },
    },
  },
  topics = { _none = { { id = "tp_none", text = "*Nothing here sheds light on that.*" } } },
}
