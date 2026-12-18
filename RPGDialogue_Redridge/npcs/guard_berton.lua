-- Guard Berton, outside the Lakeshire Inn. Voice: bibles/guard_berton.md
-- Wants Targorr the Dread dead in the Stockade: sentenced to die, kept alive as some noble's pawn.
local P = RPGDialogueAPI:Pack("rpgd.redridge")
local TODO_NPC, TODO_QUEST = P.TODO_NPC, P.TODO_QUEST

P:NPC {
  key = "guard_berton", id = TODO_NPC("Guard Berton"), name = "Guard Berton",
  bible = "bibles/guard_berton.md", role = "guard", tier = "quest",
  communities = { "lakeshire" }, temper = { "sharp" }, values = { "justice", "stern" },
  notices = { "soldier", "stealth" },

  impression = {
    first = "He speaks of justice like a man who has seen it sold.",
    third = "{name} met Guard Berton of Lakeshire, who wants Targorr the Dread killed in the Stockade before politics sets him free.",
  },

  greetings = {
    { id = "dp_warm", when = { metBefore = true, disposition = { min = 60 } }, text = "You. Good. Lakeshire's glad to have you, and so am I." },
    { id = "dp_cold", when = { metBefore = true, disposition = { max = 34 } }, text = "Move along, unless you've business. Even then, move along." },
    { id = "g_inn", text = "Move along, unless you've business in Lakeshire. If you have, state it." },
    { id = "g_back", when = { ["not"] = { questDone = TODO_QUEST("What Comes Around...") }, metBefore = true }, text = "Back on my watch. Have you been to the Stockade in Stormwind yet, to see about Targorr?" },
    { id = "g_active", when = { questActive = TODO_QUEST("What Comes Around...") }, text = "Targorr still breathes, then. Every day he does is a day the wrong people are winning." },
    { id = "g_done", when = { questDone = TODO_QUEST("What Comes Around...") }, text = "I sleep better since Targorr's head came back to Lakeshire, and I don't care who knows it." },
    { id = "g_away", when = { away = 14 }, text = "Gone {away}. The Blackrock weren't, and neither was I." },
    { id = "g_grown", when = { metBefore = true, levelsSince = 8 }, text = "You've hardened since you first stood here. Good; Redridge does that to the ones it doesn't bury." },
    { id = "g_word_helped", when = { word = "helped" }, text = "The town says you've done right by it. I don't hand out thanks lightly, so take that as one." },
    { id = "g_word_deceived", when = { word = "deceived" }, text = "Word is you lied to somebody in town. Don't try it with me; I've heard better liars at a hanging." },
  },

  notice = {
    { id = "n_soldier", cat = "soldier", when = { class = { "WARRIOR", "PALADIN" } },
      text = "You carry yourself like you've stood a line. Then you'll know what it is to watch a guilty man walk." },
    { id = "n_rogue", cat = "stealth", when = { class = "ROGUE" },
      text = "One of the quiet ones. I don't trust your sort as a rule, but the Stockade might need exactly your sort." },
  },

  start = "hello",
  nodes = {
    q7_raid = {
      lines = { { id = "q7_raid_l", text = "The night they burned the bridge. They came over the water in the dark, and by the time the bell rang the whole span was alight, and the folk on the far bank had nowhere to go but the lake." } },
      choices = {
        { text = "What did you do?", next = "q7_raid2" },
        { text = "I'm sorry. Something else.", next = "BACK" },
      },
    },
    q7_raid2 = {
      lines = { { id = "q7_raid2_l", text = "Waded in to my chest and pulled out who I could reach. Seven, by the Magistrate's count, though I only remember the little ones. Targorr was on the far bank that night, laughing, and that's why I want to see his head and not a trial." } },
      choices = {
        { text = "Now I understand.", next = "BACK", reply = "Good. Most don't, and I've stopped explaining it." },
        { text = "Let me ask about something else.", next = "BACK" },
      },
    },
    q7_thrall = {
      lines = { { id = "q7_thrall_l", text = "So they say in Stormwind, where nobody's had a Blackrock come over their wall. Thrall's orcs are across the sea in their red desert, and the ones up this valley never heard of him or don't care." } },
      choices = {
        { text = "So the Blackrock answer to someone else?", next = "q7_thrall2" },
        { text = "Fair enough. Something else.", next = "BACK" },
      },
    },
    q7_thrall2 = {
      lines = { { id = "q7_thrall2_l", text = "To whatever's sitting in Blackrock Spire, the Marshal says, and it isn't a warchief who talks of peace. If Thrall wants to prove something, he can come and drag his cousins out of Stonewatch himself, and I'll hold the gate open for him." } },
      choices = {
        { text = "That would be something to see.", next = "BACK", reply = "It would. I'll not hold my breath, mind." },
        { text = "Let's talk of something else.", next = "BACK" },
      },
    },
    dd_berton_f = {
      lines = {
        { id = "dd_berton_f_a", text = "No trial, and no waiting for letters from Stormwind, and no clever talk about who's paying whom. That's the kind of justice I understand, and I'll not pretend I'm sorry about it." },
      },
      choices = {
        { text = "A beast like that deserved no better.", next = "dd_berton_f2", fx = { align = { order = -1 } }, reply = "No better at all, and I'd say as much to the magistrate's face if he ever asked me." },
        { text = "I'd still rather the law had done it.", next = "dd_berton_f2", fx = { align = { order = 1 } } },
      },
    },
    dd_berton_f2 = {
      lines = {
        { id = "dd_berton_f2a", text = "Aye, well, the law in Lakeshire is one tired magistrate and a stack of paper, and the gnolls can't read. I'll take results, and you've brought me one." },
      },
      choices = { { text = "I had something else on my mind, Berton.", next = "BACK" } },
    },

    hello = {
      lines = {
        { id = "dd_fangore_b", when = { killed = { name = "Fangore" } },
          text = "Lieutenant Fangore's dead, they tell me, and that mangy gnoll had it coming three times over. Justice doesn't always come from a magistrate's bench, and this time I'm glad it came from your blade." },

        { id = "h_default", when = { ["not"] = { questDone = TODO_QUEST("What Comes Around...") } }, key = true, text = "Guard Berton, Lakeshire watch. There's an orc in the Stormwind Stockade named Targorr the Dread, sentenced to die for what he did, and somebody keeps putting his execution off." },
        { id = "h_before", when = { questBefore = TODO_QUEST("What Comes Around...") },
          text = "Put an end to Targorr the Dread, {name}. Go to the Stockade and take his head before whatever trickery keeps him alive sets him loose." },
        { id = "h_active", tags = { "news" }, when = { questActive = TODO_QUEST("What Comes Around...") },
          text = "He was sentenced to die, not to sit in a cell as a pawn for some noble's whims. Bring me his head, and Lakeshire will know it's done." },
        { id = "h_done", tags = { "news" }, when = { questRecent = { TODO_QUEST("What Comes Around..."), days = 3 } },
          text = "So Targorr's met his end, and now he knows what it's like on the other side of the axe. I'll not lose any sleep over the trial he never got." },
        { id = "h_after", when = { questDone = TODO_QUEST("What Comes Around...") }, text = "Guard Berton, Lakeshire watch. Targorr the Dread is dead and done with, and whichever noble kept him breathing will have to find himself another pawn." },
        { id = "h_dwarf", when = { race = "Dwarf" },
          text = "A dwarf. Your king hangs his traitors, I've heard, and doesn't keep them as bargaining chips. I envy you that." },
      },
      again = {
        { id = "h_again", text = "Make it quick, because the sergeant owes me four silver and he's off duty within the hour." },
        { id = "h_again2", text = "I'm on watch, not deaf." },
      },
      choices = {
        { text = "I killed Fangore myself. No trial needed.", next = "dd_berton_f", when = { killed = { name = "Fangore" } } },

        { text = "What did Targorr do?", next = "targorr" },
        { text = "I'm surprised he hasn't been executed already.", next = "delay", when = { ["not"] = { questDone = TODO_QUEST("What Comes Around...") } } },
        { text = "Isn't killing him a matter for the courts?", next = "courts", when = { ["not"] = { questDone = TODO_QUEST("What Comes Around...") } } },
        { text = "I've been in the Stockade. I know the cells.", next = "stockade", when = { questDone = TODO_QUEST("What Comes Around...") } },
        { text = "I'll deal with him.", next = "BUSINESS", when = { ["not"] = { questDone = TODO_QUEST("What Comes Around...") } } },
        { text = "The sergeant owes you four silver?", next = "e3_sergeant" },
        { text = "What's the worst raid you've stood through?", next = "q7_raid" },
        { text = "They say this Thrall wants peace with the humans.", next = "q7_thrall" },
        { text = "Carry on, Guard.", next = "END" },
      },
    },
    targorr = {
      lines = { { id = "t_default", text = "He was a Blackrock, and a cruel one even for them. He came down on these mountains with the rest, and the folk he caught didn't die quickly." },
      },
      choices = {
        { text = "Did you know any of them?", next = "targorr_known" },
        { text = "I have another question for you.", next = "BACK" },
      },
    },
    targorr_known = {
      lines = { { id = "tk_default", text = "Everyone in Lakeshire knew someone. I'll leave it there, if it's all the same to you." },
      },
      choices = { { text = "Of course. Something else.", next = "BACK", fx = { affinity = 1 } } },
    },
    delay = {
      lines = { { id = "d_default", text = "Ask the House of Nobles. They say he has information, or he's worth something to someone, or it isn't the right time, and every month there's a new reason." },
      },
      choices = {
        { text = "You think he'll be freed?", next = "delay_freed" },
        { text = "I would rather hear about something else.", next = "BACK" },
      },
    },
    delay_freed = {
      lines = { { id = "df_default", text = "A man kept alive for politics is a man who'll be traded for politics. And when he walks, he'll walk straight back up this valley." },
      },
      choices = { { text = "I have another question for you.", next = "BACK" } },
    },
    courts = {
      big = true,
      lines = { { id = "c_default", text = "The court already decided; he was sentenced. All I'm asking is that someone carries out what the law already said, since the law won't do it itself." },
      },
      choices = {
        { text = "Justice delayed is still justice. Let the crown decide.", next = "BACK", reply = "The crown has had years to decide, and Targorr still eats three meals a day in the Stockade. I'll wait for justice when justice stops waiting on a noble's say-so.", fx = { align = { order = 1 } } },
        { text = "If the law won't act, someone must.", next = "BACK", reply = "That's all I've been saying, and it's good to hear it from someone who isn't me. Most folk nod along and then find somewhere else to be.", fx = { align = { order = -1 }, affinity = 1 } },
        { text = "Let me ask you about something else.", next = "BACK" },
      },
    },
    stockade = {
      lines = { { id = "s_default", text = "So you saw what passes for justice in there: killers fed and housed while the families in Lakeshire bury what's left. I hope you didn't stay long." },
      },
      choices = { { text = "Not long. Something else.", next = "BACK" } },
    },
    e3_sergeant = {
      lines = {
        { id = "e3_sergeant_l0", text = "From a wager on whether the Blackrock would raid before the full moon, which they did, two nights early. He says the bet was for the full moon exactly and not before, which is the sort of argument a man makes when he hasn't got four silver." },
      },
      choices = {
        { text = "Will you collect?", next = "e3_sergeant2" },
        { text = "Betting on raids is grim sport.", next = "BACK" },
      },
    },
    e3_sergeant2 = {
      lines = {
        { id = "e3_sergeant2_l0", text = "I'll collect when he's paid at quarter's end, or I'll take it out of his hide on the practice yard. It's not the silver, mind, it's the principle, and the principle is that a man pays what he owes." },
      },
      choices = {
        { text = "Spoken like a guard. Something else.", next = "BACK" },
        { text = "Let him off. It's only silver.", next = "BACK" },
      },
    },
  },

  topics = {
    regard = {
      { id = "dp_rg", text = "You've done right by Lakeshire, and the Guard won't forget it." },
    },
    grievance = {
      { id = "dp_gv", text = "You've given the Guard cause to watch you. We will." },
    },
    the_stockade = {
      { id = "tp_the_stockade", text = "Targorr the Dread was sentenced to die and sent to the Stockade to wait, and now I hear the prisoners have taken the place over. I'd go in myself if the Marshal could spare me, and I'd see the sentence carried out." },
    },
    prestor = { { id = "tp_prestor", text = "Some noble with a soft voice is said to be the reason condemned orcs keep breathing in the Stockade. I don't know which one, and that's how they like it, I suppose." } },
    bolvar = { { id = "tp_bolvar", text = "The Regent's an honest man, I'm told, but the court around him is a nest of favours. A sentence of death oughtn't to need a friend at court to be carried out." } },
    internment = { { id = "tp_internment", text = "Every orc that was ever in a camp got out sooner or later, and half of them came here. If the kingdoms had hanged the worst of them, I'd have a quieter post." } },
    thrall = { { id = "tp_thrall", text = "The new warchief's name is Thrall, so they say, and he was raised in a human fortress. That hasn't made his orcs any gentler where I stand." } },
    background = { { id = "tp_bg", text = "Lakeshire born, Lakeshire watch. I've stood outside this inn through two winters of Blackrock raids." } },
    advice = { { id = "tp_ad", text = "Don't trust a sentence until you've seen it carried out." } },
    blackrock = { { id = "tp_blackrock", text = "Targorr was one of theirs, and there's plenty more up the valley.", next = "targorr" } },
    _none = { { id = "tp_none", text = "Not my concern. Ask the Magistrate; he's paid to know things." } },
  },
}
