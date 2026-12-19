-- More of the Apothecarium: the chemist brothers Cuely and Fuely, and Parqual Fintallas, the
-- historian who asks the Test of Lore's question. Voices: bibles/uc_apothecarium_more.md
local P = RPGDialogueAPI:Pack("rpgd.undercity")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

---------------------------------------------------------------------------
-- Chemist Cuely: studies a sick tauren with great interest and little warmth.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_cuely", id = TODO_NPC("Chemist Cuely"), name = "Chemist Cuely",
  bible = "bibles/uc_apothecarium_more.md", role = "scholar", tier = "quest",
  communities = { "undercity", "apothecarium" }, temper = { "cheerful", "precise" }, values = { "curious", "loyal" },
  notices = { "race", "craft" },
  impression = {
    first = "He is very helpful, which somehow makes it worse.",
    third = "{name} met Chemist Cuely, an apothecary studying the illness of Thersa Windsong in the Undercity.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, you're back! Do come in, my patient's been asking after you. Well, groaning after you, but I take it as a compliment." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Careful of the bucket and state your business. My patient's ill again, and I've little time for anything else." },
    { id = "g_hi", text = "Step round the bucket, my patient's been ill again. Now, what can I do for you?" },
    { id = "g_vials", when = { questActive = TODO_QUEST("Seeping Corruption") }, text = "Have you filled the vials? Thersa's colour is going from grey to green, and I'd like the samples before she reaches blue." },
  },

  notice = {
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "Another tauren, how splendid. Would you mind if I took your pulse, purely for comparison? No? Pity." },
    { id = "n_alch", cat = "craft", when = { profession = "Alchemy" },
      text = "An alchemist, good, then you'll appreciate a properly labelled vial. Most of our errand-runners mix up the numbers." },
  },

  start = "hello",
  nodes = {
    w3_comfort = {
      lines = {
        { id = "w3_comfort_1", text = "As comfortable as a tauren can be in a cellar with no sky, which she tells me is not very. I've had a pallet of straw brought down from Brill and a window painted on the wall by a Deathguard with some talent, and she says the clouds are the wrong shape, but she looks at them." },
        { id = "w3_comfort_2", when = { race = "Tauren" }, text = "Not very, she tells me, and you'll understand that better than I can. I had straw brought down from Brill and a sky painted on the wall, and she says the clouds are the wrong shape, but I've seen her look at them for hours." },
      },
      choices = {
        { text = "The painted sky was a kind thought.", next = "BACK", reply = "It was a practical one, friend. A calm patient gives cleaner samples, but I won't pretend I didn't enjoy watching it go up." },
        { text = "Does she talk about home?", next = "w3_home" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    w3_home = {
      lines = {
        { id = "w3_home_1", text = "Of Mulgore, every evening, and of a herd of plainstriders she used to count from a hill near Bloodhoof Village. I write down everything she says, because her colour changes when she speaks of it, and that is the most interesting thing her blood has done all week." },
      },
      choices = {
        { text = "Even her homesickness is data to you. Something else.", next = "BACK" },
      },
    },
    d2_notes = {
      lines = {
        { id = "d2_notes_1", text = "Master Apothecary Faranell reads every note this bench produces, which is a great honour and a great deal of pressure. He returned my last report with one word written in the margin, and the word was 'more.'" },
      },
      choices = {
        { text = "More what?", next = "d2_notes2" },
        { text = "That sounds like praise, of a sort.", next = "d2_notes2" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    d2_notes2 = {
      lines = {
        { id = "d2_notes2_1", text = "More detail, more samples, more of everything, I think. Fuely says it means he's pleased, since when the Master is displeased he writes nothing at all and simply moves you to the sewers." },
      },
      choices = {
        { text = "Then keep him pleased.", next = "BACK", reply = "I intend to. I have no wish to study the sewers, though Fuely says the oozes there are marvellous." },
        { text = "Let me ask you something else.", next = "BACK" },
      },
    },
    d2_azshara = {
      lines = {
        { id = "d2_azshara_1", text = "A very long way, and that's what makes Thersa so valuable! Whatever's in those tide pools by the Ruins of Eldarath has travelled half the world inside her, and it's still active, which tells us something about how hardy it is." },
      },
      choices = {
        { text = "Could it spread?", next = "d2_azshara2" },
        { text = "You're excited about a sickness.", next = "BACK", reply = "Of course I am! Nothing is so instructive as a disease nobody has named yet." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    d2_azshara2 = {
      lines = {
        { id = "d2_azshara2_1", text = "Not from her, I'm fairly sure, or I'd be green as well, and I've checked twice this morning. But the Society would like a sample from the pools themselves, and if you ever pass through Azshara, I'd pay well for a vial." },
      },
      choices = {
        { text = "I'll keep it in mind.", next = "BACK" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    d2_heal = {
      lines = {
        { id = "d2_heal_1", text = "You could, and I'd thank you not to, at least not until I've written down how she feels without it. Once I've noted the baseline, you're welcome to try, and I'll note that too." },
      },
      choices = {
        { text = "You're a hard man, Cuely.", next = "BACK", reply = "I'm a careful one. She'll be glad of it, when the elixir works." },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Chemist Cuely, at your service, and that's my brother Fuely at the next bench. You see that tauren behind me, the one who looks as though she's about to be ill? She's my current study, and she's fascinating." },
        { id = "h_before", when = { minLevel = 48, questBefore = TODO_QUEST("Seeping Corruption") },
          text = "Thersa says naga wounded her in the Ruins of Eldarath in Azshara, and then she drank from a tide pool on the beach, and now she's nauseous, among other things. I'd very much like to know what she drank, and I have a box of empty vials for whoever fetches it." },
        { id = "h_after", when = { questDone = TODO_QUEST("Seeping Corruption") },
          text = "Thersa drank the elixir and she's still standing, which I count as a success, though I've written it down as a partial one. Thank you for your help with her." },
      },
      again = {
        { id = "h_again", text = "I have notes to write, but I can write and talk at once, and Thersa's dozing." },
        { id = "h_again2", text = "Yes? Ask away, I love a question." },
      },
      choices = {
        { text = "What's wrong with Thersa?", next = "thersa" },
        { text = "What's a tauren to the Society?", next = "why" },
        { text = "Tell me about your brother.", next = "brother" },
        { text = "She's one of my people. Is she in danger?", next = "kin", when = { race = "Tauren" } },
        { text = "Who reads your notes on Thersa?", next = "d2_notes" },
        { text = "Azshara is a long way from here.", next = "d2_azshara" },
        { text = "I could ease her nausea, at least.", next = "d2_heal", when = { class = { "PRIEST", "SHAMAN", "DRUID" } } },
        { text = "Is Thersa comfortable here, at least?", next = "w3_comfort" },
        { text = "I'll leave you to your patient.", next = "END" },
      },
    },
    thersa = {
      lines = { { id = "th_default", text = "Nausea, fever, a greenish tint, and she's been sick three or four times on my floor today, which is quite a lot for one tauren. Whatever's in those tide pools came from the naga's ruins, and I suspect it's been seeping into the sea for a very long time." } },
      choices = {
        { text = "Can you cure her?", next = "elixir" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    elixir = {
      lines = { { id = "el_default", text = "I'm brewing an elixir that may cure her or may not, and we won't know until she drinks it. That's rather the exciting part, isn't it?" } },
      choices = {
        { text = "That's no way to treat a patient.", next = "patient" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    patient = {
      big = true,
      lines = { { id = "pa_default", text = "She came to us, friend, after the priests and the shaman both failed her, and I'm the only one still trying. If she's also teaching the Society something useful while I try, I don't see the harm in it." } },
      choices = {
        { text = "Knowledge gained from her pain is still knowledge.", next = "BACK", reply = "Knowledge, friend, and she'd say the same if she could still speak clearly. I'll write her name at the top of the findings.", fx = { affinity = 1, align = { light = -1 } } },
        { text = "She's a person, not a sample. Remember that.", next = "BACK", reply = "I remember it every morning when I change her dressings, friend, which is more than the priests did. Don't lecture me in my own ward.", fx = { align = { light = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    why = {
      lines = { { id = "wh_default", text = "The Society cares about anything that makes a living body sick, and Thersa is a living body with a very unusual sickness. What poisons a tauren might poison other things, and the Dark Lady has a great many enemies with stomachs." } },
      choices = { { text = "Let me take this another way, Cuely.", next = "BACK", fx = { learn = { "new_plague" } } } },
    },
    brother = {
      lines = { { id = "br_default", text = "Fuely studies slimes and oozes, and I study whatever the slimes and oozes do to people, so we share a bench and most of our arguments. We were chemists together in Lordaeron, before, and dying didn't change that much." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    kin = {
      lines = { { id = "ki_default", text = "In danger? She's been in danger since she drank from that pool, friend, and I'm the one keeping her upright. If you'd like to sit with her while she drinks the elixir, I'd welcome it, since she seems calmer around her own kind." } },
      choices = { { text = "Let me take this another way, Cuely.", next = "BACK" } },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "A chemist in Lordaeron, a chemist in the Undercity, and in between a short period I don't recall. It hasn't affected my work." } },
    advice = { { id = "tp_ad", text = "Never drink from a tide pool near naga ruins. I'd have thought that was obvious, but here we are." } },
    _none = { { id = "tp_none", text = "Not something I've studied, I'm sorry to say. Try my brother, he's studied stranger things." } },
  },
}

---------------------------------------------------------------------------
-- Chemist Fuely: slimes, oozes, and utter devotion to the Dark Lady.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_fuely", id = TODO_NPC("Chemist Fuely"), name = "Chemist Fuely",
  bible = "bibles/uc_apothecarium_more.md", role = "scholar", tier = "quest",
  communities = { "undercity", "apothecarium" }, temper = { "cheerful", "grim" }, values = { "loyal", "curious" },
  notices = { "race", "craft" },
  impression = {
    first = "He smiles a great deal, and none of it reaches his eyes.",
    third = "{name} met Chemist Fuely, an apothecary in the Undercity studying oozes for Lady Sylvanas.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Back to the bench, and how lovely to see you! I've a new sample I'm dying to show you, and I mean that quite literally." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Back in the lab? Careful of the jars, and do be brief; I've samples to test and none of them involve you." },
    { id = "g_hi", text = "Careful, that jar is alive, more or less. What brings you to my bench?" },
    { id = "g_slime", when = { questActive = TODO_QUEST("A Sample of Slime...") }, text = "Felwood samples? Put them by the testing equipment, and we'll see which of them are most corrupt." },
    { id = "g_back", when = { metBefore = true }, text = "Back to the bench! Mind your sleeve, the green one's been reaching for things since you left." },
  },

  notice = {
    { id = "n_forsaken", cat = "race", when = { race = "Scourge" },
      text = "One of us, and walking about doing errands for the Dark Lady. Good, good, that's how it should be." },
    { id = "n_alch", cat = "craft", when = { profession = "Alchemy" },
      text = "An alchemist, by those fingers. Then you won't flinch when I tell you what the yellow jar did to the last spoon I put in it." },
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "A tauren! Your people say the land is alive, and I've a jar here that rather proves it, though perhaps not in the way your elders mean." },
  },

  start = "hello",
  nodes = {
    w3_zinge = {
      lines = {
        { id = "w3_zinge_1", text = "Apothecary Zinge, who keeps the Apothecarium's stores and counts every vial that goes out of them twice. Her assistants are clumsy, bless them, and what they spill is the best food my jars get all week, so I've never once complained to her about the floor." },
      },
      choices = {
        { text = "She must know you feed her spills to oozes.", next = "w3_secret" },
        { text = "A tidy stores room is a safe one.", next = "BACK", reply = "A tidy stores room is a dull one, friend, but I take your point, and so does Zinge, constantly." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    w3_secret = {
      lines = {
        { id = "w3_secret_1", text = "She suspects, and she has never asked, and I've never offered. Between Society colleagues that's very nearly a friendship, and I'd hate to spoil it by explaining the brick on the jar." },
      },
      choices = {
        { text = "I won't mention it. Something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Chemist Fuely, of the Royal Apothecary Society. Lady Sylvanas has ordered the investigation of the natural phenomena of Azeroth, because she feels there's something great to be learned from its secretive past, and I'm investigating slimes." },
        { id = "h_forsaken", when = { race = "Scourge" },
          text = "Chemist Fuely, and my brother and I have dedicated ourselves to Sylvanas, our beacon when times were darkest. We'll take what's owed to us, and we'll repay the pain tenfold, and we'll do it with smiles on our faces." },
        { id = "h_melding", when = { questDone = TODO_QUEST("Melding of Influences") },
          text = "The merged sample, what a tale it told! Who would have thought the corrupt ooze and the pure one would treat each other that way? I'll be years working through it." },
      },
      again = {
        { id = "h_again", text = "More questions? I adore questions, nearly as much as samples." },
        { id = "h_again2", text = "The oozes aren't going anywhere, I hope. Ask away." },
        { id = "h_again3", text = "Yes, yes, ask. I'm only waiting for this one to finish digesting." },
      },
      choices = {
        { text = "What is it about slimes that interests you?", next = "slimes" },
        { text = "What do you want from Felwood?", next = "felwood" },
        { text = "Why are you so devoted to Sylvanas?", next = "devotion" },
        { text = "What does the Dark Lady want with all this?", next = "purpose", when = { race = "Scourge" } },
        { text = "You and your brother share this bench.", next = "brother" },
        { text = "That jar is climbing its own glass.", next = "jar" },
        { text = "I'd like to see your testing equipment.", next = "equip", when = { profession = { "Alchemy", "Engineering" } } },
        { text = "Who is Zinge?", next = "w3_zinge" },
        { text = "I'll leave you to your jars.", next = "END" },
      },
    },
    slimes = {
      lines = { { id = "sl_default", text = "The creatures all seem alike in their make-up, but greatly affected by their surroundings, which makes them a perfect record of the land they live in. A slime from Felwood is a different thing from a slime in Un'Goro, and the difference tells you what the land has been through." } },
      choices = {
        { text = "And what has Felwood been through?", next = "felwood" },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    felwood = {
      lines = { { id = "fe_default", text = "Infernals, demons and the Scourge, and the slimes there supposedly crept up through the earth during the attacks, around pools touched by fel. Bring me samples, test them on the equipment beside me, and we'll learn which are the most corrupt." } },
      choices = {
        { text = "And then?", next = "ungoro" },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    ungoro = {
      lines = { { id = "un_default", text = "Then we take the most corrupt of them to Un'Goro Crater, where the primal oozes are as pure as anything left in the world, and we let the two meet. I suspect Lady Sylvanas's hunch was more insightful than even she knew." } },
      choices = { { text = "Let me ask you about something else, Fuely.", next = "BACK" } },
    },
    devotion = {
      big = true,
      lines = { { id = "de_default", text = "She broke our chains when the Lich King's voice was all we had in our heads, and she gave us a city and a purpose instead. We will not remain weak, and we won't be told by the living what we're allowed to become." } },
      choices = {
        { text = "The Forsaken have earned the right to choose.", next = "BACK", reply = "We have, with every bone we carried out of Lordaeron's ruin. Say it louder, if you like; the living should hear it.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "Devotion that blind is dangerous, chemist.", next = "BACK", reply = "Dangerous to whom, friend, the living? I'll keep my devotion, and they can keep their fear.", fx = { align = { order = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    purpose = {
      big = true,
      lines = { { id = "pu_default", text = "Whatever she wants, and I've learned not to ask. The Society's masters have their own work, with their own plans, and I'd be lying if I said I knew all of it, but I trust her completely." } },
      choices = {
        { text = "So do I. She's earned that much.", next = "BACK", reply = "She has, a hundred times over, and every Forsaken who can still think owes her for it.", fx = { affinity = 1, align = { light = -1 } } },
        { text = "Trust is fine. I'd still like to know.", next = "BACK", reply = "So would I, some nights, but wanting to know is how the living got into so much trouble. I'll wait to be told.", fx = { align = { light = 1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK", fx = { learn = { "new_plague" } } },
      },
    },
    brother = {
      lines = { { id = "br_default", text = "Cuely and I have shared a bench since we were boys grinding willow bark for a lord's headaches. He studies what makes things sick and I study what's left afterwards, so between us we have the whole of a disease, start to finish." } },
      choices = {
        { text = "Do you ever quarrel?", next = "brother2" },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    brother2 = {
      lines = { { id = "br2_default", text = "Only over the good pestle. He says scorpid venom is the more elegant study and I say an ooze has more to teach, and Master Apothecary Faranell says we may both be quiet and work. He's right, of course, and we go on smiling." } },
      choices = {
        { text = "You do smile a great deal.", next = "BACK", reply = "We made a promise about it, the day she freed us. It costs nothing, and it unsettles the living wonderfully.", fx = { trait = { curious = 1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    jar = {
      lines = { { id = "jr_default", text = "So it is! That one came from the sewers under this very city, and it has learned where the lid is. They aren't clever, exactly, but they remember what has fed them, and I find that rather touching." } },
      choices = {
        { text = "What do you feed it?", next = "jar2" },
        { text = "I'd keep a heavier lid on it.", next = "BACK", reply = "There's a brick on it at night now, for reasons I'd rather not discuss." },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    jar2 = {
      lines = { { id = "jr2_default", text = "Scraps, and whatever Zinge's assistants spill. I've a brick on the lid at night since the business with Doctor Halsey's notes, which it ate, and which he believes were stolen by a rival. I've not found the right moment to tell him." } },
      choices = {
        { text = "I won't tell him either.", next = "BACK", fx = { affinity = 1, trait = { discreet = 1 } } },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    equip = {
      lines = { { id = "eq_default", text = "Oh, gladly, nobody ever asks! It's a row of reagent wells and a lens, and you lay the sample across them and watch which well it runs from. A healthy ooze avoids the fel salts, and a corrupt one goes straight for them like a child to honey." } },
      choices = {
        { text = "Simple, and rather clever.", next = "BACK", reply = "Simple is all I trust. The complicated apparatus is at the other end of the hall, and so are the people missing fingers.", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I worked beside my brother in Lordaeron, making tinctures for the nobility. Now we work for someone who deserves it." } },
    advice = { { id = "tp_ad", text = "Never let an ooze sit near the window, friend, they get ideas." } },
    sylvanas = { { id = "tp_syl", text = "Our beacon, friend, and I'll not hear a word against her at this bench. The oozes agree with me, or at any rate they've never objected." } },
    scourge = { { id = "tp_scourge", text = "We were theirs, and I remember enough of it to keep smiling at my work. Every jar here is a small answer to them." } },
    _none = { { id = "tp_none", text = "If it isn't slime, I'm afraid I can't help you. Cuely might, if it makes someone sick." } },
  },
}

---------------------------------------------------------------------------
-- Parqual Fintallas: the historian who asks the Test of Lore's question.
---------------------------------------------------------------------------
P:NPC {
  key = "uc_parqual", id = TODO_NPC("Parqual Fintallas"), name = "Parqual Fintallas",
  bible = "bibles/uc_apothecarium_more.md", role = "scholar", tier = "quest",
  communities = { "undercity", "apothecarium" }, temper = { "sharp", "proud" }, values = { "curious", "honest" },
  notices = { "race", "class" },
  impression = {
    first = "He is scornful of brawn and quietly starved for books.",
    third = "{name} met Parqual Fintallas, a Forsaken historian in the Apothecarium who sets the Test of Lore's question.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ah, the candidate returns, and with a book, I hope. You're the only one who listens, so come in and let me talk." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "You again. If you've come to tell me how strong you are, I'd rather you didn't. If not, be quick." },
    { id = "g_hi", text = "If you've come to borrow a book, I haven't any, and if you've come to steal one, I haven't any either." },
    { id = "g_test", when = { questActive = TODO_QUEST("Test of Lore") }, text = "Ah, the candidate. Have you brought the book, or have you come to tell me how strong you are again?" },
  },

  notice = {
    { id = "n_mage", cat = "class", when = { class = "MAGE" },
      text = "Mage, so you've at least held a book before. Whether you read it is another question." },
    { id = "n_tauren", cat = "race", when = { race = "Tauren" },
      text = "A tauren student of lore, which still surprises me. Your people remember everything by song, I'm told, and I've always envied that." },
  },

  start = "hello",
  nodes = {
    d2_peers = {
      lines = {
        { id = "d2_peers_1", text = "Very few, and none of them in the Apothecarium, where the past is only interesting if it can be boiled. Bethor Iceshard keeps a library of sorts in the Royal Quarter, and Salazar Bloch sells books in the Magic Quarter, though he'd rather keep them than sell them." },
      },
      choices = {
        { text = "Do you visit Bloch?", next = "d2_peers2" },
        { text = "A lonely trade, then.", next = "BACK", reply = "Lonely enough, but Bloch's shop is never far, and his books make good company." },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    d2_peers2 = {
      lines = {
        { id = "d2_peers2_1", text = "Every week, and he lets me read the books he won't sell, which is most of them. We argue about the dates of the Second War, and he's wrong about them, and I let him be wrong because the books are worth it." },
      },
      choices = {
        { text = "A fair bargain.", next = "BACK" },
        { text = "Let me ask you something else, Parqual.", next = "BACK" },
      },
    },
    d2_lies = {
      lines = {
        { id = "d2_lies_1", text = "The Perenoldes of Alterac, without question. They wrote their own histories to show a loyal house wronged by jealous neighbours, and then the old king sold the Alliance to the Horde, and the histories were rather difficult to sell after that." },
      },
      choices = {
        { text = "Did you write for them?", next = "d2_lies2" },
        { text = "History is written by the guilty, then.", next = "BACK", reply = "By whoever pays the scribe, and the guilty always pay best." },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    d2_lies2 = {
      lines = {
        { id = "d2_lies2_1", text = "I declined, and they hired a man from Dalaran who rhymed. His book is still in print, for all I know, and his rhymes were even worse than his facts." },
      },
      choices = {
        { text = "A historian's revenge.", next = "BACK", reply = "The only kind available to us. I've enjoyed every moment of it." },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    d2_song = {
      lines = {
        { id = "d2_song_1", text = "So Braug Dimspirit tells me, and I'll grant that a song is harder to burn than a book. But a song changes a little every time it's sung, and a book stays wrong in exactly the same way for ever, which is a sort of honesty." },
      },
      choices = {
        { text = "A song remembers what matters.", next = "BACK", reply = "Perhaps. I'd still like to read it, if anyone ever writes it down." },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    pfl_library = {
      lines = {
        { id = "pfl_library_l", narr = "His jaw tightens, and for a moment the scholar's sneer slips into something rawer.", text = "Most of it is gone. What the fires of the fall missed, the damp and the Scourge finished, and the shelves above us now hold rats and fallen masonry. I have climbed into those ruins a dozen times since, and I have carried down perhaps forty volumes, which is less than a single shelf of what was there." },
      },
      choices = {
        { text = "What did you manage to save?", next = "pfl_saved" },
        { text = "Was there anything you were looking for?", next = "pfl_seek" },
        { text = "Necromantic texts found there should be burned.", next = "pfl_burn", fx = { align = { light = 1 } } },
        { text = "Every book is worth keeping, whatever it teaches.", next = "pfl_keep", fx = { align = { light = -1 } } },
        { text = "Let us turn to another subject.", next = "BACK" },
      },
    },
    pfl_saved = {
      lines = { { id = "pfl_saved_l", text = "A genealogy of House Menethil, three volumes of tax rolls, a herbal with half its plates missing, and a children's primer that I cannot bring myself to throw away. Nothing a warrior would cross a street for. Everything a historian would die for, had he not already." } },
      choices = {
        { text = "A primer is a touching thing to keep.", next = "BACK", reply = "Someone learned to read from it once. That ought to count for something.", fx = { affinity = 1 } },
        { text = "I'd like to ask about something else.", next = "BACK" },
      },
    },
    pfl_seek = {
      lines = { { id = "pfl_seek_l", text = "The chronicle of the Second War kept by the king's own clerks, with every treaty and every lie in Terenas's own hand. If it survived, it would answer questions half the nobles of Lordaeron hoped would never be asked. I have not found it, and I begin to suspect that someone found it before me." } },
      choices = {
        { text = "Someone in this city, perhaps?", next = "BACK", reply = "Perhaps. The Apothecarium is full of people who collect secrets for less scholarly reasons.", fx = { affinity = 1 } },
        { text = "Something else, then.", next = "BACK" },
      },
    },
    pfl_burn = {
      lines = { { id = "pfl_burn_l", text = "Burn them, and you leave the next necromancer to learn his trade from nothing but his own cruelty. I have burned two books in my life, and I regretted the second. Though I'll grant you, one of them was bound in something I'd rather not name, and the fire suited it." } },
      choices = {
        { text = "Then you understand the danger.", next = "BACK", reply = "Better than most. I was killed by the people who wrote those books.", fx = { affinity = 1 } },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    pfl_keep = {
      lines = { { id = "pfl_keep_l", text = "At last, someone with sense. A book is a witness, and a witness is not guilty of the crime it saw. That said, I keep a few volumes behind a locked case, and I would not hand the key to anyone in this room." } },
      choices = {
        { text = "Your secrets are safe with me.", next = "BACK", reply = "I doubt that, but it's kind of you to say so.", fx = { affinity = 1 } },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_default", key = true, text = "Parqual Fintallas, historian, though there's very little history in this city that anyone wants recorded. I knew all there was to know about Lordaeron once, and now I'm learning a darker sort of history." },
        { id = "h_braug", when = { questActive = TODO_QUEST("Test of Lore") },
          text = "Braug Dimspirit sent you? You braved Dor'Danil, took a leap of faith, and overpowered an elemental, did you? You're probably some adventurer who overheard it in a tavern, but so be it, I'll set you my task." },
        { id = "h_passed", when = { questDone = TODO_QUEST("Final Passage") },
          text = "You passed, and I'll admit I had my doubts whether you'd studied that book. Knowledge outlasts strength, {name}, and it seems you have some of both." },
      },
      again = {
        { id = "h_again", text = "Well? A scholar asks more than one question." },
        { id = "h_again2", text = "I have nothing but time, and almost nothing to read." },
      },
      choices = {
        { text = "What became of Lordaeron's royal library?", next = "pfl_library" },
        { text = "What is the Test of Lore?", next = "test" },
        { text = "Is knowledge really worth more than strength?", next = "knowledge" },
        { text = "Where would I find this book?", next = "monastery" },
        { text = "You were a historian in life?", next = "life" },
        { text = "Do you miss your books from before?", next = "books", when = { race = "Scourge" } },
        { text = "Who else in this city cares for history?", next = "d2_peers" },
        { text = "Which noble house lied most about its past?", next = "d2_lies" },
        { text = "My people keep their history in song.", next = "d2_song", when = { race = "Tauren" } },
        { text = "I'll leave you to your studies.", next = "END" },
      },
    },
    test = {
      lines = { { id = "te_default", text = "Dorn Plainstalker in Thousand Needles sets his candidates their tests of faith and strength, and Braug Dimspirit in Stonetalon asks the first half of this one. I ask the second, which tests the mind, the part most candidates forget they have." } },
      choices = {
        { text = "What will you ask me?", next = "question" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    question = {
      lines = { { id = "qu_default", text = "I'll ask you only after you've brought me the book and read it, and I won't tell you more than that. Take all the time you need to answer, because there's no pressure to answer quickly, only to answer correctly." } },
      choices = { { text = "I had something else on my mind, Parqual.", next = "BACK" } },
    },
    knowledge = {
      big = true,
      lines = { { id = "kn_default", text = "Every fool with a sword in Lordaeron died just as quickly as the scholars did, and the scholars at least understood why. Your arm will give out in time; what you know of the world stays useful long after." } },
      choices = {
        { text = "Understanding why didn't save anyone, Parqual.", next = "BACK", reply = "It didn't, and that's my great failure, I suppose. But it might save the next lot, if they ever listen.", fx = { align = { honor = -1 } } },
        { text = "Then I'll learn the history before I swing again.", next = "BACK", reply = "Splendid, and you'll be the first of my students who ever said so. Sit down, and I'll start with the Second War.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Can we turn to something else?", next = "BACK" },
      },
    },
    monastery = {
      lines = { { id = "mo_default", text = "In the Scarlet Monastery, north in Tirisfal Glades, there's a library, and in it a book called Beginnings of the Undead Threat. The paladins there use it to train their recruits to hate us, so you'll find it well guarded and very well thumbed." } },
      choices = {
        { text = "What's special about that book?", next = "monastery2" },
        { text = "Let me take this in another direction.", next = "BACK", fx = { learn = { "scarlet_crusade" } } },
      },
    },
    monastery2 = {
      lines = { { id = "m2_default", text = "Uncomfortable reading, and that's exactly the point. It tells how the plague began and who carried it, and the Crusade has taught it wrong for years. A student of lore should know the truth of how this kingdom died." } },
      choices = { { text = "I had something else on my mind, Parqual.", next = "BACK", fx = { learn = { "scarlet_crusade" } } } },
    },
    life = {
      lines = { { id = "li_default", text = "I wrote the histories of a dozen noble houses in Lordaeron, and I could tell you which ones lied about their ancestors. Most of them did, and most of them are standing in this city now, pretending they never had any." } },
      choices = { { text = "I would rather hear about something else.", next = "BACK" } },
    },
    books = {
      big = true,
      lines = { { id = "bo_default", text = "The Forsaken are strongly discouraged from going back to our old lives, so I tried to fetch my books quietly, and they were taken from me at the gate. I don't regret trying, though I'd advise you to be more careful than I was." } },
      choices = {
        { text = "The past is gone. The Dark Lady is right.", next = "BACK", reply = "She may be, and I'll not argue with her in her own city. I only wish she'd let me keep the books.", fx = { align = { order = 1 } } },
        { text = "Your books are yours. They had no right.", next = "BACK", reply = "They had every right, because she gave it to them, and that's the trouble with rights. Still, thank you for saying it.", fx = { affinity = 1, align = { order = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I kept the records of a kingdom that no longer exists, which makes me either very important or entirely useless." } },
    advice = { { id = "tp_ad", text = "Read the book your enemy reads, {class}. It tells you what he thinks he's fighting." } },
    _none = { { id = "tp_none", text = "I don't know, and I dislike saying so, so I'll thank you not to ask me again." } },
  },
}
