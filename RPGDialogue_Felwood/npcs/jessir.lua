-- Jessir Moonbow, at the Emerald Sanctuary, waiting on two friends who went into Jaedenar.
-- Voice: bibles/jessir.md
local P = RPGDialogueAPI:Pack("rpgd.felwood")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "jessir", id = TODO_NPC("Jessir Moonbow"), name = "Jessir Moonbow",
  bible = "bibles/jessir.md", role = "questgiver", tier = "quest",
  communities = { "emerald_sanctuary" }, temper = { "warm", "anxious" }, values = { "loyal", "protective" },
  notices = { "pet", "paladin" },

  impression = {
    first = "The two friends she came to meet never arrived.",
    third = "{name} met Jessir Moonbow, who waits at the Emerald Sanctuary for two friends who went looking for the Shadow Council.",
  },

  greetings = {
    { id = "dp_qw", when = { metBefore = true, disposition = { min = 60 } }, text = "Ishnu-alah, friend, and welcome back. My wolf doesn't growl at you any more, and I've stopped asking you about Jaedenar." },
    { id = "dp_qc", when = { metBefore = true, disposition = { max = 34 } }, text = "Ishnu-alah. Have you come from Jaedenar? No? Then forgive me, but I've no wish to talk long today." },
    { id = "g_default", text = "Ishnu-alah. Have you come up the road from Jaedenar? Forgive me, I ask everyone that.", when = { ["not"] = { questDone = TODO_QUEST("Rescue From Jaedenar") } } },
    { id = "g_della", text = "Della, sit. Don't mind my wolf; she growls at strangers, but she doesn't mean a word of it." },
    { id = "g_wait", when = { questBefore = TODO_QUEST("Rescue From Jaedenar") }, text = "Still no word from Arko'narin and Trey, and they're days late now. I keep telling myself the road is simply slow." },
    { id = "g_arko", when = { questDone = TODO_QUEST("Rescue From Jaedenar") }, text = "Arko's on her way to Darnassus because of you. I can breathe again, a little." },
    { id = "g_trey", when = { questDone = TODO_QUEST("The Remains of Trey Lightforge") }, text = "Trey's resting now, thanks to you. I light a candle for him every night, and Della sits with me while I do." },
    { id = "g_away", when = { away = 14 }, text = "You've been gone {away}, and I caught myself watching the road for you as well. Old habits, I suppose." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You've grown much harder since you first stopped here, and I think Jaedenar would think twice about you now." },
    { id = "g_word_helped", when = { word = "helped" }, text = "The druids say you've been helping around the sanctuary. It's good to know there are kind hands on this road." },
    { id = "g_word_angered", when = { word = "angered" }, text = "Someone at the sanctuary is cross with you, and I don't want to know the details. We're all frightened up here, and fear makes short tempers." },
  },

  notice = {
    { id = "n_pet", cat = "pet", when = { pet = { type = "Beast" } },
      text = "Della likes {pet}, which is rare; she usually just stares at other beasts until they leave. Keep it close in Felwood, because the wolves here aren't wolves any more." },
    { id = "n_paladin", cat = "paladin", when = { class = "PALADIN" },
      text = "You carry yourself the way my friend Trey does, with that same Light about you. It's a comfort to see it, and it hurts a little too." },
  },

  start = "hello",
  nodes = {
    op_ask = {
      big = true,
      lines = {
        { id = "op_ask_default", text = "Arko'narin went into Shadow Hold to bring Darnassus proof, and nobody has come after her but me. Tell me honestly: do you think Darnassus cares what happens to its soldiers this far out?" },
      },
      choices = {
        { text = "Tyrande cares. She's just stretched too thin.", next = "op_r1", fx = { align = { honor = 1 }, opinion = { tyrande = "trust" } } },
        { text = "No. They spend soldiers like copper.", next = "op_r2", fx = { affinity = 1, align = { honor = -1 }, trait = { skeptical = 1 }, opinion = { tyrande = "distrust" } } },
        { text = "It doesn't matter. We go after them anyway.", next = "op_r3", fx = { affinity = 2, trait = { brave = 1 }, opinion = { sentinels = "loyal" } } },
        { text = "I couldn't say.", next = "BACK" },
      },
    },
    op_r1 = {
      lines = { { id = "op_r1_default", text = "I want to believe that, and some nights I do." } },
      choices = { { text = "Let me take this in another direction.", next = "BACK" } },
    },
    op_r2 = {
      lines = { { id = "op_r2_default", text = "That's harsh, and I've said it myself after a bad week. Don't say it in front of Arko'narin, though, because she'd still die for the High Priestess." } },
      choices = { { text = "I had something else on my mind.", next = "BACK" } },
    },
    op_r3 = {
      lines = { { id = "op_r3_default", text = "Yes. That's the only answer that's ever brought anyone out of Shadow Hold." } },
      choices = { { text = "I'd like to talk about something else.", next = "BACK" } },
    },
    dd_kills = {
      lines = {
        { id = "ddk_default", text = "Fewer, but the Shadow Council still holds the deeper halls, and whatever they serve down there is far worse than hounds and cultists. Trey went in thinking the Light would carry him through, and I can't stop thinking about how wrong he was." },
      },
      choices = {
        { text = "Then we go in and burn the Council out.", next = "BACK", reply = "One day, with more than two friends and a paladin's courage. Not yet, and not alone, please.", fx = { align = { order = -1 } } },
        { text = "The Sentinels should take it, properly, with a plan.", next = "BACK", reply = "Talonbranch hasn't the numbers, and Darnassus sends no more. But I'll say it to them again, and say that you agreed.", fx = { align = { order = 1 } } },
        { text = "Let me ask you about something else, Jessir.", next = "BACK" },
      },
    },
    hello = {
      lines = {
        { id = "h_dd_kills", tags = { "news" }, when = { killed = { name = "Jaedenar", min = 30 } }, text = "You have killed a great many of Jaedenar's cultists and beasts, and every one of them stood between me and my friends once. I'm not proud of how glad that makes me, but I am glad." },
        { id = "h_default", key = true, text = "I am Jessir Moonbow, and I came from Darnassus to meet two friends here, Arko'narin and a paladin named Trey Lightforge. They went into Jaedenar to see whether the Shadow Council has really returned, and they should have been back days ago.", when = { ["not"] = { questDone = TODO_QUEST("Rescue From Jaedenar") } } },
        { id = "h_rescue", tags = { "news" }, when = { questRecent = { TODO_QUEST("Rescue From Jaedenar"), days = 3 } },
          text = "You were the one who got Arko out of Shadow Hold? She ran through here with Trey's sword and wouldn't even stop for the druids to see to her wounds. She told me what you both found in there, and she didn't cry, which frightens me more than if she had." },
        { id = "h_after", when = { questDone = TODO_QUEST("Rescue From Jaedenar") }, text = "Arko'narin is home in Darnassus, and Trey is with the Light, or so I pray. I still catch myself watching the road from Jaedenar, but now it's only habit." },
        { id = "h_retribution", when = { questActive = TODO_QUEST("Retribution of the Light") },
          text = "The succubus Rakaiah is still in Shadow Hold, and so is what's left of Trey. Please be careful in there; I can't lose anyone else to that place." },
        { id = "h_remains", tags = { "news" }, when = { questRecent = { TODO_QUEST("The Remains of Trey Lightforge"), days = 3 } },
          text = "You brought him back. I'll see that he's sent home to his own people with the honors a Knight of the Silver Hand deserves, and Arko will know that his torturer is dead. That will matter to her more than she'll admit." },
        { id = "h_key", when = { questActive = TODO_QUEST("A Strange Red Key") },
          text = "A key made of bone, taken from a Shadow Council cultist? Then there's something locked away in Jaedenar that they want kept, and I can only think of one thing I'd lock up." },
        { id = "h_apala", when = { ["not"] = { questDone = TODO_QUEST("Rescue From Jaedenar") }, class = "PALADIN", faction = "Alliance" },
          text = "A paladin of the Light, here in Felwood. Trey always said he'd be the only one of your order mad enough to come this far north, and I'd love to tell him he was wrong." },
        { id = "h_horde", when = { faction = "Horde" },
          text = "You're Horde, and I'll not pretend that's easy for me after Ashenvale. But the Shadow Council made your people suffer before they ever touched mine, so perhaps we want the same thing here." },
      },
      again = {
        { id = "h_again", text = "I've time, I'm afraid; all I do here is wait." },
        { id = "h_again2", text = "Della and I aren't going anywhere." },
      },
      choices = {
        { text = "Jaedenar has lost a good many cultists now.", next = "dd_kills", when = { killed = { name = "Jaedenar", min = 30 } } },
        { text = "Does Darnassus care what happens to its soldiers out here?", next = "op_ask" },
        { text = "Tell me about your friends.", next = "friends" },
        { text = "What is the Shadow Council?", next = "council" },
        { text = "What do you know about Jaedenar?", next = "jaedenar" },
        { text = "That's a fine wolf at your side.", next = "della" },
        { text = "Plenty of kaldorei say humans can't be trusted.", next = "humans" },
        { text = "Some of your people look at me like a thief.", next = "xhuman", when = { race = "Human" } },
        { text = "What happened to Trey in there?", next = "trey", when = { questDone = TODO_QUEST("Rescue From Jaedenar") } },
        { text = "Trey was of my order. I'll see him avenged.", next = "xpala", when = { ["not"] = { questDone = TODO_QUEST("The Remains of Trey Lightforge") }, class = "PALADIN" } },
        { text = "I've seen the Council's work. I am nothing like them.", next = "xlock", when = { class = "WARLOCK" } },
        { text = "The Horde has its own debt with the Council.", next = "xhorde", when = { faction = "Horde" } },
        { text = "Farewell, Jessir.", next = "END" },
      },
    },
    friends = {
      lines = {
        { id = "f_default", text = "Arko'narin is young and fierce and far too brave for her own good, and Trey is a human who follows her everywhere and pretends it was his idea. I was meant to meet them here, at the Circle's camp, and go home with them." },
        { id = "f_after", when = { questDone = TODO_QUEST("Rescue From Jaedenar") }, text = "Arko'narin is young and fierce and far too brave for her own good, and Trey was a human who followed her everywhere and pretended it was his idea. I still talk about him as if he'll come up the road, and I don't know how to stop." },
      },
      choices = {
        { text = "A night elf and a human make unlikely friends.", next = "friends_how" },
        { text = "You didn't go in with them?", next = "friends_stay" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    friends_how = {
      lines = {
        { id = "fh_default", text = "They became friends over a fight, as most good friendships start, though I'll let them tell you which of them lost. Trey says the Light and Elune are only two names for the same lamp, and Arko pretends to roll her eyes and then repeats it to everyone she meets." },
      },
      choices = {
        { text = "That sounds like a good friendship.", next = "BACK", fx = { affinity = 1, trait = { kind = 1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    friends_stay = {
      big = true,
      lines = {
        { id = "fs_default", text = "I've gone over that conversation a hundred times. Someone had to be waiting with water and bandages when they came out, and they agreed it should be me. Every time, I wish I'd said no." },
      },
      choices = {
        { text = "You kept your word. That's what friends do.", next = "BACK", reply = "Thank you, I needed to hear someone say it. Some nights I think waiting is the hardest thing I've ever done.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Waiting got you nothing. You should have followed them.", next = "BACK", reply = "I've told myself the same a hundred times, and it doesn't help. Maybe you're right, and maybe I'd be down there with them now.", fx = { align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    council = {
      lines = {
        { id = "c_default", text = "Warlocks, mostly, who sold their souls to the demons long before the orcs ever came to this world. They're the ones who led the orcs to the demons in the first place, and now they seem to want some of that power back." },
      },
      choices = {
        { text = "Why would they come to Felwood?", next = "council_why", fx = { learn = { "burning_legion" } } },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    council_why = {
      lines = {
        { id = "cw_default", text = "Arko had a theory, and it frightened me. The demons were here, and something of them is still in the ground and the water; she thought they were drawing on it at Jaedenar, building something in the old barrow they call Shadow Hold. She wanted proof before she went to the Sentinels." },
      },
      choices = {
        { text = "And if she found her proof?", next = "council_proof" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    council_proof = {
      big = true,
      lines = {
        { id = "cp_default", text = "Then Darnassus has to listen, and the Sentinels have to come north in force, and that means fewer of them in Ashenvale. It's a hard thing to ask of them, but a nest of warlocks in Felwood is worse than any war on the border." },
      },
      choices = {
        { text = "Darnassus should root them out, whatever it costs.", next = "BACK", reply = "It will cost, and I'll be the one asking for it, but I can't see another way. Tyrande won't thank me for the letter.", fx = { align = { order = 1 } } },
        { text = "Sentinels won't fix this. A few good blades will.", next = "BACK", reply = "Maybe so, and I'd be glad of yours among them. But a few blades can't hold Jaedenar once they've cleared it.", fx = { align = { order = -1 } } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    jaedenar = {
      lines = {
        { id = "j_default", text = "It's south and east of here, along the road, and the satyrs and the Jaedenar cultists hold all of it now. There are hounds of the Legion there too, and the deeper you go into the barrow, the less of it is ruins and the more of it is theirs." },
        { id = "j_rogue", when = { class = "ROGUE" }, text = "South and east, along the road, and full of cultists who've grown careless because nothing has ever got past them. Someone who walks quietly might, I think, and you look like you walk quietly." },
      },
      choices = {
        { text = "Do you think your friends are still alive?", next = "alive" },
        { text = "I'd like to talk about something else.", next = "BACK" },
      },
    },
    alive = {
      lines = {
        { id = "a_default", text = "I have to think so, because the alternative is that I've been sitting here doing nothing while they died. If the Council took them, they'd keep them, at least for a while, because cultists like to ask questions." },
        { id = "a_done", when = { questDone = TODO_QUEST("Rescue From Jaedenar") }, text = "One of them was, and that's because of you. The other I already know about, and I can't bring myself to say it aloud again today." },
      },
      choices = {
        { text = "I'll look for them in Jaedenar.", next = "BACK", fx = { affinity = 2, trait = { brave = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    trey = {
      lines = {
        { id = "t_default", text = "They tortured him to death, and then whatever they'd done to him kept his spirit there, twisted against its own friends. Arko had to fight him on the way out, with his own sword in her hands." },
      },
      choices = {
        { text = "Who did it to him?", next = "trey_who" },
        { text = "Arko'narin must be taking it hard.", next = "trey_arko" },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    trey_who = {
      lines = {
        { id = "tw_default", text = "A succubus named Rakaiah, one of the things the Council keeps in Shadow Hold. His body is still in there somewhere, and I can't bear to think of leaving him in that place." },
      },
      choices = {
        { text = "Then I'll go back for him.", next = "BACK", fx = { affinity = 2, trait = { brave = 1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    trey_arko = {
      big = true,
      lines = {
        { id = "ta_default", text = "She'd like me to believe she's fine, and that she's strong enough to carry it on her own. I know better, but I can't make her stop and grieve, so the least we can do is finish what was started in there." },
      },
      choices = {
        { text = "She deserves peace, and Rakaiah deserves justice.", next = "BACK", reply = "She does, and I hope she gets both, one after the other. Thank you for seeing her grief, and not just her anger.", fx = { align = { light = 1 } } },
        { text = "Grief is for later. Rakaiah dies first.", next = "BACK", reply = "I know you're right about the order, and I know Arko'narin would say the same. Just don't let her forget to grieve when it's done.", fx = { align = { light = -1 } } },
        { text = "Let me take this in another direction.", next = "BACK" },
      },
    },
    humans = {
      lines = {
        { id = "hu_default", key = true,
          text = "They do, and my own uncle is one of them; he served at Feathermoon and says the humans only ever come to Kalimdor to ask for something. Trey walked into Shadow Hold behind Arko'narin when nobody had asked him to, and I would like my uncle to explain that to me." },
        { id = "hu_after", when = { questDone = TODO_QUEST("The Remains of Trey Lightforge") },
          text = "They do, and my own uncle says the humans only come to Kalimdor to take. Trey came to Felwood and gave everything he had for a kaldorei friend, and I buried what was left of him myself, so I've stopped listening to my uncle." },
      },
      choices = {
        { text = "What did you tell your uncle?", next = "humans_uncle" },
        { text = "One good knight doesn't make a whole kingdom trustworthy.", next = "humans_one" },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    humans_uncle = {
      big = true,
      lines = {
        { id = "hun_default", text = "That I'd watched a human knight follow a kaldorei girl into the dark because she was his friend, and that if that is what the Alliance costs us, it's cheap. He told me I was young and would learn better, and I told him I hoped I never would." },
      },
      choices = {
        { text = "Trey is what the Alliance is meant to be.", next = "BACK",
          reply = "He is, and I'll say so in the Temple of the Moon if I have to. Thank you; it helps to hear it from someone who isn't grieving him.",
          fx = { affinity = 1, align = { light = 1 }, opinion = { alliance = "trust" } } },
        { text = "Your uncle has buried more Sentinels than you. Hear him out.", next = "BACK",
          reply = "I know he has, and I know why he's bitter. But he's grieving ships that never came, and I'm grieving a man who did, and I can't make those weigh the same.",
          fx = { align = { light = -1 }, opinion = { alliance = "mixed" } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    humans_one = {
      lines = {
        { id = "huo_default", text = "No, and I'm not a fool about it, because there are humans among the cultists in Jaedenar too, wearing the Council's robes. But one good knight is enough to show me the rest aren't all one thing, and that's more than my uncle will admit." },
      },
      choices = {
        { text = "That's fair.", next = "BACK", fx = { affinity = 1 } },
        { text = "I had something else on my mind.", next = "BACK" },
      },
    },
    xhuman = {
      lines = {
        { id = "xhu_default", text = "I'm sorry for that; some of us have long memories and short patience, and Felwood wears the patience thinner. You'll get no such look from me, because a human knight was the bravest friend I ever had." },
      },
      choices = {
        { text = "Tell me about him.", next = "friends" },
        { text = "Thank you, Jessir.", next = "BACK", fx = { affinity = 1 } },
      },
    },
    della = {
      lines = {
        { id = "d_default", text = "That's Della, and she's been with me since she was a pup no bigger than my boot. She doesn't like Felwood any more than I do, and she won't drink from the streams, which is sensible of her." },
      },
      choices = {
        { text = "She seems well trained.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    xpala = {
      big = true,
      lines = {
        { id = "xp_default", text = "A paladin would understand him better than I ever could, because he never once spoke of the Light as if it were a weapon. He spoke of it as a promise, and he'd want whoever avenges him to remember that." },
      },
      choices = {
        { text = "I'll avenge him as he lived, with the Light.", next = "BACK", reply = "Thank you, and I think he'd be glad of it. He'd say the Light owes Rakaiah a reckoning anyway.", fx = { affinity = 1, align = { light = 1 } } },
        { text = "Promises didn't save him. Steel will answer for him.", next = "BACK", reply = "Perhaps, but I hope you'll carry his promise with you anyway. He'd have hated to be avenged in anger.", fx = { align = { light = -1 } } },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    xlock = {
      big = true,
      lines = {
        { id = "xl_default", text = "I find that hard to believe today, with my friends in their hands. Still, you came and spoke to me in the open, and not one of them ever has." },
      },
      choices = {
        { text = "Judge me by what I do in Jaedenar.", next = "BACK", reply = "I will, and I'll try to be fair about it. Bring my friends home, and I'll believe you.", fx = { affinity = 1, align = { honor = 1 } } },
        { text = "Believe what you like. Power is power.", next = "BACK", reply = "Then I'll believe what I see, and nothing more. I hope you prove me wrong about you.", fx = { affinity = -1, align = { honor = -1 } } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
    xhorde = {
      lines = {
        { id = "xh_default", text = "So I've heard, that they drove the orcs to the demons long before any of you crossed the sea. If that's true, then I suppose your people have more reason than mine to want them gone from Felwood." },
      },
      choices = {
        { text = "We do. Let's see them gone.", next = "BACK", fx = { affinity = 1 } },
        { text = "Let's speak of something else for a moment.", next = "BACK" },
      },
    },
  },

  topics = {
    background = { { id = "tp_bg", text = "I'm from Darnassus, and I came north to meet two friends who were braver than I am. That's all of it, really." } },
    advice = { { id = "tp_ad", text = "Don't drink from the streams up here, and don't go into Jaedenar alone. My friends went in together, and look how that turned out." } },
    silver_hand = { { id = "tp_sh", text = "The Silver Hand was Trey's order. He wore their tabard as if it were the finest thing he owned, and to him I think it was." } },
    burning_legion = { { id = "tp_bl", text = "Gone from this forest, they say, except that everything here still remembers them, and so do the warlocks who serve them." } },
    cenarion_circle = { { id = "tp_cc", text = "The Emerald Circle's druids have been kind to me while I wait, though they've far more to worry about than my friends." } },
    holy_light = { { id = "tp_holy_light", text = "Trey prays to the Light, and he believes it goes with him everywhere. I pray to Elune myself, but I hope he's right tonight." } },
    elune = { { id = "tp_elune", text = "I pray to Elune for Arko'narin every night, and for Trey, and a little for myself. She hasn't said no yet." } },
    satyrs = { { id = "tp_satyrs", text = "Shadow Hold is full of satyrs, and they took my friends. I'm not brave, but I'm not leaving them there." } },
    scourge = { { id = "tp_scourge", text = "Trey fought the dead in the human lands before he came here, and he doesn't talk about it. He only goes very quiet." } },
    _none = { { id = "tp_none", text = "I'm sorry, I can't think about much besides Jaedenar just now, Elune forgive me. Ask Greta Mosshoof at the sanctuary; she knows this forest far better than I do." } },
  },
}
