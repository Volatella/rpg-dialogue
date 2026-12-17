-- The Rogues' Quarter's trainers beside Carolyn Ward: Miles Dexter and Gregory Charles. Voices: bibles/<key>.md
local P = RPGDialogueAPI:Pack("rpgd.undercity")
local TODO_NPC = P.TODO_NPC

---------------------------------------------------------------------------
-- Miles Dexter: rogue trainer, a former cutpurse who still counts the room.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_dexter", id = TODO_NPC("Miles Dexter"), name = "Miles Dexter", title = "Rogue Trainer",
  bible = "bibles/uc_dexter.md", role = "trainer", tier = "service",
  communities = { "undercity" }, temper = { "smooth", "wry" }, values = { "cunning" },
  notices = { "stealth", "purse" },
  impression = {
    first = "He guessed what was in my pack, and he was right.",
    third = "{name} met Miles Dexter, a rogue trainer in the Undercity and a former cutpurse of the capital.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Out of the lantern light, there's a good student. You've the look of someone who's been practising, and I like it." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You're standing under the lantern again. I'd half hoped somebody would mistake you for a mark." },
    { id = "g_default", text = "Don't stand under the lantern. It makes you look like a mark, and you're not a mark, are you?" },
    { id = "g_back", when = { metBefore = true }, text = "Back again, and you came in quieter this time. I noticed, even if nobody else did." },
  },

  notice = {
    { id = "n_stealth", cat = "stealth", when = { stealthed = true },
      text = "Nice try. Your left boot creaks, and it's been creaking since the canal." },
    { id = "n_rich", cat = "purse", when = { money = { min = 1000000 } },
      text = "You're carrying a heavy purse into the Rogues' Quarter. That's either very trusting or very foolish, and I'm too fond of you to say which." },
  },

  start = "hello",
  nodes = {
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Miles Dexter. I teach the Dark Lady's rogues the finer points, and I learned them in the capital's markets, one purse at a time, before the plague put me out of business." },
        { id = "h_troll", when = { race = "Troll", class = "ROGUE" }, text = "A troll rogue. You lot are taller than anything should be that wants to hide, so we'll start by teaching you to crouch." },
        { id = "h_woman", when = { gender = "female", class = "ROGUE" }, text = "A lady rogue. The best pickpocket I ever ran with was a woman named Bess, and she could lift a ring off a dancing man's hand without missing a step." },
      },
      again = {
        { id = "h_again", text = "Something else? Ask quietly; the walls here have ears, and most of them are mine." },
      },
      choices = {
        { text = "A good thief takes only from those who can afford the loss.", next = "BACK", reply = "Sentimental, but it keeps the guards from looking too hard. I approve.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "A purse is a purse. Whose belt it hangs from doesn't matter.", next = "BACK", reply = "And that's how the poor cutpurses end up hanging next to it.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "So you were a cutpurse.", next = "purse" },
        { text = "What's the first lesson?", next = "lesson" },
        { text = "Train me.", next = "BUSINESS", when = { class = "ROGUE" } },
        { text = "I worked the capital's markets too, Miles, before the plague.", next = "xorig_cutpurse", when = { origin = "forsaken_capital_cutpurse" } },
        { text = "Tell me about Bess.", next = "bess" },
        { text = "Who else works the Rogues' Quarter?", next = "quarter" },
        { text = "Go on, then. What's in my pack?", next = "pack" },
        { text = "Is there work in this city for a rogue?", next = "work", when = { class = "ROGUE" } },
        { text = "I'll see myself out.", next = "END" },
      },
    },
    xorig_cutpurse = {
      lines = {
        { id = "xcp_default", text = "Did you now? Then we've almost certainly robbed the same merchants, and quite possibly each other. Which corner was yours: the fish stalls by the gate, or the cloth sellers under the palace wall?" },
      },
      choices = {
        { text = "The fish stalls. The smell kept the guards away.", next = "BACK", fx = { affinity = 1, trait = { witty = 1 } } },
        { text = "The cloth sellers. Richer pockets, slower owners.", next = "BACK", fx = { affinity = 1, trait = { greedy = 1 } } },
        { text = "I'll keep that to myself, if it's all the same.", next = "BACK", fx = { trait = { cautious = 1 } } },
      },
    },
    purse = {
      lines = { { id = "pu_default", text = "I was, and the best in the Merchants' Row, if I say so myself, and I do. The watch caught me twice in ten years, and the second time I'd already spent the money." } },
      choices = {
        { text = "Do you regret it?", next = "purse_regret" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    purse_regret = {
      lines = { { id = "pr_default", text = "I regret the ones who couldn't spare it. The rest were nobles who'd have burned the city before they'd fed it, and I'd lift their purses again tomorrow if they were still alive to carry them." } },
      choices = {
        { text = "Theft from the greedy is no crime.", next = "BACK", reply = "There, you see, you understand the trade better than most of my students. The greedy carry their purses loosely.", fx = { align = { order = -1 } } },
        { text = "A thief is a thief, Miles.", next = "BACK", reply = "A thief is a thief, aye, and so is a lord who hoards bread in a famine. I know which of us sleeps better.", fx = { align = { order = 1 } } },
      },
    },
    lesson = {
      lines = { { id = "le_default", text = "Count the doors before you count the coins. Every room has more ways out than its owner thinks, and a rogue who doesn't know them is just a burglar with a short future." } },
      choices = {
        { text = "And the second lesson?", next = "lesson_two" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    lesson_two = {
      lines = { { id = "l2_default", text = "Never take everything. A man who's lost his whole purse calls the watch, but a man who's lost three coins thinks he miscounted, and a rogue who understands that eats every night." } },
      choices = { { text = "Let me take this another way, Miles.", next = "BACK" } },
    },
    bess = {
      lines = { { id = "be_default", text = "Bess Gale, the best pair of hands in Merchants' Row, and the only partner who never once shorted me on a split. She could lift a ring off a dancing man and put it back before the song ended, just to prove she could." } },
      choices = {
        { text = "What became of her?", next = "bess_fate" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    bess_fate = {
      lines = { { id = "bf_default", text = "She left the capital a month before the plague came, for Southshore, with a fisherman she swore was only a mark. If she's alive, she's living, and if she's living, she'd scream to see me, so I've never gone looking." } },
      choices = {
        { text = "Maybe she'd be glad to see you anyway.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "Better she remembers you as you were.", next = "BACK", fx = { trait = { stern = 1 } } },
      },
    },
    quarter = {
      lines = { { id = "qu_default", text = "Gregory Charles, who guarded a nobleman once and still stands like he's waiting for an assassin, and Carolyn Ward, who keeps her own counsel and a knife in her sleeve. Then there are the friends of Ravenholdt, who visit from the Alterac foothills and never stay long." } },
      choices = {
        { text = "Ravenholdt?", next = "quarter_ravenholdt" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    quarter_ravenholdt = {
      lines = { { id = "qr_default", fx = { learn = { "ravenholdt" } }, text = "A manor in the hills where the best of our trade gather, and they don't advertise, so don't ask me for directions. They despise the Syndicate up in Alterac, which is one thing we agree on, since those are thugs in stolen silk." } },
      choices = {
        { text = "What's wrong with the Syndicate?", next = "quarter_syndicate" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    quarter_syndicate = {
      big = true,
      lines = { { id = "qs_default", fx = { learn = { "syndicate" } }, text = "Alterac's old nobles, who sold out Lordaeron in the war and now rob farmers on the Hillsbrad road and call it reclaiming their lands. A thief who takes from the hungry is no rogue, he's a tax." } },
      choices = {
        { text = "There's honor among thieves, then. Good.", next = "BACK", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "A thief's a thief. The Syndicate's just better at it.", next = "BACK", fx = { align = { honor = -1 } } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    pack = {
      lines = {
        { id = "pa_default", text = "Something you meant to sell and forgot about, a ration you don't like, and more silver than you should carry in here, all wrapped around one thing you'd never part with. Am I close?" },
        { id = "pa_hunter", when = { class = "HUNTER" }, text = "Arrows, meat for {pet} that you're pretending is for you, and a map you drew yourself that's wrong in at least two places. Am I close?" },
        { id = "pa_caster", when = { class = { "MAGE", "PRIEST", "WARLOCK" } }, text = "Candle ends, a book with the corners turned down, and a reagent you'll swear you never use, though you've used it twice today. Am I close?" },
      },
      choices = {
        { text = "Closer than I'd like, Miles.", next = "BACK", fx = { affinity = 1 } },
        { text = "Not even slightly.", next = "BACK", fx = { trait = { cunning = 1 } } },
      },
    },
    work = {
      lines = { { id = "wo_default", text = "Always, if you're quiet and loyal, because the Deathstalkers are forever short of eyes in Silverpine and the Dark Lady likes to know things before they happen. Tell them I sent you, and they'll still not trust you, but they'll watch you more kindly." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "A cutpurse of Merchants' Row, ten years, caught twice. Then the plague, and now I teach. That's the honest version." } },
    advice = { { id = "tp_ad", text = "Count the doors before you count the coins, and never take everything." } },
    ravenholdt = { { id = "tp_raven", next = "quarter_ravenholdt", text = "Friends in the hills. That's all I'll say in a room with this many ears." } },
    _none = { { id = "tp_none", text = "Never heard a whisper about it, and I hear most whispers in this city." } },
  },
}

---------------------------------------------------------------------------
-- Gregory Charles: rogue trainer, a nobleman's former bodyguard, formal and cold.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_gcharles", id = TODO_NPC("Gregory Charles"), name = "Gregory Charles", title = "Rogue Trainer",
  bible = "bibles/uc_gcharles.md", role = "trainer", tier = "service",
  communities = { "undercity" }, temper = { "cold", "formal" }, values = { "loyal" },
  notices = { "class", "stealth" },
  impression = {
    first = "He counts the doors before he counts the people.",
    third = "{name} met Gregory Charles, a cold, courteous rogue trainer in the Undercity.",
  },

  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, you. I counted the doors and then I counted you, and I was glad of the second sum." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Hands where I can see them, and stay near the door you came in by. You know why." },
    { id = "g_default", text = "Good evening. State your business, and kindly keep your hands visible while you do." },
    { id = "g_back", when = { metBefore = true }, text = "You've returned. I trust you've been practising, since I'll know if you haven't." },
    { id = "g_stealth", when = { stealthed = true }, text = "You came in by the left-hand arch, three steps behind the guard. Do sit down; I saw you before you'd decided to come." },
  },

  notice = {
    { id = "n_warrior", cat = "class", when = { class = { "WARRIOR", "PALADIN" } },
      text = "You walk in here like you expect a fight. In this quarter, you'd never see it coming." },
  },

  start = "hello",
  nodes = {
    gc_synd = {
      lines = {
        { id = "gcs_default", text = "I knew their sort before they had a name: the younger sons of Alterac's nobility, hiring knives to settle what their fathers lost. They are thieves who believe themselves lords, and in my experience that is the most dangerous kind of thief there is." },
      },
      choices = {
        { text = "Did they ever come for your lord?", next = "gc_sy_lord" },
        { text = "Why are they the most dangerous kind?", next = "gc_sy_danger" },
        { text = "They sold out their own kingdom. There's no honour left in them.", next = "gc_sy_honor", fx = { align = { honor = 1 } } },
        { text = "Alterac lost everything. Can you blame them for clawing it back?", next = "gc_sy_claw", fx = { align = { honor = -1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    gc_sy_lord = {
      lines = {
        { id = "gcsl_default", text = "Once, at a hunting lodge in the hills, two men with Perenolde's old colours sewn inside their cloaks. I counted the doors, as I always do, and they did not, and that was the whole of the evening." },
      },
      choices = {
        { text = "That's a short story, Charles.", next = "BACK", reply = "The good ones always are.", fx = { affinity = 1 } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    gc_sy_danger = {
      lines = {
        { id = "gcsd_default", text = "Because a common thief wants your purse and will leave when he has it, but a thief who thinks himself a lord wants your respect, and he will never have enough of it. That is a debt you cannot pay, so you must end it instead." },
      },
      choices = {
        { text = "I'll remember that.", next = "BACK", reply = "Remember it in Hillsbrad, where they will be watching you." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    gc_sy_honor = {
      lines = {
        { id = "gcsh_default", text = "Quite so. Perenolde sold his kingdom to the orcs, and his heirs sell whatever is left to anyone who'll pay. The Deathstalkers have standing orders concerning them, and I teach my students to carry those orders out cleanly." },
      },
      choices = {
        { text = "Cleanly, then.", next = "BACK", reply = "Always cleanly. A messy death is an advertisement.", fx = { affinity = 1 } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    gc_sy_claw = {
      lines = {
        { id = "gcsc_default", text = "Blame them? No, I suppose not, any more than I blame the plague. But I lost a lord too, and a kingdom with him, and I did not take up a knife against the farmers of Hillsbrad because of it." },
      },
      choices = {
        { text = "That's a fair point, Charles.", next = "BACK", reply = "It is not a point. It's a line, and I'd ask you to stay on my side of it." },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    w3_lesson = {
      lines = {
        { id = "w3_lesson_1", text = "To stand perfectly still in a lit room and not be noticed, which is harder than any shadow. Most of them fidget, or they look at the person they're hiding from, and a guard can feel a look on the back of his neck before he can hear a footstep." },
        { id = "w3_lesson_2", when = { class = "ROGUE" }, text = "You'll have learned it already, or you wouldn't be alive: stand still in a lit room and don't look at the man you're hiding from. I'll know within a minute whether you truly learned it or only heard it." },
      },
      choices = {
        { text = "Test me, then.", next = "w3_test", when = { class = "ROGUE" } },
        { text = "A guard can feel a look?", next = "w3_look" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    w3_look = {
      lines = {
        { id = "w3_look_1", text = "Every good one can. I kept my lord alive for eleven years by feeling looks, and the one time I ignored the itch, a cutpurse had his signet ring while I argued with his steward about a bill." },
      },
      choices = {
        { text = "A costly bill. Something else.", next = "BACK" },
      },
    },
    w3_test = {
      lines = {
        { id = "w3_test_1", text = "You've been looking at my left hand since you sat down, because you think I keep a knife in it. I keep it in the right, so you'd have been dead at the start, and you'll practise that in the yard until you stop wondering where my knives are." },
      },
      choices = {
        { text = "I'll practise. Something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Gregory Charles. I train rogues for the Dark Lady's service, and before the plague I kept a nobleman of Lordaeron alive, which was the harder task by far." },
        { id = "h_deathstalker", when = { origin = "forsaken_deathstalker_recruit" }, text = "Mennet's recruit. He tells me you have promise, and I've learned to doubt everything Mennet tells me, so I'll wait to see it for myself." },
        { id = "h_party", when = { party = true }, text = "You've brought company, I see, and you let them walk behind you. I'd not have kept my post a week with habits like that." },
      },
      again = {
        { id = "h_again", text = "Is there something more? Be precise, please, and keep your hands where I can see them." },
        { id = "h_again2", text = "Continue. I am listening, and also watching the door behind you, so don't take offence if I don't look at you." },
      },
      choices = {
        { text = "An assassin keeps a contract once he's taken the coin.", next = "BACK", reply = "Quite so. A broken contract is a mark on the man who broke it.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "If a better offer comes along, the first contract can wait.", next = "BACK", reply = "Then you'll find your name on someone's contract before long.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "What do you make of the Syndicate in Alterac?", next = "gc_synd" },
        { text = "Who was the nobleman?", next = "noble" },
        { text = "The Dark Lady must have work for rogues.", next = "service" },
        { text = "Why do you keep looking at the doors?", next = "doors" },
        { text = "Why do you doubt Mennet Carkad?", next = "mennet" },
        { text = "I could slip past you, Charles, back to the wall or not.", next = "slip", when = { class = "ROGUE", minLevel = 30 } },
        { text = "Train me.", next = "BUSINESS", when = { class = "ROGUE" } },
        { text = "What's the first lesson you teach a new rogue?", next = "w3_lesson" },
        { text = "Good evening.", next = "END" },
      },
    },
    noble = {
      lines = { { id = "no_default", text = "A lord with lands near Andorhal, who paid well and trusted me completely. When the plagued grain came, he ate the bread like everyone else, and there was no blade I could put between him and that." } },
      choices = {
        { text = "That wasn't your failing.", next = "noble_fail" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    noble_fail = {
      big = true,
      lines = { { id = "nf_default", text = "Perhaps not, but I was paid to keep him breathing, and he stopped. I serve the Dark Lady now with the same care, and I intend to finish the job this time." } },
      choices = {
        { text = "Loyalty like that is rare. Hold to it.", next = "BACK", reply = "I intend to, and I'll ask the same of you. A sworn blade is worth twenty bought ones.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Serve yourself first. Lords never repay it.", next = "BACK", reply = "Lords never did, that much is true, but the Dark Lady is no lord. I'll take my chances with her.", fx = { align = { honor = -1 } } },
      },
    },
    service = {
      lines = { { id = "se_default", text = "Eyes in Hillsbrad and Silverpine, knives in the Scarlet camps, and silence afterwards. The Deathstalkers take the best of my students, and I take that as a compliment." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },

    doors = {
      lines = { { id = "do_default", text = "Habit, and a good one. A bodyguard learns to count the ways out of a room before he counts the people in it, and I have counted four here, one of which you are standing in, which I would ask you to correct." } },
      choices = {
        { text = "Does it ever stop, the counting?", next = "doors_stop" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    doors_stop = {
      lines = { { id = "ds_default", text = "Not since I woke, and I don't expect it to, since it's the last thing of my old life I still do well. Allow me to ask you something in turn, as I ask all my students: whom do you protect?" } },
      choices = {
        { text = "My companions. Their backs are mine to watch.", next = "guard_friends", fx = { trait = { kind = 1 }, affinity = 1 } },
        { text = "The Dark Lady's people, whatever it costs me.", next = "guard_lady", fx = { trait = { brave = 1 }, affinity = 1 } },
        { text = "No one. That's how I stay alive.", next = "guard_none", fx = { trait = { cautious = 1 } } },
      },
    },
    guard_friends = {
      lines = { { id = "gf_default", text = "A worthy answer, if a costly one. Stand to their left, keep your eyes on the doors, and never, ever let them eat anything you haven't seen made." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    guard_lady = {
      lines = { { id = "gl_default", text = "Then we serve the same mistress, and I'll train you accordingly, without kindness. Kindness is what I gave my lord, and you have heard how that ended." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    guard_none = {
      lines = { { id = "gn_default", text = "Sensible, and it will keep you alive a good while, I don't doubt. It will not, however, give you anything to stay alive for, and I say that as one who has tried both." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },

    slip = {
      lines = { { id = "sl_default", text = "You might, and I should be glad to see you try, because the attempt would teach me something about you and nothing about me. Just bear in mind that the last student who tried it is now posted to the Scarlet camps, and very happy there, I'm told." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    mennet = {
      lines = { { id = "me_default", text = "Because Mennet Carkad tells every recruit they have promise, and he tells it so warmly that they believe him. I have buried enough promising young people, in two lives, to prefer evidence." } },
      choices = {
        { text = "Encouragement makes good recruits. Mennet's right.", next = "BACK", reply = "He's right often enough to be dangerous. Show me some evidence and I'll warm to you as he did.", fx = { align = { order = -1 } } },
        { text = "Trust is earned. You're right to wait.", next = "BACK", reply = "Good. Then we agree, and you'll understand why I'm watching you.", fx = { affinity = 1, align = { order = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
  },

  topics = {
    _none = { { id = "tp_none", text = "That isn't within my remit. Try Mennet Carkad, who makes everything his business, and do count the doors while you wait for him to finish talking." } },
  },
}
