-- Undercity folk the rosters missed, part one: a warlock's pupil, the Apothecarium's zombie herb-seller,
-- a recruit and a spectator in the War Quarter, a walking apothecary, and seven of the ring's auctioneers.
-- Voice: bibles/missed_a.md
local P = RPGDialogueAPI:Pack("rpgd.undercity")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

-- Adrian Bartlett: sits Jezelle Pruitt's demon lesson in the Magic Quarter with Winifred Kerwin and Victor Bartholomew.
P:NPC {
  key = "uc_adrian_bartlett", id = TODO_NPC("Adrian Bartlett"), name = "Adrian Bartlett", gender = "male",
  bible = "bibles/missed_a.md", role = "citizen", tier = "service",
  communities = { "undercity" }, temper = { "eager", "dry" }, values = { "ambitious" },
  notices = { "class" },
  impression = {
    first = "Adrian Bartlett stands in Jezelle Pruitt's lesson in the Magic Quarter and watches each demon she summons as a hungry man watches a kitchen door. He has the theory by heart and has yet to be trusted with the practice.",
    third = "{name} met Adrian Bartlett, a pupil at Jezelle Pruitt's demon lessons in the Magic Quarter.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "You're back. Stand by me at the edge, quietly, and I'll tell you which imp she's about to call before it arrives." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Hush, and stand somewhere else, if you would. Mistress Pruitt notices who I keep company with." },
    { id = "g_default", text = "Keep your voice down, if you please. Mistress Pruitt is lecturing, and she has a long memory for interruptions." },
    { id = "g_back", when = { metBefore = true }, text = "You're back, and between demonstrations too, which is the only safe time to talk to me." },
    { id = "g_warlock", when = { class = "WARLOCK" }, text = "A practising warlock, standing in a lesson for beginners. I'll try not to be envious, though I make no promises." },
  },
  notice = {
    { id = "n_warlock", cat = "class", when = { class = "WARLOCK" },
      text = "You've bound one already, haven't you? You stand like someone who has had to keep a leash tight." },
  },
  start = "hello",
  nodes = {
    x3_ink = {
      lines = {
        { id = "x3_ink_1", text = "I always will, I suspect, since a copyist's hands remember the quill long after the copyist is dead. I copy out Mistress Pruitt's lesson every evening word for word, then copy it again from memory and compare the two, which Victor thinks excessive and which has caught three of my mistakes this month." },
      },
      choices = {
        { text = "What sort of mistakes?", next = "x3_ink2" },
        { text = "Old habits make good students. Something else.", next = "BACK" },
      },
    },
    x3_ink2 = {
      lines = {
        { id = "x3_ink2_1", text = "Small ones, a syllable dropped from a binding, a mark set in the wrong corner of the circle. On paper a small mistake costs a page and in the circle it costs a student, so I would rather make them all in ink, at my own table, where nothing is listening." },
      },
      choices = {
        { text = "Make them in ink, then. Something else, Adrian.", next = "BACK" },
        { text = "Pruitt should be proud of you.", next = "BACK", reply = "Should she? Please don't tell her, because she'll only set me harder work, and I'm barely keeping up as it is.", fx = { affinity = 1 } },
      },
    },
    x3_seen = {
      lines = {
        { id = "x3_seen_1", text = "Only in Mistress Pruitt's circle, through the chalk, which is like seeing a bear through the bars of a cage and calling yourself a hunter. You have, I'd guess, out in the world, so tell me honestly: were you afraid?" },
      },
      choices = {
        { text = "Afraid, yes. Anyone who isn't is a fool.", next = "BACK", reply = "That is very nearly what Mistress Pruitt says, only she adds that the fool is usually dead.", fx = { trait = { honest = 1 } } },
        { text = "Not at all. They bleed like anything else.", next = "BACK", reply = "Do they? I'll write that down, though I suspect Mistress Pruitt would argue with the word \"anything\".", fx = { trait = { brave = 1 } } },
        { text = "Why does it matter to you?", next = "x3_seen2" },
      },
    },
    x3_seen2 = {
      lines = {
        { id = "x3_seen2_1", text = "Honestly? All my learning is about what a demon wants, and none of it about standing before one with no chalk between us. Mistress Pruitt says the fear is useful so long as it stays in your knees and out of your voice. I'd like to know beforehand which part of me it will choose." },
      },
      choices = {
        { text = "You'll find out soon enough. Something else.", next = "BACK" },
        { text = "I'll leave you to your lesson, Adrian.", next = "END" },
      },
    },
    w3_practise = {
      lines = {
        { id = "w3_practise_1", text = "I chalk one on the floor of my room every night and say every word of the binding except the last. Nothing comes, of course, because nothing is called, but I've drawn the circle four hundred times now, and I could draw it in the dark." },
      },
      choices = {
        { text = "What happens when you finally say the last word?", next = "w3_last" },
        { text = "That's either discipline or obsession.", next = "BACK", reply = "Mistress Pruitt says they're the same thing with different results, and she hasn't yet told me which one I've got." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    w3_last = {
      lines = {
        { id = "w3_last_1", text = "Something answers, and it looks at me, and it decides whether I'm worth obeying. I've rehearsed what I'll say to it so often that I'm afraid I'll sound rehearsed, and Winifred says demons can smell a speech the way a dog smells fear." },
      },
      choices = {
        { text = "Then speak plainly when it comes. Something else.", next = "BACK" },
      },
    },
    ylife = {
      lines = { { id = "ylife_x", text = "A copyist in Lordaeron, if you can believe it, paid by the page to write out other men's sermons. I learned every word the Church had to say about demons, and I find most of it was wrong in very interesting ways." } },
      choices = {
        { text = "Wrong how?", next = "ychurch" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    ychurch = {
      lines = { { id = "ychurch_x", text = "The priests wrote that a demon could only be cast out, never commanded. Mistress Pruitt commands three before breakfast. Either the Light lied to us, or it never knew, and I'm not sure which I'd rather believe." } },
      choices = {
        { text = "The Light abandoned you. Take what power you can.", next = "BACK", reply = "That's the lesson the whole Quarter teaches, and I find it easier to learn every day.", fx = { align = { light = -1 } } },
        { text = "The priests were right to fear them. Be careful.", next = "BACK", reply = "Careful is all I am, these days. Still, I'd sooner understand a thing than fear it blindly.", fx = { align = { light = 1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    ywant = {
      lines = { { id = "ywant_x", text = "A voidwalker, for it's loyal and it doesn't talk. Winifred wants the succubus, which tells you a great deal about Winifred. Victor would summon nothing at all and write a book about not doing it." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    ypruitt = {
      lines = { { id = "ypruitt_x", text = "She's harsh, and she's never once been wrong in front of us, which is the same thing in a teacher. I've heard she lost a pupil to an imp in her first year here. She has never mentioned it, and I've never had the nerve to ask." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Adrian Bartlett, and I am a student, as you can see. Mistress Pruitt shows us the demons one at a time, and Winifred, Victor and I are expected to learn what each one wants before we're allowed to call it ourselves." },
        { id = "h_warlock", when = { class = "WARLOCK" }, text = "Adrian Bartlett, and still a student, which you plainly are not. Mistress Pruitt shows us the demons one at a time, and I am told I'll be allowed a circle of my own when she stops finding fault with my chalk lines." },
        { id = "yh_human", when = { race = "Human" }, text = "A living human at a demon lesson in the Undercity. Either you're very brave or very lost, and Mistress Pruitt will want to know which before I say another word." },
      },
      again = {
        { id = "h_again", text = "Quickly, before she summons the next one and I have to look clever." },
        { id = "h_again2", text = "Something else? I can listen to you and to her at once, provided neither of you says anything difficult." },
      },
      choices = {
        { text = "What is she teaching today?", next = "lesson" },
        { text = "You haven't summoned anything yourself yet.", next = "practice" },
        { text = "Who are the other two?", next = "others" },
        { text = "My first binding went badly, Adrian. It left scars.", next = "binding", when = { class = "WARLOCK" } },
        { text = "What were you before you died?", next = "ylife" },
        { text = "What would you summon first, given the chance?", next = "ywant" },
        { text = "Is Jezelle Pruitt a good teacher?", next = "ypruitt" },
        { text = "How do you practise without a circle of your own?", next = "w3_practise" },
        { text = "You've ink on your fingers, Adrian.", next = "x3_ink" },
        { text = "Haven't you ever seen a demon up close?", next = "x3_seen" },
        { text = "I'll leave you to your lesson.", next = "END" },
      },
    },
    lesson = {
      lines = { { id = "l_default", text = "The same thing she teaches every day, which is that a demon serves exactly as long as it must and not a breath longer. She calls up an imp, then a voidwalker, then the worse ones, and tells us what each would do to us if her attention slipped." } },
      choices = {
        { text = "Which one frightens you?", next = "fear" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    fear = {
      lines = { { id = "f_default", text = "The succubus, though not for the reason you'd suppose, since very little of that sort troubles the dead. She is the only one that looks at the three of us as though she were choosing, and I dislike being chosen." } },
      choices = { { text = "A sensible fear. Something else.", next = "BACK" } },
    },
    practice = {
      lines = { { id = "p_default", text = "No, I have not, and you needn't say it so loudly. Mistress Pruitt says the theory comes first because the pupils who hurried are no longer attending, and she doesn't mean that they graduated." } },
      choices = {
        { text = "Patience suits the dead. You have time.", next = "BACK", reply = "So everyone tells me, and I find it wears thin by the third year. Still, I would sooner be late than be eaten.", fx = { affinity = 1 } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    others = {
      lines = { { id = "o_default", text = "Winifred Kerwin has a warlock in the family and never lets us forget it, and Victor Bartholomew writes down every word, including the coughs. I ask the questions, which Mistress Pruitt says is either promise or impertinence, depending on her mood." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    binding = {
      lines = { { id = "b_default", text = "Badly how, exactly? No, tell me nothing, because she says a warlock's first failure is the one lesson nobody else can teach. I shall simply stand here and imagine it, which is worse." } },
      choices = { { text = "Mind your chalk lines, Adrian. Mine nearly cost me a hand.", next = "BACK", fx = { affinity = 1 } } },
    },
  },
  topics = {
    jezelle_pruitt = { { id = "ytp_pruitt", text = "Mistress Pruitt teaches demons as other tutors teach grammar, one rule at a time and with no excuses accepted." } },
    magic_quarter = { { id = "ytp_mq", text = "The Magic Quarter smells of ink and brimstone, and I love every damp corner of it." } },
    background = { { id = "tp_bg", text = "I woke in a Tirisfal grave like the rest, and found I'd more curiosity than fear left. The Magic Quarter is where curiosity gets sent." } },
    _none = { { id = "tp_none", text = "That isn't in any of my notes. Ask Carendin Halgar across the quarter, if you dare take up his time." } },
  },
}

-- Alyssa Blaye: drills in the War Quarter with Eldin Partridge and Travist Bosk under Sergeant Houser.
P:NPC {
  key = "uc_alyssa_blaye", id = TODO_NPC("Alyssa Blaye"), name = "Alyssa Blaye", gender = "female",
  bible = "bibles/missed_a.md", role = "soldier", tier = "service",
  communities = { "undercity" }, temper = { "fierce", "brisk" }, values = { "dutiful" },
  notices = { "class" },
  impression = {
    first = "Alyssa Blaye drills in the War Quarter under Sergeant Houser's eye, and she hits the practice dummy as though it owed her a life. She talks between strokes and never quite stops moving.",
    third = "{name} met Alyssa Blaye, a recruit drilling under Sergeant Houser in the War Quarter.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ha, it's you! Watch this one; I've been saving my best stroke for someone worth showing off to." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back at the dummies? Stand well clear of my sword arm today, and I mean well clear." },
    { id = "g_default", text = "Talk if you must, but stand clear of my sword arm, because the sergeant won't excuse a missed stroke on your account." },
    { id = "g_back", when = { metBefore = true }, text = "Hello again. I'm still at the same dummy, and it has not yet surrendered." },
    { id = "g_warrior", when = { class = "WARRIOR" }, text = "You carry steel as if you've used it. Watch my guard a moment, and tell me whether Houser is right about my elbow." },
  },
  notice = {
    { id = "n_living", cat = "class", when = { ["not"] = { race = "Scourge" } },
      text = "You breathe hard when you fight, I expect. We don't, and Sergeant Houser says that's worth a rank of men by itself." },
  },
  start = "hello",
  nodes = {
    x3_blade = {
      lines = {
        { id = "x3_blade_1", text = "It's a practice blade, and it's been notched by every recruit since the Dark Lady took the city, so it's seen more battles than I have. Sergeant Houser says I'll get a real one when I've earned it, and I've asked him every morning for three weeks how close I am, and every morning he says \"closer.\"" },
      },
      choices = {
        { text = "What would you want, if you could choose?", next = "x3_blade2" },
        { text = "\"Closer\" beats \"no\". Something else.", next = "BACK" },
      },
    },
    x3_blade2 = {
      lines = {
        { id = "x3_blade2_1", text = "An axe, a proper two-handed one like the orcs carry, because I hauled flour sacks all my life and my shoulders are good for nothing else. Houser says axes are for people who don't intend to block, and I said that was the general idea, and he made me run the canals twice." },
      },
      choices = {
        { text = "Worth the run, I'd say. Something else, recruit.", next = "BACK" },
        { text = "Learn to block anyway. You'll thank him later.", next = "BACK", when = { class = "WARRIOR" }, reply = "Light, you sound just like him. Fine, I'll learn to block, but I'm still getting the axe." },
      },
    },
    x3_front = {
      lines = {
        { id = "x3_front_1", text = "More than anything, and nobody here will tell me straight because they think it'll put me off. You've fought out there, so tell me, what's the first thing that surprises you in a real fight?" },
      },
      choices = {
        { text = "How fast it's over.", next = "BACK", reply = "Fast? Houser drills us for an hour at a time. I'd better learn to do it all in a minute, then." },
        { text = "The noise. Nobody warns you about the noise.", next = "BACK", reply = "The noise. Right. I'll ask Travist to shout at me while I drill, and he'll enjoy that far too much.", fx = { trait = { honest = 1 } } },
        { text = "I'd rather you found out yourself.", next = "x3_front2" },
      },
    },
    x3_front2 = {
      lines = {
        { id = "x3_front2_1", text = "That's the soldier's answer, word for word, and I'm starting to think every soldier in the world agreed on it before I was born. Fine, then, I'll find out, and when I do, I'll come and tell you whether you were right not to warn me." },
      },
      choices = {
        { text = "I'll look forward to it. Something else.", next = "BACK" },
        { text = "Back to your drill, recruit.", next = "END" },
      },
    },
    w3_list = {
      lines = {
        { id = "w3_list_1", text = "I know he does, and I've told him that if my name goes on it, he's to spell it right and write \"fought well\" next to it. He went very quiet when I said that, and then he wrote it down in the margin, to be ready." },
      },
      choices = {
        { text = "That's grim, Alyssa.", next = "w3_grim" },
        { text = "He'll never need to write it.", next = "BACK", reply = "You don't know that, and nor does he. But I'll do my part to keep him from it, starting with my elbow." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    w3_grim = {
      lines = {
        { id = "w3_grim_1", text = "It's soldiering, and I'd rather know where I stand than pretend. Eldin works out the odds and Travist doesn't want to hear them, and I want to beat them, and between the three of us I think we make one whole recruit." },
      },
      choices = {
        { text = "One whole recruit is a good start. Something else.", next = "BACK" },
      },
    },
    ylife = {
      lines = { { id = "ylife_x", text = "A miller's girl from outside Andorhal. I carried flour sacks all day and wished somebody would hand me a sword instead. Then the plague came through and somebody did, though it took dying first." } },
      choices = {
        { text = "A fighter should face the enemy openly and give a name.", next = "BACK", reply = "That's how I'd like to go out, sword up and shouting. Ha!", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Strike from behind if you can. Nobody remembers how you won.", next = "BACK", reply = "The ghouls at Andorhal fought like that. I didn't care for it then either.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "Andorhal. Do you ever think of going back?", next = "yandorhal" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    yandorhal = {
      lines = { { id = "yandorhal_x", text = "Every night. They say the town's crawling with Scourge and the mill's a ruin. Houser says we leave the Western Plaguelands to the Bulwark, but I'd march there tomorrow if anyone would let me." } },
      choices = {
        { text = "Then go. Orders don't bury your dead.", next = "BACK", reply = "Don't say that so loud. I'll be thinking about it all through drill now.", fx = { align = { order = -1 } } },
        { text = "Wait for orders. A lone soldier just dies again.", next = "BACK", reply = "You sound like Houser. I suppose he's right, and I suppose I hate it.", fx = { align = { order = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    yfear = {
      lines = { { id = "yfear_x", text = "Not the Scourge, strangely. I'm afraid I'll see someone I knew among them, still wearing an apron or a wedding ring, and that I'll hesitate. Houser says hesitation is the only thing that kills the dead." } },
      choices = { { text = "Can we turn to something else?", next = "BACK" } },
    },
    ytip = {
      lines = { { id = "ytip_x", text = "From a real warrior? Yes, please, before Houser starts shouting again. I'll take anything that keeps my elbow up." } },
      choices = { { text = "Keep your shield close and let them come to you.", next = "BACK", reply = "Let them come to me. I can do that. Thank you, truly.", fx = { affinity = 1 } } },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Alyssa Blaye, recruit, and no more than that until Sergeant Houser says otherwise. Eldin, Travist and I drill here from one bell to the next, and when we're good enough the Deathguard will have us." },
        { id = "yh_orc", when = { race = "Orc" }, text = "An orc, watching me drill? Don't tell Houser you saw my footwork, he'll say I've shamed the whole Undercity in front of the Horde." },
      },
      again = {
        { id = "h_again", text = "I can listen and strike at once, and the dummy won't mind." },
        { id = "h_again2", text = "The sergeant is looking the other way for the moment. Quick." },
      },
      choices = {
        { text = "What is Sergeant Houser like?", next = "houser" },
        { text = "You hit that dummy like you hate it.", next = "hate" },
        { text = "Where will they send you?", next = "posting" },
        { text = "Your elbow drops before the cut. He's right.", next = "elbow", when = { class = "WARRIOR" } },
        { text = "Who were you before you died?", next = "ylife" },
        { text = "What are you afraid of, out there?", next = "yfear" },
        { text = "I'm a warrior. Want a tip?", next = "ytip", when = { class = "WARRIOR" } },
        { text = "Eldin keeps a list of recruits who don't come back.", next = "w3_list" },
        { text = "That practice sword's notched to ruin.", next = "x3_blade" },
        { text = "You'll want to know what a real fight is like.", next = "x3_front" },
        { text = "Back to your drill, recruit.", next = "END" },
      },
    },
    houser = {
      lines = { { id = "ho_default", text = "He has never once said that anything was good, only that it was less bad than yesterday. Eldin thinks he's cruel, but I think he has buried recruits before and would rather not do it twice." } },
      choices = {
        { text = "And Eldin and Travist?", next = "squad" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    squad = {
      lines = { { id = "sq_default", text = "Eldin Partridge thinks too long before he swings, and Travist Bosk doesn't think at all, so between them they make one decent soldier. I'd still rather have those two at my back than strangers." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    hate = {
      lines = { { id = "ha_default", text = "I do hate it, because I've decided it wears a red tabard. The Scarlet Crusade burned the farm I woke up beside with the people still in it, living and dead alike, and I mean to return the courtesy." } },
      choices = {
        { text = "Then drill hard. They don't die easily.", next = "BACK", reply = "Neither do we, which is rather the point of us. I'll drill until the dummy falls apart.", fx = { affinity = 1 } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    posting = {
      lines = { { id = "po_default", text = "The Bulwark, if I'm lucky, where the Plaguelands begin and the Scourge comes down the road. If I'm not, it will be a bridge in Silverpine, watching for worgen and wishing something would happen." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    elbow = {
      lines = { { id = "e_default", text = "Damn it all, then he is right, and I've lost a week arguing about it. I'd thank you, but the sergeant will be unbearable when I tell him." } },
      choices = { { text = "Don't tell him. Just fix it.", next = "BACK", fx = { affinity = 1 } } },
    },
  },
  topics = {
    sergeant_houser = { { id = "ytp_houser", text = "Houser shouts because he cares. At least that's what Eldin says, and Eldin thinks about everything far too much." } },
    andorhal = { { id = "ytp_andorhal", text = "Andorhal was my home before the plague grain came. I'll see it again one day, sword in hand." } },
    background = { { id = "tp_bg", text = "I woke in Tirisfal with nothing but a grudge, and the War Quarter was the first place that had a use for one." } },
    _none = { { id = "tp_none", text = "I'm a recruit. Nobody tells me anything except to keep my guard up." } },
  },
}

-- Andrew Hartwell: one of the crowd cheering Edward and Tyler in the War Quarter's fighting pit.
P:NPC {
  key = "uc_andrew_hartwell", id = TODO_NPC("Andrew Hartwell"), name = "Andrew Hartwell", gender = "male",
  bible = "bibles/missed_a.md", role = "citizen", tier = "service",
  communities = { "undercity" }, temper = { "loud", "sardonic" }, values = { "bloodthirsty" },
  notices = { "race" },
  impression = {
    first = "Andrew Hartwell stands at the rail of the War Quarter's pit and shouts advice at two fighters who can't hear him. He keeps a running account of every bout, and he is wrong about most of them with complete confidence.",
    third = "{name} met Andrew Hartwell, a loud spectator at the War Quarter's fighting pit.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, my friend at the rail! Come stand by me; I've called the last four bouts right, near enough." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You're blocking my view again, and you blocked it last time too. Find another bit of rail." },
    { id = "g_default", text = "Find a place at the rail, friend, and don't block my view. Brother Malach is about to send in the next lot." },
    { id = "g_back", when = { metBefore = true }, text = "Back for another bout? I knew you had the look of someone who enjoys a proper show." },
    { id = "g_human", when = { race = "Human" }, text = "A living human, standing at the rail instead of down in the sand. You've a stronger stomach than the last three we had in there." },
  },
  notice = {
    { id = "n_living", cat = "race", when = { ["not"] = { race = "Scourge" } },
      text = "You'll want to stand back a pace. When the abomination comes out, the front row gets rather more of it than they wanted." },
  },
  start = "hello",
  nodes = {
    x3_abom = {
      lines = {
        { id = "x3_abom_1", text = "The Apothecarium stitches them up from spares, I'm told, and Brother Malach takes the ones that came out wrong, too slow for the Deathguard or too fond of eating their handlers. They make a fine finish to a bout, since nothing in the pit has ever outlasted one, and I've lost money every time I said tonight would be the night." },
      },
      choices = {
        { text = "Have Edward and Tyler ever beaten one?", next = "x3_abom2" },
        { text = "Rejected abominations. A thrifty city. Something else.", next = "BACK" },
      },
    },
    x3_abom2 = {
      lines = {
        { id = "x3_abom2_1", text = "Once, together, and the whole rail went silent before it roared, and Marla Fowler kissed me on the cheek by accident. I've never been so happy and so out of pocket in the same evening, since I'd bet on the abomination." },
      },
      choices = {
        { text = "Happy and broke. The best kind of night. Something else.", next = "BACK" },
        { text = "Then stop betting against your own lads.", next = "BACK", reply = "Never! If I bet on them, they'd lose, I'm certain of it, so I'm doing them a kindness." },
      },
    },
    x3_pick = {
      lines = {
        { id = "x3_pick_1", text = "Everybody else has a pick, and they're all as wrong as I am. Edward or Tyler, friend, and say it loudly, so Chloe can hear you and scowl." },
      },
      choices = {
        { text = "Edward. Reach and patience win.", next = "BACK", reply = "A sensible choice, and mine too, which means we're both doomed. Chloe, hear that? Another for Edward!" },
        { text = "Tyler. He wants it more.", next = "BACK", reply = "Tyler! Chloe's going to adore you. Don't let her buy you a drink, though, because she'll want it back if he loses." },
        { text = "The abomination, every time.", next = "BACK", reply = "Ha! You've been watching, then. Don't tell Brother Malach, or he'll change the odds on us.", fx = { trait = { witty = 1 } } },
        { text = "Who's actually won the most bouts?", next = "x3_pick2" },
      },
    },
    x3_pick2 = {
      lines = {
        { id = "x3_pick2_1", text = "That's the cruel joke of it, because I've kept the tally all season and they're dead even, eleven apiece. I'll never tell Chloe that, mind, because the day we both know it's even is the day we've nothing left to argue about." },
      },
      choices = {
        { text = "Then keep the tally secret. Something else.", next = "BACK" },
        { text = "Enjoy the show, Andrew.", next = "END" },
      },
    },
    w3_loud = {
      lines = {
        { id = "w3_loud_1", text = "Marla Fowler, and it's not close, friend, since she can make herself heard through three walls and a summoning. We've bet against each other every bout for a season, and we're so even that neither of us has made a copper, which is a great nuisance and the best fun I have." },
      },
      choices = {
        { text = "Wouldn't it be simpler to bet on the same side?", next = "w3_side" },
        { text = "You two sound like old friends.", next = "BACK", reply = "Friends? We're rivals, and I'll thank you not to say otherwise in front of her, or she'll never let me hear the end of it." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    w3_side = {
      lines = {
        { id = "w3_side_1", text = "Then who would I shout at? A bout's only half a bout if you've nobody to be wrong at, and Marla is wrong more beautifully than anyone in the Undercity. Chloe Curthas says we're both wrong, every time, and she's usually right, which is the worst of it." },
      },
      choices = {
        { text = "Chloe does seem to know her fights. Something else.", next = "BACK" },
      },
    },
    ybets = {
      lines = { { id = "ybets_x", text = "Every bout, and Brother Malach takes my coin with that pious face of his. I'm down eleven silver this month alone, but I'm due a turn, I can feel it in my bones, what's left of them." } },
      choices = {
        { text = "Does Malach rig the bouts?", next = "yrig" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    yrig = {
      lines = { { id = "yrig_x", text = "Rig them? A priest of the Forgotten Shadow? I'll not say so aloud. Only, the abomination always seems to win when the crowd's bet heavy against it, and I've lost count of the coincidences." } },
      choices = {
        { text = "Then call him out. A cheat should answer for it.", next = "BACK", reply = "Me, call out Malach? You're braver than me, or newer here.", fx = { align = { honor = 1 } } },
        { text = "Every game has its angle. Learn his and win.", next = "BACK", reply = "Now that's thinking. I'll start watching his hands instead of the fighters.", fx = { align = { honor = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    ylife = {
      lines = { { id = "ylife_x", text = "I kept the books at a Lordaeron tannery, which is how I learned to tally. I never once got a column wrong in life, and I've not got a bout right since dying, so make of that what you will." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    yfight = {
      lines = { { id = "yfight_x", text = "Me? Down there? I'd last as long as a candle in a canal. No, the rail's my place. Somebody has to tell those two what they're doing wrong, and they'd never hear it from each other." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Andrew Hartwell, and I've not missed a bout this season. Edward and Tyler are our lads down there, and Brother Malach keeps them supplied with things to kill, which is the best entertainment this city has." },
        { id = "yh_orc", when = { race = "Orc" }, text = "An orc at the rail! Now here's someone who knows a proper fight. Tell me, which way are you betting?" },
      },
      again = {
        { id = "h_again", text = "Talk while I watch, because I'll not turn my back on the sand." },
        { id = "h_again2", text = "Out with it, then, and quickly, because the next pair are already chalking their blades and I mean to see the first cut." },
      },
      choices = {
        { text = "What do they fight?", next = "bouts" },
        { text = "Which of the two is better?", next = "better" },
        { text = "Hartwell. Like the mage trainer?", next = "name" },
        { text = "This is a cruel sort of sport.", next = "cruel" },
        { text = "Do you place bets on these bouts?", next = "ybets" },
        { text = "What did you do before you died?", next = "ylife" },
        { text = "Ever thought of fighting yourself?", next = "yfight" },
        { text = "Who shouts loudest at the rail?", next = "w3_loud" },
        { text = "Where do they find abominations for the pit?", next = "x3_abom" },
        { text = "Shall I tell you who'll win the next bout?", next = "x3_pick" },
        { text = "Enjoy the show.", next = "END" },
      },
    },
    bouts = {
      lines = { { id = "b_default", text = "It always goes the same way, and I never tire of it. First come three human captives, who don't last, then a ghoul and a zombie together, and to finish Malach lets an abomination loose on the pair of them." } },
      choices = {
        { text = "Where do the captives come from?", next = "captives" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    captives = {
      lines = { { id = "c_default", text = "Scarlets from the Monastery road, or so I like to think, though nobody announces them. They get a blade and a chance, which is more than their Crusade ever gave one of us." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
    better = {
      lines = { { id = "be_default", text = "Edward, without question, since he has the reach and the patience. Chloe Curthas beside me swears by Tyler, mind you, and she has a trainer in the family, so she thinks that settles it." } },
      choices = { { text = "You sound very sure. Something else.", next = "BACK" } },
    },
    name = {
      lines = { { id = "n_default", text = "There are more Hartwells down here than you'd think, and we don't all dine together. Anastasia throws fire in the Magic Quarter and Geoffrey sells blades around the corner, and I do the family's shouting." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    cruel = {
      lines = { { id = "cr_default", text = "Cruel, and I'll not pretend otherwise. We were farmers and clerks until the Scourge made corpses of us, and a little cruelty at a safe distance is what we have instead of a harvest fair." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
  },
  topics = {
    brother_malach = { { id = "ytp_malach", text = "Malach runs the pit like a sermon, with the collection plate passed round afterwards." } },
    edward_and_tyler = { { id = "ytp_et", text = "Edward's the steady one and Tyler's the show. Put my money on Tyler, every time, and lose it." } },
    background = { { id = "tp_bg", text = "I was a Lordaeron man with a quiet trade, once. Now I've a place at the rail, and I find I prefer it." } },
    _none = { { id = "tp_none", text = "Couldn't tell you. If it didn't happen in the pit, I didn't see it." } },
  },
}

-- Apothecary Vallia: Royal Apothecary Society; walks a round between the Apothecarium and the Trade Quarter.
P:NPC {
  key = "uc_vallia", id = TODO_NPC("Apothecary Vallia"), name = "Apothecary Vallia", title = "Royal Apothecary Society", gender = "female",
  bible = "bibles/missed_a.md", role = "scholar", tier = "service",
  communities = { "undercity", "apothecarium" }, temper = { "brisk", "cold" }, values = { "practical", "loyal" },
  notices = { "craft", "race" },
  impression = {
    first = "Apothecary Vallia walks between the Apothecarium and the Trade Quarter with a satchel that clinks, and she does not slow down for conversation. She answers questions over her shoulder, precisely, and only once.",
    third = "{name} met Apothecary Vallia of the Royal Apothecary Society on her rounds through the Undercity.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, you. Walk with me as far as the canal; you're one of the few who keeps pace without chattering." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "You. I haven't time, and I've less inclination. State it once and quickly." },
    { id = "g_default", text = "Walk with me if you wish to talk, because the Society does not pay me to stand still." },
    { id = "g_back", when = { metBefore = true }, text = "Back to walk with me? Keep pace this time, and mind the satchel." },
    { id = "g_alch", when = { profession = "Alchemy" }, text = "You've stains on your cuffs that I recognise. Walk with me, then, and tell me what you've been ruining lately." },
  },
  notice = {
    { id = "n_living", cat = "race", when = { ["not"] = { race = "Scourge" } },
      text = "Don't touch the canal water, and don't ask me what's in it. Your sort has lungs to consider." },
  },
  start = "hello",
  nodes = {
    x3_route = {
      lines = {
        { id = "x3_route_1", text = "The inner ring, never the canals, because the canal walk is longer by forty paces and full of people who want to talk. I count the steps out of habit, three hundred and twelve from the auction house to the Apothecarium door, and if a day's count comes out different, I know someone has moved a crate." },
      },
      choices = {
        { text = "And if someone has moved a crate?", next = "x3_route2" },
        { text = "Three hundred and twelve. I'll test that. Something else.", next = "BACK" },
      },
    },
    x3_route2 = {
      lines = {
        { id = "x3_route2_1", text = "Then I find out who, because nothing moves in the Undercity by accident, least of all near the Apothecarium. Usually it's a lazy courier, and once it was a Syndicate man with a crate of our glassware, and Master Faranell sent me a note of thanks that I keep in the satchel." },
      },
      choices = {
        { text = "A sharp eye. Something else, Apothecary.", next = "BACK" },
        { text = "Counting steps saved the Society, then.", next = "BACK", reply = "Counting steps saved a crate of glass, which the Society valued rather more than it valued the man." },
      },
    },
    x3_plague = {
      lines = {
        { id = "x3_plague_1", text = "It should, since that is the purpose of a plague. The Society means it for the Scourge and for whoever else the Dark Lady names, and I carry it past the stalls in this satchel every day, so tell me plainly, since you've raised it: do you approve?" },
      },
      choices = {
        { text = "If it kills the Scourge, brew it.", next = "BACK", reply = "A practical answer. Master Faranell would like you, and you should take care that he doesn't like you too much.", fx = { align = { light = -1 } } },
        { text = "A plague is a plague. It can't be trusted.", next = "BACK", reply = "So my father said of his own cure, and he was right about his. Keep that doubt; the Society can't afford it, but someone should.", fx = { align = { light = 1 } } },
        { text = "Who else would the Dark Lady name?", next = "x3_plague2" },
      },
    },
    x3_plague2 = {
      lines = {
        { id = "x3_plague2_1", text = "That is not a question I answer, and not one I ask. I carry what I'm given and deliver it sealed, and what the Royal Quarter does with the finished work is spoken of above my head, which is where I prefer it." },
      },
      choices = {
        { text = "Then I won't ask again. Something else.", next = "BACK" },
        { text = "I won't keep you, Apothecary.", next = "END" },
      },
    },
    w3_royal = {
      lines = {
        { id = "w3_royal_1", text = "Twice a week, to the guards at the throne room door, who take the satchel and give me nothing back but a nod. I never go further, and I never look at the dreadlord, because he notices people who look at him." },
      },
      choices = {
        { text = "What do you carry to the throne room?", next = "w3_carry" },
        { text = "You sound afraid of Varimathras.", next = "BACK", reply = "I'm sensible of him. The Dark Lady trusts him, and I trust the Dark Lady, and that's where I leave it." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w3_carry = {
      lines = {
        { id = "w3_carry_1", text = "Reports, sealed in Master Faranell's wax, and once a small cold box that hummed against my back all the way up the stairs. I didn't ask, and nobody told me, and that's the whole secret of keeping this position." },
      },
      choices = {
        { text = "Wise. Something else.", next = "BACK" },
      },
    },
    ylife = {
      lines = { { id = "ylife_x", text = "An apothecary's daughter in Stratholme. I mixed tinctures for my father's customers until the grain came. He made a cure that didn't work, and sold it to half the city. I've never been able to make myself forget that." } },
      choices = {
        { text = "He couldn't have known.", next = "yknown" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    yknown = {
      lines = { { id = "yknown_x", text = "He should have tested it. I test everything now, on whoever the Society gives me. Is that a fair price for one man's mistake, would you say?" } },
      choices = {
        { text = "No. Your subjects pay for his guilt.", next = "BACK", reply = "Correct. And I'll keep doing it. Next question.", fx = { align = { light = 1 } } },
        { text = "Yes. Better a tested poison than a false cure.", next = "BACK", reply = "My view exactly. Thank you. Walk faster.", fx = { align = { light = -1 } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    yworst = {
      lines = { { id = "yworst_x", text = "A sealed flask that sang. Faintly, all the way from the Trade Quarter to the Apothecarium. I delivered it. I did not ask. I did not sleep for a week, and the dead don't need to." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    yslow = {
      lines = { { id = "yslow_x", text = "Keep walking, and you keep working. Keep working, and the Society keeps you whole. A Forsaken who stops gets asked questions by people with more authority than you." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Apothecary Vallia, of the Royal Apothecary Society. I carry what the Apothecarium needs down from the Trade Quarter and what it has finished back up again, and I'm trusted not to drop either." },
        { id = "yh_alch", when = { profession = "Alchemy" }, text = "An alchemist. Your hands are stained wrong for Society work. Walk with me, if you must talk." },
      },
      again = {
        { id = "h_again", text = "I've another flight of stairs before I'm rid of this satchel." },
        { id = "h_again2", text = "Well? I can spare you as far as the next archway." },
      },
      choices = {
        { text = "What's in the satchel?", next = "satchel" },
        { text = "What does the Society want with the market?", next = "market" },
        { text = "You must know every corner of this city.", next = "city" },
        { text = "Does the Society take on new alchemists?", next = "join", when = { profession = "Alchemy" } },
        { text = "What were you before the Society?", next = "ylife" },
        { text = "What's the worst thing you've carried?", next = "yworst" },
        { text = "Why won't you slow down?", next = "yslow" },
        { text = "Do you ever deliver to the Royal Quarter?", next = "w3_royal" },
        { text = "Which way do you take between the quarters?", next = "x3_route" },
        { text = "The New Plague frightens people, even here.", next = "x3_plague" },
        { text = "I won't keep you.", next = "END" },
      },
    },
    satchel = {
      lines = { { id = "s_default", text = "Samples going one way and reagents coming the other, each in a stoppered bottle with a label only we can read. If I told you more, Master Faranell would want to know why, and I'd have no good answer for him." } },
      choices = {
        { text = "Has one ever broken?", next = "broken" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    broken = {
      lines = { { id = "br_default", text = "Once, on the stairs by the bank, when a courier ran into me. They scrubbed that step for a week, and the moss has never grown back on it." } },
      choices = { { text = "I'll give you room. Something else.", next = "BACK" } },
    },
    market = {
      lines = { { id = "m_default", text = "Herbs by the crate, glass by the gross, and whatever odd thing the auctioneers have that week. The New Plague is the Dark Lady's answer to the Scourge, and it will not brew itself out of good intentions." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    city = {
      lines = { { id = "c_default", text = "I know which stairs are short and which bat handler talks too much, and that is all a city is. If you're lost, keep the canal on one hand and you'll come back to the Trade Quarter sooner or later." } },
      choices = { { text = "Useful. Something else.", next = "BACK" } },
    },
    join = {
      lines = { { id = "j_default", text = "The Society takes results, and people only when they come attached to them. Bring Doctor Halsey something that works, and you'll find doors in the Apothecarium open that you hadn't noticed were shut." } },
      choices = { { text = "Let's speak of something else for a moment.", next = "BACK" } },
    },
  },
  topics = {
    stratholme = { { id = "ytp_strat", text = "My father's shop was on the market square. It's still there, I'm told, full of things that walk." } },
    apothecarium = { { id = "ytp_apoth", text = "The Apothecarium is where I belong. I don't enjoy it. That isn't the same thing." } },
    background = { { id = "tp_bg", text = "I ground powders for a chemist in life, and I carry bottles for the Society in death. The work is better now, and so is the cause." } },
    _none = { { id = "tp_none", text = "That is not the Society's business, and so it isn't mine. Ask a guard." } },
  },
}

-- Auctioneer Stockton: auctioneer in the ring; the one who knows what everything fetches.
P:NPC {
  key = "uc_auctioneer_stockton", id = TODO_NPC("Auctioneer Stockton"), name = "Auctioneer Stockton", title = "Auctioneer", gender = "male",
  bible = "bibles/missed_a.md", role = "vendor", tier = "service",
  communities = { "undercity" }, temper = { "shrewd", "talkative" }, values = { "curious" },
  notices = { "craft" },
  impression = {
    first = "Auctioneer Stockton knows what everything in the Undercity fetched last week and has a theory about what it will fetch next. He reads the whole war in the price of iron and peacebloom.",
    third = "{name} met Auctioneer Stockton, who follows every price in the Undercity's auction ring.",
  },
  greetings = {
    { id = "dp_svw", when = { metBefore = true, disposition = { min = 60 } }, text = "My best customer returns! Peacebloom's down a silver, and I told nobody before telling you." },
    { id = "dp_svc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back at the board, friend? Prices for you are what it says, and not a copper under." },
    { id = "g_default", text = "Good day. Copper ore is up and linen is down, in case you were wondering, and you ought to be." },
    { id = "g_back", when = { metBefore = true }, text = "Back to watch the prices, or to move them? Either way, I've news since you were last here." },
    { id = "g_gather", when = { profession = "Herbalism" }, text = "An herbalist, I'd wager, by the satchel. Whatever you've picked, the Apothecarium wants it more than you do, so list it." },
  },
  notice = {
    { id = "n_mining", cat = "craft", when = { profession = "Mining" },
      text = "A miner, and a welcome one. The War Quarter's forges have been outbidding each other for ore all month." },
  },
  start = "hello",
  nodes = {
    d2_yarly = {
      lines = {
        { id = "d2_yarly_1", text = "We do, over the counter when the hall's quiet. He writes everything down in that long book of his and I keep it in my head, and we disagree about why prices move and agree about where they're going, which is the useful half." },
      },
      choices = {
        { text = "Who's usually right?", next = "d2_yarly2" },
        { text = "A friendly rivalry.", next = "BACK", reply = "Friendly enough. We'd both be bored into a second grave without the other." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    d2_yarly2 = {
      lines = {
        { id = "d2_yarly2_1", text = "He is, on timing, and I am, on cause, and between us we've called most of the war's turns a week early. Nobody ever asks us, of course, because who takes advice from auctioneers?" },
      },
      choices = {
        { text = "I might.", next = "BACK", reply = "Wiser than most captains, then. Buy iron before the next push." },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    d2_strange = {
      lines = {
        { id = "d2_strange_1", text = "Mourning veils, one spring, selling faster than bandages. It turned out the Scourge had broken through at a farm near the Bulwark, and the families of the Deathguards there were buying veils before the official list came down." },
      },
      choices = {
        { text = "They knew before the captains.", next = "d2_strange2" },
        { text = "Grim, how prices know first.", next = "d2_strange2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    d2_strange2 = {
      lines = {
        { id = "d2_strange2_1", text = "Families always know first, and the market knows because families buy. I told Andrew Brownell about it afterwards, and he started sending one of his people to watch the veil stalls, which I thought was very clever of him." },
      },
      choices = {
        { text = "A clever use of a sad thing.", next = "BACK" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    d2_ench = {
      lines = {
        { id = "d2_ench_1", text = "Strange dust sells steadily, and the shards sell well when the zeppelin's brought in a new lot of adventurers. List them in the evening, after the crafters have closed, and you'll catch the ones who want to work through the night." },
      },
      choices = {
        { text = "I'll list tonight, then.", next = "BUSINESS" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", text = "Auctioneer Stockton. I call the lots like the others, but I also keep track of them, and you'd be surprised how much of the world you can read off a price list if you look at it every day." },
      },
      again = {
        { id = "h_again", text = "Figures I have for nearly everything, so try me." },
        { id = "h_again2", text = "Knowledge keeps better than most of what I sell." },
      },
      choices = {
        { text = "An honest auction lets every bidder see the same price.", next = "BACK", reply = "Every bidder sees it, friend. Whether they understand it is their own affair.", fx = { align = { honor = 1 } } }, -- dp_stance
        { text = "Buy low, bid it up, and let the fools pay the difference.", next = "BACK", reply = "You'd do well here, and I'd be keeping an eye on your bids.", fx = { align = { honor = -1 } } }, -- dp_stance
        { text = "What do the prices tell you?", next = "prices" },
        { text = "What should I be gathering to sell?", next = "gather" },
        { text = "Where do all these goods come from?", next = "source" },
        { text = "Show me today's listings.", next = "BUSINESS" },
        { text = "What did a factor's clerk do in the capital?", next = "as_clerk" },
        { text = "Do you and Yarly compare figures?", next = "d2_yarly" },
        { text = "What's the strangest thing the prices ever told you?", next = "d2_strange" },
        { text = "Do enchanting dusts sell well here?", next = "d2_ench", when = { profession = "Enchanting" } },
        { text = "Thank you, Stockton.", next = "END" },
      },
    },
    prices = {
      lines = { { id = "p_default", text = "When iron climbs, the Deathguard is arming for something, and when swiftthistle climbs, the rogues are. Just now it's the plague herbs that won't stay on the list, so I'd say the Apothecaries are close to something they like." } },
      choices = {
        { text = "Does that worry you?", next = "worry" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    worry = {
      lines = { { id = "w_default", text = "I am already dead, so there's a limit to what they can do to me. I'd sell before the news breaks rather than after, though, and that is as much worrying as I do." } },
      choices = { { text = "Let me ask you about something else.", next = "BACK" } },
    },
    gather = {
      lines = { { id = "gather_default", text = "Herbs, if you've the knack, since nothing else sells so surely in this city. Failing that, bring ore or hides, because the War Quarter and the Rogues' Quarter never have enough of either." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    source = {
      lines = { { id = "s_default", text = "From everywhere the Horde can reach, and a few places it can't officially. An orc lists a hide in Orgrimmar and a Forsaken tailor has it by the next post, and the goblins who carry it take their cut twice." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    as_clerk = {
      lines = { { id = "as_c_default", text = "Kept the books for a wool factor who bought from every farm in Tirisfal and sold to every tailor in the capital. I knew the price of a fleece in Brill before the farmer did. Then the farmers died, and so did the price." } },
      choices = {
        { text = "And now you watch the war through prices?", next = "as_war" },
        { text = "I could use your figures for my trade.", next = "BACK", when = { profession = { "Herbalism", "Mining", "Skinning" } }, reply = "Bring me your goods, then, and I'll tell you what they'll fetch. Honestly, for once." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    as_war = {
      lines = { { id = "as_w_default", text = "Iron up means the Bulwark is short of blades. Peacebloom down means the Society has found something better to brew with, and I'd rather not know what. Linen up, always, because somebody somewhere is always bleeding." } },
      choices = {
        { text = "Should the auction house profit from the war?", next = "as_stance" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    as_stance = {
      lines = { { id = "as_s_default", text = "The house takes its cut from every sale, whether it's bandages for the Bulwark or poison for the Scarlets. I've been told I ought to feel something about that. I feel the cut, and that's my job." } },
      choices = {
        { text = "Trade is trade. Someone must keep the market running.", next = "BACK", reply = "Thank you. You'd be astonished how few people say so.", fx = { align = { honor = -1 } } },
        { text = "Profiting from the dying is low, even for the dead.", next = "BACK", reply = "Low and steady. I've seen worse business, believe me.", fx = { align = { honor = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },
  topics = {
    advice = { { id = "tp_advice_x", text = "Sell on the day the soldiers are paid, and buy on the day after a battle." } },
    goblins = { { id = "tp_goblins_x", text = "The Steamwheedle runs the neutral houses, and they charge accordingly. I admire them, from a distance." } },
    background = { { id = "tp_bg", text = "I was a factor's clerk in the capital upstairs, back when it had a market square. The square is rubble now, and the trade simply moved down a floor." } },
    _none = { { id = "tp_none", text = "I've no figures on that, and I don't guess without figures. Ask me what it costs instead." } },
  },
}
